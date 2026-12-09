"""Compare three load states from FluxPerfProbe SavedVariables without running Lua."""

import argparse
import csv
import json
import math
import re
import statistics
from bisect import bisect_left, bisect_right
from datetime import datetime, timedelta, timezone
from itertools import groupby
from pathlib import Path


NUMBER = r"-?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?"
TOKEN = re.compile(rf'\s+|--[^\n]*|"(?:\\[\s\S]|[^"\\])*"|{NUMBER}|[A-Za-z_]\w*|[{{}}\[\]=,;]')
ESCAPE = re.compile(r"\\(\d{1,3}|.)", re.DOTALL)
ESCAPED = {"a": "\a", "b": "\b", "f": "\f", "n": "\n", "r": "\r", "t": "\t", "v": "\v"}
TARGETS = ("_FluxUI", "FluxLogistics")
ARMS = {(False, False): "disabled", (True, False): "fluxui", (True, True): "both"}
WINDOW_FLAGS = ("windowForeground", "windowIsVisible", "windowMinimized")
WINDOW_NUMBERS = ("windowHandle", "windowClientWidth", "windowClientHeight")
BACKGROUND_WINDOW_CHECKS = ("background", "background-resize")
RESIZE_WINDOW_CHECKS = ("resize", "background-resize")
WINDOW_CHECKS = ("fixed", "focus", "resize", *BACKGROUND_WINDOW_CHECKS)
HOST_MEMORY_FIELDS = ("workingSetBytes", "privateBytes")
RESIZE_EVENTS = ("DISPLAY_SIZE_CHANGED", "UI_SCALE_CHANGED")
ACTION_EVENTS = {
    "merchant": ("MERCHANT_SHOW", "MERCHANT_CLOSED"),
    "settings": ("shown", "hidden"),
    "spellbook": ("shown", "hidden"),
    "bags": ("shown", "hidden"),
    "character": ("shown", "hidden"),
    "profession": ("shown", "hidden"),
}
SPELLBOOK_SURFACES = ("player-spells-pane", "spell-book-frame")
PROFESSION_INTERFACES = {
    "modern-crafting": frozenset((120105, 120107, 16001)),
    "classic-tradeskill": frozenset((50504, 20506, 11509)),
    "classic-craft": frozenset((50504, 20506, 11509)),
}
BACKPACK_SURFACE = re.compile(
    r"(?:ContainerFrameCombinedBags|FluxCombinedBags|"
    r"Baganator_(?:Single|Category)ViewBackpackViewFrame"
    r"(?:blizzard|blizzard_black|dark|elvui|ellesmereui|gw2_ui|ndui))"
)
ACTION_EVENT_LIMIT = 128
ACTION_SLOW_FRAME_MS = 33
ACTION_SLOW_FRAME_LIMIT = 128
ACTION_FRAME_MARGIN_SECONDS = 0.25
BORDER_COUNTERS = ("passes", "geometryReads", "solves", "fullInvalidations", "panelAlignments", "unchanged")
BORDER_PHASES = ("preflight", "align", "geometry", "solve", "plan", "commit", "other")


class SavedVariables:
    def __init__(self, source):
        self.source = source
        self.position = 0
        self.current = self.next_token()

    def next_token(self):
        while self.position < len(self.source):
            match = TOKEN.match(self.source, self.position)
            if not match:
                raise ValueError(f"Invalid SavedVariables token at character {self.position + 1}")
            self.position = match.end()
            token = match.group()
            if not (token.isspace() or token.startswith("--")):
                return token
        return None

    def take(self, expected=None):
        token = self.current
        if token is None or (expected is not None and token != expected):
            raise ValueError(f"Expected {expected or 'a value'}, found {token!r}")
        self.current = self.next_token()
        return token

    def value(self):
        token = self.take()
        if token == "{":
            result = {}
            index = 1
            has_nil = False
            while self.current != "}":
                if self.current == "[":
                    self.take("[")
                    key = self.value()
                    self.take("]")
                    self.take("=")
                    if type(key) not in (int, str):
                        raise ValueError("Invalid SavedVariables table key")
                else:
                    key = index
                    index += 1
                if key in result:
                    raise ValueError(f"Duplicate SavedVariables table key {key!r}")
                value = self.value()
                result[key] = value
                has_nil = has_nil or value is None
                if self.current in (",", ";"):
                    self.take()
                elif self.current != "}":
                    raise ValueError("Expected a SavedVariables table separator")
            self.take("}")
            if has_nil:
                # Nil fields still consume their implicit index and participate in duplicate checks.
                return {key: value for key, value in result.items() if value is not None}
            return result
        if token.startswith('"'):
            return ESCAPE.sub(lambda match: self.unescape(match[1]), token[1:-1])
        if token in ("true", "false", "nil"):
            return {"true": True, "false": False, "nil": None}[token]
        if re.fullmatch(NUMBER, token):
            return float(token) if any(c in token for c in ".eE") else int(token)
        raise ValueError(f"Invalid SavedVariables value {token!r}")

    @staticmethod
    def unescape(value):
        if value.isascii() and value.isdigit():
            return chr(int(value))
        return ESCAPED.get(value, value)

    def records(self):
        self.take("FluxPerfProbeDB")
        self.take("=")
        records = self.value()
        if self.current == ";":
            self.take()
        if self.current is not None or not isinstance(records, dict):
            raise ValueError("Expected a single FluxPerfProbeDB table")
        return records.values()


def load_state(snapshot):
    names = snapshot["loadedAddons"].values()
    state = tuple(snapshot["addons"][addon].get("loaded") for addon in TARGETS)
    if any(type(value) is not bool for value in state) or state not in ARMS:
        raise ValueError("Unknown or unsupported Flux addon state")
    if state != tuple(addon in names for addon in TARGETS):
        raise ValueError("Flux addon flags disagree with the loaded addon list")
    return ARMS[state], tuple(sorted(set(names).difference(TARGETS)))


def frame_stats(histogram, frames):
    if (type(frames) is not int or frames <= 0 or not isinstance(histogram, dict)
            or any(type(ms) is not int or not 0 <= ms <= 1000 or type(count) is not int or count < 0
                   for ms, count in histogram.items())):
        raise ValueError("Invalid frame histogram: expected integer bin counts and a positive integer frame count")
    if sum(histogram.values()) != frames:
        raise ValueError("Frame histogram does not match the recorded frame count")
    result = {}
    bins = sorted(histogram.items())
    for percentile in (50, 95, 99):
        rank = math.ceil(frames * percentile / 100)
        for ms, count in bins:
            rank -= count
            if rank <= 0:
                result[f"frame.p{percentile}LowerBoundMs"] = ms
                break
    for cutoff in (16, 33, 50, 100):
        result[f"frame.countAtLeast{cutoff}Ms"] = sum(count for ms, count in bins if ms >= cutoff)
    return result


