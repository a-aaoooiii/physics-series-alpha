#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 少しずらして重ねた2つの立体（赤：+ρ を +d/2、青：−ρ を −d/2）。右 1つの辺の向き（右）に磁化した立方体の断面。
// 右の面（+M）と左の面（−M）が、中心から見て立体角 4π/6 ずつ。中心の H は左向き。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：ずらした2つの立体
  let g(ox, t) = {
    let r = 1.12 + 0.16 * calc.cos(2 * t) - 0.12 * calc.sin(3 * t)
    (ox + 1.25 * r * calc.cos(t), r * calc.sin(t))
  }
  let d = 0.26
  curve(t => g(-d / 2, t * 1rad), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.1pt), fill: c.blue.lighten(88%))
  curve(t => g(d / 2, t * 1rad), 0, 2 * calc.pi, n: 120, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  arr((-d / 2, 0), (d / 2, 0), color: c.purple, w: 1.1pt, s: 0.4)
  content((0, 0.1), anchor: "south", lab(size: 8pt, fill: c.purple)[$bold(d) = bold(P) \/ rho$])
  content((1.62, 0.55), anchor: "west", lab(size: 8pt, fill: c.red)[$+rho$])
  content((-1.62, 0.55), anchor: "east", lab(size: 8pt, fill: c.blue)[$-rho$])
  content((0, -0.55), anchor: "center", lab(size: 8pt, fill: c.sub)[打ち消し合う])
  // 右：立方体の断面
  let ox = 6.4
  let a = 1.25
  line((ox, 0), (ox + a, a), (ox + a, -a), close: true, fill: c.red.lighten(88%), stroke: none)
  line((ox, 0), (ox - a, a), (ox - a, -a), close: true, fill: c.blue.lighten(88%), stroke: none)
  rect((ox - a, -a), (ox + a, a), stroke: (paint: c.ink, thickness: 0.8pt))
  for s in (1, -1) {
    line((ox, 0), (ox + s * a, a), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((ox, 0), (ox + s * a, -a), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
  line((ox + a, -a), (ox + a, a), stroke: (paint: c.red, thickness: 2pt))
  line((ox - a, -a), (ox - a, a), stroke: (paint: c.blue, thickness: 2pt))
  content((ox + a + 0.1, 0.55), anchor: "west", lab(size: 8pt, fill: c.red)[$+M$])
  content((ox - a - 0.1, 0.55), anchor: "east", lab(size: 8pt, fill: c.blue)[$-M$])
  content((ox + a - 0.08, 0), anchor: "east", lab(size: 8pt, fill: c.red)[$4 pi \/ 6$])
  arr((ox - 0.5, 0.95), (ox + 0.5, 0.95), color: c.purple, w: 1.1pt, s: 0.4)
  content((ox + 0.56, 0.95), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(M)$])
  arr((ox, 0), (ox - 0.62, 0), color: c.green, w: 1.3pt, s: 0.45)
  content((ox - 0.68, 0), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(H)$])
  circle((ox, 0), radius: 0.05, fill: c.ink, stroke: none)
})

