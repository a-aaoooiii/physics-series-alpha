#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.2 は、1つの山をずらしても運動量の分布が変わらないことを示す。ここは離れた2つの山の重ね合わせで、ずらす位相の差が運動量の縞になる。縞が動いても平均が動かないこと（位置表示で計算）まで見る。

// 図1：|ψ|。右の山 f(x − d/2)、左の山 f(x + d/2) に位相。f は幅 d/2 の cos² の形
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 4.0
  let h = 1.15
  let f(x) = if calc.abs(x) < 0.25 { calc.pow(calc.cos(2 * calc.pi * x), 2) } else { 0 }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.0 * d, 0), (1.05 * d, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.05 * d + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -0.08), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.82), anchor: "south", lab(size: 8pt, fill: c.sub)[$|psi|$])
  line(..range(0, 81).map(i => { let u = -0.25 + 0.5 * i / 80; ((u + 0.5) * d, h * f(u)) }), stroke: (paint: c.blue, thickness: 1.3pt))
  line(..range(0, 81).map(i => { let u = -0.25 + 0.5 * i / 80; ((u - 0.5) * d, h * f(u)) }), stroke: (paint: c.orange, thickness: 1.3pt))
  content((0.5 * d, h + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$f(x - d \/ 2)$])
  content((-0.5 * d, h + 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[$ee^(ii alpha) f(x + d \/ 2)$])
  for (k, t) in ((-0.5, [$-d \/ 2$]), (0, [$0$]), (0.5, [$d \/ 2$])) {
    line((k * d, -0.06), (k * d, 0.06), stroke: st)
    content((k * d, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((-0.5 * d + 0.04, -0.72), (0.5 * d - 0.04, -0.72), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0, -0.8), anchor: "north", lab(size: 8pt, fill: c.sub)[$d$])
})

#problem([6], level: "kihon", title: [離れた2つの山の位相を、運動量の縞で読む], fuda: "40-6, 10-6", time: [20分], types: ([作図], [説明]))[
  $f(x)$ は、なめらかな実数の偶関数で、$|x| >= d \/ 4$ では0、$integral f^2 dif x = 1$ とします（$d > 0$）。この山を $plus.minus d \/ 2$ にずらして重ね合わせた状態
  $ psi(x) = 1 / sqrt(2) (f(x - d / 2) + ee^(ii alpha) f(x + d / 2)) $
  を考えます（図1、$alpha$ は実数）。運動量表示は、次の式で計算できます。
  $ chevron.l p|psi chevron.r = 1 / sqrt(2 pi ℏ) integral ee^(-ii p x \/ ℏ) psi(x) dif x $

  #zu([1], fig-k06, [離れた2つの山。左の山にだけ位相 $ee^(ii alpha)$ がかかっている（図は大きさ $|psi|$）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$psi$ は規格化されていて、$|psi(x)|^2$ がどの点でも $alpha$ によらないことを示しなさい。],
    [(2)　$f$ の運動量表示を $g(p)$ とします（$f$ が実数の偶関数なので、$g$ も実数の偶関数です）。次の式を示しなさい。
      $ |chevron.l p|psi chevron.r|^2 = g(p)^2 (1 + cos ((p d) / ℏ + alpha)) $
      $alpha = 0$ と $alpha = pi$ のときの $|chevron.l p|psi chevron.r|^2$ のおよその形を、$p = 0$ を中心とするゆるやかな山 $2 g(p)^2$ の中に描きなさい。となりあう縞の間隔はいくらですか。],
    [(3)　$alpha$ を変えると、縞は横にずれます。ところが、運動量の期待値 $chevron.l p chevron.r$ は、$alpha$ がいくつでも0です。このことを、位置表示の積分 $integral psi^* (-ii ℏ psi') dif x$ で示しなさい。],
    [(4)　粒子が電子で、$d = 1.0$~μm だとします。となりあう縞の間隔を、運動量と速さの両方で求めなさい（$ℏ = 1.055 times 10^(-34)$~J·s、電子の質量は $9.11 times 10^(-31)$~kg）。$alpha = 0$ と $alpha = pi$ の状態を、位置の測定では見分けられず、運動量の測定なら見分けられることを、(1) と (2) から説明しなさい。],
  )
]
