#!/usr/bin/env python3
"""書きかけの巻を、存在するファイルだけで試しに組む（作業用）。

使い方: python3 tools/draft.py --lang ja 15 [--out /tmp/名前]
  → /tmp/draft-v15.pdf と /tmp/draft-v15-ans.pdf（--out を付けると /tmp/名前.pdf と /tmp/名前-ans.pdf）
       python3 tools/draft.py 1 --lang en [--only 2,3]
  → 英語版（en/volumes/v01）。まだ訳していない節は飛ばして組む。--only を付けると、その節だけを組む（速い）
同じ巻を同時に何人かで組んでも、互いの一時ファイルを壊さない。"""
import os
import pathlib
import re
import sys

import subprocess

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import edition  # noqa: E402

lang, args = edition.pop_lang(sys.argv[1:])
only = None
if "--only" in args:
    i = args.index("--only")
    only = {f"sec{int(n):02d}" for n in args[i + 1].split(",")}
    del args[i:i + 2]
out_prefix = None
if "--out" in args:
    i = args.index("--out")
    out_prefix = args[i + 1]
    del args[i:i + 2]
v = int(args[0])
vdir = edition.vol_dir(v, lang)
out_prefix = out_prefix or f"/tmp/draft-{'en-' if lang == 'en' else ''}v{v:02d}"
for src, tag in (("main.typ", ""), ("answers.typ", "-ans")):
    if src == "answers.typ" and lang == "ja" and (vdir / "review.typ").exists():
        continue
    lines = []
    for ln in (vdir / src).read_text().splitlines():
        m = re.search(r'#include "(.+?)"', ln)
        if m and not (vdir / m[1]).exists():
            continue
        if m and only and m[1][:5] not in only:
            continue
        lines.append(ln)
    tmp = vdir / f"_draft-{os.getpid()}{tag}.typ"
    tmp.write_text("\n".join(lines) + "\n")
    out = f"{out_prefix}{tag}.pdf"
    try:
        subprocess.run(["typst", "compile", *edition.cli_args(lang), tmp, out], check=True)
        print("ok", out)
    finally:
        tmp.unlink()
