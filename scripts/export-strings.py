#!/usr/bin/env python3
"""Prints every built-in English string (i18n::BuiltinStrings tables) in an Eclipse tree as one JSON object,
for merging into the Eclipse translations repository.

Usage: scripts/export-strings.py [eclipse directory] > translations-en_US-additions.json
"""
import json
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "eclipse")
table = re.compile(r"i18n::BuiltinStrings\s+\w+\s*\{(.*?)\n\s*\};", re.S)
entry = re.compile(r'\{\s*"((?:[^"\\]|\\.)*)"\s*,\s*"((?:[^"\\]|\\.)*)"\s*\}')

strings = {}
for path in sorted((root / "src").rglob("*.cpp")):
    for block in table.findall(path.read_text(encoding="utf-8")):
        for key, value in entry.findall(block):
            # the values are C++ string literals; JSON escapes are the same for what we use (\" and \\)
            strings[key] = json.loads('"' + value + '"')

json.dump(strings, sys.stdout, indent=4, ensure_ascii=False)
print()