def read_peak_frame(record, events):
    peak = record["resize"]["peakFrame"]
    index, end = peak["index"], peak["endSeconds"]
    if (type(index) is not int or not 1 <= index <= record["frames"]
            or type(end) not in (int, float) or not 0 <= end <= record["elapsed"]
            or set(peak["events"]) != set(RESIZE_EVENTS)):
        raise ValueError("Invalid resize peak frame")
    stats = {"resize.peakFrame.index": index, "resize.peakFrame.endSeconds": end}
    for event in RESIZE_EVENTS:
        summary, window = events[event], peak["events"][event]
        count, before_count = summary["count"], window["beforeCount"]
        before, after = window.get("beforeSeconds"), window.get("afterSeconds")
        if type(before_count) is not int or not 0 <= before_count <= count:
            raise ValueError(f"Invalid event ordering around the resize peak frame for {event}")
        if before_count:
            if (type(before) not in (int, float)
                    or not summary["firstSeconds"] <= before <= min(end, summary["lastSeconds"])
                    or (before_count == count and before != summary["lastSeconds"])):
                raise ValueError(f"Invalid event before the resize peak frame for {event}")
            stats[f"resize.peakFrame.{event}.secondsSincePrevious"] = end - before
        elif before is not None:
            raise ValueError(f"Unexpected event before the resize peak frame for {event}")
        if before_count < count:
            if (type(after) not in (int, float)
                    or not max(end, summary["firstSeconds"]) <= after <= summary["lastSeconds"]
                    or (before_count == 0 and after != summary["firstSeconds"])):
                raise ValueError(f"Invalid event after the resize peak frame for {event}")
            stats[f"resize.peakFrame.{event}.secondsUntilNext"] = after - end
        elif after is not None:
            raise ValueError(f"Unexpected event after the resize peak frame for {event}")
    return stats


def read_border_timing(row, prefix):
    groups, passes, measured = (row[key] for key in ("groups", "passes", "measured"))
    total, maximum = row["totalMs"], row["maxMs"]
    if (any(type(value) is not int for value in (groups, passes, measured))
            or not 0 <= measured <= groups <= passes or (passes and not groups)
            or any(type(value) not in (int, float) or not 0 <= value < math.inf for value in (total, maximum))
            or maximum > total or (measured == 0 and total != 0)):
        raise ValueError("Invalid FluxBorder resize wall timing")
    return {f"{prefix}.groups": groups, f"{prefix}.passes": passes, f"{prefix}.measuredGroups": measured,
            f"{prefix}.measuredWallMs": total, f"{prefix}.maxGroupWallMs": maximum}


def read_border_phases(row, timing, prefix, complete):
    groups, values = row["groups"], row["ms"]
    if (type(groups) is not int or not 0 <= groups <= timing["measured"]
            or not isinstance(values, dict) or set(values).difference(BORDER_PHASES)
            or any(type(ms) not in (int, float) or not 0 <= ms < math.inf for ms in values.values())):
        raise ValueError("Invalid FluxBorder resize phase timings")
    total = sum(values.values())
    tolerance = max(1, groups) * 0.000001
    if ((groups == 0 and total != 0) or total > timing["totalMs"] + tolerance
            or complete and (groups != timing["measured"] or abs(total - timing["totalMs"]) > tolerance)):
        raise ValueError("FluxBorder resize phases disagree with border timing coverage")
    stats = {f"{prefix}.groups": groups}
    stats.update({f"{prefix}.{phase}Ms": values.get(phase, 0) for phase in BORDER_PHASES})
    return stats


def read_resize_boundaries(record, trace):
    display = record["resize"]["events"]["DISPLAY_SIZE_CHANGED"]
    if (not isinstance(trace, dict) or type(trace.get("version")) is not int or trace["version"] != 1
            or trace.get("beforeSeconds") != 0.25 or trace.get("afterSeconds") != 0.75
            or trace.get("supported") is not display["supported"]
            or type(trace.get("complete")) is not bool):
        raise ValueError("Invalid resize boundary trace")
    windows = trace.get("windows")
    if not isinstance(windows, dict) or not set(windows).issubset({1, 2}):
        raise ValueError("Invalid resize boundary windows")
    stats = {"resize.boundary.complete": int(trace["complete"]), "resize.boundary.windows": len(windows)}
    if not trace["complete"]:
        return stats
    if (not trace["supported"] or display["count"] != 2 or set(windows) != {1, 2}
            or display["firstSeconds"] >= display["lastSeconds"]
            or trace.get("invalidTiming") or trace.get("extraDisplayEvent")):
        raise ValueError("Complete resize boundary trace needs exactly two supported display-size events")
    for ordinal, event_time in enumerate((display["firstSeconds"], display["lastSeconds"]), 1):
        window = windows[ordinal]
        if (not isinstance(window, dict) or window.get("eventSeconds") != event_time
                or window.get("beforeCovered") is not True or window.get("afterCovered") is not True):
            raise ValueError("Resize boundary coverage differs from the native display-size event")
        peak = window.get("peak")
        if not isinstance(peak, dict):
            raise ValueError("Missing complete resize boundary peak")
        index, before, end, ms = (peak.get(key) for key in ("index", "previousUpdateSeconds", "endSeconds", "ms"))
        if (type(index) is not int or not 1 <= index <= record["frames"]
                or not all(finite_nonnegative(value) for value in (before, end, ms))
                or not before <= end <= record["elapsed"] or ms > record["maxFrameMs"]
                or end < event_time - trace["beforeSeconds"] or before >= event_time + trace["afterSeconds"]):
            raise ValueError("Invalid resize boundary peak frame interval")
        prefix = f"resize.boundary.{ordinal}"
        stats.update({f"{prefix}.eventSeconds": event_time, f"{prefix}.peakFrameIndex": index,
                      f"{prefix}.peakMs": ms, f"{prefix}.peakEndSeconds": end,
                      f"{prefix}.peakPreviousUpdateSeconds": before})
    return stats


