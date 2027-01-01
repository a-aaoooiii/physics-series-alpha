#!/usr/bin/env python3
"""問題集・読み物の巻を、存在するファイルだけで試しに組み、確かめる（試作の道具。decisions.md 4）。

使い方:
  python3 tools/draft_companion.py p1 [--out /tmp/名前] [--quick | --lint] [--fit]
      問題集 第1巻（problems/p01/main.typ と answers.typ）
      → /tmp/draft-p01.pdf と /tmp/draft-p01-ans.pdf（--out を付けると /tmp/名前.pdf と /tmp/名前-ans.pdf）
  python3 tools/draft_companion.py r1 [--out /tmp/名前] [--quick | --lint] [--fit]
      読み物 第1巻（readers/r01/main.typ）→ /tmp/draft-r01.pdf

組んだあと、次をかける（--quick なら組むだけ）。
  1. 本編の lint の規則（tools/lint.py の RULES・MATH_RULES と、節の参照の確かめ）を、その系列の原稿すべてに
  2. 系列の確かめ
     問題集：問題と解説のファイルが対になり、番号・段階・題・札がそろう／札の節が設計図にあり、使ってよい巻の範囲／
             段階・目安が書いてある／解説の5つの部分（方針・解き方・確かめ・よくある誤り・もう一歩）がこの順／
             標準・発展・総合にヒントがある／先の巻は「もう一歩」の中だけで「第N巻 第M節「題」」の形／
             本編への指し先は札と「戻る場所」だけ／「本編との違い」のコメント／節の網羅・型の数・問題の数・時間の合計
     読み物：別行の式の数（1冊12本・1章3本まで）と式の組み立て（1冊3か所まで）／問題の部品がない／
             章の札と「本編では」の節が設計図にある／「第N巻 第M節」は「本編では」とおわりにだけ、先の巻はおわりにの「次の巻へ」だけ／
             タメ口・呼び名・「簡単です」／感嘆符（1章に1つ）と「ざっくり言うと」（1章に2つ）／章の形（扉 → 本体 → ひとことで言うと → 本編では）
  3. tools/pdfcheck.py を、組んだ PDF に
  4. 検算（problems/pNN/checks/*.py、readers/rNN/checks/*.py）を走らせる
--lint：組んだあと、lint と系列の確かめだけをかける（pdfcheck と検算を省く。数秒）。
--fit：pdfcheck の「取り残し」が出た段階（章）の段落と囲みのあきを1段ずつ詰め、fit.json に書く（本編の fit.py と同じ）。

本編の道具（draft.py・lint.py・pdfcheck.py・fit.py）は変えずに、import して使う。
同じ巻を同時に何人かで組んでも、互いの一時ファイルを壊さない。
"""
import json
import os
import pathlib
import re
import subprocess
import sys

import typst

ROOT = pathlib.Path(__file__).resolve().parent.parent
FONTS = ROOT / "template" / "fonts"
sys.path.insert(0, str(ROOT / "tools"))

LEVELS = {"kihon": "基本", "hyojun": "標準", "hatten": "発展", "sogo": "総合"}
# problems.md 2 の表：1冊の問題の数の目安
LEVEL_COUNT = {"kihon": (8, 12), "hyojun": (8, 12), "hatten": (4, 6), "sogo": (1, 2)}
TYPE_MIN = {"長い計算": 3, "見積もり": 2, "作図": 3, "説明": 3}


# ── 組む ───────────────────────────────────────────────
def parse_target(arg):
    m = re.fullmatch(r"([pr])(\d+)", arg)
    if not m:
        raise SystemExit(f"巻の指定は p1（問題集 第1巻）か r1（読み物 第1巻）の形にしてください：{arg}")
    line, n = m[1], int(m[2])
    if line == "p":
        return line, n, ROOT / "ja/problems" / f"p{n:02d}", (("main.typ", ""), ("answers.typ", "-ans"))
    return line, n, ROOT / "ja/readers" / f"r{n:02d}", (("main.typ", ""),)


BROKEN = []  # 組めなかったので飛ばしたファイル（(ファイル, エラー) の並び）


def expand_includes(vdir, src_lines):
    """include だけでできたファイル（hints.typ など）を、その場に展開する（1ファイルずつ飛ばせるように）。"""
    out = []
    for ln in src_lines:
        m = re.fullmatch(r'\s*#include "(.+?)"\s*', ln)
        if m and (vdir / m[1]).exists():
            body = [x for x in (vdir / m[1]).read_text().splitlines() if x.strip() and not x.strip().startswith("//")]
            if body and all(re.fullmatch(r'\s*#include "(.+?)"\s*', x) for x in body):
                out.extend(expand_includes(vdir, body))
                continue
        out.append(ln)
    return out


