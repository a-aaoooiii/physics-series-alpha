#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：窓 S2 の4つの頂点を原点から見た角（±a と ±π/4）と、辺ごとの流れの出入り
#let fig-k06b = cetz.canvas(length: 1.7cm, {
  import cetz.draw: *
  line((-0.3, 0), (3.75, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15), (0, 1.15), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.8, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  rect((1, -1), (3, 1), stroke: (paint: c.orange, thickness: 1.3pt), fill: c.orange-l)
  for p in ((1, 1), (3, 1), (1, -1), (3, -1)) { line((0, 0), p, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed")) }
  let a = calc.atan(1 / 3)
  arc((0, 0), start: 0deg, stop: a, radius: 0.78, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt))
  arc((0, 0), start: a, stop: 45deg, radius: 0.62, anchor: "origin", stroke: (paint: c.purple, thickness: 0.8pt))
  content((0.82, 0.13), anchor: "west", lab(size: 8pt, fill: c.blue)[$a$])
  content((0.36, 0.8), anchor: "south", lab(size: 8pt, fill: c.purple)[$pi \/ 4 - a$])
  arr((0.72, -0.18), (1.24, -0.31), color: c.green, w: 1.5pt, s: 0.65)
  arr((2.78, 0.2), (3.42, 0.246), color: c.green, w: 1.5pt, s: 0.65)
  arr((1.7, 0.84), (2.08, 1.2), color: c.green, w: 1.5pt, s: 0.65)
  arr((1.7, -0.84), (2.08, -1.2), color: c.green, w: 1.5pt, s: 0.65)
  content((1.3, -0.31), anchor: "west", lab(size: 8pt, fill: c.green)[入る 25%])
  content((3.12, 0.36), anchor: "south-west", lab(size: 8pt, fill: c.green)[出る 10.2%])
  content((2.12, 1.2), anchor: "west", lab(size: 8pt, fill: c.green)[出る 7.4%])
  content((2.12, -1.2), anchor: "west", lab(size: 8pt, fill: c.green)[出る 7.4%])
})

