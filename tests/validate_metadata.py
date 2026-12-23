#!/usr/bin/env python3
"""Check that metadata/index.json keeps up with the Luau files in src/.

The website only lists what index.json contains, so a source file without a
matching entry is invisible in the browser UI.  This is a cheap, standalone
check (no third-party modules) suitable for CI and local runs.

Usage:
    python tests/validate_metadata.py
"""

import json
import sys
from collections import Counter
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
SRC = REPO / "src"
INDEX = REPO / "metadata" / "index.json"

REQUIRED_FIELDS = {"file", "category", "difficulty", "tags", "description"}
CATEGORIES = {
    "syntax",
    "luau-specific",
    "semantic-traps",
    "formatting-extremes",
    "roblox",
    "detections",
    "decompiler",
}
DIFFICULTIES = {"trivial", "easy", "medium", "hard", "pathological"}


def main() -> int:
    errors = []

    try:
        data = json.loads(INDEX.read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        print(f"FAIL: could not read metadata/index.json: {exc}")
        return 1

    entries = data.get("entries")
    if not isinstance(entries, list):
        print("FAIL: metadata/index.json has no 'entries' array")
        return 1

    seen = set()
    for i, entry in enumerate(entries):
        where = f"entries[{i}]"
        if not isinstance(entry, dict):
            errors.append(f"{where}: not an object")
            continue

        missing_fields = REQUIRED_FIELDS - entry.keys()
        if missing_fields:
            errors.append(f"{where}: missing {sorted(missing_fields)}")
            continue
        unknown_fields = entry.keys() - REQUIRED_FIELDS
        if unknown_fields:
            errors.append(f"{where}: unknown fields {sorted(unknown_fields)}")

        file = entry["file"]
        where = f"entries[{i}] ({file})"
        if not isinstance(file, str) or not file:
            errors.append(f"{where}: 'file' must be a non-empty string")
            continue
        if file in seen:
            errors.append(f"{where}: duplicate file entry")
        seen.add(file)

        category = entry["category"]
        if category not in CATEGORIES:
            errors.append(f"{where}: unknown category {category!r}")
        elif file.split("/")[1:2] != [category]:
            errors.append(f"{where}: category {category!r} does not match its src/ folder")

        if entry["difficulty"] not in DIFFICULTIES:
            errors.append(f"{where}: unknown difficulty {entry['difficulty']!r}")

        tags = entry["tags"]
        if not isinstance(tags, list) or not tags or not all(
            isinstance(tag, str) and tag for tag in tags
        ):
            errors.append(f"{where}: 'tags' must be a non-empty array of strings")

        description = entry["description"]
        if not isinstance(description, str) or not description.strip():
            errors.append(f"{where}: 'description' must be a non-empty string")

    on_disk = {
        path.relative_to(REPO).as_posix()
        for path in SRC.rglob("*.luau")
        if path.is_file() and "generated" not in path.relative_to(SRC).parts
    }
    unindexed = sorted(on_disk - seen)
    missing_files = sorted(seen - on_disk)
    if unindexed:
        errors.append(
            f"{len(unindexed)} source file(s) are not in metadata/index.json, "
            f"so the site will not list them: {', '.join(unindexed[:10])}"
        )
    if missing_files:
        errors.append(
            f"{len(missing_files)} index entr(y/ies) point at missing files: "
            f"{', '.join(missing_files[:10])}"
        )

    if errors:
        print(f"FAIL: {len(errors)} metadata problem(s):")
        for error in errors:
            print(f"  - {error}")
        return 1

    counts = Counter(entry["category"] for entry in entries)
    print(f"OK: {len(entries)} index entries cover all {len(on_disk)} Luau source files")
    for category in sorted(counts):
        print(f"  {category}: {counts[category]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
