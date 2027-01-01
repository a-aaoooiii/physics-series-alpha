#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題9.3 は、与えられた P2 の面電荷のポテンシャル。ここは重力と遠心力で、表面の形そのものが未知。ふくらみを面密度とみなして外の重力を求め、表面の条件から形を決め、一様な場合・中心に集まった場合・中のようすを仮定しない場合を比べる。

// 図1：つぶれた表面 r = a(1 − (2/3) f P2(cosθ)) を f = 0.36 で大きく描いた断面と、半径 a の球（破線）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.5
  let f = 0.36
  let st = (paint: c.sub, thickness: 0.5pt)
  let P2(x) = (3 * x * x - 1) / 2
  let rs(th) = a * (1 - 2 / 3 * f * P2(calc.cos(th)))
  let pt(th) = (rs(th) * calc.sin(th), rs(th) * calc.cos(th))
  line(..range(0, 181).map(i => pt(i * 2deg)), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0, 0), radius: a, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line((0, -1.75), (0, 2.05), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.11), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$（自転の軸）])
  // 自転の向き
  arc((0, 1.72), start: 200deg, stop: 520deg, radius: (0.26, 0.08), anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.35))
  content((0.34, 1.74), anchor: "west", lab(size: 8pt, fill: c.red)[$omega$])
  // 点
  let th = 58deg
  let P = pt(th)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.7pt))
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  arc((0, 0), start: 90deg - th, stop: 90deg, radius: 0.4, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.27, 0.47), lab(size: 8pt)[$theta$])
  content((0.72, 0.28), anchor: "north", lab(size: 8pt)[$r$])
  line((0, P.at(1)), P, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((0.78, P.at(1) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$s$])
  line((0, 0), (-a, 0), stroke: (paint: c.orange, thickness: 0.6pt))
  content((-0.75, -0.04), anchor: "north", lab(size: 8pt, fill: c.orange)[$a$])
  line((1.2, -1.0), (2.05, -1.25), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.1, -1.25), anchor: "west", lab(size: 8pt, fill: c.blue)[惑星の表面])
  line((0.88, -1.24), (2.05, -1.65), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.1, -1.65), anchor: "west", lab(size: 8pt, fill: c.orange)[半径 $a$ の球])
})

#problem([2], level: "sogo", title: [回る惑星は、どれだけつぶれるか], fuda: "26", secs: "26-6, 26-8, 26-9, 26-10, 7-7", time: [110分], types: ([長い計算], [説明]))[
  質量 $M$ の惑星が、$z$ 軸のまわりに一定の角速度 $omega$ で回っています。表面は、惑星と一緒に回る静かな液体でおおわれ、赤道が少しふくらんでいます（図1）。同じ体積の球の半径を $a$、万有引力定数を $G$ とします。点の位置を、中心からの距離 $r$ と $z$ 軸からの角 $theta$ で表し、$P_2 = (3 cos^2 theta - 1) \/ 2$ と書きます。

  惑星と一緒に回る座標系で考えます。1 kg あたりのポテンシャルエネルギーを $W$ と書きます（仕事ではありません）。$W$ は、重力の分（限りなく遠くを0とします）と、遠心力の分（軸の上を0とします）の和です。次の2つの小さな量を使い、どちらも1次まで計算します。2乗や積は落とします。
  $ q = (omega^2 a^3) / (G M), quad f = (("赤道の半径") - ("極の半径")) / a $

  #zu([1], fig1, [惑星の、自転の軸を含む断面。つぶれ方は大きく描いてある。])

  地球の値は、次のとおりとします。
  - $omega = 7.29 times 10^(-5)$~rad/s、$a = 6.37 times 10^6$~m、$G M = 3.99 times 10^14$~m³/s²（このとき $q approx 3.44 times 10^(-3)$）
  - つぶれの割合は $f = 1 \/ 298$
  - 見かけの重力の加速度は、極で 9.83 m/s²、赤道で 9.78 m/s²

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　自転の軸からの距離を $s$ とします。遠心力の分が $-omega^2 s^2 \/ 2 = -(omega^2 r^2 \/ 3)(1 - P_2)$ となることを示しなさい。そのうち、ラプラス方程式を満たすのはどの部分ですか。],
    [(2)　表面の式を $r = a (1 - (2 \/ 3) f P_2)$ とおきます。この $f$ が上の定義の $f$ と同じであることと、体積が $f$ の1次では変わらないことを示しなさい。],
    [(3)　惑星の密度がどこでも同じ $rho$ だとします。半径 $a$ の球からのふくらみとへこみを、球面の上の面密度とみなして、惑星の外の、重力の分が次のようになることを示しなさい。
      $ -(G M) / r + 2 / 5 f (G M a^2) / r^3 P_2 $
      半径 $a$ の球面の面電荷 $sigma_l P_l$（$sigma_l$ は定数）は、外に次の静電ポテンシャルをつくります。この式で、$1 \/ (4 pi epsilon_0)$ を $-G$ に、面電荷密度を面密度にかえたものを使ってよいとします。
      $ (sigma_l a) / ((2 l + 1) epsilon_0) (a / r)^(l + 1) P_l $],
    [(4)　表面の液体が静かなら、表面が $W$ の等しい面になる理由を説明しなさい。(3) の一様な惑星では $f = (5 \/ 4) q$ となることを示し、地球の $q$ を入れた値を求めなさい。],
    [(5)　反対の極端な場合として、質量が全部、中心の1点に集まり、表面は重さを無視できる液体だとします。$f$ を $q$ で表し、地球の $q$ を入れた値を求めなさい。(4)(5) の値と $1 \/ 298$ を比べると、地球の中の質量の分布について何がわかりますか。],
    [(6)　中のようすを仮定しないで、惑星の外の、重力の分を、$beta$ を小さな定数として
      $ -(G M) / r [1 - beta (a / r)^2 P_2] $
      と書きます。$f = (3 \/ 2) beta + q \/ 2$ となることを示しなさい。地球の $beta$ は、人工衛星の動きから求められます。$beta = 1.08 times 10^(-3)$ として、$f$ と、赤道の半径と極の半径の差を求めなさい。],
    [(7)　表面での見かけの重力の加速度の大きさ $g$ は、1次までの範囲では $partial W \/ partial r$ に等しいことを使って、$(g_"極" - g_"赤道") \/ g = (5 \/ 2) q - f$ を示しなさい。地球の値を入れて、問題文の2つの値の差と比べなさい。],
  )
]
