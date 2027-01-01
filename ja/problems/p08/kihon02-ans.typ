#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：α = 30° の直線（破線）について、e_x は角 2α = 60°、e_y は角 2α − 90° = −30° の向きへ移る
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.0
  let al = 30deg
  let dir(a, q) = (q * calc.cos(a), q * calc.sin(a))
  line((-0.5, 0), (2.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.3), (0, 2.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line(dir(al + 180deg, 0.6), dir(al, 3.1), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  content(dir(al, 3.18), anchor: "west", lab[角 $alpha$ の直線])
  arr((0, 0), dir(0deg, r), color: c.ink, w: 1.1pt)
  arr((0, 0), dir(90deg, r), color: c.ink, w: 1.1pt)
  arr((0, 0), dir(2 * al, r), color: c.blue, w: 1.4pt)
  arr((0, 0), dir(2 * al - 90deg, r), color: c.red, w: 1.4pt)
  let dt = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  line(dir(0deg, r), dir(2 * al, r), stroke: dt)
  line(dir(90deg, r), dir(2 * al - 90deg, r), stroke: dt)
  arc(dir(0deg, 0.55), start: 0deg, stop: 2 * al, radius: 0.55, stroke: (paint: c.blue, thickness: 0.6pt))
  content(dir(15deg, 0.68), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$2 alpha$])
  content((r + 0.02, -0.1), anchor: "north", lab[$bold(e)_x$])
  content((-0.08, r - 0.05), anchor: "east", lab[$bold(e)_y$])
  content((1.08, 1.86), anchor: "south-west", lab(fill: c.blue)[$S bold(e)_x = (cos 2 alpha, sin 2 alpha)$])
  content((1.84, -1.03), anchor: "west", lab(fill: c.red)[$S bold(e)_y = (sin 2 alpha, -cos 2 alpha)$])
})

// 図3：直角に立てた2枚の鏡と、向き (−2, −1) の光。左：先に x 軸の鏡の (3, 0) → y 軸の鏡の (0, 1.5)。右：先に y 軸の鏡の (0, 1) → x 軸の鏡の (2, 0)
#let fig-k02b = cetz.canvas(length: 0.72cm, {
  import cetz.draw: *
  let pane(ox, pts, ttl, labs) = {
    let p(q) = (ox + q.at(0), q.at(1))
    line(p((0, 0)), p((5.6, 0)), stroke: (paint: c.ink, thickness: 2pt))
    line(p((0, 0)), p((0, 4.3)), stroke: (paint: c.ink, thickness: 2pt))
    let cols = (c.blue, c.sub, c.red)
    for i in range(3) { arr(p(pts.at(i)), p(pts.at(i + 1)), color: cols.at(i), w: 1.2pt) }
    for (q, t, a, dx, dy) in labs { content((ox + q.at(0) + dx, q.at(1) + dy), anchor: a, lab(size: 8.5pt, t)) }
    content((ox + 2.8, -1.15), anchor: "north", lab(ttl))
  }
  pane(0, ((5.4, 1.2), (3, 0), (0, 1.5), (5.4, 4.2)), [先に $x$ 軸の鏡], (((3, 0), [$(3, 0)$], "north", 0, -0.18), ((0, 1.5), [$(0, 1.5)$], "east", -0.15, 0), ((5.4, 1.2), text(fill: c.blue)[来る光], "west", 0.1, 0), ((5.4, 4.2), text(fill: c.red)[返る光], "west", 0.1, 0)))
  pane(9.4, ((5.4, 3.7), (0, 1), (2, 0), (5.4, 1.7)), [先に $y$ 軸の鏡], (((2, 0), [$(2, 0)$], "north", 0, -0.18), ((0, 1), [$(0, 1)$], "east", -0.15, 0), ((5.4, 3.7), text(fill: c.blue)[来る光], "west", 0.1, 0), ((5.4, 1.7), text(fill: c.red)[返る光], "west", 0.1, 0)))
})