def compile_skipping_missing(vdir, src, out):
    """まだないファイルの include を飛ばして組む（本編の draft.py と同じ組み方）。

    どれかのファイルで組めない（Typst のエラー）ときは、そのファイルだけを飛ばして組み直し、
    エラーの場所（ファイル・行）を知らせる。ほかの係の原稿が組めなくても、自分の原稿を組んで確かめられるように。"""
    src_lines = expand_includes(vdir, (vdir / src).read_text().splitlines())
    skipped, bad = [], {}
    for attempt in range(12):
        lines = []
        skipped = []
        for ln in src_lines:
            m = re.search(r'#include "(.+?)"', ln)
            if m and not (vdir / m[1]).exists():
                skipped.append(m[1])
                continue
            if m and m[1] in bad:
                continue
            lines.append(ln)
        tmp = vdir / f"_draft-{os.getpid()}-{src}"
        tmp.write_text("\n".join(lines) + "\n")
        try:
            typst.compile(str(tmp), output=out, root=str(ROOT), font_paths=[str(FONTS)])
            break
        except typst.TypstError as e:
            diag = getattr(e, "diagnostic", None) or str(e)
            incs = [m[1] for ln in lines for m in [re.search(r'#include "(.+?)"', ln)] if m]
            culprit = None
            for name in re.findall(r"while including `([^`]+)`", diag):
                if name in incs:
                    culprit = name
            if culprit is None:
                # エラーの場所が原稿のファイルなら、そのファイルを飛ばす
                for f in re.findall(r"┌─ ([^:\s]+\.typ):\d+", diag):
                    if pathlib.Path(f).name in incs:
                        culprit = pathlib.Path(f).name
                        break
            if culprit is None:
                print(diag, file=sys.stderr)
                raise SystemExit(f"{src} が組めません（どの原稿のエラーか切り分けられませんでした。上のメッセージを見てください）")
            bad[culprit] = diag.strip()
        finally:
            tmp.unlink()
    for name, diag in bad.items():
        BROKEN.append((str((vdir / name).relative_to(ROOT)), diag))
        print(f"組めないので飛ばしたファイル：{name}\n" + "\n".join("    " + x for x in diag.splitlines()[:8]), file=sys.stderr)
    return skipped + [f"{b}（エラー）" for b in bad]


def manuscripts(vdir):
    return sorted(f for f in vdir.glob("*.typ") if not f.name.startswith("_draft"))


# ── 原稿を読む小さな道具 ───────────────────────────────
def strip_comments(text):
    """コメントを空白に置きかえる（行と位置は保つ）。"""
    return re.sub(r"(?m)(?<!:)//.*$", lambda m: " " * len(m[0]), text)


def match_close(text, i):
    """text[i] の開きかっこ（( [ {）に対応する閉じかっこの位置。文字列 "…" と式 $…$ の中は数えない
    （式の中では [0, 1) のような対にならないかっこも書けるため）。"""
    pairs = {"(": ")", "[": "]", "{": "}"}
    stack = [pairs[text[i]]]
    j = i + 1
    in_str = False
    while j < len(text) and stack:
        ch = text[j]
        if in_str:
            if ch == "\\":
                j += 2
                continue
            if ch == '"':
                in_str = False
        elif ch == "$":
            k = j + 1
            while k < len(text) and not (text[k] == "$" and text[k - 1] != "\\"):
                k += 1
            j = k + 1
            continue
        elif ch == '"' and stack[-1] in ")}":
            in_str = True
        elif ch in pairs:
            stack.append(pairs[ch])
        elif ch == stack[-1]:
            stack.pop()
        elif ch == "\\":
            j += 2
            continue
        j += 1
    return j - 1 if not stack else None


def calls(text, name):
    """`#name(…)[…]` の呼び出しを探し、(始まり, 引数の文字列, うしろの中身の文字列か None, 終わり) を返す。"""
    out = []
    for m in re.finditer(rf"#{re.escape(name)}\b", text):
        i = m.end()
        args, body = "", None
        if i < len(text) and text[i] == "(":
            k = match_close(text, i)
            if k is None:
                continue
            args = text[i + 1:k]
            i = k + 1
        if i < len(text) and text[i] == "[":
            k = match_close(text, i)
            if k is None:
                continue
            body = text[i + 1:k]
            i = k + 1
        out.append((m.start(), args, body, i))
    return out


def arg_content(args, key):
    """名前つき引数 key: […] の中身（なければ None）。"""
    m = re.search(rf"(?<![\w-]){re.escape(key)}:\s*\[", args)
    if not m:
        return None
    k = match_close(args, m.end() - 1)
    return args[m.end():k] if k is not None else None


def arg_str(args, key):
    m = re.search(rf'(?<![\w-]){re.escape(key)}:\s*"([^"]*)"', args)
    return m[1] if m else None


