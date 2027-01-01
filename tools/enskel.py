#!/usr/bin/env python3
"""英語版の、訳さなくてよいところを作る。

使い方:
  python3 tools/enskel.py all        # 全巻の main.typ・answers.typ・ans-cover.typ・fit.json（題は用語表から取る。作成済みの巻は維持する）
  python3 tools/enskel.py 12         # 第12巻だけ
  python3 tools/enskel.py 12 3       # 第12巻 第3節の書き出し：図のコードを写し、道を英語版に合わせた sec03.typ を作る
                                     # （もうあるときは何もしない）。訳す必要のある図の中の文字の行も出す
"""
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import edition  # noqa: E402
from enterms import Terms  # noqa: E402

CJK = r"[\u3000-\u30ff\u3400-\u9fff\uff00-\uffef]"
COVER = '''#import "/en/template/physics.typ": *

#cover(
  {head}, kind: "ans",
  outcomes: (
    [The solutions to the Readiness Test, the section problems, and the Mastery Test appear in the same order as in the Textbook.],
    [Each solution is written out line by line, with the same care as the main text. Do not compare only the formulas. Read the explanations in words as well.],
    [Every solution ends with “What this problem checks.” The test solutions also tell you where to go back to if you got stuck.],
  ),
  info: (
    [This book is easiest to use side by side with the Textbook.],
    [December 2026, First edition],
  ),
)
'''


def head(v, t):
    title, sub = t.vol_title[v]
    p = t.vol_part[v]
    title, sub = title.replace("'", "’"), sub.replace("'", "’")
    return f'vol: "Volume {v}", title: "{title}", subtitle: "{sub}", part: "Part {p}: {t.part_title[p]}"'


def fix_paths(s, v):
    """日本語版の置き場所からの道を、en/volumes/vNN/ からの道に直す（共通の部品やデータは、日本語版のものをそのまま使う）"""
    s = s.replace('"/template/physics.typ"', '"/en/template/physics.typ"')
    return re.sub(r'(#import |json\(|image\()"(?!/|\.\./|@|fit\.json)([^"]+)"', rf'\1"/ja/volumes/v{v:02d}/\2"', s)


def volume(v, t):
    d = edition.vol_dir(v, "en")
    if (d / "main.typ").exists():
        return
    d.mkdir(parents=True, exist_ok=True)
    for name in ("main.typ", "answers.typ"):
        ja = edition.vol_dir(v, "ja")
        if (ja / "answers.typ").exists():
            source = (ja / name).read_text()
        else:
            # The combined Japanese source has no standalone answers.typ.
            book = (ja / "main.typ").read_text()
            if name == "main.typ":
                source = book.split('#include "review.typ"')[0]
            else:
                header = book.splitlines()[:3]
                header[-1] = header[-1].removesuffix(")") + ', kind: "ans")'
                section = book[book.index('#include "ans-front.typ"'):].split('#include "review-ans.typ"')[0]
                source = "\n".join([*header, '#include "ans-cover.typ"', section])
        s = fix_paths(source, v)
        s = re.sub(r'vol: "[^"]*", title: "[^"]*", subtitle: "[^"]*", part: "[^"]*"', lambda m: head(v, t), s)
        kind = "main" if name == "main.typ" else "ans"
        # 巻頭と巻末の章も、組み詰め（tools/fit.py --lang en）が使えるように fitted で包む
        s = re.sub(r'(?m)^#include "((?:ans-)?(front|back)\.typ)"$', lambda m: f'#fitted(fit, "{kind}", "{m[2]}")[#include "{m[1]}"]', s)
        (d / name).write_text(s)
    (d / "ans-cover.typ").write_text(COVER.replace("{head}", head(v, t)))
    if not (d / "fit.json").exists():
        (d / "fit.json").write_text('{\n  "ans": {},\n  "main": {}\n}\n')


def fix_comments(s):
    """日本語のコメントは、「// Figure 2.1」のような印だけ残して消す（くわしい説明は日本語版にある）"""
    out = []
    for ln in s.splitlines():
        m = re.search(r"(?<!:)//(.*)$", ln)
        if m and re.search(CJK, m[1]):
            fig = re.match(r"\s*図\s*(\d+\.\d+(?:\([a-z]\))?)", m[1])
            code = ln[:m.start()].rstrip()
            if re.fullmatch(r"[\s─]*図[\s─]*", m[1]):
                ln = "// ── Figures ────────────────────────────────────────"
            elif fig:
                ln = f"{ln[:m.start()]}// Figure {fig[1]}"
            elif code:
                ln = code
            else:
                continue
        out.append(ln)
    return "\n".join(out)


def section(v, n):
    d = edition.vol_dir(v, "en")
    out = d / f"sec{n:02d}.typ"
    if out.exists():
        print("もうあります:", out)
    else:
        s = fix_paths((edition.vol_dir(v, "ja") / out.name).read_text(), v)
        i = s.index("#opener(")
        out.write_text(fix_comments(s[:i].rstrip()) + "\n\n")
        print("作りました:", out, "（図のコードまで。#opener から下を書き足す）")
    for k, ln in enumerate(out.read_text().splitlines(), 1):
        if "#opener(" in ln:
            break
        if re.search(CJK, ln):
            print(f"訳す {k}: {ln.strip()}")


def main():
    a = sys.argv[1:]
    t = Terms()
    if len(a) == 2:
        volume(int(a[0]), t)
        section(int(a[0]), int(a[1]))
    else:
        vols = sorted(t.vol_title) if a[0] == "all" else [int(a[0])]
        for v in vols:
            volume(v, t)
        print(f"{len(vols)} 巻の main.typ・answers.typ・ans-cover.typ・fit.json を作りました")


if __name__ == "__main__":
    main()
