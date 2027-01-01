#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：2回の力積への応答（橙と緑の破線）と、その和（青）。上は T = 半周期、下は T = 1周期。
// 横軸は時刻（1周期を 3.0 cm）、縦軸は変位（1.0 cm の振れ幅を 0.55 cm）
#let fig-k11a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (P, A) = (3.0, 0.52)
  let tau = 2 * calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(y0, T, name) = {
    let tend = 2.75
    line((-0.7, y0), (tend * P + 0.35, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - 2.35 * A), (0, y0 + 2.6 * A), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((tend * P + 0.4, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((0.08, y0 + 2.65 * A), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
    let one(s) = if s < 0 { 0 } else { calc.sin(tau * s) }
    curve(s => (s * P, y0 + one(s) * A), 0, tend, n: 200, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    curve(s => (s * P, y0 + one(s - T) * A), T, tend, n: 200, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
    line((-0.6, y0), (0, y0), stroke: (paint: c.blue, thickness: 1.6pt))
    curve(s => (s * P, y0 + one(s) * A), 0, T, n: 80, stroke: (paint: c.blue, thickness: 1.6pt))
    curve(s => (s * P, y0 + (one(s) + one(s - T)) * A), T, tend, n: 200, stroke: (paint: c.blue, thickness: 1.6pt))
    for s in (0, T) { arr((s * P, y0 - 2.25 * A), (s * P, y0 - 0.25 * A), color: c.red, w: 1.2pt, s: 0.5) }
    content((T * P + 0.1, y0 - 2.1 * A), anchor: "west", lab(size: 8pt, fill: c.red)[2回目])
    content((0.1, y0 - 2.1 * A), anchor: "west", lab(size: 8pt, fill: c.red)[1回目])
    content((tend * P + 0.35, y0 + 2.45 * A), anchor: "east", lab(size: 8.5pt, name))
  }
  panel(0, 0.5, [$T = 0.16$~s（半周期）])
  panel(-3.3, 1.0, [$T = 0.31$~s（1周期）])
})

#solution([11], level: "kihon", title: [2回たたいて止める], aim: [瞬間の力への応答を、時刻をずらして足し合わせること。振動を止める条件を、式と運動量の両方で理解すること。], fuda: "10-8, 10-11", back: [第8節の瞬間の力、第11節の振動子のインパルス応答と応答の重ね合わせ])[
  #plan[1回たたいたときの応答がわかれば、2回目の応答は、同じ形を $T$ だけ遅らせたものです。運動方程式が線形なので、2回目のあとの運動は、この2つの和になります。角振動数の同じ2つの $sin$ の和は、与えられた公式で1つの $sin$ にまとまり、前にかかる数が振れ幅です。]
  #solve[
    #strong[(1)]　たたいた直後は、位置は $x = 0$ のままで、運動量が $J$ になるので、速さは $J \/ m$ です。そのあとは、角振動数 $omega_0$ の単振動です。$x(0) = 0$ なので $x = C sin omega_0 t$ の形で、$x'(0) = C omega_0 = J \/ m$ から $C = J \/ (m omega_0)$ です。
    $ x(t) = J / (m omega_0) sin omega_0 t $
    $omega_0 = sqrt(80 \/ 0.20) = sqrt(400) = 20$~rad/s なので、振れ幅は
    $ J / (m omega_0) = 0.040 / (0.20 times 20) = 0.010 "m" $
    で、1.0 cm です。
    #kotae[$x(t) = (J \/ m omega_0) sin omega_0 t$。振れ幅は 1.0 cm。]

    #strong[(2)]　2回目の力積への応答は、(1) の $t$ を $t - T$ に変えたものです。$t > T$ では、2つの和で
    $ x(t) = J / (m omega_0) [sin omega_0 t + sin omega_0 (t - T)] $
    です。与えられた公式で、$alpha = omega_0 t$、$beta = omega_0 (t - T)$ とします。和の半分は $omega_0 t - omega_0 T \/ 2$、差の半分は $omega_0 T \/ 2$ なので
    $ x(t) = (2 J) / (m omega_0) cos (omega_0 T) / 2 sin (omega_0 t - (omega_0 T) / 2) $
    となります。$sin$ の前の数は時刻によらないので、その大きさが振れ幅です。
    #kotae[$x(t) = (J \/ m omega_0) [sin omega_0 t + sin omega_0 (t - T)]$。1つの $sin$ にまとめると、前の数の大きさが $(2 J \/ m omega_0) |cos(omega_0 T \/ 2)|$。]

    #strong[(3)]　止まるのは、振れ幅が0、つまり $cos(omega_0 T \/ 2) = 0$ のときです。いちばん短いのは $omega_0 T \/ 2 = pi \/ 2$ のときで
    $ T = pi / omega_0 = 3.14 / 20 = 0.157 "s" $
    #par(justify: false)[です。1回だけたたいたときの振れ幅は $J \/ (m omega_0)$ なので、2倍になるのは $|cos(omega_0 T \/ 2)| = 1$ のときです。$T > 0$ でいちばん短いのは、$omega_0 T \/ 2 = pi$ のときで]
    $ T = (2 pi) / omega_0 = 6.28 / 20 = 0.314 "s" $
    です。この振動の周期は $2 pi \/ omega_0$ なので、半周期後にたたくと止まり、1周期後にたたくと振れ幅が2倍の 2.0 cm になります（図2）。
    #kotae[止まるのは $T = pi \/ omega_0 approx 0.16$~s（半周期）。\ 振れ幅が2倍になるのは $T = 2 pi \/ omega_0 approx 0.31$~s（1周期）。]

    #zu([2], fig-k11a, [1回目の応答（橙の破線）と2回目の応答（緑の破線）、その和（青）。上：半周期後にたたくと、2つの応答が打ち消し合って止まる。下：1周期後にたたくと、重なって2倍になる。])

    #strong[(4)]　1回目のあと、物体は右へ出て、半周期後に $x = 0$ へ戻ってきます。このとき、速さははじめと同じで、向きは左です。だから、2回目の直前の運動量は $-J$ です。

    そこへ右向きの力積 $J$ を加えると、運動量は $-J + J = 0$ になります。位置は $x = 0$ で、ばねは伸びも縮みもしていないので、力もはたらきません。位置も運動量も0になったので、物体はそのまま止まり続けます。

    左向きの力積 $-J$ で止めるには、直前の運動量が $+J$ で、位置が $x = 0$ でなければなりません。$x = 0$ を右向きに通るのは、いちばん早くて1周期後なので、$T = 2 pi \/ omega_0 approx 0.31$~s です。
    #kotae[直前に $x = 0$ で運動量が $-J$ なので、力積 $J$ で運動量が0になり、ばねの力も0だから。\ 左向きなら、$x = 0$ を右向きに通る 0.31 s 後（1周期後）。]
  ]
  #verify(
    unit: [$J \/ (m omega_0)$ の単位は、$("N" dot "s") \/ ("kg/s")$ です。$"N" = "kg" dot "m/s"^2$ を入れると $("kg" dot "m/s") \/ ("kg/s") = "m"$ で、長さになっています。],
    limit: [$T -> 0$ とすると、2回の力積は、1回の力積 $2 J$ と同じになるはずです。(2) の振れ幅は $cos 0 = 1$ で $2 J \/ (m omega_0)$ となり、(1) の $J$ を $2 J$ にしたものと一致します。],
    number: [(1) の振れ幅を、エネルギーで確かめます。たたいた直後の運動エネルギーは
      $ J^2 / (2 m) = 0.040^2 / (2 times 0.20) = 0.0040 "J" $
      です。振れ幅 1.0 cm までばねが伸びたときのエネルギーは $(1 \/ 2) times 80 times 0.010^2 = 0.0040$~J で、一致します。],
  )
  #pitfall[
    #slip([物体がいちばん右で一瞬止まるときに、たたけば止まると考える], [そこでは運動量は0ですが、ばねが伸びています。力積を加えると運動量が $J$ になり、また動き出します。], [$omega_0 T = pi \/ 2$ を (2) の式に入れると、振れ幅は $2 cos(pi \/ 4) = sqrt(2)$ 倍の約 1.4 cm になり、かえって大きくなります。])
    #slip([同じ向きに2回たたけば、いつも振れ幅は大きくなると考える], [2回目の力積が運動量を増やすか減らすかは、そのときの動く向きで決まります。], [$T$ が半周期のとき、振れ幅は0になります。$omega_0 T$ が $2 pi \/ 3$ と $4 pi \/ 3$ のあいだなら、$|cos(omega_0 T \/ 2)|$ が $1 \/ 2$ より小さく、1回のときより小さくなります。])
  ]
  #further[同じ力積で3回たたいて止めることもできます。1周期の $1 \/ 3$（約 0.10 s）ごとにたたくと、3つの応答は位相が $1 \/ 3$ 周期ずつずれた $sin$ になり、足すといつも0です。一般に、1周期を $n$ 等分した間隔で $n$ 回たたくと（$n >= 2$）、最後の1回のあと、物体は止まります。]
]
