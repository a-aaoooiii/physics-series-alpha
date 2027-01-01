#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：C1（上の段）と C2（下の段）。左が z 平面、右が w = 1/z の平面。番号 1〜4 は、z がたどる順。色の部分は円の内側と、その行き先
#let k02-circ(cx, r, dir, col, s, at: (45deg, 225deg)) = {
  import cetz.draw: *
  circle((cx * s, 0), radius: r * s, stroke: (paint: col, thickness: 1.2pt))
  // 進む向きの矢印（円の上に短い弧を重ねる）
  for t in at {
    let d = 14deg * dir
    arc((cx * s, 0), start: t - d, stop: t + d, radius: r * s, anchor: "origin", stroke: (paint: col, thickness: 1.2pt), mark: (end: "stealth", fill: col, scale: 0.55))
  }
}
#let k02-pt(x, y, n, s, dx, dy, anc) = {
  import cetz.draw: *
  circle((x * s, y * s), radius: 0.055, fill: c.ink, stroke: none)
  content((x * s + dx, y * s + dy), anchor: anc, lab(size: 8pt)[#n])
}
#let k02-ax(x0, x1, y0, y1, xl, yl) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0, 0), (x1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0), (0, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
  content((0, y1 + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
}
#let k02-x(x, s, col) = {
  import cetz.draw: *
  let d = 0.08
  line((x * s - d, -d), (x * s + d, d), stroke: (paint: col, thickness: 1.2pt))
  line((x * s - d, d), (x * s + d, -d), stroke: (paint: col, thickness: 1.2pt))
}
#let fig-k02 = {
  let (s, q) = (0.92, 2.55)
  let z1 = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    circle((2 * s, 0), radius: s, fill: c.blue-l, stroke: none)
    k02-ax(-0.5, 3.45, -1.15, 1.15, [$x$], [$y$])
    k02-circ(2, 1, 1, c.blue, s)
    k02-pt(3, 0, [1], s, 0.07, 0.05, "south-west")
    k02-pt(2, 1, [2], s, 0, 0.09, "south")
    k02-pt(1, 0, [3], s, -0.07, 0.05, "south-east")
    k02-pt(2, -1, [4], s, 0, -0.09, "north")
    k02-x(2, s, c.red)
    content((2 * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.red)[中心 $2$])
  })
  let w1 = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    circle((2 / 3 * q, 0), radius: q / 3, fill: c.blue-l, stroke: none)
    k02-ax(-0.5, 3.1, -1.15, 1.15, [$u$], [$v$])
    k02-circ(2 / 3, 1 / 3, 1, c.blue, q, at: (75deg, 285deg))
    k02-pt(1 / 3, 0, [1], q, -0.07, 0.05, "south-east")
    k02-pt(2 / 5, -1 / 5, [2], q, -0.06, -0.06, "north-east")
    k02-pt(1, 0, [3], q, 0.07, 0.05, "south-west")
    k02-pt(2 / 5, 1 / 5, [4], q, -0.06, 0.06, "south-east")
    k02-x(0.5, q, c.red)
    content((0.5 * q + 0.02, 0.12), anchor: "south", lab(size: 8pt, fill: c.red)[$1 \/ 2$])
    circle((2 / 3 * q, 0), radius: 0.055, fill: c.blue, stroke: none)
    content((2 / 3 * q + 0.04, -0.09), anchor: "north", lab(size: 8pt, fill: c.blue)[$2 \/ 3$])
  })
  let s2 = 0.72
  let z2 = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    circle((s2, 0), radius: 2 * s2, fill: c.orange-l, stroke: none)
    k02-ax(-1.2, 2.75, -1.7, 1.7, [$x$], [$y$])
    k02-circ(1, 2, 1, c.orange, s2)
    k02-pt(3, 0, [1], s2, 0.07, 0.05, "south-west")
    k02-pt(1, 2, [2], s2, 0.02, 0.09, "south")
    k02-pt(-1, 0, [3], s2, -0.07, 0.05, "south-east")
    k02-pt(1, -2, [4], s2, 0.02, -0.09, "north")
  })
  let q2 = 1.75
  let w2 = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((-2.25, -1.55), (1.15, 1.55), fill: c.orange-l, stroke: none)
    circle((-q2 / 3, 0), radius: 2 * q2 / 3, fill: white, stroke: none)
    k02-ax(-2.4, 1.3, -1.7, 1.7, [$u$], [$v$])
    k02-circ(-1 / 3, 2 / 3, -1, c.orange, q2, at: (100deg, 260deg))
    k02-pt(1 / 3, 0, [1], q2, 0.07, 0.05, "south-west")
    k02-pt(1 / 5, -2 / 5, [2], q2, 0.07, -0.05, "north-west")
    k02-pt(-1, 0, [3], q2, -0.07, 0.05, "south-east")
    k02-pt(1 / 5, 2 / 5, [4], q2, 0.07, 0.05, "south-west")
  })
  grid(columns: 2, column-gutter: 14mm, row-gutter: (5pt, 13pt, 5pt), align: center + horizon,
    z1, w1,
    text(size: 8.5pt)[$C_1$（反時計回り）], text(size: 8.5pt)[$C_1$ の像（反時計回り）],
    z2, w2,
    text(size: 8.5pt)[$C_2$（反時計回り）], text(size: 8.5pt)[$C_2$ の像（時計回り）])
}

