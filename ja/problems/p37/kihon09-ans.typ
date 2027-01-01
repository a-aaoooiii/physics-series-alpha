#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：m0²（橙の四角、点を結ぶ破線）と m0³（青の丸、直線を 100 K で0まで延ばす）。横は T（K）、91〜101。
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.82, 5.2)
  let X(t) = (t - 91) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(101) + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 0.7 * sy + 0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(101) + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  for t in (92, 94, 96, 98, 100) {
    line((X(t), -0.06), (X(t), 0.06), stroke: st)
    content((X(t), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
  }
  for (v, s) in ((0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  let ts = (92, 96, 99, 99.875)
  let m2 = (0.640, 0.403, 0.160, 0.040)
  let m3 = (0.512, 0.256, 0.064, 0.008)
  line(..range(4).map(i => (X(ts.at(i)), m2.at(i) * sy)), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line((X(91.4), 0.064 * 8.6 * sy), (X(100), 0), stroke: 1.2pt + c.blue)
  for i in range(4) {
    let (x, y) = (X(ts.at(i)), m2.at(i) * sy)
    rect((x - 0.07, y - 0.07), (x + 0.07, y + 0.07), fill: c.orange, stroke: none)
    circle((x, m3.at(i) * sy), radius: 0.075, fill: c.blue, stroke: none)
  }
  content((X(94.4), 0.54 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$m_0^2$（点を結ぶと折れ曲がる）])
  content((X(94.6), 0.27 * sy), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$m_0^3$（1本の直線）])
  content((X(100) + 0.1, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$T_upright(c)$])
})

#solution([9], level: "kihon", title: [転移の温度を知らずに、指数を決める], aim: [臨界指数と $T_upright(c)$ の両方がわからないデータから、直線になるべきを探して2つを同時に決め、$T_upright(c)$ の取り違えが両対数の傾きをどう狂わせるかを知ること。], fuda: "37-9", back: [第9節の臨界指数の定義、両対数のグラフの傾き])[
  #plan[両対数のグラフは、横軸に $T_upright(c) - T$ をとるので、$T_upright(c)$ を知らないと描けません。そこで、$m_0$ のほうを何乗かして、$T$ の1次式になるものを探します。直線になったべきから $beta$ が、直線が0になるところから $T_upright(c)$ が、同時に決まります。]
  #solve[
    #strong[(1)]　$m_0 = A (T_upright(c) - T)^beta$ の両辺を $1 \/ beta$ 乗すると
    $ m_0^(1 \/ beta) = A^(1 \/ beta) (T_upright(c) - T) $
    です。右辺は $T$ の1次式なので、グラフは右下がりの直線で、縦の値が0になるところが $T_upright(c)$ です。
    #kotae[傾き $-A^(1 \/ beta)$ の直線になり、直線を縦の値が0のところまでのばした温度が $T_upright(c)$。]

    #strong[(2)]　隣り合う点の差を、温度の差で割ります。$m_0^2$ では
    $ (0.640 - 0.403) / 4 approx 0.059, quad (0.403 - 0.160) / 3 = 0.081, quad (0.160 - 0.040) / 0.875 approx 0.137 $
    で、$T_upright(c)$ に近いほど急になり、そろいません。$m_0^3$ では
    $ (0.512 - 0.256) / 4 = 0.064, quad (0.256 - 0.064) / 3 = 0.064, quad (0.064 - 0.008) / 0.875 = 0.064 $
    と、どれも同じです（図1）。

    直線になるのは $m_0^3$ なので、$1 \/ beta = 3$、つまり $beta = 1 \/ 3$ です。$T_upright(c)$ は、99 K から先へ直線をのばして求めます。$m_0^3 = 0.064$ が1 K あたり 0.064 ずつ減るので、0になるのは 1.0 K 先です。平均場近似なら $beta = 1 \/ 2$ で、$m_0^2$ のほうが直線になるはずです。
    #kotae[傾きの大きさは、$m_0^2$ で 0.059、0.081、0.137（/K）、$m_0^3$ でどれも 0.064（/K）。\ $beta approx 1 \/ 3$、$T_upright(c) = 100.0$~K。平均場近似（$beta = 1 \/ 2$）では説明できない。]

    #strong[(3)]　$T_upright(c) = 101$~K とすると、$T_upright(c) - T$ は 96 K で 5 K、99 K で 2 K、99.875 K で 1.125 K です。両対数の傾きは、$ln m_0$ の差を $ln (T_upright(c) - T)$ の差で割ったものなので
    $ (ln (0.635 \/ 0.400)) / (ln (5 \/ 2)) = 0.462 / 0.916 approx 0.50, quad (ln (0.400 \/ 0.200)) / (ln (2 \/ 1.125)) = 0.693 / 0.575 approx 1.2 $
    です（$2 \/ 1.125 = 16 \/ 9$）。

    96 K と 99 K だけなら、傾きは 0.50 です。「臨界指数は $1 \/ 2$ で、平均場近似どおりの磁石だ」という、誤った結論を出してしまいます。2点を通る直線はいつでも引けるので、2点だけでは、$T_upright(c)$ が正しいかどうかを確かめられません。

    3点目を加えると、傾きは 0.50 から 1.2 へと大きく変わり、点の並びは曲がります。$T_upright(c)$ が正しければ、両対数の点は1本の直線に並びます。曲がりがいちばんはっきり出るのは、$T_upright(c)$ に近い点です。$T_upright(c)$ の 1 K のずれが、$T_upright(c) - T$ の値を大きく変えるからです。
    #kotae[傾きは 0.50 と 1.2。2点だけなら「$beta = 1 \/ 2$ で平均場近似に合う」と誤る。\ $T_upright(c)$ に近い点まで入れて、両対数の点が1本の直線に並ぶかどうかを見る。]
  ]
  #zu([1], fig-k09a, [$m_0^2$（橙の四角）と $m_0^3$（青の丸）。$m_0^3$ の点は1本の直線に並び、100 K で0になる。])
  #verify(
    number: [$T_upright(c) = 100$~K として、両対数の傾きを出し直します。96 K と 99 K からは $0.462 \/ ln 4 = 0.462 \/ 1.386 approx 0.33$、99 K と 99.875 K からは $0.693 \/ ln 8 = 1 \/ 3$ で、どちらも $1 \/ 3$ になります。],
    other: [99 K では $T_upright(c) - T = 1$~K で $m_0 = 0.400$ なので、$m_0 = 0.400 (100 - T)^(1 \/ 3)$ と決まります。この式に $T = 92$~K を入れると、$8^(1 \/ 3) = 2$ なので 0.800 となり、表の値と合います。],
  )
  #pitfall[
    #slip([いちばん $T_upright(c)$ に近い 99.875 K で $m_0$ が小さいから、$T_upright(c) approx 99.9$~K とする], [$m_0$ は、$T_upright(c)$ のすぐ下で急に立ち上がります。まだ 0.20 も残っている温度は、$T_upright(c)$ ではありません。], [$m_0^3$ の直線にのせると、99.875 K では $0.008 \/ 0.064 = 0.125$~K だけ先に0があります。])
    #slip([$m_0^2$ の図で、96 K と 99 K の2点を結んで、$T_upright(c)$ を読む], [$m_0^2$ が直線になると決めてかかっています。], [0になるのは $99 + 0.160 \/ 0.081 approx 101$~K です。(3) で「$T_upright(c) = 101$~K、傾き 0.50」に見えたのは、このためです。99 K と 99.875 K で同じことをすると約 100.2 K になり、2つの答えがそろいません。])
  ]
  #further[ここでは $1 \/ beta$ が2か3かを比べましたが、実際のデータでは、$1 \/ beta$ を少しずつ変えて、点がいちばんまっすぐ並ぶ値を探します。3次元のイジング模型の $beta approx 0.326$ と $1 \/ 3$ は、2% ほどしか違いません。この2つを見分けるには、$T_upright(c)$ のごく近くまで、温度を細かく決めた測定が要ります。]
]
