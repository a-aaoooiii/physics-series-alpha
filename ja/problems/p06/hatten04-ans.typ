#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：速度の図。中心 w、半径 k/L の円。先の点は w + (k/L) e_φ（e = 0.6、φ = 50° で描く）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let e = 0.6
  let f = 50deg
  let C = (0, e * s)
  let T = (-calc.sin(f) * s, (e + calc.cos(f)) * s)
  circle(C, radius: s, stroke: (paint: c.blue, thickness: 1.2pt))
  line((-1.35 * s, 0), (1.35 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -0.6 * s), (0, 1.9 * s), stroke: (paint: c.line, thickness: 0.6pt))
  arr((0, 0), T, color: c.orange, w: 1.3pt)
  arr((0, 0), C, color: c.red, w: 1.3pt)
  arr(C, T, color: c.green, w: 1.1pt)
  content((T.at(0) * 0.42 - 0.12, T.at(1) * 0.42 + 0.02), anchor: "east", lab(size: 9pt, fill: c.orange)[$bold(v)$])
  content((0.12, 0.5 * C.at(1)), anchor: "west", lab(size: 9pt, fill: c.red)[$bold(w)$])
  content(((C.at(0) + T.at(0)) / 2 + 0.02, (C.at(1) + T.at(1)) / 2 + 0.1), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[$(k \/ L) bold(e)_phi$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.1, -0.08), anchor: "north-east", lab(size: 8.5pt)[O′])
  circle(C, radius: 0.045, fill: c.blue, stroke: none)
  content((0.12, C.at(1)), anchor: "west", lab(size: 8pt, fill: c.blue)[円の中心])
  circle((0, (1 + e) * s), radius: 0.055, fill: c.blue, stroke: none)
  content((0.1, (1 + e) * s + 0.06), anchor: "south-west", lab(size: 8pt)[近点のとき（$phi = 0$）])
  circle((0, (e - 1) * s), radius: 0.055, fill: c.blue, stroke: none)
  content((0.1, (e - 1) * s - 0.08), anchor: "north-west", lab(size: 8pt)[遠点のとき（$phi = 180 degree$）])
})

// 図2：e = 0、0.6、1、1.25 の4つの円（半径1、中心 (0, e)）。e = 1.25 は、O′ からの2本の接線で切れる
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.95
  let circ(e, ..st) = circle((0, e * s), radius: s, ..st)
  line((-1.25 * s, 0), (1.25 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -1.15 * s), (0, 2.45 * s), stroke: (paint: c.line, thickness: 0.6pt))
  circ(0, stroke: (paint: c.green, thickness: 1.1pt))
  circ(0.6, stroke: (paint: c.blue, thickness: 1.1pt))
  circ(1, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  // e = 1.25：通るのは cos φ > −0.8（先の点 (−sin φ, 1.25 + cos φ)）
  let tip(q) = (-calc.sin(q * 1deg) * s, (1.25 + calc.cos(q * 1deg)) * s)
  let lim = calc.acos(-0.8) / 1deg
  curve(tip, -lim, lim, n: 140, stroke: (paint: c.red, thickness: 1.4pt))
  curve(tip, lim, 360 - lim, n: 40, stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"))
  let T = tip(lim)
  let T2 = tip(-lim)
  line((0, 0), T, stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, 0), T2, stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, 1.25 * s), T2, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle(T, radius: 0.055, fill: c.ink, stroke: none)
  circle(T2, radius: 0.055, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.065, fill: c.ink, stroke: none)
  circle((0, 1.25 * s), radius: 0.045, fill: c.red, stroke: none)
  content((-0.04, -0.1), anchor: "north-east", lab(size: 8.5pt)[O′])
  // 円の名前（右側に引き出す）
  let tag(p, y, body, color) = {
    line(p, (1.42 * s, y), stroke: (paint: color, thickness: 0.5pt))
    content((1.44 * s, y), anchor: "west", lab(size: 8pt, fill: color, body))
  }
  let on(e, q) = (calc.cos(q) * s, (e + calc.sin(q)) * s)
  tag(on(0, -35deg), -0.75 * s, [$e = 0$（円軌道）], c.green)
  tag(on(0.6, 0deg), 0.45 * s, [$e = 0.6$（楕円）], c.blue)
  tag(on(1, 12deg), 1.28 * s, [$e = 1$（放物線）], c.orange)
  tag(on(1.25, 40deg), 2.02 * s, [$e = 1.25$（双曲線）], c.red)
  // 接線の長さ
  line((-0.42 * s, 0.315 * s), (-1.42 * s, 0.2 * s), stroke: (paint: c.ink, thickness: 0.5pt))
  content((-1.44 * s, 0.2 * s), anchor: "east", lab(size: 8pt)[接線の長さ $0.75$])
})

