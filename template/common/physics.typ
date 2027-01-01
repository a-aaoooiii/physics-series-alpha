// 物理学全巻シリーズ　共通部品（第2版）
// すべての巻は、このファイルの部品だけで組む。色・書体・囲み・見出し・問題の体裁は、ここでしか決めない。
// 文体・表記・審査の決まりは SPEC/ にある。
// 英語版（en/volumes/）も同じ部品で組む。組むときに --input lang=en（Python では sys_inputs={"lang": "en"}）を渡すと、
// 部品の見出し・書体・行間・改行の規則が英語向けに切り替わる。何も渡さなければ日本語版で、組み上がりは今までと同じ。

#import "@preview/cjk-spacer:0.2.1": cjk-spacer

// ── 言葉の切り替え ─────────────────────────────────────
#let is-en = sys.inputs.at("lang", default: "ja") == "en"
// 日本語版と英語版で違うものを選ぶ：pick([確認問題], [Problem])
#let pick(ja, en) = if is-en { en } else { ja }

#let c = (
  ink: rgb("#1d2433"),
  sub: rgb("#5b6472"),
  line: rgb("#c9ced6"),
  blue: rgb("#1f5fa8"),
  blue-l: rgb("#eaf1fa"),
  orange: rgb("#c96a12"),
  orange-l: rgb("#fdf2e6"),
  red: rgb("#b83a3a"),
  red-l: rgb("#fbecec"),
  green: rgb("#2c7a4f"),
  green-l: rgb("#e9f5ee"),
  purple: rgb("#6a4c9c"),
  purple-l: rgb("#f2edf9"),
  gray-l: rgb("#f2f4f7"),
)

// 書体
// 和文は BIZ UDゴシック。かなが全角幅なので、Typst の約物の詰めが二重にかからず、「、「」がぶつからない。
// 欧文と数字は IBM Plex Sans。ただし ‘’“”·–—…‥ は和文の字形で組む（covers: "latin-in-cjk"）。
#let font-text = ((name: "IBM Plex Sans", covers: "latin-in-cjk"), "BIZ UDGothic")
// 英語版は IBM Plex Sans だけで組む（斜体は template/fonts-en/）。足りない記号は数式の書体で拾う
#let font-text-en = ("IBM Plex Sans", "IBM Plex Math", "New Computer Modern Math", "BIZ UDGothic")
// 数式は本文の IBM Plex Sans と同じ一族の IBM Plex Math。New Computer Modern Math は画面で細く見えたので、
// 足りない記号を拾うときだけ使う
#let font-math = "IBM Plex Math"
#let font-math-fallback = "New Computer Modern Math"

// 式の中で使う立体の文字（SPEC/conventions.md 3. 文字の形）
#let ee = $upright(e)$
#let ii = $upright(i)$

// シリーズの名前（英語の名前は仮のもの。変えるときはここだけを直す）
#let series-name = pick("物理学全巻シリーズ", "The Complete Physics Series")

// 箇条書きの丸の高さ（和文と欧文では行の上端の位置が違う）
#let bullet-top = pick(4.5pt, 1.6pt)

// 巻の情報（扉の道しるべが読む）
#let book-meta = state("book-meta", (vol: "", title: "", part: ""))

// ── 進み具合 ───────────────────────────────────────────
#let progress(done, total) = {
  for i in range(1, total + 1) {
    box(baseline: -0.6pt, circle(radius: 2.3pt, fill: if i <= done { c.blue } else { white }, stroke: 0.6pt + c.blue))
    h(1.6pt)
  }
}

