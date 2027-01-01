"""Lint selected books by language and format."""
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import spine as spinemod  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
JA = "぀-ヿ㐀-䶿一-鿿"

RULES = [
    ("ダッシュ", re.compile(r"[–—―]"), "ダッシュ（―—–）は使わない。言い換えるか「：」にする"),
    ("半角かっこ", re.compile(rf"[{JA}]\((?![0-9a-z]\))|(?<!\([0-9a-z])\)[{JA}]"), "和文に接するかっこは全角（）にする（(1) や (a) の小見出しは除く）"),
    ("半角句読点", re.compile(rf"[{JA}][,.]"), "和文の句読点は「、」「。」にする"),
    ("半角！？", re.compile(rf"[{JA}][!?]"), "和文の中の！？は全角にする"),
    ("全角英数", re.compile(r"[０-９Ａ-Ｚａ-ｚ]"), "英数字は半角にする"),
    ("半角カナ", re.compile(r"[｡-ﾟ]"), "半角カナは使わない"),
    ("はたらく", re.compile(r"働[かきくけこい]"), "「働く」「働き」はかなで「はたらく」「はたらき」と書く（style.md 9）"),
    ("範囲の記号", re.compile(r"\d\s*[~～]\s*\d"), "範囲は「〜」で書く"),
    ("である調", re.compile(r"(である|であろう|だろう|なのだ|のだ)。"), "です・ます調で書く"),
    ("「所」", re.compile(r"(?<=[のないただくる])所(?![属有要在得定持])"), "「〜の所」「高い所」の「所」は、かなで「ところ」と書く（場所・か所・局所などの熟語はそのまま）"),
    ("式と単位のあいだ", re.compile(r"\d\)?\$ (?=[A-Za-zΩμ])"), "数で終わる式のすぐあとの単位は、`$6$~m` と書いて、数と単位のあいだで改行しないようにする"),
    ("手順の呼び方", re.compile(r"step\s*\d"), "本文で手順を指すときは「ステップ3」のように書く（丸い番号の部品は step だが、読み手には「ステップ」）"),
    # 「高校の言葉では位置エネルギー」「物理基礎の重力による位置エネルギー」のように、高校の言葉として添えるのはよい（同じ行に「高校」「基礎」があれば拾わない）
    ("用語：ポテンシャルエネルギー", re.compile(r"^(?!.*(?:高校|基礎)).*?(位置エネルギー)", re.M), "用語表（conventions.md 13）に合わせて「ポテンシャルエネルギー」と書く（「位置エネルギー」は、高校の言葉として添えるときだけ）"),
    ("突き放す言葉", re.compile(r"明らか|自明|容易に|簡単にわか|言うまでもな|すぐにわか|すぐわか"), "読み手を突き放す言葉は使わず、手順を書く"),
    ("丸投げ", re.compile(r"参照せよ|を参照|省略する|省略します|詳細は略|読者に任せ|演習とする|各自確かめ|練習問題とする"),
     "参照や省略で済ませず、その場で書く"),
]


def prose(text):
    """コメントと式を取り除いた「読まれる文字」だけを残す（行の位置は保つ）。"""
    text = re.sub(r"(?m)(?<!:)//.*$", "", text)
    text = re.sub(r"\$(?:\\.|[^$\\])*\$", lambda m: re.sub(r"[^\n]", " ", m[0]), text, flags=re.S)
    # The closing parenthesis of a section link is not printed.
    return re.sub(r"#sec-link\(\d+,\s*\[[^\]\n]*\]\)", lambda m: m[0][:-1] + " ", text)


def multirow(seg):
    """式の中に、2行以上の mat(…) か、2成分以上の vec(…) があるか（augment: の指定は行に数えない）。"""
    for m in re.finditer(r"\b(mat|vec)\(", seg):
        i, depth, cut, rows = m.end(), 1, None, 0
        while i < len(seg) and depth:
            ch = seg[i]
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            elif depth == 1 and m.group(1) == "mat" and ch == ";":
                rest = seg[i + 1:].lstrip()
                if not rest.startswith("augment") and not rest.startswith("delim") and not rest.startswith(")"):
                    rows += 1
            elif depth == 1 and m.group(1) == "vec" and ch == ",":
                rest = seg[i + 1:].lstrip()
                if not rest.startswith("delim"):
                    rows += 1
            i += 1
        if rows >= 1:
            return True
    return False


