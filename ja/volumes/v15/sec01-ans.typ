#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 解答1.1 (1) の図：4つの点での A = (x, -y, 0)。本文の図1.1と同じく、どの矢印も同じ割合（0.5 倍）で短くして描く
#let fig-ans11 = cetz.canvas(length: 1.4cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.85, 0), (1.95, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.01, 0), anchor: "west", text(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.81), anchor: "south", text(size: 8pt, fill: c.sub)[$y$])
  // 目盛り
  for p in ((1, 0), (-1, 0)) {
    line((p.at(0), -0.05), (p.at(0), 0.05), stroke: st)
  }
  line((-0.05, 1), (0.05, 1), stroke: st)
  content((1, -0.09), anchor: "north", text(size: 8pt, fill: c.sub)[$1$])
  content((-1, -0.09), anchor: "north", text(size: 8pt, fill: c.sub)[$-1$])
  content((-0.09, 1), anchor: "east", text(size: 8pt, fill: c.sub)[$1$])
  for (p, v) in (((1, 0), (1, 0)), ((0, 1), (0, -1)), ((1, 1), (1, -1)), ((-1, 1), (-1, -1))) {
    circle(p, radius: 0.04, fill: c.ink, stroke: none)
    arr(p, (p.at(0) + 0.5 * v.at(0), p.at(1) + 0.5 * v.at(1)), color: c.orange, w: 1pt)
  }
})

#ans-chapter([第1節　場])

