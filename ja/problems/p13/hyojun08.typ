#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ6・7は、立てたこまの2つの歳差（どちらも正）と、速く回るときの近似。ここは同じ式を、つるしたこま（θ > 90°）で読む。2つの解の符号が逆になり、重ね合わせると振動面が回る。問題集 第7巻 基本4（速く回るときの首振り）とは、ゆっくり回る場合を扱う点が違う。

// 図1：点 O からつるした棒と車輪（傾き 25° で描く）
#let fig-hang = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 25deg
  let O = (0, 0)
  let len = 2.5
  let r(k) = (k * calc.sin(al), -k * calc.cos(al))
  // 支え
  rect((1.5, -0.12), (3.0, 0.12), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  line((0, 0), (1.5, 0), stroke: (paint: c.sub, thickness: 1.6pt))
  // 鉛直の軸
  line((0, -3.3), (0, 0.1), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0.1), (0, 1.25), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, 1.2), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（鉛直上向き）])
  // 車輪（棒に垂直な円板を、少し上から見た楕円）
  let G = r(len)
  let W(q, a: 0.95, b: 0.28) = (G.at(0) + a * calc.cos(q) * calc.cos(al) - b * calc.sin(q) * calc.sin(al), G.at(1) + a * calc.cos(q) * calc.sin(al) + b * calc.sin(q) * calc.cos(al))
  line(..range(0, 73).map(i => W(5deg * i)), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.4pt))
  // 棒
  line(O, G, stroke: (paint: c.ink, thickness: 1.8pt))
  circle(O, radius: 0.08, fill: c.ink, stroke: none)
  content((-0.12, 0.06), anchor: "south-east", lab[O])
  circle(G, radius: 0.05, fill: c.ink, stroke: none)
  // e3
  arr(G, r(len + 1.0), color: c.blue, w: 1.2pt)
  let e = r(len + 1.05)
  content((e.at(0) + 0.08, e.at(1) - 0.02), anchor: "west", lab(fill: c.blue)[$bold(e)_3$])
  // 回る向き（手前の側が右から左へ＝上から見て時計回り）
  let V(q) = W(q, a: 1.2, b: 0.42)
  line(..range(0, 25).map(i => V(335deg - 5deg * i)), stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  let g = V(200deg)
  content((g.at(0) - 0.12, g.at(1) - 0.1), anchor: "east", lab(fill: c.green)[$omega_3$])
  // θ の弧（鉛直上向きから e3 まで）
  line(..range(0, 32).map(i => { let q = (180deg - al) * i / 31; (0.6 * calc.sin(q), 0.6 * calc.cos(q)) }), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content((0.62, 0.42), anchor: "south-west", lab(fill: c.red)[$theta$])
  // d
  let n = (-0.26 * calc.cos(al), -0.26 * calc.sin(al))
  line(n, (G.at(0) + n.at(0), G.at(1) + n.at(1)), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  let md = r(len * 0.62)
  content((md.at(0) - 0.4, md.at(1) - 0.12), anchor: "east", lab[$d$])
})

#problem([8], level: "hyojun", title: [回る車輪をつるすと、振り子の振動面が回る], fuda: "13-9, 7-8", time: [35分], types: ([説明],))[
  軽くてまっすぐな棒の下の端に、車輪を、棒が車軸になるように取りつけます。棒の上の端を点 O でつるすと、棒は O のまわりに、どの向きへもなめらかに動けます（図1）。車輪は棒のまわりに回っています。摩擦と空気の抵抗は考えません。

  これは、支点の下に重心がある対称こまです。質量を $M$、O から重心までの距離を $d$、O を通り棒に垂直な軸のまわりの慣性モーメントを $I_1$、棒のまわりの慣性モーメントを $I_3$ とします。O から車輪へ向かう向きを $bold(e)_3$ とし、オイラー角の $theta$ は鉛直上向きから測ります。角速度の $bold(e)_3$ の向きの成分 $omega_3$ は一定で、$p = I_3 omega_3 > 0$ とおきます。$theta$ は次の式に従います（使ってかまいません）。
  $ I_1 dot.double(theta) = I_1 dot(phi)^2 sin theta cos theta - p dot(phi) sin theta + M g d sin theta $

  #zu([1], fig-hang, [点 O からつるした棒と車輪。$bold(e)_3$ は O から車輪へ向かう向きで、$theta$ は鉛直上向きから測る。$omega_3 > 0$ の車輪は、上から見て時計回りに回る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　傾きが一定の角 $theta_0$（$90 degree < theta_0 < 180 degree$）のまま、棒が鉛直な軸のまわりを回る運動を考えます。$C = abs(cos theta_0)$ とおいて $dot(phi)$ の満たす2次方程式を作り、車輪がどんなに遅く回っていても解が2つあって、符号が逆になることを示しなさい。$p = 0$ のときの解は、どんな運動ですか。],
    [(2)　振れが小さいときは $C approx 1$ とできます。このときの2つの解を $Omega_1$、$Omega_2$ として、$Omega_1 + Omega_2$ を $p$ と $I_1$ で表しなさい。],
    [(3)　鉛直線から測った車輪の中心の水平な位置を $(x, y)$ とします（上から見て、$x$ 軸から $y$ 軸へは反時計回り）。振れが小さいとき、$(x, y)$ は、$omega_0^2 = M g d \/ I_1$ として次の式に従います（使ってかまいません）。
      $ dot.double(x) = -omega_0^2 x + p / I_1 dot(y), quad dot.double(y) = -omega_0^2 y - p / I_1 dot(x) $
      (2) の2つの円運動を、同じ半径 $a$ で、時刻0に同じ点 $(a, 0)$ から始めて重ね合わせます。その動きが、向きの変わっていく直線の上の往復になることを示し、直線の回る角速度を求めなさい。それは、車輪の回る向きと同じですか。],
    [(4)　$I_1 = 1.0 "kg" dot "m"^2$、$I_3 = 5.0 times 10^(-3) "kg" dot "m"^2$、$omega_3 = 20$~rad/s のとき、振動面の回る角速度と、1周にかかる時間を求めなさい。また、角速度 $Omega$ で自転する地球の、北緯 $lambda$ に置いたフーコーの振り子は、$dot.double(x) = -omega_0^2 x + 2 Omega sin lambda space dot(y)$、$dot.double(y) = -omega_0^2 y - 2 Omega sin lambda space dot(x)$ に従います。2つの振り子で、式の形の何が同じで、振動面の回る原因の何が違うかを説明しなさい。],
  )
]
