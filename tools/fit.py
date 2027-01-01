#!/usr/bin/env python3
"""節の最後のページの「取り残し」を、組み詰めで自動的になくす（組版役の道具）。

節の最後のページに「次へ」の囲みや数行だけが送られて残ったとき（pdfcheck の「取り残し」）、
その節の段落のあいだ（1.3em → 1.15em）と、囲み・図の上下のあき（0.8 倍）を1段だけ詰めて組み直す。
決めた段は言語別のvolumes/vNN/fit.json に書き、組むたびに同じ結果になるようにする。
字間・行間・文字の大きさは変えない。1段で残るときは、そのままにする（ページを減らすより、読みやすさを取る）。

使い方: python3 tools/fit.py --lang ja 15 25
        python3 tools/fit.py --lang en 1    （英語版。en/volumes/vNN/fit.json に書く）
"""
import json
import pathlib
import re
import subprocess
import sys

import pymupdf
from pypdf import PdfReader

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import edition  # noqa: E402
from pdfcheck import MM, chapter_pages  # noqa: E402

LANG, ARGS = edition.pop_lang(sys.argv[1:])

MAX_LEVEL = 1


def section_of_page(pdf_path):
    """ページ番号 → 節番号（しおりの「第N節」から）"""
    r = PdfReader(pdf_path)
    marks = []

    def walk(o, top=True):
        for it in o:
            if isinstance(it, list):
                walk(it, False)
            else:
                t = it.title
                if t.startswith("第") and "節" in t[:5]:
                    try:
                        n = int(t[1:t.index("節")])
                    except ValueError:
                        continue
                    marks.append((r.get_destination_page_number(it) + 1, n))
                elif LANG == "en" and (m := re.match(r"Section (\d+):", t)):
                    marks.append((r.get_destination_page_number(it) + 1, int(m[1])))
                elif (top if LANG == "en" else t in ("到達テスト", "記号と言葉", "この巻の地図", "入口テスト")):
                    marks.append((r.get_destination_page_number(it) + 1, None))
    walk(r.outline)
    marks.sort(key=lambda m: m[0])
    if LANG == "en":
        # 英語版の main.typ・answers.typ は、巻頭と巻末の章も fitted で包んである（鍵は "front" と "back"）
        first = min((p for p, n in marks if n is not None), default=10**6)
        marks = [(p, n if n is not None else "front" if p < first else "back") for p, n in marks]

    def f(p):
        cur = None
        for start, n in marks:
            if start <= p:
                cur = n
        return cur
    return f


def leftovers(pdf_path):
    """節（章）の最後のページに、囲みや数行だけが残っているページと、埋まっている割合（pdfcheck の「取り残し」と同じ決まりを、速く調べる）"""
    starts = chapter_pages(pdf_path)
    out = []
    with pymupdf.open(pdf_path) as d:
        n = len(d)
        for i, page in enumerate(d, 1):
            if i <= 1 or i in starts or not (i + 1 in starts or i == n):
                continue
            bottom = page.rect.height - 18 * MM
            ys = [b[3] for b in page.get_text("blocks") if b[4].strip() and b[3] < bottom and b[1] > 16 * MM]
            ys += [g["rect"].y1 for g in page.get_drawings() if g["rect"].y1 < bottom and g["rect"].y0 > 16 * MM]
            fill = (max(ys) - 20 * MM) / (page.rect.height - 40 * MM) if ys else 0
            if fill < 0.20:
                out.append((i, fill))
    return out


def build(v, prefix):
    subprocess.run([sys.executable, "-B", str(ROOT / "tools" / "draft.py"), str(v), "--out", prefix, "--lang", LANG], check=True, capture_output=True)


def main():
    vols = [int(a) for a in ARGS]
    left = set()
    for v in vols:
        fj = edition.vol_dir(v, LANG) / "fit.json"
        fit = json.loads(fj.read_text()) if fj.exists() else {"main": {}, "ans": {}}
        prefix = f"/tmp/fit-{'en-' if LANG == 'en' else ''}v{v:02d}"
        stuck = set()  # 詰めても取り残しが消えなかった節（もう詰めない）
        for rnd in range(4):
            build(v, prefix)
            changed = False
            for kind, path in (("main", f"{prefix}.pdf"), ("ans", f"{prefix}-ans.pdf")):
                combined = LANG == "ja" and (fj.parent / "review.typ").exists()
                if combined and kind == "ans":
                    continue
                if combined:
                    pdf = PdfReader(path)
                    answers = next(pdf.get_destination_page_number(m) + 1 for m in pdf.outline
                                   if not isinstance(m, list) and m.title == "入口テストの解答")
                sec = section_of_page(path)
                for p, _ in leftovers(path):
                    if combined:
                        kind = "ans" if p >= answers else "main"
                    n = sec(p)
                    if n is None:
                        left.add(f"第{v}巻 {kind} p{p}: 節の外（地図・テスト）")
                        continue
                    if (kind, str(n)) in stuck:
                        continue
                    lv = fit[kind].get(str(n), 0)
                    if lv < MAX_LEVEL:
                        fit[kind][str(n)] = lv + 1
                        changed = True
                        print(f"第{v}巻 {kind} {f'第{n}節' if isinstance(n, int) else n}：取り残し → 囲みと段落のあいだを {lv + 1} 段詰める")
                    else:
                        # 詰めても残るなら、詰めない組みに戻す（詰めるだけ損なので）
                        fit[kind][str(n)] = 0
                        stuck.add((kind, str(n)))
                        left.add(f"第{v}巻 {kind} {f'第{n}節' if isinstance(n, int) else n} p{p}: 詰めても残る（詰めずに、そのままにする）")
            fj.write_text(json.dumps(fit, indent=2, ensure_ascii=False, sort_keys=True) + "\n")
            if not changed:
                break
        fj.write_text(json.dumps({k: {n: lv for n, lv in d.items() if lv} for k, d in fit.items()}, indent=2, ensure_ascii=False, sort_keys=True) + "\n")
        build(v, prefix)
    for ln in sorted(left):
        print(ln)
    print("組み詰め：おわり" + (f"（{len(left)} か所は、短いページのまま）" if left else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
