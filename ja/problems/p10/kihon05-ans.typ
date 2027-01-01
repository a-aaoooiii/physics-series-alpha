#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：I(x)。|x| < a で π、x = ±a で π/2、|x| > a で 0
#let fig-k05a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (s, h) = (1.5, 1.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.6 * s, 0), (2.7 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, h + 0.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.75 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, h + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$I(x)$])
  let bs = (paint: c.blue, thickness: 1.7pt)
  line((-2.4 * s, 0), (-s, 0), stroke: bs)
  line((-s, h), (s, h), stroke: bs)
  line((s, 0), (2.4 * s, 0), stroke: bs)
  for k in (-s, s) {
    line((k, 0), (k, h), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
    circle((k, h), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 0.9pt))
    circle((k, 0), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 0.9pt))
    circle((k, h / 2), radius: 0.075, fill: c.red, stroke: none)
  }
  content((-s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
  content((s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((0.08, h + 0.07), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$pi$])
  content((s + 0.15, h / 2), anchor: "west", lab(size: 8pt, fill: c.red)[$pi \/ 2$])
})

// 図2：cos(kx)/(a² + k²)（a = 1）。x = 1（橙）と x = 8（青）。灰の破線は 1/(a² + k²) とその符号を変えたもの
#let fig-k05b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 1.25)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (4.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15 * sy), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.33 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  let env = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  fplot(k => 1 / (1 + k * k), 0, 4, sx: sx, sy: sy, n: 90, stroke: env)
  fplot(k => -1 / (1 + k * k), 0, 4, sx: sx, sy: sy, n: 90, stroke: env)
  fplot(k => calc.cos(8 * k) / (1 + k * k), 0, 4, sx: sx, sy: sy, n: 400, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(k => calc.cos(k) / (1 + k * k), 0, 4, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.5pt))
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ a^2$])
  line((1.0 * sx, -0.05), (1.0 * sx, 0.05), stroke: st)
  content((1.0 * sx + 0.05, 0.04), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$a$])
  content((2.1 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$x = 1 \/ a$])
  line((1.85 * sx, 0.95 * sy), (2.05 * sx, 0.95 * sy), stroke: (paint: c.orange, thickness: 1.5pt))
  content((2.1 * sx, 0.68 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$x = 8 \/ a$])
  line((1.85 * sx, 0.68 * sy), (2.05 * sx, 0.68 * sy), stroke: (paint: c.blue, thickness: 1.1pt))
  content((3.05 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$plus.minus 1 \/ (a^2 + k^2)$])
  line((2.8 * sx, 0.95 * sy), (3.0 * sx, 0.95 * sy), stroke: env)
})

