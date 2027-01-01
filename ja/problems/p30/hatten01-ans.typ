#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 単位の途中で改行しないように、改行しない文字（U+2060）をはさむ
#let mev1 = [MeV#sym.wj$\/c$]

// 図1：Mc² = 135 MeV、E = 225 MeV の楕円。O = (0, 0)、中心 C = (90, 0)、O′ = (180, 0)、長半径 112.5、短半径 67.5（単位 MeV/c）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.036
  let a = 112.5
  let b = 67.5
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  line((-42 * s, 0), (232 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((232 * s + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$bold(P)$ の向き])
  curve(t => ((90 + a * calc.cos(t)) * s, b * calc.sin(t) * s), 0, 2 * calc.pi, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  // 1組の例：止まって見える系で α = 62°
  let al = 62deg
  let q = ((90 + a * calc.cos(al)) * s, b * calc.sin(al) * s)
  arr((0, 0), q, color: c.orange, w: 1.4pt, s: 0.55)
  arr(q, (180 * s, 0), color: c.purple, w: 1.4pt, s: 0.55)
  content((0.5 * q.at(0) - 0.1, 0.5 * q.at(1) + 0.08), anchor: "south-east", lab(fill: c.orange)[$bold(p)_1$])
  content((0.5 * (q.at(0) + 180 * s) + 0.12, 0.5 * q.at(1) + 0.1), anchor: "south-west", lab(fill: c.purple)[$bold(p)_2$])
  // 短半径の端 B と、直角三角形 OCB
  line((90 * s, 0), (90 * s, -b * s), stroke: dot)
  line((0, 0), (90 * s, -b * s), stroke: dot)
  content((90 * s + 0.08, -0.5 * b * s), anchor: "west", lab(size: 8pt)[短半径 $67.5$])
  content((42 * s, -0.62 * b * s), anchor: "north-east", lab(size: 8pt)[$112.5$])
  for (x, y, t, an, dx, dy) in ((0, 0, [O], "north-east", -0.05, -0.08), (90, 0, [C], "south", 0, 0.08), (180, 0, [$upright(O')$], "north", 0.02, -0.1), (90, -b, [B], "north", 0, -0.09)) {
    circle((x * s, y * s), radius: 0.055, fill: c.ink, stroke: none)
    content((x * s + dx, y * s + dy), anchor: an, lab(size: 8.5pt, t))
  }
  circle(q, radius: 0.055, fill: c.ink, stroke: none)
  content((q.at(0) + 0.05, q.at(1) + 0.08), anchor: "south-west", lab(size: 8.5pt)[Q])
  // 両端
  content((-22.5 * s - 0.08, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$-22.5$])
  content((202.5 * s + 0.08, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$202.5$])
  // 寸法 OC、CO′
  let y0 = -b * s - 0.62
  for (x0, x1, t) in ((0, 90, [$90$]), (90, 180, [$90$])) {
    line((x0 * s, y0), (x1 * s, y0), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content(((x0 + x1) / 2 * s, y0 - 0.07), anchor: "north", lab(size: 8pt, t))
  }
})

// 図2：200 MeV/c の π⁺ から出る μ⁺ の運動量。中心 157.3、半径 52.0 と 29.8、接線の角 11.3°
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.036
  let xc = 157.3
  let a = 52.0
  let b = 29.8
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-8 * s, 0), (240 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((240 * s + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$pi^+$ の向き])
  curve(t => ((xc + a * calc.cos(t)) * s, b * calc.sin(t) * s), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  // 接点：cosα = −0.331
  let ca = -0.3308
  let sa = calc.sqrt(1 - ca * ca)
  let tp = ((xc + a * ca) * s, b * sa * s)
  line((0, 0), (tp.at(0) * 1.42, tp.at(1) * 1.42), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, 0), tp, color: c.orange, w: 1.4pt, s: 0.55)
  arc((60 * s, 0), start: 0deg, stop: 11.34deg, radius: 60 * s, stroke: (paint: c.ink, thickness: 0.6pt))
  content((63 * s, 0.2), anchor: "west", lab(size: 8pt)[$11.3 degree$])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((-0.05, -0.08), anchor: "north-east", lab(size: 8.5pt)[O])
  circle((xc * s, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((xc * s, -0.09), anchor: "north", lab(size: 8pt)[中心 $157.3$])
  content(((xc - a) * s - 0.08, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$105.3$])
  content(((xc + a) * s + 0.08, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$209.4$])
})

#solution([1], level: "hatten", title: [飛びながら2つに分かれる粒子], aim: [4元運動量の保存を1つの図形に直し、すべての向きの分かれ方を1枚の図で見通すこと。止まって見える系の「どの向きにも同じ割合」を、ローレンツ変換で S の分布に直すこと。], fuda: "30-1, 30-4, 30-6, 6-6", back: [第4節の4元運動量保存と、止まった粒子が2つに分かれるときのエネルギー、第6節の光子の4元運動量、第1節の成分の変換、第6巻第6節の楕円の焦点・長半径・短半径])[
  #plan[
    エネルギーと運動量の保存を、2つの矢印についての条件とみます。光子ではエネルギーが矢印の長さに比例するので、保存則は「矢印のつなぎ方」と「長さの和」の条件になります。

    (2) の分布は、粒子が止まって見える系で考えてから、S へローレンツ変換します。開く角は、2本の矢印と $bold(P)$ がつくる三角形で求めます。

    (3) の $mu^+$ には質量があり、エネルギーが矢印の長さに比例しません。そこで、変換の式から矢印の先の曲線を求め、O がその内側にあるか外側にあるかを調べます。
  ]
  #solve[
    #strong[(1)]　もう1つの光子の運動量を $bold(p)_2$ とします。光子のエネルギーは運動量の大きさの $c$ 倍なので、運動量とエネルギーの保存は、次の2つの式です。
    $ bold(p)_1 + bold(p)_2 = bold(P), quad abs(bold(p)_1) + abs(bold(p)_2) = E / c $

    O から $bold(P)$ だけ進んだ点を O′、$bold(p)_1$ の矢印の先を Q とします。1つめの式から、Q から O′ へ引いた矢印は $bold(P) - bold(p)_1 = bold(p)_2$ です。そこで、2つめの式は長さの式になります。
    $ upright("OQ") + upright("QO")' = E / c $

    右辺は、光子の向きによらない定数です。2点 O、O′ からの距離の和が一定なので、Q は、O と O′ を焦点とする楕円の上にあります。逆に、楕円の上のどの点を Q に選んでも、2つの保存則は両方とも成り立ちます。光子の向きを変えると、Q は楕円の全体を動きます。

    #strong[大きさ]　楕円の上の点では、焦点からの距離の和が長半径の2倍なので、長半径は $E \/ (2 c)$ です。中心 C は OO′ のまん中で、O から $P \/ 2$ のところにあります。短半径の端を B とすると、B は O と O′ から同じ距離にあるので、$upright("OB") = E \/ (2 c)$ です。直角三角形 OCB で、三平方の定理を使います。
    $ upright("CB")^2 = (E / (2 c))^2 - (P / 2)^2 = (E^2 - P^2 c^2) / (4 c^2) = (M^2 c^4) / (4 c^2) $
    最後の等号で、エネルギー運動量関係 $E^2 = (P c)^2 + (M c^2)^2$ を使いました。短半径は $M c \/ 2$ で、粒子の速さによりません。離心率は、中心から焦点までの距離と長半径の比なので、$P c \/ E$ です。$bold(P) = E bold(u) \/ c^2$（$bold(u)$ は粒子の速度）から、これは $beta$ に等しい値です。

    #strong[数値]　$P c = sqrt(225^2 - 135^2) = 180$~MeV です。長半径は $112.5$、短半径は $67.5$、O から C までは $90$（どれも #mev1）で、曲線は図1のようになります。楕円は、O の前方 $90 + 112.5 = 202.5$ と、後方 $112.5 - 90 = 22.5$ のところで $bold(P)$ の線と交わります。

    #zu([1], fig1, [$M c^2 = 135$~MeV、$E = 225$~MeV のとき、光子の運動量 $bold(p)_1$ の先 Q がえがく楕円（数の単位は #mev1）。O と O′ が焦点。Q から O′ への矢印が、もう1つの光子の運動量 $bold(p)_2$ になる。粒子の道すじではなく、運動量の図。])

    #kotae[O と、O から $bold(P)$ だけ進んだ点を焦点とする楕円。長半径 $E \/ (2 c)$、短半径 $M c \/ 2$、離心率 $P c \/ E = beta$。数値では $112.5$~#mev1、$67.5$~#mev1、$0.80$（図1）。]

    #strong[(2)]　#strong[止まって見える系]　粒子が止まって見える系では、運動量の和が0なので、2つの光子は反対の向きに、同じエネルギー $M c^2 \/ 2$ で出ます。$bold(p)_1$ が、S での粒子の進む向きとなす角を $alpha$ とすると、時間成分と、進む向きの成分は
    $ (M c) / 2, quad (M c) / 2 cos alpha $
    です。この系から見ると、S は、粒子の進む向きと反対の向きに速さ $beta c$ で動いています。$gamma = 1 \/ sqrt(1 - beta^2)$ として、S での時間成分 $E_1 \/ c$ は次のようになります。
    $ E_1 / c = gamma ((M c) / 2 + beta (M c) / 2 cos alpha) $
    粒子のエネルギーは $E = gamma M c^2$ なので、両辺に $c$ をかけると
    $ E_1 = E / 2 (1 + beta cos alpha) $
    です。$cos alpha$ は $-1$ から $1$ まで動くので、$E_1$ は $(1 - beta) E \/ 2$ から $(1 + beta) E \/ 2$ までです。$beta = 180 \/ 225 = 0.80$ なので、$22.5$~MeV から $202.5$~MeV までになります。

    #strong[割合]　角が $alpha$ と $alpha + upright(d) alpha$ のあいだの向きは、立体角 $2 pi sin alpha dif alpha$ を占めます。全体は $4 pi$ なので、光子1つがそこに入る割合は
    $ (2 pi sin alpha dif alpha) / (4 pi) = 1 / 2 abs(dif (cos alpha)) $
    です。つまり、$cos alpha$ の幅が同じなら、どこでも割合は同じです。$E_1$ は $cos alpha$ の1次式なので、エネルギーの幅が同じなら、やはりどこでも割合は同じです。

    分布の幅は $beta E = P c = 180$~MeV なので、たとえば幅 $10$~MeV ごとに $10 \/ 180 = 5.6$% ずつ入ります。もう1つの光子のエネルギー $E - E_1$ も、同じ範囲に一様に分布します。

    #par(justify: false)[#strong[開く角]　2つの光子の進む向きのなす角を $psi$、エネルギーを $E_1$、$E_2$ とします。$bold(p)_1 + bold(p)_2 = bold(P)$ の両辺の大きさの2乗に $c^2$ をかけた式と、$E_1 + E_2 = E$ の2乗を並べます。]
    $ E_1^2 + E_2^2 + 2 E_1 E_2 cos psi = P^2 c^2, quad E_1^2 + E_2^2 + 2 E_1 E_2 = E^2 $
    右の式から左の式を引き、$1 - cos psi = 2 sin^2 (psi \/ 2)$ を使います。
    $ 4 E_1 E_2 sin^2 psi / 2 = E^2 - P^2 c^2 = M^2 c^4 $
    左辺の積が一定なので、$psi$ がいちばん小さいのは、$E_1 E_2$ がいちばん大きいときです。和が $E$ に決まっているので
    $ E_1 E_2 = E^2 / 4 - (E_1 - E_2)^2 / 4 <= E^2 / 4 $
    で、最大は $E_1 = E_2 = E \/ 2$ のときです。したがって
    $ sin psi / 2 >= (M c^2) / E = 135 / 225 = 0.600 $
    です。与えられた値から $psi \/ 2 >= 36.86 degree$ なので、$psi$ の最小値は $73.7 degree$ です。図1では、Q が短半径の端にあるときにあたります。

    #kotae[$22.5$~MeV から $202.5$~MeV まで、エネルギーの幅ごとに同じ割合（一様）。\ 開く角の最小値は約 $74 degree$（$sin(psi \/ 2) = M c^2 \/ E$、2つのエネルギーが等しいとき）。]

    #strong[(3)]　#strong[止まって見える系]　$pi^+$ の質量を $M$、$mu^+$ の質量を $m$ とします。$pi^+$ が止まって見える系で、$mu^+$ のエネルギーを $E^*$、運動量の大きさを $p^*$ とします。もう1つの粒子は質量が0で、運動量の大きさは同じ $p^*$ なので、エネルギーは $p^* c$ です。エネルギーの保存と、$mu^+$ のエネルギー運動量関係は
    $ E^* + p^* c = M c^2, quad (E^* - p^* c) (E^* + p^* c) = m^2 c^4 $
    です。右の式を左の式で割ると $E^* - p^* c = m^2 c^2 \/ M$ です。和と差から、次の値が求まります。
    $ E^* = (M^2 + m^2) / (2 M) c^2 = 109.8 "MeV", quad p^* c = (M^2 - m^2) / (2 M) c^2 = 29.78 "MeV" $

    #strong[S での矢印の先]　$pi^+$ の進む向きの成分を $p_x$、それに垂直な成分を $p_y$ とします。(2) と同じ向きの変換で、角 $alpha$ の向きに出た $mu^+$ の S での運動量は
    $ p_x = gamma (p^* cos alpha + (beta E^*) / c), quad p_y = p^* sin alpha $
    です。$cos^2 alpha + sin^2 alpha = 1$ から $alpha$ を消すと、矢印の先の曲線は次の楕円です。
    $ ((p_x - gamma beta E^* \/ c) / (gamma p^*))^2 + (p_y / p^*)^2 = 1 $
    中心は O から前へ $gamma beta E^* \/ c$、半径は $gamma p^*$ と $p^*$ です。光子の場合は $E^* = p^* c$ なので O が焦点でした。$mu^+$ では $E^* > p^* c$ なので、楕円は O からもっと前へずれていて、O は焦点ではありません（図2は、$pi^+$ の運動量が $200$~#mev1 の場合）。

    #zu([2], fig2, [運動量 $200$~#mev1 の $pi^+$ から出る $mu^+$ の運動量の先がえがく楕円（数の単位は #mev1）。O は楕円の外にあり、$mu^+$ の向きは、O から引いた2本の接線（1本を破線でかいた）のあいだに限られる。])

    #strong[いつも前へ出る条件]　$p_x$ がいちばん小さいのは、止まって見える系で真後ろ（$alpha = 180 degree$）に出たときです。これが正になるのは
    $ gamma ((beta E^*) / c - p^*) > 0 quad "つまり" quad beta > (p^* c) / E^* = 29.78 / 109.8 = 0.271 $
    のときです。このとき、O は楕円の外にあります。$p^* c \/ E^*$ は、$pi^+$ が止まって見える系での $mu^+$ の速さ（$c$ 単位）です。$pi^+$ がそれより速く前へ動けば、真後ろに出た $mu^+$ も、S では前へ進みます。

    #par(justify: false)[#strong[最大の角]　$pi^+$ の運動量が $200$~#mev1 のとき、エネルギーは $sqrt(200^2 + 139.6^2) = 243.9$~MeV です。$beta = 200 \/ 243.9 = 0.820$ は $0.271$ より大きいので、O は楕円の外にあります。矢印の向きが $pi^+$ の向きとなす角を $theta$ とし、$beta_* = p^* c \/ E^*$、$k = beta \/ beta_*$ とおくと]
    $ tan theta = p_y / p_x = (sin alpha) / (gamma (cos alpha + k)) $
    です。$k > 1$ なので、分母はいつも正です。$alpha$ で微分すると、分子に残るのは
    $ cos alpha (cos alpha + k) + sin^2 alpha = 1 + k cos alpha $
    です。これは $cos alpha = -1 \/ k$ で正から負に変わるので、そこで $theta$ は最大です。

    #strong[値]　$cos alpha = -1 \/ k$ を入れると、$sin alpha = sqrt(1 - 1 \/ k^2)$、$cos alpha + k = k (1 - 1 \/ k^2)$ です。約分すると
    $ tan theta_"max" = 1 / (gamma k sqrt(1 - 1 \/ k^2)) = 1 / (gamma sqrt(k^2 - 1)) $
    です。$gamma = 243.9 \/ 139.6 = 1.747$、$k = 0.820 \/ 0.271 = 3.02$、$sqrt(k^2 - 1) = 2.853$ なので
    $ tan theta_"max" = 1 / (1.747 times 2.853) = 0.2006 $
    で、与えられた値から $theta_"max" = 11.3 degree$ です。図2の接線の向きです。

    #kotae[$pi^+$ の速さが $0.271 c$ より大きいとき。$200$~#mev1 の $pi^+$ では、最大で $11.3 degree$ それる。]
  ]
  #verify(
    unit: [$E \/ c$ も $M c$ も運動量の単位で、楕円の2つの半径の単位がそろっています。$M c^2 \/ E$ と $p^* c \/ E^*$ は、エネルギーどうしの比で、単位がありません。],
    limit: [粒子が止まっているとき（$P = 0$、$E = M c^2$）、2つの焦点は重なり、楕円は半径 $M c \/ 2$ の円に戻ります。エネルギーの分布の幅 $P c$ は0、開く角の最小値は $180 degree$ で、どれも、反対の向きに同じエネルギーで出ることと合います。],
    number: [光子が真前と真後ろに出るときは $psi = 180 degree$ なので、$4 E_1 E_2 = M^2 c^4$ のはずです。$2 sqrt(22.5 times 202.5) = 2 times 67.5 = 135$~MeV で、合っています。],
  )
  #pitfall[
    #slip([楕円の中心を O に置く], [O は焦点です。中心は、2つの運動量の平均 $bold(P) \/ 2$ のところにあります。], [真前の光子の運動量が $112.5$、真後ろも $112.5$ になり、和が $bold(P)$ の $180$~#mev1 になりません。])
    #slip([(2) で、角 $alpha$ の幅ごとに同じ割合だとする], [同じ割合なのは立体角あたりです。$bold(P)$ の線に近い向きは、立体角がせまくなります。], [分布の上の端の $18$~MeV（全体の幅の10%）に、10%ではなく約20%の光子が入ることになります。真横のまわりの帯が、いちばん広いことを思い出すと気づけます。])
    #slip([(3) で、止まって見える系で真横に出た $mu^+$ が、いちばんそれるとする], [横の成分は真横のとき最大ですが、少し後ろ向きに出たほうが、前へ進む成分が小さくなります。], [$tan theta = 29.78 \/ 157.3$ から $10.7 degree$ になります。図2で、その点への矢印が接線になっていないことで気づけます。])
  ]
  #further[
    (2) の分布の両端の積の平方根は、粒子の速さによらず $M c^2 \/ 2$ です。速さの違う粒子の集まりから光が来るときも、どの粒子の分布も $M c^2 \/ 2$（ここでは $67.5$~MeV）をまたぐので、光のエネルギーの分布から、もとの粒子の質量がわかります。
  ]
]
