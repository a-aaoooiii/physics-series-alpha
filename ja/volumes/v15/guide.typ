#import "/template/physics.typ": *

#chapter(kind: "front", title: [目次], lead: [節名は本文へのリンクです。])
#metadata("contents")<home>
#set par(first-line-indent: 0em)

#context {
  let marks = query(<chap>)
  let jump(m, title) = link(m.location(), grid(columns: (1fr, auto), title, text(fill: c.blue, weight: "bold")[#m.location().page()]))
  let items = marks.filter(m => m.value.kind == "sec")
  let start = marks.find(m => m.value.kind == "ans")
  let row(m) = {
    let a = m.value
    let t = a.title
    grid(columns: (46pt, 1fr), text(fill: c.sub)[第#(a.no)#sym.wj;節], jump(m, t))
  }
  set text(size: 10pt)
  let extra = marks.filter(m => m.value.kind in ("front", "back", "review") and m.location().page() > 2)
  let shortcuts = extra.map(m => jump(m, m.value.title))
  grid(columns: (1fr, 1fr), column-gutter: 28pt, row-gutter: 11pt,
    ..shortcuts, jump(start, [解答編]))
  v(10pt)
  line(length: 100%, stroke: 0.6pt + c.line)
  v(6pt)
  grid(columns: 1, row-gutter: 10pt, ..items.map(row))
}
#study-ref("read-1")[解説例「回る場 $bold(A) = (-y, x, 0)$ の流線」]
