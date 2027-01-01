#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1(a)：xy 平面の磁場 g(y, x, 0)（緑）と、+z（手前）へ進む正の粒子が受ける力 (−x, y)（赤）
#let fig-quad = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  axes2(r: 1.55, pad: 0.25)
  for (px, py) in ((1.0, 1.0), (-1.0, 1.0), (1.0, -1.0), (-1.0, -1.0), (0.5, 0.5), (-0.5, 0.5), (0.5, -0.5), (-0.5, -0.5), (1.15, 0), (-1.15, 0), (0, 1.15), (0, -1.15)) {
    let k = 0.30
    arr((px - k * py / 2, py - k * px / 2), (px + k * py / 2, py + k * px / 2), color: c.green, w: 0.8pt)
  }
  for (px, py) in ((1.4, 0), (-1.4, 0), (0, 0.62), (0, -0.62)) {
    let (ux, uy) = (if px > 0 { -0.55 } else if px < 0 { 0.55 } else { 0 }, if py > 0 { 0.55 } else if py < 0 { -0.55 } else { 0 })
    if px != 0 { arr((px - 0.0, 0.2), (px + ux, 0.2), color: c.red, w: 1.3pt) } else { arr((0.2, py - 0.27 * uy), (0.2, py + uy), color: c.red, w: 1.3pt) }
  }
  content((1.5, 0.32), anchor: "south", lab(fill: c.red)[力])
  content((1.25, -1.2), anchor: "west", lab(fill: c.green)[$bold(B)$])
})
// 図1(b)：2つの短い装置を通る粒子。上に x、下に y（上下を分けて描く）。f = 1、ℓ = 0.5 の割合
#let fig-pair = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sz, sx) = (1.35, 0.95)
  line((-0.7 * sz, 0), (3.75 * sz, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.75 * sz + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  for (zz, nm) in ((0, [1つ目]), (0.5, [2つ目])) {
    line((zz * sz, -1.7 * sx), (zz * sz, 1.35 * sx), stroke: (paint: c.ink, thickness: 0.9pt))
  }
  content((-0.05, 1.4 * sx), anchor: "south-east", lab(size: 8pt)[1つ目])
  content((0.5 * sz + 0.05, 1.4 * sx), anchor: "south-west", lab(size: 8pt)[2つ目])
  // x：1 → 0.5 → 0（1.0 先）
  line((-0.7 * sz, 1 * sx), (0, 1 * sx), (0.5 * sz, 0.5 * sx), (1.5 * sz, 0), stroke: (paint: c.blue, thickness: 1.2pt))
  content((-0.4 * sz, 1.05 * sx), anchor: "south", lab(fill: c.blue)[$x$])
  // y：1 → 1.5 → 0（3.0 先）。軸の下に描く
  line((-0.7 * sz, -1 * sx), (0, -1 * sx), (0.5 * sz, -1.5 * sx), (3.5 * sz, 0), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((-0.4 * sz, -1.05 * sx), anchor: "north", lab(fill: c.orange)[$y$])
  line((0, -1.85 * sx), (0.5 * sz, -1.85 * sx), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((0.25 * sz, -1.92 * sx), anchor: "north", lab(size: 8pt)[$ell$])
})

#solution([4], level: "hyojun", title: [一方をしぼると、もう一方が広がる], aim: [「発散も回転も0」という条件を、粒子が受ける力の言葉に読みかえること。その制限を、2つの装置の組み合わせで乗りこえること。], fuda: "19-2, 19-6, 19-7, 3-5", back: [第2節のローレンツ力、第6節の磁場の発散、第7節の磁場の回転、第3巻第5節の単振動])[
  #plan[
    力の成分を書くと、$x$ と $y$ の運動は別々の式に分かれます。時刻の代わりに $z$ で追うと、道すじがそのまま出ます。(3) では、「両方を引き戻す」とは、2つの微分がどちらも負になることだと言いかえます。(4) では、1つ目と2つ目を通るときの#strong[軸からの距離]が違うことに注目します。
  ]
  #solve[
    #strong[(1)]　$bold(B) = (g y, g x, 0)$ の発散と回転を計算します。
    $ op("div") bold(B) & = (partial (g y)) / (partial x) + (partial (g x)) / (partial y) + 0 = 0 \
      (op("rot") bold(B))_z & = (partial (g x)) / (partial x) - (partial (g y)) / (partial y) = g - g = 0 $
    回転の $x$、$y$ 成分は、$B_z = 0$ で、$B_x$ と $B_y$ が $z$ によらないので0です。磁場は、どこでも発散が0で、電流のない場所では回転も0です。この $bold(B)$ は両方を満たします。
    #kotae[$op("div") bold(B) = 0$、$op("rot") bold(B) = bold(0)$ なので、電流のない場所の磁場になりうる。]

    #strong[(2)]　$B_z = 0$ なので、力の $x$、$y$ 成分には、速度の $z$ 成分 $v$ だけが現れます。
    $ F_x = q (v_y B_z - v B_y) = -q v g x, quad F_y = q (v B_x - v_x B_z) = q v g y $
    $x$ の向きには軸へ引き戻す力、$y$ の向きには軸から遠ざける力です（図1(a)）。

    時刻で追う代わりに、$z = v t$ を使って $z$ で追います。$upright(d) x \/ upright(d) t = v thin upright(d) x \/ upright(d) z$ なので、$t$ での2回微分は、$z$ での2回微分の $v^2$ 倍です。運動方程式を $m v^2$ で割ると
    $ (dif^2 x) / (dif z^2) = -k^2 x, quad (dif^2 y) / (dif z^2) = +k^2 y, quad k = sqrt((q g) / (m v)) $
    です。$x$ の式は単振動と同じ形です。$z = 0$ で $x = x_0$、傾き0なので、解は余弦です。$y$ の式は、2回微分すると $k^2$ 倍になる関数で、$z = 0$ で $y = y_0$、傾き0なので、$cosh$ です（$cosh$ の微分 $(ee^u - ee^(-u)) \/ 2$ は $u = 0$ で0）。
    $ x = x_0 cos k z, quad y = y_0 cosh k z $

    数を入れると $k^2 = g \/ (m v \/ q) = 2.0 \/ 0.125 = 16 space "/m"^2$、$k = 4.0$~/m です。$x$ がはじめて0になるのは $k z = pi \/ 2$ のときで
    $ z = pi / (2 k) = 3.14 / 8.0 approx 0.39 "m" $
    です。そこでは $y = y_0 cosh(pi \/ 2) = 2.5 y_0$ です。$x$ が1点に集まるあいだに、$y$ は2.5倍に広がります。
    #kotae[$x = x_0 cos k z$、$y = y_0 cosh k z$（$k = sqrt(q g \/ (m v))$）。\ $z approx 0.39$~m で $x = 0$、そこで $y$ は $y_0$ の2.5倍。]

    #strong[(3)]　$bold(v) = (0, 0, v)$ の粒子の力は、(2) と同じ計算で $F_x = -q v B_y$、$F_y = q v B_x$ です。微分して足します。
    $ (partial F_x) / (partial x) + (partial F_y) / (partial y) = -q v ((partial B_y) / (partial x) - (partial B_x) / (partial y)) = -q v (op("rot") bold(B))_z $

    軸の上を進む粒子が力を受けず、$x$ の向きに少しずれると軸へ引き戻されるなら、$x > 0$ で $F_x < 0$、$x < 0$ で $F_x > 0$ です。ずれの1次で言えば $partial F_x \/ partial x < 0$ です。$y$ の向きも同じで、両方を引き戻すなら、2つの微分はどちらも負で、和も負です。

    ところが、電流のない場所では $op("rot") bold(B) = bold(0)$ なので、和は0です。一方が負なら、もう一方は必ず正になります。$x$ の向きにしぼる磁場は、$y$ の向きには、同じ強さで広げるのです。
    #kotae[和は $-q v (op("rot") bold(B))_z$。電流のない場所では0なので、2つの微分をどちらも負にはできない。]

    #strong[(4)]　$x$ の向きから追います。1つ目を出ると、傾きは $-x_1 \/ f$ です。距離 $ell$ だけ進むあいだに、位置は $x_1 - x_1 ell \/ f = x_1 (1 - ell \/ f)$ になります。2つ目は $90 degree$ 回してあるので、$x$ の向きには広げる装置で、傾きは「そこでの位置$\/ f$」だけ増えます。
    $ -x_1 / f + x_1 / f (1 - ell / f) = -(x_1 ell) / f^2 $
    $y$ の向きでは、順番が逆です。1つ目で傾きは $+y_1 \/ f$、2つ目での位置は $y_1 (1 + ell \/ f)$、そこでしぼられます。
    $ y_1 / f - y_1 / f (1 + ell / f) = -(y_1 ell) / f^2 $
    どちらも、軸のほうへ向かう傾きです。問題の数では $f^2 \/ ell = 0.25 \/ 0.10 = 2.5$~m なので、傾きは、入ったときの位置を 2.5 m で割り、負の符号をつけたものです。

    傾きの変わり方は、軸からの距離に比例します。$x$ の向きでは、軸から遠いところでしぼられ、軸に近づいてから広げられます。$y$ の向きでは、先に広げられて軸から遠ざかり、その遠いところでしぼられます。どちらの向きでも、しぼる装置を、広げる装置よりも軸から遠いところで通るので、しぼる効果が勝ちます（図1(b)）。
    #kotae[傾きは $-x_1 ell \/ f^2$ と $-y_1 ell \/ f^2$（$f^2 \/ ell = 2.5$~m）。\ しぼる装置を、軸からより遠いところで通るから、両方ともしぼられる。]

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig-quad, fig-pair,
        [(a) 手前から見た磁場と力], [(b) 2つの装置を通る道すじ],
      )
    }, [(a) 磁場（緑）と、手前（$+z$ の向き）へ進む正の粒子が受ける力（赤）。$x$ の向きには内へ、$y$ の向きには外へ押される。(b) $x$（青の実線、軸の上側）と $y$（橙の破線、軸の下側に描いた）。違いが見えるように、$ell = f \/ 2$ の割合で描いた。どちらも軸へ向かって出ていく。])
  ]
  #verify(
    unit: [$g$ は T/m、$m v \/ q$ は T·m なので、$k^2 = g \/ (m v \/ q)$ は $"/m"^2$、$k z$ は単位のない数です。$ell \/ f^2$ は $"/m"$ で、位置（m）をかけると傾き（単位なし）になります。],
    limit: [$ell -> 0$ では、(4) の傾きはどちらも0です。同じ場所で同じだけしぼって広げれば、打ち消し合います。$g -> 0$ では $k -> 0$ で、$x = x_0$、$y = y_0$ とまっすぐ進みます。],
    number: [(4) の数で、軸を横切る場所を求めます。$x$ は、2つ目で $0.8 x_1$ にあり、傾き $-x_1 \/ 2.5$ で進むので、$0.8 times 2.5 = 2.0$~m 先です。$y$ は $1.2 times 2.5 = 3.0$~m 先です。どちらも有限の距離で軸に届くので、たしかに両方ともしぼられています。],
  )
  #pitfall[
    #slip([「同じ強さでしぼって広げるのだから、2つを並べると打ち消し合う」と考える], [打ち消し合うのは、同じ位置で通るときだけです。2つのあいだを進むうちに、軸からの距離が変わります。], [2つ目での位置を $x_1$ のままにすると、傾きが0になります。$ell$ が答えに残らないところで、あいだの移動を忘れたと気づけます。])
    #slip([(2) で、$y$ の解も $cos k z$ とする], [$F_y$ の符号は正で、軸から遠ざける力です。], [$y = y_0 cos k z$ を2回微分すると $-k^2 y$ になり、$+k^2 y$ と合いません。])
    #slip([$k^2 = q g \/ m$ として、$v$ を落とす], [力の $v$ は1つですが、$t$ を $z$ に取りかえると $v^2$ で割ることになり、$1 \/ v$ が残ります。], [$q g \/ m$ の単位は $"/s"$ と $"/m"$ の積で、$"/m"^2$ になりません。])
  ]
  #further[
    粒子加速器では、しぼる向きを交互に変えた磁石を、くり返し並べて束を運びます。(3) は、$z$ の向きに進む粒子が受ける力の、ずれの1次の話です。軸のまわりに対称な磁場へ入って回り始める粒子には、磁場の2乗に比例する、軸へ向かう作用がはたらきますが、これは横向きの速さが生む力なので、(3) と矛盾しません。
  ]
]