def lineno(text, pos):
    return text.count("\n", 0, pos) + 1


MATH_RULES = [
    ("斜線の分数の分母の d", re.compile(r"\\/\s*dif\b"),
     "`dif` は前に細いアキが入るので、`a \\/ dif t` は「a/ dt」と組まれる。斜線のすぐあとの d は `upright(d)` と書く"),
    ("等号・マイナスのすぐあとの d", re.compile(r"(?<![<>!=])=\s*dif\b|(?<![\w)\]}])-\s*dif\b"),
     "`dif` の前の細いアキが、等号のうしろのアキと入れかわって「=du」と詰まり、マイナスのあとでは「− du」とあく。等号・マイナスのすぐあとの d は `upright(d)` と書く"),
    ("式の中の単位のアキ", re.compile(r'(?:(?<!"\^)(?<!\d)\d+(?:\.\d+)?|\)) "[^"\n]+"\^'),
     "式の中で、指数のつく単位（`\"m/s\"^2`）は数や閉じかっこにくっついて組まれる（「10^(-4)K^(-1)」）。`9.8 space \"m/s\"^2`、`10^(-4) space \"K\"^(-1)` と書く"),
    ("指数のない単位の前の space", re.compile(r'space "[^"\n]+"(?!\^)'),
     "式の中で、指数のつかない単位の文字列（`\"m\"`、`\"J\"`、`\"N\" dot \"m\"`）の前には、もともと 0.33 字のアキが入る。`space` を足すとアキが倍になるので書かない（`20 \"m/s\"`）。`space` は指数のつく単位の前だけに書く"),
    ("分数の分子", re.compile(r"(?<![(\w])dif\s+\w+\s*/(?!/)"),
     "式で `dif z/(…)` と書くと、分子が「dif z」ではなく後ろ全体になり d(z/…) と組まれる。`(dif z)/(…)` と書く"),
    ("添字のあとのプライム", re.compile(r"[A-Za-z]_(?:\((?:[^()\n]|\([^()\n]*\))*\)|[A-Za-z0-9]+)'+"),
     "`x_1'` と書くと、プライムが添字に入り「x の添字 1'」と組まれる。`x'_1`（プライムを先に）と書く"),
    ("かっこが消える分数", re.compile(r"(?<![A-Za-z_.)\]])\((?![^()$\n]*chevron)[^()$\n]*,[^()$\n]*\)\s*/(?!/)"),
     "`(1, 0, 1) / sqrt(2)` と書くと、分子のかっこが消えて「1, 0, 1」が分子の分数に組まれる。`1 / sqrt(2) (1, 0, 1)` と書くか、行内なら `\\/` を使う"),
    ("関数のあとのかっこの分数", re.compile(r"\)\((?:[^()\n]|\([^()\n]*\))*\)\s*/(?!/)"),
     "`tilde(f)(k_n) / (2 L)` と書くと、`tilde(f)` と `(k_n)` は別のまとまりなので、分子が `(k_n)` だけになり、かっこも消える。`(tilde(f)(k_n)) / (2 L)` と全体をくくる"),
    ("分母の関数名のあとの空白", re.compile(r"(?<!\\)(?<!/)/\s*(?:ln|log|sin|cos|tan|cot|exp|sinh|cosh|tanh|arcsin|arccos|arctan|det)(?:\^(?:\([^()\n]*\)|[^\s(]))?\s+(?=[^\s=,;)$&\\])"),
     "`(2 pi x) / ln (b \\/ a)` や `M / cos theta` と書くと、空白のせいで分母が `ln`・`cos` だけになり「(2πx/ln)(b/a)」「(M/cos)θ」と組まれる。分母を `(ln (b \\/ a))`・`(cos theta)` とかっこで包む（第18巻の審査役 f、第57巻の審査役 g）"),
    ("斜線のあとの絶対値", re.compile(r"\\/\s*\|"),
     "`a \\/ |c|` と書くと、斜線のあとに縦線の前のアキが入り「a/ |c|」と組まれる。`a \\/ abs(c)` と書く"),
    ("斜体の e の指数", re.compile(r"(?<![A-Za-z_.\\])e\^(?:\(|[a-z])"),
     "指数関数の底 e は立体で書く（conventions.md）。`ee^(-gamma t)`、`ee^x` と書く（反発係数のような変数の e は `e^2` のままでよい）"),
    ("山かっこの分数", re.compile(r"(?<![\\/])/(?!/)\s*chevron\.l|chevron\.r\s*(?<!\\)/(?!/)"),
     "`sigma_E / chevron.l E chevron.r` や `chevron.l E chevron.r / T` と書くと、分母や分子が山かっこ1字だけの分数に組まれる。`(chevron.l E chevron.r)` とかっこで包む（第36巻の審査役 b・a）"),
    ("添字のあとのかっこ", re.compile(r"(?<![\w.])[A-Za-z]+_[A-Za-z]\("),
     "`y_i(0)` と書くと、`i(0)` が関数の呼び出しとして添字に入り「y の添字 i(0)」と組まれる。`y_i (0)`（添字のあとに空白）と書く"),
    ("文字列の添字のあとのかっこ", re.compile(r'_"[^"\n]+"\('),
     "`hat(A)_\"H\"(t)` と書くと、`(t)` まで添字に入り「A の添字 H(t)」と組まれる。`hat(A)_\"H\" (t)`（添字のあとに空白）と書く（第40巻の審査役 f・d・e）"),
    ("ケットの先頭の符号", re.compile(r'(?<!lr\()(?<![\w")\]])\|(?:-|\+|plus\.minus|minus\.plus)[^|$\]\n]*?chevron\.r'),
     "`|+ chevron.r`、`|-1 chevron.r` と書くと、符号が「|」との2項の演算子として組まれ「| +⟩」「| − 1⟩」とあく。`lr(|+ chevron.r)`、`lr(|-1 chevron.r)` と包む（第40巻の審査役 b・c・d）"),
    ("ケットの先頭の矢印", re.compile(r'(?<!lr\()(?<![\w")\]])\|\s*arrow\.'),
     "`|arrow.t chevron.r` と書くと、矢印が関係の記号として組まれ「| ↑⟩」と「|」のあとがあく。`lr(|arrow.t chevron.r)` と包む（第42巻の審査）"),
    ("単位の斜線のまわりの空白", re.compile(r'"[A-Za-zμΩ℃°]+"(?:\^(?:\([^()\n]*\)|\d))?(?:\s+\\/\s*|\s*\\/\s+)(?=")'),
     "`\"m\"^3 \\/ \"s\"` のように、単位と斜線のあいだに空白を書くと「m³ /s」「m³/ s」とあく。`\"m\"^3\\/\"s\"` と空白なしで書く"),
    ("角の関数を割る分数", re.compile(r"(?<![\w.])(?:sin|cos|tan)(?:\^\w+)?\s+(?:theta|phi|alpha|beta|psi|chi)(?:_\w+)?\s*(?<!\\)/(?!/)(?!\s*2\b)|(?<![\w.])(?:sin|cos|tan|ln|sinh|tanh)\s+(\w)\s*(?<!\\)/(?!/)\s*\1\b"),
     "`d sin theta / lambda` は「d·sin(θ/λ)」、`sin x / x` は「sin(x/x)」と組まれる（半角の `sin theta / 2` は意図どおりなので拾わない）。`(d sin theta) / lambda`、`(sin x) / x` とくくる"),
    ("縦線の分数", re.compile(r"\|(?:\^(?:\([^()\n]*\)|\d))?\s*(?<!\\)/(?!/)\s*[\w(]"),
     "`|z|^2 / 4` と書くと、分子が右の縦線1本だけの分数に組まれる。`abs(z)^2 / 4` と書く"),
    ("文字列の添字のあとのプライム", re.compile(r"_\"[^\"\n]+\"'"),
     "`V_\"eff\"'` と書くと、プライムが添字に入り「V の添字 eff′」と組まれる。`V'_\"eff\"`（プライムを先に）と書く"),
    ("ブラの最後の矢印", re.compile(r'chevron\.l\s+arrow\.[a-z]+(?:\s+arrow\.[a-z]+)*\s*\|'),
     "`chevron.l arrow.t|` と書くと、矢印が関係の記号として組まれ「⟨↑ |」とあく。`chevron.l class(\"normal\", arrow.t)|` と書く（第42巻の審査）"),
]