def read_resize_stats(record):
    capture = record["resize"]
    if set(capture["events"]) != set(RESIZE_EVENTS):
        raise ValueError("Missing or unknown native resize events")
    support, stats = {}, {}
    for event in RESIZE_EVENTS:
        result = capture["events"][event]
        supported, count = result["supported"], result["count"]
        if type(supported) is not bool or type(count) is not int or count < 0 or (not supported and count):
            raise ValueError(f"Invalid resize event count or availability for {event}")
        support[event] = supported
        if supported:
            prefix = f"resize.{event}"
            stats[f"{prefix}.count"] = count
            if count:
                first, last = result["firstSeconds"], result["lastSeconds"]
                if (type(first) not in (int, float) or type(last) not in (int, float)
                        or not 0 <= first <= last <= record["elapsed"]):
                    raise ValueError(f"Invalid resize event timestamps for {event}")
                stats[f"{prefix}.firstSeconds"] = first
                stats[f"{prefix}.lastSeconds"] = last
    start, finish = capture.get("borderStart"), capture.get("borderFinish")
    if (start is None) != (finish is None):
        raise ValueError("Border counters changed availability during resize capture")
    if start is not None:
        version = start.get("version")
        if version != finish.get("version") or (version is not None and type(version) is not str):
            raise ValueError("Border renderer version changed or is invalid")
        if version is not None:
            stats["borderVersion"] = version
        for key in BORDER_COUNTERS:
            if key in start and key in finish:
                first, last = start[key], finish[key]
                if type(first) is not int or type(last) is not int or not 0 <= first <= last:
                    raise ValueError(f"Invalid or resetting border counter {key}")
                stats[f"border.{key}Delta"] = last - first
    requested = capture.get("timingRequested", False)
    phase_requested = capture.get("phaseRequested", False)
    if (type(requested) is not bool or (requested and "peakFrame" not in capture)
            or type(phase_requested) is not bool or (phase_requested and not requested)):
        raise ValueError("Invalid resize timing mode")
    if "peakFrame" in capture:
        stats.update(read_peak_frame(record, capture["events"]))
    timing = capture.get("borderTiming")
    peak_timing = capture.get("peakFrame", {}).get("borderTiming")
    if timing is not None:
        if not requested or start is None or type(timing["complete"]) is not bool:
            raise ValueError("Unexpected FluxBorder resize wall timing")
        stats.update(read_border_timing(timing, "border.timing"))
        stats["border.timing.complete"] = int(timing["complete"])
        counted_passes = stats.get("border.passesDelta")
        if (timing["complete"] and (timing["groups"] != timing["measured"] or peak_timing is None
                                   or timing["passes"] != counted_passes)
                or counted_passes is not None and timing["passes"] > counted_passes):
            raise ValueError("FluxBorder timing disagrees with the captured passes")
    if peak_timing is not None:
        if timing is None or any(peak_timing[key] > timing[key] for key in ("groups", "passes", "measured", "totalMs", "maxMs")):
            raise ValueError("FluxBorder peak-frame timing exceeds the resize total")
        stats.update(read_border_timing(peak_timing, "resize.peakFrame.borderTiming"))
    phases = capture.get("phaseTiming")
    peak_phases = capture.get("peakFrame", {}).get("phaseTiming")
    if phases is not None:
        if (not phase_requested or timing is None or type(phases["complete"]) is not bool
                or phases["complete"] and not timing["complete"]):
            raise ValueError("Unexpected FluxBorder resize phase coverage")
        stats.update(read_border_phases(phases, timing, "border.phaseTiming", phases["complete"]))
        stats["border.phaseTiming.complete"] = int(phases["complete"])
        if phases["complete"] and peak_timing["measured"] and peak_phases is None:
            raise ValueError("Missing complete FluxBorder resize peak phases")
    if peak_phases is not None:
        if phases is None or peak_timing is None:
            raise ValueError("Unexpected FluxBorder peak-frame phases")
        stats.update(read_border_phases(peak_phases, peak_timing, "resize.peakFrame.phaseTiming", phases["complete"]))
        if (peak_phases["groups"] > phases["groups"]
                or any(ms > phases["ms"].get(name, 0) + max(1, phases["groups"]) * 0.000001
                       for name, ms in peak_phases["ms"].items())):
            raise ValueError("FluxBorder peak-frame phases exceed the resize totals")
    if "boundaryFrames" in capture:
        stats.update(read_resize_boundaries(record, capture["boundaryFrames"]))
    return support, stats


def finite_nonnegative(value):
    return type(value) in (int, float) and value >= 0 and (type(value) is int or math.isfinite(value))


def require_lua_memory(record):
    run = record.get("runId", record["start"].get("wallTime"))
    for endpoint in ("start", "finish"):
        snapshot = record[endpoint]
        fields = [(snapshot, "luaHeapBytes", f"{endpoint}.luaHeapBytes")]
        for addon in TARGETS:
            row = snapshot["addons"][addon]
            if row["loaded"]:
                fields.append((row, "luaBytes", f"{endpoint}.addons.{addon}.luaBytes"))
        for row, key, path in fields:
            if key not in row:
                raise ValueError(f"Missing native Lua memory bytes for run {run!r}: {path}")
            value = row[key]
            if not finite_nonnegative(value):
                raise ValueError(f"Invalid native Lua memory bytes for run {run!r}: {path} "
                                 "must be a finite nonnegative number")


def require_cpu_number(record, path, *, positive=False):
    run = record.get("runId", record["start"].get("wallTime"))
    field = ".".join(map(str, path))
    value = record
    for key in path:
        if not isinstance(value, dict):
            raise ValueError(f"Invalid native CPU evidence for run {run!r}: {field} has a non-table parent")
        if key not in value:
            raise ValueError(f"Missing native CPU evidence for run {run!r}: {field}")
        value = value[key]
    if not finite_nonnegative(value) or positive and value == 0:
        range_description = "positive" if positive else "nonnegative"
        raise ValueError(f"Invalid native CPU evidence for run {run!r}: {field} "
                         f"must be a finite {range_description} number")
    return value


def require_cpu_evidence(record, policy):
    if policy not in ("modern", "legacy"):
        raise ValueError(f"Unknown native CPU evidence policy {policy!r}")
    run = record.get("runId", record["start"].get("wallTime"))
    requested = require_cpu_number(record, ("seconds",), positive=True)
    elapsed = require_cpu_number(record, ("elapsed",), positive=True)
    if elapsed < requested:
        raise ValueError(f"Incomplete native CPU capture for run {run!r}: elapsed {elapsed} is shorter "
                         f"than requested seconds {requested}")
    loaded = [name for name in TARGETS if record["start"]["addons"][name]["loaded"]]
    if policy == "legacy":
        for addon in loaded:
            path = ("addons", addon, "legacyCpuMs")
            before = require_cpu_number(record, ("start", *path))
            after = require_cpu_number(record, ("finish", *path))
            if after < before:
                raise ValueError(f"Invalid native CPU evidence for run {run!r}: finish.addons.{addon}.legacyCpuMs "
                                 "is less than its start value")
        return

    samples = record.get("samples")
    if samples is None or samples == {}:
        raise ValueError(f"Missing native CPU evidence for run {run!r}: samples must contain a periodic sample")
    if not isinstance(samples, dict):
        raise ValueError(f"Invalid native CPU evidence for run {run!r}: samples must be a table")
    for index in samples:
        for group in ("application", "allAddons"):
            require_cpu_number(record, ("samples", index, group, "RecentAverageTime"))
        for addon in loaded:
            require_cpu_number(record, ("samples", index, "addons", addon, "metrics", "RecentAverageTime"))


