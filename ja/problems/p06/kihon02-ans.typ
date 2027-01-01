#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：衛星（青）・物体1（橙）・物体2（緑、h = 0.6R）の、時間を3等分した位置。角は 0°・60°・120°・180°
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.3
  let h = 0.6 * R
  let S = 0.8 * R
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  line((-R, 0), (R, 0), stroke: (paint: c.orange, thickness: 1pt))
  line((-S, -h), (S, -h), stroke: (paint: c.green, thickness: 1pt))
  arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt))
  let tt = ([0分], [14分], [28分], [42分])
  for i in range(4) {
    let a = i * 60deg
    let (cs, sn) = (calc.cos(a), calc.sin(a))
    if i == 1 or i == 2 {
      line((R * cs, R * sn), (R * cs, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
      line((0, 0), (R * cs, R * sn), stroke: (paint: c.sub, thickness: 0.4pt))
      content(((R + 0.16) * cs, (R + 0.16) * sn), anchor: if i == 1 { "south-west" } else { "south-east" }, lab(size: 8pt, fill: c.blue, tt.at(i)))
      content((R * cs, -0.13), anchor: "north", lab(size: 8pt, fill: c.orange, tt.at(i)))
    }
    circle((R * cs, R * sn), radius: 0.12, fill: white, stroke: (paint: c.blue, thickness: 1.3pt))
    circle((R * cs, 0), radius: 0.07, fill: c.orange, stroke: none)
    circle((S * cs, -h), radius: 0.08, fill: c.green, stroke: none)
    if i == 1 or i == 2 { content((S * cs, -h - 0.14), anchor: "north", lab(size: 8pt, fill: c.green, tt.at(i))) }
  }
  content((R + 0.2, 0), anchor: "west", lab(size: 8pt)[0分])
  content((-R - 0.2, 0), anchor: "east", lab(size: 8pt)[42分])
  content((S + 0.22, -h), anchor: "west", lab(size: 8pt, fill: c.green)[0分])
  content((-S - 0.22, -h), anchor: "east", lab(size: 8pt, fill: c.green)[42分])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((0, 0.1), anchor: "south", lab(size: 8.5pt)[O])
  content((0, R + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[衛星])
  content((-0.1, -0.13), anchor: "north", lab(size: 8pt, fill: c.orange)[物体1])
  content((0, -h + 0.12), anchor: "south", lab(size: 8pt, fill: c.green)[物体2])
})

#solution([2], level: "kihon", title: [トンネルを落ちる物体と、地表すれすれの衛星], aim: [同じ微分方程式と同じ初期条件なら同じ動きになることを使い、円運動と単振動、長いトンネルと短いトンネルを結びつけること。], fuda: "6-1", back: [第1節の一様な球の中の力（中心からの距離に比例する）])[
  #plan[衛星の $x$ 座標と物体1の $x$ 座標が、同じ微分方程式と、同じ初期条件（はじめの位置と速度）をもつことを示します。すると、時間は衛星が半周する時間として求まります。トンネル2では、引力を、トンネルに沿った成分と、壁に垂直な成分に分けます。沿った成分が $s$ に比例すれば、(1) と同じ形の式になります。]
  #solve[
    #strong[(1)]　衛星の質量を $m_upright(s)$、速さを $v$ とします。地表すれすれなので、引力の大きさは $m_upright(s) g$ です。これが円運動の加速度 $v^2 \/ R$ を生むので
    $ m_upright(s) v^2 / R = m_upright(s) g quad "より" quad v = sqrt(g R) $
    です。角速度は $omega = v \/ R = sqrt(g \/ R)$ です。$x = R$ の点から出発するので、時刻 $t$ の $x$ 座標は $x = R cos omega t$ で、2回微分すると、示したい式になります。
    $ x'' = -omega^2 R cos omega t = -omega^2 x = -g / R x $

    物体1が位置 $x$ で受ける引力は、大きさ $(m g \/ R) abs(x)$ で、いつも O の向きなので、$x$ 軸の成分は $-(m g \/ R) x$ です。運動方程式 $m x'' = -(m g \/ R) x$ の両辺を $m$ で割ると、衛星の $x$ 座標と同じ式になります。

    初期条件も同じです。物体1は静かに離すので、$t = 0$ で $x = R$、$x' = 0$ です。衛星も $x = R$ から出発し、そこでの速度は $x$ 軸に垂直なので、$x' = 0$ です。同じ式と同じ初期条件からは、同じ動きが決まるので、2つの $x$ 座標はいつも等しくなります。

    だから、物体1が反対側（$x = -R$）に着くのは、衛星が半周したときです。半周の長さ $pi R$ を速さ $sqrt(g R)$ で割ると、$R \/ g = 6.37 times 10^6 \/ 9.8 = 65 times 10^4 space "s"^2$ なので
    $ (pi R) / sqrt(g R) = pi sqrt(R / g) approx 3.14 times 8.06 times 10^2 "s" approx 2.5 times 10^3 "s" $
    です。60 で割ると、約42分です。
    #kotae[2つの $x$ は同じ式 $x'' = -(g \/ R) x$ と同じ初期条件を満たすので、いつも等しい。\ 反対側に着くまで $pi sqrt(R \/ g) approx 42$ 分。]

    #strong[(2)]　物体2が位置 $s$ にあるとき、O からの距離は $r = sqrt(h^2 + s^2)$ で、引力は O の向きに大きさ $(m g \/ R) r$ です。この力の、トンネルに沿った向きの成分の大きさは、$abs(s) \/ r$ をかけたものです（図1の、斜辺が $r$ の直角三角形）。まん中（$s = 0$）へ戻す向きなので、符号をつけると
    $ -(m g) / R r times s / r = -(m g) / R s $
    です。$r$ が約されて、$h$ は残りません。壁に垂直な成分は、壁が押す力とつり合い、摩擦もないので、トンネルに沿った動きには影響しません。

    運動方程式 $m s'' = -(m g \/ R) s$ の両辺を $m$ で割ると、$s'' = -(g \/ R) s$ で、(1) と同じ形です。入り口の位置を $s = S$ とすると、$S = sqrt(R^2 - h^2)$ です。そこで静かに離すので、$s = S cos omega t$（$omega = sqrt(g \/ R)$）です。反対側の出口 $s = -S$ に着くのは $omega t = pi$ のときなので、時間は $pi \/ omega = pi sqrt(R \/ g)$ です。この式に $h$ は入っていません。
    #kotae[$s'' = -(g \/ R) s$ となって $h$ が消えるので、時間は $h$ によらず $pi sqrt(R \/ g) approx 42$ 分。]

    #strong[(3)]　$omega t$ は、着くまでに $180 degree$ 進むので、3等分した時刻では $0 degree$、$60 degree$、$120 degree$、$180 degree$ です。余弦は $1$、$1 \/ 2$、$-1 \/ 2$、$-1$ なので、物体1は $x = R$、$R \/ 2$、$-R \/ 2$、$-R$ にいます。衛星は、そのちょうど真上の、円の上の点です。

    $h = 0.6 R$ のとき $S = sqrt(1 - 0.36) R = 0.8 R$ なので、物体2は $s = 0.8 R$、$0.4 R$、$-0.4 R$、$-0.8 R$ にいます（図2）。
    #zu([2], fig-k02a, [同時に出発した衛星（青）、物体1（橙）、物体2（緑）の位置。時刻は約14分ごと。物体1は、いつも衛星の真下（点線）にいる。物体2の位置は、いつも物体1の 0.8 倍。])
    トンネル2の長さは、トンネル1の 0.8 倍です。けれども、入り口で物体2を動かし始める力も、$(m g \/ R) times 0.8 R = 0.8 m g$ で、物体1の 0.8 倍しかありません（2つの質量はどちらも $m$ とします）。どの時刻でも、力も、速さも、進んだ距離も、同じ 0.8 倍になるので、着くのは同じ時刻です。「短いから早い」という考えは、動かす力まで弱くなることを見落としています。
    #kotae[位置は図2。短いトンネルでは、トンネルに沿った力も同じ割合で弱くなるので、早くは着かない。]
  ]
  #verify(
    limit: [$h$ を0に近づけると、$S = R$ となって、トンネル2はトンネル1に重なります。$h$ を $R$ に近づけると、トンネルはとても短くなりますが、入り口での力も $m g S \/ R$ と0に近づくので、時間は42分のままです。],
    number: [衛星の速さ $sqrt(g R)$ は約 $7.9 times 10^3$~m/s、半周の長さ $pi R$ は約 $2.0 times 10^7$~m です。長さを速さで割ると約 $2.5 times 10^3$~s で、(1) と合います。],
  )
  #pitfall[
    - 物体1が、一定の加速度 $g$ で落ちるとする→引力は O に近づくほど弱くなります。→$R = (1 \/ 2) g t^2$ では O まで約19分ですが、衛星が O の真上に来るのは約21分後です。$x$ 座標がいつも等しいことと合わないので、気づけます。
    - (2) で、引力の大きさ $(m g \/ R) r$ を、そのままトンネルに沿った力とする→向きは O のほうで、トンネルの向きではありません。→まん中（$s = 0$）でも力が $m g h \/ R$ だけ残ります。左右が対称な点で、どちらかへ引かれるのはおかしいので、気づけます。
  ]
  #further[$g = G M \/ R^2$ と、地球の質量 $M = (4 \/ 3) pi R^3 rho$（$rho$ は密度）を入れると、かかる時間は $pi sqrt(R \/ g) = sqrt(3 pi \/ (4 G rho))$ です。半径 $R$ も消えるので、同じ密度の一様な球なら、小さな小惑星に掘ったトンネルでも、同じ42分かかります。]
]
