import csv
import json
import subprocess
import sys
import tempfile
import unittest
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from analyze_flux_perf import TARGETS, SavedVariables, analyze, frame_stats, require_action_evidence, utc_time


def lua(value):
    if isinstance(value, dict):
        return "{" + ",".join(f"[{lua(key)}]={lua(item)}" for key, item in value.items()) + "}"
    if isinstance(value, str):
        return json.dumps(value)
    return str(value).lower()


class SavedVariablesTables(unittest.TestCase):
    def test_nil_fields_are_absent_without_renumbering_array_indices(self):
        source = 'FluxPerfProbeDB = {nil, {nil, 2, [0] = 4, nil, 1, [50] = 3, ["missing"] = nil}}'
        table, = SavedVariables(source).records()
        self.assertEqual(table, {0: 4, 2: 2, 4: 1, 50: 3})

    def test_duplicate_keys_are_rejected_after_nil_fields(self):
        for source in ('nil, [1] = 1', '[1] = nil, 1', '["bin"] = nil, ["bin"] = nil'):
            with self.subTest(source=source):
                with self.assertRaisesRegex(ValueError, "Duplicate SavedVariables table key"):
                    SavedVariables(f"FluxPerfProbeDB = {{{source}}}").records()

    def test_invalid_frame_histograms_report_format_or_count_mismatch(self):
        for histogram, frames in (({0: "2"}, 2), ({0: True}, 1), ({1001: 2}, 2), ({0: -1}, 2),
                                  ({0: 2}, 2.0), ({0: 2}, True), (False, 2)):
            with self.subTest(histogram=histogram, frames=frames):
                with self.assertRaisesRegex(ValueError, "Invalid frame histogram"):
                    frame_stats(histogram, frames)
        with self.assertRaisesRegex(ValueError, "does not match the recorded frame count"):
            frame_stats({0: 2}, 3)