// ── 章の始まりの印 ─────────────────────────────────────
// PDF のしおり（目次）に載る見出しと、ヘッダー・フッターが読む情報をここに置く。
// kind："front"（巻頭）、"sec"（節）、"back"（巻末）、"ans"（別冊の各章）
#let chapter-start(kind: "sec", no: none, title: []) = {
  pagebreak(weak: true)
  [#metadata((kind: kind, no: no, title: title))<chap>]
  heading(level: 1, if kind == "sec" { pick([第#(no)節　#title], [Section #no: #title]) } else { title })
}

// 節へのリンク（地図のページや本文から、その節の扉へ飛ぶ）
#let sec-link(n, body) = context {
  let m = query(<chap>).filter(m => m.value.kind == "sec" and m.value.no == n)
  if m.len() > 0 { link(m.first().location(), body) } else { body }
}

#let book-header(left-label, short: none) = context {
  let p = here().page()
  let marks = query(<chap>)
  let starts-here = marks.any(m => m.location().page() == p)
  let before = marks.filter(m => m.location().page() < p)
  if not starts-here and before.len() > 0 {
    let m = before.last().value
    set text(size: 8pt, fill: c.sub)
    // 英語の題は長いので、左右がぶつかるときは、左を巻の番号だけにする
    let left-label = if is-en and short != none {
      let right = if m.kind == "sec" [Section #m.no: #m.title] else [#m.title]
      if measure(left-label).width + measure(right).width + 14pt > page.width - 36mm { short } else { left-label }
    } else { left-label }
    grid(columns: (1fr, auto), left-label, if m.kind == "sec" { pick([第#(m.no)節　#m.title], [Section #m.no: #m.title]) } else [#m.title])
    v(-5pt)
    line(length: 100%, stroke: 0.4pt + c.line)
  }
}

#let book-footer(left-label, total, ans: false) = context {
  let p = here().page()
  if p > 1 {
    let marks = query(<chap>).filter(m => m.location().page() <= p)
    let right-part = if marks.len() == 0 or ans { [] } else {
      let m = marks.last().value
      if m.kind == "sec" [#progress(m.no, total)#h(3pt)#pick([第#(m.no)節 / 全#(total)節], [Section #m.no of #total])]
      else if m.kind == "back" [#progress(total, total)#h(3pt)#m.title]
      else []
    }
    set text(size: 8pt, fill: c.sub)
    grid(
      columns: (1fr, auto, 1fr),
      align: (left + horizon, center + horizon, right + horizon),
      left-label,
      if ans [#pick([解 ], [S-])#counter(page).display()] else [#counter(page).display()],
      right-part,
    )
  }
}

// ── 本文の組み方：日本語版 ─────────────────────────────
#let typeset-ja(vol, title, part, body) = {
  set text(font: font-text, size: 10.5pt, lang: "ja", fill: c.ink)
  // 両端そろえで字を詰めすぎない：字間を詰める側は0（句読点や「（」を半角に詰めない）、広げる側は 0.12em まで
  set par(leading: 0.95em, spacing: 1.3em, justify: true, justification-limits: (tracking: (min: 0em, max: 0.12em)), first-line-indent: (amount: 1em, all: true))
  show list: set par(first-line-indent: 0em)
  show enum: set par(first-line-indent: 0em)
  // 項目のあいだは、行のあいだ（0.9〜0.95em）よりはっきり広くとる。狭いと、項目の切れ目が見えず、文字が詰まって見える
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 1.25em)
  set enum(indent: 0.4em, body-indent: 0.6em, spacing: 1.25em)
  set table(stroke: 0.5pt + c.line)
  show table: set par(first-line-indent: 0em, justify: false)
  // 小さな表（12行まで）はページをまたがせない（行の途中で切れると読みにくい）。
  // 記号と言葉の一覧のような長い表は、ページをまたいでよい。
  show table: it => {
    let ncol = if type(it.columns) == int { it.columns } else { it.columns.len() }
    let nrow = calc.ceil(it.children.len() / calc.max(ncol, 1))
    if nrow <= 12 { block(breakable: false, it) } else { it }
  }
  // 見出し1（節・巻頭・巻末の章）は、しおり用の印だけにして、表示は扉の部品が受け持つ
  show heading.where(level: 1): it => place(hide(it.body))
  // 見出し2（節の中の大きな区切り）は、しおりにも載る本物の見出し
  show heading.where(level: 2): it => block(above: 1.7em, below: 1em, sticky: true, {
    box(width: 4pt, height: 1.05em, fill: c.blue, baseline: 0.17em)
    h(7pt)
    text(size: 12.5pt, weight: "bold", it.body)
  })
  // 式の中の和文（#text[…] や "…"）が、システムの別の書体に落ちないよう、和文の書体を後ろに続ける
  show math.equation: set text(font: (font-math, font-math-fallback, "BIZ UDGothic"))
  // 文中の式は行の途中で割らない（割れた式は読み手の手を止めるため）
  // 文中の式のかっこは、中の上つき文字で大きくしない（大きくなると、上下の行に近づいて詰まって見える）
  show math.equation.where(block: false): set math.lr(size: 1em)
  show math.equation.where(block: false): it => box(it)
  // 英語の所有格（Napier's、Jordan's）のアポストロフィは欧文の書体で組む。和文の全角の ’ だと前後にすきまがあく
  show regex("[A-Za-z]['’][A-Za-z]"): it => text(font: "IBM Plex Sans", it.text.replace("'", "’"))
  // 「m/s」「N/m」「1/s」のような単位は、斜線のところで改行しない（行末が「9 m/」、次の行頭が「s」になるのを防ぐ）
  show regex("[A-Za-z0-9²³⁴⁵⁶⁻¹]/[A-Za-z(]"): it => it.text.replace("/", "/\u{2060}")
  // 数と単位のあいだ（「3 m」「1200 N」）では改行しない。式のすぐあとの単位は、原稿で `$6$~m` と書く
  show regex("\d [A-Za-zΩμ]"): it => it.text.replace(" ", "\u{a0}")
  // 「図5.1」「ステップ2」は、言葉と番号のあいだで改行しない（あいだに改行しない文字 U+2060 を入れる。箱に入れると、うしろの和文とのアキが消えるため）
  show regex("(図|ステップ)\d"): it => it.text.replace(regex("(図|ステップ)(\d)"), m => m.captures.at(0) + "\u{2060}" + m.captures.at(1))
  // 「確認問題」「第10節」「第4巻」は語の途中で行を分けない（「確認／問題」「第10／節」と分かれると読みにくい）。
  // 字のあいだに改行しない文字 U+2060 を入れる。「確認問題」は、うしろの番号の1字目ともつなげる
  show regex("確認問題\d?|第\d+[巻節部]"): it => it.text.replace(regex("(.)"), m => m.captures.at(0) + "\u{2060}").trim("\u{2060}", at: end)
  // 「数学Ⅲ」のローマ数字は和文の字形（BIZ UDGothic）なので、前後に和欧間のアキを入れない
  show regex("[^\s]?[ⅠⅡⅢⅣⅤⅥⅦⅧⅨⅩ]"): it => box(text(cjk-latin-spacing: none, it.text))
  // 小見出しの番号のあとの全角のアキ（「(1)　」「定義　」）は、両端そろえで伸び縮みさせない
  show "　": it => box(width: 1em)
  show link: set text(fill: c.blue)
  set strong(delta: 300)
  book-meta.update((vol: vol, title: title, part: part))
  // 和文と文中の式のあいだに四分のアキを入れる（上の box の規則より内側でかける）
  show: cjk-spacer
  // 式の中の和文（"一定"、"日" など）は、cjk-spacer が前後のアキを消して「=一定」「27日」と詰まる。箱に入れて、演算子や数とのアキを保つ
  show math.equation: it => {
    show regex("[\p{scx:Hira}\p{scx:Kana}\p{scx:Han}]+"): t => box(t)
    it
  }
  // 全角のコロン「：」は字形が枠のまん中にあるので、両端そろえで右半分を詰められると、次の字に食いこむ。
  // 箱に入れて、いつも全角の幅を保つ
  show "：": box(width: 1em, "：")
  // 文中の矢印「→」は、両端そろえで片側のアキだけが詰められて「読む→ 例題」のように偏る。
  // 箱に入れて両側に四分のアキを固定する（ソースでは矢印の前後に空白を入れない）
  // 式の中の矢印にも文字の規則がかかるので、そのときの書体が式の書体なら、何もしない
  show "→": it => context {
    let f = text.font
    let first = if type(f) == array { f.first() } else { f }
    let name = if type(first) == dictionary { first.name } else { first }
    if lower(name) == lower(font-math) { it } else { box(inset: (x: 0.25em), it) }
  }
  body
}

// ── 本文の組み方：英語版 ───────────────────────────────
// 改行しない組み合わせ（「Section 2」「Figure 2.1」「3 m」など）は、すべてここで決める。原稿では普通の空白でよい。
#let en-units = "(?:[kMGTcmμnpfd]?(?:m|g|s|N|J|W|V|A|K|Hz|Pa|T|C|F|H|Ω|Wb|eV|mol|L|bar|rad|cal|Bq|Gy|Sv)|min|h|deg|u|b|au|pc|kpc|Mpc|atm|ly)"
#let typeset-en(vol, title, part, body) = {
  // 左そろえで、語の途中では改行しない（hyphenate: false）。文中の式は割らないので、両端そろえにすると、式の多い行で
  // 語のあいだが大きくあく（試し組みでは10ページに2行）。左そろえなら語のあいだはいつも同じ幅で、
  // 語が切れないので、英語が母語でない読み手にも読みやすい
  set text(font: font-text-en, size: 10.5pt, lang: "en", region: "US", fill: c.ink, hyphenate: false, costs: (runt: 300%))
  // 段落は字下げをせず、あきで区切る。行間は和文（0.95em）より狭く、行の送りは約 1.5em
  set par(leading: 0.8em, spacing: 1.4em, justify: false, linebreaks: "optimized", first-line-indent: 0em)
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 1.15em)
  set enum(indent: 0.4em, body-indent: 0.6em, spacing: 1.15em)
  set table(stroke: 0.5pt + c.line)
  show table: it => {
    let ncol = if type(it.columns) == int { it.columns } else { it.columns.len() }
    let nrow = calc.ceil(it.children.len() / calc.max(ncol, 1))
    // 節の一覧や巻どうしのつながりの表（けい線なし）は、英語では行が増えて高くなるので、行と行のあいだでページをまたいでよい
    if nrow <= 12 and it.stroke != none { block(breakable: false, it) } else { it }
  }
  set table.cell(breakable: false)
  show heading.where(level: 1): it => place(hide(it.body))
  show heading.where(level: 2): it => block(above: 1.7em, below: 1em, sticky: true, {
    set par(leading: 0.5em)
    grid(
      columns: (auto, 1fr), column-gutter: 7pt,
      box(width: 4pt, height: 1.05em, fill: c.blue, outset: (y: 0.05em)),
      pad(top: 0.12em, text(size: 12.5pt, weight: "bold", it.body)),
    )
  })
  show math.equation: set text(font: (font-math, font-math-fallback, "IBM Plex Sans", "BIZ UDGothic"))
  show math.equation.where(block: false): set math.lr(size: 1em)
  show math.equation.where(block: false): it => box(it)
  // 「m/s」「1/s」は斜線のところで改行しない
  show regex("[A-Za-z0-9²³⁴⁵⁶⁻¹]/[A-Za-z(]"): it => it.text.replace("/", "/\u{2060}")
  // 数と単位のあいだ（「3 m」「1200 N」「5 min」）では改行しない
  show regex("\d " + en-units + "\b"): it => it.text.replace(" ", "\u{a0}")
  // 「($x$ in m, $t$ in s)」の「in s」も離さない
  show regex("\bin " + en-units + "[),.;]"): it => it.text.replace(" ", "\u{a0}")
  // 「Section 2」「Figure 2.1」「Steps 3 and 4」「Equation (4.1)」は、言葉と番号のあいだで改行しない
  show regex("\b(?:Volume|Section|Part|Figure|Step|Problem|Example|Equation|Table|page)s? \(?\d[\d.]*(?: and \d)?"): it => it.text.replace(" ", "\u{a0}")
  // 矢印は、前の語から離さない（行の頭に → がこないように）
  show " →": it => "\u{a0}→"
  // 範囲「70–90」は、ダッシュのところで改行しない
  // 「work–energy」「action–reaction」のダッシュも同じ
  show regex("\p{L}–\p{L}"): it => it.text.replace("–", "\u{2060}–\u{2060}")
  show regex("\d–\d"): it => it.text.replace("–", "\u{2060}–\u{2060}")
  // 式のすぐあとに続く「-axis」「-direction」「th」（$x$-axis、$n$th）は、式から離さない
  show regex("^(?:-\p{L}|(?:th|st|nd|rd)\b)"): it => "\u{2060}" + it.text
  show link: set text(fill: c.blue)
  set strong(delta: 300)
  book-meta.update((vol: vol, title: title, part: part))
  body
}

// ── 巻全体の体裁 ───────────────────────────────────────
// kind："main"（本冊）か "ans"（別冊解答）
#let book(vol: "", title: "", subtitle: "", part: "", total: 9, kind: "main", body) = {
  let short = pick([#vol　#title], [#vol: #title])
  set document(
    title: pick(
      vol + "　" + title + "：" + subtitle + if kind == "ans" { "（別冊解答）" } else { "" },
      vol + ". " + title + ": " + subtitle + if kind == "ans" { " (Solutions)" } else { "" },
    ),
    author: series-name,
  )
  set page(
    // 画面で読む前提の B5（Mac・iPad で文字が大きく見え、コンビニでも同じ大きさで刷れる）
    paper: "jis-b5",
    margin: (x: 18mm, top: 20mm, bottom: 20mm),
    header: book-header(if kind == "ans" { pick([別冊解答　#short], [Solutions · #short]) } else { short }, short: if kind == "ans" [Solutions · #vol] else [#vol]),
    footer: book-footer(if kind == "ans" { pick([別冊解答], [Solutions]) } else [#vol], total, ans: kind == "ans"),
  )
  if is-en { typeset-en(vol, title, part, body) } else { typeset-ja(vol, title, part, body) }
}

// ── 表紙 ───────────────────────────────────────────────
#let cover(vol: "", title: "", subtitle: "", part: "", kind: "main", outcomes: (), info: ()) = {
  set par(first-line-indent: 0em, justify: false)
  let accent = if kind == "ans" { c.green } else { c.blue }
  v(6mm)
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(size: 9pt, fill: c.sub, weight: "bold", series-name),
    box(fill: accent, inset: (x: 9pt, y: 5pt), radius: 3pt, text(size: 9.5pt, fill: white, weight: "bold", if kind == "ans" { pick([別冊解答], [Solutions]) } else { pick([本冊], [Textbook]) })),
  )
  v(6mm)
  line(length: 100%, stroke: 2.5pt + accent)
  v(11mm)
  text(size: 11pt, fill: c.sub, weight: "bold", part)
  v(5mm)
  text(size: 30pt, weight: "bold", fill: accent, vol)
  v(3mm)
  if is-en {
    // 英語の題は2行になることがあるので、行間を詰めて組む
    par(leading: 11pt, text(size: 26pt, weight: "bold", title))
    v(2mm)
    par(leading: 8pt, text(size: 14.5pt, weight: "bold", fill: c.sub, subtitle))
  } else {
    text(size: 27pt, weight: "bold", title)
    v(4mm)
    text(size: 14.5pt, weight: "bold", fill: c.sub, subtitle)
  }
  v(11mm)
  if outcomes.len() > 0 {
    block(width: 100%, fill: if kind == "ans" { c.green-l } else { c.blue-l }, radius: 4pt, inset: (x: 14pt, y: 12pt), {
      text(size: 9.5pt, weight: "bold", fill: accent, if kind == "ans" { pick([この別冊の使い方], [How to use this book]) } else {
        pick([この巻を終えると、できるようになること], [By the end of this volume, you will be able to])
      })
      v(6pt)
      for it in outcomes {
        grid(columns: (14pt, 1fr), pad(top: bullet-top, circle(radius: 3pt, fill: accent)), it)
        v(3pt)
      }
    })
  }
  v(6mm)
  v(1fr)
  set text(size: 9pt, fill: c.sub)
  for it in info {
    it
    linebreak()
  }
  v(2mm)
  line(length: 100%, stroke: 0.6pt + c.line)
}

// 巻頭・巻末の章の扉（地図、入口テスト、到達テスト、記号と言葉の表）
#let chapter(kind: "front", title: [], lead: none) = {
  chapter-start(kind: kind, title: title)
  block(below: 1.3em, {
    set par(first-line-indent: 0em)
    set par(spacing: 0.9em, leading: 0.6em) if is-en
    text(size: 20pt, weight: "bold", title)
    v(2pt)
    line(length: 100%, stroke: 1.5pt + c.blue)
    if lead != none {
      v(6pt)
      text(size: 10pt, fill: c.sub, lead)
    }
  })
}

// ── 節の扉 ─────────────────────────────────────────────
// display：扉で題を2行に組むときだけ、改行の位置を決めた題を渡す（しおり・ヘッダーは title のまま）
#let opener(no: 1, title: [], subtitle: none, display: none) = {
  chapter-start(kind: "sec", no: no, title: title)
  context {
    let m = book-meta.get()
    text(size: 8pt, fill: c.sub, pick([#m.part　›　#m.vol　#m.title　›　第#(no)節], [#m.part #h(0.4em)›#h(0.4em) #m.vol: #m.title #h(0.4em)›#h(0.4em) Section #no]))
  }
  v(6pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 12pt,
    align: horizon,
    box(fill: c.blue, inset: (x: 10pt, y: 9pt), radius: 4pt, text(fill: white, weight: "bold", size: 11pt, pick([第#(no)節], [Section #no]))),
    {
      set par(first-line-indent: 0em, spacing: pick(0.45em, 0.75em), justify: false)
      set par(leading: 7pt) if is-en
      text(size: pick(20pt, 19pt), weight: "bold", if display != none { display } else { title })
      if subtitle != none {
        parbreak()
        text(size: 11.5pt, fill: c.sub, weight: "bold", subtitle)
      }
    },
  )
  v(2pt)
  line(length: 100%, stroke: 1.5pt + c.blue)
}

#let part(title) = heading(level: 2, title)

// 前提の一行（節の最初に置く）
#let prereq(body) = block(above: 0.7em, below: 1.1em, {
  set par(first-line-indent: 0em)
  text(size: 9pt, fill: c.sub, pick([前提：#body], [#strong[Before you start:] #body]))
})

// ── 囲み ───────────────────────────────────────────────
// 組み詰めの段（fitted が節ごとに決める。tools/fit.py）。0：ふつう、1：囲みや図の上下のあきと、囲みの上下の余白を少し詰める。
// 字間・行間・文字の大きさは変えない。以前あった2段め（もっと詰める）は、文字が詰まって見えるのでやめた（2 と書いてあっても1と同じに組む）
#let fit-state = state("fit-level", 0)
#let fk(lv) = (1.0, 0.8, 0.8).at(calc.min(lv, 2))
#let fy(lv) = (1.0, 0.9, 0.9).at(calc.min(lv, 2))

#let tagbox(tag: [], color: c.blue, fill: c.blue-l, body) = context { let lv = fit-state.get(); block(
  width: 100%,
  // 画面で読むときにページをまたいで割れると読みにくいので、囲みは割らない
  breakable: false,
  fill: fill,
  radius: (right: 4pt),
  stroke: (left: 3pt + color),
  inset: (left: 12pt, right: 11pt, top: 9pt * fy(lv), bottom: 10pt * fy(lv)),
  above: 1.25em * fk(lv),
  below: 1.25em * fk(lv),
  {
    set par(first-line-indent: 0em, spacing: 1em, leading: pick(0.9em, 0.75em))
    text(size: 9.5pt, weight: "bold", fill: color, tag)
    parbreak()
    body
  },
) }

#let recall(src: none, body) = tagbox(
  tag: if src == none { pick([思い出そう], [Recall]) } else {
    pick([思い出そう　#text(weight: "regular", size: 8.5pt, fill: c.sub)[（#src）]], [Recall #h(0.3em) #text(weight: "regular", size: 8.5pt, fill: c.sub)[(#src)]])
  },
  color: c.sub, fill: c.gray-l, body,
)
#let stuck(body) = tagbox(tag: pick([手が止まりやすいところ], [Where you might get stuck]), color: c.orange, fill: c.orange-l, body)
#let misread(body) = tagbox(tag: pick([よくある誤解], [Common misconception]), color: c.red, fill: c.red-l, body)
#let analogy(body) = tagbox(tag: pick([たとえの限界], [Limits of the analogy]), color: c.purple, fill: c.purple-l, body)
#let readeq(body) = tagbox(tag: pick([式を読む], [Reading the equation]), color: c.blue, fill: c.blue-l, body)

// Q と A の組が続くときは、組のあいだを広くとって、切れ目が見えるようにする
#let qa(q, a) = block(above: 1.4em, below: 1.4em, grid(
  columns: (16pt, 1fr),
  row-gutter: 10.5pt,
  text(weight: "bold", fill: c.orange)[Q], q,
  text(weight: "bold", fill: c.orange)[A], a,
))

#let deepdive(body) = context { let lv = fit-state.get(); block(
  width: 100%, breakable: false, radius: 4pt,
  stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"),
  inset: (x: 12pt, y: 9pt * fy(lv)), above: 1.25em * fk(lv), below: 1.25em * fk(lv),
  {
    set par(first-line-indent: 0em, spacing: 1em)
    text(size: 9.5pt, weight: "bold", fill: c.purple, pick([深追い注意], [Save this for later]))
    parbreak()
    body
  },
) }

#let summary(body) = context { let lv = fit-state.get(); block(
  width: 100%, fill: c.green-l, stroke: 1pt + c.green, radius: 4pt,
  inset: (x: 12pt, y: 10pt * fy(lv)), above: 1.4em * fk(lv), below: 1.4em * fk(lv), breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 0.95em)
    text(size: 9.5pt, weight: "bold", fill: c.green, pick([1行まとめ], [In short]))
    parbreak()
    strong(body)
  },
) }

#let definition(title: pick([定義], [Definition]), body) = block(
  width: 100%, stroke: 1.2pt + c.blue, radius: 4pt,
  inset: (x: 14pt, y: 11pt), above: 1.3em, below: 1.3em, breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 1em)
    text(size: 9.5pt, weight: "bold", fill: c.blue, title)
    parbreak()
    body
  },
)

#let theorem(title: pick([定理], [Theorem]), body) = block(
  width: 100%, fill: c.blue-l, stroke: 1.2pt + c.blue, radius: 4pt,
  inset: (x: 14pt, y: 11pt), above: 1.3em, below: 1.3em, breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 1em)
    text(size: 9.5pt, weight: "bold", fill: c.blue, title)
    parbreak()
    body
  },
)

#let goals(time: none, ..items) = block(width: 100%, stroke: 1pt + c.blue, radius: 4pt, clip: true, above: 1.1em, below: 0.9em, breakable: false, {
  block(width: 100%, fill: c.blue, inset: (x: 12pt, y: 6pt), above: 0pt, below: 0pt, {
    set text(fill: white, size: 9.5pt, weight: "bold")
    pick([この節でできるようになること], [By the end of this section, you will be able to])
    if time != none {
      h(1fr)
      text(weight: "regular", pick([目安 #time], [Time: #time]))
    }
  })
  block(width: 100%, inset: (x: 12pt, top: 9pt, bottom: 10pt), above: 0pt, below: 0pt, {
    set par(first-line-indent: 0em, spacing: 0.7em)
    for it in items.pos() {
      grid(columns: (14pt, 1fr), pad(top: bullet-top, circle(radius: 3pt, fill: c.blue)), it)
      v(4pt)
    }
  })
})

// ── 本文の部品 ─────────────────────────────────────────
// 節ごとの組み詰め（fit.json）。節の最後のページに囲みや数行だけが残るときだけ、
// その節の段落のあいだを少し詰める（字間や行間は変えない）。値は tools/fit.py が決める。
//   0：ふつう（1.3em）　1：1.15em
#let fitted(fit, kind, key, body) = {
  let lv = calc.min(fit.at(kind, default: (:)).at(key, default: 0), 2)
  fit-state.update(lv)
  if lv == 0 { body } else {
    set par(spacing: pick((1.3em, 1.15em, 1.15em), (1.4em, 1.2em, 1.2em)).at(lv))
    body
  }
  fit-state.update(0)
}

// ステップは長いことがあるので、ページをまたいでよい（またげないと、前のページの下が大きく白くなる）
// 題の行（丸い番号と題）は、次の行と同じページに置く（題だけがページの下に残らないように）
#let step(n, title, body) = block(width: 100%, breakable: true, above: 1.4em, below: 1.4em, {
  // 段落のあいだは、行のあいだ（0.95em）より広くとる（字下げをしないので、同じだと段落の切れ目が見えない）
  set par(first-line-indent: 0em, spacing: 1.2em)
  block(sticky: true, below: 0.9em, grid(
    columns: (20pt, 1fr),
    column-gutter: 8pt,
    align: (center + horizon, left + horizon),
    box(width: 18pt, height: 18pt, radius: 9pt, fill: c.blue, align(center + horizon, text(fill: white, weight: "bold", size: 9pt, str(n)))),
    text(weight: "bold", title),
  ))
  pad(left: 28pt, body)
})

