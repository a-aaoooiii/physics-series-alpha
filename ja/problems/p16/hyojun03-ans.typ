#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：楕円（反時計回り）と、軸を囲む小さな円（反時計回り）にはさまれた領域
#let fig-ell = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b, e) = (2.2, 1.2, 0.42)
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, 0), radius: (a, b), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: e, fill: white, stroke: (paint: c.orange, thickness: 1.2pt))
  line((-2.8, 0), (2.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6), (0, 1.7), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.86, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.76), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let q(u) = (a * calc.cos(u), b * calc.sin(u))
  arr(q(46deg), q(52deg), color: c.blue, w: 1.2pt)
  arr(q(226deg), q(232deg), color: c.blue, w: 1.2pt)
  arr((e * calc.cos(40deg), e * calc.sin(40deg)), (e * calc.cos(56deg), e * calc.sin(56deg)), color: c.orange, w: 1.2pt, s: 0.45)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((1.75, 0.95), anchor: "south-west", lab(fill: c.blue)[楕円])
  content((0.5, -0.12), anchor: "north-west", lab(fill: c.orange)[小さな円])
  content((-1.15, 0.12), anchor: "south", lab(size: 8.5pt)[$op("rot") bold(E) = bold(0)$])
})

// 図2：軸（黒い点）から見た、円の上の点の向き。(a) c < R、(b) c = R、(c) c > R
#let fig-angle = {
  let R = 0.85
  let panel(cc, body) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    circle((cc, 0), radius: R, stroke: (paint: c.blue, thickness: 1.1pt))
    line((cc - R - 0.5, 0), (cc + R + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt))
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    body
  })
  let ray(cc, t) = {
    import cetz.draw: *
    let p = (cc + R * calc.cos(t), R * calc.sin(t))
    line((0, 0), p, stroke: (paint: c.orange, thickness: 0.8pt))
    circle(p, radius: 0.05, fill: c.orange, stroke: none)
  }
  set text(size: 9pt)
  grid(columns: 3, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
    panel(0.4, { for t in (0deg, 60deg, 120deg, 180deg, 240deg, 300deg) { ray(0.4, t) } }),
    panel(R, {
      import cetz.draw: *
      let t = 70deg
      let p = (R + R * calc.cos(t), R * calc.sin(t))
      line((R, 0), p, stroke: (paint: c.blue, thickness: 0.8pt))
      ray(R, t)
      line((0, -1.0), (0, 1.0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
      curve(u => (R + 0.2 * calc.cos(u), 0.2 * calc.sin(u)), 0deg, t, n: 20, stroke: (paint: c.blue, thickness: 0.7pt))
      content((R + 0.24, 0.06), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$t$])
      curve(u => (0.34 * calc.cos(u), 0.34 * calc.sin(u)), 0deg, t / 2, n: 20, stroke: (paint: c.orange, thickness: 0.7pt))
      content((0.22, -0.06), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$t \/ 2$])
    }),
    panel(1.5, {
      import cetz.draw: *
      let s = calc.asin(R / 1.5)
      for g in (1, -1) {
        let l = calc.sqrt(1.5 * 1.5 - R * R)
        line((0, 0), (l * calc.cos(s), g * l * calc.sin(s)), stroke: (paint: c.orange, thickness: 0.8pt))
        circle((l * calc.cos(s), g * l * calc.sin(s)), radius: 0.05, fill: c.orange, stroke: none)
      }
    }),
    [(a) $c < R$], [(b) $c = R$], [(c) $c > R$],
    [1回転して $2 pi$], [半回転で $pi$], [行って戻って 0],
  )
}

