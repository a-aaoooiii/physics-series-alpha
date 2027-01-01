// 物理学全巻シリーズ　問題集・読み物の部品
// 本編の部品（physics.typ）をそのまま読み込み、その上に問題集と読み物の部品を足す（decisions.md 3）。
// physics.typ は変えない。色・書体・字の大きさ・余白は physics.typ の値を使い、本編の部品と同じ見た目にそろえる。
// 原稿は `#import "../../template/companion.typ": *` だけで使う（physics.typ の部品もここから使える）。
// 使い方の短い説明：SPEC/companion.md

#import "common/physics.typ": *
#import "common/physics.typ" as phys

// ── 系列と段階 ─────────────────────────────────────────
#let series-name(kind) = if kind == "reader" { "読み物" } else { "問題集" }

// 段階の名前・色・章の扉の2行（problems.md 2 の表）。段階の名前は原稿に書かず、ここだけに置く（problems.md 10）
#let levels = (
  kihon: (
    name: "基本", color: c.green, fill: c.green-l,
    role: [本編の各節に対応した問題です。],
    guide: [小問ごとに計算の手順を示します。],
  ),
  hyojun: (
    name: "標準", color: c.blue, fill: c.blue-l,
    role: [複数の手法を組み合わせる問題です。],
    guide: [小問ごとに求める量や条件を示します。],
  ),
  hatten: (
    name: "発展", color: c.orange, fill: c.orange-l,
    role: [大学院入試水準の問題です。],
    guide: [座標の選択、近似、場合分けを含みます。],
  ),
  sogo: (
    name: "総合", color: c.purple, fill: c.purple-l,
    role: [巻全体の内容を扱う問題です。],
    guide: [途中の結果を示す設問を含みます。],
  ),
  hint: (
    name: "ヒント", color: c.sub, fill: c.gray-l,
    role: [標準・発展・総合の各問に対応します。],
    guide: [番号は問題と共通です。],
  ),
)
#let level-order = ("kihon", "hyojun", "hatten", "sogo")
#let lvinfo(level) = levels.at(level, default: levels.kihon)

// どの系列の文書か（book が決める）。"main"・"ans"（本編）、"prob"・"prob-ans"（問題集）、"reader"（読み物）
#let comp-kind = state("comp-kind", "main")

// ── 文字に直す・時間を数える ───────────────────────────
// 番号や目安（[5]、[15分]）を、文字列に直す
#let plain(x) = {
  if x == none { "" }
  else if type(x) == str { x }
  else if type(x) == int or type(x) == float { str(x) }
  else if type(x) == content {
    if x.has("text") { x.text }
    else if x.has("children") {
      let p = x.children.map(plain)
      if p.len() == 0 { "" } else { p.join("") }
    }
    else if x.has("body") { plain(x.body) }
    else if x.func() == [ ].func() { " " }
    else { "" }
  }
  else { str(x) }
}

// 「15分」「1時間30分」→ 分の数
#let minutes(t) = {
  let s = plain(t)
  let h = s.match(regex("(\d+)\s*時間"))
  let m = s.match(regex("(\d+)\s*分"))
  (if h != none { int(h.captures.at(0)) * 60 } else { 0 }) + (if m != none { int(m.captures.at(0)) } else { 0 })
}

// 分の数 → 「約2時間20分」
#let fmt-min(m) = {
  if m < 60 { "約" + str(m) + "分" } else {
    let h = calc.quo(m, 60)
    let r = calc.rem(m, 60)
    "約" + str(h) + "時間" + if r > 0 { str(r) + "分" } else { "" }
  }
}

// ── 本編の節の札 ───────────────────────────────────────
// 札は設計図と同じ〔巻-節〕の書き方の文字列で受け取る："1-4, 1-5"。巻だけ（"1"）なら巻全体。
#let fuda-parse(s) = {
  if s == none { return () }
  let out = ()
  for it in str(s).split(regex("[,、]")) {
    let t = it.trim()
    if t == "" { continue }
    let ps = t.split("-")
    out.push((int(ps.at(0).trim()), if ps.len() > 1 { int(ps.at(1).trim()) } else { none }))
  }
  out
}

// 節の番号の並び → 「第4・5節」「第7〜10節」（3つ以上続くときは「〜」でまとめる）
#let sec-runs(ns) = {
  let ns = ns.dedup().sorted()
  let runs = ()
  let a = none
  let b = none
  for n in ns {
    if a == none { a = n; b = n }
    else if n == b + 1 { b = n }
    else { runs.push((a, b)); a = n; b = n }
  }
  if a != none { runs.push((a, b)) }
  let parts = ()
  for (x, y) in runs {
    if y - x >= 2 { parts.push(str(x) + "〜" + str(y)) }
    else if y == x + 1 { parts.push(str(x)); parts.push(str(y)) }
    else { parts.push(str(x)) }
  }
  "第" + parts.join("・") + "節"
}

// "1-4, 1-5" → 「本編 第1巻 第4・5節」。巻が2つ以上なら「、」でつなぐ。巻だけなら「本編 第1巻（全体）」
#let fuda-text(s, prefix: "本編", sep: "") = {
  let items = fuda-parse(s)
  if items.len() == 0 { return "" }
  let vols = ()
  for (v, _) in items { if v not in vols { vols.push(v) } }
  let groups = ()
  for v in vols {
    let ns = items.filter(it => it.at(0) == v and it.at(1) != none).map(it => it.at(1))
    let whole = items.any(it => it.at(0) == v and it.at(1) == none)
    groups.push("第" + str(v) + "巻" + if whole or ns.len() == 0 { "（全体）" } else { sep + sec-runs(ns) })
  }
  prefix + sep + groups.join("、")
}

