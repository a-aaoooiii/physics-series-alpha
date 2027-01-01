// 物理学シリーズ　共通部品（第2版）
// すべての巻は、このファイルの部品だけで組む。色・書体・囲み・見出し・問題の体裁は、ここでしか決めない。
// 文体・表記・審査の決まりは SPEC/ にある。

#import "@preview/cjk-spacer:0.2.1": cjk-spacer

#let c = (
  ink: rgb("#1d2433"),
  sub: rgb("#5b6472"),
  line: rgb("#c9ced6"),
  blue: rgb("#235982"),
  blue-l: rgb("#eaf1fa"),
  orange: rgb("#904b15"),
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
// 数式は本文の IBM Plex Sans と同じ一族の IBM Plex Math。New Computer Modern Math は画面で細く見えたので、
// 足りない記号を拾うときだけ使う
#let font-math = "IBM Plex Math"
#let font-math-fallback = "New Computer Modern Math"

// 式の中で使う立体の文字（SPEC/conventions.md 3. 文字の形）
#let ee = $upright(e)$
#let ii = $upright(i)$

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
  heading(level: 1, if kind == "sec" [第#(no)節　#title] else { title })
}

// 節へのリンク（地図のページや本文から、その節の扉へ飛ぶ）
#let sec-link(n, body) = context {
  let m = query(<chap>).filter(m => m.value.kind == "sec" and m.value.no == n)
  if m.len() > 0 { link(m.first().location(), body) } else { body }
}