def arg_tuple(args, key):
    m = re.search(rf"(?<![\w-]){re.escape(key)}:\s*\(", args)
    if not m:
        return None
    k = match_close(args, m.end() - 1)
    inner = args[m.end():k] if k is not None else ""
    return [s.strip() for s in re.findall(r"\[([^\]]*)\]", inner)]


def first_pos(args):
    m = re.match(r"\s*\[([^\]]*)\]", args)
    return m[1].strip() if m else None


def norm(s):
    import unicodedata
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s or ""))


def fuda_parse(s):
    out = []
    for it in re.split(r"[,、]", s or ""):
        it = it.strip()
        if not it:
            continue
        ps = it.split("-")
        try:
            out.append((int(ps[0]), int(ps[1]) if len(ps) > 1 else None))
        except ValueError:
            out.append((None, None))
    return out


def minutes(s):
    s = s or ""
    h = re.search(r"(\d+)\s*時間", s)
    m = re.search(r"(\d+)\s*分", s)
    return (int(h[1]) * 60 if h else 0) + (int(m[1]) if m else 0)


def spans_of(text, heads):
    """部品の中身の範囲（`#further[` などのかっこの中）。"""
    spans = []
    for head in heads:
        for st, args, body, end in calls(text, head):
            spans.append((st, end))
    return spans


def inside(pos, spans):
    return any(a <= pos < b for a, b in spans)


def display_equations(text):
    """別行の式（$ の内側の両端が空白）の中身の並び。lint.py と同じ見分け方。"""
    nc = strip_comments(text)
    ds = [m.start() for m in re.finditer(r"(?<!\\)\$", nc)]
    out = []
    for a, b in zip(ds[0::2], ds[1::2]):
        body = nc[a + 1:b]
        if body[:1].isspace() and body[-1:].isspace():
            out.append((a, body))
    return out


def equal_signs(eq):
    return len(re.findall(r"(?<![<>!=])=(?!=)", eq))


# ── 本編の lint の規則 ─────────────────────────────────
def run_lint(vdir, vol, out):
    import lint as L
    import spine as S
    spine = S.load_spine()
    nsec = len(spine[vol]["secs"]) if vol in spine else 0
    for f in manuscripts(vdir):
        L.lint_file(f, out)
        L.check_refs(f, vol, spine, nsec, out)
    return spine


