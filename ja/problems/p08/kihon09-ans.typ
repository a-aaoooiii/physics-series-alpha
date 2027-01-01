#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ωt = 0°、45°、90° での2本の矢印（青：半径 3/2・反時計回り、赤：半径 1/2・時計回り）と、楕円 (2cos ωt, sin ωt)
#let fig-k09 = cetz.canvas(length: 0.92cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // sh：2本の矢印が同じ線の上で逆向きになるとき、重ならないように左右へずらす幅
  let pane(ox, w, ttl, la, lb, sh: 0) = {
    line((ox - 2.2, 0), (ox + 2.35, 0), stroke: st)
    line((ox, -1.75), (ox, 1.8), stroke: st)
    circle((ox, 0), radius: 1.5, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
    line(..range(0, 121).map(i => (ox + 2 * calc.cos(i * 3deg), calc.sin(i * 3deg))), close: true, stroke: (paint: c.ink, thickness: 1.1pt))
    let A = (1.5 * calc.cos(w), 1.5 * calc.sin(w))
    let B = (A.at(0) + 0.5 * calc.cos(w), A.at(1) - 0.5 * calc.sin(w))
    circle((ox + A.at(0), A.at(1)), radius: 0.5, stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
    arr((ox - sh, 0), (ox + A.at(0) - sh, A.at(1)), color: c.blue, w: 1.6pt)
    arr((ox + A.at(0) + sh, A.at(1)), (ox + B.at(0) + sh, B.at(1)), color: c.red, w: 1.6pt)
    circle((ox + B.at(0), B.at(1)), radius: 0.08, fill: c.ink, stroke: none)
    content((ox, -2.15), anchor: "north", lab(ttl))
    la
    lb
  }
  pane(0, 0deg, [$t = 0$], content((0.75, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$3 \/ 2$]), content((2.12, 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$1 \/ 2$]))
  pane(5.1, 45deg, [$1 \/ 8$ 周期後], none, none)
  pane(10.2, 90deg, [$1 \/ 4$ 周期後], content((10.0, 0.5), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$3 \/ 2$]), content((10.4, 1.24), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.red)[$1 \/ 2$])), sh: 0.09)
})