#let book-header(left-label) = context {
  let p = here().page()
  let marks = query(<chap>)
  let starts-here = marks.any(m => m.location().page() == p)
  let before = marks.filter(m => m.location().page() < p)
  if not starts-here and before.len() > 0 {
    let m = before.last().value
    set text(size: 8pt, fill: c.sub)
    grid(columns: (1fr, auto), left-label, if m.kind == "sec" [第#(m.no)節　#m.title] else [#m.title])
    v(-5pt)
    line(length: 100%, stroke: 0.4pt + c.line)
  }
}

#let book-footer(left-label, total, ans: false, vol: "") = context {
  let p = here().page()
  if p > 1 {
    let marks = query(<chap>).filter(m => m.location().page() <= p)
    let right-part = if marks.len() == 0 or ans { [] } else {
      let m = marks.last().value
      if m.kind == "sec" { if vol in ("第43巻", "第44巻", "第45巻", "第46巻", "第47巻", "第48巻", "第49巻", "第50巻", "第51巻", "第52巻", "第53巻", "第54巻", "第55巻", "第56巻", "第57巻", "第58巻", "第59巻", "第60巻", "第61巻", "第62巻", "第63巻") [#progress(m.no, total)#h(3pt)第#(m.no)節#h(2.5pt)/#h(2.5pt)全#(total)節] else [#progress(m.no, total)#h(3pt)第#(m.no)節 / 全#(total)節] }
      else if m.kind == "back" [#progress(total, total)#h(3pt)#m.title]
      else []
    }
    set text(size: 8pt, fill: c.sub)
    grid(
      columns: (1fr, auto, 1fr),
      align: (left + horizon, center + horizon, right + horizon),
      [#left-label　#link(<home>)[#text(fill:c.blue, weight:"bold")[目次へ]]],
      if ans [解 #counter(page).display()] else [#counter(page).display()],
      right-part,
    )
  }
}

// ── 巻全体の体裁 ───────────────────────────────────────
// kind："main"（本冊）か "ans"（別冊解答）
#let book(vol: "", title: "", subtitle: "", part: "", total: 9, kind: "main", body) = {
  let short = [#vol　#title]
  show "この巻の地図": [巻の概要]
  show "入口テスト": [前提事項の問題]
  show "到達テスト": [巻末問題]
  show "記号と言葉": [記号・用語]
  show "初見問題": [応用問題]
  show "解説例": [計算例]
  set document(
    title: "本編　" + vol + "　" + title + "：" + subtitle + if kind == "ans" { "（別冊解答）" } else { "" },
    author: "物理学シリーズ",
  )
  set page(
    // 画面で読む前提の B5（Mac・iPad で文字が大きく見え、コンビニでも同じ大きさで刷れる）
    paper: "jis-b5",
    margin: (x: 18mm, top: 20mm, bottom: 20mm),
    header: book-header(if kind == "ans" [別冊解答　#short] else { short }),
    footer: book-footer(if kind == "ans" [別冊解答] else [#vol], total, ans: kind == "ans", vol: vol),
  )
  set text(font: font-text, size: 10.5pt, lang: "ja", fill: c.ink)
  // 両端そろえで字を詰めすぎない：字間を詰める側は0（句読点や「（」を半角に詰めない）、広げる側は 0.12em まで
  set par(leading: 1.05em, spacing: 1.3em, justify: false, justification-limits: (tracking: (min: 0em, max: 0.12em)), first-line-indent: (amount: 1em, all: true))
  show list: set par(first-line-indent: 0em)
  show enum: set par(first-line-indent: 0em)
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 0.95em)
  set enum(indent: 0.4em, body-indent: 0.6em, spacing: 0.95em)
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
  show math.equation.where(block: false): it => box(it)
  // 英語の所有格（Napier's、Jordan's）のアポストロフィは欧文の書体で組む。和文の全角の ’ だと前後にすきまがあく
  show regex("[A-Za-z]['’][A-Za-z]"): it => text(font: "IBM Plex Sans", it.text.replace("'", "’"))
  // 「m/s」「N/m」「1/s」のような単位は、斜線のところで改行しない（行末が「9 m/」、次の行頭が「s」になるのを防ぐ）
  show regex("[A-Za-z0-9]/[A-Za-z]"): it => it.text.replace("/", "/\u{2060}")
  // 数と単位のあいだ（「3 m」「1200 N」）では改行しない。式のすぐあとの単位は、原稿で `$6$~m` と書く
  show regex("\d [A-Za-zΩμ]"): it => it.text.replace(" ", "\u{a0}")
  // 「図5.1」「ステップ2」は、言葉と番号のあいだで改行しない（あいだに改行しない文字 U+2060 を入れる。箱に入れると、うしろの和文とのアキが消えるため）
  show regex("(図|ステップ)\d"): it => it.text.replace(regex("(図|ステップ)(\d)"), m => m.captures.at(0) + "\u{2060}" + m.captures.at(1))
  // 「確認問題」「第10節」「第4巻」は語の途中で行を分けない（「確認／問題」「第10／節」と分かれると読みにくい）。
  // 字のあいだに改行しない文字 U+2060 を入れる。「確認問題」は、うしろの番号の1字目ともつなげる
  show regex("確認問題\d?|第\d+[巻節部]"): it => it.text.replace(regex("(.)"), m => m.captures.at(0) + "\u{2060}").trim("\u{2060}", at: end)
  // 「数学Ⅲ」のローマ数字は和文の字形（BIZ UDGothic）なので、前後に和欧間のアキを入れない
  show regex("[^\s]?[ⅠⅡⅢⅣⅤⅥⅦⅧⅨⅩ]"): it => box(text(cjk-latin-spacing: none, it.text))
  show link: set text(fill: c.blue)
  set strong(delta: 300)
  book-meta.update((vol: vol, title: title, part: part))
  // 和文と文中の式のあいだに四分のアキを入れる（上の box の規則より内側でかける）
  show: cjk-spacer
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

// ── 表紙 ───────────────────────────────────────────────
#let cover(vol: "", title: "", subtitle: "", part: "", kind: "main", outcomes: (), info: ()) = {
  set par(first-line-indent: 0em, justify: false)
  let accent = if kind == "ans" { c.green } else { c.blue }
  v(6mm)
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(size: 9pt, fill: c.sub, weight: "bold")[物理学シリーズ],
    box(fill: accent, inset: (x: 9pt, y: 5pt), radius: 3pt, text(size: 9.5pt, fill: white, weight: "bold", if kind == "ans" [別冊解答] else [本編])),
  )
  v(6mm)
  line(length: 100%, stroke: 2.5pt + accent)
  v(if vol in ("第10巻", "第11巻", "第12巻", "第13巻", "第14巻", "第15巻", "第16巻", "第17巻", "第18巻", "第19巻", "第20巻", "第21巻", "第22巻", "第23巻", "第24巻", "第25巻", "第26巻", "第27巻", "第28巻", "第29巻", "第30巻", "第31巻", "第32巻", "第33巻", "第34巻", "第35巻", "第36巻", "第37巻", "第38巻", "第39巻", "第40巻", "第44巻", "第45巻", "第46巻", "第47巻", "第48巻", "第49巻", "第50巻", "第51巻", "第52巻", "第53巻", "第54巻", "第55巻", "第56巻", "第57巻", "第58巻", "第59巻", "第60巻", "第61巻", "第62巻", "第63巻") { 9mm } else { 14mm })
  text(size: 11pt, fill: c.sub, weight: "bold", part)
  v(5mm)
  text(size: 30pt, weight: "bold", fill: accent, vol)
  v(3mm)
  text(size: 27pt, weight: "bold", title)
  v(4mm)
  text(size: 14.5pt, weight: "bold", fill: c.sub, subtitle)
  v(if vol in ("第10巻", "第11巻", "第12巻", "第13巻", "第14巻", "第15巻", "第16巻", "第17巻", "第18巻", "第19巻", "第20巻", "第21巻", "第22巻", "第23巻", "第24巻", "第25巻", "第26巻", "第27巻", "第28巻", "第29巻", "第30巻", "第31巻", "第32巻", "第33巻", "第34巻", "第35巻", "第36巻", "第37巻", "第38巻", "第39巻", "第40巻", "第44巻", "第45巻", "第46巻", "第47巻", "第48巻", "第49巻", "第50巻", "第51巻", "第52巻", "第53巻", "第54巻", "第55巻", "第56巻", "第57巻", "第58巻", "第59巻", "第60巻", "第61巻", "第62巻", "第63巻") { 6mm } else { 16mm })
  if outcomes.len() > 0 {
    block(width: 100%, fill: if kind == "ans" { c.green-l } else { c.blue-l }, radius: 4pt, inset: (x: 14pt, y: 12pt), {
      text(size: 9.5pt, weight: "bold", fill: accent, if kind == "ans" [この別冊の使い方] else [収録内容])
      v(6pt)
      for it in outcomes {
        grid(columns: (14pt, 1fr), pad(top: 4.5pt, circle(radius: 3pt, fill: accent)), it)
        v(3pt)
      }
    })
  }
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
    text(size: 8pt, fill: c.sub)[#m.part　›　#m.vol　#m.title　›　第#(no)節]
  }
  v(6pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 12pt,
    align: horizon,
    box(fill: c.blue, inset: (x: 10pt, y: 9pt), radius: 4pt, text(fill: white, weight: "bold", size: 11pt)[第#(no)節]),
    {
      set par(first-line-indent: 0em, spacing: 0.45em, justify: false)
      text(size: 20pt, weight: "bold", if display != none { display } else { title })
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
  text(size: 9pt, fill: c.sub)[前提：#body]
})

// ── 囲み ───────────────────────────────────────────────
// 組み詰めの段（fitted が節ごとに決める。tools/fit.py）。0：ふつう、1・2：囲みや図の上下のあきと、囲みの上下の余白を詰める。
// 字間・行間・文字の大きさは変えない
#let fit-state = state("fit-level", 0)
#let fk(lv) = (1.0, 0.75, 0.55).at(calc.min(lv, 2))
#let fy(lv) = (1.0, 0.85, 0.7).at(calc.min(lv, 2))

#let tagbox(tag: [], color: c.blue, fill: c.blue-l, body) = context { let lv = fit-state.get(); block(
  width: 100%,
  // 画面で読むときにページをまたいで割れると読みにくいので、囲みは割らない
  breakable: false,
  fill: fill.lighten(55%),
  radius: (right: 4pt),
  stroke: (left: 1.7pt + color),
  inset: (left: 12pt, right: 11pt, top: 9pt * fy(lv), bottom: 10pt * fy(lv)),
  above: 1.25em * fk(lv),
  below: 1.25em * fk(lv),
  {
    set par(first-line-indent: 0em, spacing: 0.98em, leading: 1.02em)
    text(size: 9.5pt, weight: "bold", fill: color, tag)
    parbreak()
    body
  },
) }

#let recall(src: none, body) = tagbox(
  tag: if src == none [思い出そう] else [思い出そう　#text(weight: "regular", size: 8.5pt, fill: c.sub)[（#src）]],
  color: c.sub, fill: c.gray-l, body,
)
#let stuck(body) = tagbox(tag: [手が止まりやすいところ], color: c.orange, fill: c.orange-l, body)
#let misread(body) = tagbox(tag: [よくある誤解], color: c.red, fill: c.red-l, body)
#let analogy(body) = tagbox(tag: [たとえの限界], color: c.purple, fill: c.purple-l, body)
#let readeq(body) = tagbox(tag: [式を読む], color: c.blue, fill: c.blue-l, body)

#let qa(q, a) = grid(
  columns: (16pt, 1fr),
  row-gutter: 9pt,
  text(weight: "bold", fill: c.orange)[Q], q,
  text(weight: "bold", fill: c.orange)[A], a,
)

#let deepdive(body) = context { let lv = fit-state.get(); block(
  width: 100%, breakable: false, radius: 4pt,
  stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"),
  inset: (x: 12pt, y: 9pt * fy(lv)), above: 1.25em * fk(lv), below: 1.25em * fk(lv),
  {
    set par(first-line-indent: 0em, spacing: 0.8em)
    text(size: 9.5pt, weight: "bold", fill: c.purple)[深追い注意]
    parbreak()
    body
  },
) }

#let summary(body) = context { let lv = fit-state.get(); block(
  width: 100%, fill: c.green-l, stroke: 1pt + c.green, radius: 4pt,
  inset: (x: 12pt, y: 10pt * fy(lv)), above: 1.4em * fk(lv), below: 1.4em * fk(lv), breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 0.7em)
    text(size: 9.5pt, weight: "bold", fill: c.green)[要点]
    parbreak()
    strong(body)
  },
) }

#let definition(title: [定義], body) = block(
  width: 100%, stroke: 1.2pt + c.blue, radius: 4pt,
  inset: (x: 14pt, y: 11pt), above: 1.3em, below: 1.3em, breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 0.8em)
    text(size: 9.5pt, weight: "bold", fill: c.blue, title)
    parbreak()
    body
  },
)

