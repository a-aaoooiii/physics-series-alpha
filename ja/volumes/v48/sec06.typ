#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：止まった時計の進む速さ dτ/dt を r/M の関数で。正確な式 √(1 − 2M/r)（青）と、弱い重力の近似 1 − M/r（橙の破線）。
// 中性子星の表面 r = 5.8M（M = 2.07 km、R = 12 km）に点。r = 2M で正確な式は0、近似は0.5。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.33
  let sy = 3.0
  line((0, 0), (21 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((21 * sx + 0.08, 0), anchor: "west", lab(size: 8pt)[$r slash M$])
  line((0, 0), (0, 1.16 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.19 * sy), anchor: "south", lab(size: 8pt)[時計の進む速さ$upright(d) tau slash upright(d) t$])
  for k in (2, 5, 10, 15, 20) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 7.5pt)[#k])
  }
  for (v, t) in ((0.5, [0.5]), (1, [1])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 7.5pt)[#t])
  }
  line((0, sy), (20.5 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((12 * sx, sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[遠くに止まった時計])
  let ap = range(0, 41).map(j => { let x = 2 + 18.5 * j / 40; (x * sx, (1 - 1 / x) * sy) })
  let ex = range(0, 81).map(j => { let x = 2 + 18.5 * calc.pow(j / 80, 2); (x * sx, calc.sqrt(1 - 2 / x) * sy) })
  line(..ap, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line(..ex, stroke: 1.4pt + c.blue)
  let xn = 5.8
  let yn = calc.sqrt(1 - 2 / xn)
  line((xn * sx, 0), (xn * sx, yn * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  circle((xn * sx, yn * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((xn * sx + 0.12, 0.68 * sy), anchor: "west", lab(size: 7.5pt)[中性子星の表面（$r = 5.8 M$）])
  let lx = 10.5 * sx
  line((lx, 0.40 * sy), (lx + 0.6, 0.40 * sy), stroke: 1.4pt + c.blue)
  content((lx + 0.7, 0.40 * sy), anchor: "west", lab(size: 7.5pt)[$sqrt(1 - 2 M slash r)$（正確な式）])
  line((lx, 0.24 * sy), (lx + 0.6, 0.24 * sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((lx + 0.7, 0.24 * sy), anchor: "west", lab(size: 7.5pt)[$1 - M slash r$（弱い重力の近似）])
})

// 図6.2：中性子星（R = 5.8M）のまわりの赤道面の空間を、平らな3~次元空間の回転面として描いた断面（縦横同じ縮尺）。
// 外側は z = √(8M(r − 2M))（青）。天体の中は、密度が一様な星の場合の形（半径 a = √(R³/2M) の球の一部、灰の破線）で、
// 表面で外側の面となめらかにつながる。上下の方向は、実際の空間にはない。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.3
  let R = 5.8
  let rmax = 14.0
  let zext(r) = calc.sqrt(8 * (r - 2))
  let a = calc.sqrt(R * R * R / 2)
  let zc = zext(R) + calc.sqrt(a * a - R * R)
  let zint(r) = zc - calc.sqrt(a * a - r * r)
  let z0 = zint(0)
  let P(x, z) = (x * s, (z - z0) * s)
  let outR = range(0, 41).map(j => { let r = R + (rmax - R) * j / 40; P(r, zext(r)) })
  let outL = outR.map(p => (-p.at(0), p.at(1)))
  let inn = range(0, 41).map(j => { let r = -R + 2 * R * j / 40; P(r, zint(calc.abs(r))) })
  line(..inn, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  line(..outR, stroke: 1.4pt + c.blue)
  line(..outL, stroke: 1.4pt + c.blue)
  for sg in (-1, 1) {
    circle(P(sg * R, zext(R)), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((P(R, zext(R)).at(0) + 0.15, P(R, zext(R)).at(1) - 0.05), anchor: "north-west", lab(size: 7.5pt)[天体の表面（$r = R$）])
  content((0, P(0, z0).at(1) - 0.2), anchor: "north", lab(size: 7.5pt, fill: c.sub)[天体の中（この計量ではない）])
  content((P(rmax, zext(rmax)).at(0) + 0.1, P(rmax, zext(rmax)).at(1)), anchor: "west", lab(size: 7.5pt, fill: c.blue)[遠くでは平らに近づく])
  // 横の目盛り：r
  let yb = -0.85
  line((0, yb), (rmax * s + 0.3, yb), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((rmax * s + 0.35, yb), anchor: "west", lab(size: 8pt)[$r$])
  for (v, t) in ((0, [0]), (R, [$R$]), (10, [$10 M$])) {
    line((v * s, yb), (v * s, yb - 0.08), stroke: 0.5pt + c.sub)
    content((v * s, yb - 0.12), anchor: "north", lab(size: 7.5pt)[#t])
  }
})

#opener(no: 6, title: [シュヴァルツシルト時空], subtitle: [球対称な天体のまわりの時空を読む])

#goals(time: [100〜120分],
  [$G = c = 1$の単位で質量を長さで表し、#strong[シュヴァルツシルト計量]の成分を読んで、遠くではニュートン極限に戻ることを確かめられる],
  [止まった時計の進み方と、動径方向の距離を計算できる],
  [計量が$t$と$phi$によらないことから、保存量$E$と$L$を導ける],
)

#prereq[#box[第2節]（重力赤方偏移）、#box[第3節]（時空の計量）、#box[第4節]（測地線方程式のオイラー-ラグランジュの形）、#box[第5節]（ニュートン極限）、#box[第5巻]#sym.wj;#box[第7節]（球座標）、#box[第47巻]#sym.wj;#box[第3節]（第一基本形式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第5節]で、重力が弱ければ、ニュートンの重力が戻ってくることを見ました。けれども、中性子星の表面（#h(1.2pt)$|Phi| approx 0.17$）では、弱い重力の近似は使えません。

太陽系の中でも、水星の軌道や、太陽のそばを通る星の光を精密に測ると、ニュートンの重力からの小さなずれが見えてきます。

こうした計算には、近似の$g_(0 0) approx -(1 + 2 Phi)$ではなく、計量の全体が必要です。この節では、球対称で回転しない天体の外側の計量（シュヴァルツシルト計量）を与えられたものとして使い、その読み方を学びます。

#recall(src: [#box[第2〜5節]、#box[第5巻]#sym.wj;#box[第7節]、#box[第47巻]#sym.wj;#box[第3節]])[
  - 時空の計量（#box[第3節]）：時空の近い2点の間隔は$upright(d) s^2 = g_(mu nu) dif x^mu dif x^nu$で、時間的な世界線では、固有時が$upright(d) tau^2 = -upright(d) s^2$です。
  - ニュートン極限（#box[第5節]）：$c = 1$で$g_(0 0) approx -(1 + 2 Phi)$、質量$M$の天体のまわりでは$Phi = -G M slash r$です。
  - 重力赤方偏移（#box[第2節]）：重力ポテンシャルの低い場所の時計は、ゆっくり進みます。低い場所から出た光を高い場所で受けると、振動数は小さく見えます。
  - 球座標（#box[第5巻]#sym.wj;#box[第7節]）：3~つの向きの小さな長さ$dif r$、$r dif theta$、$r sin theta dif phi$はたがいに垂直なので、平らな空間では$upright(d) l^2 = upright(d) r^2 + r^2 (dif theta^2 + sin^2 theta dif phi^2)$です。
  - 第一基本形式（#box[第47巻]#sym.wj;#box[第3節]）：曲面$bold(r)(u, v)$の上の線要素は
    $ upright(d) s^2 = abs(bold(r)_u)^2 dif u^2 + 2 (bold(r)_u dot bold(r)_v) dif u dif v + abs(bold(r)_v)^2 dif v^2 $
    です。
  - 測地線方程式（#box[第4節]ステップ3）：オイラー-ラグランジュ方程式の形で$upright(d)(g_(mu nu) u^nu) slash upright(d) tau = (1 slash 2) partial_mu g_(alpha beta) u^alpha u^beta$とも書けます。4元速度$u^mu = upright(d) x^mu slash upright(d) tau$は、規格化の式$g_(mu nu) u^mu u^nu = -1$を満たします（#box[第4節]の定理）。
]

#part[質量を長さで測る]

#step(1, [$G = 1$の単位])[
  #box[第3節]から、時間を、光がそのあいだに進む距離で測る$c = 1$の単位を使ってきました。この節からは、さらに万有引力定数も$G = 1$とします。

  SIでは$G M slash c^2$が長さの次元をもつので、質量$M$の天体を、長さ
  $ (G M) / c^2 = (7.42 times 10^(-28) "m/kg") times M $
  で表します。たとえば地球（$5.97 times 10^24$~kg）は$4.43$~mm、太陽（$1.99 times 10^30$~kg）は$1.48$~kmです。ここからは、$M$と書いたら、この長さのことです。

  この単位では$Phi = -M slash r$で、単位のない数です。SIに戻すときは、$M$を$G M slash c^2$に、時間$t$を$c t$に置きかえます。
]

#definition(title: [定義　シュヴァルツシルト計量])[
  質量$M$の天体が球対称で、回転せず、時間とともに変わらないとき、天体の外側の時空の計量
  $ upright(d) s^2 = -(1 - (2 M) / r) dif t^2 + (dif r^2) / (1 - 2 M slash r) + r^2 (dif theta^2 + sin^2 theta dif phi^2) $
  を#strong[シュヴァルツシルト計量]（Schwarzschild metric）と呼びます（$G = c = 1$）。

  長さ$r_"s" = 2 M$を#strong[シュヴァルツシルト半径]（Schwarzschild radius）と呼びます。
]

#readeq[
  - #strong[遠くでは平ら]：$r -> infinity$で$2 M slash r -> 0$なので、球座標で書いたミンコフスキー計量$-upright(d) t^2 + dif r^2 + r^2 (dif theta^2 + sin^2 theta dif phi^2)$に戻ります。$t$は、遠くに止まった観測者の時計の時間です。
  - #strong[$g_(t t)$はニュートン極限と同じ形]：添字を座標の名前で書くと、$g_(t t) = -(1 - 2 M slash r)$です。$Phi = -M slash r$とおけば$-(1 + 2 Phi)$で、#box[第5節]の形が、この座標$r$で書くと近似なしで成り立っています。
  - #strong[$r$の意味]：$t$と$r$を一定にした球面の計量は$r^2 (dif theta^2 + sin^2 theta dif phi^2)$なので、面積は$4 pi r^2$、赤道の長さは$2 pi r$です。$r$は、この性質で決めた座標です。
  - #strong[空間も曲がっている]：$g_(r r) = 1 slash (1 - 2 M slash r) > 1$なので、面積$4 pi r^2$の球面どうしの間隔が、平らな空間の$dif r$より長く、空間の部分も平らではありません。弱い重力では$g_(r r) approx 1 + 2 M slash r$で、ずれの大きさは$g_(t t)$と同じです。ニュートン極限では見えませんでしたが、光の曲がり（#box[第8節]）では表れます。
]

#example("read-6",split:false,title: [天体のシュヴァルツシルト半径])[
  地球は$2 M = 8.87$~mmで、半径6371~kmの$1.4 times 10^(-9)$~倍です。太陽は$2 M = 2.95$~kmで、半径$6.96 times 10^5$~kmの$4.2 times 10^(-6)$~倍です。

  質量が太陽の1.4~倍で半径12~kmの中性子星では、$2 M = 4.1$~kmで、半径の0.34~倍に達します。

  どれも$2 M$は天体の内側にあり、天体の外側の式であるこの計量は、そこでは使えません。$2 M slash R$は、表面での$2 |Phi|$です。
]

#part[止まった時計と、動径方向の距離]

#step(2, [止まった時計])[
  $r$、$theta$、$phi$を一定にして止まっている時計では、$upright(d) r = upright(d) theta = upright(d) phi = 0$なので
  $ upright(d) tau^2 = (1 - (2 M) / r) dif t^2, quad upright(d) tau = sqrt(1 - (2 M) / r) dif t $
  です。遠方では$upright(d) tau=upright(d) t$なので、半径$r$で静止した時計は遠方の時計の$sqrt(1-2 M slash r)$~倍の速さで進みます。$2 M slash r$が小さいときは$sqrt(1-2 M slash r) approx 1-M slash r=1+Phi$となり、#box[第2節]の結果に戻ります。
]

#step(3, [光の振動数をくらべる])[
  $r_1$に止まった光源から、$r_2$に止まった観測者へ光を送ります。計量は$t$によらないので、波の山が出てから届くまでの道すじは、次の山でもまったく同じで、$t$だけが$Delta t$ずれます。

  そのため、山と山の間隔は、出るときも届くときも、$t$で測って同じ$Delta t$です。それぞれの場所の時計で測ると
  $ Delta tau_1 = sqrt(1 - (2 M) / r_1) Delta t, quad Delta tau_2 = sqrt(1 - (2 M) / r_2) Delta t $
  で、振動数は$f = 1 slash Delta tau$です。
]

#theorem(title: [定理　止まった時計と赤方偏移])[
  シュヴァルツシルト時空で、$r$に止まった時計は$upright(d) tau = sqrt(1 - 2 M slash r) dif t$で進みます（$t$は遠くに止まった時計の時間）。

  $r_1$から出た光を$r_2$で受けると、それぞれの場所の時計で測った振動数の比は
  $ f_2 / f_1 = sqrt((1 - 2 M slash r_1) / (1 - 2 M slash r_2)) $
  です。
]

$r_1 < r_2$なら$f_2 < f_1$で、下から出た光は、上では振動数が小さく見えます。弱い重力では$f_2 slash f_1 approx 1 - M slash r_1 + M slash r_2 = 1 - (Phi_2 - Phi_1)$で、#box[第2節]の式に戻ります。

$2 M slash r$が大きくなると、近似の$1 - M slash r$からずれていきます（図6.1）。

#zu("6.1", fig61, [止まった時計の進む速さ。正確な式（青）と弱い重力の近似（橙）は、遠くではよく合うが、$r$が$2 M$に近づくと大きくずれる。中性子星の表面では、ずれが2%ほどある。])

#step(4, [動径方向の距離])[
  同じ座標時刻$t$に、角度$theta$、$phi$が同じで半径だけが$dif r>0$異なる2点を考えます。そこに静止した人が物差しで測る距離は、計量の空間部分から
  $ upright(d) l = (dif r) / sqrt(1 - 2 M slash r) $
  です。分母が1より小さいので、物差しで測る距離は半径の差より長くなります。$r_1$から$r_2$まで足し合わせると
  $ l = [sqrt(r (r - 2 M)) + 2 M ln(sqrt(r) + sqrt(r - 2 M))]_(r_1)^(r_2) $
  です（かっこの中を$r$で微分すると、$1 slash sqrt(1 - 2 M slash r)$に戻ります）。弱い重力では$1 slash sqrt(1 - 2 M slash r) approx 1 + M slash r$なので、長くなる分は$M ln(r_2 slash r_1)$です。

  太陽の表面から地球の軌道（$1.50 times 10^11$~m）までなら、$1.48 "km" times ln 215 approx 7.9$~kmだけ長くなります。
]

#step(5, [空間の曲がりを形で見る])[
  赤道面（$theta = pi slash 2$）で、時刻を1~つ決めた空間の計量は
  $ upright(d) l^2 = (dif r^2) / (1 - 2 M slash r) + r^2 dif phi^2 $
  です。これを、平らな3~次元空間の中の回転面$bold(r) = (r cos phi, r sin phi, z(r))$の第一基本形式とくらべます。$bold(r)_r = (cos phi, sin phi, z')$、$bold(r)_phi = (-r sin phi, r cos phi, 0)$から
  $ upright(d) l^2 = (1 + z'^2) dif r^2 + r^2 dif phi^2 quad (z' = upright(d) z slash upright(d) r) $
  なので、$1 + z'^2 = 1 slash (1 - 2 M slash r)$、つまり$z' = sqrt(2 M slash (r - 2 M))$です。積分すると
  $ z = sqrt(8 M (r - 2 M)) $
  で、放物線を軸のまわりに回した面です（図6.2）。この面に沿った長さが、ステップ4の距離です。上下の方向は、曲がり方を目に見せるために足した方向で、実際の空間にはありません。
]

#zu("6.2", fig62, [中性子星（$R = 5.8 M$）のまわりの赤道面の空間を、回転面として描いた断面（縦横は同じ縮尺）。天体の中（灰の破線）は計量が違い、密度が一様な星の形を描いた。])

#part[測地線の保存量]

#step(6, [計量が座標によらないとき])[
  測地線は、オイラー-ラグランジュ方程式の形
  $ dif / (dif tau) (g_(mu nu) u^nu) = 1 / 2 partial_mu g_(alpha beta) u^alpha u^beta $
  を満たします。計量がある座標$x^mu$によらなければ、右辺は0なので、$g_(mu nu) u^nu$は一定です。シュヴァルツシルト計量は$t$にも$phi$にもよらないので、#h(1.2pt)$-g_(t t) dot(t) = (1 - 2 M slash r) dot(t)$と$g_(phi phi) dot(phi) = r^2 sin^2 theta thin dot(phi)$が一定です（ドットは$tau$での微分）。

  天体は球対称なので、はじめの位置と速度が赤道面$theta = pi slash 2$に入るように座標を選べます。$theta$の方程式は
  $ dif / (dif tau) (r^2 dot(theta)) = r^2 sin theta cos theta thin dot(phi)^2 $
  で、$theta = pi slash 2$、$dot(theta) = 0$はこれを満たすので、物体はずっと赤道面の中を動きます。
]

#theorem(title: [定理　シュヴァルツシルト時空の保存量])[
  シュヴァルツシルト時空の測地線は、座標をうまく選ぶと赤道面$theta = pi slash 2$の中にあり、
  $ E = (1 - (2 M) / r) (dif t) / (dif tau), quad L = r^2 (dif phi) / (dif tau) $
  は一定です。
]

#readeq[
  - #strong[$E$は1~kgあたりのエネルギー]：遠くで止まっている物体では$dot(t) = 1$で$E = 1$です（静止エネルギー、$c = 1$）。#box[第5節]の確認問題5.1の$E$と同じ式で、弱い重力でゆっくり動くときは$E approx 1 + Phi + v^2 slash 2$です。
  - #strong[$L$は1~kgあたりの角運動量]：ゆっくり動くときは$upright(d) tau approx dif t$なので、$L approx r^2 upright(d) phi slash upright(d) t$で、ニュートン力学の1~kgあたりの角運動量です。
]

#stuck[
  #qa(
    [$t$や$r$は、だれが測る時間や距離ですか。],
    [$t$は遠くに止まった観測者の時計の時間で、天体の近くに止まった人の時計（固有時$tau$）は、$t$よりゆっくり進みます（ステップ2）。$r$は球面の面積から決めた座標で、物差しで測る距離は$l$です（ステップ4）。座標は時空の点の番地なので、測れる量は、計量を使って固有時や距離に直してからくらべます。],
  )
]

