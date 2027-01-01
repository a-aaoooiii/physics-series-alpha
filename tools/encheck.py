#!/usr/bin/env python3
"""日本語版と英語版の同じファイルを突き合わせる（英語版の審査の下調べ）。

使い方:
  python3 tools/encheck.py 1            # 第1巻の、訳してあるファイルをすべて
  python3 tools/encheck.py 1 2          # 第2節（sec02.typ と sec02-ans.typ）
  python3 tools/encheck.py 1 front      # front.typ と ans-front.typ（back、main、cover も同じ形）
  python3 tools/encheck.py 1 2 -v       # 参考（直さなくてもよいもの）も出す

見ること:
  部品    部品（step・definition・readeq・zu・exercise など）の並び・数・番号
  式      式（$…$）の中身。演算や等号のある式は、同じものが同じ数あるか。文字だけの式（$x$ など）は、あるかどうかだけ
  数値    小数・単位のつく数・大きな数（「2つ」「3番目」のような小さな数は、two / third と書いてあってもよい）
  指し先  第3節 ↔ Section 3、図2.1 ↔ Figure 2.1、確認問題2.1 ↔ Problem 2.1、ステップ2 ↔ Step 2、式(4.1) ↔ Equation (4.1)
  題      節・巻の題が、用語表と同じか。決まった見出し（Why do we need this? など）を使っているか
  日本語  英語版に残った日本語の文字
  用語    用語表（SPEC/english-terms.md）の英語が、1度も使われていない言葉。使わない英語
  書き方  つづり、短縮形、ダッシュ、突き放す言葉、式と単位のあいだ、式の書き方（lint.py と同じ規則）
  参考    文の量がとくに少ない部品、長い文、図の中の数の違い、小さな数の違い

わけがあって日本語版と変えたところは、英語版のその部品の中に、コメントで
  // encheck-ok: わけ
と書く（その部品の「式」「数値」「指し先」の指摘が「了承」になる）。
"""
import collections
import difflib
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import edition  # noqa: E402
import lint  # noqa: E402
from enterms import Terms, bare, plain_ja  # noqa: E402

ROOT = edition.ROOT
CJK = r"\u3000-\u30ff\u3400-\u4dbf\u4e00-\u9fff\uff00-\uffef"
COMP = ("opener goals prereq part recall step definition theorem readeq misread stuck analogy deepdive summary example zu "
        "exercise clear-check nextsec chapter cover sec-table vol-table test-note glossary ans-chapter answer eqn qa").split()
COMP_RX = re.compile(r"(?<![\w-])(?:#(" + "|".join(COMP) + r")|(?m:^)[ \t]*(zu|qa|exercise|eqn))(?=[(\[])")
UNIT = (r"(?:[kMGTcmμnpfd]?(?:m|g|s|N|J|W|V|A|K|Hz|Pa|T|C|F|H|Ω|Wb|eV|mol|L|rad)|min|h|u|au|pc|kpc|Mpc|°C|%)(?![A-Za-z])")

# 決まった見出し（日本語 → 英語）
FIXED_PART = {
    "なぜこれが必要？": "Why do we need this?", "確かめよう": "Check your understanding", "この節のクリア条件": "Section checklist",
    "この巻の一本の筋": "The thread of this volume", "節の一覧": "Sections", "この巻を使う先": "Where this volume is used",
    "前提にするもの": "What you need before you start", "前の巻から使うもの": "What we use from earlier volumes",
    "進め方": "How to work through this volume", "この巻の単位": "Units in this volume", "記号の約束": "Notation in this volume",
}
FIXED_CHAPTER = {
    "この巻の地図": "Map of This Volume", "入口テスト": "Readiness Test", "到達テスト": "Mastery Test", "記号と言葉": "Symbols and Terms",
    "SI に戻す": "Converting Back to SI Units", "入口テストの解答": "Solutions to the Readiness Test", "到達テストの解答": "Solutions to the Mastery Test",
}
FIXED_KIND = {"入口テスト": "Readiness Problem", "到達テスト": "Mastery Problem", "確認問題": "Problem"}