def lint_file(path, out):
    raw = path.read_text()
    for name, rx, msg in MATH_RULES:
        for m in rx.finditer(raw):
            if "//" in raw[raw.rfind("\n", 0, m.start()) + 1:m.start()]:
                continue  # コメントの中
            out.append(f"{path.relative_to(ROOT)}:{lineno(raw, m.start())}: [{name}] {msg}：…{raw[max(0, m.start() - 8):m.end() + 8].strip()}…")
    t = prose(raw)
    # 「式と単位のあいだ」は、式の $ を見る規則なので、式を消す前の文（コメントだけ消したもの）に当てる
    raw_nc = re.sub(r"(?m)(?<!:)//.*$", lambda m: " " * len(m[0]), raw)
    for name, rx, msg in RULES:
        if name == "用語：ポテンシャルエネルギー" and path.parent.name == "v01":
            continue  # 第1巻は第10節で言葉を入れるまで、高校の言葉で話す
        src = raw_nc if name == "式と単位のあいだ" else t
        for m in rx.finditer(src):
            out.append(f"{path.relative_to(ROOT)}:{lineno(src, m.start())}: [{name}] {msg}：…{src[max(0, m.start() - 8):m.end() + 8].strip()}…")
    # 文中（行内の式）の行列やたてベクトルは、文字の高さに押しこまれて小さく詰まって組まれる。
    # $ は前から順に対にして、中身の前後に空白・改行がないものを行内の式とみなす
    nc = raw_nc
    ds = [m.start() for m in re.finditer(r"(?<!\\)\$", nc)]
    for a, b in zip(ds[0::2], ds[1::2]):
        body = nc[a + 1:b]
        if body[:1].isspace() and body[-1:].isspace():
            continue
        if multirow(body):
            out.append(f"{path.relative_to(ROOT)}:{lineno(raw, a)}: [行内の行列] 2行以上の行列やたてベクトルを文中（行内の式）に置くと、小さく詰まって読みにくい。別行の式にするか、成分を (a, b) と横に書く：…${body[:56]}…")
    # 文中の矢印は共通部品が箱に入れて両側にアキをつけるので、ソースでは前後に空白を入れない
    # （式は X で埋めて、式の中の矢印と、式のまわりの空白を拾わないようにする）
    tx = re.sub(r"\$(?:\\.|[^$\\])*\$", lambda m: re.sub(r"[^\n]", "X", m[0]), re.sub(r"(?m)(?<!:)//.*$", "", raw), flags=re.S)
    for m in re.finditer(r"[ \t]→|→[ \t]", tx):
        out.append(f"{path.relative_to(ROOT)}:{lineno(tx, m.start())}: [矢印のまわりの空白] 文中の「→」の前後に空白を入れない（共通部品が四分のアキをつける）：…{tx[max(0, m.start() - 8):m.end() + 8].strip()}…")


