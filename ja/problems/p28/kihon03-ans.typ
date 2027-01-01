#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 電荷の道すじ z/a = 2(x/a)² − 1、右 電場の先端 Z = 8X² − 4。どちらも同じ目盛り（1 = 0.48 cm）
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.48
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, xl, yl, f, col, name) = {
    line((ox - 1.6 * s, 0), (ox + 1.7 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -4.6 * s), (ox, 4.9 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.8 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((ox, 5.0 * s), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
    for k in (-4, -2, 2, 4) {
      line((ox - 0.06, k * s), (ox + 0.06, k * s), stroke: st)
      content((ox - 1.75 * s, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
      line((ox - 1.65 * s, k * s), (ox + 1.4 * s, k * s), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted"))
    }
    for k in (-1, 1) {
      line((ox + k * s, -0.06), (ox + k * s, 0.06), stroke: st)
    }
    content((ox + 1 * s + 0.05, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$1$])
    content((ox - 1 * s - 0.05, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-1$])
    curve(x => (ox + x * s, f(x) * s), -1, 1, n: 60, stroke: (paint: col, thickness: 1.5pt))
    for x in (-1, 0, 1) { circle((ox + x * s, f(x) * s), radius: 0.06, fill: col, stroke: none) }
    content((ox, -4.85 * s), anchor: "north", lab(size: 8.5pt, fill: col, name))
  }
  panel(0, [$x \/ a$], [$z \/ a$], x => 2 * x * x - 1, c.orange, [電荷の道すじ])
  panel(4.8, [$X$], [$Z$], x => 8 * x * x - 4, c.blue, [電場の先端])
})

#solution([3], level: "kihon", title: [見る向きで、届く振動数が変わる], aim: [放射場のベクトルの式で、視線に垂直な加速度だけが見えることを使い、向きごとの振動数・偏光・電場の描く曲線を読むこと。], fuda: "28-3, 28-4, 3-10", back: [第28巻第3節のベクトルの形の放射場、第28巻第4節の放射電力、第3巻第10節の時間平均])[
  #plan[$hat(bold(r)) (hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p))$ は、$dot.double(bold(p))$ から視線の向きの成分を除いて、符号を変えたものです。そこで、先に $dot.double(bold(p))$ の成分を求め、見る向きごとに、どの成分が消えるかを調べます。]
  #solve[
    #strong[(1)]　$bold(p) = q a (cos omega t, 0, cos 2 omega t)$ を2回微分します。$cos 2 omega t$ は、微分するたびに $2 omega$ がかかるので
    $ dot.double(bold(p)) = -q a omega^2 (cos omega t, 0, 4 cos 2 omega t) $
    です。$x$ 軸の上では $hat(bold(r)) = (1, 0, 0)$ なので、$dot.double(bold(p))$ の $x$ 成分が除かれ、$z$ 成分だけが残ります。$z$ 軸の上では、反対に $z$ 成分が除かれ、$x$ 成分だけが残ります。符号を変えて $mu_0 \/ (4 pi r)$ をかけると、次のとおりです。
    $ bold(E)(r, 0, 0) &= E_1 (0, 0, 4 cos 2 omega t_upright(r)) \ bold(E)(0, 0, r) &= E_1 (cos omega t_upright(r), 0, 0) $
    #kotae[$x$ 軸の上：$E_1 (0, 0, 4 cos 2 omega t_upright(r))$。角振動数 $2 omega$、$z$ の向きの直線偏光。\ $z$ 軸の上：$E_1 (cos omega t_upright(r), 0, 0)$。角振動数 $omega$、$x$ の向きの直線偏光。]

    #strong[(2)]　$y$ 軸の上では $hat(bold(r)) dot dot.double(bold(p)) = 0$ なので、$bold(E) = -mu_0 dot.double(bold(p)) \/ (4 pi r)$ で、2つの成分がどちらも届きます。
    $ X = cos omega t_upright(r), quad Z = 4 cos 2 omega t_upright(r) $
    $cos 2 omega t_upright(r) = 2 cos^2 omega t_upright(r) - 1$ で $t_upright(r)$ を消すと、$Z = 4 (2 X^2 - 1) = 8 X^2 - 4$ です。$X$ は $-1$ から1までしか動かないので、放物線の一部を往復します。

    電荷の道すじも、同じ2倍角の公式で $z \/ a = 2 (x \/ a)^2 - 1$ です。図1のように、電場の先端の曲線は、電荷の道すじを縦に4倍のばした形です。電場は、位置ではなく加速度に比例します。同じ振れ幅でも、加速度は角振動数の2乗に比例するので、2倍の角振動数で振動する $z$ の向きは、$2^2 = 4$ 倍に強められます。
    #zu([1], fig-k03, [左：電荷の道すじ。右：$y$ 軸の上の遠くの点での、電場の先端の曲線（$E_1$ を単位とする）。どちらも同じ目盛りで描いた。])
    #kotae[$Z = 8 X^2 - 4$（$-1 <= X <= 1$）。電荷の道すじは $z \/ a = 2 (x \/ a)^2 - 1$（図1）。\ 電場は加速度に比例し、加速度は角振動数の2乗に比例するので、縦（$z$ の向き）だけ4倍にのびる。]

    #strong[(3)]　$dot.double(bold(p))$ の $x$ 成分と $z$ 成分は垂直なので、大きさの2乗は、それぞれの2乗の和です。
    $ abs(dot.double(bold(p)))^2 = q^2 a^2 omega^4 (cos^2 omega t + 16 cos^2 2 omega t) $
    $cos^2$ の時間平均は、角振動数によらず $1 \/ 2$ です。したがって、かっこの中の平均は $1 \/ 2 + 8 = 17 \/ 2$ で
    $ chevron.l P chevron.r = mu_0 / (6 pi c) dot 17 / 2 q^2 a^2 omega^4 = (17 mu_0 q^2 a^2 omega^4) / (12 pi c) $
    となります。$x$ の向きの分と $z$ の向きの分の比は $1 \/ 2 : 8 = 1 : 16$ です。$16 = 2^4$ で、放射電力が振動数の4乗に比例することが、そのまま現れています。
    #kotae[$chevron.l P chevron.r = 17 mu_0 q^2 a^2 omega^4 \/ (12 pi c)$。\ $x$ の向き（$omega$）の分と $z$ の向き（$2 omega$）の分の比は $1 : 16$。]
  ]
  #verify(
    unit: [$E_1 = mu_0 q a omega^2 \/ (4 pi r)$ は、$mu_0 dot.double(p) \/ r$ と同じ単位で、V/m です。],
    limit: [$z$ の向きの振動を止めると、(3) は $x$ の分だけの $mu_0 q^2 a^2 omega^4 \/ (12 pi c)$ になります。振れ幅 $p_0 = q a$ の振動双極子の $mu_0 p_0^2 omega^4 \/ (12 pi c)$ と同じです。],
    number: [$omega t_upright(r) = 45 degree$ では、$X = cos 45 degree = 1 \/ sqrt(2)$、$Z = 4 cos 90 degree = 0$ です。曲線の式でも $8 times 1 \/ 2 - 4 = 0$ で、合っています。],
  )
  #pitfall[
    #slip([$x$ 軸の上には、$x$ の向きの振動の光（角振動数 $omega$）が届くとする], [視線の向きの振動は、遠くから見ると横に動いて見えないので、その向きには放射しません。], [$bold(E)$ が進む向き $x$ の成分をもつことになり、横波になりません。])
    #slip([電場の先端は、電荷の道すじと同じ形を描くとする], [電場は、位置ではなく加速度に比例します。], [$Z = 2 X^2 - 1$ となり、2つの振動の電力の比も $1 : 1$ になってしまいます。(1) の $x$ 軸の上の電場の振れ幅 $4 E_1$ とも合いません。])
  ]
  #further[$x z$ 平面の中の斜めの向きでは、2つの振動の両方が見え、どちらの電場も同じ直線の上で振動します。たとえば $x$ 軸と $z$ 軸のまん中の向きに届くのは、直線偏光で、波形が $(cos omega t_upright(r) - 4 cos 2 omega t_upright(r)) \/ sqrt(2)$ の光です。同じ光源でも、見る向きで「色」と偏光の両方が変わります。]
]
