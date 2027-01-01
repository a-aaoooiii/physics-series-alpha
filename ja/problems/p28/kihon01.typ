#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「時刻0に電流を流し始めた導線」・確認問題1.2・到達テスト1 は、電流が限りなく広がっていて、知らせが届いたあとも新しい部分が効き続ける。ここは有限の輪で、知らせに始まりと終わりがあり、電場の向きが途中で逆になることを、効く部分の図から読む。ポテンシャルの値の計算はしない。

// 図1：半径 b の輪（中心 O）と、同じ面の中の点 P（OP = 2b）。1b = 1.15 cm
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.7, 0), (3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.68, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -1.6), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.82), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: b, stroke: (paint: c.orange, thickness: 1.6pt))
  // 電流の向き（反時計回り）
  for deg in (0, 90, 180, 270) {
    let t = deg * 1deg
    let p = (b * calc.cos(t), b * calc.sin(t))
    let u = (-calc.sin(t), calc.cos(t))
    arr((p.at(0) - 0.02 * u.at(0), p.at(1) - 0.02 * u.at(1)), (p.at(0) + 0.2 * u.at(0), p.at(1) + 0.2 * u.at(1)), color: c.orange, w: 1.6pt, s: 0.6)
  }
  content((b + 0.12, 0.42), anchor: "west", lab(size: 8pt, fill: c.orange)[$I_0$])
  line((0, 0), (-b * calc.cos(40deg), b * calc.sin(40deg)), stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.42, 0.5), anchor: "south", lab(size: 8pt)[$b$])
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  circle((2 * b, 0), radius: 0.06, fill: c.blue, stroke: none)
  content((2 * b, 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[P])
  // OP の長さ
  line((0, -1.45), (2 * b, -1.45), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((2 * b, -0.1), (2 * b, -1.55), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((1.75, -1.5), anchor: "north", lab(size: 8pt)[$2 b$])
})

#problem([1], level: "kihon", title: [スイッチを入れた輪の知らせ：いつ始まり、いつ終わるか], display: [スイッチを入れた輪の知らせ：\ いつ始まり、いつ終わるか], fuda: "28-1", time: [15分], types: ([作図], [説明]))[
  中心 O、半径 $b$ の、細い円形の導線の輪があります。輪にそって小さな電源がすき間なく並んでいて、時刻0に、輪のどこでも同時に、同じ大きさ $I_0$ の電流を流し始めます。電流は時刻0より前は0で、時刻0からあとは一定です。電流は輪のどこでも同じなので、電荷はどこにもたまらず、スカラーポテンシャルはいつも $phi = 0$ です。

  輪と同じ面の中に、O から $2 b$ 離れた点 P があります。O から P への向きを $x$ 軸とし、P にいちばん近い点の電流の向きを $y$ 軸の正の向きとします（図1）。

  #zu([1], fig-k01, [電流の輪と点 P。輪も P も $x y$ 平面の中にある。])

  輪の小さな部分 $dif bold(l)'$（電流の向きのベクトル）から P までの距離を $R$ とすると、時刻 $t$ の P のベクトルポテンシャルは
  $ bold(A)(t) = mu_0 / (4 pi) integral.cont (I(t - R \/ c)) / R dif bold(l)' $
  です。電場は $bold(E) = -partial bold(A) \/ partial t$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻 $t$ に $bold(A)$ の積分に入るのは、輪のうち、P からの距離が $c t$ より短い部分だけです。その理由を言いなさい。次に、$c t = b$、$c t = sqrt(5) b$、$c t = 3 b$ の3つの時刻について、P を中心とする半径 $c t$ の円と輪を描き、積分する部分を太く塗りなさい。],
    [(2)　P の電場が0でないのは、いつからいつまでですか（電場の向きが変わる一瞬は除きます）。$b$ と $c$ で表し、$b = 0.30$~m のときの値も求めなさい。$c t = sqrt(5) b$ となる時刻の値も求めなさい（$c = 3.0 times 10^8$~m/s、$sqrt(5) approx 2.24$）。],
    [(3)　P の $bold(A)$ は、いつも $y$ 軸に平行です。その理由を言いなさい。また、$A_y$ が時間とともにどう変わるかを、(1) の図を使って言葉で説明し、P の電場の向きがどう変わるかを答えなさい。$A_y$ の値を計算する必要はありません。],
  )
]