def ids(rx, text):
    return [(m[1], m[2] or "") for m in re.finditer(rx, text)]


def named_ok(name, sec):
    n = spinemod.norm(name)
    return n == spinemod.norm(sec["title"]) or n in {spinemod.norm(t) for t in sec["new"]}


def check_refs(f, v, spine, nsec, out):
    """「第X巻 第Y節」「第Y節」が設計図にあるか。

    かぎかっこを添えたときは、その中身が設計図にある節の題か、その節で新しく入る事項のどちらかであること。
    """
    p = prose(f.read_text())
    rel = f.relative_to(ROOT)
    for x, y, title in re.findall(r"第(\d+)巻\s*第(\d+)節(?:「([^」]*)」)?", p):
        x, y = int(x), int(y)
        if x not in spine or y not in spine[x]["secs"]:
            out.append(f"{rel}: 「第{x}巻 第{y}節」は設計図にない")
        elif title and not named_ok(title, spine[x]["secs"][y]):
            out.append(f"{rel}: 「第{x}巻 第{y}節「{title}」」は、設計図の題「{spine[x]['secs'][y]['title']}」とも新しく入る事項とも違う")
    # 「この巻を使う先」の表の「第Y節」は、この巻の節を指す：行の頭の巻の名前を外して、下の「この巻の節」として確かめる
    m = re.search(r"#part\[この巻を使う先\](.*?)(?=#part\[|#chapter|\Z)", p, flags=re.S)
    if m:
        seg = re.sub(r"\(\[第\d+巻\],\s*", "(", m[1])
        p = p[:m.start(1)] + seg + p[m.end(1):]
    # 「前の巻から使うもの」の表：行の頭の巻の中の「第Y節」として確かめる
    for x, cell in re.findall(r"\(\[第(\d+)巻\],\s*\[([^\]]*)\]", p):
        x = int(x)
        for y in re.findall(r"第(\d+)(?:〜\d+)?節", cell):
            if x not in spine or int(y) not in spine[x]["secs"]:
                out.append(f"{rel}: 表の「第{x}巻」の「第{y}節」は設計図にない")
    p = re.sub(r"\(\[第\d+巻\],\s*\[[^\]]*\]", "", p)
    rest = re.sub(r"第\d+巻\s*第\d+節", "", p)
    for y, title in re.findall(r"(?<![巻\d])\s?第(\d+)節(?:「([^」]*)」)?", rest):
        y = int(y)
        if y > nsec:
            out.append(f"{rel}: 「第{y}節」はこの巻にない")
        elif title and v in spine and not named_ok(title, spine[v]["secs"][y]):
            out.append(f"{rel}: 「第{y}節「{title}」」は、設計図の題「{spine[v]['secs'][y]['title']}」とも新しく入る事項とも違う")