EN_RULES = [
    ("em ダッシュ", re.compile(r"—|(?<!-)---(?!-)"), "— は使わない。文を2つに分けるか、コロン・かっこにする"),
    ("ハイフン2つ", re.compile(r"(?<![-/─])--(?![-─])"), "範囲や2人の名前のダッシュは、-- ではなく – と書く"),
    ("感嘆符", re.compile(r"[a-z)]!(?!=)"), "感嘆符は使わない"),
    ("短縮形", re.compile(r"\b(?:don|doesn|didn|isn|aren|wasn|can|couldn|won|wouldn|shouldn|haven|hasn|let|it|that|we|you|they|there|what|here)['’](?:t|s|re|ll|ve|d)\b(?<!that's [a-z])", re.I),
     "短縮形は使わない（do not、it is、let us）"),
    ("突き放す言葉", re.compile(r"\b(?:obvious(?:ly)?|clearly|trivial(?:ly)?|easily|of course|needless to say|as you (?:can )?(?:easily )?see|simply|it is easy to|straightforward(?:ly)?|left (?:to|as an exercise))\b", re.I),
     "読み手を突き放す言葉は使わず、手順を書く"),
    ("イギリスのつづり", re.compile(r"\b(?:colour|centre|metres?|kilometres?|litres?|behaviour|neighbour\w*|analyse[ds]?|travell(?:ed|ing)|cancell(?:ed|ing)|labell(?:ed|ing)|modell(?:ed|ing)|\w+isation|(?:organ|general|normal|polar|ion|quant|real|recogn|summar|minim|maxim|diagonal|linear|character|magnet)ise[ds]?|programme|grey|sulphur|aluminium|vapour|fibre|defence|catalogue|artefact)\b", re.I),
     "アメリカのつづりにする（color、center、meter、behavior、traveled、normalize）"),
    ("数と単位のあいだ", re.compile(r"(?<![:,] )(?<![\w.#(\[$-])\d+(?:\.\d+)?(?:kg|km|cm|mm|nm|MeV|eV|Hz|m/s|min)\b(?!\s*[,)]\s*\w+:)"), "数と単位のあいだは空ける（3 m）"),
    ("% の前のアキ", re.compile(r"\d %"), "% は数字に続けて書く（5%）"),
    ("空白2つ", re.compile(r"(?<=[A-Za-z,.])  +(?=[A-Za-z])"), "空白は1つ"),
    ("式と単位のあいだ", re.compile(r"\d\)?\$ (?=" + UNIT + r")(?!a )"), "数で終わる式のすぐあとの単位は `$6$~m` と書く"),
    ("巻・節の略し方", re.compile(r"\b(?:Vol|Sec|Fig|Eq|Prob|Ch)s?\.\s*\(?\d|§"), "Volume・Section・Figure・Equation・Problem と、略さずに書く"),
]

WORDS = {w: n for n, ws in enumerate(("zero", "one single once first", "two second twice both pair double doubled halves doubles", "three third triple tripled", "four fourth quadruple", "five fifth",
                                      "six sixth", "seven seventh", "eight eighth", "nine ninth", "ten tenth", "eleven eleventh", "twelve twelfth")) for w in ws.split()}
SCALE_JA = {"万": 1e4, "億": 1e8, "兆": 1e12}
SCALE_EN = {"thousand": 1e3, "million": 1e6, "billion": 1e9, "trillion": 1e12}


def strip_comments(t):
    return re.sub(r"(?m)(?<!:)//.*$", lambda m: " " * len(m[0]), t)


def lineno(t, pos):
    return t.count("\n", 0, pos) + 1


def close(text, i):
    """text[i] のかっこに対応する閉じかっこの位置"""
    pair = {"(": ")", "[": "]", "{": "}"}
    depth, j, instr, inmath = 0, i, False, False
    while j < len(text):
        ch = text[j]
        if ch == "\\":
            j += 2
            continue
        if instr:
            instr = ch != '"'
        elif ch == '"' and (text[i] == "(" or inmath):
            instr = True
        elif ch == "$":
            inmath = not inmath
        elif not inmath and ch in pair:
            depth += 1
        elif not inmath and ch in pair.values():
            depth -= 1
            if depth == 0:
                return j
        j += 1
    return len(text)


def first_arg(text, i):
    """部品の最初のかっこの中身のはじめ"""
    j = close(text, i)
    return text[i + 1:j]


