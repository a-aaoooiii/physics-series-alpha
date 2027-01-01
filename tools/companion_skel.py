#!/usr/bin/env python3
"""問題集・読み物の1冊の骨組みを作る（もうあるファイルは書きかえない）。

使い方:
  python3 tools/companion_skel.py p2      # problems/p02/：main・answers・ans-front・hints・fit.json・checks/
  python3 tools/companion_skel.py r2      # readers/r02/：main・fit.json・checks/

問題の数と章の数は、目次案（SPEC/plans/pNN.md・rNN.md）から数える。巻の題・副題・部は、本編の main.typ から写す。
front.typ と本文は、書き手が第1巻を見本に書く。
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
LV = (("kihon", "基本"), ("hyojun", "標準"), ("hatten", "発展"), ("sogo", "総合"))


def meta(n):
    s = (ROOT / f"ja/volumes/v{n:02d}/main.typ").read_text()
    return {k: re.search(k + r': "([^"]*)"', s)[1] for k in ("vol", "title", "subtitle", "part")}


def put(p, s):
    p.parent.mkdir(parents=True, exist_ok=True)
    if p.exists():
        print("そのまま:", p.relative_to(ROOT))
    else:
        p.write_text(s)
        print("作った:", p.relative_to(ROOT))


def problems(n):
    m, d = meta(n), ROOT / f"ja/problems/p{n:02d}"
    plan = (ROOT / f"SPEC/plans/p{n:02d}.md").read_text()
    cnt = {k: len({int(x) for x in re.findall(rf"^\| \**{ja}(\d+)\** \|", plan, re.M)}) for k, ja in LV}
    head = '#import "/template/companion.typ": *\n#let fit = json("fit.json")\n#show: book.with(kind: "%s", vol: "{vol}", title: "{title}", subtitle: "{subtitle}", part: "{part}")\n'.format(**m)

    def body(which, suf):
        out = ""
        for k, _ in LV:
            inc = "".join(f'#include "{k}{i:02d}{suf}.typ"\n' for i in range(1, cnt[k] + 1))
            out += f'#fitted(fit, "{which}", "{k}")[\n#level-start("{k}")\n{inc}]\n'
        return out

    put(d / "main.typ", head % "prob" + '#include "front.typ"\n' + body("main", "") + '#fitted(fit, "main", "hint")[\n#level-start("hint")\n#include "hints.typ"\n]\n')
    put(d / "answers.typ", head % "prob-ans" + '#include "ans-front.typ"\n' + body("ans", "-ans"))
    s = (ROOT / "ja/problems/p01/ans-front.typ").read_text()
    s = re.sub(r'vol: "[^"]*", title: "[^"]*", subtitle: "[^"]*", part: "[^"]*"', 'vol: "{vol}", title: "{title}", subtitle: "{subtitle}", part: "{part}"'.format(**m), s)
    s = s.replace("本編 第1巻", f"本編 第{n}巻").replace("問題集の27問", f"問題集の{sum(cnt.values())}問")
    put(d / "ans-front.typ", s)
    put(d / "hints.typ", (ROOT / "ja/problems/p01/hints.typ").read_text())
    put(d / "fit.json", '{\n  "ans": {},\n  "main": {}\n}\n')
    (d / "checks").mkdir(exist_ok=True)
    print("問題の数：", "、".join(f"{ja}{cnt[k]}" for k, ja in LV))


def readers(n):
    m, d = meta(n), ROOT / f"ja/readers/r{n:02d}"
    plan = (ROOT / f"SPEC/plans/r{n:02d}.md").read_text()
    ch = len({int(x) for x in re.findall(r"^\| \**第(\d+)章", plan, re.M)})
    cand = [x.strip("*") for line in plan.split("\n") if "副題" in line for x in re.findall(r"「([^」]*)」", line)]
    cand = [x for x in cand if x.endswith(("か", "？"))]  # 副題は問いの形（SPEC/reader.md 11 の 4）
    q = cand and [None, cand[0]]
    s = ('#import "/template/companion.typ": *\n#let fit = json("fit.json")\n'
         '#show: book.with(kind: "reader", vol: "{vol}", title: "{title}", subtitle: "SUB", part: "{part}", total: TOTAL)\n'.format(**m)
         .replace("SUB", q[1] if q else "（副題）").replace("TOTAL", str(ch)))
    s += '#include "front.typ"\n#fitted(fit, "main", "intro")[#include "intro.typ"]\n'
    s += "".join(f'#fitted(fit, "main", "{i}")[#include "ch{i}.typ"]\n' for i in range(1, ch + 1))
    s += '#fitted(fit, "main", "outro")[#include "outro.typ"]\n#include "words.typ"\n'
    put(d / "main.typ", s)
    put(d / "fit.json", '{\n  "main": {}\n}\n')
    (d / "checks").mkdir(exist_ok=True)
    print("章の数：", ch, "　副題：", q[1] if q else "見つからない（main.typ に書く）")


if __name__ == "__main__":
    for a in sys.argv[1:]:
        (problems if a[0] == "p" else readers)(int(a[1:]))
