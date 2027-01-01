#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：インパルス応答（縦軸は m をかけたもの。単位 s）。A・B は ω1 = 6、C は ω1 = 3、D は (e^{−t} − e^{−4t})/3
#let k10-panel(curves, labs) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 5.6)
  xy-axes(x0: 0, x1: 4, y0: -0.2, y1: 0.3, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$（s）], yl: [$m x$], pad: 0.3)
  for t in (1, 2, 3, 4) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((t * sx, -0.21 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
    line((t * sx, -0.2 * sy), (t * sx, 0), stroke: (paint: c.line, thickness: 0.3pt, dash: "dotted"))
  }
  for y in (-0.2, 0.2) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  for (f, col, d) in curves { fplot(f, 0, 4, sx: sx, sy: sy, n: 220, stroke: (paint: col, thickness: 1.3pt, dash: d)) }
  for (t, y, col, body) in labs { content((t * sx, y * sy), anchor: "west", lab(fill: col, body)) }
})
#let fig-k10b = grid(columns: 2, column-gutter: 7mm, row-gutter: 4pt, align: center + horizon,
  k10-panel(
    ((t => calc.exp(-0.5 * t) * calc.sin(6 * t * 1rad) / 6, c.blue, "solid"), (t => calc.exp(-2 * t) * calc.sin(6 * t * 1rad) / 6, c.orange, "dashed")),
    ((0.42, 0.155, c.blue, [A（実線）]), (0.42, -0.165, c.orange, [B（破線）]))),
  k10-panel(
    ((t => calc.exp(-0.5 * t) * calc.sin(3 * t * 1rad) / 3, c.green, "solid"), (t => (calc.exp(-t) - calc.exp(-4 * t)) / 3, c.purple, "dashed")),
    ((0.72, 0.265, c.green, [C（実線）]), (1.12, 0.145, c.purple, [D（破線）]))),
  text(size: 8.5pt)[(a) A と B], text(size: 8.5pt)[(b) C と D],
)

