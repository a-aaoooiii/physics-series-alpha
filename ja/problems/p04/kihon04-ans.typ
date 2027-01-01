#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：軌道 (t³/3 − t, t²)。1 m を 1.3 cm（縦横同じ）で描く。矢印は 1 m/s・1 m/s² を 0.6 cm
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.3
  let k = 0.6
  xy-axes(x0: -1.3, x1: 1.6, y0: 0, y1: 4.1, sx: s, sy: s, xt: (-1, 1), yt: (2, 4), xl: [$x$（m）], yl: [$y$（m）])
  let g(t) = ((t * t * t / 3 - t) * s, t * t * s)
  curve(g, -2, 2, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  for (t, l, an, dx, dy) in (
    (-2, [$t = -2$], "east", -0.1, 0), (2, [$t = 2$], "west", 0.1, 0),
    (-1, [$t = -1$], "west", 0.12, 0), (1, [$t = 1$], "east", -0.12, 0), (0, [$t = 0$], "north-west", 0.05, -0.08),
  ) {
    let p = g(t)
    circle(p, radius: 0.06, fill: c.ink, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8.5pt, l))
  }
  // 交わる点
  let q = g(calc.sqrt(3))
  circle(q, radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  content((q.at(0) + 0.32, q.at(1)), anchor: "west", lab(size: 8.5pt)[$t = plus.minus sqrt(3)$])
  // t = 0：v = (−1, 0)、a = (0, 2)
  arr((0, 0), (-1 * k, 0), color: c.green, w: 1.5pt)
  arr((0, 0), (0, 2 * k), color: c.red, w: 1.5pt)
  content((-1 * k, -0.12), anchor: "north", lab(fill: c.green)[$bold(v)$])
  content((0.1, 1.5 * k), anchor: "west", lab(fill: c.red)[$bold(a)$])
  // t = 1：v = (0, 2)、a = (2, 2)
  let p = g(1)
  arr(p, (p.at(0), p.at(1) + 2 * k), color: c.green, w: 1.5pt)
  arr(p, (p.at(0) + 2 * k, p.at(1) + 2 * k), color: c.red, w: 1.5pt)
  content((p.at(0) - 0.1, p.at(1) + 1.5 * k), anchor: "east", lab(fill: c.green)[$bold(v)$])
  content((p.at(0) + 2 * k + 0.08, p.at(1) + 2 * k - 0.05), anchor: "west", lab(fill: c.red)[$bold(a)$])
})

