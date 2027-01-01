#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「細いスリットを通ったレーザー光」・確認問題5.1 は、すき間の幅を暗い点の位置から求める。ここはすき間ではなく、さえぎる物。「髪の毛があるときの場＝ないときの場−同じ幅のスリットの場」を自分で示して、同じ模様になる理由と、さえぎったのに光がふえる向きがある理由を問う。(3) の太さは、波長からではなく、太さのわかっている針金の模様と比べて求める。

// 図1：上から見た図（縮尺は正しくない）。幅 2 mm の光の束の中に髪の毛。右のスクリーンに、中央の明るい部分（赤の帯）と、まわりの明暗（青）。暗いところは中央から 16 mm ごと
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xs = 6.2
  let g = 0.62 // 16 mm にあたる長さ
  rect((-1.8, -0.2), (xs, 0.2), fill: c.red-l, stroke: none)
  for y in (-0.13, 0, 0.13) { arr((-1.7, y), (-0.8, y), color: c.red, w: 0.8pt, s: 0.35) }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0, 0.3), anchor: "south", lab(size: 8pt)[髪の毛（太さ $a$）])
  content((-0.12, -0.3), anchor: "north-east", lab(size: 8pt, fill: c.red)[レーザー光（直径 2 mm）])
  line((xs, -2.15), (xs, 2.15), stroke: (paint: c.ink, thickness: 1.4pt))
  content((xs, 2.25), anchor: "south", lab(size: 8pt)[スクリーン])
  line((0, -1.0), (xs, -1.0), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((0, -0.12), (0, -1.12), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((xs / 2, -1.06), anchor: "north", lab(size: 8pt)[2.0 m])
  // スクリーンの上の明るさ（中央の外だけ）
  let f(y) = { let b = calc.pi * y / g; if calc.abs(b) < 1e-6 { 1.0 } else { calc.pow(calc.sin(b) / b, 2) } }
  for s in (1, -1) {
    curve(y => (xs + 0.06 + 1.5 * f(y), s * y), 0.2, 2.1, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
  }
  rect((xs + 0.03, -0.2), (xs + 0.2, 0.2), fill: c.red, stroke: none)
  for m in (1, 2, 3) {
    line((xs + 0.72, m * g), (xs + 0.86, m * g), stroke: (paint: c.sub, thickness: 0.5pt))
    content((xs + 0.92, m * g), anchor: "west", lab(size: 8pt, fill: c.sub)[暗い（#(16 * m) mm）])
  }
  line((xs + 1.72, 0), (xs + 1.95, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  line((xs + 0.2, 0), (xs + 1.95, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((xs + 2.0, 0), anchor: "west", lab(size: 8pt, fill: c.red)[中央の約 2 mm])
})

#problem([7], level: "kihon", title: [髪の毛の影で、太さを測る], fuda: "24-5, 10-5", time: [15分], types: ([説明],))[
  直径 2 mm の細いレーザー光（波長 650 nm）の中に、髪の毛を1本、光の束を横切るように置き、2.0 m 先のスクリーンを見ます（図1）。髪の毛がないとき、スクリーンで光が届くのは、中央の約 2 mm だけです。

  #zu([1], fig-k07, [髪の毛にそった向きから見た図（縮尺は正しくない）。右の青い線は、中央の約 2 mm の外での明るさを表す。])

  髪の毛の太さを $a$ とし、髪の毛にも光の進む向きにも垂直に $x$ 軸をとります。髪の毛のある面の各点を波源とみて、スクリーンの点 P の電場を、各点からの波の和
  $ E("P") prop integral A(x) ee^(ii k r(x)) dif x $
  で表します。$A(x)$ は、光が通る点では届いた光の振幅、さえぎられた点では0です。$r(x)$ は点 $x$ から P までの距離、$k$ は波数です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　髪の毛があるときの P の電場は、髪の毛がないときの電場から、「髪の毛と同じ場所にある幅 $a$ のスリットだけを光が通るときの電場」を引いたものになることを示しなさい。],
    [(2)　中央の約 2 mm の外では、髪の毛の模様の強度は、幅 $a$ のスリットの模様の強度と同じになることを示しなさい。],
    [(3)　スクリーンでは、中央から両側に 16 mm、32 mm、48 mm のところが暗くなっていました。髪の毛を太さ 0.10 mm の針金に取りかえると、暗いところは 13 mm、26 mm、39 mm に変わりました。2つの模様を比べて、波長の値を使わずに、髪の毛の太さ $a$ を求めなさい。幅 $a$ のスリットの模様は、遠くでは $a sin theta = m lambda$（$m = plus.minus 1, plus.minus 2, dots$）の向きで暗くなります。「遠く」とみてよい条件 $a^2 \/ lambda << 2.0$~m も確かめなさい。],
    [(4)　髪の毛は光をさえぎっただけなのに、中央の外には、置く前より明るいところができます。その理由を、重なりの言葉で説明しなさい。],
  )
]
