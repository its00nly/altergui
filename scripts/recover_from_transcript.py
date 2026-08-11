#!/usr/bin/env python3
"""Rebuild workspace files from cloud-agent transcript edit diffs."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

TRANSCRIPT = Path(
    "/tmp/cursor/cloud-agent-transcripts/2026-08-11T01-39-04Z-17b1/"
    "bc-019fadf2-b6ec-7d10-82df-52664b588e30/transcript.json"
)
OUT = Path("/agent")


def normalize_path(raw: str) -> str | None:
    raw = raw.strip()
    for prefix in ("/agent/", "b//agent/", "b/agent/", "a//agent/", "a/agent/"):
        if raw.startswith(prefix):
            return raw[len(prefix) :]
    return None


def parse_diff(diff: str) -> tuple[str | None, str | None, list[str]]:
    lines = diff.splitlines()
    old_path = new_path = None
    body: list[str] = []
    for line in lines:
        if line.startswith("--- "):
            old_path = line[4:].split("\t", 1)[0]
        elif line.startswith("+++ "):
            new_path = line[4:].split("\t", 1)[0]
        else:
            body.append(line)
    return old_path, new_path, body


def apply_hunk(original: list[str], hunk_lines: list[str]) -> list[str]:
    """Apply one unified-diff hunk to a list of lines (without trailing newlines)."""
    if not hunk_lines:
        return original

    header = hunk_lines[0]
    m = re.match(r"@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@", header)
    if not m:
        return original

    old_start = int(m.group(1))
    old_count = int(m.group(2) or "1")
    idx = max(old_start - 1, 0)
    out = original[:idx]
    cur = idx
    i = 1
    while i < len(hunk_lines):
        line = hunk_lines[i]
        if line.startswith("@@"):
            break
        if line.startswith(" "):
            if cur < len(original):
                out.append(original[cur])
            else:
                out.append(line[1:])
            cur += 1
        elif line.startswith("-"):
            cur += 1
        elif line.startswith("+"):
            out.append(line[1:])
        elif line.startswith("\\"):
            pass
        else:
            out.append(line)
        i += 1
    out.extend(original[cur:])
    return out


def apply_diff(files: dict[str, str], diff: str) -> None:
    old_raw, new_raw, body = parse_diff(diff)
    if not new_raw:
        return
    new_key = normalize_path(new_raw)
    if not new_key:
        return

    if old_raw in (None, "/dev/null"):
        content: list[str] = []
        for line in body:
            if line.startswith("+") and not line.startswith("+++"):
                content.append(line[1:])
        files[new_key] = "\n".join(content) + ("\n" if content else "")
        return

    old_key = normalize_path(old_raw or "")
    source_key = old_key if old_key and old_key in files else new_key
    original = files.get(source_key, "").splitlines()
    if source_key != new_key and old_key:
        # rename/copy baseline
        files.setdefault(new_key, files.get(source_key, ""))

    hunks: list[list[str]] = []
    current: list[str] = []
    for line in body:
        if line.startswith("@@"):
            if current:
                hunks.append(current)
            current = [line]
        else:
            current.append(line)
    if current:
        hunks.append(current)

    updated = original
    for hunk in hunks:
        updated = apply_hunk(updated, hunk)
    files[new_key] = "\n".join(updated) + ("\n" if updated else "")


def main() -> int:
    if not TRANSCRIPT.exists():
        print(f"Missing transcript: {TRANSCRIPT}", file=sys.stderr)
        return 1

    data = json.loads(TRANSCRIPT.read_text())
    files: dict[str, str] = {}
    count = 0

    for msg in data.get("messages", []):
        if msg.get("role") != "tool":
            continue
        result = msg.get("tool_result") or {}
        if result.get("resultType") != "editFileResult":
            continue
        diff_obj = (result.get("value") or {}).get("diff") or {}
        for chunk in diff_obj.get("chunks") or []:
            ds = chunk.get("diffString")
            if ds:
                apply_diff(files, ds)
                count += 1

    # Preserve recovery artifacts
    keep = set()
    for p in [OUT / "recovery", OUT / "scripts"]:
        if p.exists():
            for f in p.rglob("*"):
                if f.is_file():
                    keep.add(f.relative_to(OUT).as_posix())

    for rel, content in sorted(files.items()):
        if rel.startswith("recovery/") or rel.startswith("scripts/recover_from_transcript"):
            continue
        path = OUT / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content)

    print(f"Applied {count} diff chunks -> {len(files)} unique paths")
    on_disk = sum(1 for f in OUT.rglob("*") if f.is_file() and ".git" not in f.parts)
    print(f"Files on disk: {on_disk}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