#solution([1], level: "hatten", title: [分極した立体の中の電場：形によらない和], aim: [分極を「少しずらした正と負の電荷」とみて、形によらない関係を取り出すこと。残りの値を、計算ではなく対称性から決めること。], fuda: "22-2, 22-6, 22-7, 7-10", back: [第2節の、正と負の分布をずらして重ねる見方、第6・7節の磁化と、分極の問題からの置きかえ、第7巻第10節の立体角])[
  #plan[
    一様に分極した物体は、正の電荷と負の電荷の一様な分布を、少しだけずらして重ねたものです。ずれが小さいので、2つの電場の差は、$bold(E)_1$ の微分で書けます。これが (1) です。

    (2) の和には、$x$、$y$、$z$ の3つの向きの微分が1つずつ現れます。3つを足すと、よく知っている量になります。1つずつの値は、形の対称性と、端が遠いことから決めます。

    (3) は、分極の問題の答えを磁化の問題へ置きかえます。確かめでは、$bold(H)$ の湧き出しが現れる2つの面を、中心から見た立体角で表します。
  ]
  #solve[
    #strong[(1)]　分極した立体を、一様な電荷密度 $+rho$ の立体と、同じ形で一様な電荷密度 $-rho$ の立体を重ねたものとみます。正の立体を $bold(d) \/ 2$、負の立体を $-bold(d) \/ 2$ だけずらします（図1の左）。単位体積あたりの双極子モーメントは $rho bold(d)$ なので、$rho bold(d) = bold(P)$ となるように $bold(d)$ を選びます。

    電場は電荷密度に比例するので、ずらす前の正の立体の電場は $(rho \/ rho_0) bold(E)_1 (bold(r))$ です。この立体を $bold(d) \/ 2$ だけずらすと、点 $bold(r)$ から見た電荷の並びは、ずらす前の立体を点 $bold(r) - bold(d) \/ 2$ から見た並びと同じになります。負の立体では、これが点 $bold(r) + bold(d) \/ 2$ にかわります。重ね合わせると
    $ bold(E)(bold(r)) = rho / rho_0 (bold(E)_1 (bold(r) - bold(d) / 2) - bold(E)_1 (bold(r) + bold(d) / 2)) $
    となります。$bold(d)$ は小さいので、$bold(E)_1$ の3つの成分のそれぞれに、多変数の1次の近似を使います。
    $ bold(E)_1 (bold(r) plus.minus bold(d) / 2) approx bold(E)_1 (bold(r)) plus.minus 1 / 2 (bold(d) dot nabla) bold(E)_1 (bold(r)) $
    差をとると $bold(E)_1 (bold(r))$ は消えて、微分の項だけが残ります。
    $ bold(E)(bold(r)) = - rho / rho_0 (bold(d) dot nabla) bold(E)_1 (bold(r)) = - 1 / rho_0 (bold(P) dot nabla) bold(E)_1 (bold(r)) $
    最後に $rho bold(d) = bold(P)$ を使いました。

    #zu([1], fig1, [左：電荷密度 $+rho$ の立体（赤の破線）と $-rho$ の立体（青）を、$bold(d)$ だけずらして重ねる。中では打ち消し合い、表面に電荷が残る。右：1つの辺の向きに磁化した立方体の断面。$bold(H)$ は右の面（$+M$）から湧き出し、左の面（$-M$）に吸いこまれる。どちらの面も、中心から見た立体角は $4 pi \/ 6$。])

    この式は、近似ではありません。$bold(P)$ を決めたまま $rho$ を大きくすると、ずれ $d = P \/ rho$ はいくらでも小さくできます。捨てた項は、$rho$ に $d$ の2次以上の量をかけたもので、大きくても $rho d^2 = P d$ 程度です。これは $d -> 0$ で0になるので、一様な分極（$d -> 0$ の極限）では、等号がちょうど成り立ちます。

    #kotae[電荷密度 $plus.minus rho$ の立体を $bold(d) = bold(P) \/ rho$ だけずらして重ねると、電場の差は $-(rho \/ rho_0)(bold(d) dot nabla) bold(E)_1$。$rho bold(d) = bold(P)$ から、示す式になる。]

    #strong[(2)]　分極が $x$ の向きなら、$bold(P) dot nabla = P partial \/ partial x$ です。(1) の式の $x$ 成分を、$eta_x$ の決め方と比べます。
    $ - P / rho_0 (partial E_(1 x)) / (partial x) = - eta_x P / epsilon_0 quad "より" quad eta_x = epsilon_0 / rho_0 (partial E_(1 x)) / (partial x) $
    $eta_y$ と $eta_z$ も、$x$ を $y$、$z$ にかえた式です。3つを足すと、偏微分の和は $bold(E)_1$ の発散になります。
    $ eta_x + eta_y + eta_z = epsilon_0 / rho_0 ((partial E_(1 x)) / (partial x) + (partial E_(1 y)) / (partial y) + (partial E_(1 z)) / (partial z)) = epsilon_0 / rho_0 op("div") bold(E)_1 $

    選んだ点は立体の中にあり、そこでの電荷密度は $rho_0$ です。ガウスの法則の微分形から $op("div") bold(E)_1 = rho_0 \/ epsilon_0$ なので
    $ eta_x + eta_y + eta_z = 1 $
    です。発散は、その点の電荷密度だけで決まります。だから、立体の形にも、中のどの点を選ぶかにもよりません。

    次に、3つの形での値を求めます。

    - #strong[球の中心]：球は、中心のまわりにどう回しても同じ形です。3つの向きに区別がないので $eta_x = eta_y = eta_z$ で、和が1なので、どれも $1 \/ 3$ です。
    - #strong[広い板]：$x$ の向きに分極させると、分極電荷が現れるのは板の縁だけです。縁の長さを $L$、縁までの距離も $L$ くらいとし、板の厚さを $t$ とすると、縁の電荷は $P t L$ 程度で、中の電場は $P t L \/ (epsilon_0 L^2) = P t \/ (epsilon_0 L)$ 程度です。広い板（$L -> infinity$）では0になるので $eta_x = 0$ で、$y$ の向きも同じく $eta_y = 0$ です。残りの $eta_z$ は1です。
    - #strong[長い円柱]：$z$ の向きに分極させると、分極電荷が現れるのは遠くの両端だけです。端の電荷は $P times$（断面積）で決まっているので、端を遠ざけると電場は0になり、$eta_z = 0$ です。$x$ と $y$ の向きは、軸のまわりに90度回すと入れかわるので $eta_x = eta_y$ で、和が1なので、どちらも $1 \/ 2$ です。

    #kotae[$eta_x + eta_y + eta_z = (epsilon_0 \/ rho_0) op("div") bold(E)_1 = 1$。\ $(eta_x, eta_y, eta_z)$ は、球の中心で $(1 \/ 3, 1 \/ 3, 1 \/ 3)$、広い板で $(0, 0, 1)$、長い円柱の軸の上で $(1 \/ 2, 1 \/ 2, 0)$。]

    #strong[(3)]　まず、同じ立方体が、1つの辺の向きに一様な分極 $bold(P)$ をもつ場合を考えます。立方体は、中心を通る軸のまわりに90度回すと、もとの形に重なります。3つの辺の向きに区別がないので、中心では $eta_x = eta_y = eta_z = 1 \/ 3$ です。

    分極に垂直な成分がないことも、対称性からわかります。分極を $x$ の向きとすると、立方体も分極も、平面 $y = 0$ と平面 $z = 0$ について鏡に映しても変わりません。この2つの平面の上にある中心では、電場の $y$ 成分と $z$ 成分は0です。だから、中心の電場は $-bold(P) \/ (3 epsilon_0)$ です。

    これを磁化の問題へ移します。自由な電流がないので、$bold(H)$ の回転は0です。発散は、$bold(B) = mu_0 (bold(H) + bold(M))$ の発散が0であることから決まります。分極の問題の電場の式と並べると、次のとおりです。
    $ op("rot") bold(H) = bold(0), quad op("div") bold(H) = -op("div") bold(M) $
    $ op("rot") bold(E) = bold(0), quad op("div") bold(E) = -op("div") bold(P) / epsilon_0 $
    $bold(E)$ を $bold(H)$ に、$bold(P) \/ epsilon_0$ を $bold(M)$ に置きかえた、同じ形です。境目の条件も、遠くで0になることも同じなので、答えも置きかえられます。
    $ bold(H) = - bold(M) / 3, quad bold(B) = mu_0 (bold(H) + bold(M)) = 2 / 3 mu_0 bold(M) $

    #strong[別の計算]　$op("div") bold(H) = -op("div") bold(M)$ なので、$bold(H)$ は、$bold(M)$ が急に0になる面から湧き出します。面が単位面積あたりに湧き出す量は、分極電荷 $bold(P) dot hat(bold(n))$ の置きかえで $bold(M) dot hat(bold(n))$（$hat(bold(n))$ は外向きの単位法線）です。$bold(M)$ の向かう側の面では $+M$、反対側の面では $-M$ で、ほかの4つの面では0です（図1の右）。

    $+M$ の面の小さな部分 $dif S$ が中心につくる $bold(H)$ は、点電荷の電場 $q \/ (4 pi epsilon_0 ell^2)$ の置きかえで、大きさ $M dif S \/ (4 pi ell^2)$、面から中心へ向かう向きです（$ell$ は中心までの距離）。この向きが面の法線となす角を $alpha$ とすると、面に垂直な成分は
    $ (M dif S cos alpha) / (4 pi ell^2) $
    です。$dif S cos alpha \/ ell^2$ は、中心から見た $dif S$ の立体角です。だから、面の全体で足すと、面を見る立体角 $Omega$ を使って $M Omega \/ (4 pi)$ になります。

    立方体の6つの面は、中心から見ると同じ大きさで、すき間も重なりもなく全部の向き $4 pi$ をおおいます。1つの面の立体角は $Omega = 4 pi \/ 6$ です。$+M$ の面の分は面から離れる向き、$-M$ の面の分は面へ近づく向きで、どちらも $bold(M)$ と逆向きになるので
    $ H = -2 times M / (4 pi) times (4 pi) / 6 = - M / 3 $
    で、上の答えと一致します。面にそった成分は、面の中で向かい合う部分どうしが打ち消し合います。

    #kotae[中心で $bold(H) = -bold(M) \/ 3$、$bold(B) = (2 \/ 3) mu_0 bold(M)$（球と同じ）。向かい合う2つの面の立体角 $4 pi \/ 6$ ずつからも、$-2 times M \/ 6 = -M \/ 3$。]
  ]
  #verify(
    unit: [$P \/ rho_0$ の単位は $"(C/m"^2")"\/"(C/m"^3")" = "m"$ です。これに $partial E_(1 x) \/ partial x$（V/m を m で割ったもの）をかけると V/m で、電場の単位になります。$eta_x = (epsilon_0 \/ rho_0) partial E_(1 x) \/ partial x$ には、単位がありません。],
    limit: [立体（体積 $v$）から遠く離れると、$bold(E)_1$ は点電荷 $rho_0 v$ の電場に近づきます。(1) は、点電荷 $v rho$ と $-v rho$ を $bold(d)$ だけずらした電場、つまり双極子モーメント $v bold(P)$ の双極子の電場になります。分極に体積をかけたもので、合っています。],
    number: [球では、中の電場が $bold(E)_1 = rho_0 bold(r) \/ (3 epsilon_0)$ なので、(1) の式から $bold(E) = -bold(P) \/ (3 epsilon_0)$ です。よく知っている、一様に分極した球の中の電場に戻ります。],
  )
  #pitfall[
    - (1) で、ずらす向きを逆に代入する誤り：正の立体の電場を $bold(E)_1 (bold(r) + bold(d) \/ 2)$ とすると、符号が逆になり、球の中の電場が $+bold(P) \/ (3 epsilon_0)$ になります。分極の向かう側の表面には正の電荷があり、中の電場はそこから離れる向き、つまり分極と逆向きのはずなので、気づけます。
    - (2) の和が1になることを、立体の外でも使う誤り：外の点では電荷密度が0なので、$op("div") bold(E)_1 = 0$ で、和は0です。球の表面のすぐ外（分極の向きの軸の上）では、$eta$ は $-2 \/ 3$、$1 \/ 3$、$1 \/ 3$ で、どれも $1 \/ 3$ にはなりません。どこで $op("div") bold(E)_1 = rho_0 \/ epsilon_0$ を使ったかを見直すと気づけます。
    - (3) で、$bold(H) = -bold(M) \/ 3$ から $bold(B) = mu_0 bold(H) = -mu_0 bold(M) \/ 3$ とする誤り：$bold(B) = mu_0 bold(H)$ は、磁化のないところの式です。これでは、磁石の中の磁場が磁化と逆を向きます。長い円柱の磁石の中の $bold(B) = mu_0 bold(M)$ と、向きが合わないことで気づけます。
  ]
  #further[
    立方体の中の $bold(H)$ は、球と違って一様ではありません。$+M$ の面のまん中のすぐ内側では、およそ $-0.56 M$ です。けれども、どの点でも和は1なので、立方体の全体で平均すると、3つの向きの対称性から、やはり $-M \/ 3$ になります。
  ]
]
