#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第5節 ステップ1・2 は、くり返しの写しを限りなく遠ざけて変換を作り、第4節の例題は1つの関数の級数から和を求める。ここは、写しが重なったままのへこみを、写しの和と波数の和の2通りで計算し、2つが等しいことから和の公式と、長方形の和の誤差を導く。

// 図1：ばねを敷きつめた床の上の弦を、間隔 2L で同じ力 P で押す（κL = 1.3 で描く。へこみは下向き）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.9
  let z = 1.3
  let y(x) = {
    let r = calc.rem(calc.abs(x) + L, 2 * L) - L
    1.05 * calc.cosh(z * (1 - calc.abs(r) / L)) / calc.cosh(z)
  }
  let floor = -2.5
  let st = (paint: c.sub, thickness: 0.5pt)
  let X = 5.35
  // 床
  rect((-X, floor - 0.22), (X, floor), fill: c.gray-l, stroke: none)
  line((-X, floor), (X, floor), stroke: (paint: c.ink, thickness: 1pt))
  // ばね
  for i in range(25) {
    let x = -5.16 + 0.43 * i
    let top = -y(x)
    let n = 9
    let pts = ((x, floor), (x, floor + 0.12))
    for j in range(n) {
      let f = (j + 0.5) / n
      pts.push((x + (if calc.rem(j, 2) == 0 { 0.075 } else { -0.075 }), floor + 0.12 + (top - floor - 0.2) * f))
    }
    pts.push((x, top - 0.08))
    pts.push((x, top))
    line(..pts, stroke: (paint: c.sub, thickness: 0.5pt))
  }
  // もとの高さ
  line((-X, 0), (X + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 弦
  curve(x => (x, -y(x)), -X, X, n: 260, stroke: (paint: c.blue, thickness: 1.6pt))
  // 力
  for (m, tx) in ((-1, [$-2 L$]), (0, [$0$]), (1, [$2 L$])) {
    arr((2 * L * m, 0.75), (2 * L * m, -0.97), color: c.red, w: 1.3pt)
    content((2 * L * m + 0.1, 0.62), anchor: "west", lab(fill: c.red)[$P$])
    content((2 * L * m - 0.1, 0.07), anchor: "south-east", lab(size: 8pt, fill: c.sub, tx))
  }
  // まん中のへこみ
  line((L, 0), (L, -y(L)), stroke: (paint: c.green, thickness: 1pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.45))
  content((L, 0.07), anchor: "south", lab(size: 8pt, fill: c.green)[$y(L)$])
  content((-X - 0.08, -0.5), anchor: "east", lab(size: 8pt, fill: c.blue)[弦])
  content((-X - 0.08, floor + 0.05), anchor: "east", lab(size: 8pt, fill: c.sub)[床])
})

#problem([4], level: "hatten", title: [等間隔に押された弦：2通りの足し算], fuda: "10-3, 10-5, 10-7, 10-8", time: [80分], types: ([見積もり],))[
  張力 $S$ で張った長い弦が、小さなばねをすき間なく敷きつめた床に乗っています（図1）。点 $x$ での下向きのへこみを $y(x)$、弦を下向きに押す力を、長さ 1 m あたり $p(x)$ とします。弦の傾きが小さいとき、つり合いの式は
  $ S y'' - K y + p(x) = 0 $
  です（使ってよい。$'$ は $x$ での微分です）。$K$ は、長さ 1 m あたりのばねの強さで、単位は N/m² です。$kappa = sqrt(K \/ S)$ とおきます。

  #zu([1], fig1, [ばねを敷きつめた床の上の弦を、間隔 $2 L$ で並んだ同じ大きさ $P$ の力で押す。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　原点の1点だけを力 $P$ で押したとき（$p = P delta(x)$）のへこみ $y_1 (x)$ を、フーリエ変換を使って求めなさい（遠くではへこみは0に近づきます）。次に、図1のように、$x = 2 L m$（$m$ はすべての整数）の点をどれも力 $P$ で押したときのへこみ $y(x)$ を、$y_1$ の写しの和と、複素フーリエ級数の2通りで表しなさい。押した点のへこみ $y(0)$ と、まん中のへこみ $y(L)$ を、和の記号を残さない式で答えなさい。],
    [(2)　2通りの $y(0)$ が等しいことから、$s > 0$ について、次の和を求めなさい。
      $ sum_(n = -infinity)^infinity 1 / (n^2 + s^2) $
      また、$kappa L$ が小さいときの $y(0)$ を、$kappa L$ の2次の項まで求めなさい。弦がほとんど平らにへこんで、$y(L)$ が $y(0)$ の 99% 以上になるのは、$kappa L$ がおよそいくら以下のときですか。],
    [(3)　連続で区分的になめらかで、遠くで速く0に近づく関数 $f(x)$ について、$x = 2 L m$ での値の和 $sum f(2 L m)$ を、変換 $tilde(f)(k)$ の値の和で表しなさい。それを使って、積分 $integral f dif x$ を、幅 $h$ の長方形の和 $h sum f(m h)$ で計算したときの誤差の割合を、次の2つの $f$ で見積もりなさい。
      - $f = upright(e)^(-x^2 \/ (2 sigma^2))$ で、$h = sigma$ と $h = 2 sigma$ のとき
      - $f = upright(e)^(-a abs(x))$（$a > 0$）で、$a h = 1$ のとき
      2つの違いを、関数の形のなめらかさから説明しなさい。$upright(e)^(-2 pi^2) approx 2.7 times 10^(-9)$、$upright(e)^(-pi^2 \/ 2) approx 0.0072$ を使ってよいとします。],
  )
]