class Seg:
    def __init__(self, name, key, start, text, okay):
        self.name, self.key, self.start, self.text, self.okay = name, key, start, text, okay

    def label(self):
        return f"{self.name}{' ' + self.key if self.key else ''}"


def norm_id(s):
    s = s.strip().strip("[]\"")
    return FIXED_KIND.get(s, s)


def segments(raw):
    """部品ごとに切る。[Seg]。先頭は、最初の部品より前（図のコード）"""
    t = strip_comments(raw)
    marks = []
    for m in COMP_RX.finditer(t):
        name = m[1] or m[2]
        i = m.end()
        arg = first_arg(t, i)
        key = ""
        if name in ("step", "eqn"):
            key = norm_id(arg.split(",")[0])
        elif name == "zu":
            key = norm_id(arg.split(",")[0])
        elif name in ("exercise", "answer"):
            key = norm_id(arg.split(",")[0])
            k = re.search(r"kind:\s*\[([^\]]+)\]", arg[:4000]) if "kind:" in arg else None
            # 囲みの本文の kind ではなく、引数の kind だけ
            head = t[i:close(t, i) + 1]
            k = re.search(r"kind:\s*\[([^\]]+)\]", head)
            key = f"{norm_id(k[1]) if k else 'Problem'} {key}"
        elif name == "opener":
            k = re.search(r"no:\s*(\d+)", arg)
            key = k[1] if k else ""
        elif name == "chapter":
            k = re.search(r'kind:\s*"(\w+)"', arg)
            key = k[1] if k else ""
        marks.append((m.start(), name, key))
    segs = []
    bounds = [(0, "図のコード", "")] + marks
    for (s, name, key), nxt in zip(bounds, bounds[1:] + [(len(t), "", "")]):
        okay = re.findall(r"//\s*encheck-ok:\s*(.*)", raw[s:nxt[0]])
        segs.append(Seg(name, key, s, t[s:nxt[0]], okay))
    return segs


MATH = re.compile(r"\$((?:\\.|[^$\\])*)\$", re.S)


def math_items(text, other):
    """式の並び（言葉を @ に置きかえ、空白と文末の句読点を落とす）。other は、もう一方の版の文字列の集まり"""
    out = []
    for m in MATH.finditer(text):
        out.append((norm_math(m[1], other), m.start()))
    return out


def norm_math(s, other):
    s = re.sub(r"#(?:text(?:\([^)]*\))?)?\[[^\[\]]*\]", '"@"', s)
    s = re.sub(r'(")([^"]*)(")', lambda m: m[0] if m[0] in other and not re.search(f"[{CJK}]", m[2]) else '"@"', s)
    s = re.sub(r"\b(?:quad|qquad|wide|med|thin|thick)\b", " ", s)
    s = re.sub(r"\s+", " ", s).strip()
    s = re.sub(r"[ ]*[.,;:]$", "", s)
    s = re.sub(r",(?= \\|$)", "", s)
    return re.sub(r"\s", "", s.replace('"@"', ""))  # 言葉は消して比べる（言葉の前後の順は、英語で変わってよい）


def strings(t):
    return set(re.findall(r'"[^"\n]*"', t))


def is_strong(s):
    """演算・関係のある式か（文字だけの式でないか）"""
    return bool(re.search(r"[=<>+/*^]|->|approx|prop|(?<=[\w)])-|integral|sum|dot|times", re.sub(r"_\([^)]*\)", "", s))) and len(s) > 3


def prose(text):
    return MATH.sub(lambda m: " " * len(m[0]), text)


def content_only(text):
    """コードの引数（inset: 6pt など）を消した、読まれる文"""
    t = prose(text)
    t = re.sub(r"\b(?:columns|align|inset|stroke|row-gutter|column-gutter|size|fill|radius|width|height|above|below|x|y|top|bottom|left|right|length|anchor|paint|thickness|dash|no|gutter|rows):\s*(?:\([^()\n]*(?:\([^()\n]*\)[^()\n]*)*\)|[^,)\n]+)", " ", t)
    t = re.sub(r"#(?:h|v)\([^)]*\)", " ", t)
    return re.sub(r"\d+(?:\.\d+)?(?:pt|em|cm|mm|fr)\b(?=[,)])", " ", t)