#solution([5], level: "kihon", title: [逆変換で、積分の値を知る], aim: [「変換して戻すと、もとの関数に戻る」ことを、定積分の値を求める道具として使うこと。値が飛ぶ点では、左右の平均になることを使うこと。], fuda: "10-5", back: [第5節のフーリエ逆変換の定理と、四角い山・指数関数の山の変換])[
  #plan[逆変換の式は、左辺がわかっている定積分の式と読めます。だから、変換を知っている関数が1つあれば、$x$ を決めるたびに、積分の値が1つ手に入ります。あとは、$upright(e)^(ii k x) = cos k x + ii sin k x$ のうち、$k$ の奇関数になる部分の積分が0になることと、変数の置きかえで、求める形にそろえます。]
  #solve[
    #strong[(1)]　四角い山は、$x = 0$ で連続で、値は1です。逆変換の式で $x = 0$ とおくと、$upright(e)^0 = 1$ なので
    $ 1 = integral_(-infinity)^infinity (2 sin k a) / k (dif k) / (2 pi) = 1 / pi integral_(-infinity)^infinity (sin k a) / k dif k $
    です。$u = k a$ と置換します。$dif k \/ k = upright(d) u \/ u$ で、$a > 0$ なので積分の範囲は変わりません。両辺に $pi$ をかけると、次のようになります。
    $ integral_(-infinity)^infinity (sin u) / u dif u = pi $
    #kotae[$integral_(-infinity)^infinity (sin u) \/ u dif u = pi$。]

    #strong[(2)]　四角い山 $f(x)$ の逆変換の式で、$upright(e)^(ii k x)$ を $cos k x + ii sin k x$ と分けます。$(sin k a) \/ k$ は $k$ の偶関数で、$sin k x$ は奇関数なので、積 $(sin k a sin k x) \/ k$ は奇関数です。$-K$ から $K$ までの積分は0なので、$cos$ の部分だけが残ります。
    $ "（逆変換の値）" = 1 / pi integral_(-infinity)^infinity (sin k a cos k x) / k dif k = I(x) / pi $
    左辺は、$|x| < a$ では1、$|x| > a$ では0、値が飛ぶ $x = plus.minus a$ では平均の $1 \/ 2$ です。$pi$ をかけたものが $I(x)$ で、グラフは図1です。

    $x = a$ での値を、別の道で確かめます。$sin k a cos k a = (1 \/ 2) sin 2 k a$ なので
    $ I(a) = 1 / 2 integral_(-infinity)^infinity (sin 2 k a) / k dif k = 1 / 2 times pi = pi / 2 $
    です。積分は、$u = 2 k a$ と置換すると (1) と同じ形になります。左右の平均から出した値と一致します。
    #kotae[$|x| < a$ で $I = pi$、$x = plus.minus a$ で $I = pi \/ 2$、$|x| > a$ で $I = 0$。]

    #zu([1], fig-k05a, [$I(x)$ のグラフ。$x = plus.minus a$ では、左右の値の平均 $pi \/ 2$（赤の点）になる。])

    #strong[(3)]　$upright(e)^(-a |x|)$ はどこでも連続なので、逆変換の式はすべての $x$ で成り立ちます。(2) と同じように $sin k x$ の部分は0で、残る $cos k x$ の部分は $k$ の偶関数なので、$0$ から先の積分の2倍です。
    $ upright(e)^(-a |x|) = 2 integral_0^infinity (2 a cos k x) / (a^2 + k^2) (dif k) / (2 pi) = (2 a) / pi integral_0^infinity (cos k x) / (a^2 + k^2) dif k $
    $J(x)$ について解くと、両辺に $pi \/ (2 a)$ をかけて
    $ J(x) = pi / (2 a) upright(e)^(-a |x|) $
    と求まります。

    次に、$x$ が大きいと小さくなる理由を考えます。被積分関数は、なめらかに減っていく $1 \/ (a^2 + k^2)$ に、$cos k x$ をかけたものです。$cos k x$ は、$k$ が $2 pi \/ x$ だけ進むごとに1回振動するので、$x$ が大きいほど細かく振動します（図2）。

    1回の振動のあいだに $1 \/ (a^2 + k^2)$ がほとんど変わらなければ、となり合う正の山と負の谷の面積は、ほぼ同じ大きさです。そのため、足し合わせると、ほとんど打ち消し合います。$x = 0$ では $cos$ がいつも1で打ち消し合いがなく、積分はいちばん大きい $pi \/ (2 a)$ です。
    #kotae[$J(x) = pi upright(e)^(-a |x|) \/ (2 a)$。$x$ が大きいほど $cos k x$ が細かく振動し、正の部分と負の部分が打ち消し合うから。]

    #zu([2], fig-k05b, [$cos k x \/ (a^2 + k^2)$ のグラフ。$x = 1 \/ a$（橙）では、はじめの広い山の面積が、続く浅い谷の面積よりずっと大きい。$x = 8 \/ a$（青）では、山と谷が交互に並んで打ち消し合う。])
  ]
  #verify(
    limit: [(3) で $x = 0$ とすると、$J(0) = integral_0^infinity dif k \/ (a^2 + k^2)$ です。これは原始関数がわかる積分で、$(1 \/ a) arctan(k \/ a)$ の両端の差から $pi \/ (2 a)$ です。(3) の式に $x = 0$ を入れた値と一致します。],
    other: [(2) を、逆変換を使わずに (1) だけから出すこともできます。積を和に直すと、$sin k a cos k x = (1 \/ 2) [sin k(a + x) + sin k(a - x)]$ です。$integral_(-infinity)^infinity (sin l k) \/ k dif k$ は、$l > 0$ で $pi$、$l = 0$ で0、$l < 0$ で $-pi$ なので、$0 < x < a$ では $(pi + pi) \/ 2 = pi$、$x = a$ では $(pi + 0) \/ 2 = pi \/ 2$、$x > a$ では $(pi - pi) \/ 2 = 0$ となり、一致します。],
  )
  #pitfall[
    #slip([$(sin k a) \/ k$ の積分には $a$ が入っているので、(1) の答えは $pi a$ か $pi \/ a$ になると考える], [$u = k a$ と置換すると、$dif k$ から出る $1 \/ a$ と、分母の $1 \/ k$ から出る $a$ が打ち消し合います。], [四角い山の $x = 0$ での値は、幅によらず1です。積分の値も、$a$ によらないはずです。])
    #slip([(3) で、$-infinity$ から $infinity$ までの積分と、$0$ からの積分を取りちがえる], [求める $J(x)$ は、$k > 0$ の半分だけの積分です。], [答えが2倍の $pi upright(e)^(-a |x|) \/ a$ になり、$x = 0$ で、$arctan$ から求めた $pi \/ (2 a)$ と合いません。])
  ]
  #further[(1) の積分は、図形でも覚えられます。$(sin u) \/ u$ のグラフのまん中の山は、高さが1で、$u = plus.minus pi$ で0になります。頂点と、この2点を結んだ三角形の面積は $pi$ で、$-infinity$ から $infinity$ までの積分とちょうど同じです。複素数の道に沿って積分する、別の求め方もあります（第25巻第11節「留数で解く実積分」）。]
]