#solution([10], level: "kihon", title: [極の地図から、揺れ方を読む], aim: [極の実部と虚部を、揺れる速さと減る速さに読みかえ、逆に、動きから極の位置を決めること。], fuda: "25-12", back: [第12節の減衰振動子の応答関数と、その極])[
  #plan[$ee^(-ii omega t)$ に極の位置を入れると、実部は揺れを、虚部は減り方を決めます。だから、地図の横の位置が「揺れる速さ」、下への深さが「減る速さ」です。$gamma$ と $omega_0$ は、極を求める2次方程式の、解と係数の関係から出します。]
  #solve[
    #strong[(1)]　極を $Omega - ii kappa$（$Omega$ は実数、$kappa > 0$）とすると
    $ ee^(-ii (Omega - ii kappa) t) = ee^(-ii Omega t) ee^(-kappa t) $
    です。角振動数 $abs(Omega)$ で揺れ、振れ幅は $ee^(-kappa t)$ で小さくなります。振れ幅が $1 \/ ee$ になる時間は $1 \/ kappa$ です。そのあいだに揺れる回数は、角の増え方 $abs(Omega) \/ kappa$ を1回分の $2 pi$ で割ったものです。
    #align(center, table(columns: 4, align: center, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [], [揺れる角振動数], [$1 \/ ee$ になる時間], [揺れる回数],
      [A], [$6 space "s"^(-1)$], [$1 \/ 0.5 = 2$~s], [$12 \/ (2 pi) = 6 \/ pi approx 1.9$],
      [B], [$6 space "s"^(-1)$], [$1 \/ 2 = 0.5$~s], [$3 \/ (2 pi) approx 0.48$],
      [C], [$3 space "s"^(-1)$], [$1 \/ 0.5 = 2$~s], [$6 \/ (2 pi) = 3 \/ pi approx 0.95$],
    ))
    #kotae[A：$6 space "s"^(-1)$、2 s、約1.9回。B：$6 space "s"^(-1)$、0.5 s、約0.48回。C：$3 space "s"^(-1)$、2 s、約0.95回。]

    #strong[(2)]　A、B、C は、位置0から動き始めるので、$ee^(-kappa t) sin abs(Omega) t$ に比例する減衰振動です。はじめの速さが同じなら、ゆっくり揺れるものほど遠くまで行くので、C の振れ幅は A より大きくなります。A と B は揺れる速さが同じで、B のほうが4倍速く弱まり、1回揺れるあいだに、振れ幅がおよそ8分の1になります（図2）。

    D の極は、どちらも虚軸の上にあり、実部が0です。だから揺れません。変位は $ee^(-t)$ と $ee^(-4 t)$ の組み合わせで、$t = 0$ で0になるので、$ee^(-t) - ee^(-4 t)$ に比例します。$t > 0$ ではいつも正で、1度ふくらんでから、0をまたがずに戻ります。速く消える $ee^(-4 t)$ がなくなったあとは、実軸に近いほうの極 $-ii$ が決める $ee^(-t)$ で、ゆっくり戻ります。
    #kotae[グラフは図2。D は極の実部が0なので、揺れずに、1度ふくらんで0へ戻る。]

    #zu([2], fig-k10b, [4つのインパルス応答。縦軸は、大きさ1のインパルスへの変位 $x$ に質量 $m$ をかけたもの（単位は s）。はじめの傾きは、どれも同じ。])

    #strong[(3)]　極は $chi$ の分母が0になる点なので、$omega_0^2 - omega^2 - ii gamma omega = 0$、つまり
    $ omega^2 + ii gamma omega - omega_0^2 = 0 $
    の解です。左辺は $(omega - a)(omega - b) = omega^2 - (a + b) omega + a b$ とも書けるので、係数を比べて $a + b = -ii gamma$、$a b = -omega_0^2$ です。

    A では、和は $-ii$ なので $gamma = 1 space "s"^(-1)$ です。積は
    $ (6 - 0.5 ii)(-6 - 0.5 ii) = -(6 - 0.5 ii)(6 + 0.5 ii) = -(6^2 + 0.5^2) = -36.25 $
    なので、$omega_0 = sqrt(36.25) approx 6.02 space "s"^(-1)$ です。B と C も同じ計算で、$gamma$ は虚部の大きさの2倍、$omega_0^2$ は実部の2乗と虚部の2乗の和です。D では、和は $-5 ii$、積は $(-ii)(-4 ii) = 4 ii^2 = -4$ です。
    #align(center, table(columns: 5, align: center, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [], [A], [B], [C], [D],
      [$gamma$（1/s）], [1], [4], [1], [5],
      [$omega_0^2$（1/s#super[2]）], [36.25], [40], [9.25], [4],
      [$omega_0$（1/s）], [6.02], [6.32], [3.04], [2],
    ))
    A、B、C では、$omega_0^2$ が原点から極までの距離の2乗なので、$omega_0$ は距離そのものです。D の極までの距離は1と4で、どちらも2ではありません。D で成り立つのは、2つの距離の積が $omega_0^2$ になることです。
    #kotae[$gamma$ は A 1、B 4、C 1、D 5、$omega_0$ は A 6.02、B 6.32、C 3.04、D 2（単位はどれも 1/s）。\ $omega_0$ が原点から極までの距離に等しいのは、A、B、C。]

    #strong[(4)]　1秒に2回揺れるので、角振動数は $2 pi times 2 = 4 pi approx 12.6 space "s"^(-1)$ です。3秒で $1 \/ ee$ になるので、虚部の大きさは $1 \/ 3 approx 0.33 space "s"^(-1)$ です。減衰振動子の極は、虚軸について左右対称に2つ並びます。
    #kotae[$plus.minus 4 pi - ii \/ 3$（およそ $plus.minus 12.6 - 0.33 ii$、単位は 1/s）。A の虚部の大きさ0.5より小さいので、こちらのほうが実軸に近い。]
  ]
  #verify(
    limit: [$gamma -> 0$ では、$a + b -> 0$、$a b = -omega_0^2$ なので、極は実軸の上の $plus.minus omega_0$ に近づきます。$1 \/ ee$ になる時間は限りなく長くなり、減衰のない振動に戻ります。],
    number: [(3) の $gamma$ と $omega_0$ から極を求め直します。A では $omega^2 + ii omega - 36.25 = 0$ で、解は $-0.5 ii plus.minus sqrt(36.25 - 0.25) = plus.minus 6 - 0.5 ii$ です。D では $omega^2 + 5 ii omega - 4 = 0$ で、$omega = -ii$ を入れると $-1 + 5 - 4 = 0$ です。どちらも、はじめの位置に戻ります。],
  )
  #pitfall[
    #slip([$gamma$ を、極の虚部の大きさそのものとする], [2つの極の和が $-ii gamma$ なので、1つ分は $gamma \/ 2$ です。振れ幅は $ee^(-gamma t \/ 2)$ で減ります。], [A で $gamma = 0.5$ とすると、$omega^2 + 0.5 ii omega - 36.25 = 0$ の解の虚部は $-0.25$ になり、地図と合いません。])
    #slip([$omega_0$ を、極の実部とする], [実部は、減衰があるときに実際に揺れる角振動数で、$omega_0$ より小さくなります。], [A では6.02と6で、違いに気づきにくいところです。B では6.32と6、D では2と0で、違いがはっきりします。])
  ]
  #further[D と同じ $omega_0 = 2 space "s"^(-1)$ のまま減衰を $gamma = 4 space "s"^(-1)$ に弱めると、2つの極は $-2 ii$ で重なります。遅いほうの極 $-ii$ が実軸から遠ざかるので、かえって速く落ち着きます。]
]