def refs(text, lang):
    """指し先の並び。("V", 4)、("VS", 4, 8)、("S", 3)、("図", "2.1")、("問", "2.1")、("ステップ", 2)、("式", "4.1")"""
    p = re.sub(r"#strong\[([^\[\]]*)\]", r"\1", text)
    out = []
    lst = r"\d+(?:\s*[・、〜–]\s*\d+)*" if lang == "ja" else r"\d+(?:–\d+)?(?:(?:,\s*(?:and\s+)?|\s+and\s+)\d+(?:–\d+)?(?![\d.]*\s*(?:" + UNIT + r")))*"

    def items(s):
        r = []
        for x in re.split(r"[・、]|,\s*(?:and\s+)?|\s+and\s+", s):
            x = re.sub(r"\s*[〜–]\s*", "–", x.strip())
            if x:
                r.append(x)
        return r
    used = []

    def take(rx, fn):
        for m in re.finditer(rx, p):
            if any(a < m.end() and m.start() < b for a, b in used):
                continue
            used.append((m.start(), m.end()))
            out.extend(fn(m))
    if lang == "ja":
        take(rf"第({lst})巻[\s　]*第({lst})節", lambda m: [("VS", v, s) for v in items(m[1]) for s in items(m[2])])
        take(rf"第({lst})巻", lambda m: [("V", v) for v in items(m[1])])
        take(rf"第({lst})節", lambda m: [("S", s) for s in items(m[1])])
        take(rf"第({lst})部", lambda m: [("P", s) for s in items(m[1])])
        take(r"図\s*(\d+\.\d+)", lambda m: [("図", m[1])])
        take(r"確認問題\s*(\d+\.\d+)", lambda m: [("問", m[1])])
        take(rf"ステップ\s*({lst})", lambda m: [("ステップ", s) for s in items(m[1])])
    else:
        take(rf"Sections?\s+({lst})\s+of\s+Volumes?\s+({lst})", lambda m: [("VS", v, s) for v in items(m[2]) for s in items(m[1])])
        take(rf"Volumes?\s+({lst}),\s+Sections?\s+({lst})", lambda m: [("VS", v, s) for v in items(m[1]) for s in items(m[2])])
        take(rf"Volumes?\s+({lst})", lambda m: [("V", v) for v in items(m[1])])
        take(rf"Sections?\s+({lst})", lambda m: [("S", s) for s in items(m[1])])
        take(rf"Parts?\s+({lst})", lambda m: [("P", s) for s in items(m[1])])
        take(r"Figures?\s+(\d+\.\d+)", lambda m: [("図", m[1])])
        take(r"Problems?\s+(\d+\.\d+)", lambda m: [("問", m[1])])
        take(rf"Steps?\s+({lst})", lambda m: [("ステップ", s) for s in items(m[1])])
    # 番号の並び（図2.1と2.2、Problems 2.1(2) and 2.3）は、小数の形の番号としてまとめて拾う
    return out


def show_ref(r):
    n = {"V": "第{}巻", "S": "第{}節", "P": "第{}部", "図": "図{}", "問": "確認問題{}", "ステップ": "ステップ{}"}
    return f"第{r[1]}巻 第{r[2]}節" if r[0] == "VS" else n[r[0]].format(r[1])


def numbers(text, lang):
    """(しっかり比べる数, ゆるく比べる数) を Counter で返す"""
    t = content_only(text)
    hard, soft = collections.Counter(), collections.Counter()
    if lang == "ja":
        t = re.sub(r"(\d{4})年\s*\d+月", r"\1", t)  # 2026年12月 ↔ December 2026
        for m in re.finditer(r"(?<![A-Za-z0-9.])(\d+(?:\.\d+)?)\s*(万|億|兆)", t):
            hard[float(m[1]) * SCALE_JA[m[2]]] += 1
        t = re.sub(r"(?<![A-Za-z0-9.])(\d+(?:\.\d+)?)\s*(万|億|兆)", " ", t)
    else:
        t = re.sub(r"(?<=\d),(?=\d{3}\b)", "", t)
        for m in re.finditer(r"(?<![\w.])(\d+(?:\.\d+)?|" + "|".join(WORDS) + r")\s+(thousand|million|billion|trillion)", t, re.I):
            hard[float(WORDS.get(m[1].lower(), m[1]) if not m[1][0].isdigit() else m[1]) * SCALE_EN[m[2].lower()]] += 1
        t = re.sub(r"(?<![\w.])(\d+(?:\.\d+)?|[a-z]+)\s+(thousand|million|billion|trillion)", " ", t)
        for m in re.finditer(r"[A-Za-z]+", t):
            if m[0].lower() in WORDS:
                soft[float(WORDS[m[0].lower()])] += 1
    for m in re.finditer(r"(?<![A-Za-z0-9.^_])(\d+(?:\.\d+)?)(\s*)([A-Za-zΩμ°%]*)", t):
        x, unit = float(m[1]), m[3]
        big = "." in m[1] or x >= 13 or bool(unit and re.fullmatch(UNIT, unit)) if lang == "ja" else ("." in m[1] or x >= 13 or bool(unit and re.match(UNIT, unit)))
        (hard if big else soft)[x] += 1
    return hard, soft


