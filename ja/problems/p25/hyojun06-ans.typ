#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ε = 0.6 のときの極 −1/3（内）と −3（外）
#let fig-poles = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let xm(p, col) = {
    let d = 0.075
    line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 1.4pt))
    line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 1.4pt))
  }
  line((-3.7, 0), (1.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[Re])
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[Im])
  circle((0, 0), radius: 1, stroke: (paint: c.blue, thickness: 1.2pt))
  arc((0, 0), start: 40deg, stop: 56deg, radius: 1, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((0.78, 0.72), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$z = ee^(ii phi)$])
  xm((-1 / 3, 0), c.red)
  xm((-3, 0), c.sub)
  content((-1 / 3 - 0.02, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.red)[$-1 \/ 3$])
  content((-3, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$-3$])
  content((1.05, -0.08), anchor: "north-west", lab(size: 8pt)[$1$])
})

#solution([6], level: "hyojun", title: [惑星が1周する時間を、単位円で数える], aim: [三角関数を含む積分を単位円の積分に直し、2位の極の留数を微分の公式で求めること。答えを、物理の言葉（周期と軌道の大きさ）に戻すこと。], fuda: "25-10, 25-11", back: [第10節の $m$ 位の極の留数、第11節の三角関数の積分を単位円に沿った積分にする方法])[
  #plan[
    1周する時間は、「小さな角 $dif phi$ を回るのにかかる時間」を1周分足したものです。角運動量の式から、その時間は $r^2$ に比例します。

    出てくる積分は、分母が2乗です。単位円の積分に直すと、極は2位になります。1位の極の公式は使えないので、微分の公式で留数を求めます。
  ]
  #solve[
    #strong[(1)]　角が $dif phi$ だけ増えるのにかかる時間 $dif t$ は、角運動量の式 $L = m r^2 thin upright(d) phi \/ upright(d) t$ から、$dif t = (m r^2 \/ L) dif phi$ です。$L$ は時刻によらないので、1周分を足すと
    $ T = m / L integral_0^(2 pi) r^2 dif phi = m / L integral_0^(2 pi) p^2 / (1 + epsilon cos phi)^2 dif phi = (m p^2) / L J $
    となり、問題文の式になります。
    #kotae[$dif t = (m r^2 \/ L) dif phi$ を1周分足し、$r = p \/ (1 + epsilon cos phi)$ を入れる。]

    #strong[(2)]　$z = ee^(ii phi)$ とおくと、$dif phi = upright(d) z \/ (ii z)$、$cos phi = (z + 1 \/ z) \/ 2$ です。かっこの中は
    $ 1 + epsilon cos phi = 1 + epsilon / 2 (z + 1 / z) = (epsilon z^2 + 2 z + epsilon) / (2 z) $
    です。2乗して逆数をとると、分子に $4 z^2$ が出ます。$phi$ が0から $2 pi$ まで動くと、$z$ は単位円を反時計回りに1周するので
    $ J = integral.cont_(|z| = 1) (4 z^2) / (epsilon z^2 + 2 z + epsilon)^2 dot (dif z) / (ii z) = integral.cont_(|z| = 1) (4 z) / (ii (epsilon z^2 + 2 z + epsilon)^2) dif z $
    です。分母のかっこの中が0になるのは
    $ z_(plus.minus) = (-1 plus.minus sqrt(1 - epsilon^2)) / epsilon $
    です。どちらも負の実数で、解と係数の関係から $z_+ z_- = 1$ です。大きさの積が1で、$|z_+| < |z_-|$ なので、$|z_+| < 1 < |z_-|$ です。単位円の内側にあるのは $z_+$ だけです（図1）。

    $epsilon z^2 + 2 z + epsilon = epsilon (z - z_+)(z - z_-)$ を2乗したものが分母なので、$z_+$ は分母の2位の零点です。分子 $4 z$ は $z_+$ で0ではないので、$z_+$ は2位の極です。
    #kotae[$J = integral.cont 4 z dif z \/ [ii (epsilon z^2 + 2 z + epsilon)^2]$。内側の極は $z_+ = (-1 + sqrt(1 - epsilon^2)) \/ epsilon$ の1つで、2位。]

    #strong[(3)]　2位の極の留数は、$(z - z_+)^2$ をかけてから1回微分し、$z -> z_+$ としたものです。
    $ (z - z_+)^2 dot (4 z) / (ii epsilon^2 (z - z_+)^2 (z - z_-)^2) = 4 / (ii epsilon^2) dot z / (z - z_-)^2 $
    $z \/ (z - z_-)^2$ を、商の微分で微分します。
    $ dif / (dif z) z / (z - z_-)^2 = ((z - z_-)^2 - 2 z (z - z_-)) / (z - z_-)^4 = -(z + z_-) / (z - z_-)^3 $
    最後は、分母と分子を $z - z_-$ で割りました。$z = z_+$ を入れると
    $ op("Res") = -4 / (ii epsilon^2) dot (z_+ + z_-) / (z_+ - z_-)^3 $
    です。解の和は $z_+ + z_- = -2 \/ epsilon$、差は $z_+ - z_- = 2 sqrt(1 - epsilon^2) \/ epsilon$ です。これを入れると
    $ op("Res") = 4 / (ii epsilon^2) dot 2 / epsilon dot epsilon^3 / (8 (1 - epsilon^2)^(3 \/ 2)) = 1 / (ii (1 - epsilon^2)^(3 \/ 2)) $
    となり、$epsilon$ のべきはすべて約分されます。留数定理から
    $ J = 2 pi ii dot 1 / (ii (1 - epsilon^2)^(3 \/ 2)) = (2 pi) / (1 - epsilon^2)^(3 \/ 2) $
    が示せました。
    #kotae[留数は $1 \/ [ii (1 - epsilon^2)^(3 \/ 2)]$。$2 pi ii$ をかけて $J = 2 pi \/ (1 - epsilon^2)^(3 \/ 2)$。]

    #strong[(4)]　(1) と (3) から $T = (m p^2 \/ L) dot 2 pi \/ (1 - epsilon^2)^(3 \/ 2)$ です。$a = p \/ (1 - epsilon^2)$ を使うために、$p^2 = sqrt(p) dot p^(3 \/ 2)$ と分けます。
    $ T = (2 pi m sqrt(p)) / L dot (p / (1 - epsilon^2))^(3 \/ 2) = (2 pi m sqrt(p)) / L a^(3 \/ 2) $
    $p = L^2 \/ (G M m^2)$ から $sqrt(p) = L \/ (m sqrt(G M))$ なので、$m sqrt(p) \/ L = 1 \/ sqrt(G M)$ です。よって
    $ T = (2 pi) / sqrt(G M) a^(3 \/ 2), quad T^2 = (4 pi^2) / (G M) a^3 $
    です。$L$ も $m$ も $epsilon$ も消えて、周期は軌道の長半径だけで決まります。

    この式は、面積速度が一定であることと、だ円の面積 $pi a b$（$b$ は短半径）からも出せます。$integral r^2 dif phi$ は、掃いた面積の2倍なので、$J$ の計算は、だ円の面積を極座標で求めたのと同じことです。
    #kotae[$T^2 = 4 pi^2 a^3 \/ (G M)$（ケプラーの第3法則）。]

    #strong[(5)]　$A > epsilon$ なら、被積分関数は $phi$ についても $A$ についてもなめらかなので、積分の中を先に $A$ で微分できます。左辺は
    $ integral_0^(2 pi) partial / (partial A) 1 / (A + epsilon cos phi) dif phi = -integral_0^(2 pi) (dif phi) / (A + epsilon cos phi)^2 $
    で、右辺は、$2 pi (A^2 - epsilon^2)^(-1 \/ 2)$ を微分して $-2 pi A (A^2 - epsilon^2)^(-3 \/ 2)$ です。両辺に $-1$ をかけ、$A = 1$ とすると、$J = 2 pi \/ (1 - epsilon^2)^(3 \/ 2)$ になります。
    #kotae[両辺を $A$ で微分して $A = 1$ とすると、(3) と同じ $J = 2 pi \/ (1 - epsilon^2)^(3 \/ 2)$ になる。]

    #zu([1], fig-poles, [$epsilon = 0.6$ のときの極。単位円の内側の $z_+ = -1 \/ 3$ （赤）だけが、積分の値を決める。もう1つの極は $z_- = -3$。2つの極の積は1なので、一方が内側なら、もう一方は外側にある。])
  ]
  #verify(
    unit: [$J$ は単位のない数です。$m p^2 \/ L$ は kg·m² を kg·m²/s で割るので s で、$T$ の単位と合います。$G M$ の単位は m³/s² なので、$a^3 \/ (G M)$ は s² です。],
    limit: [$epsilon -> 0$ では $J -> 2 pi$ です。円軌道では $r = p$ が一定で、$1 + epsilon cos phi = 1$ なので、$J = 2 pi$ に合います（$epsilon = 0$ では $z_(plus.minus)$ の式の分母が0になるので、別に確かめます）。$epsilon$ を1に近づけると $J$ は限りなく大きくなります。だ円が細長くのび、遠くまで行って戻る時間が延びるためです。],
    number: [$epsilon = 0.6$ では、$sqrt(1 - epsilon^2) = 0.8$ なので、$J = 2 pi \/ 0.512 approx 2 pi times 1.95$ です。被積分関数を、1周を8等分した点で平均してみます。$phi = 0$ と $180 degree$ で 0.391 と 6.25、$90 degree$ と $270 degree$ で1ずつ、$45 degree$ と $315 degree$ で 0.493 ずつ、$135 degree$ と $225 degree$ で 3.017 ずつなので、平均は約 1.96 です。],
  )
  #pitfall[
    #slip([$z_+$ を1位の極のように扱い、$(z - z_+)^2$ をかけて $z = z_+$ を入れただけの値を留数にする], [それは $(z - z_+)^(-2)$ の係数です。留数は $(z - z_+)^(-1)$ の係数なので、1回微分しないと出ません。], [$epsilon = 0.6$ では $J approx -3.3$ と負になります。被積分関数はいつも正なので、おかしいと気づけます。])
    #slip([$1 + epsilon cos phi$ を2乗するときに、分母の $2 z$ を2乗し忘れ、分子を $4 z$ でなく2にする], [$1 \/ (1 + epsilon cos phi)^2$ の分子は $(2 z)^2 = 4 z^2$ で、$dif phi$ から出る $1 \/ (ii z)$ をかけると $4 z \/ ii$ です。], [答えが $-pi epsilon \/ (1 - epsilon^2)^(3 \/ 2)$ になります。負になるうえ、$epsilon -> 0$ で $2 pi$ でなく0に近づきます。])
  ]
  #further[
    この方法で求まるのは、ちょうど1周する時間です。途中の角まで進む時間では、$z$ が単位円の一部しか動かず、閉じた積分路にならないので、留数定理をそのままは使えません。ただし、軌道は長軸について対称なので、近点から遠点までの時間は $T \/ 2$ だとわかります。
  ]
]
