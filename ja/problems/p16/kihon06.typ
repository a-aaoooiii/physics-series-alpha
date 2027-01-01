#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.1(2) は (−yz, xz, 0) の回転を計算し、到達テスト4(2) は A_z = 0 とおいて積分で A を作る。(1) は、形だけを決めた A の係数を rot A = v から決める。確認問題4.3(3) は一様な場、到達テスト4 は平らな正方形を貫く流束を、ベクトルポテンシャルの循環で求める。ここは同じ枠のまま網の形を変え、流束が0の枠でも、網の場所によって入る所と出る所があることを見分ける。
// 目次案からの変更：題を「網の形を変えても、通る水の量は同じ」から替えた（題で答えを言わないため）。

// 図1：円い枠と、3通りの網（平ら・上にふくらむ・下にふくらむ）を真横に近い向きから見た図。矢印は、枠の中心を通る鉛直な面の中の流れ
#let fig-k06 = cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  let hz = 1.0
  let R = 0.8
  let k = 0.27
  // 流れの矢印（v = c(x, −2z)、長さはどれも 0.15 倍）
  for x in (-1.6, -1.2, 1.2, 1.6) { for z in (0.35, 0.85, 1.35) { arr((x, z), (x + 0.15 * x, z - 0.30 * z), color: c.orange, w: 0.9pt) } }
  for x in (-0.6, 0, 0.6) { for z in (0.5, 2.12) { arr((x, z), (x + 0.15 * x, z - 0.30 * z), color: c.orange, w: 0.9pt) } }
  // 座標軸
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.2, 0), (2.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((2.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.38), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 網
  let ell(u) = (R * calc.cos(u), hz + k * R * calc.sin(u))
  line(..range(73).map(i => ell(i * 5deg)), close: true, fill: c.blue.lighten(85%), stroke: none)
  line(..range(37).map(i => (R * calc.cos(i * 5deg), hz + 0.42 * calc.sin(i * 5deg))), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line(..range(37).map(i => (R * calc.cos(i * 5deg), hz - 0.42 * calc.sin(i * 5deg))), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line(..range(73).map(i => ell(i * 5deg)), close: true, stroke: (paint: c.blue, thickness: 1.5pt))
  // 高さと半径
  line((-R, hz), (-2.05, hz), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  content((-2.1, hz), anchor: "east", lab(size: 8pt, fill: c.sub)[$z = h$])
  line((0, hz), (R, hz), stroke: (paint: c.ink, thickness: 0.6pt))
  circle((0, hz), radius: 0.025, fill: c.ink, stroke: none)
  content((0.36, hz - 0.01), anchor: "north", lab(size: 8pt)[$R$])
  line((0.82, 1.03), (1.05, 1.72), stroke: (paint: c.blue, thickness: 0.4pt))
  content((1.05, 1.74), anchor: "south-west", lab(size: 8pt, fill: c.blue)[円い枠])
})

#problem([6], level: "kihon", title: [ふくらんだ網を通る、水の量], fuda: "16-4", time: [15分], types: ([説明],))[
  水の流れの速度が $bold(v) = c (x, y, -2 z)$ で表される場所があります（$c$ は正の定数、$z$ 軸は鉛直上向き。水は上から降りてきて、横へ広がります）。この中に、半径 $R$ の円い枠を、中心が $z$ 軸の上の高さ $z = h$ に来るように水平に置き、枠に網を張ります（図1）。網は平らでも、ふくらんでいてもかまいません。枠と網は細く、流れを乱さないとします。
  #zu([1], fig-k06, [枠（青の太線）と、いろいろな形の網（水色の円板と、破線のようにふくらんだもの）。橙の矢印は、$z$ 軸を含む鉛直な面の中での流れ（長さは速さに比例）。])
  網を下側から上側へ通り抜ける水の体積（毎秒）を $Q$ とします。上側から下側へ通り抜ける水は、負に数えます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$op("div") bold(v) = 0$ を確かめなさい。また、$bold(A) = c (alpha y z, beta x z, 0)$ とおくとき、$op("rot") bold(A) = bold(v)$ となるように、定数 $alpha$、$beta$ を決めなさい。],
    [(2)　枠にそった、(1) の $bold(A)$ の循環から、$Q$ を求めなさい。$Q$ が網の形によらない理由も答えなさい。$c = 0.10 space "s"^(-1)$、$R = 0.50$~m、$h = 1.0$~m のとき、水は毎秒何 m³、どちら向きに通り抜けますか。],
    [(3)　枠を $z = 0$ の高さに置くと、どんな形の網でも $Q = 0$ であることを示しなさい。次に、網を、$z >= 0$ の側にある半径 $R$ の半球の面にします。網の上の点を、$z$ 軸から測った角 $theta$ で表すとき、水が網の外側（上側）から内側へ入るところと、内側から外側へ出るところを、$theta$ の範囲で答えなさい。面積分でも $Q = 0$ になることを確かめなさい。$cos theta = 1 \/ sqrt(3)$ となる角は $theta = 54.7 degree$ です。],
  )
]
