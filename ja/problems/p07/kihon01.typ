#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「滑車でおもりを下ろす」・確認問題1.1・到達テスト1(2) は、形のわかった円板の慣性モーメントから加速度を求め、摩擦はない。ここは逆に、形のわからない車輪で、2回の実験の加速度から、慣性モーメントと軸の摩擦のトルクを、直線のグラフの傾きと切片として分けて読む。

// 図1：水平な軸 O のまわりに回る車輪。半径 r の筒の部分に糸を巻き、おもりをつるす
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.55
  // 軸受けの台
  line((-0.28, -1.85), (0, 0), (0.28, -1.85), stroke: (paint: c.sub, thickness: 1.1pt))
  line((-0.75, -1.85), (0.4, -1.85), stroke: (paint: c.ink, thickness: 1pt))
  // 車輪（外の形）と、糸を巻く筒
  circle((0, 0), radius: 1.35, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  for k in range(5) {
    let a = 18deg + 72deg * k
    circle((0.95 * calc.cos(a), 0.95 * calc.sin(a)), radius: 0.2, fill: white, stroke: (paint: c.sub, thickness: 0.6pt))
  }
  circle((0, 0), radius: r, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, 0), (r * calc.cos(140deg), r * calc.sin(140deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((-0.12, 0.18), anchor: "south-west", lab(size: 8.5pt)[$r$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.08, -0.1), anchor: "north-east", lab(size: 8pt)[O])
  // 糸とおもり
  line((r, 0), (r, -2.3), stroke: (paint: c.ink, thickness: 0.9pt))
  rect((r - 0.3, -2.85), (r + 0.3, -2.3), fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.7pt))
  content((r, -2.575), lab(size: 8.5pt)[$m$])
  arr((r + 0.55, -2.25), (r + 0.55, -3.0), color: c.green, w: 1pt)
  content((r + 0.65, -2.65), anchor: "west", lab(fill: c.green)[加速度 $a$])
  // 札
  content((1.75, 0.95), anchor: "west", lab[車輪（形も、質量の])
  content((1.75, 0.6), anchor: "west", lab[分布もわからない）])
  line((1.7, 0.8), (1.18, 0.62), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.75, -0.35), anchor: "west", lab[糸を巻く筒（半径 $r$）])
  line((1.7, -0.35), (0.42, -0.3), stroke: (paint: c.sub, thickness: 0.5pt))
})

#problem([1], level: "kihon", title: [回しにくさと軸の摩擦を、2回の実験で分けて測る], fuda: "7-1", time: [20分], types: ([作図],))[
  形も質量の分布もわからない車輪が、水平な軸 O のまわりに回れます。この軸のまわりの車輪の慣性モーメントを $I$ とします。車輪には、軸を中心とする半径 $r = 0.10$~m の筒がついていて、そこに軽い（質量を無視できる）糸が巻いてあります。糸の先に質量 $m$ のおもりをつるし、静かにはなします（図1）。糸は筒の上ですべりません。

  #zu([1], fig-k01, [水平な軸 O のまわりに回る車輪。筒に巻いた糸の先に、質量 $m$ のおもりをつるす。])

  軸には摩擦があります。車輪が回っているあいだ、摩擦のトルクは回転をさまたげる向きにはたらき、その大きさ $N_f$ は、おもりの質量にも回る速さにもよらず一定です。車輪が止まっているときの摩擦のトルクも、大きさ $N_f$ までしか出ないとします。

  おもりをかえて2回測ると、おもりの下向きの加速度 $a$ は、$m = 1.0$~kg のとき $2.94 space "m/s"^2$、$m = 1.5$~kg のとき $3.92 space "m/s"^2$ でした。重力の加速度は $g = 9.8 space "m/s"^2$ とし、空気の抵抗と測定の誤差は考えません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　おもりの運動方程式と、車輪の回転の運動方程式から、糸の張力を消して
      $ m (g - a) = I / r^2 a + N_f / r $
      が成り立つことを示しなさい。],
    [(2)　横軸を $a$、縦軸を $m (g - a)$ とする図に、2回の測定の点を打ち、2点を通る直線を引きなさい。直線の傾きと切片を読み、$I$ と $N_f$ を求めなさい。],
    [(3)　1回の実験だけでは $I$ と $N_f$ が決まらない理由を説明しなさい。また、$m = 0.50$~kg のおもりをつるしたときの加速度と、つるして静かにはなしたときに車輪が回り出すために、おもりの質量がこえていなければならない値を求めなさい。],
  )
]