# ── 問題集の確かめ ─────────────────────────────────────
def check_problems(vdir, n, spine, out, stats):
    rel = lambda p: p.relative_to(ROOT)  # noqa: E731
    probs, sols, hints = {}, {}, {}
    for f in manuscripts(vdir):
        m = re.fullmatch(r"(kihon|hyojun|hatten|sogo)(\d\d)(-ans)?", f.stem)
        if not m:
            continue
        lv, num, is_ans = m[1], int(m[2]), bool(m[3])
        raw = f.read_text()
        text = strip_comments(raw)
        cs = calls(text, "solution" if is_ans else "problem")
        if len(cs) != 1:
            out.append(f"{rel(f)}: #{'solution' if is_ans else 'problem'} がちょうど1つではない（{len(cs)} 個）")
            continue
        st, args, body, end = cs[0]
        d = dict(file=f, id=first_pos(args), level=arg_str(args, "level"), title=arg_content(args, "title"),
                 fuda=arg_str(args, "fuda"), time=arg_content(args, "time"), types=arg_tuple(args, "types"),
                 secs=arg_str(args, "secs"), aim=arg_content(args, "aim"), back=arg_content(args, "back"),
                 body=body or "", text=text, raw=raw)
        if d["id"] != str(num):
            out.append(f"{rel(f)}: 番号 [{d['id']}] がファイル名（{num}）と違う")
        if d["level"] != lv:
            out.append(f"{rel(f)}: 段階 level: \"{d['level']}\" がファイル名（{lv}）と違う")
        if not d["title"] or not d["title"].strip():
            out.append(f"{rel(f)}: 題（title）がない")
        if not d["fuda"]:
            out.append(f"{rel(f)}: 札（fuda）がない")
        (sols if is_ans else probs)[(lv, num)] = d

    # 問題ごとの確かめ
    for key, p in sorted(probs.items(), key=lambda kv: (list(LEVELS).index(kv[0][0]), kv[0][1])):
        f = p["file"]
        name = f"{LEVELS[key[0]]}{key[1]}"
        if not re.search(r"//\s*本編との違い[：:]\s*\S", p["raw"]) or re.search(r"//\s*本編との違い[：:]\s*（係", p["raw"]):
            out.append(f"{rel(f)}: 頭に「// 本編との違い：…」のコメントがない（{name}）")
        if not p["time"]:
            out.append(f"{rel(f)}: 目安（time）がない（{name}）")
        # 札：設計図にあるか、使ってよい巻か、4つまで、前の巻は1つまで
        fu = fuda_parse(p["fuda"])
        secs_n = [s for v, s in fu if s is not None]
        if len(secs_n) > 4:
            out.append(f"{rel(f)}: 札の節が {len(secs_n)} 個ある（主に使う節を4つまで。総合は \"{n}\" だけでもよい）（{name}）")
        if sum(1 for v, s in fu if v is not None and v < n and s is not None) > 1:
            out.append(f"{rel(f)}: 札に前の巻の節が2つ以上ある（1つまで）（{name}）")
        for v, s in fuda_parse(p["fuda"]) + fuda_parse(p["secs"]):
            if v is None or v not in spine:
                out.append(f"{rel(f)}: 札「{p['fuda']}」の巻が設計図にない（{name}）")
            elif v > n:
                out.append(f"{rel(f)}: 札に第{v}巻がある（問題集 第{n}巻で使えるのは第{n}巻まで）（{name}）")
            elif s is not None and s not in spine[v]["secs"]:
                out.append(f"{rel(f)}: 札の〔{v}-{s}〕が設計図にない（{name}）")
        # 対になる解説
        s = sols.get(key)
        if not s:
            out.append(f"{rel(f)}: 解説のファイル {f.stem}-ans.typ がない（{name}）")
        else:
            if norm(s["title"]) != norm(p["title"]):
                out.append(f"{rel(s['file'])}: 題が問題と違う（問題「{p['title']}」、解説「{s['title']}」）")
            if set(fuda_parse(s["fuda"])) != set(fu):
                out.append(f"{rel(s['file'])}: 戻る場所の節（fuda: \"{s['fuda']}\"）が問題の札（\"{p['fuda']}\"）と違う")
            if not s["aim"] or not s["aim"].strip():
                out.append(f"{rel(s['file'])}: ねらい（aim）がない（{name}）")
            if not s["back"] or not s["back"].strip():
                out.append(f"{rel(s['file'])}: 戻る場所の道具の名前（back）がない（{name}）")
            # 5つの部分がこの順に、1回ずつ
            pos = []
            for part in ("plan", "solve", "verify", "pitfall", "further"):
                found = [st for st, *_ in calls(s["body"], part)]
                if len(found) != 1:
                    out.append(f"{rel(s['file'])}: #{part} が {len(found)} 個ある（1つずつ置く）（{name}）")
                pos.append(found[0] if found else -1)
            if -1 not in pos and pos != sorted(pos):
                out.append(f"{rel(s['file'])}: 解説の5つの部分が plan → solve → verify → pitfall → further の順になっていない（{name}）")
            vs = calls(s["body"], "verify")
            if vs:
                given = [k for k in ("unit", "limit", "number", "other") if arg_content(vs[0][1], k) is not None]
                need = 2 if key[0] == "kihon" else 3
                if len(given) < need:
                    out.append(f"{rel(s['file'])}: 確かめが {len(given)} つ（{'基本は2つ以上' if need == 2 else '標準・発展・総合は3つ'}）（{name}）")
    for key, s in sols.items():
        if key not in probs:
            out.append(f"{rel(s['file'])}: 対になる問題のファイルがない")

    # ヒント
    for f in manuscripts(vdir):
        if not f.stem.startswith("hints"):
            continue
        text = strip_comments(f.read_text())
        for st, args, body, end in calls(text, "hint"):
            hid, hlv = first_pos(args), arg_str(args, "level")
            try:
                k = (hlv, int(hid))
            except (TypeError, ValueError):
                out.append(f"{rel(f)}: ヒントの番号か段階が読めない（{args.strip()[:30]}）")
                continue
            if k in hints:
                out.append(f"{rel(f)}: {LEVELS.get(hlv, hlv)}{hid} のヒントが2つある")
            hints[k] = body or ""
            if k not in probs:
                out.append(f"{rel(f)}: {LEVELS.get(hlv, hlv)}{hid} のヒントに対応する問題がない")
    for key in probs:
        if key[0] != "kihon" and key not in hints:
            out.append(f"{rel(vdir)}: {LEVELS[key[0]]}{key[1]} のヒントがない（標準・発展・総合にはヒントをつける）")

    # 先の巻と本編への指し先
    for f in manuscripts(vdir):
        if not re.fullmatch(r"(kihon|hyojun|hatten|sogo)\d\d(-ans)?|hints.*", f.stem):
            continue
        import lint as L
        p = L.prose(f.read_text())
        further = spans_of(p, ["further"])
        back = []
        for st, args, body, end in calls(p, "solution"):
            m = re.search(r"(?<![\w-])back:\s*\[", p[st:end])
            if m:
                k = match_close(p, st + m.end() - 1)
                back.append((st + m.end(), k or end))
        for m in re.finditer(r"第(\d+)巻", p):
            if int(m[1]) > n and not inside(m.start(), further):
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [先の巻] 「{m[0]}」は「もう一歩」（#further）の中だけに書く")
        for m in re.finditer(r"第(\d+)巻\s*第(\d+)節(?!「)", p):
            if inside(m.start(), further):
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [もう一歩の形] 「{m[0]}」に題をかぎかっこで添える（例：{m[0]}「…」）")
        for m in re.finditer(r"第\d+節", p):
            if not inside(m.start(), further) and not inside(m.start(), back):
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [本編への指し先] 問題文・解説の本文に「{m[0]}」がある。本編の節を指すのは、札（fuda）と「戻る場所」（back）だけにする")

    # 1冊の数（problems.md 2・3）
    counts = {lv: sum(1 for k in probs if k[0] == lv) for lv in LEVELS}
    total = sum(counts.values())
    stats.append(f"問題の数：{total}（" + "、".join(f"{LEVELS[lv]} {counts[lv]}" for lv in LEVELS) + "）")
    if probs:
        if not 22 <= total <= 30:
            out.append(f"{rel(vdir)}: 問題の数が {total}（1冊は22〜30問）")
        for lv, (lo, hi) in LEVEL_COUNT.items():
            if not lo <= counts[lv] <= hi:
                out.append(f"{rel(vdir)}: {LEVELS[lv]}の問題が {counts[lv]} 問（目安は {lo}〜{hi} 問）")
        mins = {lv: sum(minutes(p["time"]) for k, p in probs.items() if k[0] == lv) for lv in LEVELS}
        tm = sum(mins.values())
        stats.append(f"目安の合計：{tm // 60}時間{tm % 60}分（" + "、".join(f"{LEVELS[lv]} {mins[lv]}分" for lv in LEVELS) + "）")
        if not 12 * 60 <= tm <= 18 * 60:
            out.append(f"{rel(vdir)}: 目安の合計が {tm} 分（12〜18時間を目安にする）")
        types = {}
        for p in probs.values():
            for t in p["types"] or []:
                for tt in re.split(r"[・、]", t):
                    types[tt] = types.get(tt, 0) + 1
        stats.append("型：" + "、".join(f"{t} {types.get(t, 0)}" for t in TYPE_MIN))
        for t, lo in TYPE_MIN.items():
            if types.get(t, 0) < lo:
                out.append(f"{rel(vdir)}: 型「{t}」が {types.get(t, 0)} 問（{lo} 問以上）")
        # 節の網羅：巻のすべての節が少なくとも2問に出てきて、うち1問は基本か標準
        nsec = len(spine.get(n, {}).get("secs", {}))
        cover = {}
        for k, p in probs.items():
            for v, s in fuda_parse(p["secs"] or p["fuda"]):
                if v == n:
                    for ss in ([s] if s is not None else range(1, nsec + 1)):
                        cover.setdefault(ss, []).append(k)
        stats.append("節の網羅：" + "、".join(f"第{s}節 {len(cover.get(s, []))}" for s in range(1, nsec + 1)))
        for s in range(1, nsec + 1):
            ks = cover.get(s, [])
            if len(ks) < 2 or not any(k[0] in ("kihon", "hyojun") for k in ks):
                out.append(f"{rel(vdir)}: 第{s}節が {len(ks)} 問にしか出てこない、または基本・標準にない（2問以上、うち1問は基本か標準）")
    return probs


