#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.3・例題「ばねにつるした物体」・到達テスト5(1) は、つり合いの位置を中心にした単振動の周期と式を求める。ここは単振動の加速度を垂直抗力に結びつけ、本編にない「板から離れる条件」と、離れる場所・離れたあとに届く高さを求める。

// 図1：上下に振動する板と砂粒。中心の高さが x = 0、上下の端が ±a
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 中心と両端の高さ
  for (yy, tt) in ((1.0, [$x = a$]), (0, [$x = 0$]), (-1.0, [$x = -a$])) {
    line((-2.2, yy), (2.2, yy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    content((2.35, yy), anchor: "west", lab(size: 8pt, fill: c.sub, tt))
  }
  // 板（中心より少し上にいるところ）と砂粒
  rect((-1.5, 0.27), (1.5, 0.45), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  circle((0, 0.55), radius: 0.1, fill: c.orange, stroke: none)
  // 力（砂粒から上へ N、下へ mg）
  arr((0, 0.65), (0, 1.55), color: c.green)
  content((0.12, 1.45), anchor: "west", lab(fill: c.green)[$N$])
  arr((0, 0.45), (0, -0.62), color: c.red)
  content((0.12, -0.45), anchor: "west", lab(fill: c.red)[$m g$])
  content((-1.6, 0.36), anchor: "east", lab(fill: c.blue)[板])
  // 振動の向き
  line((-1.05, -0.75), (-1.05, 0.12), stroke: (paint: c.blue, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
  // 正の向き
  arr((3.9, -0.6), (3.9, 0.6), color: c.sub, w: 0.8pt)
  content((3.9, 0.68), anchor: "south", lab(size: 8pt, fill: c.sub)[正の向き])
})
#problem([5], level: "kihon", title: [はね上がる砂], fuda: "3-5", time: [15分], types: ([説明],))[
  水平な板が、上下に単振動しています。上向きを正とし、板の高さを、振動の中心から測って $x = a cos omega t$ とします。板の上に、質量 $m$ の砂粒がのっています（図1）。砂粒にはたらく力は、重力と、板が上向きに押す垂直抗力 $N$ だけです。板は砂粒を押すことはできますが、引っ張ることはできません。$g = 9.8 space "m/s"^2$ とします。

  #zu([1], fig-k05, [上下に振動する板と、その上の砂粒。砂粒は、重力 $m g$ と、板からの垂直抗力 $N$ を受ける。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　砂粒が板といっしょに動いているとき、$N$ を $m$、$g$、$omega$、$x$ で表しなさい。],
    [(2)　砂粒が板から離れずに動き続けられるための、$a$ と $omega$ の条件を求めなさい。$a = 2.0$~mm のとき、$omega$ と振動数は、いくらまで大きくできますか。],
    [(3)　(2) で求めた $omega$ のまま、$a = 4.0$~mm にします。砂粒が、いちばん低いところから、板といっしょに上がってきたとします。砂粒が板から離れるときの高さ $x$ と速さ、離れたあとに砂粒が届くいちばん高いところの高さ $x$ を求めなさい。空気の抵抗は無視します。また、砂粒が離れるのが、板がいちばん高くなるときではない理由を説明しなさい。$sqrt(3) = 1.73$ とします。],
  )
]