def require_action_evidence(record, policy):
    if policy not in ACTION_EVENTS:
        raise ValueError(f"Unknown native action evidence policy {policy!r}")
    run = record.get("runId", record["start"].get("wallTime"))
    prefix = f"Invalid {policy} evidence for run {run!r}"
    action = record.get(policy)
    if not isinstance(action, dict):
        raise ValueError(f"{prefix}: {policy} capture is missing or is not a table")
    open_event, close_event = ACTION_EVENTS[policy]
    if policy == "merchant":
        support = action.get("support")
        for event in (open_event, close_event):
            if not isinstance(support, dict) or support.get(event) is not True:
                raise ValueError(f"{prefix}: merchant.support.{event} must be true")
    else:
        panel_name = {"settings": "Settings", "spellbook": "the spellbook", "bags": "the backpack",
                      "character": "the paper doll", "profession": "the profession owner"}[policy]
        if policy == "spellbook" and action.get("surface") not in SPELLBOOK_SURFACES:
            raise ValueError(f"{prefix}: spellbook.surface must identify a supported player spellbook")
        if policy == "bags":
            surface = action.get("surface")
            if not isinstance(surface, str) or not BACKPACK_SURFACE.fullmatch(surface):
                raise ValueError(f"{prefix}: bags.surface must identify the observed backpack frame")
        if policy == "character" and action.get("surface") != "paper-doll-frame":
            raise ValueError(f"{prefix}: character.surface must identify the observed paper doll frame")
        if policy == "profession":
            surface, interface = action.get("surface"), record.get("interface")
            if not isinstance(surface, str) or type(interface) is not int or interface not in PROFESSION_INTERFACES.get(surface, ()):
                raise ValueError(f"{prefix}: profession.surface must match the pinned client and native owner")
        if action.get("supported") is not True:
            raise ValueError(f"{prefix}: {policy}.supported must be true for the entire capture")
        for endpoint in ("startShown", "finishShown"):
            if action.get(endpoint) is not False:
                raise ValueError(f"{prefix}: {policy}.{endpoint} must show that {panel_name} was closed")
    if action.get("overflow") is not False:
        raise ValueError(f"{prefix}: {policy}.overflow must be false")
    events = action.get("events")
    if not isinstance(events, dict) or not events:
        raise ValueError(f"{prefix}: {policy}.events must contain at least one complete visit")
    if len(events) > ACTION_EVENT_LIMIT or set(events) != set(range(1, len(events) + 1)):
        raise ValueError(f"{prefix}: {policy}.events must be a contiguous array of at most {ACTION_EVENT_LIMIT} events")
    if len(events) % 2:
        raise ValueError(f"{prefix}: {policy}.events must contain complete open/close pairs")
    if policy == "profession" and len(events) != 2:
        raise ValueError(f"{prefix}: profession.events must contain exactly one visit")
    elapsed = record.get("elapsed")
    if not finite_nonnegative(elapsed) or elapsed == 0:
        raise ValueError(f"{prefix}: elapsed must be a finite positive number")
    previous = 0
    dwell = []
    for index in range(1, len(events) + 1):
        row = events[index]
        expected = open_event if index % 2 else close_event
        if not isinstance(row, dict) or row.get("event") != expected:
            raise ValueError(f"{prefix}: {policy}.events.{index}.event must be {expected}")
        offset = row.get("elapsed")
        if not finite_nonnegative(offset) or offset < previous or offset > elapsed:
            raise ValueError(f"{prefix}: {policy}.events.{index}.elapsed must be finite, ordered, and within the capture")
        if expected == close_event:
            if policy == "profession" and (previous == 0 or previous == offset or offset == elapsed):
                raise ValueError(f"{prefix}: profession visit requires positive dwell and closed time on both sides")
            dwell.append(offset - previous)
        previous = offset
    return {f"{policy}.visits": len(dwell), f"{policy}.totalDwellSeconds": sum(dwell),
            f"{policy}.maxDwellSeconds": max(dwell)}


def accumulate_action_ranges(record, policy, tolerance, ranges):
    events = record[policy]["events"]
    offsets = [events[index]["elapsed"] for index in range(1, len(events) + 1)]
    dwells = [closed - opened for opened, closed in zip(offsets[::2], offsets[1::2])]
    timings = {"eventOffsetSeconds": offsets, "visitDwellSeconds": dwells}
    if ranges is None:
        return {key: [(value, value) for value in values] for key, values in timings.items()}
    for key, values in timings.items():
        for index, value in enumerate(values):
            low, high = ranges[key][index]
            low, high = min(low, value), max(high, value)
            if high - low > tolerance:
                run = record.get("runId", record["start"].get("wallTime"))
                raise ValueError(f"{policy.title()} timing for run {run!r}, {key} {index + 1}, "
                                 f"spans {high - low:.6g} seconds, exceeding {tolerance:.6g}")
            ranges[key][index] = (low, high)
    return ranges


def read_action_frames(record, policy):
    trace = record.get("actionFrames")
    run = record.get("runId", record["start"].get("wallTime"))
    prefix = f"Invalid {policy} frame trace for run {run!r}"
    if (not isinstance(trace, dict) or type(trace.get("version")) is not int or trace["version"] != 1
            or trace.get("thresholdMs") != ACTION_SLOW_FRAME_MS or trace.get("overflow") is not False):
        raise ValueError(f"{prefix}: expected a complete version 1 trace")
    first_update = trace.get("firstUpdateSeconds")
    elapsed, frames = record["elapsed"], record["frames"]
    if not finite_nonnegative(first_update) or first_update > elapsed:
        raise ValueError(f"{prefix}: invalid first update timestamp")

    def read_row(row):
        if not isinstance(row, dict):
            raise ValueError(f"{prefix}: expected an observed frame row")
        index, before, end, ms = (row.get(key) for key in ("index", "previousUpdateSeconds", "endSeconds", "ms"))
        if (type(index) is not int or not 1 <= index <= frames or
                not all(finite_nonnegative(value) for value in (before, end, ms)) or
                not first_update <= before <= end <= elapsed or index == 1 and before != first_update):
            raise ValueError(f"{prefix}: invalid frame ordinal, duration or callback timestamps")
        return index, before, end, ms

    slow = trace.get("slow")
    if (not isinstance(slow, dict) or len(slow) > ACTION_SLOW_FRAME_LIMIT
            or set(slow) != set(range(1, len(slow) + 1))):
        raise ValueError(f"{prefix}: slow frames must be a bounded contiguous array")
    peak = read_row(trace.get("peak"))
    if peak[3] != record["maxFrameMs"]:
        raise ValueError(f"{prefix}: peak duration disagrees with the capture")
    rows, bins = [], {}
    last_index, last_end = 0, first_update
    for ordinal in range(1, len(slow) + 1):
        index, before, end, ms = row = read_row(slow[ordinal])
        if index <= last_index or before < last_end or not ACTION_SLOW_FRAME_MS <= ms <= peak[3]:
            raise ValueError(f"{prefix}: slow frame rows are out of order or out of range")
        last_index, last_end = index, end
        bin_ms = min(math.floor(ms), 1000)
        bins[bin_ms] = bins.get(bin_ms, 0) + 1
        rows.append(row)
    if bins != {ms: count for ms, count in record["frameMs"].items() if ms >= ACTION_SLOW_FRAME_MS and count}:
        raise ValueError(f"{prefix}: slow frames disagree with the histogram")
    if peak[3] >= ACTION_SLOW_FRAME_MS and peak not in rows:
        raise ValueError(f"{prefix}: missing slow row for the observed peak")

    events = record[policy]["events"]
    last_index = 0
    anchors = []
    for ordinal in range(1, len(events) + 1):
        event = events[ordinal]
        index = event.get("lastFrameIndex")
        if type(index) is not int or not last_index <= index <= frames:
            raise ValueError(f"{prefix}: invalid event frame anchor")
        last_index = index
        anchors.append((event["elapsed"], index))

    def overlaps(frame, anchors):
        _, before, end, _ = frame
        return any(before <= offset + ACTION_FRAME_MARGIN_SECONDS and end >= offset - ACTION_FRAME_MARGIN_SECONDS
                   for offset, _ in anchors)

    opens, closes = anchors[::2], anchors[1::2]
    key = f"{policy}.actionFrames"
    return {
        f"{key}.slowNearOpen": sum(overlaps(row, opens) for row in rows),
        f"{key}.slowNearClose": sum(overlaps(row, closes) for row in rows),
        f"{key}.slowOutsideActions": sum(not overlaps(row, anchors) for row in rows),
        f"{key}.eventsBeforeAnyCountedFrame": sum(index == 0 for _, index in anchors),
        f"{key}.peakEndSeconds": peak[2],
        f"{key}.peakNearAction": int(overlaps(peak, anchors)),
    }