#solution([2], level: "kihon", title: [直角に立てた2枚の鏡], aim: [折り返しの行列を、基本ベクトルの行き先から作ること。操作を続けることを行列の積で計算し、合わせた操作を1つの回転として読むこと。], fuda: "8-2", back: [第2節の「基本ベクトルの行き先が、行列の列になる」、回転行列、行列の積の順番])[
  #plan[折り返しは線形変換なので、$bold(e)_x$ と $bold(e)_y$ の行き先を、1列目と2列目に並べれば行列ができます。続けて行う操作は、あとの操作を左に書いた積 $S(beta) S(alpha)$ です。積を加法定理でまとめると、回転行列の形になります。(3) と (4) は、回転の角 $2(beta - alpha)$ だけを見て判断します。]
  #solve[
    #strong[(1)]　$bold(e)_x$ は、折り返しの直線から時計回りに角 $alpha$ だけ離れています。折り返すと、直線の反対側に、同じ角 $alpha$ だけ離れて移るので、$x$ 軸から測った角は $2 alpha$ です（図2）。

    $bold(e)_y$ は、$x$ 軸から測った角が $90 degree$ なので、直線から反時計回りに $90 degree - alpha$ 離れています。折り返すと、角は $alpha - (90 degree - alpha) = 2 alpha - 90 degree$ です。大きさは変わらないので、行き先は次の2つです。
    $ S(alpha) bold(e)_x = vec(cos 2 alpha, sin 2 alpha), quad S(alpha) bold(e)_y = vec(cos(2 alpha - 90 degree), sin(2 alpha - 90 degree)) = vec(sin 2 alpha, -cos 2 alpha) $
    この2つを、1列目と2列目に並べます。
    $ S(alpha) = mat(cos 2 alpha, sin 2 alpha; sin 2 alpha, -cos 2 alpha) $
    #kotae[$S(alpha)$ の1行目は $(cos 2 alpha, sin 2 alpha)$、2行目は $(sin 2 alpha, -cos 2 alpha)$。]

    #zu([2], fig-k02a, [角 $alpha$ の直線（破線、図では $alpha = 30 degree$）についての折り返し。$bold(e)_x$ は角 $2 alpha$ の向き（青）へ、$bold(e)_y$ は角 $2 alpha - 90 degree$ の向き（赤）へ移る。])

    #strong[(2)]　先に $S(alpha)$、あとで $S(beta)$ なので、合わせた操作の行列は $S(beta) S(alpha)$ です。
    $ S(beta) S(alpha) &= mat(cos 2 beta, sin 2 beta; sin 2 beta, -cos 2 beta) mat(cos 2 alpha, sin 2 alpha; sin 2 alpha, -cos 2 alpha) \
      &= mat(cos 2 beta cos 2 alpha + sin 2 beta sin 2 alpha, cos 2 beta sin 2 alpha - sin 2 beta cos 2 alpha; sin 2 beta cos 2 alpha - cos 2 beta sin 2 alpha, sin 2 beta sin 2 alpha + cos 2 beta cos 2 alpha) $
    高校で学んだ加法定理から、対角の2つの成分は、どちらも $cos(2 beta - 2 alpha)$ です。左下は $sin(2 beta - 2 alpha)$、右上はその符号を変えたものです。これは、角 $theta$ の回転行列 $R(theta)$ で、$theta = 2 (beta - alpha)$ としたものです。
    #kotae[$S(beta) S(alpha) = R(2(beta - alpha))$。折り返し2回は、2枚の鏡のなす角の2倍の回転。]

    #strong[(3)]　$x$ 軸の鏡では進む向きの $y$ 成分が、$y$ 軸の鏡では $x$ 成分が符号を変えます。先に点 $(3, 0)$ に当たると、向きは $(-2, 1)$ に変わります。$x$ が3減るあいだに $y$ は $1.5$ 増えるので、$y$ 軸の鏡の点 $(0, 1.5)$ に当たり、向きは $(2, 1)$ になります。

    先に点 $(0, 1)$ に当たると、向きは $(2, -1)$ に変わります。$y$ が1減るあいだに $x$ は2増えるので、$x$ 軸の鏡の点 $(2, 0)$ に当たり、向きはやはり $(2, 1)$ になります。どちらも、はじめの向き $(-2, -1)$ のちょうど逆です（図3）。

    ほかの向きでも同じです。$x$ 軸の鏡は $0 degree$、$y$ 軸の鏡は $90 degree$ なので、(2) から、合わせた操作は $R(180 degree)$、順番が逆なら $R(-180 degree)$ です。この2つは同じ行列です。
    $ R(180 degree) = R(-180 degree) = mat(-1, 0; 0, -1) $
    この行列は、どんなベクトルも逆向きにします。だから、光は来た向きへ平行に返ります。
    #kotae[どちらの道すじも、最後の向きは $(2, 1)$（図3）。\ 合わせた操作は、順番によらず $180 degree$ の回転なので、光は来た向きへ平行に返る。]

    #zu([3], fig-k02b, [直角に立てた2枚の鏡と、向き $(-2, -1)$ に進んで来る光。どちらの鏡に先に当たっても、来る光（青）と返る光（赤）は平行で、向きは逆になる。])

    #strong[(4)]　先に $x$ 軸の向きの鏡に当たるときは $beta - alpha = 60 degree$、順番が逆なら $beta - alpha = -60 degree$ です。合わせた操作は、それぞれ $R(120 degree)$ と $R(-120 degree)$ で、反時計回りと時計回りの違いがあります。だから、順番で変わります。

    なす角を $gamma$ とすると、2つの順番の操作は $R(2 gamma)$ と $R(-2 gamma)$ です。この2つが同じ操作になるのは、角の差 $4 gamma$ が $360 degree$ の整数倍のとき、つまり $gamma$ が $90 degree$ の整数倍のときです。$0 degree < gamma < 180 degree$ では、$gamma = 90 degree$ しかありません。
    #kotae[変わる（$120 degree$ の回転が、反時計回りか時計回りか）。\ 順番によらないのは、$4 gamma$ が $360 degree$ の整数倍、つまり $gamma = 90 degree$ のときに限る。]
  ]
  #verify(
    limit: [$alpha = 0 degree$ とすると、$S(0 degree)$ は $(x, y)$ を $(x, -y)$ に移し、$x$ 軸についての折り返しに戻ります。また、(2) で $beta = alpha$ とすると $R(0 degree)$ で、同じ直線で2回折り返すと、もとに戻ります。],
    number: [$S(45 degree)$ は $(x, y)$ を $(y, x)$ に移します。$x$ 軸で折り返してから、直線 $y = x$ で折り返すと、$(1, 0)$ は $(0, 1)$ に、$(0, 1)$ は $(-1, 0)$ に移ります。これは $90 degree$ の回転で、$2 times (45 degree - 0 degree)$ と合います。],
  )
  #pitfall[
    - $S(alpha) bold(e)_y$ を $(-sin 2 alpha, cos 2 alpha)$ とする→これは、$bold(e)_y$ も $2 alpha$ だけ反時計回りに回したもので、折り返しではなく回転 $R(2 alpha)$ です。→$alpha = 0 degree$ とすると $(0, 1)$ のままで、$x$ 軸についての折り返しになりません。
    - (2) の積を $S(alpha) S(beta)$ の順に書く→ベクトルに近い右の行列が、先の操作です。→結果は $R(-2(beta - alpha))$ と逆回りになります。直角の鏡では $180 degree$ なので、同じ行列になって気づけません。(4) で、$(1, 0)$ を先に $x$ 軸で折り返し（動きません）、次に $60 degree$ の直線で折り返すと、$120 degree$ の向きに移ることを確かめると気づけます。
  ]
  #further[空間でも、3枚の鏡をたがいに直角に組むと、鏡に1回当たるごとに、進む向きの $x$、$y$、$z$ 成分の符号が1つずつ変わります。3枚に1回ずつ当たった光は、来た向きへ平行に返ります。自転車の反射板には、このような直角のかどを、たくさん並べたものがあります。]
]