// 巻の名前を省いた短い形（地図の表・ことばの表で使う）："1-4, 1-5" → 「第4・5節」
#let fuda-short(s) = {
  if type(s) == content { return s }
  let items = fuda-parse(s)
  if items.len() == 0 { return "" }
  let vols = items.map(it => it.at(0)).dedup()
  if vols.len() == 1 {
    let ns = items.filter(it => it.at(1) != none).map(it => it.at(1))
    if ns.len() == 0 { "全体" } else { sec-runs(ns) }
  } else { fuda-text(s, prefix: "") }
}

// 地図の一覧の「本編の節」の欄：その巻の節は番号だけ、前の巻の節は「3-2」の形で（"7-7, 7-8, 2-7" → 「7・8、2-7」）
#let fuda-cell(s) = {
  if type(s) == content { return s }
  let items = fuda-parse(s)
  if items.len() == 0 { return "" }
  let own = calc.max(..items.map(it => it.at(0)))
  let ns = items.filter(it => it.at(0) == own and it.at(1) != none).map(it => it.at(1))
  let head = if ns.len() == 0 { "全体" } else { sec-runs(ns).trim("第").trim("節") }
  (head, ..items.filter(it => it.at(0) != own).map(it => str(it.at(0)) + if it.at(1) != none { "-" + str(it.at(1)) } else { "巻" })).join("、")
}

// 札の箱（見出しの行の右に置く小さな札）
#let fuda-chip(s, size: 8pt, sep: "") = {
  if s == none or str(s).trim() == "" { none } else {
    box(stroke: 0.5pt + c.line, inset: (x: 4pt, y: 2.4pt), radius: 2pt, baseline: 2.4pt, text(size: size, fill: c.sub, fuda-text(s, sep: sep)))
  }
}

// 設計図（SPEC/spine）から、巻の節の題を読む：番号（文字列）→ 題
#let spine-secs(v) = {
  let out = (:)
  for f in ("part1", "part2", "part3", "part4", "part5", "part6", "part7") {
    let cur = none
    for ln in read("/SPEC/spine/" + f + ".md").split("\n") {
      let m = ln.match(regex("^## 第(\d+)巻"))
      if m != none {
        cur = int(m.captures.at(0))
        continue
      }
      if cur == v {
        let r = ln.match(regex("^\|\s*(\d+)\s*\|\s*([^|]+?)\s*\|"))
        if r != none { out.insert(r.captures.at(0), r.captures.at(1)) }
      }
    }
  }
  out
}

// ── ヘッダー・フッター ─────────────────────────────────
#let comp-progress(done, total, color) = {
  for i in range(1, total + 1) {
    box(baseline: -0.6pt, circle(radius: 2.3pt, fill: if i <= done { color } else { white }, stroke: 0.6pt + color))
    h(1.6pt)
  }
}

#let comp-header(left-label) = context {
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