#let theorem(title: [定理], body) = block(
  width: 100%, fill: c.blue-l, stroke: 1.2pt + c.blue, radius: 4pt,
  inset: (x: 14pt, y: 11pt), above: 1.3em, below: 1.3em, breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 0.8em)
    text(size: 9.5pt, weight: "bold", fill: c.blue, title)
    parbreak()
    body
  },
)

#let goals(time: none, ..items) = block(width: 100%, stroke: 1pt + c.blue, radius: 4pt, clip: true, above: 1.1em, below: 0.9em, breakable: false, {
  block(width: 100%, fill: c.blue, inset: (x: 12pt, y: 6pt), above: 0pt, below: 0pt, {
    set text(fill: white, size: 9.5pt, weight: "bold")
    [節の内容]

  })
  block(width: 100%, inset: (x: 12pt, top: 9pt, bottom: 10pt), above: 0pt, below: 0pt, {
    set par(first-line-indent: 0em, spacing: 0.7em)
    for it in items.pos() {
      grid(columns: (14pt, 1fr), pad(top: 4.5pt, circle(radius: 3pt, fill: c.blue)), it)
      v(2pt)
    }
  })
})

// ── 本文の部品 ─────────────────────────────────────────
// 節ごとの組み詰め（fit.json）。節の最後のページに囲みや数行だけが残るときだけ、
// その節の段落のあいだを少し詰める（字間や行間は変えない）。値は tools/fit.py が決める。
//   0：ふつう（1.3em）　1：1.15em　2：1.0em
#let fitted(fit, kind, key, body) = body

