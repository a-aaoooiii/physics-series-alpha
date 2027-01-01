#import "/template/common/physics.typ": *

// English headings and panels share the textbook typography and fit settings.
#let series-name = pick("物理学全巻シリーズ", "Physics Series")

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

#let cover(vol: "", title: "", subtitle: "", part: "", kind: "main", outcomes: (), info: ()) = {
  set par(first-line-indent: 0em, justify: false)
  if kind == "ans" { chapter-start(kind: "solutions", title: [Solutions]) }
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
      text(size: 9.5pt, weight: "bold", fill: accent, if kind == "ans" { pick([この別冊の使い方], [Solutions]) } else {
        pick([この巻を終えると、できるようになること], [Contents])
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

#let prereq(body) = block(above: 0.7em, below: 1.1em, {
  set par(first-line-indent: 0em)
  text(size: 9pt, fill: c.sub, pick([前提：#body], [#strong[Prerequisites:] #body]))
})

#let recall(src: none, body) = tagbox(
  tag: if src == none { pick([思い出そう], [Background]) } else {
    pick([思い出そう　#text(weight: "regular", size: 8.5pt, fill: c.sub)[（#src）]], [Background #h(0.3em) #text(weight: "regular", size: 8.5pt, fill: c.sub)[(#src)]])
  },
  color: c.sub, fill: c.gray-l, body,
)
#let stuck(body) = tagbox(tag: pick([手が止まりやすいところ], [Notes]), color: c.orange, fill: c.orange-l, body)

#let deepdive(body) = context { let lv = fit-state.get(); block(
  width: 100%, breakable: false, radius: 4pt,
  stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"),
  inset: (x: 12pt, y: 9pt * fy(lv)), above: 1.25em * fk(lv), below: 1.25em * fk(lv),
  {
    set par(first-line-indent: 0em, spacing: 1em)
    text(size: 9.5pt, weight: "bold", fill: c.purple, pick([深追い注意], [Related topics]))
    parbreak()
    body
  },
) }

#let goals(time: none, ..items) = block(width: 100%, stroke: 1pt + c.blue, radius: 4pt, clip: true, above: 1.1em, below: 0.9em, breakable: false, {
  block(width: 100%, fill: c.blue, inset: (x: 12pt, y: 6pt), above: 0pt, below: 0pt, {
    set text(fill: white, size: 9.5pt, weight: "bold")
    pick([この節でできるようになること], [Section contents])
    if not is-en and time != none {
      h(1fr)
      text(weight: "regular", [目安 #time])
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
      if is-en { [•] } else { pad(top: 3pt, box(width: 9pt, height: 9pt, stroke: 0.8pt + c.ink)) },
      {
        set par(justify: false)
        // 戻り先の「ステップ2」「定理」などは、語の途中で行を分けない
        show regex("ステップ\d*|定理|定義|例題\d*"): box
        if is-en {
          // 英語は長いので、戻る場所はいつも次の行に置く
          set par(leading: 0.6em)
          [#it.at(0) \ #text(size: 8.5pt, fill: c.sub)[#it.at(1)]]
        } else {
          [#it.at(0)#h(0.7em)#text(size: 8.5pt, fill: c.sub)[→#sym.wj#it.at(1)]]
        }
      },
    )
    v(4pt)
  }
}) }

#let nextsec(title, body) = context { let lv = fit-state.get(); block(width: 100%, stroke: 1pt + c.blue, radius: 4pt, inset: (x: 12pt, y: 10pt * fy(lv)), above: 1.3em * fk(lv), below: 1.3em * fk(lv), breakable: false, {
  set par(first-line-indent: 0em, spacing: 1em)
  text(size: 9.5pt, weight: "bold", fill: c.blue, pick([次へ　#title], [Related: #title]))
  parbreak()
  body
}) }

#let sec-table(..rows) = table(
  columns: (auto, 1fr, auto),
  align: (left, left, right),
  stroke: none,
  inset: (x: 6pt, y: pick(4.5pt, 5.5pt)),
  fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
  ..rows.pos().map(r => (
    sec-link(r.at(0), text(weight: "bold", fill: c.blue, pick([第#(r.at(0))節], [Section #r.at(0)]))),
    [#sec-link(r.at(0), text(weight: "bold", fill: c.ink, r.at(1)))\ #text(size: 9pt, fill: c.sub, r.at(2))],
    text(size: 9pt, fill: c.sub, if is-en { [] } else { r.at(3) }),
  )).flatten(),
)

#let test-note(time: none, body) = block(width: 100%, fill: c.gray-l, radius: 4pt, inset: (x: 12pt, y: 10pt), above: 1em, below: 1.2em, breakable: false, {
  set par(first-line-indent: 0em, spacing: pick(0.75em, 1em))
  if not is-en and time != none {
    text(size: 9.5pt, weight: "bold", fill: c.sub, [目安 #time])
    parbreak()
  }
  body
})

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
        text(size: 9pt, weight: "bold", fill: c.sub, pick([この問題で確かめたかったこと], [Topic]))
        parbreak()
        aim
      }
      if aim != none and back != none { v(4pt) }
      if back != none {
        text(size: 9pt, weight: "bold", fill: c.sub, pick([できなかったときに戻る場所], [Related sections]))
        parbreak()
        back
      }
    })
  }
}) }
