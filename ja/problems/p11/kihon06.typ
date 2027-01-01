#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.4・図7.2 は正弦波の定在波で、エネルギーが節と腹を行き来することを見る。ここは三角の山どうしのすれちがいで、弦がまっすぐになった一瞬の点の速度を求め、エネルギーのありかと、山がまた現れる理由を説明する。

// 図1：出会う前。上向きの山は右へ、上下逆の山は左へ進む
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 1.1
  let h = 0.85
  line((-5, 0), (5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-4.8, 0), (-2.4 - b, 0), (-2.4, h), (-2.4 + b, 0), (2.4 - b, 0), (2.4, -h), (2.4 + b, 0), (4.8, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  arr((-1.5, 0.6), (-0.6, 0.6), color: c.orange, w: 1pt)
  content((-1.05, 0.74), anchor: "south", lab(size: 8pt, fill: c.orange)[速さ $v$])
  arr((1.5, -0.6), (0.6, -0.6), color: c.orange, w: 1pt)
  content((1.05, -0.76), anchor: "north", lab(size: 8pt, fill: c.orange)[速さ $v$])
  line((-2.4, 0.04), (-2.4, h - 0.06), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.25))
  content((-2.48, 0.32), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  line((-2.4 - b, -0.22), (-2.4, -0.22), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.25))
  content((-2.4 - b / 2, -0.28), anchor: "north", lab(size: 8pt, fill: c.sub)[$b$])
})

#problem([6], level: "kihon", title: [弦がまっすぐになった一瞬], fuda: "11-3, 11-7", time: [15分], types: ([説明],))[
  張力 $S$、線密度 $rho$ の長い弦を、高さ $h$、底の半幅 $b$ の三角の山が、右へ進んでいます。向こうからは、同じ形で上下を逆にした山が、左へ進んできます（図1）。波の速さは $v = sqrt(S \/ rho)$ です。2つの山の中心がちょうど $x = 0$ で重なった瞬間を時刻0とします。このとき、弦はまっすぐになります。

  #zu([1], fig-k06, [出会う前の2つの山。右へ進む上向きの山と、左へ進む上下逆の山。どちらも高さ（深さ）$h$、底の半幅 $b$。])

  弦の傾きは小さく、山の角は少し丸めてあると考えます。弦のエネルギーは、長さ1あたり
  $ e = 1 / 2 rho ((partial u) / (partial t))^2 + 1 / 2 S ((partial u) / (partial x))^2 $
  です（1つ目の項が運動エネルギー、2つ目の項がポテンシャルエネルギー）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻0の弦の点の速度を、$-b < x < 0$ と $0 < x < b$ に分けて求めなさい。1つの山だけのときの点の速度と比べて、何倍ですか。],
    [(2)　出会う前の弦のエネルギーと、時刻0の弦のエネルギーを、それぞれ計算して比べなさい。そのうえで、弦がまっすぐになったのに、そのあとまた2つの山が現れる理由を説明しなさい。],
    [(3)　もし、左へ進む山も上向き（上下を逆にしない、同じ形）だったら、時刻0の弦の形と、点の速度はどうなりますか。エネルギーについても、(2) と同じことを確かめなさい。],
  )
]