#solution([9], level: "kihon", title: [楕円は、2つの円の足し算], aim: [複素ベクトルの成分をエルミート内積で取り出し、それぞれの成分を、目に見える円運動として読むこと。], fuda: "8-9", back: [第9節のエルミート内積、正規直交基底での成分、円を回る2つの動き方])[
  #plan[$ee^(-ii omega t) = cos omega t - ii sin omega t$ を使うと、複素振幅から動きが読めます。成分は、$chevron.l bold(e)_plus.minus, bold(z) chevron.r$ と、基底のほうを左に置いて求めます（左の成分の共役をとるのを忘れないようにします）。$c_+ bold(e)_+$ のように、数とベクトルをまとめてから動きに直すと、円の半径がそのまま見えます。]
  #solve[
    #strong[(1)]　$A_x = 2$ なので $x(t) = 2 cos omega t$ です。$A_y = ii$ では
    $ ii ee^(-ii omega t) = ii (cos omega t - ii sin omega t) = sin omega t + ii cos omega t $
    の実部をとって、$y(t) = sin omega t$ です。$cos^2 omega t + sin^2 omega t = 1$ から
    $ (x / 2)^2 + y^2 = 1 $
    となるので、道すじは、$x$ の向きの半径が 2 cm、$y$ の向きの半径が 1 cm の楕円です。$t = 0$ に $(2, 0)$ にいて、そのあと $y$ が増えるので、反時計回りです。
    #kotae[$x = 2 cos omega t$、$y = sin omega t$（cm）。\ 長い半径 2 cm、短い半径 1 cm の楕円を、反時計回りに回る。]

    #strong[(2)]　$ii$ の共役は $-ii$、$-ii$ の共役は $ii$ です。左に置いた基底の成分の共役をとります。
    $ c_+ &= chevron.l bold(e)_+, bold(z) chevron.r = 1 / sqrt(2) (1 dot 2 + (-ii) dot ii) = (2 + 1) / sqrt(2) = 3 / sqrt(2) \
      c_- &= chevron.l bold(e)_-, bold(z) chevron.r = 1 / sqrt(2) (1 dot 2 + ii dot ii) = (2 - 1) / sqrt(2) = 1 / sqrt(2) $
    基底にかけると、$sqrt(2)$ が2回出てきて、次の形になります。
    $ c_+ bold(e)_+ = 3 / 2 (1, ii), quad c_- bold(e)_- = 1 / 2 (1, -ii) $
    (1) と同じように動きに直すと、1つ目は $(3 \/ 2)(cos omega t, sin omega t)$ で、反時計回りの円です。2つ目は $(1 \/ 2)(cos omega t, -sin omega t)$ で、時計回りの円です。
    #kotae[$c_+ = 3 \/ sqrt(2)$、$c_- = 1 \/ sqrt(2)$。\ $c_+ bold(e)_+$ は半径 1.5 cm で反時計回り、$c_- bold(e)_-$ は半径 0.5 cm で時計回りの円運動。]

    #strong[(3)]　$t = 0$ では、2本の矢印は $(3 \/ 2, 0)$ と $(1 \/ 2, 0)$ で、同じ向きです。つなぐと、長さが足されて $(2, 0)$ に届きます。

    $1 \/ 4$ 周期後は $omega t = 90 degree$ なので、2本の矢印は $(0, 3 \/ 2)$ と $(0, -1 \/ 2)$ で、逆向きです。つなぐと、長さが引かれて $(0, 1)$ に届きます（図1）。

    2本の矢印は、同じ速さで逆回りに回るので、向きがそろうときと、逆になるときが、交互に来ます。中心からの距離は、そろったときの $3 \/ 2 + 1 \/ 2 = 2$ がいちばん長く、逆になったときの $3 \/ 2 - 1 \/ 2 = 1$ がいちばん短くなります。これが、楕円の長いほうの半径と、短いほうの半径です。

    大きさの2乗は、$|bold(z)|^2 = |2|^2 + |ii|^2 = 5$ です。成分の絶対値の2乗の和も、$9 \/ 2 + 1 \/ 2 = 5$ で、等しくなります。
    #kotae[$t = 0$ では向きがそろって $(2, 0)$、$1 \/ 4$ 周期後は逆向きになって $(0, 1)$（図1）。\ 長い半径は和 $3 \/ 2 + 1 \/ 2$、短い半径は差 $3 \/ 2 - 1 \/ 2$。$|bold(z)|^2 = 5 = 9 \/ 2 + 1 \/ 2$。]

    #zu([1], fig-k09, [楕円（黒）の上の点を、反時計回りに回る長さ $3 \/ 2$ の矢印（青）と、時計回りに回る長さ $1 \/ 2$ の矢印（赤）をつないで作る。左から、$t = 0$、$1 \/ 8$ 周期後、$1 \/ 4$ 周期後。右は、重ならないように2本を左右へずらした。])

    #strong[(4)]　$ee^(ii alpha) ee^(-ii omega t) = ee^(-ii (omega t - alpha))$ なので、$omega t$ が $omega t - alpha$ に変わるだけです。
    $ x(t) = 2 cos(omega t - alpha), quad y(t) = sin(omega t - alpha) $
    $x$ と $y$ がどちらも、同じ時間 $alpha \/ omega$ だけ遅れます。だから、点は同じ楕円の上を、同じ向きに回り、同じ場所を通る時刻が $alpha \/ omega$ だけ遅くなります。成分で見ると、$c_+$ と $c_-$ に同じ $ee^(ii alpha)$ がかかるだけで、絶対値、つまり2つの円の半径は変わりません。
    #kotae[どの点も通る時刻が $alpha \/ omega$ だけ遅れる。楕円の形も、回る向きも変わらない。]
  ]
  #verify(
    limit: [$bold(z) = (2, ii B)$ とすると、同じ計算で、2つの円の半径は $(2 + B) \/ 2$ と $(2 - B) \/ 2$ です。$B = 2$ なら2つ目が0で、半径2の円になります。$B = 0$ なら半径が等しくなり、短い半径が0の楕円、つまり $x$ の向きの往復に戻ります。],
    number: [$1 \/ 8$ 周期後は $omega t = 45 degree$ です。2本の矢印を足すと、$x$ は $(3 \/ 2 + 1 \/ 2) \/ sqrt(2) = sqrt(2)$、$y$ は $(3 \/ 2 - 1 \/ 2) \/ sqrt(2) = 1 \/ sqrt(2)$ で、(1) の $2 cos 45 degree$、$sin 45 degree$ と一致します。],
  )
  #pitfall[
    - 左の成分の共役をとらずに、$c_+ = (2 + ii dot ii) \/ sqrt(2) = 1 \/ sqrt(2)$、$c_- = 3 \/ sqrt(2)$ とする→2つが入れかわり、時計回りの円のほうが大きくなります。→2乗の和は5のままなので、(3) の確かめでは気づけません。$c_+ bold(e)_+ + c_- bold(e)_-$ を計算すると $(2, -ii)$ となり、$bold(z)$ に戻らないので気づけます。
    - 円の半径を、$c_+ = 3 \/ sqrt(2) approx 2.12$ とする→$bold(e)_+$ の成分の絶対値は $1 \/ sqrt(2)$ なので、半径は $c_+ \/ sqrt(2)$ です。→2つの和が $4 \/ sqrt(2) approx 2.83$ になり、(1) で求めた長い半径2と合いません。
  ]
  #further[$c_-$ だけに $ee^(ii beta)$ をかけると、2つの円の半径は同じなので、楕円の形は変わりません。けれども、矢印の向きがそろう場所が変わるので、楕円の長いほうの軸が、反時計回りに $beta \/ 2$ だけ傾きます。光の電場がこのように楕円や円を描くことは、第23巻第3節「偏光」で扱います。]
]