#answer("s1.1", [1.1], aim: [成分の式から矢印の向きと大きさを読むこと。流線を「接線ベクトルが場と同じ向きの曲線」として確かめる手順を、自分の手でたどること。])[
  #strong[(1)]　$bold(A) = (x, -y, 0)$ に座標を入れます。大きさは
  $ |bold(A)| = sqrt(x^2 + (-y)^2) = sqrt(x^2 + y^2) $
  で、原点からの距離に等しくなります。
  #align(center, table(
    columns: 5,
    align: center,
    inset: (x: 9pt, y: 6pt),
    [点], [$(1, 0, 0)$], [$(0, 1, 0)$], [$(1, 1, 0)$], [$(-1, 1, 0)$],
    [$bold(A)$], [$(1, 0, 0)$], [$(0, -1, 0)$], [$(1, -1, 0)$], [$(-1, -1, 0)$],
    [大きさ $|bold(A)|$], [$1$], [$1$], [$sqrt(2)$], [$sqrt(2)$],
    [向き], [右], [下], [右下], [左下],
  ))
  矢印は、根元をそれぞれの点に置き、長さを $1 : 1 : sqrt(2) : sqrt(2)$ の比にして描きます。下の図では、本文の図1.1と同じように、どの矢印も同じ割合で短くしています。
  #align(center, fig-ans11)
  $y$ 軸の上では矢印が原点のほうへ向かい、$x$ 軸の上では原点から離れる向きを向きます。$y$ 軸の方向から流れ込み、$x$ 軸の方向へ流れ出ていく形の場です。

  #strong[(2)]　$C != 0$ なので、曲線 $x y = C$ の上では $x != 0$ です。そこで $x = t$、$y = C \/ t$（$t != 0$）と表すと、曲線の全体をたどれます。$t > 0$ が $x > 0$ の部分、$t < 0$ が $x < 0$ の部分です。接線ベクトルは、成分ごとに $t$ で微分して
  $ (dif bold(r))/(dif t) = (1, -C/t^2, 0) $
  です。いっぽう、この曲線の上の点 $(x, y, 0) = (t, C \/ t, 0)$ での場は
  $ bold(A) = (x, -y, 0) = (t, -C/t, 0) = t (1, -C/t^2, 0) = t (dif bold(r))/(dif t) $
  です。
  #colbreak()
  #strong[確認問題 1.1　解答の続き]

  - $t > 0$ の部分（$x > 0$）では、$bold(A)$ は $dif bold(r) \/ upright(d) t$ の正の数倍なので、同じ向きです。
  - $t < 0$ の部分（$x < 0$）では、負の数倍なので逆向きです。けれども、$t$ が減る向きにたどれば同じ向きになります。

  よって、双曲線 $x y = C$ のどちらの部分も流線です。なお、$C = 0$ のときの $x y = 0$ は、$x$ 軸と $y$ 軸です。

  原点を除いた4本の半直線が、それぞれ流線になります。場が 0 の原点は、どの流線にも含まれません。

  別の表し方もあります。指数関数（第2巻第2節）を使って $bold(r)(t) = (a ee^t, b ee^(-t), 0)$（$a b = C$）と表すと、$dif bold(r) \/ upright(d) t = (a ee^t, -b ee^(-t), 0)$ が、その点の $bold(A)$ とぴったり等しくなります。

  $a$ と $b$ を同じ符号にとると $C > 0$ の2つの部分を、逆の符号にとると $C < 0$ の2つの部分を表せます。

  別の確かめ方もあります。$x y$ 平面の上で考えると、曲線 $x y = C$ は、スカラー場 $g = x y$ の等高線です。

  勾配 $nabla g = (y, x, 0)$ は、この曲線の上では $bold(0)$ でないので、等高線に垂直です。だから、$bold(A)$ が $nabla g$ に垂直なら、$bold(A)$ は等高線の接線の向きを向いています。

  内積（0 なら2つのベクトルは直交。第4巻第2節）を計算すると
  $ bold(A) dot nabla g = x dot y + (-y) dot x + 0 = 0 $
  で、確かに垂直です。
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [勾配が等高線に垂直だという性質を使って、2つの曲線の群が直交することを、計算に頼らずに説明できること。その性質が使えない点（勾配が 0 の点）があることに気づくこと。])[
  #strong[(1)]　偏微分を計算すると $partial f \/ partial x = 2 x$、$partial f \/ partial y = -2 y$、$partial f \/ partial z = 0$ なので
  $ nabla f = (2 x, -2 y, 0) = 2 bold(A) $
  です。$bold(A)$ は、$f$ の勾配のちょうど半分です。

  #strong[(2)]　原点以外の、交わる点で、それぞれの曲線の向きを考えます。
  - $bold(A)$ の流線は、定義により、各点で $bold(A)$ の向きに沿って進みます。
  - (1) より $bold(A) = nabla f \/ 2$ です。原点以外では $nabla f = (2 x, -2 y, 0)$ は $bold(0)$ でないので、勾配は $f$ の等高線に垂直です。だから $bold(A)$ も、$f$ の等高線に垂直です。

  流線の進む向き（$bold(A)$ の向き）が、等高線に垂直なので、2つの曲線は交わる点で直角に交わります。

  たとえば点 $(1, 1)$ では、流線は $x y = 1$、等高線は $x^2 - y^2 = 0$ のうちの直線 $y = x$ です。$x y = 1$ の接線の向きは、その点での $bold(A) = (1, -1, 0)$ の向きです。

  直線 $y = x$ の向き $(1, 1, 0)$ との内積は $1 - 1 = 0$ になり（内積が 0 なら直交。第4巻第2節）、確かに直交しています。

  原点では $bold(A) = bold(0)$、$nabla f = bold(0)$ で向きが決まらないので、この説明は使えません。実際、$x y = 0$（座標軸）と $x^2 - y^2 = 0$（直線 $y = plus.minus x$）は、原点で 45° に交わります。

  勾配が等高線に垂直だと言えるのは、$nabla f$ が $bold(0)$ でない点です。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [勾配の計算と、$bold(F) = -nabla U$ のマイナスの意味。中心に向かう力の場を言葉で読み取ること。スカラー場とベクトル場を、各点に決まっているもので見分けること。])[
  #strong[(1)]　偏微分は $partial U \/ partial x = k x$、$partial U \/ partial y = k y$、$partial U \/ partial z = k z$ なので
  $ bold(F) = -nabla U = -k (x, y, z) = -k bold(r) $
  です。

  #strong[(2)]　$nabla U = k bold(r)$ は、$U$ が増える向き、つまり原点から外へ向かう向きです。$bold(F)$ はそれにマイナスがついているので、$U$ が下がる向き、つまり原点を向きます。大きさは $k r$ で、原点からの距離 $r$ に比例します。原点から遠いほど強く引き戻されます。流線は、各点で原点の向きに進む線なので、原点に向かう半直線です。$x y$ 平面の上で見ると、図1.2の左の半直線の矢印を逆にしたものです。空間では、あらゆる向きから原点に向かう半直線です。原点では $bold(F) = bold(0)$ で、ここが力のつり合う点です。

  #strong[(3)]　$U$ は、各点に1つの数 $(k \/ 2) r^2$ が決まるので、スカラー場です。$bold(F)$ は、各点に1本の矢印 $-k bold(r)$ が決まるので、ベクトル場です。
]
]
