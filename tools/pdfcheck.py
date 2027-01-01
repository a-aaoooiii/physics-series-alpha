#!/usr/bin/env python3
"""組み上がった PDF の機械チェック（審査役6「組版と図」の道具）。

  ・はみ出し：文字が版面の左右からはみ出していないか、本文がヘッダー・フッターの帯に入っていないか
  ・約物のぶつかり：和文の約物どうし（「、「」など）が詰まりすぎていないか、全角のコロンが次の字に食いこんでいないか
  ・行頭禁則：行の頭に「、」「。」「）」などが来ていないか
  ・間延び：両端揃えで和文の字間が広がりすぎた行がないか（字間の中央値が 0.10 字をこえる行。環境変数 PDFCHECK_TRACK で変えられる）
  ・空白：節の途中で、下半分近くが白いまま次のページへ送られていないか
  ・取り残し：節や章の最後のページに、囲み1つや数行だけが送られて残っていないか
  ・1行まとめ：2行に収まっているか
  ・書体：共通部品で決めた書体だけが使われているか（システムの書体に落ちていないか）

使い方: python3 tools/pdfcheck.py --lang ja .work/pdf/ja/volumes/*.pdf [...]
        python3 tools/pdfcheck.py --lang en .work/pdf/en/volumes/*.pdf [...]
英語版（--lang en）では、和文の約物と字間の代わりに、日本語の文字の残り・行頭の句読点・行末に残った番号の見出し語を調べ、
書体は IBM Plex だけ、「In short」（1行まとめ）は3行までとする。はみ出し・空白・取り残しは日本語版と同じ。
"""
import argparse
from concurrent.futures import ProcessPoolExecutor
from functools import partial
import statistics
import subprocess
import os
# 0.10 字：共通部品の字間の広げの上限（0.12 字）の手前。0.1 字をこえると「1 . 0 m m」のように字がばらけて見える
TRACK = float(os.environ.get("PDFCHECK_TRACK", "0.10"))
import re
import sys

import pdfplumber
from pypdf import PdfReader

import edition

MM = 72 / 25.4
PUNCT = set("、。，．・：；？！「」『』（）〔〕［］【】〈〉《》")
# 約物の字形が全角の枠のどこにあるか（枠の幅を1とした位置）。ぶつかりは字形どうしのすき間で判定する
INK_LEFT = set("、。，．」』）〕］】〉》")
# 行の頭に来てはいけない約物（行頭禁則）
LINE_HEAD_NG = set("、。，．」』）〕］】〉》：；？！")
INK_RIGHT = set("「『（〔［【〈《")
TALL_MATH = set("√∑∫∏∮∯∬∭()[]{}|‖⟨⟩")
# 使ってよい書体（共通部品で指定したものだけ。ほかの書体が出たら、システムの書体に落ちている）
FONTS_OK = ("BIZUDGothic-", "IBMPlexSans-", "IBMPlexMath-", "NewCMMath-")


def ink(ch):
    if ch in INK_LEFT:
        return 0.05, 0.45
    if ch in INK_RIGHT:
        return 0.55, 0.95
    return 0.3, 0.7


def is_cjk(ch):
    if len(ch) != 1:
        return False
    o = ord(ch)
    return 0x3000 <= o <= 0x30FF or 0x3400 <= o <= 0x9FFF or 0xFF00 <= o <= 0xFFEF


def chapter_pages(path):
    r = PdfReader(path)
    pages = set()
    for it in r.outline:
        if not isinstance(it, list):
            try:
                pages.add(r.get_destination_page_number(it) + 1)
            except Exception:
                pass
    return pages


def lines_of(chars):
    rows = []
    for ch in sorted(chars, key=lambda c: (round(c["top"]), c["x0"])):
        for row in rows:
            if abs(row[0]["top"] - ch["top"]) < 1.2 and abs(row[0]["size"] - ch["size"]) < 0.3:
                row.append(ch)
                break
        else:
            rows.append([ch])
    return [sorted(r, key=lambda c: c["x0"]) for r in rows]


