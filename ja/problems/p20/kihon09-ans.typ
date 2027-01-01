#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：複素平面の Z。横の軸 Re Z、縦の軸 Im Z（Ω）。ω = 500（青）、1000（緑）、2000（橙）。先は Re Z = 45 の縦の線の上
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.032 // 1 Ω を 0.032 cm
  let xe = 45 * s + 2.7 // 横の軸の右の端
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.4, 0), (xe, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -68 * s), (0, 74 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xe + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") Z$ (Ω)])
  content((0, 74 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$op("Im") Z$ (Ω)])
  for k in (-60, 60) {
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
    line((0.06, k * s), (45 * s, k * s), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  for k in (75, 105) {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  // 先が動く縦の線
  line((45 * s, 72 * s), (45 * s, -70 * s), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  arr((0, 0), (45 * s, 60 * s), color: c.blue, w: 1.4pt)
  arr((0, 0), (45 * s, 0), color: c.green, w: 1.8pt)
  arr((0, 0), (45 * s, -60 * s), color: c.orange, w: 1.4pt)
  arc((0, 0), start: 0deg, stop: 53.13deg, radius: 0.55, anchor: "origin", stroke: (paint: c.blue, thickness: 0.6pt))
  content((0.78, 0.32), lab(size: 8pt, fill: c.blue)[$53 degree$])
  content((45 * s + 0.12, 60 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[$45 + 60 ii$（500 rad/s）])
  content((45 * s + 0.12, 0.22), anchor: "west", lab(size: 8pt, fill: c.green)[45（1000 rad/s）])
  content((45 * s + 0.12, -60 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[$45 - 60 ii$（2000 rad/s）])
  content((45 * s + 0.12, 30 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$ を増やすと下へ])
})

// 図2：ω = 500 rad/s の ℰ/ℰ0 = cos ωt（青）と I/0.20 A = cos(ωt + 53.13°)（橙の破線）。周期 12.6 ms、電流は 1.85 ms 早い
#let fig-k09b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.48 // 1 ms
  let sy = 1.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let w = 0.5 // rad/ms
  let th = calc.atan(4 / 3)
  line((-3.2 * sx, 0), (15.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25 * sy), (0, 1.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((15.2 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$ (ms)])
  for k in (5, 10) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(t => (t * sx, sy * calc.cos(w * t * 1rad)), -3, 14.6, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, sy * calc.cos(w * t * 1rad + th)), -3, 14.6, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  // 2つめの山（t = T）での時間のずれ
  let T = 12.566
  let dt = 1.8546
  line((T * sx, sy), (T * sx, 1.3 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  line(((T - dt) * sx, sy), ((T - dt) * sx, 1.3 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  line(((T - dt) * sx, 1.22 * sy), (T * sx, 1.22 * sy), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content(((T - dt / 2) * sx, 1.34 * sy), anchor: "south", lab(size: 8pt)[1.9 ms（$53 degree$ の分）])
  content((1.1 * sx, 0.95 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$cal(E)(t)$（振幅 15 V）])
  content((-2.0 * sx, 1.08 * sy), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$I(t)$（振幅 0.20 A）])
})

#solution([9], level: "kihon", title: [インピーダンスを矢印で描く], aim: [インピーダンスを複素平面の矢印とみて、長さから電流の振幅を、向きから電流と起電力のどちらが先に最大になるかを読むこと。], fuda: "20-7, 3-7", back: [第7節のインピーダンス、共鳴と平均の仕事率、第3巻第7節の複素振幅と位相])[
  #plan[$Z$ の実部は、いつも $R$ です。虚部 $1 \/ (omega C) - omega L$ だけが $omega$ で変わるので、矢印の先は、縦の直線の上を動きます。矢印の長さが $abs(Z)$、横の軸からの角が $Z$ の偏角です。電流の振幅は $cal(E)_0 \/ abs(Z)$ で、電流の位相は、$Z$ の偏角の符号を変えたものになります。]
  #solve[
    #strong[(1)]　虚部は $1 \/ (omega C) - omega L$ です。3つの $omega$ について、$omega L$ と $1 \/ (omega C)$ を計算します。
    #align(center, table(
      columns: (auto, auto, auto, auto), align: center, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.line,
      [$omega$ (rad/s)], [$omega L$ (Ω)], [$1 \/ (omega C)$ (Ω)], [$Z$ (Ω)],
      [500], [20], [80], [$45 + 60 ii$],
      [1000], [40], [40], [$45$],
      [2000], [80], [20], [$45 - 60 ii$],
    ))
    矢印は図1のとおりです。$omega$ が0に近いと、$1 \/ (omega C)$ が非常に大きいので、矢印の先はずっと上にあります。$omega$ を増やすと、$1 \/ (omega C)$ は減り、$omega L$ は増えるので、虚部は減る一方です。矢印の先は、実部が $45 thin Omega$ の縦の直線の上を、上から下へ動き、1000 rad/s で横の軸を横切ります。
    #kotae[$Z = 45 + 60 ii$、$45$、$45 - 60 ii$（Ω）。矢印は図1。\ 矢印の先は、実部が $45 thin Omega$ の縦の直線の上を、上から下へ動く。]

    #zu([1], fig-k09, [複素平面に描いた $Z$。矢印の先は、いつも破線の上にある。])

    #strong[(2)]　500 rad/s と 2000 rad/s の矢印の長さは、どちらも同じです。
    $ abs(Z) = sqrt(45^2 + 60^2) = sqrt(5625) = 75 thin Omega $
    電流の振幅は $15 \/ 75 = 0.20$~A です。1000 rad/s では $abs(Z) = 45 thin Omega$ なので、$15 \/ 45 approx 0.33$~A です。

    仕事率の平均は $chevron.l P chevron.r = (1 \/ 2) abs(tilde(I))^2 R$ です。
    $ 1 / 2 times 0.20^2 times 45 = 0.90 "W", quad 1 / 2 times (1 / 3)^2 times 45 = 2.5 "W" $
    500 rad/s と 2000 rad/s で 0.90 W、1000 rad/s で 2.5 W です。

    500 rad/s では、$Z$ の偏角は、$tan theta = 60 \/ 45 = 4 \/ 3$ から $theta approx 53 degree$ です。$Z = 75 ee^(ii theta)$ なので、$tilde(I) = 15 \/ Z = 0.20 ee^(-ii theta)$ で
    $ I(t) = op("Re") [0.20 ee^(-ii (omega t + theta))] = 0.20 cos (omega t + theta) $
    です（単位は A）。これは $omega t = -theta$ で最大になります。起電力が最大になる $omega t = 0$ より前なので、電流のほうが早く最大になります（図2）。2000 rad/s では、偏角の符号が逆の $-53 degree$ なので、$I(t) = 0.20 cos (omega t - theta)$ で、電流のほうが遅く最大になります。
    #kotae[振幅は 0.20 A、0.33 A、0.20 A。仕事率の平均は 0.90 W、2.5 W、0.90 W。\ 電流は、500 rad/s では早く、2000 rad/s では遅く最大になる。グラフは図2。]

    #zu([2], fig-k09b, [500 rad/s のときの起電力（青の実線）と電流（橙の破線）。縦は、それぞれの振幅で割った値。電流の山は、起電力の山より約 1.9 ms 早い。])

    #strong[(3)]　虚部を $X(omega) = 1 \/ (omega C) - omega L$ と書きます。$omega$ を $omega_0^2 \/ omega$ に置きかえると
    $ X(omega_0^2 / omega) = omega / (omega_0^2 C) - (omega_0^2 L) / omega $
    です。$omega_0^2 = 1 \/ (L C)$ から、$1 \/ (omega_0^2 C) = L$、$omega_0^2 L = 1 \/ C$ なので、次のようになります。
    $ X(omega_0^2 / omega) = omega L - 1 / (omega C) = -X(omega) $
    実部はどちらも $R$ で、虚部の符号だけが逆です。だから、2つの矢印は、横の軸について対称です。対称な矢印は長さが等しいので、$abs(Z)$ が等しく、電流の振幅 $cal(E)_0 \/ abs(Z)$ も等しくなります。500 rad/s と 2000 rad/s は、$1000^2 \/ 500 = 2000$ なので、この組になっていました。
    #kotae[虚部が $X(omega_0^2 \/ omega) = -X(omega)$ となり、実部は同じだから、横の軸について対称。\ 長さ $abs(Z)$ が等しいので、電流の振幅も等しい。]
  ]
  #verify(
    limit: [$omega -> 0$ でも $omega -> infinity$ でも、矢印は限りなく長くなり、電流の振幅は0に近づきます。電流が一定なら、コンデンサーは電流を流し続けられず、変化が速すぎると、コイルが電流の変化を妨げるからです。],
    number: [仕事率の平均を、起電力と電流の積からも求めます。500 rad/s では、$15 cos omega t times 0.20 cos (omega t + theta)$ の平均は $(1 \/ 2) times 15 times 0.20 times cos theta$ です。$cos theta = 45 \/ 75 = 0.60$ なので 0.90 W で、(2) と一致します。],
  )
  #pitfall[
    - $abs(Z)$ を、実部と虚部の大きさの和 $45 + 60 = 105 thin Omega$ とする→矢印の長さは、直角三角形の斜辺です。→電流の振幅が約 0.14 A、仕事率の平均が約 0.46 W になります。縦と横の目盛りをそろえて描いた図1で、矢印の長さを測ると、横の軸の 75 の目盛りまでと同じ長さで、105 には届かないので気づけます。
    - 仕事率の平均を、振幅の積の半分 $(1 \/ 2) times 15 times 0.20 = 1.5$~W とする→この式が使えるのは、電流と起電力が同時に最大になるときだけです。→熱になる仕事率 $(1 \/ 2) abs(tilde(I))^2 R = 0.90$~W より大きくなり、エネルギーのゆくえが合わないので気づけます。1000 rad/s では、どちらの式でも 2.5 W になり、気づけません。
    - $Z$ の偏角が正だから、電流は遅れると読む→$tilde(I) = cal(E)_0 \/ Z$ なので、電流の位相は、$Z$ の偏角の符号を変えたものです。→$I(t) = 0.20 cos (omega t + theta)$ が最大になる時刻を求めると、$t < 0$ になることで気づけます。
  ]
  #further[$Z$ の代わりに、$tilde(I) = cal(E)_0 \/ Z$ を複素平面に描くと、$omega$ を0から $infinity$ まで変えたとき、その先は円をえがきます。円の中心は $cal(E)_0 \/ (2 R)$、半径も $cal(E)_0 \/ (2 R)$ です。原点からいちばん遠い点が、共鳴のときの $cal(E)_0 \/ R$ です。]
]