def blocks(text, head):
    """「#deepdive[」のような部品の中身を、かっこの対応をたどって取り出す。"""
    i = 0
    while True:
        i = text.find(head, i)
        if i < 0:
            return
        j = i + len(head)
        depth = 1
        while j < len(text) and depth:
            depth += {"[": 1, "]": -1}.get(text[j], 0)
            j += 1
        yield text[i + len(head):j - 1]
        i = j


def check_forward_refs(f, out):
    """深追い注意では、先の巻の節を「第X巻 第Y節「題」」の形で書く（巻の作り直しで節の番号が変わっても気づけるように）。"""
    p = prose(f.read_text())
    for body in blocks(p, "#deepdive["):
        for m in re.finditer(r"第(\d+)巻\s*第(\d+)節(?!「)", body):
            out.append(f"{f.relative_to(ROOT)}: 深追い注意の「{m[0]}」に題をかぎかっこで添える（例：{m[0]}「…」）")


def check_later_volumes(f, v, out):
    """先の巻に触れるのは「深追い注意」と「次へ」の中だけ（style.md の6）。節の本文で先の巻の番号を出していないかを見る。"""
    p = prose(f.read_text())
    spans = []
    for head in ("#deepdive[",):
        j = 0
        while True:
            j = p.find(head, j)
            if j < 0:
                break
            k = j + len(head)
            depth = 1
            while k < len(p) and depth:
                depth += {"[": 1, "]": -1}.get(p[k], 0)
                k += 1
            spans.append((j, k))
            j = k
    n = p.find("#nextsec(")
    if n >= 0:
        spans.append((n, len(p)))
    for m in re.finditer(r"第(\d+)巻", p):
        if int(m[1]) > v and not any(a0 <= m.start() < b0 for a0, b0 in spans):
            line = lineno(p, m.start())
            out.append(f"{f.relative_to(ROOT)}:{line}: [先の巻] 節の本文で「{m[0]}」に触れている。先の巻のことは深追い注意か次への中だけに書く")