# ── 読み物の確かめ ─────────────────────────────────────
def check_reader(vdir, n, spine, out, stats):
    import lint as L
    rel = lambda p: p.relative_to(ROOT)  # noqa: E731
    total_eq, total_build = 0, 0
    chapters = []
    for f in manuscripts(vdir):
        if f.name in ("main.typ", "front.typ"):
            continue
        raw = f.read_text()
        text = strip_comments(raw)
        p = L.prose(raw)
        is_ch = bool(re.fullmatch(r"ch\d+", f.stem))
        # 別行の式と、式の組み立て
        eqs = display_equations(raw)
        builds = [e for e in eqs if equal_signs(e[1]) >= 2]
        total_eq += len(eqs)
        total_build += len(builds)
        if len(eqs) > 3:
            out.append(f"{rel(f)}: 別行の式が {len(eqs)} 本（1章に3本まで）")
        for a, body in builds:
            # Typst の式の改行は「\ 」（バックスラッシュのあとに空白か改行）
            if len(re.findall(r"\\(?=\s)", body)) + 1 > 2:
                out.append(f"{rel(f)}:{L.lineno(raw, a)}: 式の組み立てが3行以上ある（各2行まで）")
        # 問題の部品
        for m in re.finditer(r"#(exercise|answer|problem|solution|example|goals|clear-check|definition|theorem|readeq|recall|deepdive|step|hint)\b", text):
            out.append(f"{rel(f)}:{L.lineno(text, m.start())}: [問題の部品] 読み物では #{m[1]} を使わない")
        # 語り口
        for rx, msg in ((r"だよ。|だね。|だよね。|じゃん", "タメ口は使わない（です・ます＋「〜ですね」「〜なんです」まで）"),
                        (r"みなさん|キミ|君たち", "読み手に呼び名をつけない（主語が要るときは「私たち」）"),
                        (r"簡単です|簡単でしょう|誰でもわかる|だれでもわかる", "「簡単です」「誰でもわかる」は言わない")):
            for m in re.finditer(rx, p):
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [語り口] {msg}：…{p[max(0, m.start() - 8):m.end() + 8].strip()}…")
        if is_ch or f.stem in ("intro", "outro"):
            ex = len(re.findall(r"！", p))
            if ex > 1:
                out.append(f"{rel(f)}: 感嘆符が {ex} 個（1章に1つまで）")
            zk = len(re.findall(r"ざっくり言うと|おおまかに言うと", p))
            if zk > 2:
                out.append(f"{rel(f)}: 「ざっくり言うと」「おおまかに言うと」が {zk} 回（1章に2回まで）")
            mr = len(calls(text, "misread"))
            if mr > 1:
                out.append(f"{rel(f)}: よくある誤解（#misread）が {mr} 個（1章に1つまで）")
        # 本編への指し先と先の巻
        allowed = spans_of(p, ["in-main"])
        if f.stem == "outro":
            allowed = [(0, len(p))]
        nexts = []
        if f.stem == "outro":
            for st, args, body, end in calls(p, "closing"):
                m = re.search(r"(?<![\w-])next:\s*\[", args)
                if m:
                    a0 = st + p[st:].index(args) + m.end()
                    k = match_close(p, a0 - 1)
                    nexts.append((a0, k or end))
        for m in re.finditer(r"第(\d+)巻\s*第(\d+)節", p):
            if not inside(m.start(), allowed):
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [本編への指し先] 「{m[0]}」は「本編では」（#in-main）とおわりにの中だけに書く")
        for m in re.finditer(r"(?<![巻\d])第(\d+)節", p):
            if not inside(m.start(), allowed) and f.stem != "words":
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [本編への指し先] 本文に「{m[0]}」がある。本編の節を指すのは、章の扉の札と「本編では」だけにする")
        for m in re.finditer(r"第(\d+)巻", p):
            if int(m[1]) > n and not inside(m.start(), nexts):
                out.append(f"{rel(f)}:{L.lineno(p, m.start())}: [先の巻] 「{m[0]}」は、おわりにの「次の巻へ」（closing の next:）の中だけに書く")
        # 章の形と札
        if is_ch:
            rc = calls(text, "reader-chapter")
            if len(rc) != 1:
                out.append(f"{rel(f)}: #reader-chapter がちょうど1つではない")
                continue
            args = rc[0][1]
            no = re.search(r"no:\s*(\d+)", args)
            secs = arg_str(args, "secs")
            if not no or int(no[1]) != int(f.stem[2:]):
                out.append(f"{rel(f)}: 章の番号（no:）がファイル名と違う")
            if not arg_content(args, "question"):
                out.append(f"{rel(f)}: この章の問い（question）がない")
            for v, s in fuda_parse(secs):
                if v != n or s is None or s not in spine.get(n, {}).get("secs", {}):
                    out.append(f"{rel(f)}: 章の札〔{v}-{s}〕が設計図の第{n}巻の節にない")
            ins, inm = calls(text, "in-short"), calls(text, "in-main")
            if len(ins) != 1 or len(inm) != 1:
                out.append(f"{rel(f)}: ひとことで言うと（#in-short）と本編では（#in-main）を1つずつ置く（いまは {len(ins)}・{len(inm)} 個）")
            else:
                if not (rc[0][0] < ins[0][0] < inm[0][0]):
                    out.append(f"{rel(f)}: 章の形が 扉 → 本体 → ひとことで言うと → 本編では の順になっていない")
                if set(fuda_parse(arg_str(inm[0][1], "secs"))) != set(fuda_parse(secs)):
                    out.append(f"{rel(f)}: 本編では（in-main）の節が章の札と違う")
                mbody = L.prose(inm[0][2] or "")
                for v, s in fuda_parse(secs):
                    if s is not None and not re.search(rf"(?<![\d巻])第{s}節", mbody):
                        out.append(f"{rel(f)}: 本編では（in-main）に「第{s}節」の行がない")
            nparts = len(re.findall(r"#part\[", text))
            if not 2 <= nparts <= 4:
                out.append(f"{rel(f)}: 本体の区切り（#part）が {nparts} 個（2〜4）")
            chapters.append((int(f.stem[2:]), len(eqs)))
    stats.append(f"別行の式：{total_eq} 本（1冊12本まで）、うち式の組み立て {total_build} か所（1冊3か所まで）")
    if total_eq > 12:
        out.append(f"{rel(vdir)}: 別行の式が {total_eq} 本（1冊12本まで）")
    if total_build > 3:
        out.append(f"{rel(vdir)}: 式の組み立てが {total_build} か所（1冊3か所まで）")
    if chapters and not 4 <= len(chapters) <= 7:
        out.append(f"{rel(vdir)}: 章が {len(chapters)} つ（4〜7章）")
    stats.append("章ごとの別行の式：" + "、".join(f"第{c}章 {e}" for c, e in sorted(chapters)))


