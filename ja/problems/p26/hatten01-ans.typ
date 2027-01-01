#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：高さ a/2 の線の、平均（青の実線）と左右の差（橙の破線）を、最後の値で割ったもの。級数を40項（奇数 m = 1, 3, …, 79）まで足した
#let odd-sum(s, f) = {
  let tot = 0.0
  for j in range(40) {
    let m = 2 * j + 1
    let sg = if calc.even(j) { 1 } else { -1 }
    tot += sg * f(m, s)
  }
  tot
}
#let rmean(s) = 1 - 4 / calc.pi * odd-sum(s, (m, s) => calc.exp(-m * m * s) / m)
#let rdiff(s) = 1 - 4 * calc.cosh(calc.pi / 2) / calc.pi * odd-sum(s, (m, s) => m / (1 + m * m) * calc.exp(-(1 + m * m) * s))
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 2.7
  let dot = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  xy-axes(x0: 0, x1: 6, y0: 0, y1: 1.05, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6), yt: (0.5, 1), xl: [$t \/ tau$], yl: [最後の値との比])
  line((0, sy), (6 * sx, sy), stroke: dot)
  line((2.54 * sx, 0), (2.54 * sx, 0.99 * sy), stroke: dot)
  line((4.84 * sx, 0), (4.84 * sx, 0.99 * sy), stroke: dot)
  fplot(rmean, 0.02, 6, sx: sx, sy: sy, n: 150, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(rdiff, 0.02, 6, sx: sx, sy: sy, n: 150, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  circle((2.54 * sx, 0.99 * sy), radius: 0.06, fill: c.orange, stroke: none)
  circle((4.84 * sx, 0.99 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((1.62 * sx, 0.66 * sy), anchor: "west", lab(fill: c.blue)[平均])
  content((1.75 * sx, sy + 0.08), anchor: "south", lab(fill: c.orange)[左右の差])
  content((2.54 * sx + 0.08, 0.18 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$2.5$])
  content((4.84 * sx + 0.08, 0.18 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$4.8$])
})

#solution([1], level: "hatten", title: [急に熱した板が落ち着くまで], aim: [時刻によらない解を引いて0の条件に直し、2つの向きの形の積に分けること。消える速さが2つの向きの和になることから、どの模様が先に落ち着くかを読むこと。], fuda: "26-1, 26-2, 26-4", back: [第2節の、断熱した端の $cos$ の形と、時刻によらない解を引く方法、第4節の長方形のラプラス方程式、第1節のノイマン条件])[
  #plan[
    上の辺の温度を、断熱した左右の辺に合う形（$x$ の向きの $cos$）に分けると、定数と $cos(pi x \/ a)$ の2つだけになります。時刻によらない温度は、この2つについて別々に解けます。

    落ち着くまでの温度は、棒のときと同じように $u$ と $u_upright(s)$ の差を考えます。差は、上下の辺で0、左右の辺で断熱なので、$cos$ と $sin$ の積の形に分かれ、それぞれが自分の速さで消えます。(3) は、いちばんゆっくり消える項だけを残して見積もります。
  ]
  #solve[
    #strong[(1)]　左右の辺は断熱なので、$x$ の向きの傾き $partial u \/ partial x$ が $x = 0$ と $x = a$ で0です。この条件に合う $x$ の形は、定数と $cos(n pi x \/ a)$（$n = 1, 2, dots$）です。上の辺の温度を、$cos^2 alpha = (1 + cos 2 alpha) \/ 2$ を使って、この形に直します。
    $ U_0 cos^2 (pi x) / (2 a) = U_0 / 2 + U_0 / 2 cos (pi x) / a $

    時刻によらない温度はラプラス方程式を満たします。方程式も条件も足し算でつながるので、右辺の2つの項を別々に解いて足します。

    #strong[定数の項]では、温度は $x$ によりません。$dif^2 Y \/ upright(d) y^2 = 0$ なので $Y$ は $y$ の1次式で、$y = 0$ で0、$y = a$ で $U_0 \/ 2$ になるのは $(U_0 \/ 2)(y \/ a)$ です。

    #strong[$cos(pi x \/ a)$ の項]では、$u = cos(pi x \/ a) Y(y)$ とおくと、$dif^2 Y \/ upright(d) y^2 = (pi \/ a)^2 Y$ です。$y = 0$ で0になる解は $sinh(pi y \/ a)$ の定数倍で、$y = a$ で $U_0 \/ 2$ になるように定数を決めます。2つを足すと、答えは次のとおりです。
    $ u_upright(s) (x, y) = U_0 / 2 (y / a + cos (pi x) / a (sinh(pi y \/ a)) / (sinh pi)) $

    #kotae[$u_upright(s) = (U_0 \/ 2) [y \/ a + cos(pi x \/ a) sinh(pi y \/ a) \/ sinh pi]$。]

    #strong[(2)]　#strong[差をとって、上下の辺を0にする]　$w = u - u_upright(s)$ とおきます。$u$ も $u_upright(s)$ も拡散方程式を満たすので（$u_upright(s)$ では両辺とも0です）、$w$ も満たします。上下の辺では $u$ と $u_upright(s)$ の値が同じなので $w = 0$、左右の辺ではどちらも断熱なので $partial w \/ partial x = 0$ です。はじめの $u$ は0なので、$t = 0$ では $w = -u_upright(s)$ です。

    #strong[積の形の解]　$w = X(x) Y(y) g(t)$ を拡散方程式に入れ、$D X Y g$ で割ります（「′」は、それぞれの変数での微分です）。
    $ (g'(t)) / (D g(t)) = (X''(x)) / (X(x)) + (Y''(y)) / (Y(y)) $
    3つの項は、それぞれ別の変数だけの関数なので、どれも定数です。左右の断熱から $X = cos(n pi x \/ a)$（$n = 0, 1, 2, dots$）、上下の0から $Y = sin(m pi y \/ a)$（$m = 1, 2, dots$）となり、右辺は $-(n^2 + m^2) pi^2 \/ a^2$ です。$tau = a^2 \/ (pi^2 D)$ とおくと、積の形の解は次のようになります。
    $ cos (n pi x) / a sin (m pi y) / a ee^(-(n^2 + m^2) t \/ tau) $
    消える速さは、$x$ の向きの分 $n^2$ と、$y$ の向きの分 $m^2$ の足し算です。

    #strong[はじめの条件に合わせる]　$-u_upright(s)$ の $x$ の形は、$n = 0$（定数）と $n = 1$ だけです。あとは、$y \/ a$ と $sinh(pi y \/ a) \/ sinh pi$ を、$0 < y < a$ で $sin(m pi y \/ a)$ の和に直せばよいことになります。$eta = y \/ a$ とおいて、係数を求めます。

    $y \/ a$ の係数は、部分積分で次のようになります（$sin m pi = 0$ なので、残りの積分は0です）。
    $ 2 integral_0^1 eta sin m pi eta dif eta = 2 [-(eta cos m pi eta) / (m pi)]_0^1 + 2 / (m pi) integral_0^1 cos m pi eta dif eta = 2 / pi dot (-1)^(m + 1) / m $

    $sinh$ のほうは、$I = integral_0^1 sinh pi eta sin m pi eta dif eta$ を2回部分積分して、$I$ 自身の式を作ります。1回目は $sin$ を積分する側に、2回目は $cos$ を積分する側にとります。
    $ I &= [-(cos m pi eta) / (m pi) sinh pi eta]_0^1 + 1 / m integral_0^1 cosh pi eta cos m pi eta dif eta \
      &= ((-1)^(m + 1) sinh pi) / (m pi) + 1 / m ([(sin m pi eta) / (m pi) cosh pi eta]_0^1 - 1 / m I) $
    かっこの中の端の項は、$eta = 0$ でも1でも $sin m pi eta = 0$ なので0です。右辺の $-I \/ m^2$ を左辺に移して、$I$ について解きます。
    $ I (1 + 1 / m^2) = ((-1)^(m + 1) sinh pi) / (m pi) quad "より" quad I = (sinh pi) / pi dot ((-1)^(m + 1) m) / (1 + m^2) $
    これを $sinh pi$ で割って2倍すると、$sinh(pi y \/ a) \/ sinh pi$ の係数になります。
    $ 2 / (sinh pi) I = 2 / pi dot ((-1)^(m + 1) m) / (1 + m^2) $

    #strong[まとめる]　$w$ のはじめの値は $-u_upright(s)$ で、$u_upright(s)$ には $U_0 \/ 2$ がかかっています。各項に、その項の速さで小さくなる因子をかけて、$u = u_upright(s) + w$ とします。
    $ u = u_upright(s) - U_0 / pi sum_(m = 1)^infinity (-1)^(m + 1) sin (m pi y) / a [1 / m ee^(-m^2 t \/ tau) + m / (1 + m^2) cos (pi x) / a ee^(-(1 + m^2) t \/ tau)] $

    #kotae[$u = u_upright(s) - (U_0 \/ pi) sum_(m = 1)^infinity (-1)^(m + 1) sin(m pi y \/ a) [A_m + B_m cos(pi x \/ a)]$、$tau = a^2 \/ (pi^2 D)$。\ ここで $A_m = ee^(-m^2 t \/ tau) \/ m$、$B_m = m ee^(-(1 + m^2) t \/ tau) \/ (1 + m^2)$。]

    #strong[(3)]　$cos(pi x \/ a)$ は、左の端で1、右の端で $-1$ です。平均では $cos$ のつく項が打ち消し合い、左から右を引いた差では、$cos$ のつく項だけが2倍になって残ります。

    $y = a \/ 2$ では、$sin(m pi \/ 2)$ は、$m = 1, 3, 5, dots$ の順に $1, -1, 1, dots$ となり、偶数の $m$ では0です。奇数の $m$ では $(-1)^(m + 1) = 1$ です。

    $u_upright(s)$ の $sinh$ の比は、$sinh pi = 2 sinh(pi \/ 2) cosh(pi \/ 2)$ を使うと、$1 \/ (2 cosh(pi \/ 2))$ になります。これらを入れると、平均と差は次のとおりです。
    $ "平均" &= U_0 [1 / 4 - 1 / pi (ee^(-t \/ tau) - 1 / 3 ee^(-9 t \/ tau) + dots)] \
      "差" &= U_0 [1 / (2 cosh(pi \/ 2)) - 1 / pi (ee^(-2 t \/ tau) - 3 / 5 ee^(-10 t \/ tau) + dots)] $

    最後の値は、平均が $0.25 U_0$ です。差のほうは、$cosh(pi \/ 2) = (4.81 + 1 \/ 4.81) \/ 2 approx 2.51$ なので、約 $0.199 U_0$ です。

    残りが最後の値の1%になるころには、$ee^(-9 t \/ tau)$ や $ee^(-10 t \/ tau)$ の項はとても小さいので、かっこの中の最初の項だけを残します。平均と差について、順に次の式を解きます。
    $ 1 / pi ee^(-t \/ tau) = 0.01 times 1 / 4 quad &"より" quad ee^(t \/ tau) = 400 / pi approx 127, quad t approx 4.8 tau \
      1 / pi ee^(-2 t \/ tau) = 0.01 times 0.199 quad &"より" quad ee^(2 t \/ tau) = 100 / (0.199 pi) approx 160, quad t approx 2.5 tau $

    鉄の板の $tau$ を計算して、それぞれにかけます。
    $ tau = 0.30^2 / (9.87 times 2.0 times 10^(-5)) approx 456 "s", quad 4.84 tau approx 2.2 times 10^3 "s", quad 2.54 tau approx 1.2 times 10^3 "s" $
    平均は約37分、差は約19分で、99% に達します。図2は、2つの落ち着き方を比べたものです。

    #zu([2], fig2, [高さ $a \/ 2$ の線の、左右の端の温度の平均（青の実線）と差（橙の破線）。どちらも最後の値で割った。灰色の縦の点線は、最後の値の 99% になる時刻。])

    差のほうが先に落ち着く理由を、熱の流れで考えます。平均の温度は $x$ によらない部分なので、最後の値からのずれが消えるには、熱が上下の辺を通って出入りするしかありません。

    左右の差は $x$ の向きの凹凸です。上下の辺での出入りに加えて、板の中で左右のあいだを流れる熱によっても、ずれがならされます。正方形なので2つの道の速さは同じで、いちばん遅い項の指数は $1$ から $1 + 1 = 2$ になります。

    #kotae[最後の値の 99% になるのは、平均が $t approx 4.8 tau$（約37分）、差が $t approx 2.5 tau$（約19分）。差のほうが先に落ち着く。差のずれは、上下だけでなく左右に流れる熱でもならされるから。]
  ]
  #verify(
    unit: [$tau = a^2 \/ (pi^2 D)$ は m² ÷ (m²/s) $=$ s です。$t \/ tau$ も $y \/ a$ も単位がないので、$u$ の単位は $U_0$ と同じ ℃ です。],
    limit: [$t -> infinity$ では、和の項がすべて0になり、$u -> u_upright(s)$ です。$y = 0$ と $y = a$ では $sin(m pi y \/ a) = 0$ なので、どの時刻でも上下の辺の条件を満たしています。],
    number: [平均の式で $t -> 0$ とすると、$1 \/ 4 - (1 \/ pi)(1 - 1 \/ 3 + 1 \/ 5 - dots)$ です。かっこの中は $arctan 1 = pi \/ 4$ なので、合わせて0で、はじめの 0 ℃ に戻ります。],
  )
  #pitfall[
    #slip([(1) で、上の辺の定数の部分 $U_0 \/ 2$ を忘れ、$cos(pi x \/ a) sinh(pi y \/ a)$ の形だけにする], [断熱した辺に合う形には、$n = 0$ の定数も入ります。$n = 0$ の $y$ の形は、$sinh$ ではなく1次式です。], [上の辺の右端が $-U_0 \/ 2$ になります。問題の辺の温度はどこも 0 ℃ 以上なので、気づけます。])
    #slip([(2) で、$x$ の向きにも $sin(n pi x \/ a)$ を使う], [$sin$ は、左右の辺を 0 ℃ に保つときの形です。], [左の辺の温度が、いつまでも 0 ℃ になります。上の辺の左端は $U_0$ なので、合いません。])
    #slip([(2) で、$cos$ のつく項の速さを、$1 + m^2$ でなく $m^2$ とする], [$x$ の向きの2階微分も、拡散方程式の右辺に入っています。], [差が 99% になる時刻が $tau ln 160 approx 5.1 tau$ となり、平均より遅くなります。$t$ で微分した式と、$x$、$y$ で2回ずつ微分した式を比べると気づけます。])
  ]
  #further[
    上の辺の模様が $cos(n pi x \/ a)$ なら、いちばん遅い項の速さは $1 + n^2$ 倍です。細かい模様ほど、早く最後の形に落ち着きます。形の違う板でも、積の形の解のかわりに、その板に合う形を見つければ、同じ足し算で書けます（第27巻第8節「固有関数展開」）。
  ]
]
