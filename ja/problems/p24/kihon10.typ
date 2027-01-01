#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2 は、幅 10 m のトンネルで AM ラジオの電波が 100 m でどれだけ減るかを数値で求める。ここは、減り方が振動数によらず形 ℓ/a だけで決まる設計の式にして必要な長さを逆算し、細長いすき間から電波がもれる理由を、断面の長いほうの辺で説明する。

// 図1：(a) 正面から見た窓（1辺 a の正方形の管をたばねたもの）。(b) 管1本を横から見た図。左から電波（赤）、管の長さ ℓ、振幅 e^{−πz/a}（橙）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.62
  let wall = (paint: c.ink, thickness: 1.0pt)
  for i in range(5) { line((i * a, 0), (i * a, 3 * a), stroke: wall) }
  for j in range(4) { line((0, j * a), (4 * a, j * a), stroke: wall) }
  line((0, -0.2), (a, -0.2), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((a / 2, -0.25), anchor: "north", lab(size: 8pt)[$a$])
  content((2 * a, -0.75), anchor: "north", lab(size: 8.5pt)[(a)　正面から見た窓])
  // (b)
  let ox = 5.4
  let A = 1.24
  let L = 3.6
  let y0 = 0.31
  line((ox, y0), (ox + L, y0), stroke: (paint: c.ink, thickness: 1.6pt))
  line((ox, y0 + A), (ox + L, y0 + A), stroke: (paint: c.ink, thickness: 1.6pt))
  for y in (0.3, 0.62, 0.94) { arr((ox - 1.1, y0 + y), (ox - 0.2, y0 + y), color: c.red, w: 0.9pt, s: 0.4) }
  content((ox - 1.18, y0 + A / 2), anchor: "east", lab(size: 8pt, fill: c.red)[電波])
  curve(z => (ox + z, y0 + A / 2 + 0.5 * calc.exp(-calc.pi * z / A)), 0, L, n: 100, stroke: (paint: c.orange, thickness: 1.1pt))
  curve(z => (ox + z, y0 + A / 2 - 0.5 * calc.exp(-calc.pi * z / A)), 0, L, n: 100, stroke: (paint: c.orange, thickness: 1.1pt))
  content((ox + 1.1, y0 + A / 2 + 0.33), anchor: "west", lab(size: 8pt, fill: c.orange)[振幅が減る])
  line((ox, -0.0), (ox + L, 0.0), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((ox + L / 2, -0.05), anchor: "north", lab(size: 8pt)[$ell$])
  line((ox + L + 0.2, y0), (ox + L + 0.2, y0 + A), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((ox + L + 0.28, y0 + A / 2), anchor: "west", lab(size: 8pt)[$a$])
  content((ox + L / 2, -0.75), anchor: "north", lab(size: 8.5pt)[(b)　管1本を横から見た図])
})

#problem([10], level: "kihon", title: [風は通し、電波は止める窓], fuda: "24-8, 2-2", time: [20分], types: ([見積もり], [説明]))[
  強い電波を使う機械に、空気は通すけれど、電波はもらさない換気口をつけます。そこで、断面が1辺 $a$ の正方形で、長さ $ell$ の金属の管をたくさんたばねて、窓にしました（図1）。

  #zu([1], fig-k10, [(a) 正方形の管をたばねた窓を正面から見た図。(b) 管1本を横から見た図。遮断振動数より低い電波は、管の中で減っていく。])

  管の壁は完全導体とみなします。角振動数 $omega$ の電波が管の中を進むとき、いちばん減りにくい $"TE"_10$ 波でも、遮断振動数 $f_upright(c) = c \/ (2 a)$ より低い振動数では、振幅が $ee^(-kappa z)$ で減ります（$z$ は管の入り口からの距離）。
  $ kappa = sqrt((pi / a)^2 - omega^2 / c^2) $
  管の入り口と出口ではね返る分は考えず、管の中での減り方だけを見積もります。$c = 3.00 times 10^8$~m/s とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　振動数が $f_upright(c)$ よりずっと低い電波は、管を通りぬけると、振幅が約 $ee^(-pi ell \/ a)$ 倍になることを示しなさい。],
    [(2)　振幅を $10^(-4)$ 倍以下にするには、管の長さ $ell$ は、辺 $a$ の何倍以上必要ですか（$ln 10 approx 2.303$ を使ってよい）。],
    [(3)　$a = 5.0$~mm の管の遮断振動数を求めなさい。振動数 2.45 GHz の電波に、(1) の近似を使ってよいことを確かめなさい。また、この窓を通して、機械の中を目で見られます。その理由を説明しなさい。],
    [(4)　機械の扉のふちに、幅 1 mm、長さ 10 cm の細長いすき間ができました。このすき間を、断面が 10 cm × 1 mm の導波管とみて、遮断振動数を求めなさい。「幅が 1 mm しかない細いすき間だから、2.45 GHz の電波はもれない」という考えが誤りである理由を説明しなさい。],
  )
]