def sampled_cpu_stats(start, finish, samples):
    groups = {name: (start.get(name, {}), finish.get(name, {}), [sample.get(name, {}) for sample in samples])
              for name in ("application", "allAddons")}
    for name in start["addons"].keys() & finish["addons"].keys():
        groups[name] = (start["addons"][name].get("metrics", {}), finish["addons"][name].get("metrics", {}),
                        [sample["addons"].get(name, {}).get("metrics", {}) for sample in samples])
    stats = {}
    for name, (old, new, series) in groups.items():
        recent = [row["RecentAverageTime"] for row in series if "RecentAverageTime" in row]
        if recent:
            stats[f"{name}.medianRecentCpuMs"] = statistics.median(recent)
        for key in old.keys() & new.keys():
            if key.startswith("CountTimeOver") and new[key] >= old[key]:
                stats[f"{name}.{key}Delta"] = new[key] - old[key]
    return stats


def run_stats(record, *, require_addon_memory=False, require_addon_cpu=None, require_action=None,
              require_action_frames=False):
    start, finish = record["start"], record["finish"]
    arm, start_names = load_state(start)
    final_arm, finish_names = load_state(finish)
    if arm != final_arm:
        raise ValueError("Flux addon load state changed during capture")
    omit_addon_memory = "omitAddonMemory" in record
    if omit_addon_memory:
        if record["omitAddonMemory"] is not True:
            raise ValueError("Invalid addon memory omission marker")
        if require_addon_memory:
            raise ValueError("Native Lua memory bytes were omitted by the nomemory capture mode")
        for endpoint in (start, finish):
            if "luaHeapBytes" in endpoint or any("luaBytes" in row for row in endpoint["addons"].values()):
                raise ValueError("Unexpected in-game memory bytes in a nomemory capture")
    if require_addon_memory:
        require_lua_memory(record)
    if require_addon_cpu is not None:
        require_cpu_evidence(record, require_addon_cpu)
    settings = ("width", "height", "maxFPS", "maxFPSBk", "useMaxFPS", "useMaxFPSBk", "scriptProfile", "profilerEnabled")
    signature = {key: record.get(key) for key in ("version", "build", "interface", "project", "seconds")}
    if not (signature["build"] and signature["interface"] and signature["seconds"]):
        raise ValueError("Missing client build, interface or requested duration")
    signature["start"] = {**{key: start.get(key) for key in settings}, "otherAddons": start_names}
    signature["finish"] = {**{key: finish.get(key) for key in settings}, "otherAddons": finish_names}
    if omit_addon_memory:
        signature["omitAddonMemory"] = True
    stats = frame_stats(record["frameMs"], record["frames"])
    stats["frame.maxMs"] = record["maxFrameMs"]
    stats["window.seconds"] = record["elapsed"]
    if require_action is not None:
        stats.update(require_action_evidence(record, require_action))
        signature[f"{require_action}Visits"] = stats[f"{require_action}.visits"]
        if require_action in ("spellbook", "bags", "character", "profession"):
            signature[f"{require_action}Surface"] = record[require_action]["surface"]
    if require_action_frames:
        if require_action is None:
            raise ValueError("Action frame evidence requires --require-action")
        stats.update(read_action_frames(record, require_action))
    if "resize" in record:
        signature["resizeEvents"], resize = read_resize_stats(record)
        signature["resizePeakFrame"] = "peakFrame" in record["resize"]
        signature["resizeTimingRequested"] = record["resize"].get("timingRequested", False)
        signature["resizePhaseRequested"] = record["resize"].get("phaseRequested", False)
        if "boundaryFrames" in record["resize"]:
            signature["resizeBoundaryVersion"] = record["resize"]["boundaryFrames"]["version"]
        stats.update(resize)
    samples = list(record["samples"].values())
    fields = {"heap": (start, finish, "luaHeapBytes")}
    for name in start["addons"].keys() & finish["addons"].keys():
        old, new = start["addons"][name], finish["addons"][name]
        fields[name] = (old, new, "luaBytes")
        if "legacyCpuMs" in old and "legacyCpuMs" in new and new["legacyCpuMs"] >= old["legacyCpuMs"]:
            stats[f"{name}.legacyCpuMsDelta"] = new["legacyCpuMs"] - old["legacyCpuMs"]
    for name, (old, new, key) in fields.items():
        if require_addon_memory and name in TARGETS and not old["loaded"]:
            continue
        if key in old and key in new:
            stats[f"{name}.startBytes"] = old[key]
            stats[f"{name}.endBytes"] = new[key]
            stats[f"{name}.deltaBytes"] = new[key] - old[key]
    stats.update(sampled_cpu_stats(start, finish, samples))
    fps = [s["fps"] for s in samples if "fps" in s]
    if fps:
        stats["frame.medianSampledFps"] = statistics.median(fps)
    return arm, signature, {"startedAt": start["wallTime"], **stats}


def utc_time(value):
    value = value.replace("Z", "+00:00")
    fraction = re.search(r"\.\d{6}(\d+)(?=[+-]\d{2}:\d{2}$)", value)
    extra_digits = ""
    if fraction:
        # Preserve sub-microsecond precision while parsing on older Python versions.
        extra_digits = fraction[1].rstrip("0")
        value = value[:fraction.start(1)] + value[fraction.end(1):]
    timestamp = datetime.fromisoformat(value)
    if timestamp.utcoffset() != timezone.utc.utcoffset(None):
        raise ValueError("Process capture timestamps must be UTC")
    return timestamp, extra_digits


def format_utc_time(value):
    timestamp, extra_digits = value
    if not extra_digits:
        return timestamp.isoformat()
    return timestamp.isoformat(timespec="microseconds").replace("+00:00", extra_digits + "+00:00")


