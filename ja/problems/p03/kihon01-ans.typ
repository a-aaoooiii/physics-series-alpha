#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：dy/ds = 1 − y|y| の傾きの線（灰色）と、y(0) = −1・0・2 の解。曲線は式から描く
// y(0) = −1：s < π/4 では tan(s − π/4)、そのあと tanh(s − π/4)。y(0) = 0：tanh s。y(0) = 2：coth(s + (ln 3)/2)
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.1, 1.55)
  // 傾きの線
  for yy in (-1, -0.5, 0, 0.5, 1, 1.5, 2) {
    let k = 1 - yy * calc.abs(yy)
    for i in range(0, 9) {
      let s0 = 0.15 + 0.29 * i
      let (dx, dy) = (sx, k * sy)
      let n = calc.sqrt(dx * dx + dy * dy)
      let (ux, uy) = (dx / n * 0.2, dy / n * 0.2)
      line((s0 * sx - ux, yy * sy - uy), (s0 * sx + ux, yy * sy + uy), stroke: (paint: c.sub, thickness: 0.7pt))
    }
  }
  xy-axes(x0: 0, x1: 2.5, y0: -1, y1: 2, sx: sx, sy: sy, xt: (1, 1.5, 2, 2.5), yt: (-1, 1, 2), xl: [$s$], yl: [$y$])
  line((0, sy), (2.6 * sx, sy), stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
  let q = calc.pi / 4
  let ta = s => if s < q { calc.tan((s - q) * 1rad) } else { calc.tanh(s - q) }
  fplot(ta, 0, 2.5, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.5pt))
  fplot(s => calc.tanh(s), 0, 2.5, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.5pt, dash: "dash-dotted"))
  fplot(s => 1 / calc.tanh(s + calc.ln(3) / 2), 0, 2.5, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.5pt))
  for (yy, cc) in ((-1, c.blue), (0, c.green), (2, c.orange)) { circle((0, yy * sy), radius: 0.07, fill: cc, stroke: none) }
  circle((q * sx, 0), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  let tag(p, a, col, t) = content(p, anchor: a, box(fill: white, inset: 1.5pt, lab(fill: col, t)))
  tag((q * sx + 0.12, -0.45), "north-west", c.blue, [最高点])
  content((0.5 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[0.5])
  line((0.5 * sx, -0.06), (0.5 * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  tag((0.42 * sx, -0.72 * sy), "west", c.blue, [投げ上げる])
  tag((0.43 * sx, 1.73 * sy), "west", c.orange, [投げ下ろす])
  tag((0.05 * sx, 0.8 * sy), "west", c.green, [静かに離す])
  tag((2.6 * sx + 0.05, sy), "west", c.red, [$y = 1$])
})

#solution([1], level: "kihon", title: [傾きの図だけで、落ち方を読む], aim: [1階の微分方程式を、各点での傾きを決める式として読み、解かずに運動の様子と時刻の範囲を言えるようにすること。], fuda: "3-1, 3-3", back: [第1節の傾きの図と解がただ1つに決まること、第3節の速さの2乗に比例する抵抗力])[
  #plan[まず $v = v_t y$、$t = v_t s \/ g$ を運動方程式に入れて、文字をまとめます。右辺は $y$ だけの式になるので、傾きは高さ $y$ だけで決まります。傾きの符号から増えるか減るかを、傾きが0になる高さから横切れない線を読みます。(3) は、傾きが $k$ 以上なら1だけ上がるのに $1 \/ k$ 以下の時間で足りる、という考え方です。]
  #solve[
    #strong[(1)]　下向きを正とした運動方程式は
    $ m (dif v) / (dif t) = m g - c v abs(v) $
    です。両辺を $m$ で割り、$v_t^2 = m g \/ c$ から $c \/ m = g \/ v_t^2$ と書きかえます。$v_t > 0$ なので $v abs(v) \/ v_t^2 = y abs(y)$ で
    $ (dif v) / (dif t) = g (1 - (v abs(v)) / v_t^2) = g (1 - y abs(y)) $
    となります。左辺は、$v = v_t y$ と合成関数の微分を使って $s$ での微分に直します。$s = g t \/ v_t$ なので $dif s \/ upright(d) t = g \/ v_t$ で
    $ (dif v) / (dif t) = v_t (dif y) / (dif s) (dif s) / (dif t) = v_t (dif y) / (dif s) dot g / v_t = g (dif y) / (dif s) $
    です。2つの式の右辺を等しいとおいて $g$ で割ると、求める式になります。
    #kotae[$dif y \/ upright(d) s = 1 - y abs(y)$（$m$、$c$、$g$ が消えた、単位のない式）。]

    #strong[(2)]　$1 - y abs(y)$ は、$y >= 0$ なら $1 - y^2$、$y < 0$ なら $1 + y^2$ です。値を入れると、次の表になります。
    #align(center, table(columns: 8, align: center, inset: (x: 7pt, y: 4pt), stroke: 0.5pt + c.sub,
      [$y$], [$-1$], [$-0.5$], [0], [0.5], [1], [1.5], [2],
      [傾き], [2], [1.25], [1], [0.75], [0], [$-1.25$], [$-3$],
    ))
    右辺に $s$ が入っていないので、同じ高さの線は、どこでも同じ傾きです（図1）。グラフは、次のように読めます。
    - 静かに離した物体（$y(0) = 0$）は、傾き1で速くなりはじめ、$y = 1$ に近づくにつれて傾きが0に近づきます。
    - 投げ上げた物体（$y(0) = -1$）は、傾き2で急に上向きの速さを失い、$y = 0$ の最高点を通ったあとは、静かに離した物体と同じ形で落ちていきます。
    - 投げ下ろした物体（$y(0) = 2$）は、傾きが負なので遅くなり、上から $y = 1$ に近づきます。

    $y = 1$ を横切らない理由を説明します。$y = 1$ では傾きが0なので、いつも $y = 1$ のままの定数の関数も、この方程式の解です（終端速度で落ち続ける運動）。もし3つの解のどれかが、ある時刻に $y = 1$ になったとすると、その時刻にこの定数の解と同じ値をとります。すると、すべての時刻で一致して、$s = 0$ でも $y = 1$ だったはずです。これは $y(0) = -1$、0、2 のどれとも合いません。
    #kotae[傾きは順に 2、1.25、1、0.75、0、$-1.25$、$-3$。グラフは図1のとおり。\ $y = 1$ は定数の解なので、ほかの解がそこに届くと、はじめから $y = 1$ だったことになる。]

    #strong[(3)]　最高点では速度が0なので、$y = 0$ です。$y$ が $-1$ から0まで上がるあいだ、傾き $1 + y^2$ は、はじめがいちばん大きくて2、最高点でいちばん小さくて1です。

    傾きがずっと2なら、1だけ上がるのに $s$ は $1 \/ 2$ 進みます。実際の傾きは2より小さくなっていくので、もっとかかります。逆に、傾きがずっと1なら $s$ は1進みますが、実際の傾きは最高点に着くまで1より大きいので、それより早く着きます。

    時刻に直すと、$t = v_t s \/ g$ で、$v_t \/ g = 19.6 \/ 9.8 = 2.0$~s です。
    #kotae[$1 \/ 2 < s < 1$。時刻では、1.0 秒後と 2.0 秒後のあいだ。]
  ]
  #zu([1], fig-k01, [$dif y \/ upright(d) s = 1 - y abs(y)$ の傾き（灰色の短い線）と、3つの解。同じ高さの線は、すべて同じ傾き。どの解も、定数の解 $y = 1$（赤の破線）に近づくが、横切らない。白い丸は、投げ上げた物体の最高点。])
  #verify(
    limit: [抵抗がなければ、速さ $v_t$ で投げ上げた物体は $t = v_t \/ g$、つまり $s = 1$ に最高点に着きます。(3) の上の端は、この値です。上りでは抵抗力も下向きにはたらくので、最高点に着くのは、抵抗がないときより早くなります。],
    other: [$y < 0$ のあいだの解は $y = tan(s - pi \/ 4)$ です。$tan$ の導関数は $1 + tan^2$ なので $dif y \/ upright(d) s = 1 + y^2$ を満たし、$s = 0$ で $-1$ です。$y = 0$ になるのは $s = pi \/ 4 approx 0.785$、時刻では約 1.6 s で、(3) の範囲に入っています。\
      なお、$y = -0.5$ での傾き 1.25 も使い、$-1$ から $-0.5$ までと $-0.5$ から0までに分けてはさむと、$0.25 + 0.4 = 0.65$ と $0.4 + 0.5 = 0.9$ のあいだとわかり、範囲の幅は半分になります。],
  )
  #pitfall[
    #slip([上りでも傾きを $1 - y^2$ として、$y = -1$ での傾きを0とする], [抵抗力は速度と逆向きなので、上りでは重力と同じ下向きです。$y abs(y)$ の絶対値を外すとき、$y < 0$ では符号が変わります。], [$y = -1$ が定数の解になり、投げ上げた物体が、重力も抵抗力も下向きなのに、同じ速さで上がり続けることになってしまいます。])
    #slip([投げ下ろした物体のグラフを、$y = 2$ から上へ描く], [「重力で速くなる」と考えると、上へ描きたくなります。けれども $y = 2$ では、抵抗力が重力の $2^2 = 4$ 倍です。], [表の傾きが $-3$ と負なので、グラフは下がるはずです。])
  ]
  #further[投げ上げる速さを $Y v_t$ にすると、上りの解は $y = tan(s - arctan Y)$ で、最高点に着くのは $s = arctan Y$ です。これは $pi \/ 2$ より小さいので、どんなに速く投げ上げても、上りの時間は $(pi \/ 2) v_t \/ g$（ここでは約 3.1 s）をこえません。]
]