#misread[
  「$r$は天体の中心からの距離だ」は誤りです。$r$は、球面の面積が$4 pi r^2$になるように決めた座標で、動径方向に物差しで測った距離は、$r$の差より長くなります（ステップ4）。

  また、この計量は天体の外側だけのものなので、中心までの距離は、この式からは決まりません。
]

#summary[球対称な天体の外の真空では、静止した時計は遠方の時計の$sqrt(1-2 M slash r)$~倍の速さで進みます。赤道面を自由落下する物体では$E$と$L$が保存されます。]

#exercise("E6-0", [時計と物差しで半径を調べる],kind:[例題])[
$G=c=1$とします。球対称な天体の外で静止した時計が、遠方の時計の0.8~倍の速さで進みます。シュヴァルツシルト座標の半径$r$を質量$M$で表し、同じ座標時刻で測った微小な動径距離が$dif r>0$の何倍になるか求めてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $G = c = 1$の単位を使います（$G slash c^2 = 7.42 times 10^(-28)$~#box[m/kg]）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　月（$7.35 times 10^22$~kg）と木星（$1.90 times 10^27$~kg）の質量を、長さで表しなさい。],
    [(2)　白色矮星のシリウスB（質量は太陽の1.02~倍、半径$5.6 times 10^6$~m）のシュヴァルツシルト半径を求め、半径の何倍か答えなさい。#box[第5節]の$|Phi| = 2.7 times 10^(-4)$とくらべなさい。],
    [(3)　止まった時計の式$upright(d) tau = sqrt(1 - 2 M slash r) dif t$をSIの式に書き直し、$r$が大きいとき、ニュートン極限の$upright(d) tau approx (1 + Phi slash c^2) dif t$（$Phi = -G M slash r$）に戻ることを確かめなさい。],
  )
]