#solution([4], level: "hatten", title: [速度の矢印の先が描く円], aim: [時刻ではなく角 $phi$ で速度の変わり方を見て、力の逆2乗と角運動量の保存が、1つの円にまとまることをつかむこと。], fuda: "6-4, 6-5, 6-6, 4-4", back: [第4節の極座標の単位ベクトルの微分と角運動量、第5節の全エネルギー、第6節の軌道の方程式の形と離心率、第4巻の速度ベクトル])[
  #plan[
    力は $1 \/ r^2$ に比例し、角の進む速さ $phi' = L \/ (m r^2)$ も $1 \/ r^2$ に比例します。そこで、速度の変わる割合を、時刻1 s あたりではなく、角 $phi$ の1 rad あたりで見ると、$r$ が消えて簡単になります。

    速度が円の式で書けたら、その $bold(e)_phi$ 成分が $L \/ (m r)$ であることから $r$ を取り出します。微分方程式を解かなくても、軌道の方程式が出ます。

    (3) では、全エネルギーを $abs(bold(w))$ と円の半径で表し、「O′ が円の中か外か」と結びつけます。
  ]
  #solve[
    #strong[(1)]　運動方程式は $m bold(v)' = -(k \/ r^2) bold(e)_r$ です。角運動量の保存 $m r^2 phi' = L$ から、$phi' = L \/ (m r^2)$ で、これはいつも正です。角 $phi$ は時刻とともに増え続けるので、速度を $phi$ の関数とみなせます。合成関数の微分 $bold(v)' = (upright(d) bold(v) \/ upright(d) phi) phi'$ から
    $ (dif bold(v)) / (dif phi) = (bold(v)') / phi' = -k / (m r^2) bold(e)_r dot (m r^2) / L = -k / L bold(e)_r $
    となり、$r$ が消えました。

    $bold(e)_phi = (-sin phi, cos phi)$ を $phi$ で微分すると、$(-cos phi, -sin phi) = -bold(e)_r$ です。したがって、上の式の右辺は $(k \/ L) bold(e)_phi$ の微分と同じで
    $ (dif) / (dif phi) (bold(v) - k / L bold(e)_phi) = bold(0) $
    と書けます。微分がいつも $bold(0)$ なので、かっこの中は一定のベクトルです。これを $bold(w)$ とおくと、速度は次の形になります。
    $ bold(v) = k / L bold(e)_phi + bold(w) $

    $bold(v) - bold(w)$ の長さは、いつも $k \/ L$ です。つまり、O′ を始点とする速度の矢印の先は、$bold(w)$ の先を中心とする、半径 $k \/ L$ の円の上にあります（図1）。

    #zu([1], fig1, [速度の図（$e = 0.6$、$phi = 50 degree$）。速度 $bold(v)$ は、一定のベクトル $bold(w)$ と、$phi$ とともに向きの回る長さ $k \/ L$ のベクトル $(k \/ L) bold(e)_phi$ の和。物体が O のまわりを1周すると、矢印の先も円を1周する。])

    #kotae[$upright(d) bold(v) \/ upright(d) phi = -(k \/ L) bold(e)_r$ から $bold(v) = (k \/ L) bold(e)_phi + bold(w)$（$bold(w)$ は一定）。\ 矢印の先は、$bold(w)$ の先を中心とする半径 $k \/ L$ の円の上を動く。]

    #strong[(2)]　速度の $bold(e)_phi$ 成分は $r phi'$ で、$phi' = L \/ (m r^2)$ を入れると $L \/ (m r)$ です。ここに $r$ が入っているので、(1) の式の $bold(e)_phi$ 成分をとれば、$r$ が求まります。成分は $bold(e)_phi$ との内積で、$bold(e)_phi dot bold(e)_phi = 1$ なので、次の式になります。
    $ L / (m r) = bold(v) dot bold(e)_phi = k / L + bold(w) dot bold(e)_phi $

    角 $phi$ を測る向きを、計算が簡単になるように選びます。$bold(w)$ の向きを $y$ 軸の正の向きにとり、$phi$ をいつものように $x$ 軸から測ります。$bold(w) = (0, abs(bold(w)))$ と $bold(e)_phi = (-sin phi, cos phi)$ の内積は $abs(bold(w)) cos phi$ なので、次のようになります。
    $ L / (m r) = k / L + abs(bold(w)) cos phi = k / L (1 + (L abs(bold(w))) / k cos phi) $
    両辺に $m \/ L$ をかけて、逆数をとります。
    $ r = (L^2 \/ (m k)) / (1 + (L abs(bold(w)) \/ k) cos phi) $
    これは $r = p \/ (1 + e cos phi)$ の形で、$p = L^2 \/ (m k)$、$e = L abs(bold(w)) \/ k$ です。

    $r$ が最小になるのは $phi = 0$ の点、つまり近点です。そこでは $bold(e)_phi = (0, 1)$ で、$bold(w)$ と同じ向きなので
    $ bold(v) = (k / L + abs(bold(w))) bold(e)_phi $
    となり、速度も $bold(w)$ と同じ向きです。$bold(w)$ は、近点での速度の向きを向いています。

    #kotae[$p = L^2 \/ (m k)$、$e = L abs(bold(w)) \/ k$（つまり $abs(bold(w)) = e k \/ L$）。\ $bold(w)$ は、近点を通るときの速度と同じ向き。]

    #strong[(3)]　全エネルギー $E = (1 \/ 2) m abs(bold(v))^2 - k \/ r$ の2つの項を、どちらも $bold(w)$ で表します。1つ目には、(1) の式の両辺の長さの2乗を使います。
    $ abs(bold(v))^2 = (k / L)^2 + abs(bold(w))^2 + 2 k / L bold(w) dot bold(e)_phi $
    2つ目には、(2) のはじめの式の両辺に $m k \/ L$ をかけたものを使います。
    $ k / r = m (k / L)^2 + m k / L bold(w) dot bold(e)_phi $
    2つを $E$ に入れると、$bold(w) dot bold(e)_phi$ の項がちょうど打ち消し合います。
    $ E = 1 / 2 m {(k / L)^2 + abs(bold(w))^2} - m (k / L)^2 = 1 / 2 m {abs(bold(w))^2 - (k / L)^2} $

    $abs(bold(w))$ は O′ から円の中心までの距離、$k \/ L$ は円の半径です。だから、全エネルギーの符号は、O′ が円の中か外かで決まります。
    - O′ が円の中（$abs(bold(w)) < k \/ L$、$e < 1$）：$E < 0$ で、とらわれています。
    - O′ が円の上（$e = 1$）：$E = 0$ で、ぎりぎりとらわれません。
    - O′ が円の外（$e > 1$）：$E > 0$ で、遠くへ去ります。

    4つの円は、どれも半径が $k \/ L$ で、中心は O′ から $bold(w)$ の向きに $e k \/ L$ だけ離れたところにあります（図2）。

    $e = 1.25$ の物体が遠く離れると、$r -> infinity$ なので、速度の $bold(e)_phi$ 成分 $L \/ (m r)$ は0に近づきます。(1) の式から $bold(v) - bold(w) = (k \/ L) bold(e)_phi$ で、これは円の中心から矢印の先へ引いた半径です。速度が $bold(e)_phi$ と垂直になるということは、矢印が半径と垂直になる、つまり円の接線になるということです。

    #zu([2], fig2, [$k \/ L$ を長さの単位にした、4つの速度の円。円の大きさは同じで、中心が O′ から $e$ だけ上にずれる。$e = 1.25$ では、実線の部分だけを通る。黒い2本の線は O′ から引いた接線で、右が遠くから来るとき、左が遠くへ去るときの速度にあたる。長さは、どちらも $0.75$。])

    したがって、遠く離れたあとの速さ $v_infinity$ は、O′ から円に引いた接線の長さです。O′、円の中心、接点を頂点とする直角三角形で、斜辺は $abs(bold(w)) = 1.25 k \/ L$、ほかの1辺は半径 $k \/ L$ です。三平方の定理から、残りの辺が求まります。
    $ v_infinity = k / L sqrt(1.25^2 - 1) = k / L sqrt(0.5625) = 0.75 k / L $

    #kotae[$E = (m \/ 2) {abs(bold(w))^2 - (k \/ L)^2}$。4つの円は図2。O′ が円の中にあればとらわれていて、円の上か外なら遠くへ去る。\ $e = 1.25$ の遠くでの速さは、O′ から円に引いた接線の長さで、$k \/ L$ の $0.75$ 倍。]
  ]
  #verify(
    unit: [$k$ の単位は $"kg" dot "m"^3"/s"^2$、$L$ の単位は $"kg" dot "m"^2"/s"$ なので、$k \/ L$ の単位は m/s です。速度の図の円の半径が、速さの単位をもつことと合います。$e = L abs(bold(w)) \/ k$ は、速さを速さで割ったもので、単位のない数です。],
    limit: [$bold(w) -> bold(0)$ では $e -> 0$、$r = p$ で、円軌道です。速度の円の中心は O′ に重なり、速さはいつも $k \/ L$ です。半径 $p$ の円軌道の速さ $L \/ (m p)$ も $k \/ L$ で、合っています。],
    number: [$e = 0.6$ で、近点の速さは $1.6 k \/ L$、遠点の速さは $0.4 k \/ L$ です（図1の円のいちばん上と、いちばん下）。近点と遠点の距離は $p \/ 1.6$ と $p \/ 0.4$ なので、速さと距離の積はどちらも $(k \/ L) p = L \/ m$ となり、角運動量の保存と合っています。],
  )
  #pitfall[
    #slip([積分の符号を取り違えて、$bold(v) = -(k \/ L) bold(e)_phi + bold(w)$ とする], [$bold(e)_phi$ の微分は $+bold(e)_r$ ではなく $-bold(e)_r$ です。$-bold(e)_r$ を積分すると $+bold(e)_phi$ になります。], [円軌道（$bold(w) = bold(0)$）で $r phi' = -k \/ L < 0$ となり、$L > 0$ と合いません。])
    #slip([$bold(w)$ を、O から近点へ向かう向きのベクトルとする], [$bold(w)$ は速度の図のベクトルで、近点での速度の向きです。近点の位置の向きとは垂直です。], [$bold(w)$ を $x$ 軸の向きにとると、$L \/ (m r)$ の式に $-abs(bold(w)) sin phi$ が出ます。$r$ が最小になるのは $phi = -90 degree$ の向きで、$bold(w)$ の向きにはなりません。])
    #slip([$e = 1.25$ でも、矢印の先が円を1周するとする], [双曲線の軌道では、$1 + e cos phi > 0$、つまり $cos phi > -0.8$ の向きしか通りません。], [$phi = 180 degree$ を (2) の式に入れると $L \/ (m r) = -0.25 k \/ L$ で、$r$ が負になります。])
  ]
  #further[
    速度の矢印の先が描く曲線を、ホドグラフと呼びます。逆2乗の引力では、軌道が楕円でも双曲線でも、ホドグラフは円（またはその一部）です。ほかの力では、$phi$ で微分しても $r$ が残るので、一般には円になりません（距離に比例する引力では、O′ を中心とする楕円です）。
  ]
]
