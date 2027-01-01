#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第10節 ステップ3と到達テスト8(2) は、質量もばねも同じ2つのおもりで、押されたおもりが止まる角振動数を求める。ここは質量もばねも違う組で、共鳴して困っている機械を止めるのに要る小さなおもりの大きさを見積もり、共鳴が2つに分かれるという代わりの問題までグラフで見る。

// 図1：床にばね k1 で支えられた機械 m1 と、その上にばね k2 でつけた小さなおもり m2
#let fig-absorb = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-1.7, 0), (1.7, 0), stroke: (paint: c.sub, thickness: 1.0pt))
  for i in range(13) { line((-1.6 + 0.26 * i, 0), (-1.76 + 0.26 * i, -0.16), stroke: (paint: c.sub, thickness: 0.4pt)) }
  let spring(y0, y1, nm) = {
    let n = 8
    let pts = ((0, y0), (0, y0 + 0.08))
    for j in range(n) { pts.push((if calc.rem(j, 2) == 0 { 0.13 } else { -0.13 }, y0 + 0.08 + (y1 - y0 - 0.16) * (j + 0.5) / n)) }
    pts.push((0, y1 - 0.08))
    pts.push((0, y1))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
    content((-0.3, (y0 + y1) / 2), anchor: "east", lab[#nm])
  }
  spring(0, 0.8, [$k_1$])
  rect((-1.15, 0.8), (1.15, 1.5), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((0, 1.15), lab(fill: c.orange)[機械 $m_1$])
  spring(1.5, 2.25, [$k_2$])
  rect((-0.33, 2.25), (0.33, 2.7), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content((0, 2.475), lab(size: 8pt, fill: c.blue)[$m_2$])
  arr((1.55, 0.95), (1.55, 1.6), color: c.red, w: 1.1pt)
  content((1.68, 1.3), anchor: "west", lab(fill: c.red)[モーターの力 $F_0 cos omega t$])
  content((0.48, 2.475), anchor: "west", lab(size: 8pt, fill: c.blue)[小さなおもり])
})

#problem([8], level: "hyojun", title: [大きな機械のゆれを、小さなおもりで止める], fuda: "9-8, 9-10, 3-9", time: [35分], types: ([作図], [見積もり]))[
  質量 $m_1$ の機械が、床の上に、ばね定数 $k_1$ のばねで支えられています。機械の中のモーターが回ると、機械は上下に $F_0 cos omega t$ の力を受けます。ふだんの角振動数 $omega$ が、機械だけの基準振動の角振動数 $omega_0 = sqrt(k_1 \/ m_1)$ に等しく、大きくゆれて困っています。そこで、機械の上に、質量 $m_2$ の小さなおもりを、ばね定数 $k_2$ のばねでつけました（図1）。$k_2$ と $m_2$ は、次の関係になるように選んであります。
  $ k_2 / m_2 = k_1 / m_1, quad m_1 = 12 m_2 $

  機械とおもりは上下にだけ動きます。それぞれのつり合いの位置からのずれを $x_1$、$x_2$（上向きを正）とすると、重力の項は運動方程式に現れません。抵抗はごく小さく、自由な振動が消えたあとの動きでは無視できるとします（共鳴のところを除く）。

  #zu([1], fig-absorb, [ばねで支えられた機械と、その上にばねでつけた小さなおもり。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　自由な振動が消えたあとの動きを $x_1 = X_1 cos omega t$、$x_2 = X_2 cos omega t$ とします（$X_1$、$X_2$ は符号つきの振幅）。$u = (omega \/ omega_0)^2$ とおいて、次の式を示しなさい。
      $ X_1 = F_0 / k_1 dot (1 - u) / ((u - 3 \/ 4) (u - 4 \/ 3)), quad X_2 = F_0 / k_1 dot 1 / ((u - 3 \/ 4) (u - 4 \/ 3)) $],
    [(2)　$omega = omega_0$ のとき、機械は動きません。このときの $X_2$ を $F_0$ と $k_2$ で表し、機械が動かないわけを、機械にはたらく力から説明しなさい。],
    [(3)　$F_0 = 60$~N、$omega_0 = 20$~rad/s とします。$omega = omega_0$ のとき、小さなおもりの振幅を 0.050 m 以下にするには、$k_2$ と $m_2$ は、いくら以上でなければなりませんか。また、$m_1 = 36$~kg の機械に $m_1 = 12 m_2$ で選んだおもりは、この条件を満たしますか。],
    [(4)　$X_1 \/ (F_0 \/ k_1)$ のグラフを、横軸を $omega \/ omega_0$（0から2まで）として、符号もつけて描きなさい。小さなおもりをつけても共鳴はなくなっていないことを、(3) の数値での共鳴の角振動数を挙げて説明しなさい（$sqrt(3) = 1.73$）。機械を止まった状態から動かし始め、ふだんの角振動数まで少しずつ速くするとき、何に気をつけますか。],
  )
]