def check_volume(vdir, spine, out):
    v = int(vdir.name[1:])
    sp = spine.get(v)
    nsec = len(sp["secs"]) if sp else 0
    rel = lambda p: p.relative_to(ROOT)  # noqa: E731
    ex_rx = r"#exercise\(\[([^\]]+)\](?:,\s*kind:\s*\[([^\]]+)\])?"
    an_rx = r"#answer\(\[([^\]]+)\](?:,\s*kind:\s*\[([^\]]+)\])?"
    titles = {}
    for f in sorted(vdir.glob("sec[0-9][0-9].typ")):
        n = int(f.stem[3:])
        t = f.read_text()
        m = re.search(r"#opener\(no:\s*(\d+),\s*title:\s*\[([^\]]*)\]", t)
        if not m or int(m[1]) != n:
            out.append(f"{rel(f)}: 扉の節番号がファイル名と違う")
            continue
        titles[n] = m[2]
        if sp and n in sp["secs"] and spinemod.norm(sp["secs"][n]["title"]) != spinemod.norm(m[2]):
            out.append(f"{rel(f)}: 節の題「{m[2]}」が設計図「{sp['secs'][n]['title']}」と違う")
        ex = [i for i, _ in ids(ex_rx, t)]
        af = vdir / f"sec{n:02d}-ans.typ"
        an = [i for i, _ in ids(an_rx, af.read_text())] if af.exists() else []
        for i in ex:
            if not i.startswith(f"{n}."):
                out.append(f"{rel(f)}: 確認問題 {i} の番号が節と合わない")
        if sorted(ex) != sorted(an):
            out.append(f"{rel(f)}: 問題 {sorted(ex)} と解答 {sorted(an)} が対応していない")
        # 図は「#zu([…]」のほか、表や grid の中では「zu([…]」とも書く
        figs = re.findall(r"(?<![\w])#?zu\(\[([^\]]+)\]", t)
        if figs != [f"{n}.{k}" for k in range(1, len(figs) + 1)]:
            out.append(f"{rel(f)}: 図番号が連番でない {figs}")
        p = prose(t)
        for r in set(re.findall(r"図(\d+\.\d+)", p)):
            if r.startswith(f"{n}.") and r not in figs:
                out.append(f"{rel(f)}: 本文の「図{r}」がない")
        for r in set(re.findall(r"確認問題\s*(\d+\.\d+)", p)):
            if r.startswith(f"{n}.") and r not in ex:
                out.append(f"{rel(f)}: 「確認問題{r}」がない")
        nm = re.search(r"#nextsec\(\[第(\d+)節　([^\]]*)\]\)", t)
        if nm and sp and int(nm[1]) in sp["secs"] and spinemod.norm(nm[2]) != spinemod.norm(sp["secs"][int(nm[1])]["title"]):
            out.append(f"{rel(f)}: 次の節の題「{nm[2]}」が設計図と違う")
    # 巻のすべてのファイルで、ほかの節への言及を確かめる
    for f in sorted(vdir.glob("*.typ")):
        check_refs(f, v, spine, nsec, out)
        check_forward_refs(f, out)
        if re.fullmatch(r"sec\d\d", f.stem):
            check_later_volumes(f, v, out)
    # 入口テスト・到達テストと、その解答
    for main, ans in (("front.typ", "ans-front.typ"), ("back.typ", "ans-back.typ")):
        mf, af = vdir / main, vdir / ans
        if mf.exists():
            ex = sorted(ids(ex_rx, mf.read_text()))
            an = sorted(ids(an_rx, af.read_text())) if af.exists() else []
            if ex != an:
                out.append(f"{rel(mf)}: テストの問題 {ex} と解答 {an} が対応していない")
    if sp:
        have = sorted(titles)
        if have and have != list(range(1, nsec + 1)):
            out.append(f"{rel(vdir)}: 節がそろっていない（あるのは {have}、設計図は全{nsec}節）")



def main():
    import argparse
    import edition

    _, books = edition.select_books(argparse.ArgumentParser(), all_default=True)
    spine = spinemod.load_spine()
    out = []
    for folder in books:
        lang, group, code = folder.relative_to(ROOT).parts
        sources = sorted(folder.glob("*.typ"))
        if lang == "en":
            import encheck
            terms = encheck.Terms()
            for f in sources:
                encheck.check_style(f, terms, out)
        elif group == "volumes" and (folder / "review.typ").exists():
            import verify
            for f in sources:
                lint_file(f, out)
            verify.verify(verify.CATALOG["topics"][int(code[1:]) - 1])
        else:
            for f in sources:
                lint_file(f, out)
            if group == "volumes":
                check_volume(folder, spine, out)
        print(folder.relative_to(ROOT), len(sources), "files")
    for finding in out:
        print(finding)
    print(f"lint：{len(out)} 件")
    sys.exit(bool(out))


if __name__ == "__main__":
    main()
