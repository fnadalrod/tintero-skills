#!/usr/bin/env python3
"""Validate every skills/<name>/SKILL.md.

- Frontmatter with `name` equal to the folder and a `description` under 1024 characters.
- Every snake_case name quoted in backticks exists in catalog.txt (run refresh_catalog.py first).

Exits 1 and lists what is wrong.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKILLS = ROOT / "skills"
CATALOG = ROOT / "catalog.txt"

FRONTMATTER = re.compile(r"\A---\n(.*?)\n---\n", re.DOTALL)
FIELD = re.compile(r"^([A-Za-z_-]+):\s*(.*)$")
TOOL_LIKE = re.compile(r"`([a-z][a-z0-9]*(?:_[a-z0-9]+)+)`")
MAX_DESCRIPTION = 1024


def load_catalog() -> set:
    lines = CATALOG.read_text(encoding="utf-8").splitlines()
    return {line.strip() for line in lines if line.strip() and not line.startswith("#")}


def check_skill(folder: Path, catalog: set) -> list:
    problems = []
    skill = folder / "SKILL.md"
    if not skill.is_file():
        return [f"{folder.name}: missing SKILL.md"]

    text = skill.read_text(encoding="utf-8")
    match = FRONTMATTER.match(text)
    if not match:
        return [f"{folder.name}: SKILL.md has no frontmatter between --- lines"]

    fields = {}
    for line in match.group(1).splitlines():
        field = FIELD.match(line)
        if field:
            fields[field.group(1)] = field.group(2).strip()

    name = fields.get("name", "")
    if name != folder.name:
        problems.append(f"{folder.name}: name is '{name}', expected '{folder.name}'")

    description = fields.get("description", "")
    if not description:
        problems.append(f"{folder.name}: description is missing")
    elif len(description) >= MAX_DESCRIPTION:
        problems.append(f"{folder.name}: description has {len(description)} characters (limit {MAX_DESCRIPTION})")

    for line_number, line in enumerate(text.splitlines(), start=1):
        for tool in TOOL_LIKE.findall(line):
            if tool not in catalog:
                problems.append(f"{folder.name}/SKILL.md:{line_number}: `{tool}` is not in catalog.txt")
    return problems


def main() -> int:
    if not CATALOG.is_file():
        print("catalog.txt is missing: run python3 scripts/refresh_catalog.py")
        return 1
    catalog = load_catalog()

    folders = sorted(path for path in SKILLS.iterdir() if path.is_dir()) if SKILLS.is_dir() else []
    if not folders:
        print("no skills found under skills/")
        return 1

    problems = [problem for folder in folders for problem in check_skill(folder, catalog)]
    if problems:
        print("\n".join(problems))
        print(f"FAILED: {len(problems)} problem(s) in {len(folders)} skill(s)")
        return 1
    print(f"OK: {len(folders)} skills, catalog of {len(catalog)} names")
    return 0


if __name__ == "__main__":
    sys.exit(main())
