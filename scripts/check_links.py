"""Check that relative links in Markdown files point to existing files.

Standard library only. External (scheme) links and pure anchors are ignored.
Exits with status 1 and lists the broken links when any is found.
"""

import re
import sys
from pathlib import Path

LINK = re.compile(r"\[[^\]]*\]\(([^)\s]+)\)")
FENCE = re.compile(r"^```.*?^```", re.MULTILINE | re.DOTALL)


def broken_links(root: Path) -> list[str]:
    """Return ``file: target`` entries for relative links that do not resolve."""
    problems: list[str] = []
    for md in sorted(root.rglob("*.md")):
        if ".git" in md.parts:
            continue
        text = FENCE.sub("", md.read_text(encoding="utf-8"))
        for target in LINK.findall(text):
            if re.match(r"^[a-z][a-z0-9+.-]*:", target) or target.startswith("#"):
                continue
            path = target.split("#", 1)[0]
            if not (md.parent / path).exists():
                problems.append(f"{md.relative_to(root)}: {target}")
    return problems


def main() -> int:
    """Run the check from the repository root."""
    problems = broken_links(Path(__file__).resolve().parents[1])
    for problem in problems:
        print(f"broken link: {problem}")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