def read_process_capture(path, window_check=None):
    identity_fields = (
        "runId", "processId", "processStartUtc", "processExecutable", "processFileVersion", "qpcFrequency",
    )
    data_fields = ("qpcTicks", "processCpuTicks100ns", *HOST_MEMORY_FIELDS)
    window_numbers = WINDOW_NUMBERS
    if window_check in BACKGROUND_WINDOW_CHECKS:
        window_numbers += ("foregroundProcessId",)
    with path.open(encoding="utf-8-sig", newline="") as source:
        reader = csv.DictReader(source)
        if window_check and not set(WINDOW_FLAGS + window_numbers).issubset(reader.fieldnames or ()):
            raise ValueError("Process capture needs -TrackWindow columns for a window check")
        rows = list(reader)
    if len(rows) < 2:
        raise ValueError("Process capture needs at least two samples")
    identity = {field: rows[0][field] for field in identity_fields}
    if not all(identity.values()) or int(identity["processId"]) <= 0 or int(identity["qpcFrequency"]) <= 0:
        raise ValueError("Process capture lacks its run ID or process identity")
    process_started = utc_time(identity["processStartUtc"])
    samples = []
    for row in rows:
        if any(row[field] != identity[field] for field in identity_fields):
            raise ValueError("Process capture identity changes between samples")
        sample = {field: int(row[field]) for field in data_fields}
        sample["timeUtc"] = utc_time(row["timeUtc"])
        if any(sample[field] < 0 for field in data_fields) or sample["timeUtc"] < process_started:
            raise ValueError("Process capture has invalid counters or timestamps")
        if samples:
            previous = samples[-1]
            if (sample["qpcTicks"] <= previous["qpcTicks"] or sample["timeUtc"] <= previous["timeUtc"]
                    or sample["processCpuTicks100ns"] < previous["processCpuTicks100ns"]):
                raise ValueError("Process capture counters or timestamps move backward")
        if window_check:
            sample["window"] = {key: int(row[key]) for key in window_numbers}
            for key in WINDOW_FLAGS:
                if row[key] not in ("True", "False"):
                    raise ValueError(f"Invalid Windows sampler value for {key}")
                sample["window"][key] = row[key] == "True"
        samples.append(sample)
    return {"path": str(path), **identity}, samples


def process_interval_stats(samples, frequency):
    first, last = samples[0], samples[-1]
    seconds = (last["qpcTicks"] - first["qpcTicks"]) / frequency
    cpu_ticks = last["processCpuTicks100ns"] - first["processCpuTicks100ns"]
    cpu_seconds = cpu_ticks / 10_000_000
    stats = {"sampleCount": len(samples), "seconds": seconds, "cpuSeconds": cpu_seconds,
             "averageLogicalCores": cpu_seconds / seconds}
    for field in HOST_MEMORY_FIELDS:
        values = [sample[field] for sample in samples]
        stats.update({
            f"{field}.start": values[0],
            f"{field}.end": values[-1],
            f"{field}.delta": values[-1] - values[0],
            f"{field}.min": min(values),
            f"{field}.max": max(values),
        })
    return stats


def ordered_action_samples(record):
    run = record["runId"]
    samples = record.get("samples")
    if not isinstance(samples, dict) or set(samples) != set(range(1, len(samples) + 1)):
        raise ValueError(f"Action phases for run {run} need a contiguous game sample array")
    lower, upper = record["start"]["wallTime"], record["finish"]["wallTime"]
    previous_elapsed, previous_wall = 0, lower
    ordered = []
    for index in range(1, len(samples) + 1):
        sample = samples[index]
        if not isinstance(sample, dict):
            raise ValueError(f"Invalid game sample for action phases in run {run}: samples.{index}")
        elapsed, wall = sample.get("elapsed"), sample.get("wallTime")
        if (not finite_nonnegative(elapsed) or not previous_elapsed < elapsed < record["elapsed"]
                or type(wall) is not int or not previous_wall <= wall <= upper):
            raise ValueError(f"Invalid game sample time for action phases in run {run}: samples.{index}")
        ordered.append(sample)
        previous_elapsed, previous_wall = elapsed, wall
    return ordered