def fmt(xs):
    return "、".join(f"{x:g}" if isinstance(x, float) else x for x in xs)



def check_style(en_path, terms, out):
    en = en_path.read_text()
    rel = en_path.relative_to(ROOT)

    def add(kind, msg, pos=None):
        line = f":{lineno(en, pos)}" if pos is not None else ""
        out.append(f"{rel}{line}: [{kind}] {msg}")

    body = strip_comments(en)
    # (e) 日本語の文字
    for m in re.finditer(rf"[{CJK}][{CJK}\s]*", body):
        add("日本語", f"日本語の文字が残っている「{m[0].strip()[:20]}」", m.start())
    pr = prose(body)
    for bad, good in terms.banned:
        for m in re.finditer(rf"(?<![\w-]){re.escape(bad)}(?![\w-])", pr, re.I if bad.islower() else 0):
            add("用語", f"「{m[0]}」は使わない → {good}", m.start())
    # 書き方
    sep = MATH.sub(lambda m: "$" + ("9" if re.search(r"\d\)?$", m[1].strip()) else "x") * max(len(m[0]) - 2, 0) + "$", body)
    for name, rx, msg in EN_RULES:
        src = {"式と単位のあいだ": sep, "空白2つ": body}.get(name, pr)
        for m in rx.finditer(src):
            add(name, f"{msg}：…{body[max(0, m.start() - 12):m.end() + 12].strip()}…".replace("\n", " "), m.start())
    for name, rx, msg in lint.MATH_RULES:
        for m in rx.finditer(body):
            add(name, f"{msg}：…{body[max(0, m.start() - 8):m.end() + 8].strip()}…", m.start())