# ── pdfcheck と検算（時間がかかるので、PDF ごと・スクリプトごとに並行して走らせる） ─────
def _pdfcheck_one(path):
    sys.path.insert(0, str(ROOT / "tools"))
    import pdfcheck
    out = []
    pdfcheck.check(path, out)
    return out


def start_pdfcheck(pdfs):
    from concurrent.futures import ProcessPoolExecutor
    ex = ProcessPoolExecutor(max_workers=max(1, len(pdfs)))
    return ex, [ex.submit(_pdfcheck_one, p) for p in pdfs]


def start_checks(vdir):
    scripts = sorted((vdir / "checks").glob("*.py")) if (vdir / "checks").exists() else []
    return [(f, subprocess.Popen([sys.executable, "-B", str(f)], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, cwd=ROOT)) for f in scripts]


def finish_checks(procs, out, stats):
    NG = re.compile(r"^\s*NG\b|Traceback")
    if not procs:
        stats.append("検算：スクリプトがまだない")
    for f, pr in procs:
        text, _ = pr.communicate()
        lines = text.splitlines()
        ng = [ln for ln in lines if NG.search(ln)]
        ok = sum(1 for ln in lines if re.match(r"^\s*OK\b", ln))
        rel = f.relative_to(ROOT)
        if pr.returncode != 0 or ng:
            out.append(f"検算 {rel}：OK {ok} 件、NG {len(ng)} 件、終了コード {pr.returncode}" + "".join(f"\n      {ln}" for ln in ng[:10]))
        stats.append(f"検算 {rel}：OK {ok} 項目" + (f"、NG {len(ng)}" if ng else ""))


