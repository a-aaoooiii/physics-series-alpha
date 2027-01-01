#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.1 は、磁気双極子放射の式をベクトルの形に書き直す計算。ここは式の変形ではなく、2種類の送信側と4種類の受信側の8つの組について、場の向きの図から受信できるかを判定し、輪を回して送信所の向きを知るしくみを説明する。

// 図1：斜めから見た図（x 右、z 上、y 奥）。左に送信側 A・B、右に受信側 ア〜エ
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(o, x, y, z) = (o.at(0) + x + 0.5 * y, o.at(1) + z + 0.4 * y)
  let bar(o, dir, col) = {
    let (dx, dy, dz) = dir
    let h = 0.55
    line(pr(o, -h * dx, -h * dy, -h * dz), pr(o, -0.07 * dx, -0.07 * dy, -0.07 * dz), stroke: (paint: col, thickness: 2.2pt))
    line(pr(o, 0.07 * dx, 0.07 * dy, 0.07 * dz), pr(o, h * dx, h * dy, h * dz), stroke: (paint: col, thickness: 2.2pt))
  }
  let loop-z(o, col) = line(..range(0, 49).map(i => { let t = i * 7.5deg; pr(o, 0.5 * calc.cos(t), 0.5 * calc.sin(t), 0) }), close: true, stroke: (paint: col, thickness: 1.8pt))
  let loop-y(o, col) = line(..range(0, 49).map(i => { let t = i * 7.5deg; pr(o, 0.5 * calc.cos(t), 0, 0.5 * calc.sin(t)) }), close: true, stroke: (paint: col, thickness: 1.8pt))
  let axis(o, dir) = {
    let (dx, dy, dz) = dir
    line(pr(o, -0.72 * dx, -0.72 * dy, -0.72 * dz), pr(o, 0.72 * dx, 0.72 * dy, 0.72 * dz), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
  let name(x, t, s) = {
    content((x, -1.05), anchor: "north", lab(size: 8.5pt, t))
    content((x, -1.47), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  rect((-0.75, -2.0), (2.65, 1.35), radius: 3pt, fill: c.orange-l, stroke: none)
  rect((5.35, -2.0), (12.65, 1.35), radius: 3pt, fill: c.blue-l, stroke: none)
  content((0.95, 1.42), anchor: "south", lab(size: 8pt, fill: c.orange)[送信側（原点 O）])
  content((9.0, 1.42), anchor: "south", lab(size: 8pt, fill: c.blue)[受信側（点 P）])
  bar((0.1, 0), (0, 0, 1), c.orange)
  name(0.1, [A], [棒 $z$])
  axis((1.8, 0), (0, 0, 1))
  loop-z((1.8, 0), c.orange)
  name(1.8, [B], [輪（軸 $z$）])
  // 進む向き
  arr((2.95, -0.55), (5.05, -0.55), color: c.sub, w: 1pt)
  content((4.0, -0.62), anchor: "north", lab(size: 8pt, fill: c.sub)[遠く（$r$）])
  // 座標の向き
  let o = (3.45, 0.3)
  let st = (paint: c.ink, thickness: 0.6pt)
  line(o, pr(o, 0.85, 0, 0), stroke: st, mark: (end: "stealth", fill: c.ink, scale: 0.35))
  line(o, pr(o, 0, 1.0, 0), stroke: st, mark: (end: "stealth", fill: c.ink, scale: 0.35))
  line(o, pr(o, 0, 0, 0.8), stroke: st, mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((4.36, 0.3), anchor: "west", lab(size: 8pt)[$x$])
  content((3.99, 0.72), anchor: "west", lab(size: 8pt)[$y$])
  content((3.4, 1.12), anchor: "south", lab(size: 8pt)[$z$])
  bar((6.2, 0), (0, 0, 1), c.blue)
  name(6.2, [ア], [棒 $z$])
  bar((8.0, 0), (0, 1, 0), c.blue)
  name(8.0, [イ], [棒 $y$])
  axis((9.85, 0), (0, 0, 1))
  loop-z((9.85, 0), c.blue)
  name(9.85, [ウ], [輪（軸 $z$）])
  axis((11.65, 0), (0, 1, 0))
  loop-y((11.65, 0), c.blue)
  name(11.65, [エ], [輪（軸 $y$）])
})

#problem([7], level: "kihon", title: [棒と輪：どの組なら受信できるか], fuda: "28-3, 28-7, 20-2", time: [15分], types: ([作図],))[
  原点 O に送信側のアンテナ、$x$ 軸の上の遠くの点 P $(r, 0, 0)$ に受信側のアンテナを置きます（図1）。送信側は、$z$ 軸にそった短い棒（A）か、軸が $z$ の向きの小さな輪（B）です。受信側は、$z$ の向きの棒（ア）、$y$ の向きの棒（イ）、軸が $z$ の向きの輪（ウ）、軸が $y$ の向きの輪（エ）のどれかです。輪の「軸」は、輪の面に垂直な向きです。どのアンテナも、波長よりずっと小さいとします。

  #zu([1], fig-k07, [斜めから見た送信側と受信側。破線は輪の軸。])

  棒の双極子モーメントを $bold(p) = p bold(e)_z$、輪の磁気モーメントを $bold(m) = m bold(e)_z$ とすると、遠くの点の電場は
  $ upright(A): quad bold(E) = mu_0 / (4 pi r) (hat(bold(r)) (hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p))), quad quad upright(B): quad bold(E) = mu_0 / (4 pi r c) hat(bold(r)) times dot.double(bold(m)) $
  で、磁場はどちらも $bold(B) = hat(bold(r)) times bold(E) \/ c$ です（$dot.double(bold(p))$、$dot.double(bold(m))$ は遅れた時刻の値）。受信側の棒には、棒にそった向きの電場の成分に比例する電圧が生じます。受信側の輪には、輪を貫く磁束の変化に比例する起電力が生じます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$dot.double(p) > 0$、$dot.double(m) > 0$ の瞬間に、P での電場と磁場の向きを、A と B のそれぞれについて求め、進む向き（$+x$）と一緒に図に描きなさい。],
    [(2)　送信側2種類と受信側4種類の、8つの組のそれぞれについて、受信できるか、できないかを表にまとめなさい。],
    [(3)　A の電波を、輪で受けます。輪の軸を $x y$ 平面の中に保ったまま、$z$ 軸に平行な線のまわりに輪を回します。軸が $x$ 軸となす角を $beta$ として、起電力の振れ幅が $beta$ でどう変わるかを答えなさい。また、A がどの向きにあるかを知らない人が、この輪を回して A の向きを調べる方法を説明しなさい。受信がいちばん強くなる向きより、受信が消える向きをさがすほうがよい理由も書きなさい（$sin 5 degree approx 0.087$、$cos 5 degree approx 0.996$）。],
  )
]
