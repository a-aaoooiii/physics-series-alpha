#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：板（0 ≦ x ≦ 1、0 ≦ y ≦ x²）。1 を 4 cm。青が縦の帯、橙が横の帯。曲線は式から描く
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 4.0
  let n = 40
  line(..range(n + 1).map(i => { let x = i / n; (x * S, x * x * S) }), (S, 0), close: true, fill: c.gray-l, stroke: none)
  // 横の帯（y = 0.36 で x は 0.6 から 1）
  let (y0, dy) = (0.36, 0.035)
  rect((calc.sqrt(y0) * S, (y0 - dy) * S), (S, (y0 + dy) * S), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.7pt))
  // 縦の帯（x = 0.8 で y は 0 から 0.64）
  let (x0, dx) = (0.8, 0.035)
  rect(((x0 - dx) * S, 0), ((x0 + dx) * S, x0 * x0 * S), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  xy-axes(x0: 0, x1: 1.1, y0: 0, y1: 1.08, sx: S, sy: S, xt: (1,), yt: (1,), xl: [$x$], yl: [$y$])
  fplot(x => x * x, 0, 1, sx: S, sy: S, stroke: (paint: c.ink, thickness: 1.2pt))
  line((S, 0), (S, S), stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, S), (S, S), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((0.72 * S - 0.12, 0.55 * S), anchor: "south-east", lab[$y = x^2$（$x = sqrt(y)$）])
  content((S + 0.12, 0.62 * S), anchor: "west", lab[$x = 1$])
  content((S + 0.12, y0 * S), anchor: "west", lab(fill: c.orange)[横の帯：$x$ は $sqrt(y)$ から 1])
  content((x0 * S, -0.55), anchor: "north", lab(fill: c.blue)[縦の帯：$y$ は 0 から $x^2$])
  line((x0 * S, -0.04), (x0 * S, -0.44), stroke: (paint: c.blue, thickness: 0.5pt))
})

#solution([6], level: "kihon", title: [積分できる順に、入れかえる], aim: [領域の図を描いて帯の向きを変え、積分の範囲を読み直すこと。計算した値を、上下からはさむ見積もりで確かめること。], fuda: "5-6", back: [第6節の累次積分、順番の入れかえ（縦の帯と横の帯）])[
  #plan[はじめの式は、$y$ を決めて $x$ について足す「横の帯」の順です。領域を図にして、$x$ を決めて $y$ について足す「縦の帯」の順に読み直します。面密度は $y$ によらないので、内側の積分は、帯の長さをかけるだけになります。(3) は、面密度を、板の上でのいちばん小さい値と大きい値に置きかえます。]
  #solve[
    #strong[(1)]　左の境目 $x = sqrt(y)$ は、両辺を2乗すると $y = x^2$（$x >= 0$）です。右の境目は直線 $x = 1$ なので、板は、放物線 $y = x^2$ の下側の、$0 <= x <= 1$ の部分です（図1の灰色）。$x$ を決めて縦の帯を引くと、$y$ は、$x$ 軸の0から放物線の $x^2$ まで動きます。$x$ は0から1までです。
    #kotae[$M = integral_0^1 (integral_0^(x^2) sigma_0 sqrt(1 + x^3) dif y) dif x$。板は図1の灰色の部分。]

    #zu([1], fig-k06, [板の形（灰色）。はじめの式は横の帯（橙）で足す順。縦の帯（青）で足す順に読み直すと、$y$ の範囲は 0 から $x^2$ になる。])

    #strong[(2)]　内側の積分では $x$ は定数なので、$sigma_0 sqrt(1 + x^3)$ に、帯の長さ $x^2$ をかけるだけです。
    $ M = sigma_0 integral_0^1 x^2 sqrt(1 + x^3) dif x $
    $u = 1 + x^3$ とおくと $dif u = 3 x^2 dif x$、つまり $x^2 dif x = (1 \/ 3) dif u$ です。$x$ が0から1まで動くと、$u$ は1から2まで動くので、次のようになります。
    $ M = sigma_0 / 3 integral_1^2 sqrt(u) dif u = sigma_0 / 3 [2 / 3 u^(3 \/ 2)]_1^2 = 2 / 9 (2 sqrt(2) - 1) sigma_0 approx 0.41 sigma_0 $

    入れかえて計算できるようになったのは、縦の帯の長さがちょうど $x^2$ で、$1 + x^3$ の導関数 $3 x^2$ の定数倍だったからです。帯の長さがかかって、置換積分に必要な部分がそろいました。
    #kotae[$M = (2 \/ 9)(2 sqrt(2) - 1) sigma_0 approx 0.41 sigma_0$。帯の長さ $x^2$ がかかるので、$u = 1 + x^3$ の置換積分ができる。]

    #strong[(3)]　板の上では $0 <= x <= 1$ なので、$sigma = sigma_0 sqrt(1 + x^3)$ は、$x = 0$ でいちばん小さい $sigma_0$、$x = 1$ でいちばん大きい $sqrt(2) sigma_0$ です。板の面積は $integral_0^1 x^2 dif x = 1 \/ 3$ です。板のどこでも $sigma$ はこの2つの値のあいだにあるので、質量も、2つの値に面積をかけたもののあいだにあります。
    $ 1 / 3 sigma_0 < M < sqrt(2) / 3 sigma_0 $
    下の値を切り捨て、上の値を切り上げると、$0.33 sigma_0 < M < 0.48 sigma_0$ です。(2) の $0.41 sigma_0$ は、この範囲に入っています。
    #kotae[$sigma_0 \/ 3 < M < sqrt(2) sigma_0 \/ 3$、つまり $0.33 sigma_0 < M < 0.48 sigma_0$。(2) の値はこの中にある。]
  ]
  #verify(
    unit: [$sigma_0$ の単位は kg/m²、$integral x^2 sqrt(1 + x^3) dif x$ は、帯の長さと幅（どちらも m）の積を足したものなので m² で、かけると kg です。],
    other: [範囲の読み直しだけを確かめるには、$sigma$ を1にして、面積を比べます。縦の帯の順では $integral_0^1 x^2 dif x = 1 \/ 3$、はじめの横の帯の順では $integral_0^1 (1 - sqrt(y)) dif y = 1 - 2 \/ 3 = 1 \/ 3$ で、一致します。],
  )
  #pitfall[
    - 縦の帯の範囲を $x^2$ から1までと読む→それは放物線の上側で、板のないほうです。→質量が $integral_0^1 (1 - x^2) sigma_0 sqrt(1 + x^3) dif x approx 0.71 sigma_0$ になり、(3) の範囲（$0.48 sigma_0$ 以下）をこえるので気づけます。
    - 置換で $x^2 dif x = (1 \/ 3) dif u$ の $1 \/ 3$ を落とす→$(2 \/ 3)(2 sqrt(2) - 1) sigma_0 approx 1.22 sigma_0$ になります。→これも (3) の範囲をこえています。
  ]
  #further[いつも入れかえれば解けるわけではありません。面密度が $sigma_0 sqrt(1 + y^3)$ なら、はじめの順で先に $x$ について積分しても、帯の長さは $1 - sqrt(y)$ で、置換に必要な $y^2$ は現れません。そのようなときは、(3) のような見積もりや、数値での計算を使います。]
]
