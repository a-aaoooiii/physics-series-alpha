#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.3(1) は、μ0 と c の値から ε0 を計算する。ここは2つの力の比から 1/√(μ0ε0) を出す実験を組み立て、電圧と極板の間隔が比から消えること、電荷の単位によらないことを問う。

// 図1：実験のしくみ（左：極板が引き合うコンデンサー、右：同じ電流が通る2つの導線の束）
#let fig-exp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // コンデンサー
  line((-5.0, 0.45), (-2.8, 0.45), stroke: (paint: c.ink, thickness: 2.4pt))
  line((-5.0, -0.45), (-2.8, -0.45), stroke: (paint: c.ink, thickness: 2.4pt))
  arr((-4.4, 0.4), (-4.4, 0.06), color: c.red, w: 1.1pt)
  arr((-4.4, -0.4), (-4.4, -0.06), color: c.red, w: 1.1pt)
  content((-4.55, 0.0), anchor: "east", lab(fill: c.red)[$F_"e"$])
  content((-3.9, 0.62), anchor: "south", lab(size: 8pt)[面積 $A$])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((-3.2, 0.4), (-3.2, -0.4), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((-3.27, 0), anchor: "east", lab(size: 8pt)[$d$])
  content((-3.9, -0.75), anchor: "north", lab(size: 8pt)[電圧 $V$、毎秒 $n$ 回 \ 充電して放電])
  // ならした電流
  arr((-2.3, 0), (-0.55, 0), color: c.orange, w: 1.1pt)
  content((-1.42, 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[ならした \ 電流 $I$])
  // 導線の束
  for y0 in (0.5, -0.5) {
    for k in (-1, 0, 1) {
      line((0.2, y0 + 0.07 * k), (4.4, y0 + 0.07 * k), stroke: (paint: c.orange, thickness: 0.9pt))
    }
  }
  line((3.3, 0.38), (3.3, -0.38), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((3.38, 0), anchor: "west", lab(size: 8pt)[$D$])
  line((0.2, -0.85), (4.4, -0.85), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((2.3, -0.92), anchor: "north", lab(size: 8pt)[長さ $ell$])
  content((2.3, 0.72), anchor: "south", lab(size: 8pt)[$N$ 本ずつの束])
  arr((1.2, 0.38), (1.2, 0.05), color: c.red, w: 1.1pt)
  arr((1.2, -0.38), (1.2, -0.05), color: c.red, w: 1.1pt)
  content((1.32, 0), anchor: "west", lab(fill: c.red)[$F_"m"$])
})

#problem([3], level: "hyojun", title: [ものさしと時計とてんびんで、光の速さを測る], fuda: "21-3, 18-4", time: [30分], types: ([見積もり], [説明]))[
  電気の実験だけから $1 \/ sqrt(mu_0 epsilon_0)$ を求める方法を考えます（図1）。面積 $A$、間隔 $d$ の平行板コンデンサー（$d$ は極板の大きさよりずっと小さい）を、電圧 $V$ の電池で充電しては放電することを、毎秒 $n$ 回くり返します。放電で流れ出す電荷は、平らにならして#strong[一定の電流] $I$ にしてから、1本の長い導線に流します。この導線は何度も折り返して、$N$ 本ずつの平行な2つの束にしてあり、$2 N$ 本のどれにも同じ電流 $I$ が流れます。1つの束の中では、電流の向きはそろっています。束の長さは $ell$、2つの束の間隔は $D$ です。

  測る力は2つです。1つは、電圧 $V$ で充電したコンデンサーの極板が引き合う力の大きさ $F_"e"$ です。もう1つは、2つの束が及ぼし合う力の大きさ $F_"m"$ です。間隔 $D$ の平行な長い導線に電流 $I_1$、$I_2$ が流れるとき、長さあたりの力の大きさが $mu_0 I_1 I_2 \/ (2 pi D)$ であることを使ってかまいません。$ell$ は $D$ よりずっと長く、束の太さは $D$ よりずっと細いとします。

  #zu([1], fig-exp, [実験のしくみ。左は、引き合う極板。右は、同じ電流が通る2つの束。束が引き合うか反発し合うかは、2つの束の電流の向きで決まる（図は同じ向きの場合）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$F_"e"$ と $F_"m"$ をそれぞれ求め、比が
      $ F_"m" / F_"e" = mu_0 epsilon_0 (N^2 n^2 A ell) / (pi D) $
      となることを示しなさい。],
    [(2)　$N = 200$、$n = 2.0 times 10^3$ 回/s、$A = 0.040$~m²、$ell = 0.50$~m、$D = 2.0$~cm の装置で、力の比 $F_"m" \/ F_"e"$ が $5.7 times 10^(-7)$ と測れたとします。$1 \/ sqrt(mu_0 epsilon_0)$ を求め、光の速さと比べなさい。],
    [(3)　(2) の装置で、$V = 2.0$~kV、$d = 2.0$~mm とします。$F_"e"$、$I$、$F_"m"$ を求めなさい。ここでは $epsilon_0 = 8.85 times 10^(-12) space "C"^2 "/(N·m"^2")"$ を使ってかまいません。この実験のどこが難しいか、また、力の比を大きくするには何を変えればよいかを答えなさい。],
    [(4)　(2) の計算に使った量をすべて挙げなさい。電荷の単位の大きさを別の決め方に変えても、同じ速さが出る理由を説明しなさい。],
  )
]
