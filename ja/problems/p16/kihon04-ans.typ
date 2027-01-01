#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：輪 C の2つの影。(a) 真上から見た xy 平面への影（半径 R の円）、(b) y 軸の負の側から見た zx 平面への影（z = h(2x²/R² − 1)、h = 0.4R）
#let fig-k04a = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  line((-1.4, 0), (1.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: 1, fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 1.3pt))
  line((-1.0, 0), (1.0, 0), stroke: st); line((0, -1.0), (0, 1.0), stroke: st)
  for a in (45deg, 135deg, 225deg, 315deg) { arr((calc.cos(a - 6deg), calc.sin(a - 6deg)), (calc.cos(a + 6deg), calc.sin(a + 6deg)), color: c.blue, w: 1.3pt, s: 0.65) }
  content((0.1, -0.42), anchor: "west", lab(size: 8pt)[面積\ $pi R^2$])
  content((1.04, -0.06), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$R$])
  content((0, -1.4), anchor: "north", lab[(a) $x y$ 平面への影])
  // (b)
  group({
    translate((4.6, 0))
    line((-1.4, 0), (1.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -1.0), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
    let f(x) = 0.55 * (2 * x * x - 1)
    line(..range(41).map(i => { let x = -1 + i * 0.05; (x, f(x)) }), stroke: (paint: c.blue, thickness: 1.5pt))
    for x in (-1, 1) { circle((x, f(x)), radius: 0.045, fill: c.ink, stroke: none) }
    content((1.07, 0.58), anchor: "west", lab(size: 8pt)[$t = 0, thin 2 pi$])
    content((-1.07, 0.58), anchor: "east", lab(size: 8pt)[$t = pi$])
    let up(x) = (x, f(x) + 0.14)
    let dn(x) = (x, f(x) - 0.14)
    line(..range(13).map(i => up(0.62 - i * 0.1)), stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
    line(..range(13).map(i => dn(-0.62 + i * 0.1)), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
    content((0.06, 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[行き])
    content((0.06, -0.78), anchor: "north-west", lab(size: 8pt, fill: c.red)[帰り])
    content((0, -1.4), anchor: "north", lab[(b) $z x$ 平面への影])
  })
})

#solution([4], level: "kihon", title: [波打った縁を、1周する], aim: [平面にのっていない縁でも、ストークスの定理を使うと、循環が「回転の成分 $times$ 影の面積」で読めることをつかむこと。], fuda: "16-3, 15-5", back: [ストークスの定理、面要素])[
  #plan[(1) は線積分の計算です。(2) は、ストークスの定理で面の積分に直します。回転が $z$ 成分しかもたないので、面の小さな部分のうち、$x y$ 平面への影 $dif x dif y$ だけを使います。(3) では、回転が $y$ 成分しかもたないので、使うのは $z x$ 平面への影です。]
  #solve[
    #strong[(1)]　輪の上では $x = R cos t$、$y = R sin t$ なので、場と、輪を $t$ で微分したものは
    $ bold(E) = a (-R sin t, R cos t, 0), quad bold(r)'(t) = (-R sin t, R cos t, -2 h sin 2 t) $
    です。内積をとると、$bold(E)$ の $z$ 成分が0なので $h$ の項は消えて
    $ bold(E) dot bold(r)'(t) = a R^2 (sin^2 t + cos^2 t) = a R^2 $
    です。これは $t$ によらないので、$t$ で0から $2 pi$ まで積分すると、$2 pi$ をかけるだけです。
    #kotae[$Gamma = 2 pi a R^2$（$h$ によらない）。]

    #strong[(2)]　$bold(E) = (-a y, a x, 0)$ の回転は
    $ op("rot") bold(E) = (0, 0, (partial (a x)) / (partial x) - (partial (-a y)) / (partial y)) = (0, 0, 2 a) $
    です。輪 $C$ は、真上から見ると反時計回りなので、右手の関係から、面の法線は上向きにとります。$C$ を縁とする面を $z = g(x, y)$ とすると、問題文の式から
    $ (op("rot") bold(E)) dot hat(bold(n)) dif S = 2 a times 1 times dif x dif y $
    です。$partial g \/ partial x$ と $partial g \/ partial y$ には、回転の $x$ 成分と $y$ 成分の0がかかるので、面がどう波打っているかは残りません。

    $dif x dif y$ は、面の小さな部分を真上から $x y$ 平面へ落とした影の面積です。全部を足すと、影の全体の面積になります。輪の影は $(R cos t, R sin t)$、つまり半径 $R$ の円なので（図2(a)）、ストークスの定理から
    $ Gamma = integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S = 2 a times pi R^2 $
    で、(1) と一致します。$h$ を大きくすると、輪は上下に大きく波打ちますが、真上から見た影は変わりません。だから循環も変わりません。
    #kotae[$op("rot") bold(E) = (0, 0, 2 a)$。循環は「回転の大きさ $2 a$ $times$ $x y$ 平面への影の面積 $pi R^2$」で、影の形は $h$ によらないから。]
    #zu([2], fig-k04a, [輪 $C$ の2つの影。(a) 真上から見ると、半径 $R$ の円を反時計回りに1周する。(b) $y$ 軸の負の側から見ると、1本の弧の上を、行って（橙。$0 <= t <= pi$）帰ってくる（赤。$pi <= t <= 2 pi$）。矢印は、見やすいように弧からずらして描いた。])

    #strong[(3)]　$bold(G) = (c z, 0, 0)$ の0でない偏微分は $partial G_x \/ partial z = c$ だけなので、$op("rot") bold(G) = (0, c, 0)$ です。循環は、$z = h cos 2 t$、$dif x = -R sin t dif t$ を入れて
    $ integral.cont_C c z dif x = -c h R integral_0^(2 pi) cos 2 t sin t dif t $
    です。$cos 2 t = 2 cos^2 t - 1$ と書くと、$cos^2 t sin t$ の原始関数は $-(1 \/ 3) cos^3 t$、$sin t$ の原始関数は $-cos t$ なので
    $ integral_0^(2 pi) (2 cos^2 t - 1) sin t dif t = [-2 / 3 cos^3 t + cos t]_0^(2 pi) = 0 $
    です。$t = 0$ と $t = 2 pi$ で、かっこの中が同じ値になるからです。

    回転が $y$ の向きだけを向くので、(2) と同じように考えると、使うのは $z x$ 平面への影の面積です。影は $x = R cos t$、$z = h cos 2 t$ で、$t$ を消すと
    $ z = h (2 cos^2 t - 1) = h ((2 x^2) / R^2 - 1) $
    です。$x$ を決めると $z$ が1つに決まるので、影は1本の弧です。$t$ が0から $pi$ までは $x = R$ から $-R$ へ進み、$pi$ から $2 pi$ までは、同じ弧を逆向きにもどります（図2(b)）。行って帰るだけの道は面積を囲まないので、循環は0です。
    #kotae[$op("rot") bold(G) = (0, c, 0)$、循環は0。$z x$ 平面への影は、1本の弧を往復するだけで、面積を囲まないから。]
  ]
  #verify(
    limit: [$h = 0$ とすると、輪は $x y$ 平面の上の半径 $R$ の円になり、回る場の円の循環 $2 pi a R^2$ に戻ります。],
    number: [(3) を、行きと帰りに分けて計算します。かっこの中の値は、$t = 0$ で $1 \/ 3$、$t = pi$ で $-1 \/ 3$ です。行きの分は $-c h R (-1 \/ 3 - 1 \/ 3) = (2 \/ 3) c h R$、帰りの分は $-c h R (1 \/ 3 + 1 \/ 3) = -(2 \/ 3) c h R$ で、足すと0です。],
  )
  #pitfall[
    - (2) で、影の面積ではなく、波打った面そのものの面積に $2 a$ をかける→積分するのは、回転と $hat(bold(n))$ の内積です。傾いた部分では、$hat(bold(n))$ の $z$ 成分が1より小さくなります。→たとえば $h = R$ のとき、図1の網目の面 $z = h (x^2 - y^2) \/ R^2$ の面積は、$pi R^2$ の約 1.7 倍です。この値を使うと $h$ によって答えが変わり、(1) と合わないので気づけます。
    - (3) で、回転が0でないから循環も0でないと考える→循環を決めるのは、回転のうち、面を貫く分です。→たとえば、どこでも回転が $(0, 0, 2 a)$ の回る場でも、$z x$ 平面の中の輪では循環が0です。
  ]
  #further[(3) の結果は、輪の形によります。$z = h cos 2 t$ の代わりに $z = h sin t$ と傾けた輪では、$z x$ 平面への影は $x = R cos t$、$z = h sin t$ の楕円で、面積 $pi R h$ を囲みます。このとき $bold(G)$ の循環は $-pi c h R$ で、0ではありません。]
]
