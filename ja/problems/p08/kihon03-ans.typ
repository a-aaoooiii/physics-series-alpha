#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：直線 x + 2y = 4 と、p、q、3つの線形結合、差 p − q（直線 x + 2y = 0 の上）
#let fig-k03a = cetz.canvas(length: 0.82cm, {
  import cetz.draw: *
  xy-axes(x0: -3, x1: 5, y0: -2, y1: 4, sx: 1, sy: 1, xt: (-2, 2, 4), yt: (1, 3), xl: [$x$], yl: [$y$])
  line((-3, 3.5), (5.4, -0.7), stroke: (paint: c.blue, thickness: 1.3pt))
  line((-3, 1.5), (4.6, -2.3), stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  content((5.5, -0.75), anchor: "west", lab(fill: c.blue)[$x + 2 y = 4$])
  content((-3.05, 1.55), anchor: "east", lab(fill: c.sub)[$x + 2 y = 0$])
  arr((0, 0), (4, -2), color: c.orange, w: 1.2pt)
  content((2.5, -1.45), anchor: "north-east", lab(fill: c.orange)[$bold(p) - bold(q)$])
  let dot(x, y, col) = circle((x, y), radius: 0.09, fill: col, stroke: none)
  dot(4, 0, c.ink); dot(0, 2, c.ink)
  content((4.1, 0.12), anchor: "south-west", lab[$bold(p)$])
  content((0.1, 2.12), anchor: "south-west", lab[$bold(q)$])
  dot(2, 1, c.blue); dot(-2, 3, c.blue); dot(4, 2, c.red)
  content((2.1, 1.12), anchor: "south-west", lab(fill: c.blue)[$bold(p) \/ 2 + bold(q) \/ 2 = (2, 1)$])
  content((-2.1, 2.88), anchor: "north-east", lab(fill: c.blue)[$-bold(p) \/ 2 + 3 bold(q) \/ 2 = (-2, 3)$])
  content((4.14, 2.0), anchor: "west", lab(fill: c.red)[$bold(p) + bold(q) = (4, 2)$])
})

// 図2：一例（ω0 = 2 rad/s、ω = 1 rad/s、f0 = 3 cm/s²）。u1 = cos t + 2cos 2t + sin 2t、u2 = cos t − 2cos 2t − sin 2t、u = u1/4 + 3u2/4
#let fig-k03b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.42)
  let u1(t) = calc.cos(t) + 2 * calc.cos(2 * t) + calc.sin(2 * t)
  let u2(t) = calc.cos(t) - 2 * calc.cos(2 * t) - calc.sin(2 * t)
  let u(t) = u1(t) / 4 + 3 * u2(t) / 4
  xy-axes(x0: 0, x1: 6.4, y0: -3.4, y1: 3.4, sx: sx, sy: sy, xt: (), yt: (-3, -1, 3), xl: [$t$（s）], yl: [$u$（cm）])
  for k in (1, 3, 5) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.14), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.sub)[#k]))
  }
  fplot(u1, 0, 6.28, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  fplot(u2, 0, 6.28, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dotted"))
  fplot(u, 0, 6.28, sx: sx, sy: sy, n: 160, stroke: (paint: c.red, thickness: 1.6pt))
  content((6.28 * sx + 0.12, u1(6.28) * sy), anchor: "west", lab(fill: c.blue)[$u_1$])
  content((6.28 * sx + 0.12, u2(6.28) * sy - 0.08), anchor: "west", lab(fill: c.orange)[$u_2$])
  content((3.32 * sx, -1.6 * sy), anchor: "south", lab(fill: c.red)[$u$])
})