// 例題（解き方つき）。長くなることがあるので、ページをまたいでよい
#let example(title: [], body) = block(width: 100%, breakable: true, above: 1.3em, below: 1.3em,
  stroke: (left: 2pt + c.blue), inset: (left: 12pt, right: 4pt, y: 6pt), {
  set par(first-line-indent: 0em, spacing: 1.2em)
  block(sticky: true, below: 0.8em, text(size: 9.5pt, weight: "bold", fill: c.blue, pick([例題　#title], [Example: #title])))
  body
})

// 番号つきの式（あとで「式(4.1)」と指すものだけに使う）
#let eqn(id, body) = math.equation(block: true, numbering: _ => "(" + id + ")", body)

#let zu(no, body, cap) = context { let lv = fit-state.get(); block(width: 100%, above: 1.4em * fk(lv), below: 1.4em * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, leading: pick(0.85em, 0.7em))
  align(center, body)
  v(6pt)
  block(inset: (x: 6pt), text(size: 9pt, pick([#text(weight: "bold", fill: c.blue)[図#no]　#cap], [#text(weight: "bold", fill: c.blue)[Figure #no.] #cap])))
}) }

// 問題。kind で「確認問題」「入口テスト」「到達テスト」を切り替える
#let exercise(id, body, kind: pick([確認問題], [Problem])) = context { let lv = fit-state.get(); block(width: 100%, above: pick(1.9em, 1.75em) * fk(lv), below: pick(1.9em, 1.75em) * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, spacing: 1.05em)
  // 小問のあいだ（原稿では row-gutter: 6pt）は、行のあいだ（約10pt）より広く組みなおす。狭いと、小問の切れ目が見えない
  show grid: it => if it.columns == (1fr,) and it.row-gutter == (6pt,) {
    grid(columns: (1fr,), row-gutter: 12.5pt, ..it.children)
  } else { it }
  // 小問（「(1)　…」で始まるセル）の2行目以降を、番号のあとの文字の位置にそろえる。
  // セルの中の文字は段落にならないので、par(…) で段落にしてからぶら下げる。
  // par(…) の中に別行の式や箇条書きを入れると、それが消えてしまう。そこで、最初の別行の式（など）の
  // 手前までを段落にし、そこから先は、番号のあとの文字の位置まで左をあけて置く。
  show grid.cell: it => {
    let b = it.body
    let first = if b.func() == [].func() { b.children.at(0, default: none) } else { b }
    if first != none and first.func() == text and first.text.starts-with("(") {
      context {
        let ind = if is-en { measure[(1)].width + 0.5em.to-absolute() } else { measure[(1)　].width }
        let kids = if b.func() == [].func() { b.children } else { (b,) }
        if is-en {
          // 英語版：番号「(1)」を決まった幅の箱に入れる（うしろの空白が両端そろえで伸びると、2行目以降とそろわないため）
          let m = first.text.match(regex("^(\([0-9a-z]+\))\s*"))
          if m != none {
            let rest = first.text.slice(m.end)
            let after = kids.slice(1)
            if rest == "" and after.len() > 0 and after.first() == [ ] { after = after.slice(1) }
            kids = (box(width: ind, m.captures.first()), text(rest), ..after)
          }
        }
        let blocky(ch) = (ch.func() == math.equation and ch.block) or ch.func() in (list, enum, list.item, enum.item, block, grid, table, figure, align, pad, stack)
        let k = kids.position(blocky)
        if k == none {
          par(hanging-indent: ind, if is-en { kids.join() } else { b })
        } else {
          par(hanging-indent: ind, kids.slice(0, k).join())
          pad(left: ind, kids.slice(k).join())
        }
      }
    } else { it }
  }
  box(width: 9pt, height: 9pt, stroke: 0.8pt + c.ink, baseline: 0.5pt)
  h(6pt)
  text(weight: "bold", fill: c.blue)[#kind #id]
  h(1fr)
  text(size: 8.5pt, fill: c.sub, pick([解答は別冊], [See Solutions]))
  parbreak()
  body
}) }

// 節末のクリア条件（できたら自分でチェックする。右に戻る場所を書く）
#let clear-check(intro: none, ..items) = context { let lv = fit-state.get(); block(width: 100%, above: 1em * fk(lv), below: 1em * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, spacing: 0.7em)
  if intro != none {
    intro
    v(4pt)
  }
  for it in items.pos() {
    grid(
      columns: (17pt, 1fr),
      column-gutter: 4pt,
      pad(top: pick(3pt, 0pt), box(width: 9pt, height: 9pt, stroke: 0.8pt + c.ink)),
      {
        set par(justify: false)
        // 戻り先の「ステップ2」「定理」などは、語の途中で行を分けない
        show regex("ステップ\d*|定理|定義|例題\d*"): box
        if is-en {
          // 英語は長いので、戻る場所はいつも次の行に置く
          set par(leading: 0.6em)
          [#it.at(0) \ #text(size: 8.5pt, fill: c.sub)[→~#it.at(1)]]
        } else {
          [#it.at(0)#h(0.7em)#text(size: 8.5pt, fill: c.sub)[→#sym.wj#it.at(1)]]
        }
      },
    )
    v(4pt)
  }
}) }

// 次の節（巻）への橋渡し
#let nextsec(title, body) = context { let lv = fit-state.get(); block(width: 100%, stroke: 1pt + c.blue, radius: 4pt, inset: (x: 12pt, y: 10pt * fy(lv)), above: 1.3em * fk(lv), below: 1.3em * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, spacing: 1em)
  text(size: 9.5pt, weight: "bold", fill: c.blue, pick([次へ　#title], [Next #h(0.3em) → #h(0.3em) #title]))
  parbreak()
  body
}) }

// ── 地図のページの部品 ─────────────────────────────────
// 節の一覧。行は (番号, 題, ひとこと, 目安)
#let sec-table(..rows) = table(
  columns: (auto, 1fr, auto),
  align: (left, left, right),
  stroke: none,
  inset: (x: 6pt, y: pick(4.5pt, 5.5pt)),
  fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
  ..rows.pos().map(r => (
    sec-link(r.at(0), text(weight: "bold", fill: c.blue, pick([第#(r.at(0))節], [Section #r.at(0)]))),
    [#sec-link(r.at(0), text(weight: "bold", fill: c.ink, r.at(1)))\ #text(size: 9pt, fill: c.sub, r.at(2))],
    text(size: 9pt, fill: c.sub, r.at(3)),
  )).flatten(),
)

// 巻どうしのつながり。行は (巻, 何を使うか)
#let vol-table(..rows) = table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 6pt, y: pick(5pt, 6pt)),
  fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
  ..rows.pos().map(r => (text(weight: "bold", fill: c.blue, r.at(0)), r.at(1))).flatten(),
)

// テストの説明の囲み
#let test-note(time: none, body) = block(width: 100%, fill: c.gray-l, radius: 4pt, inset: (x: 12pt, y: 10pt), above: 1em, below: 1.2em, breakable: false, {
  set par(first-line-indent: 0em, spacing: pick(0.75em, 1em))
  if time != none {
    text(size: 9.5pt, weight: "bold", fill: c.sub, pick([目安 #time], [Time: #time]))
    parbreak()
  }
  body
})

// 記号と言葉の表。行は (記号・言葉, 意味, 初めて出る場所)
// 記号・言葉の列は版面の3割まで（長い言葉は列の中で折り返し、意味の列を広くとる）
#let glossary(..rows) = table(
  columns: (30%, 1fr, auto),
  inset: (x: 7pt, y: 6pt),
  stroke: (x, y) => (bottom: 0.5pt + c.line),
  table.header(
    text(size: 9pt, weight: "bold", fill: c.sub, pick([記号・言葉], [Symbol or term])),
    text(size: 9pt, weight: "bold", fill: c.sub, pick([意味], [Meaning])),
    text(size: 9pt, weight: "bold", fill: c.sub, pick([場所], [Where])),
  ),
  ..rows.pos().map(r => (r.at(0), r.at(1), text(size: 9pt, fill: c.sub, r.at(2)))).flatten(),
)

// ── 別冊解答 ───────────────────────────────────────────
#let ans-chapter(title) = {
  chapter-start(kind: "ans", title: title)
  block(below: 1.2em, {
    set par(first-line-indent: 0em)
    set par(spacing: 0.9em, leading: 0.5em) if is-en
    text(size: 16pt, weight: "bold", title)
    v(2pt)
    line(length: 100%, stroke: 1.5pt + c.green)
  })
}

// 解答。aim は「この問題で確かめたかったこと」、back は「できなかったときに戻る場所」
#let answer(id, body, aim: none, back: none, kind: pick([確認問題], [Problem])) = context { let lv = fit-state.get(); block(width: 100%, above: 1.3em * fk(lv), below: 1.6em * fk(lv), breakable: true, {
  set par(first-line-indent: 0em, spacing: (1.1em, 1em, 1em).at(lv))
  block(below: 0.9em, sticky: true, text(weight: "bold", fill: c.green, size: 11pt, pick([#kind #id　解答], [Solution to #kind #id])))
  // 小問の「(2)」「(3)」…の前は、段落のあいだより広くあけて、切れ目が目で追えるようにする
  show strong: it => {
    if it.body.func() == text and it.body.text.match(regex("^\([2-9]\)$")) != none {
      v((1.7em, 1.5em, 1.5em).at(lv), weak: true)
    }
    it
  }
  body
  if aim != none or back != none {
    block(width: 100%, fill: c.gray-l, inset: (x: 11pt, y: 9pt * fy(lv)), radius: 4pt, above: 1em * fk(lv), breakable: false, {
      if aim != none {
        text(size: 9pt, weight: "bold", fill: c.sub, pick([この問題で確かめたかったこと], [What this problem checks]))
        parbreak()
        aim
      }
      if aim != none and back != none { v(4pt) }
      if back != none {
        text(size: 9pt, weight: "bold", fill: c.sub, pick([できなかったときに戻る場所], [If you got stuck, go back to]))
        parbreak()
        back
      }
    })
  }
}) }