def page_counts(pdfs, stats):
    from pypdf import PdfReader
    for p in pdfs:
        stats.append(f"{p}：{len(PdfReader(p).pages)} ページ")


# ── 組み詰め（本編の fit.py と同じ考え方を、段階・章の単位で） ─────
def chapter_key_of_page(pdf_path, line):
    from pypdf import PdfReader
    r = PdfReader(pdf_path)
    marks = []
    names = {"基本": "kihon", "標準": "hyojun", "発展": "hatten", "総合": "sogo", "ヒント": "hint"}
    for it in r.outline:
        if isinstance(it, list):
            continue
        t = it.title
        key = None
        if line == "p":
            for k, v in names.items():
                if t.startswith(k):
                    key = v
        else:
            m = re.match(r"第(\d+)章", t)
            key = m[1] if m else ("intro" if t == "はじめに" else "outro" if t == "おわりに" else None)
        marks.append((r.get_destination_page_number(it) + 1, key))
    marks.sort()

    def f(pg):
        cur = None
        for start, k in marks:
            if start <= pg:
                cur = k
        return cur
    return f


def fit(line, n, vdir, srcs, out_prefix):
    import pdfcheck
    fj = vdir / "fit.json"
    data = json.loads(fj.read_text()) if fj.exists() else {}
    for rnd in range(4):
        pdfs = []
        for src, tag in srcs:
            pdfs.append((("ans" if tag else "main"), f"{out_prefix}{tag}.pdf"))
            compile_skipping_missing(vdir, src, f"{out_prefix}{tag}.pdf")
        changed = False
        for kind, path in pdfs:
            issues = []
            pdfcheck.check(path, issues)
            key_of = chapter_key_of_page(path, line)
            for msg in issues:
                if "囲みや数行だけが残っている" in msg:
                    pg = int(msg.split(" p")[1].split(":")[0])
                    k = key_of(pg)
                    if k is None:
                        print(f"{kind} p{pg}: 段階・章の外なので文で直す")
                        continue
                    lv = data.setdefault(kind, {}).get(k, 0)
                    if lv < 2:
                        data[kind][k] = lv + 1
                        changed = True
                        print(f"{kind} {k}：取り残し → 段落と囲みのあきを {lv + 1} 段詰める")
                    else:
                        print(f"{kind} {k} p{pg}: 2段詰めても残る（文で直す）")
        fj.write_text(json.dumps(data, indent=2, ensure_ascii=False, sort_keys=True) + "\n")
        if not changed:
            break


