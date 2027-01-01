#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題9.1（棒の慣性モーメント）・10.2 と到達テスト8(2)（回りながら飛ぶ棒のエネルギー）は、与えられた回り方の量を計算する。ここは、一瞬の大きな力で「進む」から「回る」に変わる場面で、保存される量とその基準の点を自分で選び、引っかける場所で何が変わるかを調べ、最後に「回る」から「飛びながら回る」へつなぐ。

// 図1：棒とくぎを真上から見た図
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 座標軸
  line((-3.1, 0), (3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-1.1, -1.5), (-1.1, 1.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-1.1, 1.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // くぎ
  circle((-1.1, 0), radius: 0.09, fill: c.red, stroke: none)
  content((-1.22, 0.12), anchor: "south-east", lab(fill: c.red)[くぎ])
  // 棒（引っかかる前）
  rect((-2.2, -0.96), (2.2, -0.84), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  circle((0, -0.9), radius: 0.06, fill: c.ink, stroke: none)
  content((0.08, -1.0), anchor: "north-west", lab(size: 8pt)[中心])
  // 速度
  for x in (-1.7, 0, 1.7) {
    line((x, -0.8), (x, -0.2), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  }
  content((1.82, -0.48), anchor: "west", lab(fill: c.blue)[速さ $v$])
  // d
  line((0, 0.08), (0, 0.62), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-1.1, 0.5), (0, 0.5), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.55, 0.58), anchor: "south", lab(size: 8pt, fill: c.sub)[$d$])
  // 長さ
  line((-2.2, -1.62), (2.2, -1.62), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((0.75, -1.7), anchor: "north", lab(size: 8pt, fill: c.sub)[長さ $ell$])
})

#problem([3], level: "hatten", title: [くぎに引っかかった棒：いちばん速く回るのは、どこを引っかけたとき？], display: [くぎに引っかかった棒：いちばん速く\ 回るのは、どこを引っかけたとき？], fuda: "5-4, 5-5, 5-9, 5-10", time: [70分], types: ([作図], [説明]))[
  なめらかな水平面の上を、長さ $ell$、質量 $M$ の一様な細い棒が、回らずに、棒に垂直な向きに速さ $v$ で進んでいます。面に $x$ 軸と $y$ 軸をとり、棒は $x$ 軸に平行で、$y$ 軸の正の向きに進むとします。

  原点には、細いくぎが面に固定されています。棒の中心から $x$ の負の向きに $d$ だけ離れた点（$0 < d <= ell \/ 2$）が、このくぎに引っかかります（図1）。引っかかりは一瞬で、棒のその点はくぎの位置で動かなくなり、棒はくぎを軸にして、なめらかに回り始めます。棒は曲がらず、くぎからはね返ったり外れたりしません。

  #zu([1], fig1, [真上から見た図。棒は $y$ 軸の正の向きに進んできて、中心から $d$ だけ離れた点がくぎに引っかかる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒の運動量、運動エネルギー、くぎのまわりの角運動量のうち、引っかかる直前と直後で保存されるものはどれですか。1つずつ、理由とともに答えなさい。それを使って、引っかかった直後の角速度 $omega$ を求めなさい。また、$omega$ がいちばん大きくなる $d$ と、そのときの $omega$ を求め、端（$d = ell \/ 2$）を引っかけるときより速く回る理由を、言葉で説明しなさい。],
    [(2)　引っかかった直後の運動エネルギーは、直前の何倍ですか。また、くぎが棒におよぼした力積の向きと大きさを求めなさい。中心のすぐ近く（$d -> 0$）、(1) で求めた $d$、端の3つの場合について、値をくらべなさい。],
    [(3)　$ell = 1.2$~m、$M = 0.50$~kg、$v = 2.0$~m/s の棒の、端がくぎに引っかかりました。棒が $90 degree$ 回った瞬間に、くぎが、棒を押すことなくすっと面から抜けます。そのあとの棒の運動を説明し、くぎが抜けてから棒がさらに $90 degree$ 回ったときの、棒の中心の位置を求めなさい。また、引っかかる前からそのときまでの棒の動きを、図に描きなさい。],
  )
]