class ProcessComparison(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.folder = Path(temp.name)
        self.probe = self.folder / "probe.lua"
        self.process = []
        records = self.records = {}
        for state in range(3):
            for repeat in range(3):
                ordinal = state * 3 + repeat
                run_id = f"idle-{ordinal}"
                start = 1_800_000_000 + 20 * ordinal
                flags = {addon: {"loaded": i < state} for i, addon in enumerate(TARGETS)}
                names = {i: addon for i, addon in enumerate(("FluxPerfProbe", *TARGETS[:state]), 1)}
                snapshot = {"addons": flags, "loadedAddons": names, "width": 1920, "height": 1080}
                records[ordinal + 1] = {
                    "scenario": "idle", "runId": run_id, "version": "1.60.1", "build": "71309",
                    "interface": 16001, "project": 101, "seconds": 5, "elapsed": 5.2,
                    "frames": 2, "frameMs": {15: 2}, "maxFrameMs": 15.9, "samples": {},
                    "start": {"wallTime": start, **snapshot}, "finish": {"wallTime": start + 5, **snapshot},
                    "startWallTime": start, "finishWallTime": start + 5,
                }
                csv_path = self.folder / f"{run_id}.csv"
                self.process.append(csv_path)
                self.write_process(csv_path, run_id, start, state + 1)
        self.probe.write_text(f"FluxPerfProbeDB = {lua(records)}", encoding="utf-8")

    @staticmethod
    def write_process(path, run_id, start, cores, *, version="1.60.1.71309", corrupt_pid=False,
                      offsets=range(-1, 7), fractional_digits="", interior_end=5):
        def stamp(epoch):
            timestamp = datetime.fromtimestamp(epoch, timezone.utc)
            if fractional_digits:
                return timestamp.strftime("%Y-%m-%dT%H:%M:%S") + f".{fractional_digits}Z"
            return timestamp.isoformat()

        rows = [
            {
                "runId": run_id, "processId": 1234 + (corrupt_pid and offset > 2),
                "processStartUtc": stamp(start - 200), "processExecutable": r"F:\WoW\_forever_\Wow.exe",
                "processFileVersion": version, "qpcFrequency": 10_000_000, "timeUtc": stamp(start + offset),
                "qpcTicks": 10_000_000 * (100 + offset), "processCpuTicks100ns": 10_000_000 * (15 + cores * offset),
                "workingSetBytes": 900_000 if not 1 <= offset <= interior_end else 1000 + cores * offset,
                "privateBytes": 999_999 if not 1 <= offset <= interior_end else 2000 + cores * offset,
            }
            for offset in offsets
        ]
        with path.open("w", encoding="utf-8-sig", newline="") as out:
            writer = csv.DictWriter(out, fieldnames=rows[0])
            writer.writeheader()
            writer.writerows(rows)

    def test_compare_three_load_states(self):
        old = analyze([self.probe], "idle", 3)
        self.assertNotIn("host.cpuSeconds", old["arms"]["both"]["summary"])
        results = analyze([self.probe, self.probe], "idle", 3, list(reversed(self.process)))
        run = results["arms"]["both"]["runs"][0]
        self.assertEqual(run["hostCapture"]["runId"], "idle-6")
        self.assertEqual((run["host.sampleCount"], run["host.seconds"], run["host.cpuSeconds"]), (5, 4, 12))
        self.assertEqual((run["host.privateBytes.start"], run["host.privateBytes.end"], run["host.privateBytes.max"]),
                         (2003, 2015, 2015))
        deltas = results["medianDeltas"]["both-minus-disabled"]
        self.assertEqual((deltas["host.averageLogicalCores"], deltas["host.workingSetBytes.delta"]), (2, 8))
        self.assertNotIn("hostCapture", results["arms"]["both"]["summary"])

    def add_memory_endpoints(self):
        for record in self.records.values():
            for endpoint, heap in (("start", 1024.5), ("finish", 1000)):
                snapshot = record[endpoint]
                snapshot["luaHeapBytes"] = heap
                snapshot["addons"] = {name: dict(row) for name, row in snapshot["addons"].items()}
                for row in snapshot["addons"].values():
                    if row["loaded"]:
                        row["luaBytes"] = 512.25 if endpoint == "start" else 0

    def test_nomemory_keeps_strict_addon_cpu_and_host_memory(self):
        for record in self.records.values():
            record["omitAddonMemory"] = True
            for endpoint, cpu in (("start", 1), ("finish", 2)):
                snapshot = record[endpoint]
                snapshot["addons"] = {name: {**row, "legacyCpuMs": cpu}
                                      for name, row in snapshot["addons"].items()}
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process, require_addon_cpu="legacy")
        self.assertIs(result["configuration"]["omitAddonMemory"], True)
        run = result["arms"]["both"]["runs"][0]
        self.assertEqual((run["_FluxUI.legacyCpuMsDelta"], run["host.privateBytes.end"]), (1, 2015))
        self.assertNotIn("heap.startBytes", run)
        self.assertNotIn("_FluxUI.endBytes", run)
        with self.assertRaisesRegex(ValueError, "omitted by the nomemory capture mode"):
            analyze([self.probe], "idle", 3, self.process, require_addon_memory=True)

    def test_nomemory_rejects_mixed_and_contradictory_evidence(self):
        first = self.records[1]
        for marker, message in ((True, "same cohort"), (False, "Invalid addon memory omission marker"),
                                (1, "Invalid addon memory omission marker")):
            with self.subTest(marker=marker):
                first["omitAddonMemory"] = marker
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3)
        first["omitAddonMemory"] = True
        first["start"]["luaHeapBytes"] = 1
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Unexpected in-game memory bytes"):
            analyze([self.probe], "idle", 3)

    def test_require_addon_memory_accepts_each_arm_and_preserves_reported_bytes(self):
        self.add_memory_endpoints()
        self.records[1]["start"]["addons"][TARGETS[0]]["luaBytes"] = 999
        self.records[1]["finish"]["addons"][TARGETS[0]]["luaBytes"] = 999
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process, require_addon_memory=True)
        for arm, loaded in (("disabled", ()), ("fluxui", TARGETS[:1]), ("both", TARGETS)):
            with self.subTest(arm=arm):
                for run in result["arms"][arm]["runs"]:
                    self.assertEqual((run["heap.startBytes"], run["heap.deltaBytes"]), (1024.5, -24.5))
                    self.assertIn("host.cpuSeconds", run)
                    for addon in TARGETS:
                        if addon in loaded:
                            self.assertEqual((run[f"{addon}.startBytes"], run[f"{addon}.endBytes"]), (512.25, 0))
                        else:
                            self.assertNotIn(f"{addon}.startBytes", run)

        script = Path(__file__).resolve().parents[1] / "tools" / "analyze_flux_perf.py"
        cli = subprocess.run([sys.executable, str(script), "idle", str(self.probe), "--require-addon-memory"],
                             check=True, capture_output=True, text=True)
        self.assertEqual(json.loads(cli.stdout)["arms"]["both"]["summary"]["FluxLogistics.startBytes"]["median"],
                         512.25)

    def test_require_addon_memory_reports_missing_endpoint_fields(self):
        self.add_memory_endpoints()
        for index, endpoint, addon in ((1, "start", None), (4, "finish", TARGETS[0]), (7, "finish", TARGETS[1])):
            with self.subTest(index=index, endpoint=endpoint, addon=addon):
                snapshot = self.records[index][endpoint]
                row, field = (snapshot["addons"][addon], "luaBytes") if addon else (snapshot, "luaHeapBytes")
                value = row.pop(field)
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                analyze([self.probe], "idle", 3)
                path = f"{endpoint}.addons.{addon}.{field}" if addon else f"{endpoint}.{field}"
                with self.assertRaisesRegex(ValueError, f"Missing native Lua memory bytes.*idle-{index - 1}.*{path}"):
                    analyze([self.probe], "idle", 3, require_addon_memory=True)
                row[field] = value

    def test_require_addon_memory_rejects_invalid_reported_values(self):
        self.add_memory_endpoints()
        for value in (-1, True, "1234", "1e309"):
            with self.subTest(value=value):
                self.records[7]["finish"]["addons"][TARGETS[1]]["luaBytes"] = value
                source = lua(self.records).replace('"1e309"', "1e309")
                self.probe.write_text(f"FluxPerfProbeDB = {source}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, r"Invalid native Lua memory bytes.*idle-6.*finish.*FluxLogistics"):
                    analyze([self.probe], "idle", 3, require_addon_memory=True)

    def add_modern_cpu_samples(self):
        for record in self.records.values():
            loaded = [name for name, row in record["start"]["addons"].items() if row["loaded"]]
            record["samples"] = {
                index: {"elapsed": index, "application": {"RecentAverageTime": 0},
                        "allAddons": {"RecentAverageTime": 0.125},
                        "addons": {name: {"metrics": {"RecentAverageTime": 0.25}} for name in loaded}}
                for index in (1, 2, 3)
            }
            for endpoint in ("start", "finish"):
                record[endpoint]["profilerEnabled"] = True

    def add_legacy_cpu_endpoints(self):
        for record in self.records.values():
            for endpoint in ("start", "finish"):
                snapshot = record[endpoint]
                snapshot.update(profilerEnabled=False, scriptProfile="1")
                snapshot["addons"] = {name: dict(row) for name, row in snapshot["addons"].items()}
                for row in snapshot["addons"].values():
                    if row["loaded"]:
                        row["legacyCpuMs"] = 1.5 if endpoint == "start" else 2

    def add_merchant_visits(self):
        for index, record in self.records.items():
            record["merchant"] = {
                "support": {"MERCHANT_SHOW": True, "MERCHANT_CLOSED": True},
                "overflow": False,
                "events": {1: {"event": "MERCHANT_SHOW", "elapsed": 0.5},
                           2: {"event": "MERCHANT_CLOSED", "elapsed": 1 + ((index - 1) // 3) * 0.25},
                           3: {"event": "MERCHANT_SHOW", "elapsed": 3},
                           4: {"event": "MERCHANT_CLOSED", "elapsed": 3}},
            }

    def test_require_merchant_action_allows_different_dwell_with_strict_cpu_and_memory(self):
        self.add_merchant_visits()
        self.add_modern_cpu_samples()
        self.add_memory_endpoints()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        compared = analyze([self.probe], "idle", 3, self.process,
                           require_addon_memory=True, require_addon_cpu="modern", require_action="merchant")
        self.assertEqual(compared["configuration"]["merchantVisits"], 2)
        for arm, dwell in (("disabled", 0.5), ("fluxui", 0.75), ("both", 1)):
            with self.subTest(arm=arm):
                run = compared["arms"][arm]["runs"][0]
                self.assertEqual((run["merchant.visits"], run["merchant.totalDwellSeconds"],
                                  run["merchant.maxDwellSeconds"]), (2, dwell, dwell))
                self.assertIn("host.cpuSeconds", run)
                self.assertIn("heap.startBytes", run)
                self.assertIn("application.medianRecentCpuMs", run)
        script = Path(__file__).resolve().parents[1] / "tools" / "analyze_flux_perf.py"
        cli = subprocess.run([sys.executable, "-B", str(script), "idle", str(self.probe),
                              "--require-action", "merchant", "--require-addon-cpu", "modern", "--require-addon-memory"],
                             check=True, capture_output=True, text=True)
        self.assertEqual(json.loads(cli.stdout)["arms"]["both"]["summary"]["merchant.totalDwellSeconds"]["median"], 1)

    def test_require_merchant_action_rejects_missing_or_unsupported_capture(self):
        default = analyze([self.probe], "idle", 3)
        self.assertNotIn("merchantVisits", default["configuration"])
        with self.assertRaisesRegex(ValueError, "run 'idle-0': merchant capture is missing"):
            analyze([self.probe], "idle", 3, require_action="merchant")
        for field, event in ((False, "MERCHANT_SHOW"), (None, "MERCHANT_CLOSED"), (1, "MERCHANT_SHOW")):
            with self.subTest(field=field, event=event):
                self.add_merchant_visits()
                self.records[1]["merchant"]["support"][event] = field
                source = lua(self.records).replace("=none", "=nil")
                self.probe.write_text(f"FluxPerfProbeDB = {source}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, rf"run 'idle-0': merchant\.support\.{event} must be true"):
                    analyze([self.probe], "idle", 3, require_action="merchant")

    def test_require_merchant_action_rejects_unpaired_unordered_and_unbounded_transports(self):
        for intent, error in (("overflow", "merchant.overflow must be false"),
                              ("missing overflow", "merchant.overflow must be false"),
                              ("empty", "at least one complete visit"), ("incomplete", "complete open/close pairs"),
                              ("sparse", "contiguous array"), ("oversized", "at most 128 events"),
                              ("first close", "merchant.events.1.event must be MERCHANT_SHOW"),
                              ("repeated open", "merchant.events.2.event must be MERCHANT_CLOSED")):
            with self.subTest(intent=intent):
                self.add_merchant_visits()
                merchant = self.records[1]["merchant"]
                events = merchant["events"]
                if intent == "overflow":
                    merchant["overflow"] = True
                elif intent == "missing overflow":
                    del merchant["overflow"]
                elif intent == "empty":
                    events.clear()
                elif intent == "incomplete":
                    del events[4]
                elif intent == "sparse":
                    events[5] = events.pop(4)
                elif intent == "oversized":
                    merchant["events"] = {i: events[1 + (i - 1) % 4] for i in range(1, 131)}
                elif intent == "first close":
                    events[1]["event"] = "MERCHANT_CLOSED"
                else:
                    events[2]["event"] = "MERCHANT_SHOW"
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, f"run 'idle-0': .*{error}"):
                    analyze([self.probe], "idle", 3, require_action="merchant")

    def test_require_merchant_action_rejects_invalid_or_unordered_offsets(self):
        for value in (True, -0.5, 0.25, 5.3, "not finite", None):
            with self.subTest(value=value):
                self.add_merchant_visits()
                self.records[1]["merchant"]["events"][2]["elapsed"] = value
                source = lua(self.records).replace('"not finite"', "1e309").replace("=none", "=nil")
                self.probe.write_text(f"FluxPerfProbeDB = {source}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, r"run 'idle-0': merchant\.events\.2\.elapsed must be finite"):
                    analyze([self.probe], "idle", 3, require_action="merchant")

    def test_require_merchant_action_rejects_mismatched_visit_count_and_preserves_default(self):
        self.add_merchant_visits()
        events = self.records[4]["merchant"]["events"]
        del events[3], events[4]
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        compared = analyze([self.probe], "idle", 3)
        self.assertNotIn("merchant.visits", compared["arms"]["both"]["summary"])
        with self.assertRaisesRegex(ValueError, "Merchant visit count for run 'idle-3' is 1, expected 2"):
            analyze([self.probe], "idle", 3, require_action="merchant")

    def add_settings_visits(self):
        for index, record in self.records.items():
            record["settings"] = {
                "supported": True, "startShown": False, "finishShown": False, "overflow": False,
                "events": {1: {"event": "shown", "elapsed": 0.5},
                           2: {"event": "hidden", "elapsed": 1 + ((index - 1) // 3) * 0.25},
                           3: {"event": "shown", "elapsed": 4},
                           4: {"event": "hidden", "elapsed": record["elapsed"]}},
            }

    def add_host_phase_fixture(self, policy):
        labels = ("MERCHANT_SHOW", "MERCHANT_CLOSED") if policy == "merchant" else ("shown", "hidden")
        for index, record in self.records.items():
            action = {"overflow": False,
                      "events": {ordinal: {"event": labels[(ordinal - 1) % 2], "elapsed": seconds}
                                 for ordinal, seconds in enumerate((5, 11, 17, 23), 1)}}
            if policy == "merchant":
                action["support"] = dict.fromkeys(labels, True)
            else:
                action.update(supported=True, startShown=False, finishShown=False)
                if policy == "spellbook":
                    action["surface"] = "player-spells-pane"
                elif policy == "bags":
                    action["surface"] = "ContainerFrameCombinedBags"
            start = record["startWallTime"]
            record.update({policy: action, "seconds": 29, "elapsed": 29.2, "finishWallTime": start + 29})
            record["finish"]["wallTime"] = start + 29
            # The wall readings deliberately disagree with start + frame offset.
            record["samples"] = {offset: {"elapsed": offset, "wallTime": start + offset + 1, "addons": {}}
                                 for offset in range(1, 29)}
            self.write_process(self.process[index - 1], record["runId"], start, (index - 1) // 3 + 1,
                               offsets=range(-1, 31), interior_end=29)
        self.add_window_rows()

    def test_action_host_phases_use_actual_wall_anchors_for_all_action_modes(self):
        for policy in ("settings", "merchant", "spellbook", "bags"):
            with self.subTest(policy=policy):
                self.add_host_phase_fixture(policy)
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                options = dict(require_action=policy)
                core = analyze([self.probe], "idle", 3, self.process, "fixed", **options)
                result = analyze([self.probe], "idle", 3, self.process, "fixed", **options, report_action_phases=True)
                run = result["arms"]["both"]["runs"][0]
                phases = run["hostActionPhases"]
                self.assertEqual(list(phases), ["beforeFirstOpen", "visit1", "betweenVisits1And2", "visit2", "afterLastClose"])
                self.assertEqual([phase["hostSampleCount"] for phase in phases.values()], [2, 3, 3, 3, 3])
                start = self.records[7]["startWallTime"]
                visit = phases["visit1"]
                self.assertEqual((visit["firstGameSampleWallSecond"], visit["lastGameSampleWallSecond"]), (start + 7, start + 11))
                for key, offset in (("firstHostSampleUtc", 8), ("lastHostSampleUtc", 10)):
                    self.assertEqual(visit[key], datetime.fromtimestamp(start + offset, timezone.utc).isoformat())
                self.assertEqual(run["hostAction.visit1.cpuSeconds"], 6)
                self.assertEqual(run["hostAction.visit1.workingSetBytes.start"], 1024)
                self.assertEqual(run["hostAction.visit1.workingSetBytes.end"], 1030)
                self.assertEqual(run["hostAction.visit1.privateBytes.delta"], 6)
                summary = result["arms"]["both"]["summary"]
                self.assertEqual(summary["hostAction.afterLastClose.averageLogicalCores"]["median"], 3)
                self.assertEqual(result["medianDeltas"]["both-minus-disabled"]["hostAction.visit1.averageLogicalCores"], 2)
                self.assertEqual({key: value for key, value in run.items()
                                  if key != "hostActionPhases" and not key.startswith(("hostAction.", "gameAction."))},
                                 core["arms"]["both"]["runs"][0])

    def test_action_host_phases_include_only_observed_profiler_groups_and_counter_deltas(self):
        self.add_host_phase_fixture("settings")
        for record in self.records.values():
            loaded = record["start"]["addons"]
            for offset, sample in record["samples"].items():
                sample["application"] = {"RecentAverageTime": offset / 4, "CountTimeOver5Ms": offset * 2}
                sample["addons"] = {name: {"metrics": {"RecentAverageTime": offset / 8, "CountTimeOver5Ms": offset}}
                                    for name, state in loaded.items() if state["loaded"]}
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process, require_action="settings", report_action_phases=True)
        both = result["arms"]["both"]["runs"][0]
        self.assertEqual(both["gameAction.visit1.application.medianRecentCpuMs"], 2)
        self.assertEqual(both["gameAction.visit1.application.CountTimeOver5MsDelta"], 8)
        self.assertEqual(both["gameAction.visit1.FluxLogistics.medianRecentCpuMs"], 1)
        self.assertEqual(both["gameAction.visit1.FluxLogistics.CountTimeOver5MsDelta"], 4)
        fluxui = result["arms"]["fluxui"]["runs"][0]
        self.assertNotIn("gameAction.visit1.FluxLogistics.medianRecentCpuMs", fluxui)
        self.assertNotIn("gameAction.visit1.FluxLogistics.luaBytes", both)

    def test_action_host_phases_leave_short_or_uncovered_phases_without_metrics(self):
        self.add_host_phase_fixture("settings")
        record = self.records[7]
        # Two in-phase game seconds that are adjacent leave no certain host window.
        original = record["samples"]
        record["samples"] = {index: row for index, row in enumerate(
            (row for elapsed, row in original.items() if not 6 <= elapsed <= 8), 1)}
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process, require_action="settings", report_action_phases=True)
        arm = result["arms"]["both"]
        visit = arm["runs"][0]["hostActionPhases"]["visit1"]
        self.assertEqual((visit["gameSampleCount"], visit["hostSampleCount"]), (2, 0))
        self.assertNotIn("hostAction.visit1.cpuSeconds", arm["runs"][0])
        self.assertNotIn("hostAction.visit1.cpuSeconds", arm["summary"])
        self.assertIn("hostAction.visit2.cpuSeconds", arm["summary"])
        self.assertNotIn("hostAction.visit1.cpuSeconds", result["medianDeltas"]["both-minus-disabled"])

    def test_action_host_phases_require_paired_input_and_valid_sample_order(self):
        self.add_host_phase_fixture("settings")
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        for process, policy in (([], "settings"), (self.process, None)):
            with self.assertRaisesRegex(ValueError, "requires --require-action and paired Windows captures"):
                analyze([self.probe], "idle", 3, process, require_action=policy, report_action_phases=True)
        record = self.records[1]
        record["samples"][2]["wallTime"] -= 3
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, r"Invalid game sample time.*idle-0: samples\.2"):
            analyze([self.probe], "idle", 3, self.process, require_action="settings", report_action_phases=True)

    def test_require_settings_action_combines_with_strict_cpu_memory_and_host(self):
        self.add_settings_visits()
        self.add_memory_endpoints()
        self.add_modern_cpu_samples()
        self.add_window_rows()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        compared = analyze([self.probe], "idle", 3, self.process, "fixed",
                           require_addon_memory=True, require_addon_cpu="modern", require_action="settings")
        self.assertEqual(compared["configuration"]["settingsVisits"], 2)
        for arm, dwell in (("disabled", 1.7), ("fluxui", 1.95), ("both", 2.2)):
            with self.subTest(arm=arm):
                run = compared["arms"][arm]["runs"][0]
                self.assertEqual(run["settings.visits"], 2)
                self.assertAlmostEqual(run["settings.totalDwellSeconds"], dwell)
                self.assertAlmostEqual(run["settings.maxDwellSeconds"], 1.2)
                self.assertIn("host.cpuSeconds", run)
                self.assertIn("heap.startBytes", run)
        script = Path(__file__).resolve().parents[1] / "tools" / "analyze_flux_perf.py"
        cli = subprocess.run([sys.executable, "-B", str(script), "idle", str(self.probe),
                              "--require-action", "settings", "--require-addon-cpu", "modern", "--require-addon-memory"],
                             check=True, capture_output=True, text=True)
        self.assertEqual(json.loads(cli.stdout)["arms"]["both"]["summary"]["settings.visits"]["median"], 2)

        self.add_legacy_cpu_endpoints()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        legacy = analyze([self.probe], "idle", 3, require_addon_cpu="legacy", require_action="settings")
        self.assertEqual(legacy["arms"]["both"]["runs"][0]["FluxLogistics.legacyCpuMsDelta"], 0.5)

    def test_action_time_tolerance_checks_spread_across_all_runs(self):
        self.add_settings_visits()
        self.add_memory_endpoints()
        self.add_modern_cpu_samples()
        self.add_window_rows()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        options = dict(require_addon_memory=True, require_addon_cpu="modern", require_action="settings")
        result = analyze([self.probe], "idle", 3, self.process, "fixed", **options, action_time_tolerance=0.5)
        ranges = result["actionTiming"]["ranges"]
        self.assertEqual(ranges["eventOffsetSeconds"][1], (1, 1.5))
        self.assertEqual(ranges["visitDwellSeconds"][0], (0.5, 1))
        self.assertNotIn("actionTiming", analyze([self.probe], "idle", 3, **options))
        with self.assertRaisesRegex(ValueError, "Settings timing for run 'idle-6', eventOffsetSeconds 2"):
            analyze([self.probe], "idle", 3, **options, action_time_tolerance=0.25)

    def test_action_time_tolerance_also_checks_each_visit_duration(self):
        self.add_merchant_visits()
        for record in self.records.values():
            record["merchant"]["events"][2]["elapsed"] = 1
        events = self.records[4]["merchant"]["events"]
        events[1]["elapsed"] = 0.625
        events[2]["elapsed"] = 0.875
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Merchant timing for run 'idle-3', visitDwellSeconds 1"):
            analyze([self.probe], "idle", 3, require_action="merchant", action_time_tolerance=0.125)
        script = Path(__file__).resolve().parents[1] / "tools" / "analyze_flux_perf.py"
        cli = subprocess.run([sys.executable, "-B", str(script), "idle", str(self.probe),
                              "--require-action", "merchant", "--action-time-tolerance", "0.25"],
                             check=True, capture_output=True, text=True)
        self.assertEqual(json.loads(cli.stdout)["actionTiming"]["ranges"]["visitDwellSeconds"][0], [0.25, 0.5])

    def test_action_time_tolerance_requires_a_policy_and_finite_nonnegative_seconds(self):
        with self.assertRaisesRegex(ValueError, "requires --require-action"):
            analyze([self.probe], "idle", 3, action_time_tolerance=0)
        for invalid in (-1, float("inf"), float("nan"), True):
            with self.subTest(invalid=invalid):
                with self.assertRaisesRegex(ValueError, "finite nonnegative tolerance"):
                    analyze([self.probe], "idle", 3, require_action="settings", action_time_tolerance=invalid)

    def add_action_frame_traces(self, policy):
        labels = ("MERCHANT_SHOW", "MERCHANT_CLOSED") if policy == "merchant" else ("shown", "hidden")
        for record in self.records.values():
            action = {"overflow": False}
            if policy != "merchant":
                action.update(supported=True, startShown=False, finishShown=False)
                anchors = ((1.06, 2), (2.95, 3))
                if policy == "spellbook":
                    action["surface"] = "player-spells-pane"
                elif policy == "bags":
                    action["surface"] = "Baganator_SingleViewBackpackViewFrameblizzard"
                elif policy == "character":
                    action["surface"] = "paper-doll-frame"
            else:
                action["support"] = dict.fromkeys(labels, True)
                anchors = ((1.0, 1), (2.93, 2))
            action["events"] = {n: {"event": event, "elapsed": elapsed, "lastFrameIndex": index}
                                for n, (event, (elapsed, index)) in enumerate(zip(labels, anchors), 1)}
            record[policy] = action
            slow = {
                1: {"index": 2, "previousUpdateSeconds": 0.95, "endSeconds": 1.06, "ms": 100.3},
                2: {"index": 3, "previousUpdateSeconds": 2.91, "endSeconds": 2.95, "ms": 45.1},
                3: {"index": 5, "previousUpdateSeconds": 3.98, "endSeconds": 4.02, "ms": 38.2},
            }
            record.update(frames=5, frameMs={15: 2, 38: 1, 45: 1, 100: 1}, maxFrameMs=100.3)
            record["actionFrames"] = {"version": 1, "thresholdMs": 33, "overflow": False, "firstUpdateSeconds": 0.5,
                                      "slow": slow, "peak": dict(slow[1])}

    def test_strict_action_frame_trace_localizes_observations(self):
        self.add_memory_endpoints()
        self.add_modern_cpu_samples()
        self.add_window_rows()
        for policy in ("settings", "merchant", "spellbook", "bags", "character"):
            with self.subTest(policy=policy):
                self.add_action_frame_traces(policy)
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                options = dict(require_action=policy, require_addon_memory=True, require_addon_cpu="modern")
                old = analyze([self.probe], "idle", 3, **options)
                compared = analyze([self.probe], "idle", 3, self.process, "fixed",
                                   **options, require_action_frames=True)
                prefix = f"{policy}.actionFrames."
                summary = compared["arms"]["both"]["summary"]
                for field in ("slowNearOpen", "slowNearClose", "slowOutsideActions", "peakNearAction"):
                    self.assertEqual(summary[prefix + field]["median"], 1)
                    self.assertNotIn(prefix + field, old["arms"]["both"]["summary"])
                self.assertEqual(summary[prefix + "peakEndSeconds"]["median"], 1.06)

    def test_spellbook_requires_matching_supported_surfaces(self):
        for defect, message in (
            ({"surface": "player-spells-window"}, r"spellbook\.surface must"),
            ({"surface": "spell-book-frame"}, "configuration"),
            ({"supported": False}, r"spellbook\.supported must"),
            ({"finishShown": True}, r"spellbook\.finishShown must"),
        ):
            with self.subTest(defect=defect):
                self.add_action_frame_traces("spellbook")
                self.records[2]["spellbook"].update(defect)
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, require_action="spellbook", require_action_frames=True)

        self.add_action_frame_traces("spellbook")
        for record in self.records.values():
            record["spellbook"]["surface"] = "spell-book-frame"
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, require_action="spellbook", require_action_frames=True)
        self.assertEqual(result["configuration"]["spellbookSurface"], "spell-book-frame")

    def test_bags_require_matching_supported_backpack_frames(self):
        for defect, message in (
            ({"surface": "BankFrame"}, r"bags\.surface must"),
            ({"surface": "Baganator_SingleViewBackpackViewFrameblizzardBg"}, r"bags\.surface must"),
            ({"surface": "Baganator_CategoryViewBackpackViewFrameblizzard"}, "configuration"),
            ({"supported": False}, r"bags\.supported must"),
            ({"startShown": True}, r"bags\.startShown must"),
        ):
            with self.subTest(defect=defect):
                self.add_action_frame_traces("bags")
                self.records[2]["bags"].update(defect)
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, require_action="bags", require_action_frames=True)
        self.add_action_frame_traces("bags")
        for record in self.records.values():
            record["bags"]["surface"] = "FluxCombinedBags"
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, require_action="bags", require_action_frames=True)
        self.assertEqual(result["configuration"]["bagsSurface"], "FluxCombinedBags")

    def test_character_requires_named_paper_doll_and_closed_endpoints(self):
        self.add_action_frame_traces("character")
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, require_action="character", require_action_frames=True)
        self.assertEqual(result["configuration"]["characterSurface"], "paper-doll-frame")
        for defect, message in (
            ({"surface": "character-frame"}, r"character\.surface must"),
            ({"supported": False}, r"character\.supported must"),
            ({"startShown": True}, r"character\.startShown must"),
            ({"finishShown": True}, r"character\.finishShown must"),
        ):
            with self.subTest(defect=defect):
                self.add_action_frame_traces("character")
                self.records[2]["character"].update(defect)
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, require_action="character", require_action_frames=True)

    def test_action_frame_trace_reports_open_before_first_counted_frame(self):
        self.add_action_frame_traces("settings")
        for record in self.records.values():
            record["settings"]["events"][1].update(elapsed=0, lastFrameIndex=0)
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, require_action="settings", require_action_frames=True)
        stats = result["arms"]["disabled"]["runs"][0]
        self.assertEqual(stats["settings.actionFrames.eventsBeforeAnyCountedFrame"], 1)
        self.assertEqual(stats["settings.actionFrames.peakNearAction"], 0)

    def test_action_frame_trace_requires_complete_agreement_with_observed_frames(self):
        for defect, message in (("overflow", "complete version 1"), ("missing", "complete version 1"),
                                ("peak", "missing slow row for the observed peak"),
                                ("histogram", "slow frames disagree"),
                                ("anchor", "invalid event frame anchor"), ("clock", "out of order or out of range")):
            with self.subTest(defect=defect):
                self.add_action_frame_traces("settings")
                bad = self.records[1]
                trace = bad["actionFrames"]
                if defect == "overflow":
                    trace["overflow"] = True
                elif defect == "missing":
                    del bad["actionFrames"]
                elif defect == "peak":
                    trace["peak"]["endSeconds"] = 1.08
                elif defect == "histogram":
                    del trace["slow"][3]
                elif defect == "anchor":
                    bad["settings"]["events"][2]["lastFrameIndex"] = 1
                else:
                    trace["slow"][2]["previousUpdateSeconds"] = 1
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, f"frame trace for run 'idle-0': .*{message}"):
                    analyze([self.probe], "idle", 3, require_action="settings", require_action_frames=True)
        with self.assertRaisesRegex(ValueError, "requires --require-action"):
            analyze([self.probe], "idle", 3, require_action_frames=True)

    def test_require_settings_action_rejects_unknown_or_open_endpoints(self):
        for key, value in (("supported", False), ("supported", None), ("startShown", True), ("startShown", None),
                           ("finishShown", True), ("finishShown", 0), ("finishShown", None)):
            with self.subTest(key=key, value=value):
                self.add_settings_visits()
                self.records[1]["settings"][key] = value
                source = lua(self.records).replace("=none", "=nil")
                self.probe.write_text(f"FluxPerfProbeDB = {source}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, rf"run 'idle-0': settings\.{key} must"):
                    analyze([self.probe], "idle", 3, require_action="settings")

    def test_require_settings_action_rejects_missing_incomplete_or_mismatched_visits(self):
        with self.assertRaisesRegex(ValueError, "run 'idle-0': settings capture is missing"):
            analyze([self.probe], "idle", 3, require_action="settings")
        for intent, error in (("zero", "at least one complete visit"), ("incomplete", "complete open/close pairs"),
                              ("overflow", r"settings\.overflow must be false"),
                              ("bad sequence", r"settings\.events\.2.event must be hidden"),
                              ("bad time", r"settings\.events\.4.elapsed must be finite"),
                              ("mismatch", "Settings visit count for run 'idle-3' is 1, expected 2")):
            with self.subTest(intent=intent):
                self.add_settings_visits()
                settings = self.records[4]["settings"]
                events = settings["events"]
                if intent == "zero":
                    events.clear()
                elif intent == "incomplete":
                    del events[4]
                elif intent == "overflow":
                    settings["overflow"] = True
                elif intent == "bad sequence":
                    events[2]["event"] = "shown"
                elif intent == "bad time":
                    events[4]["elapsed"] = 5.21
                else:
                    del events[3], events[4]
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, error):
                    analyze([self.probe], "idle", 3, require_action="settings")

    def test_require_addon_cpu_modern_accepts_all_arms_and_late_completion(self):
        self.add_modern_cpu_samples()
        self.add_memory_endpoints()
        self.records[7]["elapsed"] = 6.25
        self.records[7]["finishWallTime"] += 1
        self.records[7]["finish"]["wallTime"] += 1
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        compared = analyze([self.probe], "idle", 3, self.process,
                           require_addon_memory=True, require_addon_cpu="modern")
        for arm, expected in (("disabled", ()), ("fluxui", TARGETS[:1]), ("both", TARGETS)):
            with self.subTest(arm=arm):
                run = compared["arms"][arm]["runs"][0]
                self.assertEqual((run["application.medianRecentCpuMs"], run["allAddons.medianRecentCpuMs"]), (0, 0.125))
                self.assertIn("host.cpuSeconds", run)
                self.assertIn("heap.startBytes", run)
                for name in TARGETS:
                    key = f"{name}.medianRecentCpuMs"
                    if name in expected:
                        self.assertEqual(run[key], 0.25)
                    else:
                        self.assertNotIn(key, run)
        self.assertEqual(compared["arms"]["both"]["runs"][0]["window.seconds"], 6.25)

        script = Path(__file__).resolve().parents[1] / "tools" / "analyze_flux_perf.py"
        cli = subprocess.run([sys.executable, str(script), "idle", str(self.probe), "--require-addon-cpu", "modern"],
                             check=True, capture_output=True, text=True)
        self.assertEqual(json.loads(cli.stdout)["arms"]["both"]["summary"]["FluxLogistics.medianRecentCpuMs"]["median"],
                         0.25)

    def test_require_addon_cpu_modern_rejects_empty_samples(self):
        analyze([self.probe], "idle", 3)
        with self.assertRaisesRegex(ValueError, r"Missing native CPU evidence.*idle-0.*samples.*periodic sample"):
            analyze([self.probe], "idle", 3, require_addon_cpu="modern")

    def test_require_addon_cpu_modern_rejects_missing_interior_sample_fields(self):
        self.add_modern_cpu_samples()
        sample = self.records[7]["samples"][2]
        fields = ((sample["application"], "application"), (sample["allAddons"], "allAddons"),
                  (sample["addons"][TARGETS[0]]["metrics"], f"addons.{TARGETS[0]}.metrics"),
                  (sample["addons"][TARGETS[1]]["metrics"], f"addons.{TARGETS[1]}.metrics"))
        for row, name in fields:
            with self.subTest(name=name):
                value = row.pop("RecentAverageTime")
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                analyze([self.probe], "idle", 3)
                with self.assertRaisesRegex(ValueError, rf"Missing native CPU evidence.*idle-6.*samples\.2\.{name}\.RecentAverageTime"):
                    analyze([self.probe], "idle", 3, require_addon_cpu="modern")
                row["RecentAverageTime"] = value

    def test_require_addon_cpu_modern_rejects_invalid_sample_values(self):
        self.add_modern_cpu_samples()
        for value in (-1, True, "0.25", "1e309"):
            with self.subTest(value=value):
                self.records[7]["samples"][2]["application"]["RecentAverageTime"] = value
                source = lua(self.records).replace('"1e309"', "1e309")
                self.probe.write_text(f"FluxPerfProbeDB = {source}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, r"Invalid native CPU evidence.*idle-6.*samples\.2.*application.*finite nonnegative"):
                    analyze([self.probe], "idle", 3, require_addon_cpu="modern")

    def test_require_addon_cpu_legacy_checks_only_loaded_targets(self):
        self.add_legacy_cpu_endpoints()
        self.records[4]["finish"]["addons"][TARGETS[0]]["legacyCpuMs"] = 1.5
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        compared = analyze([self.probe], "idle", 3, self.process, require_addon_cpu="legacy")
        self.assertNotIn("_FluxUI.legacyCpuMsDelta", compared["arms"]["disabled"]["runs"][0])
        self.assertNotIn("FluxLogistics.legacyCpuMsDelta", compared["arms"]["fluxui"]["runs"][0])
        self.assertEqual(compared["arms"]["fluxui"]["runs"][0]["_FluxUI.legacyCpuMsDelta"], 0)
        self.assertEqual(compared["arms"]["both"]["runs"][0]["FluxLogistics.legacyCpuMsDelta"], 0.5)

    def test_require_addon_cpu_legacy_rejects_bad_endpoints(self):
        self.add_legacy_cpu_endpoints()
        sample = self.records[7]["finish"]["addons"][TARGETS[1]]
        sample.pop("legacyCpuMs")
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, r"Missing native CPU evidence.*idle-6.*finish\.addons\.FluxLogistics\.legacyCpuMs"):
            analyze([self.probe], "idle", 3, require_addon_cpu="legacy")

        for value, error in ((-1, "finite nonnegative"), (True, "finite nonnegative"), (1, "less than its start")):
            with self.subTest(value=value):
                sample["legacyCpuMs"] = value
                self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
                with self.assertRaisesRegex(ValueError, rf"Invalid native CPU evidence.*idle-6.*finish\.addons\.FluxLogistics\.legacyCpuMs.*{error}"):
                    analyze([self.probe], "idle", 3, require_addon_cpu="legacy")

    def test_require_addon_cpu_validates_requested_and_elapsed_duration(self):
        self.add_modern_cpu_samples()
        self.add_legacy_cpu_endpoints()
        record = self.records[7]
        for policy in ("modern", "legacy"):
            record["elapsed"] = 2.5
            self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
            analyze([self.probe], "idle", 3)
            with self.assertRaisesRegex(ValueError, r"Incomplete native CPU capture.*idle-6.*elapsed 2.5.*requested seconds 5"):
                analyze([self.probe], "idle", 3, require_addon_cpu=policy)
            record["elapsed"] = 5.2
            for field, value in (("seconds", 0), ("elapsed", -1), ("seconds", "1e309"), ("elapsed", True)):
                with self.subTest(policy=policy, field=field, value=value):
                    original = record[field]
                    record[field] = value
                    source = lua(self.records).replace('"1e309"', "1e309")
                    self.probe.write_text(f"FluxPerfProbeDB = {source}", encoding="utf-8")
                    with self.assertRaisesRegex(ValueError, rf"Invalid native CPU evidence.*idle-6.*{field}.*finite positive"):
                        analyze([self.probe], "idle", 3, require_addon_cpu=policy)
                    record[field] = original

    def test_compare_cap_activation_separately_from_configured_limits(self):
        for record in self.records.values():
            for endpoint in (record["start"], record["finish"]):
                endpoint.update(maxFPS="120", maxFPSBk="30", useMaxFPS="1", useMaxFPSBk="0")
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process)
        self.assertEqual(result["configuration"]["start"]["useMaxFPSBk"], "0")

        self.records[1]["finish"]["useMaxFPSBk"] = "1"
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "cap, resize events"):
            analyze([self.probe], "idle", 3, self.process)

    def test_compare_saved_histogram_with_implicit_holes_and_explicit_bins(self):
        source = self.probe.read_text(encoding="utf-8")
        source = source.replace('["frameMs"]={[15]=2}', '["frameMs"]={nil,nil,nil,1,nil,[104]=1}')
        source = source.replace('["maxFrameMs"]=15.9', '["maxFrameMs"]=104.3')
        self.probe.write_text(source, encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process)
        stats = result["arms"]["both"]["runs"][0]
        self.assertEqual(stats["frame.p50LowerBoundMs"], 4)
        self.assertEqual(stats["frame.p95LowerBoundMs"], 104)
        self.assertEqual(stats["frame.countAtLeast100Ms"], 1)
        self.assertEqual(stats["hostCapture"]["runId"], "idle-6")

    def test_compare_powershell_utc_timestamps_at_the_interior_window_edges(self):
        start = 1_800_000_000
        self.write_process(self.process[0], "idle-0", start, 1, fractional_digits="0000007")
        result = analyze([self.probe], "idle", 3, self.process)
        run = result["arms"]["disabled"]["runs"][0]
        self.assertEqual((run["host.sampleCount"], run["host.seconds"], run["host.cpuSeconds"]), (4, 3, 3))
        for field, offset in (("firstSampleUtc", 1), ("lastSampleUtc", 4)):
            stamp = datetime.fromtimestamp(start + offset, timezone.utc).strftime("%Y-%m-%dT%H:%M:%S")
            self.assertEqual(run["hostCapture"][field], stamp + ".0000007+00:00")

    def test_reject_invalid_or_non_utc_powershell_timestamps(self):
        with self.assertRaisesRegex(ValueError, "timestamps must be UTC"):
            utc_time("2026-12-05T19:01:50.1398651+01:00")
        for stamp in ("2026-02-31T19:01:50.1398651Z", "2026-12-05T19:01:50.139865xZ"):
            with self.subTest(stamp=stamp):
                with self.assertRaises(ValueError):
                    utc_time(stamp)

    def add_resize_observations(self):
        for index, record in self.records.items():
            resize = record["resize"] = {"events": {
                "DISPLAY_SIZE_CHANGED": {"supported": True, "count": 2, "firstSeconds": 1, "lastSeconds": 2},
                "UI_SCALE_CHANGED": {"supported": False, "count": 0},
            }}
            if index > 3:
                resize["borderStart"] = {"version": "fixture-border", "passes": 4, "solves": 2}
                resize["borderFinish"] = {"version": "fixture-border", "passes": 7, "solves": 3}

    def test_compare_resize_observations_and_only_report_available_border_counters(self):
        self.add_resize_observations()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process)
        self.assertEqual(result["configuration"]["resizeEvents"], {"DISPLAY_SIZE_CHANGED": True, "UI_SCALE_CHANGED": False})
        both = result["arms"]["both"]
        self.assertEqual(both["runs"][0]["borderVersion"], "fixture-border")
        self.assertEqual(both["summary"]["border.solvesDelta"]["median"], 1)
        self.assertEqual(both["summary"]["resize.DISPLAY_SIZE_CHANGED.count"]["median"], 2)
        self.assertNotIn("resize.UI_SCALE_CHANGED.count", both["summary"])
        self.assertNotIn("border.solvesDelta", result["arms"]["disabled"]["summary"])
        self.assertNotIn("borderVersion", both["summary"])

    def test_compare_timed_peak_with_equal_event_timestamps_and_complete_pass_coverage(self):
        self.add_resize_observations()
        for index, record in self.records.items():
            resize = record["resize"]
            resize["timingRequested"] = True
            resize["events"]["DISPLAY_SIZE_CHANGED"]["lastSeconds"] = 1
            peak = resize["peakFrame"] = {"index": 2, "endSeconds": 1, "events": {
                "DISPLAY_SIZE_CHANGED": {"beforeCount": 1, "beforeSeconds": 1, "afterSeconds": 1},
                "UI_SCALE_CHANGED": {"beforeCount": 0},
            }}
            if index > 3:
                resize["borderTiming"] = {"groups": 2, "passes": 3, "measured": 2,
                                          "totalMs": 14.5, "maxMs": 12.5, "complete": True}
                peak["borderTiming"] = {"groups": 1, "passes": 2, "measured": 1,
                                        "totalMs": 12.5, "maxMs": 12.5}
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        results = analyze([self.probe], "idle", 3)
        run = results["arms"]["both"]["runs"][0]
        self.assertEqual(run["resize.peakFrame.DISPLAY_SIZE_CHANGED.secondsSincePrevious"], 0)
        self.assertEqual(run["resize.peakFrame.DISPLAY_SIZE_CHANGED.secondsUntilNext"], 0)
        self.assertEqual(run["resize.peakFrame.borderTiming.measuredWallMs"], 12.5)
        self.assertEqual(run["border.timing.measuredWallMs"], 14.5)
        self.assertNotIn("border.timing.measuredWallMs", results["arms"]["disabled"]["runs"][0])

        self.records[4]["resize"]["borderTiming"]["passes"] = 2
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "timing disagrees with the captured passes"):
            analyze([self.probe], "idle", 3)

        self.records[4]["resize"]["borderTiming"]["complete"] = False
        del self.records[1]["resize"]["peakFrame"]["events"]["DISPLAY_SIZE_CHANGED"]["afterSeconds"]
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Invalid event after the resize peak frame"):
            analyze([self.probe], "idle", 3)

    def test_reject_mismatched_resize_support_or_capture_mode(self):
        self.add_resize_observations()
        first = self.records[1]
        old = first.pop("resize")
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "resize events or other-addon configuration differs"):
            analyze([self.probe], "idle", 3)
        first["resize"] = old
        old["events"]["UI_SCALE_CHANGED"]["supported"] = True
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "resize events or other-addon configuration differs"):
            analyze([self.probe], "idle", 3)

    def test_compare_resize_phase_timing_and_reject_overstated_coverage(self):
        self.add_resize_observations()
        for index, record in self.records.items():
            resize = record["resize"]
            resize.update(timingRequested=True, phaseRequested=True)
            peak = resize["peakFrame"] = {"index": 2, "endSeconds": 2, "events": {
                "DISPLAY_SIZE_CHANGED": {"beforeCount": 2, "beforeSeconds": 2},
                "UI_SCALE_CHANGED": {"beforeCount": 0},
            }}
            if index > 3:
                resize["borderTiming"] = {"groups": 2, "passes": 3, "measured": 2,
                                          "totalMs": 20, "maxMs": 12, "complete": True}
                resize["phaseTiming"] = {"groups": 2, "ms": {"geometry": 9, "solve": 9, "other": 2},
                                         "complete": True}
                peak["borderTiming"] = {"groups": 1, "passes": 2, "measured": 1, "totalMs": 12, "maxMs": 12}
                peak["phaseTiming"] = {"groups": 1, "ms": {"geometry": 6, "solve": 5, "other": 1}}
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3)
        run = result["arms"]["both"]["runs"][0]
        self.assertEqual(run["border.phaseTiming.solveMs"], 9)
        self.assertEqual(run["resize.peakFrame.phaseTiming.geometryMs"], 6)
        self.assertNotIn("border.phaseTiming.groups", result["arms"]["disabled"]["runs"][0])

        self.records[4]["resize"]["phaseTiming"]["ms"]["solve"] = 8
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "phases disagree with border timing coverage"):
            analyze([self.probe], "idle", 3)

        self.records[4]["resize"]["phaseTiming"]["ms"]["solve"] = 9
        self.records[4]["resize"]["peakFrame"]["phaseTiming"]["ms"] = {"geometry": 10, "solve": 2}
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "peak-frame phases exceed the resize totals"):
            analyze([self.probe], "idle", 3)

    def test_reject_reset_border_counter_and_mismatched_versions(self):
        self.add_resize_observations()
        row = self.records[4]["resize"]
        row["borderFinish"]["solves"] = 1
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "resetting border counter solves"):
            analyze([self.probe], "idle", 3)
        row["borderFinish"]["solves"] = 3
        row["borderStart"]["version"] = row["borderFinish"]["version"] = "different-border"
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Border renderer version differs"):
            analyze([self.probe], "idle", 3)

    def test_reject_duplicate_missing_and_unpaired_runs(self):
        with self.assertRaisesRegex(ValueError, "Duplicate process capture"):
            analyze([self.probe], "idle", 3, [*self.process, self.process[0]])
        with self.assertRaisesRegex(ValueError, "Expected a unique process capture"):
            analyze([self.probe], "idle", 3, self.process[1:])
        extra = self.folder / "extra.csv"
        self.write_process(extra, "other-scenario", 1_800_000_000, 1)
        with self.assertRaisesRegex(ValueError, "No matching probe run"):
            analyze([self.probe], "idle", 3, [*self.process, extra])

    def test_reject_wrong_build_mixed_process_and_partial_window(self):
        for overrides, message in (
            ({"version": "1.60.1.70000"}, "executable build differs"),
            ({"corrupt_pid": True}, "identity changes"),
            ({"offsets": range(2, 7)}, "does not bracket"),
        ):
            with self.subTest(message=message):
                self.write_process(self.process[0], "idle-0", 1_800_000_000, 1, **overrides)
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, self.process)

    def add_window_rows(self, edited=None):
        for path in self.process:
            with path.open(encoding="utf-8-sig", newline="") as source:
                rows = list(csv.DictReader(source))
            for index, row in enumerate(rows):
                row.update(windowHandle=85005584, windowForeground=False, windowIsVisible=True,
                           windowMinimized=False, windowClientWidth=1890, windowClientHeight=993)
                if edited:
                    edited(path, index, row)
            with path.open("w", encoding="utf-8-sig", newline="") as out:
                writer = csv.DictWriter(out, fieldnames=rows[0])
                writer.writeheader()
                writer.writerows(rows)

    def add_background_rows(self, edited=None):
        def background(path, index, row):
            row.update(processId=1234, processStartUtc="2026-01-01T00:00:00.1234567Z",
                       windowClientWidth=1920, windowClientHeight=1080, foregroundProcessId=5678)
            if edited:
                edited(path, index, row)

        self.add_window_rows(background)

    def test_background_compares_full_brackets_and_retains_interior_metrics(self):
        def outside(path, index, row):
            if index == 0:
                row.update(windowForeground=True, foregroundProcessId=1234)

        self.add_background_rows(outside)
        result = analyze([self.probe], "idle", 3, self.process, window_check="background")
        run = result["arms"]["both"]["runs"][0]
        self.assertEqual((run["host.cpuSeconds"], run["host.sampleCount"], run["host.privateBytes.end"]), (12, 5, 2015))
        window = run["hostCapture"]["window"]
        self.assertEqual(window["clientAreas"], [(1920, 1080)])
        self.assertFalse(window["foreground"])
        self.assertEqual(window["backgroundBracket"]["sampleCount"], 7)

    def test_background_requires_foreground_owner_even_at_uncertain_boundaries(self):
        self.add_window_rows()
        with self.assertRaisesRegex(ValueError, "needs -TrackWindow columns"):
            analyze([self.probe], "idle", 3, self.process, window_check="background")
        for index, owner in ((1, 1234), (7, 1234), (2, 0), (3, -1)):
            with self.subTest(index=index, owner=owner):
                def edit(path, offset, row):
                    if path == self.process[0] and offset == index:
                        row["foregroundProcessId"] = owner

                self.add_background_rows(edit)
                analyze([self.probe], "idle", 3, self.process, window_check="fixed")
                with self.assertRaisesRegex(ValueError, "sampled foreground owner.*idle-0"):
                    analyze([self.probe], "idle", 3, self.process, window_check="background")

    def test_background_requires_coverage_and_keeps_each_clock_gap_bounded(self):
        for offsets, message in ((range(1, 7), "full possible probe interval"),
                                 (range(-1, 6), "full possible probe interval"),
                                 ([-1, 0, 1, 2, 4, 5, 6], "background host sample gap")):
            with self.subTest(offsets=offsets):
                self.write_process(self.process[0], "idle-0", 1_800_000_000, 1, offsets=offsets)
                self.add_background_rows()
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, self.process, window_check="background")

        for clock in ("qpcTicks", "timeUtc"):
            with self.subTest(clock=clock):
                self.write_process(self.process[0], "idle-0", 1_800_000_000, 1)

                def gap(path, index, row):
                    if path == self.process[0] and index == 4:
                        if clock == "qpcTicks":
                            row[clock] = int(row[clock]) + 6_000_000
                        else:
                            row[clock] = row[clock].replace("+00:00", ".6000000+00:00")

                self.add_background_rows(gap)
                with self.assertRaisesRegex(ValueError, "background host sample gap"):
                    analyze([self.probe], "idle", 3, self.process, window_check="background")

    def test_background_requires_single_epoch_and_window_matching_game_viewport(self):
        for field, value, message in (("processId", 5555, "different processes"),
                                      ("processStartUtc", "2026-01-01T00:00:00.1234568Z", "different processes"),
                                      ("qpcFrequency", 12_000_000, "different processes"),
                                      ("windowHandle", 6789, "different processes, window handles"),
                                      ("windowClientWidth", 1919, "host viewport differs")):
            with self.subTest(field=field):
                self.write_process(self.process[4], "idle-4", 1_800_000_080, 2)

                def edit(path, index, row):
                    if path == self.process[4]:
                        row[field] = value

                self.add_background_rows(edit)
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, self.process, window_check="background")

    def test_background_rejects_overlapping_possible_windows(self):
        second = self.records[2]
        start = 1_800_000_005
        second["startWallTime"], second["finishWallTime"] = start, start + 5
        second["start"]["wallTime"], second["finish"]["wallTime"] = start, start + 5
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        self.write_process(self.process[1], "idle-1", start, 1)
        self.add_background_rows()
        with self.assertRaisesRegex(ValueError, "Possible background probe intervals overlap"):
            analyze([self.probe], "idle", 3, self.process, window_check="background")

    def test_require_measured_window_when_requested(self):
        with self.assertRaisesRegex(ValueError, "requires process captures"):
            analyze([self.probe], "idle", 3, window_check="fixed")
        with self.assertRaisesRegex(ValueError, "needs -TrackWindow columns"):
            analyze([self.probe], "idle", 3, self.process, window_check="fixed")
        self.add_window_rows()
        result = analyze([self.probe], "idle", 3, self.process, window_check="fixed")
        window = result["arms"]["both"]["runs"][0]["hostCapture"]["window"]
        self.assertEqual(window, {"handle": 85005584, "foreground": False, "clientAreas": [(1890, 993)]})

    def test_validate_interior_focus_and_client_area(self):
        def resize(path, index, row):
            if path == self.process[0] and index == 4:
                row["windowClientWidth"] = 1698

        self.add_window_rows(resize)
        with self.assertRaisesRegex(ValueError, "changed within fixed-window probe run idle-0"):
            analyze([self.probe], "idle", 3, self.process, window_check="fixed")
        probe = analyze([self.probe], "idle", 3, self.process, window_check="focus")
        window = probe["arms"]["disabled"]["runs"][0]["hostCapture"]["window"]
        self.assertEqual(window["clientAreas"], [(1698, 993), (1890, 993)])

        def focus_change(path, index, row):
            if path == self.process[0] and index == 4:
                row["windowForeground"] = True

        self.add_window_rows(focus_change)
        with self.assertRaisesRegex(ValueError, "focus.*state differs within probe run idle-0"):
            analyze([self.probe], "idle", 3, self.process, window_check="focus")

    def test_reject_focus_or_fixed_client_area_difference_between_runs(self):
        for field, value, mode in (("windowForeground", True, "focus"), ("windowClientWidth", 1698, "fixed")):
            with self.subTest(field=field):
                def edit(path, index, row):
                    if path == self.process[0]:
                        row[field] = value

                self.add_window_rows(edit)
                with self.assertRaisesRegex(ValueError, "differs between process captures"):
                    analyze([self.probe], "idle", 3, self.process, window_check=mode)

    def test_resize_requires_observed_change_and_restoration_in_probe_window(self):
        for variant in ("fixed", "outside", "unrestored"):
            with self.subTest(variant=variant):
                def edit(path, index, row):
                    if variant == "outside" and index == 0 or variant == "unrestored" and index >= 3:
                        row["windowClientWidth"] = 1872

                self.add_window_rows(edit)
                with self.assertRaisesRegex(ValueError, "do not show a client-area change and restoration"):
                    analyze([self.probe], "idle", 3, self.process, window_check="resize")

    def test_resize_matches_observed_client_area_sequence(self):
        def resize(path, index, row):
            # Interior samples span indices 2 through 6. Dwell samples can vary.
            if index == 3 or index == 4 and path != self.process[0]:
                row.update(windowClientWidth=1872, windowClientHeight=984)

        self.add_window_rows(resize)
        probe = analyze([self.probe], "idle", 3, self.process, window_check="resize")
        window = probe["arms"]["disabled"]["runs"][0]["hostCapture"]["window"]
        self.assertEqual(window["clientAreaSequence"], [(1890, 993), (1872, 984), (1890, 993)])

        def different_order(path, index, row):
            if index in (3, 4):
                sizes = (1848, 1872) if path == self.process[0] else (1872, 1848)
                row["windowClientWidth"] = sizes[index - 3]

        self.add_window_rows(different_order)
        with self.assertRaisesRegex(ValueError, "client-area sequence differs between process captures"):
            analyze([self.probe], "idle", 3, self.process, window_check="resize")

    def add_background_resize_rows(self, edited=None):
        def resize(path, index, row):
            if index in (3, 4):
                row.update(windowClientWidth=1902, windowClientHeight=1071)
            if edited:
                edited(path, index, row)

        self.add_background_rows(resize)

    def test_background_resize_compares_matched_geometry_and_native_events(self):
        self.add_resize_observations()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        self.add_background_resize_rows()
        result = analyze([self.probe], "idle", 3, self.process, window_check="background-resize")
        self.assertEqual(result["configuration"]["resizeEventCounts"],
                         {"DISPLAY_SIZE_CHANGED": 2, "UI_SCALE_CHANGED": None})
        for arm in result["arms"].values():
            run = arm["runs"][0]
            window = run["hostCapture"]["window"]
            self.assertFalse(window["foreground"])
            self.assertEqual(window["clientAreaSequence"], [(1920, 1080), (1902, 1071), (1920, 1080)])
            self.assertEqual(window["backgroundBracket"]["sampleCount"], 7)
            self.assertEqual(run["host.sampleCount"], 5)

    def test_background_resize_rejects_unproven_or_extra_geometry(self):
        self.add_resize_observations()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        for variant in ("extra", "one changed sample", "outside"):
            with self.subTest(variant=variant):
                def edit(path, index, row):
                    if path != self.process[0]:
                        return
                    if variant == "extra" and index == 1:
                        row["windowClientWidth"] = 1880
                    if (variant == "one changed sample" and index == 4
                            or variant == "outside" and index in (3, 4)):
                        row.update(windowClientWidth=1920, windowClientHeight=1080)
                    if variant == "outside" and index in (1, 2):
                        row.update(windowClientWidth=1902, windowClientHeight=1071)

                self.add_background_resize_rows(edit)
                with self.assertRaisesRegex(ValueError, "client-area change"):
                    analyze([self.probe], "idle", 3, self.process, window_check="background-resize")

    def test_background_resize_keeps_foreground_and_native_viewport_checks(self):
        self.add_resize_observations()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        for variant, message in (("foreground", "sampled foreground owner"),
                                 ("viewport", "host viewport differs"),
                                 ("epoch", "different processes")):
            with self.subTest(variant=variant):
                def edit(path, index, row):
                    if path != self.process[0]:
                        return
                    if variant == "foreground" and index == 7:
                        row["foregroundProcessId"] = 0
                    if variant == "viewport":
                        row["windowClientWidth"] = int(row["windowClientWidth"]) + 1
                    if variant == "epoch":
                        row["processStartUtc"] = "2026-01-02T00:00:00.1234567Z"

                self.add_background_resize_rows(edit)
                with self.assertRaisesRegex(ValueError, message):
                    analyze([self.probe], "idle", 3, self.process, window_check="background-resize")

    def test_background_resize_requires_recorded_and_matching_display_counts(self):
        self.add_background_resize_rows()
        with self.assertRaisesRegex(ValueError, "needs two observed display-size events"):
            analyze([self.probe], "idle", 3, self.process, window_check="background-resize")
        self.add_resize_observations()
        self.records[1]["resize"]["events"]["DISPLAY_SIZE_CHANGED"]["count"] = 3
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "resize events or other-addon configuration differs"):
            analyze([self.probe], "idle", 3, self.process, window_check="background-resize")

    def add_resize_boundary_observations(self):
        self.add_resize_observations()
        for record in self.records.values():
            record["resize"]["boundaryFrames"] = {
                "version": 1, "beforeSeconds": 0.25, "afterSeconds": 0.75,
                "supported": True, "complete": True,
                "windows": {
                    1: {"eventSeconds": 1, "beforeCovered": True, "afterCovered": True,
                        "peak": {"index": 1, "previousUpdateSeconds": 0.9, "endSeconds": 1.1, "ms": 15}},
                    2: {"eventSeconds": 2, "beforeCovered": True, "afterCovered": True,
                        "peak": {"index": 2, "previousUpdateSeconds": 1.9, "endSeconds": 2.1, "ms": 15.9}},
                },
            }

    def test_resize_boundary_peaks_report_independent_windows(self):
        self.add_resize_boundary_observations()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3)
        self.assertEqual(result["configuration"]["resizeBoundaryVersion"], 1)
        run = result["arms"]["both"]["runs"][0]
        self.assertEqual(run["resize.boundary.complete"], 1)
        self.assertEqual(run["resize.boundary.1.peakMs"], 15)
        self.assertEqual(run["resize.boundary.2.peakMs"], 15.9)
        self.assertEqual(run["resize.boundary.2.eventSeconds"], 2)

    def test_incomplete_resize_boundaries_do_not_report_peaks(self):
        self.add_resize_boundary_observations()
        for record in self.records.values():
            trace = record["resize"]["boundaryFrames"]
            trace["complete"] = False
            trace["windows"].clear()
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3)
        run = result["arms"]["disabled"]["runs"][0]
        self.assertEqual((run["resize.boundary.complete"], run["resize.boundary.windows"]), (0, 0))
        self.assertNotIn("resize.boundary.1.peakMs", run)

    def test_resize_boundaries_reject_mixed_modes_and_unproven_peaks(self):
        self.add_resize_boundary_observations()
        resize = self.records[1]["resize"]
        trace = resize.pop("boundaryFrames")
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "resize events or other-addon configuration differs"):
            analyze([self.probe], "idle", 3)
        resize["boundaryFrames"] = trace
        trace["windows"][1]["peak"]["endSeconds"] = 0.7
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Invalid resize boundary peak frame interval"):
            analyze([self.probe], "idle", 3)


    @staticmethod
    def profession_record(interface=16001, surface="modern-crafting"):
        return {
            "start": {},
            "interface": interface,
            "elapsed": 8.0,
            "profession": {
                "surface": surface,
                "startShown": False,
                "finishShown": False,
                "supported": True,
                "overflow": False,
                "events": {
                    1: {"event": "shown", "elapsed": 2.0},
                    2: {"event": "hidden", "elapsed": 5.0},
                },
            },
        }

    def test_profession_visit_matches_native_surface(self):
        for interface, surface in (
            (16001, "modern-crafting"),
            (120105, "modern-crafting"),
            (120107, "modern-crafting"),
            (50504, "classic-tradeskill"),
            (50504, "classic-craft"),
            (20506, "classic-craft"),
            (11509, "classic-craft"),
        ):
            with self.subTest(interface=interface, surface=surface):
                record = self.profession_record(interface, surface)
                observed = require_action_evidence(record, "profession")
                self.assertEqual(observed["profession.visits"], 1)
                self.assertEqual(observed["profession.totalDwellSeconds"], 3.0)

    def test_profession_visit_rejects_unqualified_surface_or_action(self):
        changes = (
            ("surface", "classic-craft"),
            ("surface", []),
            ("startShown", True),
            ("finishShown", True),
            ("supported", False),
            ("overflow", True),
            ("events", {1: {"event": "shown", "elapsed": 2.0}}),
            ("events", {1: {"event": "shown", "elapsed": 0.0}, 2: {"event": "hidden", "elapsed": 5.0}}),
            ("events", {1: {"event": "shown", "elapsed": 2.0}, 2: {"event": "hidden", "elapsed": 8.0}}),
            ("events", {1: {"event": "shown", "elapsed": 2.0}, 2: {"event": "hidden", "elapsed": 2.0}}),
            ("events", {1: {"event": "shown", "elapsed": 2.0}, 2: {"event": "hidden", "elapsed": 3.0},
                        3: {"event": "shown", "elapsed": 4.0}, 4: {"event": "hidden", "elapsed": 5.0}}),
        )
        for field, value in changes:
            with self.subTest(field=field, value=value):
                record = self.profession_record()
                record["profession"][field] = value
                with self.assertRaises(ValueError):
                    require_action_evidence(record, "profession")
        with self.assertRaisesRegex(ValueError, "must match the pinned client"):
            require_action_evidence(self.profession_record(16001.0), "profession")

    def test_profession_visit_joins_three_load_states(self):
        for record in self.records.values():
            record["profession"] = self.profession_record()["profession"]
            record["profession"]["events"][2]["elapsed"] = 4.0
        self.probe.write_text(f"FluxPerfProbeDB = {lua(self.records)}", encoding="utf-8")
        result = analyze([self.probe], "idle", 3, self.process, require_action="profession",
                         action_time_tolerance=0.25)
        self.assertEqual(result["configuration"]["professionSurface"], "modern-crafting")
        self.assertEqual({name: len(result["arms"][name]["runs"]) for name in ("disabled", "fluxui", "both")},
                         {"disabled": 3, "fluxui": 3, "both": 3})


if __name__ == "__main__":
    unittest.main()
