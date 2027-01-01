#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の例題「鎖のたるみ」と確認問題8.3 は、a と c が同じくらいの鎖の長さとたるみを、cosh と sinh の値から計算する。ここは張力を求めて定数 c の意味を読み、たるみが小さいときの、たるみ・余分な長さ・張力の関係を作って見積もる。

// 図1：同じ高さの2本の柱のあいだの電線（たるみは大きく描いた）。懸垂線 y = c cosh(x/c)、c = 3.4
#let fig-wire = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 4.0
  let cc = 6.0
  let Y(x) = cc * (calc.cosh(x / cc) - 1)
  let d = Y(a)
  let base = 1.0
  // 柱
  for s in (-1, 1) {
    rect((s * a - 0.09, -0.35), (s * a + 0.09, base + d + 0.12), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  }
  line((-a - 0.7, -0.35), (a + 0.7, -0.35), stroke: (paint: c.sub, thickness: 0.8pt))
  curve(x => (x, base + Y(x)), -a, a, stroke: (paint: c.blue, thickness: 1.6pt))
  line((-a, base + d), (a, base + d), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, base), radius: 0.07, fill: c.blue, stroke: none)
  content((0, base - 0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[最下点（$x = 0$）])
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((0.0, base + 0.09), (0.0, base + d), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((0.1, base + d * 0.6), anchor: "west", lab[たるみ $d$])
  line((-a, base + d + 0.42), (0, base + d + 0.42), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  line((0, base + d + 0.42), (a, base + d + 0.42), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((-a / 2, base + d + 0.5), anchor: "south", lab[$a$])
  content((a / 2, base + d + 0.5), anchor: "south", lab[$a$])
})

#problem([7], level: "hyojun", title: [電線は、なぜぴんと張れないのか], fuda: "12-8, 2-4", time: [30分], types: ([見積もり], [説明]))[
  $2 a$ だけ離れた、同じ高さの2本の柱のあいだに、電線が張ってあります（図1）。電線の 1 m あたりの質量を $rho$ とし、電線は、力では伸び縮みしない、自由に曲がるひもとみなします。まん中の最下点を $x = 0$ とすると、電線の形は懸垂線
  $ y = lambda + c cosh x / c $
  です（$y$ は鉛直上向き、$c$ と $lambda$ は長さの定数。使ってよい）。最下点から $x$ までの電線の長さは $s = c sinh (x \/ c)$ です。両端と最下点の高さの差 $d$ をたるみ、電線の長さ $ell$ と柱の間隔との差 $e = ell - 2 a$ を余分な長さと呼びます。$z$ が1よりずっと小さいとき、$cosh z approx 1 + z^2 \/ 2$、$sinh z approx z + z^3 \/ 6$ を使ってよいとします。

  #zu([1], fig-wire, [2本の柱のあいだに張った電線。たるみは、実際よりずっと大きく描いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　最下点から $x$ までの部分にはたらく力のつり合いから、張力 $N$ の水平の成分 $N_0$ が場所によらず $rho g c$ であることと、張力の大きさが $N = rho g c cosh (x \/ c)$ であることを示しなさい。定数 $c$ は、電線のどんな性質を表していますか。],
    [(2)　$a$ が $c$ よりずっと小さいとき、次の近似が成り立つことを示しなさい。
    $ d approx a^2 / (2 c), quad e approx (4 d^2) / (3 a), quad N_0 approx (rho g a^2) / (2 d) $],
    [(3)　$2 a = 200$~m、$rho = 1.5$~kg/m、$d = 4.0$~m、$g = 9.8 space "m/s"^2$ のとき、$c$、$N_0$、$e$ を見積もりなさい。$N_0$ は、電線の重さのおよそ何倍ですか。],
    [(4)　暑い日に、電線の温度が 30℃ 上がりました。この電線の長さは、1℃ 上がるごとに $1.2 times 10^(-5)$ 倍ずつのびるとします。たるみと $N_0$ は、いくらになりますか（長さは 200 m として計算してよい。$sqrt(21.4) approx 4.63$）。わずかなのびが大きなたるみになる理由と、電線を完全にまっすぐ（$d = 0$）には張れない理由も説明しなさい。],
  )
]