// 問題集：ページと段階の名前。読み物：ページと、章の進み具合の丸
#let comp-footer(kind, left-label, total) = context {
  let p = here().page()
  if p > 1 {
    let marks = query(<chap>).filter(m => m.location().page() <= p)
    let right-part = if marks.len() == 0 { [] } else {
      let m = marks.last().value
      if kind == "reader" {
        if m.kind == "rch" [#comp-progress(m.no, total, c.purple)#h(3pt)第#(m.no)章 / 全#(total)章]
        else if m.kind == "rback" [#comp-progress(total, total, c.purple)#h(3pt)#m.title]
        else []
      } else {
        if m.kind == "level" [#m.title] else []
      }
    }
    set text(size: 8pt, fill: c.sub)
    grid(
      columns: (1fr, auto, 1fr),
      align: (left + horizon, center + horizon, right + horizon),
      left-label,
      if kind == "prob-ans" [解 #counter(page).display()] else [#counter(page).display()],
      right-part,
    )
  }
}

// ── 巻全体の体裁 ───────────────────────────────────────
// kind："prob"（問題集）・"prob-ans"（解答・解説）・"reader"（読み物）。"main"・"ans" は本編の book のまま。
// total：読み物では章の数（フッターの丸の数）
#let book(vol: "", title: "", subtitle: "", part: "", total: 9, kind: "main", body) = {
  if kind in ("main", "ans") {
    phys.book(vol: vol, title: title, subtitle: subtitle, part: part, total: total, kind: kind, body)
  } else {
    let sname = series-name(kind)
    let short = if kind == "reader" [#sname #vol　#title] else [#sname#vol　#title]
    show: phys.book.with(
      vol: sname + (if kind == "reader" { " " } else { "" }) + vol, title: title,
      subtitle: subtitle + if kind == "prob-ans" { "（解答・解説）" } else { "" },
      part: part, total: total, kind: "main",
    )
    set page(
      header: comp-header(if kind == "prob-ans" [解答・解説　#short] else { short }),
      footer: comp-footer(kind, if kind == "prob-ans" [解答・解説] else if kind == "reader" [#sname #vol] else [#sname#vol], total),
    )
    // 「27.8 m/s」のように数のあとに空白と斜線のある単位が続くと、本編の2つの規則（数と単位のあいだ・斜線のところ）が
    // 別々に文字を切り分けるため、斜線のところで改行されてしまう（「27.8 m/」と「s」）。1つの規則でまとめて処理する
    show regex("\d [A-Za-zΩμ]+/[A-Za-z]"): it => it.text.replace(" ", "\u{a0}").replace("/", "/\u{2060}")
    // 「v-t グラフ」「F-t グラフ」は、ハイフンのところで改行しない（ハイフンのあとに改行しない文字 U+2060 を入れる）
    show regex("\b[A-Za-z]-[A-Za-z]\b"): it => it.text.replace("-", "-\u{2060}")
    // 「$v$-$t$ グラフ」も同じ（式と式のあいだにある「-」1字だけに当たる。式の中の引き算は − なので当たらない）
    show regex("^-$"): it => "-\u{2060}"
    // 「標準5」「基本10」は、語と番号のあいだで改行しない（本編の「確認問題」と同じ規則）
    show regex("(基本|標準|発展|総合)\d+"): it => it.text.replace(regex("(.)"), m => m.captures.at(0) + "\u{2060}").trim("\u{2060}", at: end)
    // 問題・解説・ヒントの見出しは、PDF のしおりのためだけに置く（表示は部品の見出しの行が受け持つ）
    show heading.where(level: 2): it => if it.supplement == [問題] { place(hide(it.body)) } else { it }
    // 読み物の区切りの見出し（part）は、本編と同じ形で、色だけ読み物の紫にする
    show heading.where(level: 2): it => if kind == "reader" and it.supplement != [問題] {
      block(above: 1.7em, below: 1em, sticky: true, {
        box(width: 4pt, height: 1.05em, fill: c.purple, baseline: 0.17em)
        h(7pt)
        text(size: 12.5pt, weight: "bold", it.body)
      })
    } else { it }
    comp-kind.update(kind)
    if kind == "reader" { body } else {
      set page(margin: (right: 18mm + 0.4pt))
      // 参照の原稿には設計図の節題を保ち、印刷時は数式と同じ表記にそろえる。
      show "最小二乗法": "最小2乗法"
      show regex("[何数の]%"): it => box(text(cjk-latin-spacing: none, it.text))
      body
    }
  }
}

// ── 段階の札 ───────────────────────────────────────────
#let level-badge(level, id: none, size: 9pt) = {
  let L = lvinfo(level)
  box(fill: L.color, inset: (x: 5.5pt, y: 3pt), radius: 3pt, baseline: 3pt,
    text(size: size, fill: white, weight: "bold")[#(L.name)#if id != none { plain(id) }])
}

#let types-list(types) = if types == none { () } else if type(types) == array { types } else { (types,) }

// 型の札（[作図] など。多段は書かない）
#let type-tags(types) = {
  let ts = types-list(types)
  if ts.len() == 0 { none } else {
    ts.map(t => box(fill: c.gray-l, inset: (x: 3.5pt, y: 2pt), radius: 2pt, baseline: 2pt, text(size: 8pt, fill: c.sub, t))).join(h(3pt))
  }
}

// ── 表紙 ───────────────────────────────────────────────
#let comp-accent(kind) = if kind == "prob-ans" { (c.green, c.green-l) } else if kind == "reader" { (c.purple, c.purple-l) } else { (c.orange, c.orange-l) }

// 段階ごとの問題の数と目安の合計（問題の部品が置いた印から数える。context の中で呼ぶ）
#let stage-stats(kind) = {
  let marks = query(if kind == "prob-ans" { <sol> } else { <prob> })
  level-order.map(l => {
    let ms = marks.filter(m => m.value.level == l)
    (l, ms.len(), ms.map(m => minutes(m.value.at("time", default: none))).sum(default: 0))
  })
}

#let stage-row(kind, stages) = context {
  let st = if stages == auto { stage-stats(kind) } else { stages.map(s => (s.at(0), s.at(1), if type(s.at(2)) == int { s.at(2) } else { minutes(s.at(2)) })) }
  let st = st.filter(s => s.at(1) > 0)
  if st.len() > 0 {
    let n = st.map(s => s.at(1)).sum()
    let m = st.map(s => s.at(2)).sum()
    block(width: 100%, inset: (x: 2pt, y: 2pt), {
      set text(size: 9.5pt)
      grid(
        columns: st.len() + 1, column-gutter: 1fr, row-gutter: 5pt, align: center + horizon,
        ..st.map(s => level-badge(s.at(0), size: 9pt)),
        text(size: 9pt, weight: "bold", fill: c.sub)[合計],
        ..st.map(s => [#s.at(1)問#if s.at(2) > 0 [\ #text(size: 8.5pt, fill: c.sub, fmt-min(s.at(2)))]]),
        [#(n)問#if m > 0 [\ #text(size: 8.5pt, fill: c.sub, fmt-min(m))]],
      )
    })
  }
}

// kind："prob"・"prob-ans"・"reader"。"main"・"ans" は本編の cover のまま。
// stages：問題集の表紙に出す段階ごとの数と目安。auto なら問題の部品から数える。none なら出さない
#let cover(vol: "", title: "", subtitle: "", part: "", kind: "main", outcomes: (), info: (), stages: auto) = {
  if kind in ("main", "ans") {
    phys.cover(vol: vol, title: title, subtitle: subtitle, part: part, kind: kind, outcomes: outcomes, info: info)
  } else {
    set par(first-line-indent: 0em, justify: false)
    if kind == "prob-ans" { chapter-start(kind: "solutions", title: [解答・解説]) }
    let (accent, light) = comp-accent(kind)
    let sname = series-name(kind)
    v(6mm)
    grid(
      columns: (1fr, auto),
      align: horizon,
      text(size: 9pt, fill: c.sub, weight: "bold")[物理学全巻シリーズ],
      box(fill: accent, inset: (x: 9pt, y: 5pt), radius: 3pt, text(size: 9.5pt, fill: white, weight: "bold", if kind == "prob-ans" [解答・解説] else { sname })),
    )
    v(6mm)
    line(length: 100%, stroke: 2.5pt + accent)
    v(if kind == "prob" { 7mm } else { 12mm })
    text(size: 11pt, fill: c.sub, weight: "bold", part)
    v(5mm)
    [#text(size: 18pt, weight: "bold", fill: accent, sname)#h(8pt)#text(size: 30pt, weight: "bold", fill: accent, vol)]
    v(3mm)
    text(size: 27pt, weight: "bold", title)
    v(4mm)
    text(size: 14.5pt, weight: "bold", fill: c.sub, subtitle)
    v(if kind == "prob" { 6mm } else { 14mm })
    if outcomes.len() > 0 {
      block(width: 100%, fill: light, radius: 4pt, inset: (x: 14pt, y: 12pt), {
        text(size: 9.5pt, weight: "bold", fill: accent, if kind == "prob-ans" [解説の構成] else [対象範囲])
        v(6pt)
        for it in outcomes {
          grid(columns: (14pt, 1fr), pad(top: 4.5pt, circle(radius: 3pt, fill: accent)), it)
          v(3pt)
        }
      })
    }
    if kind == "prob" and stages != none {
      v(5mm)
      stage-row(kind, stages)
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
}

// ── 問題集：段階の章の扉 ───────────────────────────────
// level："kihon"・"hyojun"・"hatten"・"sogo"・"hint"（ヒントの章）。lead を渡すと、扉の2行をその文に替える
#let level-start(level, lead: none) = context {
  let kind = comp-kind.get()
  let L = lvinfo(level)
  let t = if level == "hint" [ヒント] else if kind == "prob-ans" [#(L.name)の解説] else [#(L.name)の問題]
  chapter-start(kind: "level", no: level, title: t)
  let m = book-meta.get()
  text(size: 8pt, fill: c.sub)[#m.part　›　#m.vol　#m.title　›　#t]
  v(6pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 12pt,
    align: horizon,
    box(fill: L.color, inset: (x: 10pt, y: 9pt), radius: 4pt, text(fill: white, weight: "bold", size: 11pt, L.name)),
    text(size: 20pt, weight: "bold", t),
  )
  v(2pt)
  line(length: 100%, stroke: 1.5pt + L.color)
  block(above: 0.9em, below: 1.6em, {
    set par(first-line-indent: 0em, spacing: 0.55em)
    set text(size: 10pt, fill: c.sub)
    if lead != none { lead } else {
      L.role
      parbreak()
      L.guide
    }
  })
}

// 小問（「(1)　…」で始まるセル）の2行目以降を、番号のあとの文字の位置にそろえる（本編の exercise と同じしくみ）
#let hang-cells(body) = {
  // 小問のあいだ（原稿では row-gutter: 6pt）は、行のあいだより広く組みなおす（本編の exercise と同じ）
  show grid: it => if it.columns == (1fr,) and it.row-gutter == (6pt,) {
    grid(columns: (1fr,), row-gutter: 12.5pt, ..it.children)
  } else { it }
  show grid.cell: it => {
    let b = it.body
    let first = if b.func() == [].func() { b.children.at(0, default: none) } else { b }
    if first != none and first.func() == text and first.text.starts-with(regex("^\(\d+\)(　|$)")) {
      context {
        let ind = measure[(1)　].width
        let kids = if b.func() == [].func() { b.children } else { (b,) }
        let blocky(ch) = (ch.func() == math.equation and ch.block) or ch.func() in (list, enum, list.item, enum.item, block, grid, table, figure, align, pad, stack)
        // 小問の中の空行（段落の切れ目）も、そこから先を新しい段落にする（par に入れたままだと、切れ目が消えて続いてしまう）
        while kids.len() > 1 and kids.last().func() in (parbreak, [ ].func()) { kids = kids.slice(0, -1) }
        let k = kids.position(ch => blocky(ch) or ch.func() == parbreak)
        if k == none {
          par(hanging-indent: ind, b)
        } else {
          par(hanging-indent: ind, kids.slice(0, k).join())
          pad(left: ind, kids.slice(k).join())
        }
      }
    } else { it }
  }
  body
}

// ── 問題集：問題 ───────────────────────────────────────
// 見出しの行：段階の札・題、右に目安・型・本編の札。題が長くて1行に収まらないときは、
// 右の列を題の下の行（右寄せ）へ回し、題を広い幅で組む（display を渡したときは、渡した改行のまま3列で組む）
#let head-row(level, id, shown, rcol, forced) = layout(size => {
  let target = if comp-kind.get() == "prob" { <sol> } else { <prob> }
  let matches = query(target).filter(x => x.value.level == level and x.value.id == plain(id))
  let tag = level-badge(level, id: id, size: 10pt)
  let badge = if matches.len() == 1 { link(matches.first().location(), tag) } else { tag }
  let ttl = { set par(justify: false, leading: 0.7em); text(size: 11.5pt, weight: "bold", shown) }
  let right2 = if rcol.len() > 0 { stack(dir: ttb, spacing: 4pt, ..rcol.map(x => align(right, x))) }
  let wide = measure(badge).width + measure(text(size: 11.5pt, weight: "bold", shown)).width + (if right2 != none { measure(right2).width } else { 0pt }) + 18pt
  if forced or wide <= size.width {
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 9pt,
      align: (left + horizon, left + horizon, right + horizon),
      badge, ttl, right2,
    )
  } else {
    grid(columns: (auto, 1fr), column-gutter: 9pt, align: (left + horizon, left + horizon), badge, ttl)
    if rcol.len() > 0 {
      v(3pt)
      align(right, rcol.join(h(6pt)))
    }
  }
})

// id：番号（[5]）。level：段階。title：題。fuda：本編の節の札（"1-2, 1-3"）。time：目安（[25分]）。types：型の並び（([作図],)）。
// secs：地図の「節と問題の表」に載せる、実際に使う節（札より多いとき。省けば fuda と同じ）
// display：見出しの行に出す題（改行の位置を決めたいとき。`\` で改行してよい）。しおり・地図の表は title のまま
// newpage：true なら新しいページから始める（総合の問題など。ふだんは false）
// 囲みにせず、ページをまたいでよい。見出しの行は次の行と同じページに置く
#let problem(id, level: "kihon", title: [], fuda: none, time: none, types: (), secs: none, display: none, newpage: false, body) = {
  let L = lvinfo(level)
  if newpage { pagebreak(weak: true) }
  block(width: 100%, breakable: true, above: 1.9em, below: 1.6em, {
    set par(first-line-indent: 0em, spacing: 1.15em)
    block(sticky: true, below: 0.9em, {
      [#metadata((level: level, id: plain(id), title: title, fuda: fuda, secs: secs, types: types-list(types), time: time))<prob>]
      heading(level: 2, supplement: [問題], outlined: true, bookmarked: true)[#(L.name)#plain(id)　#title]
      let top = ()
      let tt = type-tags(types)
      if tt != none { top.push(tt) }
      if time != none { top.push(text(size: 8.5pt, fill: c.sub)[目安 #time]) }
      let rcol = ()
      if top.len() > 0 { rcol.push(top.join(h(5pt))) }
      let fc = fuda-chip(fuda)
      if fc != none { rcol.push(fc) }
      head-row(level, id, if display != none { display } else { title }, rcol, display != none)
      v(5pt, weak: true)
      line(length: 100%, stroke: 0.7pt + L.color)
    })
    hang-cells(body)
  })
}

// ── 問題集：ヒント ─────────────────────────────────────
// 番号の札から、その問題へ飛べる
#let hint(id, level: "hyojun", body) = block(width: 100%, breakable: false, above: 1em, below: 1em, {
  set par(first-line-indent: 0em, spacing: 0.7em)
  let badge = level-badge(level, id: id, size: 8.5pt)
  grid(
    columns: (46pt, 1fr),
    column-gutter: 6pt,
    align: (left + top, left + top),
    context {
      let m = query(<prob>).filter(x => x.value.level == level and x.value.id == plain(id))
      if m.len() > 0 { link(m.first().location(), badge) } else { badge }
    },
    body,
  )
})

// ── 問題集：解説 ───────────────────────────────────────
// aim：ねらい（1行）。fuda：本編の参照先の節（問題の札と同じ）。back：本編の参照先の道具の名前（[第6節の部分積分]）
// display：見出しの行に出す題（problem と同じ）
// 中身は plan → solve → verify → pitfall → further の順。ページをまたいでよい
#let solution(id, level: "kihon", title: [], aim: none, fuda: none, back: none, display: none, newpage: false, body) = {
  let L = lvinfo(level)
  if newpage { pagebreak(weak: true) }
  block(width: 100%, breakable: true, above: 2.1em, below: 1.8em, {
    set par(first-line-indent: 0em, spacing: 1.1em)
    block(sticky: true, below: 0.75em, {
      [#metadata((level: level, id: plain(id), title: title, fuda: fuda))<sol>]
      heading(level: 2, supplement: [問題], outlined: true, bookmarked: true)[#(L.name)#plain(id)　#title]
      head-row(level, id, if display != none { display } else { title }, (text(size: 8.5pt, fill: c.sub)[解答・解説],), display != none)
      v(5pt, weak: true)
      line(length: 100%, stroke: 0.7pt + L.color)
    })
    if aim != none or fuda != none or back != none {
      let rows = ()
      if aim != none { rows += (text(size: 9pt, weight: "bold", fill: c.sub)[ねらい], aim) }
      if fuda != none or back != none {
        rows += (text(size: 9pt, weight: "bold", fill: c.sub)[対応箇所], [#if fuda != none { fuda-text(fuda) }#if fuda != none and back != none [　]#if back != none { back }])
      }
      block(sticky: true, width: 100%, fill: c.gray-l, radius: 4pt, inset: (x: 11pt, y: 8pt), above: 0.75em, below: 1.1em, breakable: false, {
        set par(justify: false, leading: 0.8em)
        set text(size: 9.5pt)
        grid(columns: (auto, 1fr), column-gutter: 10pt, row-gutter: 0.65em, align: (left + top, left + top), ..rows)
      })
    }
    hang-cells(body)
  })
}

// 1 方針（2〜5行）
#let plan(body) = tagbox(tag: [方針], color: c.blue, fill: c.blue-l, body)

// 2 解き方（ページをまたいでよい。小問は本編の解答と同じく `#strong[(1)]　…` で始める）
#let solve(body) = block(width: 100%, breakable: true, above: 1.35em, below: 1.35em, {
  set par(first-line-indent: 0em, spacing: 1.45em)
  block(sticky: true, below: 0.9em, {
    box(width: 3pt, height: 0.95em, fill: c.ink, baseline: 0.14em)
    h(6pt)
    text(size: 10pt, weight: "bold")[解き方]
  })
  // 小問の「(2)」「(3)」…の前は広くあけて、切れ目が目で追えるようにする（本編の answer と同じ）
  show strong: it => {
    if it.body.func() == text and it.body.text.match(regex("^\([2-9]\)$")) != none { v(1.8em, weak: true) }
    it
  }
  body
})

// 小問の答え（解き方の中で、小問の終わりに1つずつ置く。値・式・ひとことの結論だけを書く）。
// どこまで終わったかが目で追えるように、左に細い線を引いた1行にする
#let kotae(body) = block(
  width: 100%, breakable: false, above: 1.05em, below: 1.05em,
  stroke: (left: 2pt + c.ink), inset: (left: 8pt, y: 2.5pt),
  {
    set par(first-line-indent: 0em, spacing: 0.7em, justify: false, hanging-indent: 2.6em)
    text(size: 9pt, weight: "bold", fill: c.sub)[答え]
    h(0.8em)
    body
  },
)

// 3 確かめ：単位・極限・数値（使うものだけ渡す）。合わないものの代わりに other（見出しは other-label）
// 見出しは段落の頭に置き、中身は囲みの幅いっぱいに組む（2列にすると中身の幅がせまくなり、字間が広がりやすい）
#let verify(unit: none, limit: none, number: none, other: none, other-label: [別の確かめ], ..rest) = {
  let items = ()
  for (lab, val) in (([単位], unit), ([極限], limit), ([数値], number), (other-label, other)) {
    if val != none { items.push((lab, val)) }
  }
  tagbox(tag: [確かめ], color: c.green, fill: c.green-l, {
    for (lab, val) in items {
      block(above: 1.2em, below: 1.2em, [#text(size: 9pt, weight: "bold", fill: c.green, lab)#h(0.7em)#val])
    }
    for b in rest.pos() {
      parbreak()
      b
    }
  })
}

// 4 よくある誤り（誤りの形 → なぜ誤りか → どう気づけるか、を1〜3個）
#let pitfall(body) = tagbox(tag: [よくある誤り], color: c.red, fill: c.red-l, body)

// よくある誤りの1項目（使わなくてもよい）。誤りの形・なぜ誤りか・どう気づけるかを、決まった形で並べる
#let slip(form, why, notice) = block(width: 100%, above: 0.85em, below: 0.85em, {
  set par(first-line-indent: 0em, spacing: 0.5em, leading: 0.85em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 7pt,
    row-gutter: 0.5em,
    align: (left + top, left + top),
    pad(top: 1.6pt, text(size: 8.5pt, weight: "bold", fill: c.red)[誤り]), strong(form),
    pad(top: 1.6pt, text(size: 8.5pt, weight: "bold", fill: c.sub)[なぜ]), why,
    pad(top: 1.6pt, text(size: 8.5pt, weight: "bold", fill: c.sub)[気づく]), notice,
  )
})

// 5 もう一歩（1〜3行。先の巻の名前は、ここでだけ「第N巻 第M節「題」」の形で出してよい）
#let further(body) = context { let l = fit-state.get(); block(
  width: 100%, breakable: false, radius: 4pt,
  stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"),
  inset: (x: 12pt, y: 9pt * fy(l)), above: 1.25em * fk(l), below: 1.25em * fk(l),
  {
    set par(first-line-indent: 0em, spacing: 1em)
    text(size: 9.5pt, weight: "bold", fill: c.purple)[もう一歩]
    parbreak()
    body
  },
) }

// ── 問題集：地図のページの部品 ─────────────────────────
// 段階の表（段階・役割・問題の数・目安の合計）。数と時間は問題の部品から数える
#let stage-table() = context {
  let st = stage-stats(comp-kind.get())
  table(
    columns: (auto, 1fr, auto, auto),
    stroke: none,
    inset: (x: 6pt, y: 5pt),
    align: (left + horizon, left + horizon, right + horizon, right + horizon),
    fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
    ..st.map(s => (
      level-badge(s.at(0), size: 9pt),
      text(size: 9pt, (lvinfo(s.at(0)).role)),
      text(size: 9pt)[#s.at(1)問],
      text(size: 9pt, fill: c.sub, fmt-min(s.at(2))),
    )).flatten(),
  )
}

// 問題の一覧（番号・題・本編の節・型・目安）。段階ごとに、段階の役割・問題の数・目安の合計の行を頭に置く
// （stages: false で段階の行を省く）。番号と題から、その問題へ飛べる
#let prob-index(stages: true) = context {
  let marks = query(<prob>)
  let rows = ()
  for l in level-order {
    let ms = marks.filter(m => m.value.level == l)
    if ms.len() == 0 { continue }
    if stages {
      let L = lvinfo(l)
      let tot = ms.map(m => minutes(m.value.time)).sum(default: 0)
      rows.push(table.cell(colspan: 5, fill: L.fill, inset: (x: 6pt, y: 5pt), {
        set par(justify: false)
        grid(columns: (auto, 1fr, auto), column-gutter: 8pt, align: (left + horizon, left + horizon, right + horizon),
          level-badge(l, size: 8.5pt), text(size: 8.5pt, L.role), text(size: 8.5pt, fill: c.sub)[#ms.len()問　#fmt-min(tot)])
      }))
    }
    for m in ms {
      let v = m.value
      rows += (
        link(m.location(), level-badge(v.level, id: v.id, size: 7.5pt)),
        link(m.location(), text(size: 8.5pt, fill: c.ink, v.title)),
        text(size: 8pt, fill: c.sub, fuda-cell(v.fuda)),
        text(size: 8pt, fill: c.sub, if v.types.len() > 0 { v.types.join([・]) } else { [] }),
        text(size: 8pt, fill: c.sub, if v.time != none { v.time } else { [] }),
      )
    }
  }
  table(
    columns: (auto, 1fr, auto, auto, auto),
    stroke: (x, y) => if y > 0 { (top: 0.4pt + c.line) } else { none },
    inset: (x: 3.5pt, y: 3.4pt),
    align: (left + horizon, left + horizon, center + horizon, left + horizon, right + horizon),
    table.header(..([番号], [題], [本編の節], [型], [目安]).map(h => text(size: 8pt, weight: "bold", fill: c.sub, h))),
    ..rows,
  )
}

// 抜粋した問題。items は "kihon 1-5"・"hyojun 7" の形（段階と番号。範囲は「-」）。
// 問題の数・目安の合計・全体の目安は、問題の部品から数える。番号の札から、その問題へ飛べる
#let short-path(..items) = context {
  let marks = query(<prob>)
  let picks = ()
  for it in items.pos() {
    let ps = it.split(" ")
    let l = ps.at(0)
    let rng = ps.at(1).split("-").map(x => int(x.trim()))
    let (a, b) = if rng.len() > 1 { (rng.at(0), rng.at(1)) } else { (rng.at(0), rng.at(0)) }
    for k in range(a, b + 1) {
      let m = marks.filter(x => x.value.level == l and x.value.id == str(k))
      if m.len() > 0 { picks.push(m.first()) }
    }
  }
  let all-min = marks.map(m => minutes(m.value.time)).sum(default: 0)
  let pick-min = picks.map(m => minutes(m.value.time)).sum(default: 0)
  [全#(marks.len())問の目安は計#fmt-min(all-min)です。以下の#(picks.len())問の目安は計#fmt-min(pick-min)です。]
  block(above: 0.7em, below: 1em, {
    set par(first-line-indent: 0em)
    picks.map(m => link(m.location(), level-badge(m.value.level, id: m.value.id, size: 8.5pt))).join(h(4pt))
  })
}

// 節と問題の表（節ごとに練習したいとき）。問題の secs（なければ fuda）から作る。vol：本編の巻の番号
#let sec-index(vol: 1) = context {
  let marks = query(<prob>)
  let titles = spine-secs(vol)
  let nsec = titles.len()
  table(
    columns: (auto, auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3.6pt),
    align: (left + horizon, left + horizon, left + horizon),
    fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
    ..range(1, nsec + 1).map(n => {
      let hits = marks.filter(m => {
        let s = if m.value.secs != none { m.value.secs } else { m.value.fuda }
        fuda-parse(s).any(it => it.at(0) == vol and (it.at(1) == n or it.at(1) == none))
      })
      (
        text(size: 8.5pt, weight: "bold", fill: c.blue)[第#(n)節],
        text(size: 8pt, fill: c.sub, titles.at(str(n), default: "")),
        { set par(leading: 0.55em, justify: false); hits.map(m => link(m.location(), level-badge(m.value.level, id: m.value.id, size: 7pt))).join(h(2pt)) },
      )
    }).flatten(),
  )
}

// ── 読み物：章の扉と章の部品 ───────────────────────────
// 章の扉：章の番号の箱・題・この章の問い・本編の節の札（secs："1-2, 1-3, 1-4" → 本編 第1巻 第2〜4節）
#let reader-chapter(no: 1, title: [], question: none, secs: none) = {
  chapter-start(kind: "rch", no: no, title: [第#(no)章　#title])
  context {
    let m = book-meta.get()
    text(size: 8pt, fill: c.sub)[#m.part　›　#m.vol　#m.title　›　第#(no)章]
  }
  v(6pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 12pt,
    align: horizon,
    box(fill: c.purple, inset: (x: 10pt, y: 9pt), radius: 4pt, text(fill: white, weight: "bold", size: 11pt)[第#(no)章]),
    { set par(first-line-indent: 0em, justify: false); text(size: 20pt, weight: "bold", title) },
  )
  v(2pt)
  line(length: 100%, stroke: 1.5pt + c.purple)
  if question != none or secs != none {
    block(width: 100%, above: 0.9em, below: 1.6em, fill: c.purple-l, radius: 4pt, inset: (x: 12pt, y: 9pt), breakable: false, {
      set par(first-line-indent: 0em, justify: false, leading: 0.8em)
      grid(
        columns: (1fr, auto),
        column-gutter: 10pt,
        align: (left + top, right + top),
        {
          text(size: 9pt, weight: "bold", fill: c.purple)[この章の問い]
          v(3pt)
          text(size: 11.5pt, weight: "bold", question)
        },
        fuda-chip(secs, sep: " "),
      )
    })
  }
}

// 「つまり」の囲み（要点の言い切り。1つの区切りに1回まで）。見出し「つまり」は部品が出す
#let gist(body) = context { let l = fit-state.get(); block(
  width: 100%, breakable: false,
  stroke: (left: 3pt + c.purple),
  inset: (left: 11pt, right: 6pt, y: 5pt * fy(l)), above: 1.2em * fk(l), below: 1.2em * fk(l),
  {
    set par(first-line-indent: 0em, spacing: 0.75em, leading: 0.9em)
    grid(
      columns: (auto, 1fr),
      column-gutter: 9pt,
      align: (left + top, left + top),
      pad(top: 1pt, text(size: 9.5pt, weight: "bold", fill: c.purple)[つまり]),
      strong(body),
    )
  },
) }

// ひとことで言うと（章の終わり。章の問いへの答えを1〜2文で）
#let in-short(body) = context { let l = fit-state.get(); block(
  width: 100%, fill: c.green-l, stroke: 1pt + c.green, radius: 4pt,
  inset: (x: 12pt, y: 10pt * fy(l)), above: 1.4em * fk(l), below: 1.2em * fk(l), breakable: false,
  {
    set par(first-line-indent: 0em, spacing: 0.95em)
    text(size: 9.5pt, weight: "bold", fill: c.green)[ひとことで言うと]
    parbreak()
    strong(body)
  },
) }

// 本編では（章の終わり。あたる節の題と、そこにある正確な形・導き方を、節ごとに1行）
#let in-main(secs: none, body) = tagbox(
  tag: [本編では#if secs != none [#h(8pt)#text(weight: "regular", size: 8.5pt, fill: c.sub, fuda-text(secs, sep: " "))]],
  color: c.sub, fill: c.gray-l, body,
)

// ── 読み物：はじめに・おわりに・この巻のことば ─────────
#let reader-title(title, kind: "rfront") = {
  chapter-start(kind: kind, title: title)
  block(below: 1.3em, {
    set par(first-line-indent: 0em)
    text(size: 20pt, weight: "bold", title)
    v(2pt)
    line(length: 100%, stroke: 1.5pt + c.purple)
  })
}

#let dot-list(items, color) = block(above: 0.8em, below: 1em, {
  set par(first-line-indent: 0em)
  for it in items {
    grid(columns: (14pt, 1fr), pad(top: 4.5pt, circle(radius: 3pt, fill: color)), it)
    v(3pt)
  }
})

#let opening(outcomes: (), story: none, refs: none, map: none, ..body) = {
  reader-title([はじめに])
  if outcomes.len() > 0 {
    part[対象範囲]
    dot-list(outcomes, c.purple)
  }
  if story != none {
    part[前提と背景]
    story
  }
  if refs != none { part[対応巻]; refs }
  if map != none or body.pos().len() > 0 {
    part[この巻の見取り図]
    for b in body.pos() { b }
    if map != none { map }
  }
}

#let closing(map: none, next: none, refs: none, ..body) = {
  reader-title([おわりに], kind: "rback")
  if map != none or body.pos().len() > 0 {
    part[各章の要点]
    for b in body.pos() { b }
    if map != none { map }
  }
  if next != none {
    part[次の巻へ]
    next
  }
  if refs != none { part[対応巻]; refs }
}

// この巻のことば。行は (ことば, ひとことの意味, 本編の節 "1-2")。本編の glossary と同じ形
#let words(lead: none, ..rows) = {
  reader-title([この巻のことば], kind: "rback")
  if lead != none {
    block(below: 1em, { set par(first-line-indent: 0em); text(size: 10pt, fill: c.sub, lead) })
  }
  // 1ページに収める（decisions.md）ため、本編の glossary より少し詰める（字は 9.5pt、行のあき 3.9pt）
  set par(leading: 0.7em)
  table(
    columns: (27%, 1fr, auto),
    inset: (x: 6pt, y: 3.9pt),
    stroke: (x, y) => (bottom: 0.5pt + c.line),
    table.header(
      text(size: 8.5pt, weight: "bold", fill: c.sub)[ことば],
      text(size: 8.5pt, weight: "bold", fill: c.sub)[意味],
      text(size: 8.5pt, weight: "bold", fill: c.sub)[本編の節],
    ),
    ..rows.pos().map(r => (text(size: 9.5pt, r.at(0)), text(size: 9.5pt, r.at(1)), text(size: 8.5pt, fill: c.sub, fuda-short(r.at(2))))).flatten(),
  )
}