def action_process_phases(record, inner, frequency, policy):
    events = record[policy]["events"]
    offsets = [events[index]["elapsed"] for index in range(1, len(events) + 1)]
    phases = [("beforeFirstOpen", 0, offsets[0])]
    for visit in range(len(offsets) // 2):
        opened, closed = offsets[visit * 2:visit * 2 + 2]
        phases.append((f"visit{visit + 1}", opened, closed))
        if visit * 2 + 2 < len(offsets):
            phases.append((f"betweenVisits{visit + 1}And{visit + 2}", closed, offsets[visit * 2 + 2]))
    phases.append(("afterLastClose", offsets[-1], record["elapsed"]))
    samples = ordered_action_samples(record)
    stats, evidence = {}, {}
    for name, start, end in phases:
        game_samples = [sample for sample in samples if start < sample["elapsed"] < end]
        qualified = []
        detail = {"gameSampleCount": len(game_samples), "hostSampleCount": 0}
        if game_samples:
            first_game, last_game = game_samples[0], game_samples[-1]
            detail.update(firstGameSampleWallSecond=first_game["wallTime"], lastGameSampleWallSecond=last_game["wallTime"])
        if len(game_samples) >= 2:
            cpu_stats = sampled_cpu_stats(first_game, last_game, game_samples)
            stats.update({f"gameAction.{name}.{field}": value for field, value in cpu_stats.items()})
            # Use two in-phase UTC reads. The integer wall clock is truncated
            # and GetTime offsets are frame times, so an offset alone is no UTC anchor.
            earliest = (datetime.fromtimestamp(first_game["wallTime"] + 1, timezone.utc), "")
            latest = (datetime.fromtimestamp(last_game["wallTime"], timezone.utc), "")
            qualified = [sample for sample in inner if earliest <= sample["timeUtc"] < latest]
            detail["hostSampleCount"] = len(qualified)
        if qualified:
            detail.update(firstHostSampleUtc=format_utc_time(qualified[0]["timeUtc"]),
                          lastHostSampleUtc=format_utc_time(qualified[-1]["timeUtc"]))
        if len(qualified) >= 2:
            phase_stats = process_interval_stats(qualified, frequency)
            stats.update({f"hostAction.{name}.{field}": value for field, value in phase_stats.items()})
        evidence[name] = detail
    return {"hostActionPhases": evidence, **stats}


def background_bracket(record, identity, samples):
    run = record["runId"]
    # The integer wall clock leaves up to one second of uncertainty at each endpoint.
    start = datetime.fromtimestamp(record["startWallTime"], timezone.utc), ""
    finish = datetime.fromtimestamp(record["finishWallTime"] + 1, timezone.utc), ""
    first = bisect_right(samples, start, key=lambda sample: sample["timeUtc"]) - 1
    last = bisect_left(samples, finish, key=lambda sample: sample["timeUtc"])
    if first < 0 or last >= len(samples):
        raise ValueError(f"Process capture does not bracket the full possible probe interval for run {run}")
    selected = samples[first:last + 1]
    pid = int(identity["processId"])
    if any(sample["window"]["windowForeground"] or sample["window"]["foregroundProcessId"] in (0, pid)
           or sample["window"]["foregroundProcessId"] < 0 for sample in selected):
        raise ValueError(f"A sampled foreground owner is unknown or belongs to WoW for run {run}")
    frequency = int(identity["qpcFrequency"])
    for previous, current in zip(selected, selected[1:]):
        time, extra = previous["timeUtc"]
        if (2 * (current["qpcTicks"] - previous["qpcTicks"]) > 3 * frequency
                or current["timeUtc"] > (time + timedelta(seconds=1.5), extra)):
            raise ValueError(f"Maximum background host sample gap exceeds 1.5 seconds for run {run}")
    return selected


def matched_process_stats(record, capture, window_check=None, *, action_policy=None):
    identity, samples = capture
    if identity["processFileVersion"] != f"{record['version']}.{record['build']}":
        raise ValueError(f"Process executable build differs for run {record['runId']}")
    # The probe records whole UTC seconds. Use only samples guaranteed to be inside its endpoints.
    start = (datetime.fromtimestamp(record["startWallTime"] + 1, timezone.utc), "")
    finish = (datetime.fromtimestamp(record["finishWallTime"], timezone.utc), "")
    if samples[0]["timeUtc"] > start or samples[-1]["timeUtc"] < finish:
        raise ValueError(f"Process capture does not bracket the probe window for run {record['runId']}")
    inner = [sample for sample in samples if start <= sample["timeUtc"] <= finish]
    if len(inner) < 2:
        raise ValueError(f"Fewer than two process samples inside probe window for run {record['runId']}")
    first, last = inner[0], inner[-1]
    frequency = int(identity["qpcFrequency"])
    stats = {"hostCapture": {**identity, "firstSampleUtc": format_utc_time(first["timeUtc"]),
                             "lastSampleUtc": format_utc_time(last["timeUtc"])}}
    stats.update({f"host.{name}": value for name, value in process_interval_stats(inner, frequency).items()})
    if window_check:
        is_background = window_check in BACKGROUND_WINDOW_CHECKS
        samples_to_check = background_bracket(record, identity, samples) if is_background else inner
        windows = [sample["window"] for sample in samples_to_check]
        baseline = windows[0]
        run_id = record["runId"]
        if baseline["windowHandle"] <= 0 or any(
            (window["windowHandle"], window["windowForeground"]) != (baseline["windowHandle"], baseline["windowForeground"])
            or not window["windowIsVisible"] or window["windowMinimized"] for window in windows
        ):
            raise ValueError(f"Window identity, focus, visibility or minimized state differs within probe run {run_id}")
        areas = [(window["windowClientWidth"], window["windowClientHeight"]) for window in windows]
        extents = set(areas)
        if any(width <= 0 or height <= 0 for width, height in extents):
            raise ValueError(f"Invalid client area within probe run {run_id}")
        if window_check in ("fixed", "background") and len(extents) != 1:
            raise ValueError(f"Client area changed within fixed-window probe run {run_id}")
        stats["hostCapture"]["window"] = {"handle": baseline["windowHandle"],
                                          "foreground": baseline["windowForeground"],
                                          "clientAreas": sorted(extents)}
        if window_check in RESIZE_WINDOW_CHECKS:
            sequence = [area for area, _ in groupby(areas)]
            if len(sequence) < 3 or sequence[0] != sequence[-1]:
                raise ValueError(f"Process samples do not show a client-area change and restoration within probe run {run_id}")
            if window_check == "background-resize":
                interior = [(sample["window"]["windowClientWidth"], sample["window"]["windowClientHeight"])
                            for sample in inner]
                if (len(sequence) != 3 or [area for area, _ in groupby(interior)] != sequence
                        or interior.count(sequence[1]) < 2):
                    raise ValueError(f"Background resize needs one contained client-area change and restoration "
                                     f"with two changed samples for run {run_id}")
                resize = record.get("resize")
                events = resize.get("events") if isinstance(resize, dict) else None
                display = events.get("DISPLAY_SIZE_CHANGED") if isinstance(events, dict) else None
                if (not isinstance(display, dict) or display.get("supported") is not True
                        or type(display.get("count")) is not int or display["count"] < 2):
                    raise ValueError(f"Background resize needs two observed display-size events for run {run_id}")
            stats["hostCapture"]["window"]["clientAreaSequence"] = sequence
        if is_background:
            if any((record[key].get("width"), record[key].get("height")) != areas[0] for key in ("start", "finish")):
                raise ValueError(f"Background host viewport differs from the probe viewport for run {run_id}")
            stats["hostCapture"]["window"]["backgroundBracket"] = {
                "sampleCount": len(samples_to_check),
                "firstSampleUtc": format_utc_time(samples_to_check[0]["timeUtc"]),
                "lastSampleUtc": format_utc_time(samples_to_check[-1]["timeUtc"]),
            }
    if action_policy is not None:
        stats.update(action_process_phases(record, inner, frequency, action_policy))
    return stats


def analyze(paths, scenario, minimum, process_paths=(), window_check=None, *,
            require_addon_memory=False, require_addon_cpu=None, require_action=None, action_time_tolerance=None,
            require_action_frames=False, report_action_phases=False):
    arms = {name: [] for name in ARMS.values()}
    process_captures = {}
    installs = set()
    if window_check not in (None, *WINDOW_CHECKS) or (window_check and not process_paths):
        raise ValueError(f"A window check requires process captures and one of: {', '.join(WINDOW_CHECKS)}")
    if action_time_tolerance is not None and (require_action not in ACTION_EVENTS
                                              or not finite_nonnegative(action_time_tolerance)):
        raise ValueError("Action timing requires --require-action and a finite nonnegative tolerance in seconds")
    if require_action_frames and require_action not in ACTION_EVENTS:
        raise ValueError("Action frame evidence requires --require-action")
    if report_action_phases and (require_action not in ACTION_EVENTS or not process_paths):
        raise ValueError("Action phase reporting requires --require-action and paired Windows captures")
    for path in process_paths:
        try:
            identity, samples = read_process_capture(path, window_check)
            run_id = identity["runId"]
            if run_id in process_captures:
                raise ValueError(f"Duplicate process capture for run {run_id}")
            process_captures[run_id] = (identity, samples)
            installs.add(identity["processExecutable"].casefold())
        except (KeyError, OverflowError, TypeError, ValueError) as error:
            raise ValueError(f"{path}: {error}") from error
    if len(installs) > 1:
        raise ValueError("Process captures use different installed executables")
    used_process_captures = set()
    prior = []
    signature = None
    window_signature = None
    background_intervals = []
    action_ranges = None
    border_versions = set()
    for path in paths:
        try:
            records = SavedVariables(path.read_text(encoding="utf-8-sig")).records()
            for record in records:
                if record["scenario"] != scenario or record in prior:
                    continue
                arm, configuration, stats = run_stats(record, require_addon_memory=require_addon_memory,
                                                      require_addon_cpu=require_addon_cpu, require_action=require_action,
                                                      require_action_frames=require_action_frames)
                if window_check == "background-resize":
                    configuration["resizeEventCounts"] = {event: stats.get(f"resize.{event}.count") for event in RESIZE_EVENTS}
                if signature is None:
                    signature = configuration
                if require_action is not None:
                    visit_key = f"{require_action}Visits"
                    if signature[visit_key] != configuration[visit_key]:
                        run = record.get("runId", stats["startedAt"])
                        raise ValueError(f"{require_action.title()} visit count for run {run!r} is "
                                         f"{configuration[visit_key]}, expected {signature[visit_key]}")
                if signature.get("omitAddonMemory") != configuration.get("omitAddonMemory"):
                    raise ValueError("Cannot compare full and nomemory captures in the same cohort")
                if signature != configuration:
                    raise ValueError("Client, duration, viewport, profiler, cap, resize events or other-addon configuration differs")
                if action_time_tolerance is not None:
                    action_ranges = accumulate_action_ranges(record, require_action, action_time_tolerance, action_ranges)
                if "borderVersion" in stats:
                    border_versions.add(stats["borderVersion"])
                    if len(border_versions) > 1:
                        raise ValueError("Border renderer version differs between resize captures")
                if process_captures:
                    run_id = record.get("runId")
                    if run_id not in process_captures or run_id in used_process_captures:
                        raise ValueError(f"Expected a unique process capture for probe run {run_id!r}")
                    stats.update(matched_process_stats(record, process_captures[run_id], window_check,
                                                       action_policy=require_action if report_action_phases else None))
                    if window_check:
                        window = stats["hostCapture"]["window"]
                        areas = window.get("clientAreaSequence") if window_check in RESIZE_WINDOW_CHECKS else None
                        if window_check in ("fixed", "background"):
                            areas = window["clientAreas"]
                        observed = (window["foreground"], areas)
                        if window_check in BACKGROUND_WINDOW_CHECKS:
                            native = stats["hostCapture"]
                            observed += (int(native["processId"]), utc_time(native["processStartUtc"]),
                                         int(native["qpcFrequency"]), window["handle"])
                            background_intervals.append((record["startWallTime"], record["finishWallTime"] + 1, run_id))
                        if window_signature is None:
                            window_signature = observed
                        if observed != window_signature:
                            if window_check in BACKGROUND_WINDOW_CHECKS:
                                raise ValueError("Background captures use different processes, window handles or client areas")
                            raise ValueError("Window focus or client-area sequence differs between process captures")
                    used_process_captures.add(run_id)
                prior.append(record)
                arms[arm].append(stats)
        except (KeyError, OverflowError, TypeError, ValueError) as error:
            raise ValueError(f"{path}: {error}") from error
    unused = process_captures.keys() - used_process_captures
    if unused:
        raise ValueError(f"No matching probe run for process capture IDs: {', '.join(sorted(unused))}")
    background_intervals.sort()
    if any(previous[1] > current[0] for previous, current in zip(background_intervals, background_intervals[1:])):
        raise ValueError("Possible background probe intervals overlap")
    output = {}
    for arm, runs in arms.items():
        if len(runs) < minimum:
            raise ValueError(f"{arm} has {len(runs)} distinct captures, expected at least {minimum}")
        detail_fields = {"startedAt", "hostCapture", "hostActionPhases", "borderVersion"}
        shared = set.intersection(*(set(run).difference(detail_fields) for run in runs))
        summary = {}
        for metric in sorted(shared):
            values = [run[metric] for run in runs]
            summary[metric] = {"median": statistics.median(values), "min": min(values), "max": max(values)}
        output[arm] = {"runs": runs, "summary": summary}
    deltas = {}
    for a, b in (("disabled", "fluxui"), ("fluxui", "both"), ("disabled", "both")):
        before, after = output[a]["summary"], output[b]["summary"]
        deltas[f"{b}-minus-{a}"] = {name: after[name]["median"] - before[name]["median"]
                                    for name in sorted(before.keys() & after.keys())}
    result = {"scenario": scenario, "configuration": signature, "arms": output, "medianDeltas": deltas}
    if action_ranges is not None:
        result["actionTiming"] = {"policy": require_action, "toleranceSeconds": action_time_tolerance,
                                  "ranges": action_ranges}
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("scenario", help="The exact /fluxab label shared by the three arms")
    parser.add_argument("saved_variables", nargs="+", type=Path, help="FluxPerfProbe.lua SavedVariables copies")
    parser.add_argument("--process-csv", action="append", type=Path, default=[],
                        help="Process CSV with a matching run ID. Repeat for each run.")
    parser.add_argument("--window-check", choices=WINDOW_CHECKS,
                        help="Require stable focus on -TrackWindow samples. 'fixed' compares constant client areas. "
                             "'resize' requires matching client-area changes and restoration. "
                             "'background' requires a single visible background client with full host brackets. "
                             "'background-resize' also requires one contained client-area change and restoration, "
                             "with matching native resize event counts.")
    parser.add_argument("--require-addon-memory", action="store_true",
                        help="Require native Lua heap bytes and memory bytes for each loaded Flux addon "
                             "at both endpoints of every capture.")
    parser.add_argument("--require-addon-cpu", choices=("modern", "legacy"),
                        help="Require complete native CPU evidence and duration for every capture. "
                             "'modern' checks periodic CPU samples. 'legacy' checks loaded Flux addon endpoints.")
    parser.add_argument("--require-action", choices=tuple(ACTION_EVENTS),
                        help="Require complete, matching merchant, Settings, spellbook, backpack, paper doll or profession visits.")
    parser.add_argument("--action-time-tolerance", type=float, metavar="SECONDS",
                        help="Maximum spread for each action event offset and visit duration across all runs. "
                             "Requires --require-action.")
    parser.add_argument("--require-action-frames", action="store_true",
                        help="Require a complete slow-frame trace from an action capture in frames mode. "
                             "Requires --require-action.")
    parser.add_argument("--report-action-phases", action="store_true",
                        help="Report sampled Lua profiler CPU and interior Windows CPU and memory for each observed action phase. "
                             "Requires --require-action and paired --process-csv captures.")
    args = parser.parse_args()
    try:
        print(json.dumps(analyze(args.saved_variables, args.scenario, 3, args.process_csv, args.window_check,
                                 require_addon_memory=args.require_addon_memory,
                                 require_addon_cpu=args.require_addon_cpu, require_action=args.require_action,
                                 action_time_tolerance=args.action_time_tolerance,
                                 require_action_frames=args.require_action_frames,
                                 report_action_phases=args.report_action_phases),
                         indent=2, allow_nan=False))
    except (OSError, ValueError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