def check_file(ja_path, en_path, v, terms, out, notes):
    ja, en = ja_path.read_text(), en_path.read_text()
    rel = en_path.relative_to(ROOT)

    def add(kind, msg, pos=None):
        out.append(f"{rel}{':' + str(lineno(en, pos)) if pos is not None else ''}: [{kind}] {msg}")

    def note(kind, msg, pos=None):
        notes.append(f"{rel}{':' + str(lineno(en, pos)) if pos is not None else ''}: [{kind}] {msg}")

    js, es = segments(ja), segments(en)
    # (a) 部品の並び
    a, b = [s.label() for s in js], [s.label() for s in es]
    same = a == b
    if not same:
        for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
            if op != "equal":
                pos = es[min(j1, len(es) - 1)].start
                add("部品", f"日本語版「{'、'.join(a[i1:i2]) or 'なし'}」 ↔ 英語版「{'、'.join(b[j1:j2]) or 'なし'}」", pos)
        pairs = []
        for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
            if op == "equal":
                pairs += list(zip(js[i1:i2], es[j1:j2]))
    else:
        pairs = list(zip(js, es))
    sj, se = strings(strip_comments(ja)), strings(strip_comments(en))
    en_all = collections.Counter(x for x, _ in math_items(strip_comments(en), sj))
    ja_all = collections.Counter(x for x, _ in math_items(strip_comments(ja), se))
    # 文の量：英語の語数 ÷ 日本語の字数が、ファイルの中でとくに小さい部品（文の抜けのしるし。参考）
    vol = []
    for p, q in pairs:
        nj = len(re.findall(f"[{CJK}]", content_only(p.text)))
        ne = len(re.findall(r"[A-Za-z][A-Za-z'’-]*", content_only(q.text)))
        if nj >= 80 and p.name != "図のコード":
            vol.append((ne / nj, nj, ne, q))
    if len(vol) >= 4:
        mid = sorted(x[0] for x in vol)[len(vol) // 2]
        for r, nj, ne, q in vol:
            if r < 0.65 * mid:
                note("抜けかも", f"{q.label()}：日本語 {nj} 字に対して英語 {ne} 語（ほかの部品より少ない）", q.start)
    for p, q in pairs:
        ok = q.okay
        put = (lambda k, m, pos=None, ok=ok: note("了承", f"{m}（わけ：{ok[0]}）", pos)) if ok else add
        where = f"{q.label()}："
        if p.name == "図のコード":
            # 図のコード：数の違いは参考（文字の位置を直すため）、言葉の数は同じか
            nj, ne = (collections.Counter(re.findall(r"(?<![\w.])\d+(?:\.\d+)?", strip_comments(x.text))) for x in (p, q))
            if nj != ne and re.match(r"sec", en_path.name):
                note("図の数", f"図のコードの数が違う（なくなった {dict(nj - ne)}、ふえた {dict(ne - nj)}）。文字の重なりを直したためなら、そのままでよい", q.start)
            continue
        # (b) 式
        mj, me = math_items(p.text, se), math_items(q.text, sj)
        cj, ce = collections.Counter(x for x, _ in mj), collections.Counter(x for x, _ in me)
        lost, more = cj - ce, ce - cj
        for x in lost:
            if is_strong(x):
                extra = "" if en_all[x] < ja_all[x] else "（ファイル全体では同じ数。別の部品に移っている）"
                if cj[x] > 1 and ce[x] >= 1:
                    note("式", f"{where}${x}$ が {cj[x]} 回 → {ce[x]} 回", q.start)
                elif extra:
                    note("式", f"{where}${x}$ がない{extra}", q.start)
                else:
                    put("式", f"{where}日本語版の式 ${x}$ がない", q.start)
            elif x and not en_all[x]:
                put("式", f"{where}日本語版の文字 ${x}$ が、英語版に1度も出てこない", q.start)
        for x in more:
            pos = next((q.start + i for y, i in me if y == x), q.start)
            if is_strong(x) and not ja_all[x]:
                put("式", f"{where}日本語版にない式 ${x}$ がある", pos)
        # 別行の式の数
        dj, de = (sum(1 for m in MATH.finditer(s.text) if m[1][:1].isspace() and m[1][-1:].isspace()) for s in (p, q))
        if dj != de:
            put("式", f"{where}別行の式が、日本語版 {dj} 個、英語版 {de} 個", q.start)
        # 箇条書きと小問
        for nm, rx in (("箇条書き", r"(?m)^\s*[-+] "), ("小問", r"(?:\[|#strong\[)\(\d\)")):
            nj, ne = (len(re.findall(rx, s.text)) for s in (p, q))
            if nj != ne:
                put("部品", f"{where}{nm}が、日本語版 {nj} 個、英語版 {ne} 個", q.start)
        # 段落の数（参考）
        pj, pe = (len(re.findall(r"\n[ \t]*\n(?=\s*\S)", re.sub(r"\n[ \t]*\n(?=\s*\])", "", s.text))) for s in (p, q))
        if pj != pe:
            note("段落", f"{where}段落の切れ目が、日本語版 {pj}、英語版 {pe}", q.start)
        # (d) 指し先
        rj, re_ = set(refs(p.text, "ja")), set(refs(q.text, "en"))
        dec = set(re.findall(r"\d+\.\d+", content_only(q.text)))
        for r in sorted(rj - re_, key=str):
            if r[0] in ("図", "問") and r[1] in dec:
                continue  # Figures 2.1 and 2.2 の2つ目
            put("指し先", f"{where}「{show_ref(r)}」がない", q.start)
        for r in sorted(re_ - rj, key=str):
            if r[0] in ("図", "問") and re.search(rf"(?<![\d.]){re.escape(r[1])}(?!\d)", p.text):
                continue
            put("指し先", f"{where}日本語版にない「{show_ref(r)}」がある", q.start)
        # (c) 数値
        hj, lj = numbers(p.text, "ja")
        he, le = numbers(q.text, "en")
        allj, alle = set(hj) | set(lj), set(he) | set(le)
        lack = [x for x in hj if x not in alle]
        plus = [x for x in he if x not in allj]
        if lack:
            put("数値", f"{where}日本語版の数 {fmt(lack)} がない", q.start)
        if plus:
            put("数値", f"{where}日本語版にない数 {fmt(plus)} がある", q.start)
        small = [x for x in lj if x >= 2 and x not in alle]
        if small:
            note("小さな数", f"{where}{fmt(small)} が見あたらない", q.start)

    check_style(en_path, terms, out)
    body = strip_comments(en)
    # 題と決まった見出し
    check_titles(ja, en, v, terms, add)
    # (f) 用語
    text_en = re.sub(r"\s+", " ", re.sub(r"#(?:strong|emph)\[([^\[\]]*)\]", r"\1", body)).lower()
    text_en = re.sub(r"[’']", "'", text_en)
    jp = plain_ja(ja)
    bold = set(bare(x) for x in re.findall(r"#strong\[([^\[\]]*)\]", strip_comments(ja)))
    for w, n in sorted(terms.found(jp).items(), key=lambda kv: -kv[1]):
        opts = terms.options(w)
        if any(has(text_en, o) for o in opts):
            continue
        msg = f"「{w}」（{n}回）の訳 {' / '.join(opts)} が、1度も使われていない"
        spec = any(src != "基本" for _, src in terms.words[w])
        if w in bold or (spec and n >= 3):
            add("用語", msg)
        else:
            note("用語", msg)
    # 参考：長い文
    if not re.match(r"sec|front|back|ans-(?:front|back)", en_path.name):
        return
    first = es[2].start if len(es) > 2 and es[1].name == "cover" else es[1].start if len(es) > 1 else 0
    sents = MATH.sub(lambda m: ". " if m[1][:1].isspace() else " X ", body[first:])
    for s in re.split(r"(?<=[.?!”])\s+|\n\s*\n|\]", re.sub(r"#\w[\w-]*(?:\([^()]*\))?\[?", " ", sents)):
        w = re.findall(r"[A-Za-z][A-Za-z'’–-]*", s)
        if len(w) > 34:
            note("長い文", f"{len(w)}語：{' '.join(w[:9])}…")


def has(text, en):
    """英語の言葉が（単数・複数、-ed/-ing、大文字の違いをゆるして）文の中にあるか"""
    en = re.sub(r"[’']", "'", en.lower())
    ws = en.split()
    last = ws[-1]
    forms = {last, last + "s", last + "es", last + "ed", last + "d", last + "ing", re.sub(r"y$", "ies", last), re.sub(r"e$", "ing", last), re.sub(r"is$", "es", last), re.sub(r"x$", "ces", last), re.sub(r"ix$", "ices", last), re.sub(r"s$", "", last), re.sub(r"us$", "i", last), re.sub(r"(ion|ing)$", "", last)}
    head = " ".join(ws[:-1])
    if len(ws) > 1:
        # 「derivative of ～」の頭の語の複数形も認める
        h = [ws[0], ws[0] + "s", re.sub(r"y$", "ies", ws[0])]
        heads = {" ".join([x] + ws[1:-1]) for x in h}
    else:
        heads = {head}
    return any(re.search(rf"(?<![a-z]){re.escape((hd + ' ' + f).strip())}(?![a-z])", text) for hd in heads for f in forms if f)


def check_titles(ja, en, v, terms, add):
    j, e = strip_comments(ja), strip_comments(en)
    for m in re.finditer(r"#opener\(no:\s*(\d+),\s*title:\s*\[([^\]]*)\]", e):
        want = terms.sec_title.get((v, int(m[1])))
        if want and m[2] != want:
            add("題", f"節の題「{m[2]}」が用語表の「{want}」と違う", m.start())
    for m in re.finditer(r"#(?:ans-chapter|nextsec)\(\[Section (\d+): ([^\]]*)\]", e):
        want = terms.sec_title.get((v, int(m[1])))
        if want and m[2] != want:
            add("題", f"第{m[1]}節の題「{m[2]}」が用語表の「{want}」と違う", m.start())
    for m in re.finditer(r"#nextsec\(\[Volume (\d+): ([^\]]*)\]", e):
        want = terms.vol_title.get(int(m[1]))
        if want and m[2] not in (want[0], f"{want[0]}: {want[1]}"):
            add("題", f"第{m[1]}巻の題「{m[2]}」が用語表の「{want[0]}」と違う", m.start())
    # 指し先に添えた題（Section 8 of Volume 4, “The Gradient”）
    for rx, vs in ((r"Section (\d+) of Volume (\d+)[,:]?\s*(?:\(|,\s*)?“([^”]*?)[,.]?”", (2, 1)), (r"Volume (\d+), Section (\d+)[,:]?\s*(?:\(|,\s*)?“([^”]*?)[,.]?”", (1, 2))):
        for m in re.finditer(rx, e):
            k = (int(m[vs[0]]), int(m[vs[1]]))
            want = terms.sec_title.get(k)
            if want and m[3] != want and not any(r[:2] == k and r[3].lower() == m[3].lower() for r in terms.rows):
                add("題", f"第{k[0]}巻 第{k[1]}節の題「{m[3]}」が用語表の「{want}」と違う", m.start())
    # 節の一覧の表
    seg = re.search(r"#sec-table\((.*?)\n\)", e, flags=re.S)
    if seg:
        for m in re.finditer(r"\(\s*(\d+),\s*\[([^\]]*)\]", seg[1]):
            want = terms.sec_title.get((v, int(m[1])))
            if want and m[2] != want:
                add("題", f"節の一覧の第{m[1]}節「{m[2]}」が用語表の「{want}」と違う", seg.start())
    # 巻の題・部の題
    if v in terms.vol_title:
        t, s = terms.vol_title[v]
        part = f"Part {terms.vol_part[v]}: {terms.part_title[terms.vol_part[v]]}"
        for m in re.finditer(r'vol: "([^"]*)", title: "([^"]*)", subtitle: "([^"]*)", part: "([^"]*)"', e):
            if tuple(x.replace("’", "'") for x in m.groups()) != (f"Volume {v}", t.replace("’", "'"), s.replace("’", "'"), part):
                add("題", f"巻の題が用語表と違う（用語表：Volume {v} / {t} / {s} / {part}）", m.start())
    # 決まった見出し
    for name, table in (("part", FIXED_PART), ("chapter", FIXED_CHAPTER), ("ans-chapter", FIXED_CHAPTER)):
        rx = rf"#{name}\(\[([^\]]*)\]" if name == "ans-chapter" else rf"#{name}\((?:[^()\[\]]*?)title:\s*\[([^\]]*)\]" if name == "chapter" else rf"#{name}\[([^\]]*)\]"
        tj, te = re.findall(rx, j), [(m[1], m.start()) for m in re.finditer(rx, e)]
        if len(tj) == len(te):
            for a, (b, pos) in zip(tj, te):
                if a in table and b != table[a]:
                    add("題", f"「{a}」は、決まった英語「{table[a]}」を使う（今は「{b}」）", pos)


def files_for(v, what):
    ja, en = edition.vol_dir(v, "ja"), edition.vol_dir(v, "en")
    if what is None:
        names = [p.name for p in sorted(ja.glob("*.typ"))]
    elif what.isdigit():
        names = [f"sec{int(what):02d}.typ", f"sec{int(what):02d}-ans.typ"]
    elif what in ("front", "back"):
        names = [f"{what}.typ", f"ans-{what}.typ"]
    elif what == "cover":
        names = ["ans-cover.typ"]
    else:
        names = ["main.typ", "answers.typ"]
    return [(ja / n, en / n) for n in names if (ja / n).exists()]


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    verbose = "-v" in sys.argv
    v, what = int(args[0]), args[1] if len(args) > 1 else None
    terms = Terms()
    out, notes, todo, done = [], [], [], 0
    for ja, en in files_for(v, what):
        if not en.exists():
            todo.append(en.name)
            continue
        done += 1
        check_file(ja, en, v, terms, out, notes)
    for o in out:
        print(o)
    if verbose:
        for n in notes:
            print("（参考）", n)
    if todo:
        print("まだ訳していないファイル：" + "、".join(todo))
    print(f"encheck 第{v}巻{' ' + what if what else ''}：{done} ファイル、指摘 {len(out)} 件、参考 {len(notes)} 件{'' if verbose or not notes else '（-v で出る）'}")
    sys.exit(1 if out else 0)


if __name__ == "__main__":
    main()
