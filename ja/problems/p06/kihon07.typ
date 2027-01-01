#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「まっすぐ進む物体」は、極座標の加速度が0になる確かめ。確認問題5.3・5.4・到達テスト5 は、引力の有効ポテンシャルの谷と折り返し点。ここは、力のない運動の有効ポテンシャルを描いて「折り返し」の意味を問い、遠くから来る物体が引力でどれだけ深く入るかを、同じグラフの上で比べる。

// 図1：O からの距離が b の直線に沿って、速さ v0 で近づく物体
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.35
  line((-4.3, b), (3.4, b), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((0, 0), (0, b), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.1, b / 2), anchor: "west", lab(size: 8.5pt)[$b$])
  line((0, b - 0.16), (0.16, b - 0.16), (0.16, b), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, 0), (-3.3, b), stroke: (paint: c.ink, thickness: 0.7pt))
  content((-1.75, 0.5), anchor: "north", lab(size: 8.5pt)[$r$])
  arr((-3.3, b), (-2.1, b), color: c.blue, w: 1.2pt)
  content((-2.5, b + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$v_0$])
  circle((-3.3, b), radius: 0.1, fill: c.blue, stroke: none)
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.1), anchor: "north", lab(size: 8.5pt)[O])
  content((3.45, b), anchor: "west", lab(size: 8pt, fill: c.sub, w: 2.6cm, al: left)[力がないときの道筋])
})

#problem([7], level: "kihon", title: [力がなくても、近づけない], fuda: "6-5", time: [20分], types: ([作図], [説明]))[
  質量 $m$ の物体が、遠くから近づいてきます。遠くでは速さが $v_0$ で、原点 O からの距離が $b$ の直線に沿って進んでいます（図1）。O から物体までの距離を $r$、O のまわりの角運動量の大きさを $L$、力学的エネルギーを $E$ とします。ポテンシャルエネルギー $U(r)$ のもとでは、$E = (1 \/ 2) m r'^2 + U_"eff" (r)$、$U_"eff" (r) = U(r) + L^2 \/ (2 m r^2)$ であることは、使ってかまいません（「′」は時刻での微分）。

  #zu([1], fig-k07, [遠くから近づいてくる物体。$b$ は、O から直線までの距離。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　はじめに、物体に力がはたらかない場合（$U = 0$）を考えます。$L$ と $E$ を $m$、$v_0$、$b$ で表し、$U_"eff" (r)$ のグラフと $E$ の線を描きなさい。2つが交わる点の $r$ を求めなさい。],
    [(2)　(1) の運動で、O に最も近づく時刻を $t = 0$ とします。$r$ を $v_0$、$b$、$t$ で表しなさい。また、$r'^2 = v_0^2 (1 - b^2 \/ r^2)$ となることを示しなさい。グラフの上では、$r$ は (1) で求めた点で折り返します。このとき、物体そのものには何が起きているのかを、はたらいている力にも触れて説明しなさい。],
    [(3)　次に、O を中心とする引力 $f(r) = -k \/ r^2$（ポテンシャルエネルギーは $U = -k \/ r$）がはたらく場合を考えます。$k = (3 \/ 4) m v_0^2 b$ とし、遠くでの速さ $v_0$ と距離 $b$ は (1) と同じです。O に最も近づいたときの距離と、そこでの速さを求めなさい。また、$U_"eff" (r)$ のグラフを、(1) のグラフに重ねて描きなさい。],
  )
]
