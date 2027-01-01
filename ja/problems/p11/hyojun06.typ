#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ2・例題「線密度が4倍の弦につなぐ」・確認問題8.1・8.2・到達テスト6 は、つなぎ目が1つで、反射の割合は振動数によらない。ここはつなぎ目が2つで、2つの反射波が打ち消し合うように、間の弦の線密度と長さを決める。反射の割合が振動数で変わる。

// 図1：間に弦2をはさんでつないだ3本の弦
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  let a = 3.9
  let b = 7.1
  let R = 11.0
  line((0, 0), (a, 0), stroke: (paint: c.blue, thickness: 0.9pt))
  line((a, 0), (b, 0), stroke: (paint: c.blue, thickness: 2.2pt))
  line((b, 0), (R, 0), stroke: (paint: c.blue, thickness: 4.2pt))
  for x in (a, b) {
    line((x, -0.85), (x, 0.95), stroke: st)
    circle((x, 0), radius: 0.09, fill: white, stroke: (paint: c.red, thickness: 1.2pt))
  }
  content((a / 2, -0.18), anchor: "north", lab(size: 8.5pt)[弦1（$rho_1$、$Z_1$）])
  content(((a + b) / 2, -0.18), anchor: "north", lab(size: 8.5pt)[弦2（$rho_2$、$Z_2$）])
  content(((b + R) / 2, -0.18), anchor: "north", lab(size: 8.5pt)[弦3（$rho_3$、$Z_3$）])
  arr((0.4, 0.72), (1.6, 0.72), color: c.orange, w: 1.0pt)
  content((1.7, 0.72), anchor: "west", lab(size: 8pt, fill: c.orange)[来る波])
  arr((1.6, 0.32), (0.4, 0.32), color: c.red, w: 1.0pt)
  content((1.7, 0.32), anchor: "west", lab(size: 8pt, fill: c.red)[はね返る波])
  arr((b + 1.0, 0.52), (b + 2.2, 0.52), color: c.orange, w: 1.0pt)
  content((b + 2.3, 0.52), anchor: "west", lab(size: 8pt, fill: c.orange)[進む波])
  line((a, -0.75), (b, -0.75), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content(((a + b) / 2, -0.82), anchor: "north", lab(size: 8.5pt)[$ell$])
  content((a, -0.9), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 0$])
  content((b, -0.9), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = ell$])
})

#problem([6], level: "hyojun", title: [間に1本はさんで、反射を消す], fuda: "11-4, 11-8, 2-7", time: [45分], types: ([長い計算],))[
  線密度の違う3本の弦を一直線につなぎ、同じ張力 $S$ で張ります（図1）。弦1（$x < 0$）は左へ、弦3（$x > ell$）は右へ、どこまでも長くのびています。弦 $i$（$i = 1, 2, 3$）の波のインピーダンスを $Z_i = sqrt(rho_i S)$、波の速さを $v_i$ とします。つなぎ目の質量は無視できます。傾きは小さく、重力は無視できます。

  #zu([1], fig-three, [弦1と弦3のあいだに、長さ $ell$ の弦2をはさむ。線の太さは、線密度の違いを表す。])

  弦1の左から、角振動数 $omega$ の正弦波が来ます。長い時間がたって、どの弦も角振動数 $omega$ で振動し続けているとき、複素表示の形は、来る波の複素振幅を $A$、$k_i = omega \/ v_i$ として、次のように書けます（$r, p, q, s$ は複素数の定数）。
  $ x < 0 : quad & A [upright(e)^(ii k_1 x) + r upright(e)^(-ii k_1 x)] upright(e)^(-ii omega t) \
  0 < x < ell : quad & A [p upright(e)^(ii k_2 x) + q upright(e)^(-ii k_2 x)] upright(e)^(-ii omega t) \
  x > ell : quad & A s upright(e)^(ii k_3 (x - ell)) upright(e)^(-ii omega t) $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つのつなぎ目で成り立つ条件を4つ書き、$r$ が次の式になることを示しなさい。
      $ r = (r_(1 2) + r_(2 3) upright(e)^(2 ii k_2 ell)) / (1 + r_(1 2) r_(2 3) upright(e)^(2 ii k_2 ell)), quad r_(i j) = (Z_i - Z_j) / (Z_i + Z_j) $],
    [(2)　$Z_1 != Z_3$ とします。反射が消える（$r = 0$）のは、$Z_2 = sqrt(Z_1 Z_3)$ で、しかも $ell$ が弦2での波長の $1 \/ 4$ の奇数倍のときだけであることを示しなさい。また、反射が消えるわけを、2つのつなぎ目ではね返る波の、道のりの差と位相で説明しなさい。],
    [(3)　$S = 40$~N、$rho_1 = 1.0 times 10^(-3)$~kg/m、$rho_3 = 16 times 10^(-3)$~kg/m とします。弦1と弦3を直接つないだときの反射率を求めなさい。次に、100~Hz の波の反射を消すために間にはさむ弦2の線密度と、いちばん短い長さを求めなさい。],
    [(4)　(3) で作った3本の弦に、200~Hz の波を送ります。反射率を求め、そうなる理由を位相の言葉で説明しなさい。100~Hz のほかに反射が消える振動数も答えなさい。],
  )
]
