#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：当たる点のまわりを拡大した図。接線と z の向きの角 ψ = 32°
#let fig-tangent = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ps = 32deg
  let u(a, k) = (k * calc.cos(a), k * calc.sin(a))
  // 面（接線の下側）
  let L = 2.5
  line(u(ps, L), u(ps, -L), (u(ps, -L).at(0) + 1.0, u(ps, -L).at(1) - 0.35), (u(ps, L).at(0) + 0.55, u(ps, L).at(1) - 1.0), close: true, fill: c.gray-l, stroke: none)
  line(u(ps, -L), u(ps, L), stroke: (paint: c.ink, thickness: 1.2pt))
  content((u(ps, L).at(0) + 0.08, u(ps, L).at(1)), anchor: "west", lab(size: 8pt)[面に接する直線])
  // 法線
  line((0, 0), u(ps + 90deg, 1.7), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content(u(ps + 90deg, 1.78), anchor: "south", lab(size: 8pt, fill: c.sub)[面に垂直な向き])
  // 入る粒子
  line((-3.2, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.2pt))
  arr((-2.4, 0), (-1.7, 0), color: c.blue, w: 1.2pt)
  content((-3.2, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[はじめの速度])
  // 出る粒子
  arr((0, 0), u(2 * ps, 2.4), color: c.blue, w: 1.2pt)
  content((u(2 * ps, 2.4).at(0) - 0.08, u(2 * ps, 2.4).at(1)), anchor: "south", lab(size: 8pt, fill: c.blue)[はね返った速度])
  // z の向き
  line((0, 0), (2.9, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((2.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$ の向き])
  // 角
  arc((0, 0), start: 0deg, stop: ps, radius: 0.95, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content(u(ps / 2, 1.2), lab(size: 8.5pt, fill: c.orange)[$psi$])
  arc((0, 0), start: ps, stop: 2 * ps, radius: 0.85, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content(u(1.5 * ps, 1.1), lab(size: 8.5pt, fill: c.orange)[$psi$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
})

#solution([8], level: "hyojun", title: [クーロン力と同じ散らばり方をする、かたい的], aim: [散らばり方から的の形を逆に求める微分方程式を立てて解くこと。微分断面積だけからは力が決まらないことを、実験の言葉で説明すること。], fuda: "7-9, 7-10, 3-2", back: [第9節の剛体球の散乱と衝突径数、第10節の微分断面積とラザフォードの散乱公式、第3巻第2節の変数分離])[
  #plan[
    なめらかな面は、速度の、面に沿った成分を変えません。このことから、面の傾きが散乱角を決めます。逆に、衝突径数ごとの散乱角がわかっていれば、$rho = b$ での面の傾きがわかります。傾きが $rho$ の関数として決まるので、変数分離の微分方程式を解けば、面の形になります。
  ]
  #solve[
    #strong[(1)]　粒子が当たる点で、面に接する直線が $z$ の向きとなす角を $psi$ とします（図2）。断面の曲線の傾きは $dif rho \/ upright(d) z = tan psi$ です。

    面はなめらかなので、力は面に垂直にはたらきます。速度の、面に沿った成分は変わらず、面に垂直な成分は、速さが変わらないので、向きだけが逆になります。したがって、はね返った速度は、面に接する直線について、はじめの速度と対称な向きになります。はじめの速度（$z$ の向き）は接する直線と角 $psi$ をなすので、はね返った速度も、反対側で角 $psi$ をなします。

    はじめの向きから測ると、はね返った向きは $2 psi$ だけ曲がっています。$theta = 2 psi$ なので、$psi = theta \/ 2$ です。
    #kotae[面に接する直線が $z$ の向きとなす角は $theta \/ 2$。だから $dif rho \/ upright(d) z = tan(theta \/ 2)$。]

    #zu([2], fig-tangent, [粒子が当たる点のまわり。はじめの速度と、はね返った速度は、面に接する直線の両側で、同じ角 $psi$ をなす。散乱角は $theta = 2 psi$ となる。])

    #strong[(2)]　衝突径数 $b$ の粒子は、面の $rho = b$ のところに当たります。そこで $rho = a cos(theta \/ 2)$ とおくと
    $ cos theta / 2 = rho / a, quad sin theta / 2 = sqrt(1 - rho^2 / a^2) $
    なので、(1) の式は次のようになります。
    $ (dif rho) / (dif z) = tan theta / 2 = (sin(theta \/ 2)) / (cos(theta \/ 2)) = sqrt(a^2 - rho^2) / rho $
    右辺は $rho$ だけの関数なので、変数を分けて積分します。
    $ integral rho / sqrt(a^2 - rho^2) dif rho = integral dif z, quad -sqrt(a^2 - rho^2) = z + C $
    左辺の積分は、$sqrt(a^2 - rho^2)$ を $rho$ で微分すると $-rho \/ sqrt(a^2 - rho^2)$ になることからわかります。先端が原点（$z = 0$ で $rho = 0$）なので、$C = -a$ です。

    したがって $sqrt(a^2 - rho^2) = a - z$ です。両辺を2乗して整理すると
    $ rho^2 + (z - a)^2 = a^2 $
    で、中心が $z = a$、半径 $a$ の球面です。左辺の平方根は0以上なので、$z <= a$、つまりビームの来る側の半分です。粒子が当たるのは、この半分だけです。
    #kotae[$rho^2 + (z - a)^2 = a^2$（$0 <= z <= a$）。半径 $a$ の球面の、ビームに向いた半分。]

    #strong[(3)]　$rho = p cot(theta \/ 2)$ なので、$tan(theta \/ 2) = p \/ rho$ です。(1) の式は
    $ (dif rho) / (dif z) = p / rho $
    で、変数を分けて積分すると
    $ integral rho dif rho = integral p dif z, quad 1 / 2 rho^2 = p z + C $
    です。先端が原点なので $C = 0$ で、$rho^2 = 2 p z$ です。断面は放物線で、面は、それを軸のまわりに回した形です。

    次に、この面を $rho = sqrt(3) p$ のところで切り落とします。当たるのは、衝突径数が $b <= sqrt(3) p$ の粒子だけです。$b = p cot(theta \/ 2)$ を入れて、両辺を $p$ で割ると
    $ cot theta / 2 <= sqrt(3) $
    です。$cot 30 degree = sqrt(3)$ で、$cot$ は角が大きいほど小さくなるので、$theta \/ 2 >= 30 degree$、つまり $theta >= 60 degree$ です。軸に近いところを来た粒子ほど大きく曲がり、$b -> 0$ では $theta -> 180 degree$ なので、散乱角は $60 degree$ から $180 degree$ までです。

    散乱断面積は、的に当たる粒子が通る、半径 $sqrt(3) p$ の円の面積です。
    $ sigma = pi (sqrt(3) p)^2 = 3 pi p^2 $
    #kotae[面は $rho^2 = 2 p z$（放物線を軸のまわりに回した面）。\ 切り落とした的では、散乱角は $60 degree$ から $180 degree$ まで、散乱断面積は $3 pi p^2$。]

    #strong[(4)]　微分断面積は $(b \/ sin theta) abs(upright(d) b \/ upright(d) theta)$ で、衝突径数と散乱角の関係だけで決まります。$p = kappa \/ (2 E)$ なら、(3) の面の関係 $b = p cot(theta \/ 2)$ は、クーロン力の関係とまったく同じ式です。だから、微分断面積も同じで、どちらも次の式になります。
    $ (dif sigma) / (dif Omega) = (kappa / (4 E))^2 1 / (sin^4 (theta \/ 2)) $

    検出器が数えるのは、向きごとの粒子の数だけです。どの向きでも数が同じになるので、エネルギーが $E$ のままでは、どれだけくわしく数えても、2つを区別できません。

    見分けるには、粒子のエネルギーを変えます。たとえば、ビームの流れ $J$ を同じにして、エネルギーを2倍にします。
    - クーロン力の中心なら、微分断面積は $1 \/ E^2$ に比例するので、どの向きの数も $1 \/ 4$ 倍に減ります。速い粒子ほど、同じ力では曲がりにくいからです。
    - かたい面なら、散乱角は面の傾きだけで決まり、粒子の速さによりません。どの向きの数も変わりません。
    #kotae[エネルギー $E$ では、どの向きの数も等しいので区別できない。エネルギーを2倍にすると、クーロン力なら数は $1 \/ 4$ 倍、かたい面なら変わらない。]
  ]
  #verify(
    unit: [$kappa$ は N·m² = J·m、$E$ は J なので、$p = kappa \/ (2 E)$ は m です。$rho^2 = 2 p z$ は両辺とも m²、散乱断面積 $3 pi p^2$ も m² です。],
    limit: [(3) の面で $rho -> 0$ とすると、傾き $p \/ rho$ は限りなく大きくなり、面は $z$ の向きに垂直になります。先端に当たる粒子は $theta -> 180 degree$ で、まっすぐはね返ります。$rho -> infinity$ では傾きが0に近づき、$theta -> 0$ で、かすめるだけになります。],
    number: [$b = p$ の粒子は、(3) の面の $z = p \/ 2$ のところに当たります。ここの傾きは $p \/ rho = 1$、つまり $45 degree$ なので、散乱角は $90 degree$ です。関係式でも、$cot(theta \/ 2) = 1$ から $theta = 90 degree$ となり、一致します。],
  )
  #pitfall[
    #slip([面の傾きの角を、そのまま散乱角とする（$dif rho \/ upright(d) z = tan theta$）], [粒子は、接する直線に沿って進むのではなく、その反対側へ同じ角だけはね返ります。曲がる角は、傾きの角の2倍です。], [球の関係 $b = a cos(theta \/ 2)$ で $b = a \/ sqrt(2)$ とすると、$theta = 90 degree$ です。傾きが限りなく大きく、面がビームに垂直になってしまいます。垂直な面なら、粒子はまっすぐはね返るはずです。])
    #slip([傾きを逆にして、$dif z \/ upright(d) rho = tan(theta \/ 2)$ とする], [$rho$ が縦、$z$ が横の図なので、傾きは $dif rho \/ upright(d) z$ です。逆にすると、(3) の解は $z = p ln rho + C$ になります。], [$rho -> 0$ で $z -> -infinity$ となり、先端のない面になります。先端が原点にあることと合いません。])
  ]
  #further[
    (3) の面を切り落とす場所を遠くすると、もっと小さい角へ散乱される粒子が加わり、散乱断面積は大きくなっていきます。限りなく広がった面では、散乱断面積の全体は無限大です。クーロン力でも全体が無限大になるのと、同じ事情です。
  ]
]
