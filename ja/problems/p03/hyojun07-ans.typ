#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：|X|/Y と ω/ω0。γ = 0.2ω0（赤）、γ = ω0（青の破線）
#let fig-ratio = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 0.72)
  let R(w, g) = calc.sqrt((1 + g * g * w * w) / (calc.pow(1 - w * w, 2) + g * g * w * w))
  let r2 = calc.sqrt(2)
  // 弱まる範囲
  rect((r2 * sx, 0), (3.1 * sx, 1 * sy), fill: c.green-l, stroke: none)
  xy-axes(x1: 3.1, y1: 5.2, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1, 2, 3, 4, 5), xl: [$omega \/ omega_0$], yl: [$abs(X) \/ Y$], pad: 0.25)
  line((0, sy), (3.1 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((r2 * sx, 0), (r2 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((r2 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$sqrt(2)$])
  fplot(w => R(w, 0.2), 0, 3.05, sx: sx, sy: sy, n: 240, stroke: (paint: c.red, thickness: 1.4pt))
  fplot(w => R(w, 1.0), 0, 3.05, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  circle((r2 * sx, sy), radius: 0.06, fill: c.ink, stroke: none)
  content((1.12 * sx, 4.2 * sy), anchor: "west", lab(fill: c.red)[$gamma = 0.2 omega_0$])
  content((0.62 * sx, 1.75 * sy), anchor: "south-east", lab(fill: c.blue)[$gamma = omega_0$])
  content((2.35 * sx, 1.08 * sy), anchor: "south", lab(size: 8pt, fill: c.green)[床より弱まる範囲])
})

#solution([7], level: "hyojun", title: [揺れる床から、機械を守る], aim: [支えが動くときの強制振動を複素表示で解き、振幅の比の式から、揺れが弱まる条件と、抵抗のよい面・悪い面を読むこと。], fuda: "3-5, 3-7, 3-9", back: [第5節の角振動数とつり合いの位置、第7節の複素表示、第9節の強制振動と共鳴])[
  #plan[
    床の動き $y$ を右辺に集めると、$y$ と $y'$ が機械を押す力の役をする強制振動の式になります。押す力が $cos$ と $sin$ の2つの項の和ですが、複素表示なら1つの複素振幅にまとまります。

    (2) は、比の2乗の分子と分母の差をとると、$omega$ と $gamma$ の役がきれいに分かれます。グラフも、その結果（どの $gamma$ の曲線も同じ1点を通る）を目印にして描きます。
  ]
  #solve[
    #strong[(1)]　運動方程式を $m$ で割り、$x$ の項を左辺に、$y$ の項を右辺に集めると
    $ x'' + gamma x' + omega_0^2 x = gamma y' + omega_0^2 y $
    です。$y = op("Re") [Y upright(e)^(-ii omega t)]$ とし、微分が $-ii omega$ をかけることを使って、複素振幅どうしを比べます。
    $ (-omega^2 - ii gamma omega + omega_0^2) X = (omega_0^2 - ii gamma omega) Y quad "より" quad X = (omega_0^2 - ii gamma omega) / (omega_0^2 - omega^2 - ii gamma omega) Y $

    割り算の絶対値は、絶対値どうしの割り算です。$abs(p - ii q)^2 = p^2 + q^2$ なので、分子の絶対値の2乗は $omega_0^4 + gamma^2 omega^2$、分母は $(omega_0^2 - omega^2)^2 + gamma^2 omega^2$ で、示したい式になります。
    #kotae[$X = (omega_0^2 - ii gamma omega) Y \/ (omega_0^2 - omega^2 - ii gamma omega)$。分子と分母の絶対値の2乗の比が、振幅の比の2乗。]

    #strong[(2)]　比の2乗の、分子から分母を引くと、$gamma$ の項が消えます。
    $ omega_0^4 - (omega_0^2 - omega^2)^2 = omega^2 (2 omega_0^2 - omega^2) $
    比が1になるのは、これが0のときです。$omega > 0$ なので $omega = sqrt(2) omega_0$ で、$gamma$ によりません。$omega > sqrt(2) omega_0$ では差が負、つまり分子のほうが小さいので、比は1より小さくなります。

    $omega > sqrt(2) omega_0$ での $gamma$ の影響を見ます。分母を $D = (omega_0^2 - omega^2)^2 + gamma^2 omega^2$ とおくと、分子は $D + omega^2 (2 omega_0^2 - omega^2)$ なので
    $ (abs(X) / Y)^2 = 1 - (omega^2 (omega^2 - 2 omega_0^2)) / D $
    です。引いている分数は、分子が正で $gamma$ によらず、分母の $D$ は $gamma$ が大きいほど大きくなります。$gamma$ が大きいほど引く量が小さくなるので、比は大きく（1に近く）なります。強い抵抗は、機械を床に引きずらせてしまうのです。
    #kotae[$omega = sqrt(2) omega_0$（$gamma$ によらない）。それより速いと比は1より小さく、$gamma$ が大きいほど1に近づく。]

    #strong[(3)]　(1) の式に $omega \/ omega_0 = 0$、1、$sqrt(2)$、2、3 を入れると、次の値になります。
    - $gamma = 0.2 omega_0$：1、$sqrt(1.04) \/ 0.2 approx 5.1$、1、約 0.36、約 0.15
    - $gamma = omega_0$：1、$sqrt(2) approx 1.4$、1、$sqrt(5 \/ 13) approx 0.62$、約 0.37
    どちらも $omega = 0$ で1から始まり、$omega_0$ の近くで山になり、$omega = sqrt(2) omega_0$ で1に戻って、そのあと小さくなります。山は $gamma$ が小さいほど高くなります。$gamma = omega_0$ の山は $omega_0$ より少し左にあり、くわしく計算すると $0.86 omega_0$ のあたりで約1.5です。$sqrt(2) omega_0$ より右では、2本の上下が入れかわります。
    #kotae[図2。2本は $omega \/ omega_0 = sqrt(2)$ の高さ1の点で交わる。]

    #strong[(4)]　$gamma = 0$ とすると、比は $omega_0^2 \/ abs(omega_0^2 - omega^2)$ です。弱めるには $omega > sqrt(2) omega_0$ が必要なので、$abs(omega_0^2 - omega^2) = omega^2 - omega_0^2$ として
    $ omega_0^2 / (omega^2 - omega_0^2) = 1 / 10 quad "より" quad omega^2 = 11 omega_0^2, quad omega_0 = omega / sqrt(11) $
    です。振動数も同じ割合なので、$omega_0 \/ (2 pi) = 10 \/ 3.32 approx 3.0$~Hz です。

    のせただけで縮む長さを $delta$ とすると、つり合い $k delta = m g$ から $delta = m g \/ k = g \/ omega_0^2$ です。$omega = 2 pi times 10 = 20 pi$~rad/s なので
    $ delta = (11 g) / omega^2 = (11 times 9.8) / (400 times 9.87) approx 0.027 "m" $
    です。揺れを弱めるには、2.7 cm も縮むようなやわらかいばねが必要です。

    床の揺れが0から 10 Hz まで速くなるときは、途中で必ず 3.0 Hz、つまり $omega = omega_0$ のところを通ります。そこでは共鳴が起き、抵抗がほとんどないと、機械が激しく揺れます。$gamma = 0.2 omega_0$ なら、$omega = omega_0$ でも約 5.1 倍で止まります。ふだんの揺れの弱まり方を少しゆずって（0.10 から 0.12）、共鳴を通るときの大きな揺れを防いでいるのです。
    #kotae[$omega_0 = omega \/ sqrt(11) approx 0.30 omega$。$omega_0 \/ (2 pi) approx 3.0$~Hz、縮みは約 2.7 cm。\ 抵抗は、途中で通る共鳴（3.0 Hz）での大きな揺れを抑えるために要る。]
  ]
  #zu([2], fig-ratio, [床の揺れに対する、機械の揺れの振幅の比。$gamma = 0.2 omega_0$（赤）と $gamma = omega_0$（青の破線）。$omega = sqrt(2) omega_0$ より速い揺れだけが弱まり（緑の範囲）、そこでは抵抗の弱いほうがよく弱まる。])
  #verify(
    unit: [$omega_0^4$ も $gamma^2 omega^2$ も $(omega_0^2 - omega^2)^2$ も 1/s⁴ で、比は単位のない数です。$g \/ omega_0^2$ は（m/s²）÷（1/s²）で m です。],
    limit: [$omega -> 0$（ゆっくり動く床）では比は1で、機械は床といっしょに動きます。$omega -> infinity$ では分母の $omega^4$ が最も速く増えて比は0に近づき、機械はほとんど動きません。$gamma -> infinity$（かたくつないだのと同じ）では、分子も分母も $gamma^2 omega^2$ で決まり、比はどの $omega$ でも1です。],
    number: [(4) の抵抗をつけた比は、$omega^2 = 11 omega_0^2$、$gamma^2 omega^2 = 0.04 times 11 omega_0^4 = 0.44 omega_0^4$ から $sqrt(1.44 \/ 100.44) approx 1.2 \/ 10.02 approx 0.12$ で、問題文の値と合います。],
  )
  #pitfall[
    - 抵抗力を $-b x'$ とする誤りです。装置は床と機械のあいだにあるので、抵抗力は2つの速度の差で決まります。$-b x'$ とすると、$X$ の分子が $omega_0^2$ だけになり、比が1になる $omega$ が $gamma$ によって変わってしまいます。床と機械がかたくつながる $gamma -> infinity$ で比が0になる（床が動いても機械が動かない）のはおかしい、と気づけます。
    - (4) で絶対値を忘れ、$omega_0^2 \/ (omega_0^2 - omega^2) = 1 \/ 10$ を解く誤りです。$omega^2 = -9 omega_0^2$ となって、解がありません。弱まるのは $omega > sqrt(2) omega_0$ のときなので、$omega_0^2 - omega^2$ は負です。
    - 「抵抗はいつでも揺れを小さくする」と決めてしまう誤りです。小さくするのは $omega < sqrt(2) omega_0$ のあいだだけです。$omega = 2 omega_0$ での2つの値、0.36（弱い抵抗）と 0.62（強い抵抗）を比べると、逆になっていることがわかります。
  ]
  #further[
    ばねのほかに、もう1つの小さなおもりとばねを機械につけて、特定の振動数の揺れを打ち消す方法もあります。2つの物体がばねでつながった強制振動は、第9巻第10節「連成系の強制振動」で扱います。
  ]
]