#solution([2], level: "kihon", title: [$1 \/ z$ で円を写す：中心と内側はどこへ行くか], aim: [$1 \/ z$ が円を円へ写すことを共役を使って示し、原点を囲むかどうかで、内側の行き先と回る向きが変わることをつかむこと。], fuda: "25-2", back: [第2節の $1 \/ z$ の写像])[
  #plan[円の式を $z$ と $overline(z)$ で書くと、両辺を $z overline(z)$ で割るだけで、$w = 1 \/ z$ と $overline(w) = 1 \/ overline(z)$ の式に変わります。内側の行き先は、同じ割り算を不等式ですれば決まります。回る向きは、4つの点の像を順に並べ、内側が左右のどちらにあるかで確かめます。]
  #solve[
    #strong[(1)]　$abs(z - 2)^2 = (z - 2)(overline(z) - 2)$ を展開すると、$z overline(z) - 2 (z + overline(z)) + 4$ です。これが1に等しいので、1を左辺へ移して
    $ z overline(z) - 2 (z + overline(z)) + 3 = 0 $
    です。$C_1$ は原点を通らないので、$z overline(z) = abs(z)^2$ は0ではなく、割ってかまいません。$1 \/ z = w$、$1 \/ overline(z) = overline(w)$ なので、$(z + overline(z)) \/ (z overline(z)) = overline(w) + w$ となり
    $ 1 - 2 (w + overline(w)) + 3 w overline(w) = 0 $
    です。両辺を3で割り、円の式 $abs(w - b)^2 = w overline(w) - b (w + overline(w)) + b^2$（$b$ は実数）と見比べます。$b = 2 \/ 3$ とすると
    $ abs(w - 2 / 3)^2 = (2 / 3)^2 - 1 / 3 = 1 / 9 $
    です。逆に、この円の上の点 $w$ は0でないので（原点は、中心から $2 \/ 3$ 離れていて円の外です）、$z = 1 \/ w$ とおいて計算を逆にたどると、$z$ は $C_1$ の上にあります。だから、像はこの円の全体です。
    #kotae[$C_1$ の像は、中心 $2 \/ 3$、半径 $1 \/ 3$ の円。]

    #strong[(2)]　$z = 2$ の像は $w = 1 \/ 2$ です。像の円の中心 $2 \/ 3$ とは違います。$1 \/ z$ は、原点に近いところほど大きく引き伸ばすので、中心の像は、像の円の中心からずれるのです。

    $C_2$ も同じように進めます。$(z - 1)(overline(z) - 1) = 4$ を展開すると $z overline(z) - (z + overline(z)) - 3 = 0$ です。$z overline(z)$ で割って
    $ 1 - (w + overline(w)) - 3 w overline(w) = 0 $
    です。両辺を $-3$ で割ると $w overline(w) + (w + overline(w)) \/ 3 - 1 \/ 3 = 0$ で、今度は $b = -1 \/ 3$ です。
    $ abs(w + 1 / 3)^2 = (1 / 3)^2 + 1 / 3 = 4 / 9 $
    この円も原点を通らない（原点は中心から $1 \/ 3$ のところ）ので、(1) と同じように逆にたどれて、像は円の全体です。
    #kotae[$z = 2$ の像は $1 \/ 2$ で、像の中心 $2 \/ 3$ ではない。$C_2$ の像は、中心 $-1 \/ 3$、半径 $2 \/ 3$ の円。]

    #strong[(3)]　$C_1$ の内側は $abs(z - 2)^2 < 1$、つまり $z overline(z) - 2 (z + overline(z)) + 3 < 0$ です。正の数 $z overline(z)$ で割り、さらに正の数3で割るので、不等号の向きは変わりません。(1) と同じ計算で $abs(w - 2 \/ 3)^2 < 1 \/ 9$ となり、像の円の内側です。

    $C_2$ の内側（原点を除く）は $z overline(z) - (z + overline(z)) - 3 < 0$ です。$z overline(z)$ で割るまでは同じですが、次に#strong[負の数] $-3$ で割るので、不等号の向きが逆になります。結果は $abs(w + 1 \/ 3)^2 > 4 \/ 9$ で、像の円の外側です。
    #kotae[$C_1$ の内側は、像の円の内側へ。$C_2$ の内側（原点を除く）は、像の円の外側へ。]

    #strong[(4)]　$1 \/ z = overline(z) \/ abs(z)^2$ で、4つの点の像を順に求めます。
    $ C_1: quad 1 / 3, quad (2 - ii) / 5, quad 1, quad (2 + ii) / 5 $
    $ C_2: quad 1 / 3, quad (1 - 2 ii) / 5, quad -1, quad (1 + 2 ii) / 5 $
    $C_1$ の像は、左の端、下、右の端、上の順に進むので、反時計回りです。$C_2$ の像は、右の端、下、左の端、上の順に進むので、時計回りです（図1）。

    向きの違いは、左側に何があるかで説明できます。$z$ は反時計回りに進むので、円の内側をいつも左に見ています。$1 \/ z$ は小さな図形を裏返さないので、左側にあった部分は、像でも左側にあります。

    $C_1$ では、内側が像の円の内側へ写るので、像の点は円の内側を左に見て進みます。これは反時計回りです。$C_2$ では、内側が像の円の#strong[外側]へ写るので、像の点は円の外側を左に見て進みます。これは時計回りです。
    #kotae[$C_1$ の像は反時計回り、$C_2$ の像は時計回り。左に見ている部分が、$C_1$ では像の内側へ、$C_2$ では像の外側へ写るから。]

    #zu([1], fig-k02, [$w = 1 \/ z$ による2つの円の像。数字1〜4は $z$ がたどる順、色の部分は円の内側と、その行き先。上の段の赤い印は、$C_1$ の中心 $2$ と、その像 $1 \/ 2$。])
  ]
  #verify(
    limit: [中心が実軸の上の点 $c$ で、半径が $rho$ の円でも、原点を通らなければ（$c^2 != rho^2$）、同じ計算ができます。像の中心は $c \/ (c^2 - rho^2)$ です。$c = 2$、$rho = 1$ で $2 \/ 3$、$c = 1$、$rho = 2$ で $-1 \/ 3$ に戻ります。$rho -> 0$ では $1 \/ c$ に近づき、とても小さな円なら、中心はほぼ中心へ写ります。],
    number: [$C_1$ では、$2 + ii$ の像から中心 $2 \/ 3$ を引くと $(-4 - 3 ii) \/ 15$ で、大きさは $1 \/ 3$ です。$C_2$ では、$1 + 2 ii$ の像から中心 $-1 \/ 3$ を引くと $(8 - 6 ii) \/ 15$ で、大きさは $2 \/ 3$ です。どちらも半径と一致します。],
  )
  #pitfall[
    #slip([像の円の中心を、中心の像 $1 \/ 2$ とする], [円が円に写るからといって、中心が中心に写るとは限りません。], [$z = 1$、$3$ の像 $1$、$1 \/ 3$ が、$1 \/ 2$ から等しい距離になりません。])
    #slip([$C_2$ の式を $-3$ で割るとき、$w + overline(w)$ の符号を変え忘れる], [左辺のすべての項を $-3$ で割るので、$-(w + overline(w))$ は $+(w + overline(w)) \/ 3$ になります。], [像が、中心 $1 \/ 3$、半径 $2 \/ 3$ の円になります。この円は、$z = -1$ の像 $w = -1$ を通りません。])
    #slip([「裏返らないから、回る向きも変わらない」とする], [裏返らないのは、点のすぐそばの小さな図形です。円を回る向きは、左に見ている側が像の円の内側か外側かで決まります。], [$C_2$ の4つの点の像を順に並べると、時計回りだとわかります。])
  ]
  #further[円が原点を通るときは、像は円ではなく直線です。たとえば円 $abs(z - 1) = 1$ の式は $z overline(z) - (z + overline(z)) = 0$ です。$z overline(z)$ で割ると $w + overline(w) = 1$ となり、これは直線 $op("Re") w = 1 \/ 2$ です。]
]
