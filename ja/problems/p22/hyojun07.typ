#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「一様に磁化した長い円柱」は限りなく長い場合、例題「一様に磁化した球」は一様な場。ここは長さが有限の磁石で、軸にそった B と H を描き、端での跳びと、中で H が逆を向く理由を問う。

// 図1：磁石の断面（軸を含む平面）。右向きが +z。縮尺は ℓ = 0.75a
#let fig-mag = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, l) = (0.95, 0.95 * 0.75)
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((-2.6, 0), (2.8, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.86, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  rect((-l, -a), (l, a), fill: c.green-l, stroke: (paint: c.green, thickness: 0.9pt))
  line((-l, 0), (l, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for y in (0.5, -0.5) {
    arr((-0.45, y), (0.45, y), color: c.purple, w: 1.2pt, s: 0.5)
  }
  content((0, 0.55), anchor: "south", lab(fill: c.purple)[$bold(M)$])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((-0.06, -0.04), anchor: "north-east", lab(size: 8pt)[O])
  // 寸法
  line((-l, -a - 0.25), (l, -a - 0.25), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((0, -a - 0.3), anchor: "north", lab[$2 ell$])
  line((l + 0.25, 0), (l + 0.25, a), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((l + 0.32, a / 2), anchor: "west", lab[$a$])
  line((l + 0.03, a), (l + 0.35, a), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([7], level: "hyojun", title: [棒磁石の中で、$B$ と $H$ は逆を向く], fuda: "22-6, 22-7, 19-5", time: [40分], types: ([作図], [説明]))[
  半径 $a$、長さ $2 ell$ の円柱の形をした磁石が、軸の向きに一様な磁化 $bold(M)$ をもっています（図1）。磁化は、まわりの磁場によらず固定されています。軸を $z$ 軸、磁石の真ん中を原点、$bold(M)$ の向きを $+z$ の向きとします。磁石の外は真空で、自由な電流はどこにもありません。

  #zu([1], fig-mag, [軸を含む平面で切った磁石。端の面は $z = -ell$ と $z = ell$ にある。])

  次の2つの式は、そのまま使ってかまいません。左は、半径 $a$ の円電流 $I$ が、軸の上の、円の中心から距離 $z$ の点につくる磁場の大きさ（向きは軸の向き）です。右は、あとで要る微分の結果です。
  $ B = (mu_0 I a^2) / (2 (a^2 + z^2)^(3\/2)), quad (upright(d)) / (upright(d) u) (u / (a^2 sqrt(a^2 + u^2))) = 1 / (a^2 + u^2)^(3\/2) $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　磁化電流が、どこを、どの向きに、どれだけ流れるかを答えなさい。また、軸の上の磁場が、次の式になることを示しなさい。
      $ B(z) = (mu_0 M) / 2 ((z + ell) / sqrt((z + ell)^2 + a^2) - (z - ell) / sqrt((z - ell)^2 + a^2)) $],
    [(2)　$ell = (3\/4) a$ とします。磁石の真ん中と、端の面の中心 $z = ell$ での $B$ は、$mu_0 M$ の何倍ですか。また、真ん中、端の面のすぐ内側、すぐ外側の、軸の上の $H$（$+z$ の向きを正とする）は、$M$ の何倍ですか（$sqrt(13) approx 3.61$）。],
    [(3)　(2) の磁石について、軸の上の $B \/ (mu_0 M)$ と $H \/ M$ のグラフを、1枚に描きなさい。],
    [(4)　$H$ を軸にそって $z = -infinity$ から $infinity$ まで積分すると0になることを、(1) の $B(z)$ を積分して確かめなさい。また、磁石の中で $bold(H)$ が $bold(M)$ と逆を向く理由を、$integral.cont bold(H) dot dif bold(r) = 0$ を使って説明しなさい。],
    [(5)　半径 $a$ を変えずに、長さをとても長くしたときと、とても短くしたときに、磁石の真ん中の $H$ はそれぞれ何に近づきますか。],
  )
]