# ── まとめ ─────────────────────────────────────────────
def run_all(line, n, vdir, pdfs, lint_only=False):
    out, stats = [], []
    procs = [] if lint_only else start_checks(vdir)
    pool, futs = (None, []) if lint_only else start_pdfcheck(pdfs)
    spine = run_lint(vdir, n, out)
    lint_n = len(out)
    series = []
    if line == "p":
        check_problems(vdir, n, spine, series, stats)
    else:
        check_reader(vdir, n, spine, series, stats)
    pdf_out, chk_out = [], []
    if not lint_only:
        for fu in futs:
            pdf_out += fu.result()
        pool.shutdown()
        finish_checks(procs, chk_out, stats)
    page_counts(pdfs, stats)
    broken = [f"{f}：組めないので飛ばした\n" + "\n".join("      " + x for x in d.splitlines()[:8]) for f, d in BROKEN]
    sections = [("組めなかったファイル", broken), ("lint（本編の規則）", out), ("系列の確かめ", series)]
    if not lint_only:
        sections += [("pdfcheck", pdf_out), ("検算", chk_out)]
    for title, items in sections:
        print(f"── {title}：{len(items)} 件")
        for o in items:
            print(o)
    print("── まとめ")
    for s_ in stats:
        print(s_)
    total = len(broken) + len(out) + len(series) + len(pdf_out) + len(chk_out)
    print((f"組めなかったファイル {len(broken)} 件、" if broken else "") + f"lint {lint_n} 件、系列の確かめ {len(series)} 件"
          + ("（--lint なので pdfcheck と検算は省いた）" if lint_only else f"、pdfcheck {len(pdf_out)} 件、検算 {len(chk_out)} 件"))
    return 0 if total == 0 else 1


def clean_stale_tmp(vdir):
    """前に止められた組み版が残した一時ファイル（_draft-<pid>-…）を、その pid が動いていなければ消す。"""
    for f in vdir.glob("_draft-*"):
        m = re.match(r"_draft-(\d+)-", f.name)
        if not m:
            continue
        try:
            os.kill(int(m[1]), 0)
        except ProcessLookupError:
            f.unlink(missing_ok=True)
        except PermissionError:
            pass


def take_slot(n=3, limit=300):
    """同時に組む数を n までにする（1冊を組むのに 1GB 近くのメモリを使うので、大勢で同時に組むと落ちる）。

    空きを limit 秒まで待ち、それでも空かなければそのまま進む。返したファイルを閉じるまで（終わるまで）が1つの枠。"""
    import fcntl
    import time
    d = pathlib.Path("/tmp/comp")
    d.mkdir(parents=True, exist_ok=True)
    t0 = time.time()
    while time.time() - t0 < limit:
        for i in range(n):
            f = open(d / f".slot{i}", "w")
            try:
                fcntl.flock(f, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except OSError:
                f.close()
                continue
            if time.time() - t0 > 2:
                print(f"（ほかの人が組み終わるのを {time.time() - t0:.0f} 秒待ちました）", flush=True)
            return f
        time.sleep(1)
    return None


def main():
    import signal
    # timeout などで止められても、一時ファイルを消してから終わる
    signal.signal(signal.SIGTERM, lambda *a: sys.exit(143))
    args = sys.argv[1:]
    quick = "--quick" in args
    do_fit = "--fit" in args
    lint_only = "--lint" in args
    args = [a for a in args if a not in ("--quick", "--fit", "--lint")]
    out_prefix = None
    if "--out" in args:
        i = args.index("--out")
        out_prefix = args[i + 1]
        del args[i:i + 2]
    if not args:
        raise SystemExit(__doc__)
    line, n, vdir, srcs = parse_target(args[0])
    slot = take_slot()  # noqa: F841  終わるまで持っておく
    clean_stale_tmp(vdir)
    out_prefix = out_prefix or f"/tmp/draft-{line}{n:02d}"
    if do_fit:
        fit(line, n, vdir, srcs, out_prefix)
    pdfs = []
    for src, tag in srcs:
        out = f"{out_prefix}{tag}.pdf"
        skipped = compile_skipping_missing(vdir, src, out)
        print("ok", out + (f"（まだないので飛ばしたファイル：{', '.join(skipped)}）" if skipped else ""))
        pdfs.append(out)
    if quick:
        return 0
    return run_all(line, n, vdir, pdfs, lint_only=lint_only)


if __name__ == "__main__":
    sys.exit(main())