def check(path, out, lang="ja"):
    fonts = FONTS_OK[1:] if lang == "en" else FONTS_OK
    summary_max = 3 if lang == "en" else 2
    starts = chapter_pages(path)
    with pdfplumber.open(path) as pdf:
        n = len(pdf.pages)
        stray = {}
        for i, page in enumerate(pdf.pages, 1):
            for c in page.chars:
                fn = c["fontname"].split("+")[-1]
                if not fn.startswith(fonts) and fn not in stray:
                    stray[fn] = (i, c["text"])
            W, H = page.width, page.height
            left, right = 18 * MM, W - 18 * MM
            top_b, bot_b = 20 * MM, H - 20 * MM
            chars = [c for c in page.chars if c["text"].strip()]
            body = [c for c in chars if c["size"] >= 9.2]
            for c in chars:
                # 行末の句読点は字形が枠の左半分にあるので、枠の右半分が版面の外に出るのは正しい
                allow_r = 0.5 * c["size"] if c["text"] in INK_LEFT else 0
                # 行頭の始め括弧は字形が枠の右半分にあるので、枠の左半分が版面の外に出るのは正しい
                allow_l = 0.5 * c["size"] if c["text"] in INK_RIGHT else 0
                if c["x1"] > right + 1.5 + allow_r or c["x0"] < left - 1.5 - allow_l:
                    out.append(f"{path} p{i}: 左右のはみ出し「{c['text']}」")
                    break
            for c in body:
                # 根号・大きな演算子・伸びるかっこは、字の枠が字形とずれた位置に置かれるので、帯の判定に使わない
                if c["text"] in TALL_MATH:
                    continue
                # 和文の字は字面の枠がそろっているので、2pt を超えて帯に入ったら知らせる。
                # 欧文や数式の字（√ や ∑ など）は、字の枠が字形より大きく上下に張り出すので、
                # 6pt を超えて入ったときだけ知らせる（行の最初や最後の √2 などを誤って拾わないため）
                tol = 2 if is_cjk(c["text"]) else 6
                # 章の扉のページにはヘッダーがないので、上の帯は見ない
                top_hit = c["top"] < top_b - tol and i not in starts
                if i > 1 and (c["bottom"] > bot_b + tol or top_hit):
                    out.append(f"{path} p{i}: 本文がヘッダー・フッターの帯に入っている「{c['text']}」")
                    break
            # 和文の字のあいだに、別の大きさの字（数字・数式の字）がはさまっているかを調べる
            bands = {}
            for c in page.chars:  # 空白（全角の空白も）を含めて数える
                bands.setdefault(round(c["top"] / 4), []).append(c)

            def between(a, b):
                k = round(a["top"] / 4)
                for kk in (k - 1, k, k + 1):
                    for c in bands.get(kk, ()):
                        if c is a or c is b:
                            continue
                        if abs(c["top"] - a["top"]) < 4 and c["x0"] >= a["x1"] - 0.5 and c["x1"] <= b["x0"] + 0.5:
                            return True
                return False

            if lang == "en":
                check_en_lines(path, i, page, left, out)
            for ln in lines_of(body) if lang == "ja" else ():
                size = ln[0]["size"]
                # 行頭禁則：閉じ括弧・句読点で始まる行（字形の枠が版面の左の端にある行だけ。表や図の中の行は除く）
                # （数字や数式の字は大きさが違って別の行に数えられるので、同じ高さで左に字があれば行頭ではない）
                h0 = ln[0]
                if h0["text"] in LINE_HEAD_NG and h0["x0"] < left + 2.5 * size and not any(
                        c is not h0 and c["text"].strip() and c["x1"] <= h0["x0"] + 0.5 and abs(c["bottom"] - h0["bottom"]) < 0.6 * size
                        for c in page.chars):
                    txt = "".join(c["text"] for c in ln)[:16]
                    out.append(f"{path} p{i}: 行頭に約物がきている「{txt}…」")
                pairs = list(zip(ln, ln[1:]))
                for a, b in pairs:
                    # 全角のコロンは字形が枠のまん中にあるので、送りが 0.6 字より狭いと次の字に食いこむ
                    if a["text"] == "：" and b["x0"] - a["x0"] < 0.6 * a["size"]:
                        out.append(f"{path} p{i}: 「：」が詰まって次の字に食いこんでいる「：{b['text']}」")
                    if a["text"] in PUNCT and b["text"] in PUNCT:
                        gap = (b["x0"] + ink(b["text"])[0] * size) - (a["x0"] + ink(a["text"])[1] * size)
                        if gap < 0:
                            out.append(f"{path} p{i}: 約物がぶつかっている「{a['text']}{b['text']}」")
                cj = [b["x0"] - a["x1"] for a, b in pairs
                      if is_cjk(a["text"]) and is_cjk(b["text"]) and a["text"] not in PUNCT and b["text"] not in PUNCT
                      and not between(a, b)]
                # 数式がほとんどで、和文の字の組が3つに満たない行（「で す 。 … か ら 、」）は、約物を含む組でも調べる。
                # 約物の字の枠も全角の送りなので、詰まっていなければ枠どうしのすき間はほぼ0（約物を詰めた組は負）になる
                if len(cj) < 3:
                    cj = [b["x0"] - a["x1"] for a, b in pairs
                          if is_cjk(a["text"]) and is_cjk(b["text"]) and not between(a, b)]
                # 和文の字間が広がった行。数式の多い行は和文の字が少ないので、3組あれば調べる
                # 両端そろえで広がった行は、どの字間も一様に広がる。表の行は、セルの中は詰まり、セルのあいだだけが広い
                # 和文の字の組が2つしかない行（「で す 。」だけが和文の行）は、両方の組が大きく広がっているときだけ拾う
                wide2 = len(cj) == 2 and min(cj) > 2.5 * TRACK * size
                if wide2 or (len(cj) >= 3 and statistics.median(cj) > TRACK * size and sorted(cj)[len(cj) // 4] > (TRACK - 0.025) * size):
                    txt = "".join(c["text"] for c in ln)[:24]
                    out.append(f"{path} p{i}: 字間が広がった行「{txt}…」")
            if i < n and (i + 1) not in starts and i not in starts and i > 1:
                objs = body + [o for o in page.rects + page.lines + page.curves + page.images
                               if top_b - 2 < o["top"] and o["bottom"] < bot_b + 2]
                if objs:
                    lowest = max(o["bottom"] for o in objs)
                    fill = (lowest - top_b) / (bot_b - top_b)
                    if fill < 0.6:
                        out.append(f"{path} p{i}: 節の途中なのにページの {int((1 - fill) * 100)}% が白い（大きな囲みや図が次へ送られた）")
            # 節や章の最後のページに、囲み1つや数行だけが送られて残っていないか
            if 1 < i < n and (i + 1) in starts and i not in starts:
                objs = body + [o for o in page.rects + page.lines + page.curves + page.images
                               if top_b - 2 < o["top"] and o["bottom"] < bot_b + 2]
                if objs:
                    lowest = max(o["bottom"] for o in objs)
                    fill = (lowest - top_b) / (bot_b - top_b)
                    if fill < 0.25:
                        out.append(f"{path} p{i}: 節（章）の最後のページに、囲みや数行だけが残っている（ページの {int(fill * 100)}% だけ）")
            # 1行まとめは2行まで：緑の囲みの中で、見出し「1行まとめ」より下にある行を数える
            for top in summary_label_tops(page, lang):
                boxes = [o for o in page.rects + page.curves
                         if is_green_fill(o.get("non_stroking_color")) and o["top"] - 2 < top < o["bottom"]]
                if not boxes:
                    continue
                bx = min(boxes, key=lambda o: o["bottom"] - o["top"])
                inside = [c for c in page.chars if c["top"] > top + 4 and c["bottom"] < bx["bottom"] + 1
                          and bx["x0"] < c["x0"] < bx["x1"] and c["size"] >= 9.2 and c["text"] not in TALL_MATH]
                rows = []
                for ch in sorted(inside, key=lambda c: c["top"]):
                    if not rows or ch["top"] - rows[-1] > 0.6 * ch["size"]:
                        rows.append(ch["top"])
                if len(rows) > summary_max:
                    out.append(f"{path} p{i}: 1行まとめが {len(rows)} 行ある（{summary_max}行まで）")
            page.close()
        for fn, (pg, ch) in stray.items():
            out.append(f"{path} p{pg}: 共通部品にない書体「{fn}」が使われている（「{ch}」など。システムの書体に落ちている）")


# 行末に残ると、番号や式だけが次の行へ離れる語
EN_TAIL = re.compile(r"\b(?:Volumes?|Sections?|Figures?|Steps?|Problems?|Equations?)$")
EN_HEAD_NG = set(",.;:!?)]”’%")


def check_en_lines(path, i, page, left, out):
    """英語版の行：日本語の文字、行頭の句読点、行末に残った「Section」など"""
    left_over = [c["text"] for c in page.chars if is_cjk(c["text"])]
    if left_over:
        out.append(f"{path} p{i}: 日本語の文字が残っている「{''.join(left_over[:12])}」")
    for ln in page.extract_text_lines(strip=True, return_chars=True):
        cs = [c for c in ln["chars"] if c["text"].strip()]
        if not cs or max(c["size"] for c in cs) < 8.4 or cs[0]["size"] < 8.4:
            continue
        if cs[0]["text"] in EN_HEAD_NG:
            out.append(f"{path} p{i}: 行頭に句読点がきている「{ln['text'][:24]}…」")
        if EN_TAIL.search(ln["text"]) and len(ln["text"]) > 40 and not re.fullmatch(
                r"(?:Related: )?Section \d+:? (?:First|Second)-Order Linear Differential Equations", ln["text"]):
            out.append(f"{path} p{i}: 行末に番号のない「{ln['text'][-24:]}」（番号が次の行へ離れている）")


def is_green_fill(col):
    """共通部品の c.green-l（#e9f5ee）で塗った囲みか。"""
    try:
        r, g, b = col
    except (TypeError, ValueError):
        return False
    return abs(r - 0.914) < 0.01 and abs(g - 0.961) < 0.01 and abs(b - 0.933) < 0.01


def summary_label_tops(page, lang):
    """「1行まとめ」の見出し（9.5pt の太字）の位置を返す。"""
    chars = [c for c in page.chars if abs(c["size"] - 9.5) < 0.2 and "Bold" in c["fontname"]]
    tops = []
    for ln in lines_of(chars):
        # 「1」は欧文の書体で少し下にずれるので、和文の「行まとめ」で見つける
        label = "".join(c["text"] for c in ln)
        if label.lstrip("1").startswith("行まとめ") or (lang == "en" and label.replace(" ", "") == "Inshort"):
            tops.append(ln[0]["top"])
    return tops


def check_file(path, lang):
    findings = []
    lang = lang or ("en" if os.path.basename(path).startswith("en-") else "ja")
    try:
        # Combined Japanese volumes have their own chapter and link conventions.
        if lang == "ja" and re.fullmatch(r"ja-textbook-v\d\d-v[\d.]+\.pdf", os.path.basename(path)):
            for script in ("check_pdf.py", "check_layout.py"):
                result = subprocess.run([sys.executable, "-B", edition.ROOT / "tools" / script, path],
                                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
                if result.returncode:
                    findings.append(f"{path}: {script} exited {result.returncode}\n{result.stdout.rstrip()}")
        else:
            check(path, findings, lang)
    except Exception as exc:
        findings.append(f"{path}: {type(exc).__name__}: {exc}")
    return findings


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--lang", choices=("ja", "en"))
    parser.add_argument("--workers", type=int)
    parser.add_argument("pdfs", nargs="+")
    args = parser.parse_args()
    workers = edition.worker_count(parser, args.workers, args.pdfs)
    count = 0
    with ProcessPoolExecutor(workers) as pool:
        results = pool.map(partial(check_file, lang=args.lang), args.pdfs)
        for path, findings in zip(args.pdfs, results):
            count += len(findings)
            print(*(findings or [f"OK  {path}"]), sep="\n", flush=True)
    print(f"pdfcheck：{count} 件")
    return int(bool(count))


if __name__ == "__main__":
    sys.exit(main())