#solution([6], level: "kihon", title: [四角い窓を通り抜ける流れ], aim: [$dif z \/ z$ の積分を「原点から見た角の増え方」と読み、囲まない窓で0になるしくみを、入る量と出る量で見ること。], fuda: "25-6, 25-7", back: [第6節の複素積分と $integral.cont dif z \/ z$、第7節の循環と流束])[
  #plan[(1) は、右の辺だけを直接計算して、残りの3辺は回転で済ませます。(2) は、$z$ を長さ $r$ と角 $theta$ に分けると、$dif z \/ z$ が $r$ の部分と $theta$ の部分に分かれることを使います。これがわかれば、(3) では積分をせずに、頂点までの距離と角を読むだけになります。]
  #solve[
    #strong[(1)]　$z = 1 + ii y$ では $dif z = ii dif y$ で、$y$ は $-1$ から $1$ まで動きます。分母と分子に $1 - ii y$ をかけて、実部と虚部に分けます。
    $ integral (dif z) / z = integral_(-1)^1 (ii (1 - ii y)) / (1 + y^2) dif y = integral_(-1)^1 y / (1 + y^2) dif y + ii integral_(-1)^1 (dif y) / (1 + y^2) $
    1つ目の積分は、中身が奇関数なので0です。2つ目の積分は、原始関数が $arctan y$ なので、$pi \/ 4 + pi \/ 4 = pi \/ 2$ です。合わせて $ii pi \/ 2$ になります。

    $90 degree$ の回転は $ii$ をかけることです。$z$ を $ii z$ に置きかえても
    $ (dif (ii z)) / (ii z) = (dif z) / z $
    と変わらないので、上の辺（右の辺を $90 degree$ 回したもの）の積分も $ii pi \/ 2$ です。同じように、左の辺も下の辺も $ii pi \/ 2$ なので、1周の積分は4倍の $2 pi ii$ です。
    #kotae[右の辺は $ii pi \/ 2$、1周は $2 pi ii$。]

    #strong[(2)]　曲線の上で、$z = r ee^(ii theta)$ の $r$ と $theta$ が少しずつ変わるとします。積の微分から
    $ dif z = ee^(ii theta) dif r + ii r ee^(ii theta) dif theta, quad (dif z) / z = (dif r) / r + ii dif theta $
    です。右の式を $upright(P)$ から $upright(Q)$ まで足し合わせると、$1 \/ r$ の原始関数は $ln r$ なので、次のようになります。
    $ integral_upright(P)^upright(Q) (dif z) / z = ln r_upright(Q) / r_upright(P) + ii (theta_upright(Q) - theta_upright(P)) $
    #kotae[$dif z \/ z = upright(d) r \/ r + ii dif theta$ を足し合わせて、実部は $ln(r_upright(Q) \/ r_upright(P))$、虚部は角の増え方。]

    #strong[(3)]　4つの頂点の、原点からの距離と偏角は次のとおりです（図2）。
    $ 3 plus.minus ii: quad r = sqrt(10), quad theta = plus.minus a, quad quad quad 1 plus.minus ii: quad r = sqrt(2), quad theta = plus.minus pi / 4 $
    $S_2$ は原点を囲まず、$x > 0$ の側にあるので、$theta$ は $-pi \/ 4$ から $pi \/ 4$ のあいだだけを動きます。辺ごとに (2) を使います。$ln(sqrt(2) \/ sqrt(10)) = -(1 \/ 2) ln 5$ です。
    #align(center, table(columns: 3, align: (left, center, center), inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [辺], [角の動き], [積分],
      [右（$3 - ii$ から $3 + ii$）], [$-a$ から $a$], [$2 a ii$],
      [上（$3 + ii$ から $1 + ii$）], [$a$ から $pi \/ 4$], [$-(1 \/ 2) ln 5 + ii (pi \/ 4 - a)$],
      [左（$1 + ii$ から $1 - ii$）], [$pi \/ 4$ から $-pi \/ 4$], [$-ii pi \/ 2$],
      [下（$1 - ii$ から $3 - ii$）], [$-pi \/ 4$ から $-a$], [$+(1 \/ 2) ln 5 + ii (pi \/ 4 - a)$],
    ))
    実部は、上と下の $ln 5$ が打ち消し合って0です。虚部は $2 a + 2 (pi \/ 4 - a) - pi \/ 2 = 0$ です。角は、もとの頂点に戻るまでに、増えた分だけ減ります。
    #kotae[右 $2 a ii$、上 $-(1 \/ 2) ln 5 + ii (pi \/ 4 - a)$、左 $-ii pi \/ 2$、下 $(1 \/ 2) ln 5 + ii (pi \/ 4 - a)$。和は0。]

    #zu([2], fig-k06b, [原点から見た窓 $S_2$。それぞれの辺を通る流束は、原点からその辺を見込む角に等しい。割合は、湧き出す量 $2 pi$ に対するもの。])

    #strong[(4)]　虚部は、外へ出ていく流束です。左の辺だけが負なので、流れは左の辺から入り、ほかの3辺から出ていきます。量を $2 pi$ で割ります。
    $ "左": (pi \/ 2) / (2 pi) = 1 / 4, quad "右": (2 a) / (2 pi) = a / pi approx 0.102, quad "上と下": (pi \/ 4 - a) / (2 pi) = 1 / 8 - a / (2 pi) approx 0.074 $
    出ていく量の合計は $10.2 + 7.4 + 7.4 = 25.0$% で、入る量25%と同じです。$S_2$ の中には湧き出しがないので、入った水は、たまることも増えることもなく、そっくり出ていきます。だから、1周で数えると0になります。
    #kotae[左の辺から25%が入り、右の辺から約10.2%、上と下の辺から約7.4%ずつ出る。中に湧き出しがないので、入る量と出る量が等しい。]
  ]
  #verify(
    limit: [窓 $S_2$ を右へ遠くずらすと、原点から見込む角はどの辺でも0に近づきます。入る量も出る量も0に近づき、1周の積分は0のままです。],
    other: [上の辺を直接計算します。$z = x + ii$ で、$1 \/ (x + ii) = (x - ii) \/ (x^2 + 1)$ です。$x$ を3から1まで動かすと、実部は $(1 \/ 2)(ln 2 - ln 10) = -(1 \/ 2) ln 5$、虚部は $arctan 3 - pi \/ 4$ です。$arctan 3 = pi \/ 2 - a$ なので、虚部は $pi \/ 4 - a$ で、(3) と一致します。],
  )
  #pitfall[
    #slip([$S_2$ の左の辺を、(1) と同じ $+ii pi \/ 2$ とする], [同じ線分ですが、$S_1$ では上向きに、$S_2$ では下向きにたどります。向きが逆なので、符号が変わります。], [4辺の和が $ii pi$ になり、0になりません。])
    #slip([実部の $-(1 \/ 2) ln 5$ を「上の辺から入る量」と読む], [実部は、流れの、辺に沿った成分を足したもの（循環の一部）です。上の辺では、右上へ向かう流れに逆らって左へたどるので、負になります。辺を横切る量は、虚部です。], [流れは原点から離れる向きなので、上の辺では必ず上へ、つまり外へ横切ります。])
  ]
  #further[原点のまわりを反時計回りに $n$ 回まわって戻る閉じた曲線なら、角の増え方は $2 pi n$ なので、$integral.cont dif z \/ z = 2 pi ii n$ です。形にも大きさにもよりません。]
]
