"""Select CI shards from a Git diff against the checked-out head."""
import argparse
import json
from pathlib import Path
import posixpath
import re
import subprocess
import sys

from edition import ROOT, untranslated
from release_manifest import catalog

SHARDS = ("ja/volumes", "ja/readers", "ja/problems", "en/volumes")
DOC_TOOLS = {"tools/readme.py", "tools/release_manifest.py", "tools/changed_books.py"}
BOOK = re.compile(r"(ja/volumes/v|ja/readers/r|ja/problems/p|en/volumes/v)([0-9]{2})/")
REFERENCE = re.compile(r'\b(?:include|import)\s+"([^"]+)"')


def resolve(revision):
    result = subprocess.run(["git", "rev-parse", "--verify", "--quiet", "--end-of-options",
                             f"{revision}^{{commit}}"], cwd=ROOT, text=True, capture_output=True)
    return result.stdout.strip() if result.returncode == 0 else None


def diff_paths(base, head):
    end = resolve(head)
    if not end:
        raise SystemExit(f"unknown head: {head}")
    start = resolve(base) if base and base.strip("0") else None
    start = start or resolve(f"{end}^")
    if not start:
        return None  # No parent in this checkout. Check everything.
    data = subprocess.check_output(["git", "diff", "--no-renames", "--name-only", "-z",
                                    start, end, "--"], cwd=ROOT)
    return data.decode(errors="surrogateescape").split("\0")[:-1]


def dependents(volumes):
    for group in ("ja/readers", "ja/problems"):
        for file in (ROOT / group).rglob("*.typ"):
            rel = file.relative_to(ROOT)
            if not BOOK.match(rel.as_posix()):
                continue
            text = re.sub(r"//[^\n]*|/\*.*?\*/", "", file.read_text(), flags=re.S)
            for ref in REFERENCE.findall(text):
                target = posixpath.normpath(posixpath.join("/", rel.parent.as_posix(), ref))
                if "/".join(target.split("/")[1:4]) in volumes:
                    yield "/".join(rel.parts[:3])
                    break


def global_change(path):
    return (path.startswith(("template/", "en/template/", "SPEC/spine/"))
            or path == ".github/workflows/ci.yml"
            or (path.startswith("tools/") and not path.startswith("tools/lean/")
                and path not in DOC_TOOLS))


def classify(paths):
    full = paths is None or any(map(global_change, paths))
    targets = {group: set() for group in SHARDS}
    lean = full
    if not full:
        _, keys = catalog()
        for path in paths:
            if path.startswith("tools/lean/"):
                lean = True
            match = BOOK.match(path)
            if not match:
                continue
            book = match[0].rstrip("/")
            group, code = book.rsplit("/", 1)
            n = int(match[2])
            if group != "en/volumes":
                targets[group].add(book)
            if group == "ja/volumes" and 4 <= n <= 8:
                lean = True
            if code.startswith("v") and ("en", code) in keys and not untranslated(n):
                targets["en/volumes"].add(f"en/volumes/{code}")
        if targets["ja/volumes"]:
            for book in dependents(targets["ja/volumes"]):
                targets[book.rsplit("/", 1)[0]].add(book)

    include = []
    for group, books in targets.items():
        if full or books:
            lang, series = group.split("/")
            include.append(dict(name=f"{lang}-{series}", lang=lang, series=series,
                                targets=" ".join(sorted(books))))
    return {"has_books": bool(include), "matrix": {"include": include}, "run_lean": lean}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base")
    parser.add_argument("--head", default="HEAD")
    parser.add_argument("--all", action="store_true")
    parser.add_argument("--github-output", type=Path)
    args = parser.parse_args()
    plan = classify(None if args.all else diff_paths(args.base, args.head))
    output = "".join(f"{k}={json.dumps(v, separators=(',', ':'))}\n" for k, v in plan.items())
    sys.stdout.write(output)
    if args.github_output:
        with args.github_output.open("a") as stream:
            stream.write(output)


if __name__ == "__main__":
    main()
