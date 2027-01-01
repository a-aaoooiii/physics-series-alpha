#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ω = 4・5・6 で、ばね 25 → 抵抗 −3iω → 加速度 −ω² をつなぎ、原点から F を描く。長さは1を 0.115 cm で
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.115
  let st = (paint: c.sub, thickness: 0.5pt)
  for (i, w) in (4, 5, 6).enumerate() {
    let ox = (0, 4.3, 9.8).at(i)
    let left = (0.35, 0.35, 1.6).at(i)
    let P = (x, y) => (ox + x * k, y * k)
    line((ox - left, 0), (ox + 25 * k + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -2.35), (ox, 0.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    // 3本の矢印
    arr(P(0, 0), P(25, 0), color: c.green, w: 1.2pt)
    arr(P(25, 0), P(25, -3 * w), color: c.orange, w: 1.2pt)
    arr(P(25, -3 * w), P(25 - w * w, -3 * w), color: c.blue, w: 1.2pt)
    // F
    line(P(0, 0), P(25 - w * w, -3 * w), stroke: (paint: c.red, thickness: 1.8pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
    content(P(12.5, 1), anchor: "south", lab(size: 8pt, fill: c.green)[ばね 25])
    content(P(26, -1.5 * w), anchor: "west", lab(size: 8pt, fill: c.orange, ([$-12 ii$], [$-15 ii$], [$-18 ii$]).at(i)))
    content(P(25 - w * w / 2, -3 * w - 1), anchor: "north", lab(size: 8pt, fill: c.blue)[$#(-w * w)$])
    let fp = (P(5.4, -5.6), P(0.9, -7.5), P(-6.6, -8.5)).at(i)
    content(fp, anchor: ("west", "west", "east").at(i), lab(fill: c.red)[$F$])
    content((ox + 12.5 * k, 1.05), anchor: "south", lab[$omega = #w$])
  }
})

#solution([7], level: "kihon", title: [矢印で読む共鳴], aim: [強制振動の式を「3つの項の矢印の足し算」として見て、共鳴で何が打ち消し合うかを目で確かめること。], fuda: "3-7, 3-9", back: [第7節の複素表示（微分は $-ii omega$ をかけること）、第9節の強制振動の複素振幅と遅れ])[
  #plan[$x = cos omega t$ の複素振幅は1です。微分は $-ii omega$ をかけることなので、左辺の3つの項は、それぞれ1つの複素数になります。偏角が大きいほど遅れているので、変位（偏角0）が力から遅れる角は $0 - arg F = -arg F$ です。(3) の最小は、$abs(F)^2$ を $u = omega^2$ の2次式と見て求めます。]
  #solve[
    #strong[(1)]　$x = cos omega t = op("Re") [1 dot upright(e)^(-ii omega t)]$ なので、複素振幅は1です。1回微分するごとに $-ii omega$ がかかるので、$x'$ の複素振幅は $-ii omega$、$x''$ の複素振幅は $(-ii omega)^2 = -omega^2$ です。左辺の複素振幅を足すと
    $ F = -omega^2 + 3 (-ii omega) + 25 = 25 - omega^2 - 3 ii omega $
    となります。
    #kotae[$F = 25 - omega^2 - 3 ii omega$（$x'$ は $-ii omega$、$x''$ は $-omega^2$ をかけたもの）。]

    #strong[(2)]　$omega$ の値を入れると、次のようになります。
    #align(center, table(columns: 5, align: center, inset: (x: 8pt, y: 4.5pt), stroke: 0.5pt + c.sub,
      [$omega$（rad/s）], [$F$], [$abs(F)$（cm/s²）], [$F$ の偏角], [変位の遅れ],
      [4], [$9 - 12 ii$], [15], [$-53 degree$], [$53 degree$],
      [5], [$-15 ii$], [15], [$-90 degree$], [$90 degree$],
      [6], [$-11 - 18 ii$], [$sqrt(445) approx 21.1$], [$-121 degree$], [$121 degree$],
    ))
    $omega = 4$ では、$sqrt(9^2 + 12^2) = 15$、$arctan (12 \/ 9) = 53 degree$ です。$omega = 6$ の $F$ は、実部も虚部も負なので、左下を向いています。負の実軸から $59 degree$ 下がった向きなので、偏角は $-(180 degree - 59 degree) = -121 degree$ です。変位の偏角は0なので、遅れは、どれも $F$ の偏角の符号を変えたものになります。
    #kotae[矢印は図1。$abs(F)$ は 15、15、約 21.1 cm/s²、変位の遅れは $53 degree$、$90 degree$、$121 degree$。]

    #strong[(3)]　$omega = 5$ では、右向きの矢印25（ばね）と、左向きの矢印 $-25$（加速度）が、ちょうど打ち消し合います。物体を引き戻して往復させる役は、ばねだけで足りています。残るのは抵抗の矢印 $-15 ii$ だけなので、押す力は、抵抗だけを相手にしています。

    いちばん小さい $abs(F)$ を求めます。$u = omega^2$ とおくと
    $ abs(F)^2 = (25 - u)^2 + 9 u = u^2 - 41 u + 625 = (u - 20.5)^2 + 204.75 $
    です（$20.5^2 = 420.25$）。$u = 20.5$ で最小になるので、$omega = sqrt(20.5) approx 4.5$~rad/s、そのとき $abs(F) = sqrt(204.75) approx 14.3$~cm/s² です。

    5 rad/s より少しゆっくり揺らすと、ばねの矢印が加速度の矢印より少し長くなり、その分の力が要ります。それでも、抵抗の矢印 $3 omega$ が短くなる得のほうが、はじめは大きいのです。(2) で $omega = 4$ と 5 の $abs(F)$ がどちらも 15 だったことからも、いちばん小さいところが、そのあいだにあるとわかります。
    #kotae[ばねと加速度が打ち消し合い、力は抵抗だけを相手にする。\ $abs(F)$ が最小なのは $omega approx 4.5$~rad/s（約 14.3 cm/s²）で、5 rad/s の 15 cm/s² より小さい。]
  ]
  #zu([1], fig-k07, [3つの項の矢印をつないで作る $F$（赤）。ばね（緑）、抵抗（橙）、加速度（青）の順につないだ。$omega = 5$ では、ばねと加速度の長さが等しく、$F$ は抵抗の矢印と同じになる。])
  #verify(
    limit: [$omega -> 0$ では $F -> 25$ で、ばねを静かに 1 cm 伸ばしておく力だけになり、遅れは0です。$omega$ がとても大きいと、$F$ はほぼ $-omega^2$ で、力と変位は逆向き（遅れは $180 degree$ に近い）になります。],
    number: [$omega = 4$ のときを、複素数を使わずに計算し直します。$x = cos 4 t$ を運動方程式の左辺に入れると
      $ -16 cos 4 t - 12 sin 4 t + 25 cos 4 t = 9 cos 4 t - 12 sin 4 t $
      です。$op("Re") [(9 - 12 ii) upright(e)^(-4 ii t)]$ を計算しても、同じ式になります。],
  )
  #pitfall[
    #slip([微分を $+ii omega$ として、$F = 25 - omega^2 + 3 ii omega$ とする], [このシリーズの約束は $upright(e)^(-ii omega t)$ なので、微分で前に出るのは $-ii omega$ です。], [$abs(F)$ は同じ値になるので、大きさでは気づけません。変位が力より進むことになり、「変位はいつも力より遅れる」ことと合わないので気づけます。])
    #slip([$omega = 6$ の遅れを、$arctan (18 \/ 11) = 59 degree$ とする], [$arctan$ だけでは、右上と左下の向きを区別できません。], [図1で $F$ は左下を向いています。$omega > omega_0$ では、遅れは $90 degree$ より大きいはずです。])
  ]
  #further[同じ強さの力で押すと、振幅は $1 \/ abs(F)$ に比例します。だから、$abs(F)$ がいちばん小さい $omega approx 4.5$~rad/s が、振幅のいちばん大きくなる角振動数です。同じ3本の矢印は、コンデンサー・抵抗・コイルの電圧として、第20巻第7節「回路の振動」でもう一度出てきます。]
]
