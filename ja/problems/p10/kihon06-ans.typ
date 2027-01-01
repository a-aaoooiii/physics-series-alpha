#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上から、もとの場合（d = 3w）、d だけ2倍、w だけ半分。横軸は、もとの w で測った kw。縦軸は f̃/w
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.45, 0.62)
  let PI = calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  let sinc4(k, w) = if k < 0.0001 { 2 * w } else { 4 * calc.sin(k * w / 2) / k }
  let panel(y0, w, d, name, col, yt) = {
    line((-0.15, y0), (2 * PI * sx + 0.45, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - 1.75 * sy), (0, y0 + 2.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    let env = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
    curve(k => (k * sx, y0 + sinc4(k, w) * sy), 0, 2 * PI, n: 90, stroke: env)
    curve(k => (k * sx, y0 - sinc4(k, w) * sy), 0, 2 * PI, n: 90, stroke: env)
    curve(k => (k * sx, y0 + sinc4(k, w) * calc.cos(k * d / 2) * sy), 0, 2 * PI, n: 260, stroke: (paint: col, thickness: 1.4pt))
    content((2 * PI * sx + 0.35, y0 + 1.95 * sy), anchor: "east", lab(size: 8.5pt, fill: col, name))
    for (v, t) in yt {
      line((-0.06, y0 + v * sy), (0.06, y0 + v * sy), stroke: st)
      content((-0.12, y0 + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
    }
  }
  panel(0, 1, 3, [$d = 3 w$（もとの場合）], c.blue, ((2, [$2 w$]),))
  panel(-2.95, 1, 6, [$d$ だけ2倍], c.green, ((2, [$2 w$]),))
  panel(-5.9, 0.5, 3, [$w$ だけ半分], c.orange, ((2, [$2 w$]), (1, [$w$])))
  // もとの場合の、0になる点と、値を入れる点
  for (m, t) in ((1, [$pi \/ 3$]), (3, [$pi$]), (5, [$5 pi \/ 3$]), (6, [$2 pi$])) {
    circle((m * PI / 3 * sx, 0), radius: 0.055, fill: c.red, stroke: none)
    let (dx, dy, an) = if m == 1 { (0.05, 0.08, "south-west") } else if m == 5 { (0, -0.3, "north") } else { (0.06, -0.1, "north-west") }
    content((m * PI / 3 * sx + dx, dy), anchor: an, lab(size: 8pt, fill: c.red, t))
  }
  circle((2 * PI / 3 * sx, -1.654 * sy), radius: 0.055, fill: c.blue, stroke: none)
  content((2 * PI / 3 * sx, -1.654 * sy + 0.3), anchor: "south", lab(size: 8pt, fill: c.blue)[$-1.65 w$])
  circle((4 * PI / 3 * sx, 0.827 * sy), radius: 0.055, fill: c.blue, stroke: none)
  content((4 * PI / 3 * sx - 0.12, 0.827 * sy - 0.17), anchor: "north", lab(size: 8pt, fill: c.blue)[$0.83 w$])
  content((2 * PI * sx + 0.5, -5.9), anchor: "west", lab(size: 8pt, fill: c.sub)[$k w$])
  content((2 * PI * sx + 0.5, -2.95), anchor: "west", lab(size: 8pt, fill: c.sub)[$k w$])
  content((2 * PI * sx + 0.5, 0.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k w$])
  content((0, 2.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$tilde(f)$])
})

#solution([6], level: "kihon", title: [2つ並んだ山の変換], aim: [平行移動の性質を使って、山が2つある関数の変換を積分せずに書くこと。2つの長さ $d$ と $w$ が、変換のグラフのどこに現れるかを読み分けること。], fuda: "10-5, 10-6", back: [第5節の四角い山の変換、第6節の平行移動の性質])[
  #plan[$f$ は、原点の山を右と左へ $d \/ 2$ ずつずらしたものの和です。平行移動の性質で、それぞれの変換はすぐに書けて、足すと $cos$ が出ます。グラフは、「ゆっくり変わる $4 sin(k w \/ 2) \/ k$」を外側のふくらみ、「速く振動する $cos(k d \/ 2)$」を細かい縞とみて、かけ算で描きます。]
  #solve[
    #strong[(1)]　原点の山の変換を $R = 2 sin(k w \/ 2) \/ k$ と書きます。右へ $d \/ 2$ ずらした山の変換は $upright(e)^(-ii k d \/ 2) R$ です。左へずらした山は $x_0 = -d \/ 2$ とすればよいので、$upright(e)^(ii k d \/ 2) R$ です。変換は足し算をそのまま通すので
    $ tilde(f)(k) = (upright(e)^(-ii k d \/ 2) + upright(e)^(ii k d \/ 2)) R = 2 cos (k d) / 2 dot (2 sin (k w \/ 2)) / k = (4 sin (k w \/ 2)) / k cos (k d) / 2 $
    です。$k -> 0$ では、$sin(k w \/ 2) \/ (k w \/ 2) -> 1$ から $4 sin(k w \/ 2) \/ k -> 2 w$ で、$cos$ は1に近づきます。だから $tilde(f)(k) -> 2 w$ です。これは、2つの山の面積の和です。
    #kotae[ずらした2つの山の変換の和から、$tilde(f)(k) = (4 sin(k w \/ 2) \/ k) cos(k d \/ 2)$。$k -> 0$ で $2 w$。]

    #strong[(2)]　$d = 3 w$ なので、$cos(k d \/ 2) = cos(3 k w \/ 2)$ です。0になるのは、2つの因子のどちらかが0のときです。
    - $cos(3 k w \/ 2) = 0$ となるのは、中身が $pi \/ 2$、$3 pi \/ 2$、$5 pi \/ 2$ のとき、つまり $k w = pi \/ 3, pi, 5 pi \/ 3$ のときです。
    - $sin(k w \/ 2) = 0$ となるのは、中身が $pi$ のとき、つまり $k w = 2 pi$ のときです。
    $k w = 2 pi \/ 3$ では、$cos pi = -1$、$sin(pi \/ 3) = sqrt(3) \/ 2$ です。$k = 2 pi \/ (3 w)$ を入れると
    $ tilde(f) = -4 times sqrt(3) / 2 times (3 w) / (2 pi) = -(3 sqrt(3)) / pi w approx -1.65 w $
    です。$k w = 4 pi \/ 3$ では、$cos 2 pi = 1$、$sin(2 pi \/ 3) = sqrt(3) \/ 2$ で、$k$ が2倍なので、大きさは半分の約 $0.83 w$、符号は正です。

    $k = 0$ の $2 w$ から始めて、0になる点をこえるたびに符号を変えながら、これらの点を通る曲線を描きます（図2の上）。
    #kotae[0になるのは $k w = pi \/ 3, pi, 5 pi \/ 3, 2 pi$。\ $k w = 2 pi \/ 3$ で約 $-1.65 w$、$k w = 4 pi \/ 3$ で約 $0.83 w$。グラフは図2の上。]

    #zu([2], fig-k06a, [$tilde(f)(k)$ のグラフ。上：$d = 3 w$。赤の点で0になる。中：$d$ だけを2倍にした場合。下：$w$ だけを半分にした場合。灰色の破線は $plus.minus 4 sin(k w \/ 2) \/ k$（全体のふくらみ）。横軸と縦軸は、3つとも、もとの $w$ を使って測っている。])

    #strong[(3)]　$cos(k d \/ 2)$ は、$k$ が $2 pi \/ d$ だけ進むごとに0になります。だから、細かい縞の間隔は $d$ で決まり、$d$ を2倍にすると間隔は半分になります。$4 sin(k w \/ 2) \/ k$ には $d$ が入っていないので、全体のふくらみは変わりません（図2の中）。

    $4 sin(k w \/ 2) \/ k$ は、$k = 0$ のまわりの大きなふくらみで、$k = 2 pi \/ w$ で初めて0になります。だから、ふくらみの幅は $w$ で決まります。$w$ を半分にすると、ふくらみの幅は2倍に広がり、$k = 0$ での高さ $2 w$ は半分になります。0になる縞の位置は、$d$ が同じなので変わりません（図2の下）。

    どちらも、$x$ で長いものほど、$k$ では細かいところに現れています。離れた2つの山の間隔は細かい縞に、山1つの幅は大きなふくらみに対応します。
    #kotae[$d$ を2倍：縞の間隔 $2 pi \/ d$ が半分になり、ふくらみは同じ。$w$ を半分：ふくらみの幅が2倍、高さが半分になり、縞の位置は同じ。\ 縞の間隔は $d$ で、ふくらみの幅は $w$ で決まる。]

    #strong[(4)]　左の山の変換に $-1$ をかけて足します。
    $ (upright(e)^(-ii k d \/ 2) - upright(e)^(ii k d \/ 2)) R = -2 ii sin (k d) / 2 dot (2 sin (k w \/ 2)) / k = -(4 ii sin (k w \/ 2) sin (k d \/ 2)) / k $
    $k = 0$ での変換の値は、$upright(e)^0 = 1$ なので、関数のグラフの面積です。右の山の面積 $w$ と、裏返した左の山の面積 $-w$ が打ち消し合うので、0になります。
    #kotae[$-4 ii sin(k w \/ 2) sin(k d \/ 2) \/ k$。$k = 0$ の値は面積で、$w - w = 0$ だから。]
  ]
  #verify(
    limit: [$d$ を $w$ まで近づけると、2つの山がくっついて、幅 $2 w$ の1つの山になります。(1) の式で $d = w$ とすると、$4 sin(k w \/ 2) cos(k w \/ 2) \/ k = 2 sin(k w) \/ k$ です。これは、幅 $2 w$（$|x| < w$ で1）の四角い山の変換です。],
    other: [もとの $f$ は実数の偶関数なので、変換は実数の偶関数のはずで、(1) の式はそうなっています。(4) の関数は実数の奇関数なので、変換は純虚数で $k$ の奇関数のはずです。$sin$ が2つと $1 \/ k$ の積は奇関数なので、合っています。],
  )
  #pitfall[
    #slip([ずらしても変換の大きさは変わらないので、2つの山の変換は、山1つの2倍だと考える], [大きさは同じでも、位相 $upright(e)^(minus.plus ii k d \/ 2)$ が違います。複素数の足し算では、位相がずれると打ち消し合います。], [$4 sin(k w \/ 2) \/ k$ だけでは、$k w = pi$ で $4 w \/ pi$ となり、0になりません。上の極限の確かめでも、$d = w$ で幅 $2 w$ の山の変換と合いません。])
    #slip([$d$ を大きくすると、縞の間隔も広がると考える], [$cos(k d \/ 2)$ の中身が同じだけ進むのに必要な $k$ は、$d$ に反比例します。], [0になる最初の点は $k = pi \/ d$ です。$d$ を大きくすると、$k = 0$ に近づきます。])
  ]
  #further[細いすき間を2つあけた板に光を当てると、離れたスクリーンに明暗の縞ができます。縞の明るさは、この問題の $|tilde(f)(k)|^2$ の形になります。すき間の間隔が細かい縞を、すき間の幅が全体の明るさのふくらみを決めます（第24巻第5節「回折」）。]
]
