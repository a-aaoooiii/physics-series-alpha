"""Run independent numerical checks for the selected books."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import re
import subprocess
import sys

import edition
from edition import ROOT

# Some scripts print a final count even on success, e.g. "── NG 0 件".
NG = re.compile(r"\bNG\b(?!\s*0\b)|Traceback")


def run_check(script):
    result = subprocess.run([sys.executable, "-B", script], cwd=ROOT,
                            capture_output=True, text=True)
    lines = result.stdout.splitlines() + result.stderr.splitlines()
    findings = [line for line in lines if NG.search(line)]
    count = sum(bool(re.match(r"^\s*OK\b", line)) for line in lines)
    name = script.relative_to(ROOT)
    if result.returncode or findings:
        details = findings[:10] if not result.returncode else lines[-10:]
        return False, [f"NG  {name}  OK={count} NG={len(findings)} exit={result.returncode}", *details]
    return True, [f"OK  {name}  {count}項目"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workers", type=int)
    args, books = edition.select_books(parser, all_default=True)
    scripts = {}
    for folder in books:
        # Translations use the same mathematical checks as the Japanese originals.
        _, group, code = folder.relative_to(ROOT).parts
        directory = ROOT / "ja" / group / code / "checks"
        checks = sorted(directory.glob("check_*.py"))
        if not checks:
            parser.error(f"no numerical checks for {folder}")
        scripts.update(dict.fromkeys(checks))
    workers = edition.worker_count(parser, args.workers, scripts)
    bad = 0
    with ThreadPoolExecutor(workers) as pool:
        for ok, log in pool.map(run_check, scripts):
            print(*log, sep="\n", flush=True)
            bad += not ok
    print(f"検算した{len(scripts)}本のうち{bad}本が失敗しました。")
    return int(bool(bad))


if __name__ == "__main__":
    sys.exit(main())