#solution([4], level: "kihon", title: [速さを変える加速度、向きを変える加速度], aim: [加速度を、進む向きの成分と、それに直交する部分に分け、前者が速さの変化、後者が向きの変化を表すと読むこと。], fuda: "4-4, 4-2", back: [第4節の成分ごとの微分と内積の微分、第2節のある向きの成分])[
  #plan[速さの2乗を整理すると、$(t^2 + 1)^2$ の形になり、根号が外れます。進む向きの成分は、内積 $bold(a) dot hat(bold(v))$ で取り出します。直交する部分の大きさは、「加速度の大きさの2乗」から「進む向きの成分の2乗」を引けば（三平方の定理）、向きを求めなくても出せます。]
  #solve[
    #strong[(1)]　成分ごとに微分すると
    $ bold(v) = (t^2 - 1, 2 t, 0), quad bold(a) = (2 t, 2, 0) $
    です（単位は m/s と m/s²）。速さの2乗は
    $ |bold(v)|^2 = (t^2 - 1)^2 + (2 t)^2 = t^4 + 2 t^2 + 1 = (t^2 + 1)^2 $
    で、$t^2 + 1 > 0$ なので、$|bold(v)| = t^2 + 1$ です。
    #kotae[$bold(v) = (t^2 - 1, 2 t, 0)$、$bold(a) = (2 t, 2, 0)$、$|bold(v)| = t^2 + 1$。]

    #strong[(2)]　内積 $bold(a) dot bold(v) = 2 t (t^2 - 1) + 2 times 2 t = 2 t (t^2 + 1)$ を、速さ $t^2 + 1$ で割ると
    $ bold(a) dot hat(bold(v)) = (2 t (t^2 + 1)) / (t^2 + 1) = 2 t $
    です。速さ $t^2 + 1$ を微分しても $2 t$ なので、たしかに等しくなっています。

    一般の運動で示します。$|bold(v)|^2 = bold(v) dot bold(v)$ の左辺は合成関数の微分、右辺は内積の微分を使って、両辺を $t$ で微分すると
    $ 2 |bold(v)| upright(d) / (upright(d) t) |bold(v)| = bold(a) dot bold(v) + bold(v) dot bold(a) = 2 bold(a) dot bold(v) $
    です。両辺を $2 |bold(v)|$（0でない）で割ると、右辺は $bold(a) dot hat(bold(v))$ になります。

    直交する部分の大きさを $a_perp$ とします。加速度は、進む向きの部分と、それに直交する部分の和なので、三平方の定理から
    $ a_perp^2 = |bold(a)|^2 - (bold(a) dot hat(bold(v)))^2 = (4 t^2 + 4) - 4 t^2 = 4 $
    で、時刻によらず $a_perp = 2 space "m/s"^2$ です。
    #kotae[$bold(a) dot hat(bold(v)) = 2 t = upright(d) abs(bold(v)) \/ upright(d) t$（等しいことは、どんな運動でも成り立つ）。\ 直交する部分の大きさは、いつも $2 space "m/s"^2$。]

    #strong[(3)]　位置は、$t = -2, -1, 0, 1, 2$~s の順に
    $ (-2 / 3, 4), quad (2 / 3, 1), quad (0, 0), quad (-2 / 3, 1), quad (2 / 3, 4) $
    です（単位は m、$z$ 成分は0）。$t$ の符号を変えると $x$ の符号だけが変わるので、軌道は $y$ 軸について左右対称です。左上から下りてきて、右、原点、左とまわり、右上へ抜けていきます（図1）。

    矢印は、$t = 0$ で $bold(v) = (-1, 0, 0)$、$bold(a) = (0, 2, 0)$、$t = 1$~s で $bold(v) = (0, 2, 0)$、$bold(a) = (2, 2, 0)$ です。

    速さが減るのは、$upright(d) abs(bold(v)) \/ upright(d) t = 2 t < 0$ のあいだ、つまり $-2 <= t < 0$ です。このあいだ、$bold(a)$ は $bold(v)$ と鈍い角をなしています。$t = 0$ では直角で、速さは最小の 1 m/s です。$t > 0$ では鋭い角になり、速さが増えます。
    #kotae[軌道と矢印は図1のとおり。速さが減っているのは $t = -2$~s から $t = 0$ まで。]

    #strong[(4)]　$t = plus.minus sqrt(3)$ では $t^3 \/ 3 = plus.minus sqrt(3)$ なので、$x = plus.minus sqrt(3) minus.plus sqrt(3) = 0$、$y = 3$ で、どちらも $(0, 3, 0)$ です。速度は
    $ bold(v)(sqrt(3)) = (2, 2 sqrt(3), 0), quad bold(v)(-sqrt(3)) = (2, -2 sqrt(3), 0) $
    です。大きさはどちらも $t^2 + 1 = 4$ なので、なす角 $theta$ について
    $ cos theta = (2 times 2 - 2 sqrt(3) times 2 sqrt(3)) / (4 times 4) = (4 - 12) / 16 = -1 / 2 $
    で、$theta = 120 degree$ です。
    #kotae[場所は $(0, 3, 0)$~m、2つの速度のなす角は $120 degree$。]
  ]
  #zu([1], fig-k04a, [軌道（青）と、$t = 0$、$t = 1$~s での速度 $bold(v)$（緑）・加速度 $bold(a)$（赤）。$t = 0$ では $bold(a)$ が $bold(v)$ と直交し、速さは最小になっている。$t = 1$~s では、$bold(a)$ のうち $bold(v)$ の向きの 2 が速さを増やし、横向きの 2 が進む向きを右へ曲げる。])
  #verify(
    number: [$t = 1$~s の前後の速さは、$t = 0.9$~s で 1.81 m/s、$t = 1.1$~s で 2.21 m/s です。0.2 s で 0.40 m/s 増えるので、割合は $2.0 space "m/s"^2$ で、$2 t = 2$ と合います。],
    other: [直交する部分を成分で書くと $bold(a) - 2 t hat(bold(v)) = 2 (2 t, 1 - t^2, 0) \/ (t^2 + 1)$ です。$(2 t)^2 + (1 - t^2)^2 = (t^2 + 1)^2$ なので、大きさはたしかに2です。],
  )
  #pitfall[
    - 「速さの変わる割合は、加速度の大きさ $|bold(a)|$」→$|bold(a)|$ には、向きだけを変える部分も入っています。→$t = 0$ では $|bold(a)| = 2$ ですが、速さは最小で、変わる割合は0です。$t = 1$~s でも $|bold(a)| = 2 sqrt(2) approx 2.8$ で、2 とは合いません。
    - 「同じ場所を通るのだから、速度も同じ」→速度は場所ではなく、時刻で決まります。→(4) の2つの速度は、速さ 4 m/s だけが同じで、向きは $120 degree$ 違います。
  ]
  #further[直交する部分は、軌道の曲がり具合も決めます。等速円運動の $v^2 \/ R$ と比べると、その場所の軌道は、半径 $R = abs(bold(v))^2 \/ a_perp = (t^2 + 1)^2 \/ 2$ の円に近いことがわかります。$t = 0$ では半径 0.5 m で、いちばん急に曲がっています。]
]
