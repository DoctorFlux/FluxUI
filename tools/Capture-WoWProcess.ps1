param(
    [Parameter(Mandatory)] [int] $ProcessId,
    [Parameter(Mandatory)] [string] $Executable,
    [Parameter(Mandatory)] [string] $OutputPath,
    [ValidateRange(5, 240)] [int] $Seconds = 30,
    [string] $PresentMonExecutable,
    [ValidatePattern('^[A-Fa-f0-9]{64}$')] [string] $PresentMonSha256,
    [ValidatePattern('^[A-Za-z0-9_.-]{1,80}$')] [string] $RunId,
    [switch] $TrackWindow,
    [string] $ReadyReceiptPath
)

$ErrorActionPreference = 'Stop'
$expectedPath = (Resolve-Path -LiteralPath $Executable).ProviderPath
if ([IO.Path]::GetFileName($expectedPath) -notin @('Wow.exe', 'WowClassic.exe')) {
    throw 'Specify the exact installed WoW executable.'
}
$client = Get-Process -Id $ProcessId
if ($client.Path -ne $expectedPath -or $client.MainWindowHandle -eq 0) {
    throw 'The process must match the installed executable and have a WoW window.'
}

$startedAt = $client.StartTime.ToUniversalTime().ToString('o')
$fileVersion = [Diagnostics.FileVersionInfo]::GetVersionInfo($expectedPath).FileVersion
$window = $client.MainWindowHandle
if ($TrackWindow -and -not ('FluxCaptureWindow' -as [type])) {
    Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public static class FluxCaptureWindow {
    [StructLayout(LayoutKind.Sequential)]
    public struct Rect { public int Left, Top, Right, Bottom; }
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr window, out Rect bounds);
    [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr window, out uint process);
    [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr window);
    [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr window);
}
"@
}
$processOutput = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
if (Test-Path -LiteralPath $processOutput) { throw 'The process output already exists.' }
$readyOutput = $null
if ($ReadyReceiptPath) {
    $readyOutput = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ReadyReceiptPath)
    if ($readyOutput -eq $processOutput -or (Test-Path -LiteralPath $readyOutput)) {
        throw 'Specify a new, separate first-sample receipt path.'
    }
}
$reader = $null
if ($PresentMonExecutable) {
    $frameReader = (Resolve-Path -LiteralPath $PresentMonExecutable).ProviderPath
    if (-not $PresentMonSha256 -or (Get-FileHash -LiteralPath $frameReader).Hash -ne $PresentMonSha256) {
        throw 'Specify the published SHA-256 for the PresentMon console executable.'
    }
    $frameOutput = [IO.Path]::ChangeExtension($processOutput, '.frames.csv')
    $frameLog = [IO.Path]::ChangeExtension($processOutput, '.frames.log')
    $frameError = [IO.Path]::ChangeExtension($processOutput, '.frames-error.log')
    foreach ($path in @($frameOutput, $frameLog, $frameError)) {
        if ($path -eq $readyOutput -or (Test-Path -LiteralPath $path)) {
            throw "The frame capture output is already in use at $path."
        }
    }
    $traceName = 'FluxPerf-' + [Guid]::NewGuid().ToString('N')
    $frameArguments = @('--process_id', $ProcessId, '--timed', $Seconds, '--terminate_after_timed',
        '--terminate_on_proc_exit', '--session_name', $traceName, '--no_console_stats', '--no_track_input',
        '--qpc_time', '--output_file', ('"' + $frameOutput + '"'))
    $reader = Start-Process -FilePath $frameReader -ArgumentList $frameArguments -WindowStyle Hidden -PassThru `
        -RedirectStandardOutput $frameLog -RedirectStandardError $frameError
}

try {
    $timer = [Diagnostics.Stopwatch]::StartNew()
    $rows = for ($sample = 0; $sample -le $Seconds; $sample++) {
        $remainingMs = [int] ($sample * 1000 - $timer.Elapsed.TotalMilliseconds)
        if ($remainingMs -gt 0) { Start-Sleep -Milliseconds $remainingMs }
        $client.Refresh()
        if ($client.HasExited -or $client.MainWindowHandle -ne $window) {
            Write-Warning 'WoW exited or changed windows during the capture.'
            break
        }
        $row = [ordered] @{
            timeUtc = [DateTime]::UtcNow.ToString('o')
            elapsedMs = $timer.Elapsed.TotalMilliseconds.ToString('F3', [Globalization.CultureInfo]::InvariantCulture)
            qpcTicks = [Diagnostics.Stopwatch]::GetTimestamp()
            qpcFrequency = [Diagnostics.Stopwatch]::Frequency
            processId = $ProcessId
            processStartUtc = $startedAt
            processCpuTicks100ns = $client.TotalProcessorTime.Ticks
            workingSetBytes = $client.WorkingSet64
            peakWorkingSetBytes = $client.PeakWorkingSet64
            privateBytes = $client.PrivateMemorySize64
            runId = $RunId
            processExecutable = $expectedPath
            processFileVersion = $fileVersion
        }
        if ($TrackWindow) {
            [uint32] $owner = 0
            $bounds = [FluxCaptureWindow+Rect]::new()
            if ([FluxCaptureWindow]::GetWindowThreadProcessId($window, [ref] $owner) -eq 0 -or
                    $owner -ne $ProcessId -or -not [FluxCaptureWindow]::GetClientRect($window, [ref] $bounds)) {
                Write-Warning 'The verified WoW window changed before its state could be sampled.'
                break
            }
            $foreground = [FluxCaptureWindow]::GetForegroundWindow()
            [uint32] $foregroundOwner = 0
            if ($foreground -ne [IntPtr]::Zero) {
                [void] [FluxCaptureWindow]::GetWindowThreadProcessId($foreground, [ref] $foregroundOwner)
            }
            $row.windowHandle = $window.ToInt64()
            $row.windowForeground = if ($foreground -ne [IntPtr]::Zero) { $foreground -eq $window }
            $row.foregroundProcessId = if ($foregroundOwner -ne 0) { $foregroundOwner }
            $row.windowIsVisible = [FluxCaptureWindow]::IsWindowVisible($window)
            $row.windowMinimized = [FluxCaptureWindow]::IsIconic($window)
            $row.windowClientWidth = $bounds.Right - $bounds.Left
            $row.windowClientHeight = $bounds.Bottom - $bounds.Top
        }
        $sampleRow = [PSCustomObject] $row
        if ($readyOutput -and $sample -eq 0) {
            # The complete CSV is published after sampling. Let the caller bracket a live action.
            $sampleRow | ConvertTo-Json -Compress | Out-File -LiteralPath $readyOutput -Encoding utf8 -NoClobber
        }
        $sampleRow
    }
    $rows | Export-Csv -LiteralPath $processOutput -NoTypeInformation -NoClobber
    if ($reader) {
        if (-not $reader.WaitForExit(10000)) { throw 'PresentMon exceeded its timed capture.' }
        if ($reader.ExitCode -ne 0 -or -not (Test-Path -LiteralPath $frameOutput)) {
            throw "PresentMon did not produce the frame CSV. See $frameError."
        }
    }
} finally {
    if ($reader -and -not $reader.HasExited) { Stop-Process -InputObject $reader }
}
