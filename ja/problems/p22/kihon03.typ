#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.2 は点電荷と球殻、到達テスト2 は分極のほうを与えた板で、自由な電荷がない。ここは自由な電荷が板の中に体積で広がっている場合で、一様な誘電体の内部の一般の関係 ρ_b = −(1 − 1/ε_r)ρ_f を導き、D と ε0E を同じ図に描いて、跳ぶ場所を比べる。

// 図1：板（|x| < h、薄い緑）と、自由な電荷の層（|x| < w、赤の地に +）。図2 と同じく h = 2w で描く
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 0.8
  let h = 1.6
  let H = 0.95
  rect((-h, -H), (h, H), fill: c.green.lighten(82%), stroke: none)
  rect((-w, -H), (w, H), fill: c.red.lighten(78%), stroke: none)
  for x in (-h, h) { line((x, -H), (x, H), stroke: (paint: c.green, thickness: 0.9pt)) }
  for x in (-w, w) { line((x, -H), (x, H), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed")) }
  for i in range(4) { for j in range(4) {
    content((-0.6 + 0.4 * i, -0.69 + 0.46 * j), anchor: "center", text(size: 8pt, fill: c.red)[$+$])
  } }
  line((-3.0, -H - 0.3), (3.0, -H - 0.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.06, -H - 0.3), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (x, t) in ((-h, [$-h$]), (-w, [$-w$]), (0, [$0$]), (w, [$w$]), (h, [$h$])) {
    line((x, -H - 0.24), (x, -H - 0.36), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x, -H - 0.42), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((2.5, 0.4), anchor: "center", lab[真空])
  content((-2.5, 0.4), anchor: "center", lab[真空])
  content((0, H + 0.08), anchor: "south", lab(fill: c.red)[自由な電荷 $rho_upright(f)$])
  content((h + 0.1, -0.5), anchor: "west", lab(fill: c.green)[誘電体 $epsilon_upright(r)$])
})

#problem([3], level: "kihon", title: [電荷を埋めこんだ板：分極電荷はどこに現れるか], fuda: "22-2, 22-3, 17-5", time: [20分], types: ([作図], [説明]))[
  真空の中に、厚さ $2 h$ の広い誘電体の板（$abs(x) < h$）があります。誘電体は線形で等方、比誘電率 $epsilon_upright(r)$ は板の中のどこでも同じです。板の真ん中の層 $abs(x) < w$（$w < h$）にだけ、一様な密度 $rho_upright(f)$（正）の自由な電荷が埋めこまれています（図1）。ほかに自由な電荷はなく、板の端の効果は無視します。

  #zu([1], fig-k03, [板の断面。自由な電荷は、真ん中の層 $abs(x) < w$ にだけある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　一様で線形な誘電体の内部では、分極電荷の密度が、どこでも
    $ rho_upright(b) = -(1 - 1 / epsilon_upright(r)) rho_upright(f) $
    となることを示しなさい。自由な電荷のない $w < abs(x) < h$ の部分には、分極電荷はありますか。],
    [(2)　電束密度の $x$ 成分 $D$ と、電場の $x$ 成分 $E$ を、$x > 0$ の3つの部分（層の中、層の外で板の中、板の外）で求めなさい。$epsilon_upright(r) = 4$、$h = 2 w$ として、$D$ と $epsilon_0 E$ のグラフを、$0 <= x <= 3 w$ の範囲で同じ図に描きなさい。],
    [(3)　2つの面 $x = plus.minus h$ の分極電荷の面密度を求め、板の分極電荷の合計が0になることを確かめなさい。また、板の外の電場が、誘電体がなくて自由な電荷だけがあるときと同じになる理由を、分極電荷の言葉で説明しなさい。],
  )
]