#solution([3], level: "kihon", title: [2つの記録から、3つ目の運動を作る], aim: [右辺が0でない線形の式では、係数の和が1の線形結合だけが解に残ることを示し、それを使って、新しい解を作ること。], fuda: "8-3", back: [第3節の、解の全体がベクトル空間かどうかの確かめ方、線形結合])[
  #plan[直線でも微分方程式でも、左辺は「足し算と数倍がそのまま外に出る」形です。だから、$c_1$ 倍と $c_2$ 倍を足したものを左辺に入れると、右辺も $c_1$ 倍と $c_2$ 倍の和になります。右辺がもとのままになる条件が、$c_1 + c_2 = 1$ です。(3) は、この条件と、はじめの位置の条件を連立させます。]
  #solve[
    #strong[(1)]　3つの点は、順に $(2, 1)$、$(-2, 3)$、$(4, 2)$ です（図1）。はじめの2つは直線の上にあり、3つ目は外れています。

    一般には、$c_1 bold(p) + c_2 bold(q) = (4 c_1, 2 c_2)$ なので、直線の式の左辺に入れると
    $ x + 2 y = 4 c_1 + 2 times 2 c_2 = 4 (c_1 + c_2) $
    です。これが4に等しいのは、$c_1 + c_2 = 1$ のときに限ります。差は $bold(p) - bold(q) = (4, -2)$ で、$4 + 2 times (-2) = 0$ なので、直線 $x + 2 y = 0$ の上にあります。
    #kotae[$x + 2 y = 4 (c_1 + c_2)$ なので、直線の上にあるのは $c_1 + c_2 = 1$ のときに限る。\ $bold(p) - bold(q) = (4, -2)$ は、$x + 2 y = 0$ を満たす。]

    #zu([1], fig-k03a, [係数の和が1の線形結合（青の点）は、直線 $x + 2 y = 4$ の上にある。係数の和が2の $bold(p) + bold(q)$（赤の点）は外れる。差 $bold(p) - bold(q)$（橙）は、原点を通る平行な直線の上にある。])

    #strong[(2)]　$u = c_1 u_1 + c_2 u_2$ を左辺に入れます。微分は、足し算と数倍がそのまま外に出るので、$u_1$ の項と $u_2$ の項に分けられます。
    $ u'' + omega_0^2 u &= c_1 (u''_1 + omega_0^2 u_1) + c_2 (u''_2 + omega_0^2 u_2) \
      &= c_1 f_0 cos omega t + c_2 f_0 cos omega t \
      &= (c_1 + c_2) f_0 cos omega t $
    2行目では、$u_1$ と $u_2$ が、どちらももとの式の解であることを使いました。

    もとの式の解になるのは、この右辺が、どの時刻でも $f_0 cos omega t$ に等しいときです。$t = 0$ で比べると、$(c_1 + c_2) f_0 = f_0$ です。$f_0$ は0ではないので、$c_1 + c_2 = 1$ でなければなりません。逆に、$c_1 + c_2 = 1$ なら、どの時刻でも等しくなります。

    差は $c_1 = 1$、$c_2 = -1$ の場合なので、右辺は0です。
    $ (u_1 - u_2)'' + omega_0^2 (u_1 - u_2) = 0 $
    これは、力を加えないときの、同じばねとおもりの式で、角振動数 $omega_0$ の単振動を表します。
    #kotae[右辺が $(c_1 + c_2)$ 倍になるので、解になるのは $c_1 + c_2 = 1$ のときに限る。\ 差は $u'' + omega_0^2 u = 0$ に従い、力を加えないときの、角振動数 $omega_0$ の単振動。]

    #strong[(3)]　作る運動を $u = c_1 u_1 + c_2 u_2$ とおきます。同じ力の式の解であることと、$t = 0$ で $u = 0$ であることから、条件は次の2つです。
    $ c_1 + c_2 = 1, quad 3 c_1 + (-1) c_2 = 0 $
    2つ目から $c_2 = 3 c_1$ です。1つ目に入れると $4 c_1 = 1$ なので、$c_1 = 1 \/ 4$、$c_2 = 3 \/ 4$ です。

    速度も、同じ係数で足し合わせます。
    $ u'(0) = 1 / 4 times 2 + 3 / 4 times (-2) = -1 $
    2つの記録を、各時刻で $1 \/ 4$ 倍と $3 \/ 4$ 倍して足せば、装置をもう一度ゆらさなくても、新しい運動の記録ができます。
    #kotae[$u = u_1 \/ 4 + 3 u_2 \/ 4$。$t = 0$ での速度は $-1$~cm/s。]
  ]
  #verify(
    limit: [$c_1 = 1$、$c_2 = 0$ なら $u_1$ そのもの、$c_1 = 0$、$c_2 = 1$ なら $u_2$ そのもので、どちらも係数の和は1です。],
    number: [一例として、$omega_0 = 2$~rad/s、$omega = 1$~rad/s、$f_0 = 3 space "cm/s"^2$ とします。$t = 0$ での位置と速度が問題の値になる解は、次の2つです（単位は cm）。
      $ u_1 = cos t + 2 cos 2 t + sin 2 t, quad u_2 = cos t - 2 cos 2 t - sin 2 t $
      (3) の係数で足すと、$u = cos t - cos 2 t - (1 \/ 2) sin 2 t$ です。$t = 0$ で位置は0、速度は $-1$~cm/s で、$u'' + 4 u = 3 cos t$ も満たします（図2）。],
  )
  #zu([2], fig-k03b, [確かめの例での2つの記録 $u_1$（青の破線）、$u_2$（橙の点線）と、そこから作った運動 $u$（赤）。赤の線は、どの時刻でも、2つの記録のあいだを $3 : 1$ に分ける位置にある。])
  #pitfall[
    - 「どちらも解だから、$u_1 + u_2$ も解」→右辺も足されるので、力が2倍のときの解です。→(1) で $bold(p) + bold(q) = (4, 2)$ が直線から外れたのと同じです。
    - (3) で、位置の条件 $3 c_1 - c_2 = 0$ だけを見て、$c_1 = 1$、$c_2 = 3$ とする→係数の和が4なので、力が4倍のときの運動です。→$t = 0$ の位置は0になるので、位置だけでは気づけません。係数の和を確かめると気づけます（$t = 0$ での速度も $-4$~cm/s と、4倍になります）。
  ]
  #further[では、$t = 0$ で位置も速度も0の運動を、この2つの記録から作れるでしょうか。条件は $c_1 + c_2 = 1$、$3 c_1 - c_2 = 0$、$2 c_1 - 2 c_2 = 0$ の3つになり、解はありません。未知数を増やすために、3つ目の記録が要ります。]
]