#solution([3], level: "hyojun", title: [楕円を1周すると、積分が1つ解ける], aim: [渦の場の循環が、道の形でなく「軸を何周するか」で決まることを使って、定積分の値を求めること。定数を含む等式を、その定数で微分して、新しい積分を作ること。], fuda: "16-3, 16-4, 10-6", back: [第3節のストークスの定理、第4節の穴のある領域と渦の場、第10巻第6節の積分記号下の微分])[
  #plan[
    どの積分も、被積分関数だけを見ると複雑です。(1) と (3) では、渦の場を道の上に代入すると、ちょうどその被積分関数が出てきます。循環は、軸を含まない面でストークスの定理を使えば、計算の楽な小さな円の循環に置きかえられます。

    (2) の被積分関数の分母は、(1) の分母の2乗です。$1 \/ f$ を微分すると分母に $f^2$ が出るので、(1) の等式を $a$ と $b$ で微分します。
  ]
  #solve[
    #strong[(1)]　楕円の上で $bold(E) dot bold(r)'(t)$ を計算します。$bold(r)'(t) = (-a sin t, b cos t, 0)$ なので
    $ bold(E) dot bold(r)'(t) = ((-b sin t) (-a sin t) + (a cos t) (b cos t)) / (a^2 cos^2 t + b^2 sin^2 t) = (a b) / (a^2 cos^2 t + b^2 sin^2 t) $
    です。分子は $a b (sin^2 t + cos^2 t) = a b$ とまとまりました。楕円にそった循環は、$a b I$ です。

    次に、この循環の値を求めます。$z$ 軸の上では場が決まらないので、楕円の内側全体にはストークスの定理を使えません。そこで、楕円の中に収まる、原点を中心とする半径 $r_0$ の小さな円をとり、2つの道にはさまれた領域（図1の青い部分）に定理を使います。

    #zu([1], fig-ell, [楕円と、原点を中心とする小さな円。あいだの青い部分は $z$ 軸を含まず、どこでも回転が0。2つの道は、どちらも反時計回りに描いた。])

    領域を左に見てたどると、外側の楕円は反時計回り、内側の円は時計回りです。領域の中では回転が0なので、2つの線積分の和は0です。時計回りの線積分は、反時計回りの値の符号を変えたものなので
    $ (#text[楕円の循環]) - (#text[小さな円の循環]) = 0 $
    です。どちらも反時計回りの循環です。小さな円の上では、場の大きさは $1 \/ r_0$ で、いつも進む向きを向くので、循環は $(1 \/ r_0) times 2 pi r_0 = 2 pi$ です。楕円の循環 $a b I$ もこれに等しいので、次の値になります。
    $ a b I = 2 pi, quad I = (2 pi) / (a b) $
    #kotae[$I = 2 pi \/ (a b)$。]

    #strong[(2)]　$D = a^2 cos^2 t + b^2 sin^2 t$ と書きます。(1) は、$a$ と $b$ の関数としての等式
    $ integral_0^(2 pi) (dif t) / D = (2 pi) / (a b) $
    です。$a$、$b$ が正なら $D$ は0にならず、被積分関数はなめらかなので、積分記号の中で微分できます。まず、$b$ を止めて $a$ で微分します。$partial D \/ partial a = 2 a cos^2 t$ なので
    $ -integral_0^(2 pi) (2 a cos^2 t) / D^2 dif t = -(2 pi) / (a^2 b) $
    です。両辺を $-2 a$ で割ると、次の積分がわかります。
    $ integral_0^(2 pi) (cos^2 t) / D^2 dif t = pi / (a^3 b) $

    同じように、$a$ を止めて $b$ で微分します。$partial D \/ partial b = 2 b sin^2 t$ なので、$-2 b$ で割って
    $ integral_0^(2 pi) (sin^2 t) / D^2 dif t = pi / (a b^3) $
    です。2つを足すと、左辺の分子は $cos^2 t + sin^2 t = 1$ になり、$J$ が現れます。
    $ J = pi / (a^3 b) + pi / (a b^3) = (pi (a^2 + b^2)) / (a^3 b^3) $
    #kotae[$J = pi (a^2 + b^2) \/ (a^3 b^3)$。]

    #strong[(3)]　中心が $(c, 0)$ の円を、$x = c + R cos t$、$y = R sin t$ と表します。$t$ が増える向きは反時計回りです。$bold(r)'(t) = (-R sin t, R cos t, 0)$ なので、$bold(E) dot bold(r)'(t)$ の分子は
    $ R^2 sin^2 t + (c + R cos t) R cos t = R^2 + c R cos t $
    です。分母は $(c + R cos t)^2 + R^2 sin^2 t = R^2 + c^2 + 2 c R cos t$ です。つまり $K$ は、この円にそった渦の場の循環です。

    $c < R$ のとき、円は $z$ 軸を囲みます。(1) と同じく、軸を囲む小さな円の循環に等しいので、$K = 2 pi$ です。$c > R$ のとき、$z$ 軸は円の外にあります。円の内側のどこでも回転が0なので、円板にストークスの定理を使って、$K = 0$ です。

    $c = R$ のとき、円は $z$ 軸を通るので、ストークスの定理は使えません。被積分関数に直接 $c = R$ を入れます。
    $ (R^2 + R^2 cos t) / (2 R^2 + 2 R^2 cos t) = (R^2 (1 + cos t)) / (2 R^2 (1 + cos t)) = 1 / 2 quad (t != pi) $
    1点を除いて、いつも $1 \/ 2$ です。1点の値は積分に影響しないので、$K = (1 \/ 2) times 2 pi = pi$ です。

    3つの値は、軸から見た角で読めます。$z$ 軸のまわりの極座標の角を $alpha$ とすると、渦の場は $nabla alpha$ と書けるので、循環は、道をたどるあいだに $alpha$ が増えた量です（図2）。軸を囲む円では $alpha$ が1回転ぶん増え、軸が外にある円では増えたぶんだけ減ってもとに戻ります。

    軸を通る円では、円周角の定理から、$alpha$ が増える量は、中心から見た角 $t$ が増える量の半分です。だから被積分関数は $1 \/ 2$ です。点は $t = pi$ で軸を通り、そこで $alpha$ は接線の上向き（$pi \/ 2$）から下向き（$-pi \/ 2$）へとびます。除いた1点なので、このとびは数えません。$alpha$ が増える量は、$t = pi$ の前と後で $pi \/ 2$ ずつ、合わせてちょうど半回転です。

    #zu([2], fig-angle, [軸（黒い点）から見た、円の上の点の向き（橙）。(b) の破線は、軸を通る円の接線。])
    #kotae[$c < R$ では $K = 2 pi$、$c > R$ では $K = 0$、$c = R$ では $K = pi$。]
  ]
  #verify(
    unit: [$a$、$b$ を長さとすると、$I$ の被積分関数は 1/m² で、$2 pi \/ (a b)$ と合います。$J$ は 1/m⁴ で、$(a^2 + b^2) \/ (a^3 b^3)$ も m² ÷ m⁶ = 1/m⁴ です。$K$ には単位がありません。],
    limit: [$b = a$ とすると、楕円は円になり、$D = a^2$ は一定です。直接計算した $I = 2 pi \/ a^2$、$J = 2 pi \/ a^4$ は、(1) と (2) の式に $b = a$ を入れた値と一致します。$c = 0$ では、$K$ の被積分関数は1で、$2 pi$ です。],
    number: [$a = 2$、$b = 1$ では $I = pi approx 3.14$ です。1周を8等分した $t = 0, pi \/ 4, pi \/ 2, dots$ で被積分関数を求めると、$0.25$、$0.4$、$1$ がくり返し出てきます。8つの平均は $4.1 \/ 8 = 0.5125$ で、$2 pi$ をかけると約 3.22 です。粗い見積もりですが、近い値です。],
  )
  #pitfall[
    #slip([(1) を $u = tan t$ の置換積分で解き、0 とする], [原始関数 $(1 \/ (a b)) arctan((b \/ a) tan t)$ は、$t = 0$ と $t = 2 pi$ で同じ値です。ところが、$t = pi \/ 2$ と $3 pi \/ 2$ で $tan t$ が決まらず、原始関数がとんでいるので、差をとるだけでは正しい値になりません。], [被積分関数はいつも正なので、積分が0になるはずがありません。])
    #slip([(1) で、楕円の内側全体にストークスの定理を使い、回転が0だから循環も0とする], [楕円の内側には、場が決まらない $z$ 軸が通っています。定理は、面のどこでも場がなめらかなときのものです。], [これも $a b I = 0$ となり、被積分関数が正であることと合いません。])
    #slip([(3) で、$c > R$ でも $K = 2 pi$ とする], [道が円でも、軸を囲んでいなければ、軸から見た角は1周でもとに戻ります。], [$c$ を限りなく大きくすると、被積分関数は $(R \/ c) cos t$ に近づいて0になります。])
  ]
  #further[
    $a$ や $b$ でもう1回微分すれば、分母が3乗の積分も同じように求められます。「軸を囲むかどうかで値が決まる」積分は、第25巻第7節「コーシーの積分定理」と第25巻第10節「留数定理」で、もっと広い範囲の定積分を解く道具になります。
  ]
]
