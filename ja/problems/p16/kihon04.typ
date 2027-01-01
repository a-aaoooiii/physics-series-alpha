#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.1・例題「同じ縁をもつ半球で確かめる」は、平面にのった円の縁と、円板や半球の面。ここは縁そのものが平面にのっておらず、循環を「座標平面への影の面積」で読む。
// 目次案からの変更：題を「波打った縁の循環は、影の面積で決まる」から替えた（題で答えを言わないため）。

// 図1：波打った輪 (cos t, sin t, 0.4 cos 2t) と、xy 平面への影。斜め上から見た図（x は右、y は奥、z は上。x 軸のまわりに 35°、z 軸のまわりに 20° 回した向き）
#let k04-pr(p) = {
  let (ca, sa, ce, se) = (calc.cos(20deg), calc.sin(20deg), calc.cos(35deg), calc.sin(35deg))
  (p.at(0) * ca - p.at(1) * sa, (p.at(0) * sa + p.at(1) * ca) * se + p.at(2) * ce)
}
#let fig-k04 = cetz.canvas(length: 1.75cm, {
  import cetz.draw: *
  let hh = 0.4
  let z0 = -2.0
  let rim(t) = k04-pr((calc.cos(t), calc.sin(t), hh * calc.cos(2 * t)))
  let sh(t) = k04-pr((calc.cos(t), calc.sin(t), z0))
  line(..range(73).map(i => sh(i * 5deg)), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  for t in (0deg, 90deg, 180deg, 270deg) {
    line(rim(t), sh(t), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  // 面 z = h(x² − y²)/R²（馬の鞍の形）
  for u in range(-4, 5) {
    let x = u * 0.2
    let ym = calc.sqrt(1 - x * x)
    line(..range(21).map(i => { let y = -ym + 2 * ym * i / 20; k04-pr((x, y, hh * (x * x - y * y))) }), stroke: (paint: c.blue.lighten(65%), thickness: 0.5pt))
    line(..range(21).map(i => { let y = -ym + 2 * ym * i / 20; k04-pr((y, x, hh * (y * y - x * x))) }), stroke: (paint: c.blue.lighten(65%), thickness: 0.5pt))
  }
  line(..range(121).map(i => rim(i * 3deg)), close: true, stroke: (paint: c.blue, thickness: 1.5pt))
  for t in (40deg, 135deg, 225deg, 315deg) { arr(rim(t - 4deg), rim(t + 4deg), color: c.blue, w: 1.5pt, s: 0.65) }
  for (t, lb, an, dx, dy) in ((0deg, [$t = 0$], "west", 0.09, 0), (90deg, [$t = pi \/ 2$], "south", 0, 0.1), (180deg, [$t = pi$], "east", -0.08, 0), (270deg, [$t = 3 pi \/ 2$], "north-west", 0.05, -0.05)) {
    let q = rim(t)
    circle(q, radius: 0.035, fill: c.ink, stroke: none)
    content((q.at(0) + dx, q.at(1) + dy), anchor: an, lab(size: 8pt, lb))
  }
  // 座標軸の向き
  let o = (-2.1, -1.65)
  for (v, t, an) in (((0.55, 0, 0), [$x$], "west"), ((0, 0.7, 0), [$y$], "south-east"), ((0, 0, 0.55), [$z$], "south")) {
    let q = k04-pr(v)
    line(o, (o.at(0) + q.at(0), o.at(1) + q.at(1)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((o.at(0) + 1.08 * q.at(0), o.at(1) + 1.08 * q.at(1)), anchor: an, lab(size: 8pt, fill: c.sub, t))
  }
  let q = sh(0deg)
  content((q.at(0) + 0.1, q.at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[$x y$ 平面への影])
})

#problem([4], level: "kihon", title: [波打った縁を、1周する], fuda: "16-3, 15-5", time: [20分], types: ([説明],))[
  ポテトチップの縁のように波打った輪 $C$ を、次の式で表します（図1）。$R$ と $h$ は正の定数で、$t$ が増える向きに1周します。
  $ bold(r)(t) = (R cos t, R sin t, h cos 2 t) quad (0 <= t <= 2 pi) $
  ベクトル場 $bold(E) = a (-y, x, 0)$（$a$ は正の定数。電場とは限りません）の、$C$ にそった循環を考えます。
  #zu([1], fig-k04, [波打った輪 $C$（青の太線）と、それを縁とする面の1つ（細い線の網目）。下の破線は、真上から光をあてたときの、$x y$ 平面への影。])
  $C$ を縁とする面を $z = g(x, y)$ の形に表すとき、面の小さな部分では、上向きの単位法線ベクトル $hat(bold(n))$ と面要素 $dif S$ が
  $ hat(bold(n)) dif S = (-(partial g) / (partial x), -(partial g) / (partial y), 1) dif x dif y $
  となることは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　循環 $Gamma = integral.cont_C bold(E) dot dif bold(r)$ を、線積分で直接計算しなさい。],
    [(2)　$op("rot") bold(E)$ を求めなさい。(1) の結果が $h$ によらない理由を、ストークスの定理を使って、「回転の大きさ」と「$x y$ 平面への影の面積」の言葉で説明しなさい。],
    [(3)　$c$ を正の定数として、場に $bold(G) = (c z, 0, 0)$ を加えます。$op("rot") bold(G)$ は0でないのに、$C$ にそった $bold(G)$ の循環は0になることを、線積分で確かめなさい。また、その理由を、$C$ を $z x$ 平面へ落とした影の形から説明しなさい。],
  )
]
