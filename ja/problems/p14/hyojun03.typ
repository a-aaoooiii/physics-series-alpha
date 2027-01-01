#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節のステップ8と「手が止まりやすいところ」は、真上の近くの近似だけで「指数関数で近づく」と言う。確認問題3.2 は最下点での値と、往復か回転かの判定。ここは、真下から真上までの運動を近似なしで解き、残りの角が 1° になる時刻まで見積もる。

// 図1：軽い棒の振り子。真下から θ、真上までの残り δ = π − θ
#let fig-rod = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 1.45
  let th = 140deg
  let B = (l * calc.sin(th), -l * calc.cos(th))
  line((0, -l - 0.15), (0, l + 0.2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: l, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 0), B, stroke: (paint: c.ink, thickness: 1.4pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  circle(B, radius: 0.12, fill: c.blue, stroke: none)
  circle((0, -l), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  arr((0.16, -l), (0.95, -l), color: c.red, w: 1.1pt)
  content((1.0, -l), anchor: "west", lab(size: 8.5pt, fill: c.red)[打ち出す（時刻0）])
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.42, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.55, -0.1), anchor: "west", lab(fill: c.orange)[$theta$])
  arc((0, 0), start: 50deg, stop: 90deg, radius: 0.72, anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt))
  content((0.3, 0.92), lab(fill: c.green)[$delta$])
  content((B.at(0) + 0.18, B.at(1) + 0.02), anchor: "west", lab[質量 $m$])
  content((-0.1, l + 0.28), anchor: "east", lab(size: 8pt, fill: c.sub)[真上])
})

#problem([3], level: "hyojun", title: [真上まで、あと1°], fuda: "14-3, 3-2", time: [40分], types: ([作図], [見積もり]))[
  長さ $ell = 0.20$~m の軽い棒の先に、質量 $m$ のおもりをつけた振り子があります。棒なので、おもりが上にあるときもたるみません。棒が真下となす角を $theta$ とすると、ハミルトニアンは
  $ H = p^2 / (2 m ell^2) - m g ell cos theta $
  です。$omega = sqrt(g \/ ell)$ とおくと、$g = 9.8 space "m/s"^2$ では $omega = 7.0$~rad/s です。時刻0に、真下（$theta = 0$）にあるおもりを、#strong[ちょうど真上に届くだけの]勢いで、$theta$ が増える向きに打ち出しました（図1）。摩擦と空気の抵抗は無視します。

  #zu([1], fig-rod, [軽い棒の振り子。真下から測った角が $theta$、真上までの残りの角が $delta = pi - theta$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この運動の $H$ の値を答え、$dot(theta) = 2 omega cos(theta \/ 2)$ を示しなさい。次に、$s = sin(theta \/ 2)$ とおいて $dot(s)$ を $s$ の式で表し、それを解いて $sin(theta \/ 2) = tanh omega t$ を示しなさい。],
    [(2)　真上までの残りの角を $delta = pi - theta$ とします。$delta$ が小さいとき、$delta approx 4 ee^(-omega t)$（$delta$ の単位は rad）となることを示しなさい。また、残りが $10 degree$、$1 degree$、$0.1 degree$ になる時刻を、有効数字2けたで見積もりなさい。次の値を使ってかまいません。
    $ 1 degree approx 0.01745 "rad", quad 4 / 0.01745 approx 229, quad ln 10 approx 2.30, quad ln 2.29 approx 0.83 $],
    [(3)　残りの角が小さくなってから、その角が $1 \/ 10$ になるまでにかかる時間を求め、おもりが真上に着く時刻がない理由を説明しなさい。また、棒が水平になる（$theta = 90 degree$）時刻を求め、$t = 0$ から $1.2$~s までの $theta$ のグラフを描きなさい。$ln(1 + sqrt(2)) approx 0.88$ を使ってかまいません。],
  )
]