#let jump-to(key, caption) = context {
  let target = label(key)
  let page-num = counter(page).at(target).first()
  link(target, text(size: 9pt, fill: c.blue, weight: "bold")[#caption　p.#page-num])
}

#let step(n, title, body) = block(width: 100%, breakable: true, above: 1.2em, below: 1.2em, {
  set par(first-line-indent: 0em, spacing: 1.08em)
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
#let example(anchor, title: [], split:true, body) = block(width: 100%, breakable: split, above: 1.3em, below: 1.3em,
  stroke: (left: 2pt + c.blue), inset: (left: 12pt, right: 4pt, y: 6pt), {
  set par(first-line-indent: 0em, spacing: 1.08em)
  block(sticky: true, below: 0.8em, text(size: 9.5pt, weight: "bold", fill: c.blue)[#metadata(anchor)#label(anchor)解説例　#title])
  body
})

// 番号つきの式（あとで「式(4.1)」と指すものだけに使う）
#let eqn(id, body) = math.equation(block: true, numbering: _ => "(" + id + ")", body)

#let zu(no, body, cap) = context { let lv = fit-state.get(); block(width: 100%, above: 1.4em * fk(lv), below: 1.4em * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, leading: 0.85em)
  align(center, [#metadata(no)#label("fig-"+no)#body])
  v(6pt)
  block(inset: (x: 6pt), text(size: 9pt)[#text(weight: "bold", fill: c.blue)[#if no == "A" [解答図A] else [図#no]]　#cap])
}) }

// 問題。kind で「確認問題」「入口テスト」「到達テスト」を切り替える
#let exercise(key, id, body, kind: [確認問題]) = context { let lv = fit-state.get(); block(width: 100%, 
  above: 1.45em, below: 1.45em,
  stroke: if key.starts-with("E") { (top: 0.65pt + c.line, bottom: 0.65pt + c.line) } else { (top: 0.48pt + c.line) },
  fill: if key.starts-with("E") { rgb("#f4f8fb") } else { none },
  inset: if key.starts-with("E") { (x: 10pt, y: 10pt) } else { (top: 10pt) }, breakable: false, {
  set par(first-line-indent: 0em, spacing: 1.1em, leading: 1.1em)
  // 小問（「(1)　…」で始まるセル）の2行目以降を、番号のあとの文字の位置にそろえる。
  // セルの中の文字は段落にならないので、par(…) で段落にしてからぶら下げる。
  // par(…) の中に別行の式や箇条書きを入れると、それが消えてしまう。そこで、最初の別行の式（など）の
  // 手前までを段落にし、そこから先は、番号のあとの文字の位置まで左をあけて置く。
  show grid.cell: it => {
    let b = it.body
    let first = if b.func() == [].func() { b.children.at(0, default: none) } else { b }
    if first != none and first.func() == text and first.text.starts-with("(") {
      context {
        let ind = measure[(1)　].width
        let kids = if b.func() == [].func() { b.children } else { (b,) }
        let blocky(ch) = (ch.func() == math.equation and ch.block) or ch.func() in (list, enum, block, grid, table, figure, align, pad, stack)
        let k = kids.position(blocky)
        if k == none {
          par(hanging-indent: ind, b)
        } else {
          par(hanging-indent: ind, kids.slice(0, k).join())
          pad(left: ind, kids.slice(k).join())
        }
      }
    } else { it }
  }
  [#metadata(key)#label("q"+key)]
  box(width: 8pt, height: 8pt, stroke: 0.7pt + c.sub, baseline: 0.5pt)
  h(6pt)
  text(size:11.2pt, weight: "bold", fill: c.blue)[#kind#h(6pt)#id]
  h(1fr)
  jump-to("a"+key, [解答へ])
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
      pad(top: 3pt, box(width: 9pt, height: 9pt, stroke: 0.8pt + c.ink)),
      { set par(justify: false); [#it.at(0)#h(0.7em)#text(size: 8.5pt, fill: c.sub)[→#sym.wj#it.at(1)]] },
    )
    v(4pt)
  }
}) }

// 次の節（巻）への橋渡し
#let nextsec(title, body) = context { let lv = fit-state.get(); block(width: 100%, stroke: 1pt + c.blue, radius: 4pt, inset: (x: 12pt, y: 10pt * fy(lv)), above: 1.3em * fk(lv), below: 1.3em * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, spacing: 0.8em)
  text(size: 9.5pt, weight: "bold", fill: c.blue)[次へ　#title]
  parbreak()
  body
}) }

// ── 地図のページの部品 ─────────────────────────────────
// 節の一覧。行は (番号, 題, ひとこと, 目安)
#let sec-table(..rows) = table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 6pt, y: 4.5pt),
  fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
  ..rows.pos().map(r => (
    sec-link(r.at(0), text(weight: "bold", fill: c.blue)[第#(r.at(0))節]),
    [#sec-link(r.at(0), text(weight: "bold", fill: c.ink, r.at(1)))\ #text(size: 9pt, fill: c.sub, r.at(2))],

  )).flatten(),
)

// 巻どうしのつながり。行は (巻, 何を使うか)
#let vol-table(..rows) = table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 6pt, y: 5pt),
  fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
  ..rows.pos().map(r => (text(weight: "bold", fill: c.blue, r.at(0)), r.at(1))).flatten(),
)

// テストの説明の囲み
#let test-note(time: none, body) = block(width: 100%, fill: c.gray-l, radius: 4pt, inset: (x: 12pt, y: 10pt), above: 1em, below: 1.2em, breakable: false, {
  set par(first-line-indent: 0em, spacing: 0.95em)
  if time != none {
    text(size: 9.5pt, weight: "bold", fill: c.sub)[目安 #time]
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
    text(size: 9pt, weight: "bold", fill: c.sub)[記号・言葉],
    text(size: 9pt, weight: "bold", fill: c.sub)[意味],
    text(size: 9pt, weight: "bold", fill: c.sub)[場所],
  ),
  ..rows.pos().map(r => (r.at(0), r.at(1), text(size: 9pt, fill: c.sub, r.at(2)))).flatten(),
)

// ── 別冊解答 ───────────────────────────────────────────
#let ans-chapter(title) = {
  chapter-start(kind: "ans", title: title)
  block(below: 1.2em, {
    set par(first-line-indent: 0em)
    text(size: 16pt, weight: "bold", title)
    v(2pt)
    line(length: 100%, stroke: 1.5pt + c.green)
  })
}

// 解答。aim は「出題内容」、back は「関連節」
#let answer(key, id, body, aim: none, back: none, kind: [確認問題]) = context { let lv = fit-state.get(); block(width: 100%, above: 1.3em * fk(lv), below: 1.6em * fk(lv), breakable: not (key.starts-with("T") or key.starts-with("E")), {
  set par(first-line-indent: 0em, spacing: (1.08em, 0.85em, 0.75em).at(lv))
  block(below: 0.9em, sticky: true, [#metadata(key)#label("a"+key)#text(weight: "bold", fill: c.green, size: 10.5pt)[#kind#h(6pt)#id]#h(1fr)#jump-to("q"+key,[問題へ])])
  body
  if aim != none or back != none {
    block(width: 100%, fill: c.gray-l, inset: (x: 11pt, y: 9pt * fy(lv)), radius: 4pt, above: 1em * fk(lv), breakable: false, {
      if aim != none {
        text(size: 9pt, weight: "bold", fill: c.sub)[出題内容]
        parbreak()
        aim
      }
      if aim != none and back != none { v(4pt) }
      if back != none {
        text(size: 9pt, weight: "bold", fill: c.sub)[関連節]
        parbreak()
        back
      }
    })
  }
}) }

#let study-ref(anchor, body) = link(label(anchor), text(fill:c.blue, body))