#exercise("s6.2", [6.2])[
  止まった時計の進み方と、光の振動数を調べます（$G = c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　中性子星（$M = 2.07$~km、半径$R = 12$~km）の表面に止まった時計は、遠くの時計の何倍の速さで進みますか。弱い重力の近似$1 - M slash R$とくらべなさい。],
    [(2)　この表面から出た光は、遠くでは波長が何倍に見えますか。],
    [(3)　$r = 4 M$と$r = 8 M$に止まった2~つの時計の、進む速さの比を求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  距離と保存量を調べます（$G = c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$M slash r$の1~次までで、$r_1$から$r_2$までの動径方向の距離が$r_2 - r_1 + M ln(r_2 slash r_1)$になることを示しなさい。],
    [(2)　赤道面の測地線で、規格化の式に$E$と$L$を入れると、$dot(r)^2 = E^2 - (1 - 2 M slash r)(1 + L^2 slash r^2)$になることを示しなさい。],
    [(3)　まっすぐ落ちる物体（$E = 1$、$L = 0$）の速さを、その場に止まった観測者が自分の物差しと時計で測ると$sqrt(2 M slash r)$になることを示し、$r = 5.8 M$での値を求めなさい。],
  )
]

#deepdive[
  この計量は、アインシュタイン方程式の球対称な真空の解として導かれ（#box[第49巻]#sym.wj;#box[第3節]「シュヴァルツシルト解」）、天体が膨らんだり縮んだりしても、球対称なら外側はこの形です（バーコフの定理）。

  $r = 2 M$で$g_(r r)$が無限大になるのは座標の選び方のためで、そこまで縮んだ天体は#box[第49巻]#sym.wj;#box[第4節]「ブラックホール」で調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$G = c = 1$の単位で質量を長さで表し、シュヴァルツシルト計量の成分を読んで、遠くでニュートン極限に戻ることを確かめられる], [ステップ1、#study-ref("read-6")[解説例「天体のシュヴァルツシルト半径」]、定義（シュヴァルツシルト計量）、式を読む（1~つめ）、よくある誤解、確認問題6.1]),
  ([止まった時計の進み方と、動径方向の距離を計算できる], [ステップ2〜5、定理（止まった時計と赤方偏移）、図6.1・6.2、手が止まりやすいところ、確認問題6.2、6.3(1)]),
  ([計量が$t$と$phi$によらないことから、保存量$E$と$L$を導ける], [ステップ6、定理（保存量）、確認問題6.3(2)(3)]),
)

#nextsec([第7節　近日点移動])[
  保存量$E$と$L$から、惑星の軌道の方程式を作ります。ニュートンの楕円軌道からの小さなずれが、水星の近日点が少しずつ回っていく動き（100~年で43~秒角）を説明することを確かめます。
]
]
