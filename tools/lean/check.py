"""Run Lean, inspect each proof's axioms, and exercise two intentionally false claims."""
from pathlib import Path
import os
import sys
import re
import subprocess
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
main = here / "Physics.lean"
src = main.read_text()
lean = os.environ.get("LEAN", "lean")

def run(*args):
    try:
        return subprocess.run([lean, *args], cwd=here, text=True, capture_output=True, timeout=150)
    except FileNotFoundError:
        raise SystemExit("Lean 4.25.0 が見つかりません。LEAN で実行ファイルを指定できます。")

def require(ok, why):
    if not ok:
        raise SystemExit(str(why))

if __name__ == "__main__" and "--proofs-only" not in sys.argv:
    from sources import check
    check(range(4,9))

ver = run("--version")
require(ver.returncode == 0, ver.stderr)
print(ver.stdout.strip())
require("version 4.25.0," in ver.stdout, "Use the version in lean-toolchain.")
require(not re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|implemented_by)\b',src),
        "Incomplete or unchecked declaration.")
r = run(main.name)
require(r.returncode == 0 and "warning:" not in r.stdout + r.stderr, r.stdout + r.stderr)
ts = re.findall(r"^theorem (v\d\d_\w+) ",src,re.M)
reports = dict(re.findall(r"'Study\.(\w+)' depends on axioms: \[([^\]]*)\]",r.stdout))
require(len(ts) >= 17 and set(ts) == set(reports), "Missing statement or #print axioms report.")
for name in ts:
    ax = set(reports[name].split(", "))
    require(ax <= {"propext","Classical.choice","Quot.sound"}, (name,ax))
print(r.stdout.strip())
print(f"{len(ts)} 件の Lean 証明を確認。")
# Mutate only a copy. A parse error or broken environment is not a passing control.
for old,new,label in [
    ("(a*y - b*x)^2","(a*y + b*x)^2","外積の符号を反転"),
    ("(different : b≠a)","", "振り子で支点までの距離が異なるという仮定を削除"),
]:
    require(src.count(old)==1, "Mutation target changed.")
    line = src[:src.index(old)].count("\n")+1
    with TemporaryDirectory() as tmp:
        f = Path(tmp)/"Negative.lean"
        f.write_text(src.replace(old,new))
        bad = run(str(f))
        errors = re.findall(r'Negative\.lean:(\d+):\d+: error: ([^\n]*)',bad.stdout)
        require(bad.returncode!=0 and any(line<=int(n)<=line+6 and ("grind" in msg or "unsolved goals" in msg) for n,msg in errors),
                bad.stdout[:750]+bad.stderr[:180])
        print("誤りを検出　"+label)
