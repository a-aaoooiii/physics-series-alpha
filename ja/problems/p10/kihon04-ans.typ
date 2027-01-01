#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上から q（値が飛ぶ）、T（角）、P（傾きまで連続）。−π/2 ≤ x ≤ 3π/2。縦の縮尺は3つとも同じ
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 0.8)
  let PI = calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  let a = -PI / 2
  let b = 3 * PI / 2
  let ys = (0, -2.45, -5.1)
  // 角・飛びの位置をそろえて見るための縦の線
  for k in (-PI / 2, PI / 2, 3 * PI / 2) {
    line((k * sx, 1.0), (k * sx, ys.at(2) - 1.05), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
  let ax(y0, H, name, col) = {
    line((a * sx - 0.25, y0), (b * sx + 0.45, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - H), (0, y0 + H + 0.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((b * sx + 0.5, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((a * sx - 0.4, y0), anchor: "east", lab(size: 9pt, fill: col, name))
  }
  let tick(y0, v, t, side) = {
    line((-0.06, y0 + v * sy), (0.06, y0 + v * sy), stroke: st)
    content((if side == "l" { -0.12 } else { 0.12 }, y0 + v * sy), anchor: if side == "l" { "east" } else { "west" }, lab(size: 8pt, fill: c.sub, t))
  }
  // q
  ax(ys.at(0), 0.85, [$q$], c.orange)
  let qs = (paint: c.orange, thickness: 1.5pt)
  line((a * sx, PI / 4 * sy), (PI / 2 * sx, PI / 4 * sy), stroke: qs)
  line((PI / 2 * sx, -PI / 4 * sy), (b * sx, -PI / 4 * sy), stroke: qs)
  line((PI / 2 * sx, PI / 4 * sy), (PI / 2 * sx, -PI / 4 * sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  content((-0.12, PI / 4 * sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$pi \/ 4$])
  // T
  let T(x) = if x <= PI / 2 { PI * x / 4 } else { PI * (PI - x) / 4 }
  ax(ys.at(1), 1.2, [$T$], c.green)
  line((a * sx, ys.at(1) + T(a) * sy), (PI / 2 * sx, ys.at(1) + T(PI / 2) * sy), (b * sx, ys.at(1) + T(b) * sy), stroke: (paint: c.green, thickness: 1.5pt))
  tick(ys.at(1), PI * PI / 8, [$pi^2 \/ 8$], "l")
  // P
  let P0(x) = PI / 8 * (PI * PI / 4 - x * x)
  let P(x) = if x <= PI / 2 { P0(x) } else { -P0(x - PI) }
  ax(ys.at(2), 1.0, [$P$], c.blue)
  curve(x => (x * sx, ys.at(2) + P(x) * sy), a, b, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  content((-0.12, ys.at(2) + PI * PI * PI / 32 * sy + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$pi^3 \/ 32$])
  for (k, t) in ((-PI / 2, [$-pi \/ 2$]), (0, [$0$]), (PI / 2, [$pi \/ 2$]), (PI, [$pi$]), (3 * PI / 2, [$3 pi \/ 2$])) {
    content((k * sx, ys.at(2) - 1.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#solution([4], level: "kihon", title: [四角い波の級数を、2回積分する], aim: [「微分すると係数に $n$ がかかる」性質を逆向きに使い、係数の積分をせずに、級数が表す形を求めること。形のなめらかさと、係数の小さくなり方を結びつけること。], fuda: "10-3, 10-4", back: [第3節の「微分すると係数に $ii k_n$ がかかる」性質、第4節のなめらかさと係数の小さくなり方])[
  #plan[$T$ の級数を項ごとに微分すると、$q$ の級数になります。そこで、傾きが $q$ の連続な関数 $F$ を先に作り、そのフーリエ級数が $T$ の級数と一致することを確かめます。傾きだけでは定数の分が決まらないので、級数のすべての項が0になる点（$T$ では $x = 0$、$P$ では $x = pi \/ 2$）で合わせます。]
  #solve[
    #strong[(1)]　傾きが $q$ の連続な関数を、$F(0) = 0$ となるように選びます。$|x| <= pi \/ 2$ では、傾きが $pi \/ 4$ なので、$F(x) = pi x \/ 4$ です。$pi \/ 2 <= x <= 3 pi \/ 2$ では、傾きが $-pi \/ 4$ で、$x = pi \/ 2$ での値 $pi^2 \/ 8$ につながるので
    $ F(x) = pi^2 / 8 - pi / 4 (x - pi / 2) = (pi (pi - x)) / 4 $
    です。$x = 3 pi \/ 2$ での値は $-pi^2 \/ 8$ で、$x = -pi \/ 2$ での値と同じです。だから、周期 $2 pi$ でくり返しても、値は飛びません。

    $F$ のフーリエ級数を $A_0 \/ 2 + sum (A_n cos n x + B_n sin n x)$ と書きます。項ごとに微分すると、$F'$ の級数は
    $ sum_(n = 1)^infinity (n B_n cos n x - n A_n sin n x) $
    です。これが $q$ の級数と同じなので、係数を比べます。$sin n x$ の項はないので、$A_n = 0$ です。奇数の $n$ では $n B_n = plus.minus 1 \/ n$（$n = 1$ から順に、$+$ と $-$ が交互）なので、$B_n = plus.minus 1 \/ n^2$ です。偶数の $n$ では $B_n = 0$ です。

    残る定数の項 $A_0 \/ 2$ は、微分では決まりません。$x = 0$ では $F(0) = 0$ で、$sin n x$ の項もすべて0なので、$A_0 \/ 2 = 0$ です。これで $F$ の級数は $T$ の級数と一致し、$T(x) = F(x)$ です。
    #kotae[$-pi \/ 2 <= x <= pi \/ 2$ で $T = pi x \/ 4$、$pi \/ 2 <= x <= 3 pi \/ 2$ で $T = pi (pi - x) \/ 4$。]

    #strong[(2)]　$P$ の級数を項ごとに微分すると、$-sin x + (sin 3 x) \/ 3^2 - dots.c$、つまり $-T$ の級数です。そこで、$G' = -T$ となる連続な関数 $G$ を作ります。$|x| <= pi \/ 2$ では $G' = -pi x \/ 4$ なので、$K$ を定数として
    $ G(x) = K - (pi x^2) / 8 $
    です。$T$ は、1周期の平均が0なので、$G$ も1周期で同じ値に戻り、値は飛びません。(1) と同じように係数を比べると、$G$ の級数は、定数の項を除いて $P$ の級数と一致します。$K$ は、定数の項が0になるように選びます。

    このとき、すべての $x$ で $G(x) = P(x)$ です。奇数の $n$ では $cos(n pi \/ 2) = 0$ なので、$P(pi \/ 2) = 0$ です。これから
    $ K - pi / 8 dot pi^2 / 4 = 0 quad "より" quad K = pi^3 / 32 $
    と決まります。
    #kotae[$-pi \/ 2 <= x <= pi \/ 2$ で $P = pi^3 \/ 32 - pi x^2 \/ 8 = (pi \/ 8)(pi^2 \/ 4 - x^2)$。]

    #strong[(3)]　$pi \/ 2 <= x <= 3 pi \/ 2$ の $P$ は、級数の性質から描けます。$P$ には奇数の $n$ の成分しかなく、奇数の $n$ では $cos n(x + pi) = -cos n x$ なので、$P(x + pi) = -P(x)$ です。$|x| <= pi \/ 2$ の山を右へ $pi$ ずらして、上下を逆にした形になります。グラフは図1です。

    $q$ は、$x = pi \/ 2$ と $3 pi \/ 2$ で値が飛び、係数は $1 \/ n$ で小さくなります。$T$ は連続ですが、同じ2つの点に角があり、係数は $1 \/ n^2$ です。$P$ は、傾き $-T$ が連続なので角もなく、係数は $1 \/ n^3$ です。

    積分を1回するごとに、飛びは角に、角はなめらかなつながりに変わります。級数の側では、そのたびに係数が $n$ で割られます。細かい成分（$n$ の大きい成分）ほど、大きく弱められます。
    #kotae[$q$ は値が飛び $1 \/ n$、$T$ は角があり $1 \/ n^2$、$P$ は傾きまで連続で $1 \/ n^3$。グラフは図1。]

    #zu([1], fig-k04a, [上から $q$、$T$、$P$。$q$ の値が飛ぶ点（灰色の縦の破線）で、$T$ には角があり、$P$ はなめらかにつながる。])

    #strong[(4)]　$x = 0$ では、$P$ の級数の $cos$ はすべて1なので、求める和は $P(0)$ です。(2) の式から $P(0) = pi^3 \/ 32$ で、$31.0 \/ 32 approx 0.969$ です。

    はじめの3項の和は $1 - 1 \/ 27 + 1 \/ 125 approx 0.971$ で、もう 0.002 しか違いません。係数が $1 \/ n^3$ で小さくなるので、4項目からあとは、$1 \/ 343$ 以下の数を、足したり引いたりするだけだからです。
    #kotae[$pi^3 \/ 32 approx 0.969$。はじめの3項の和は約 0.971 で、差は 0.002 ほど。]
  ]
  #verify(
    number: [$T$ の級数の $x = pi \/ 2$ での値は $1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c$ です。(1) の式では $T(pi \/ 2) = pi^2 \/ 8$ で、知られている和の値と一致します。],
    other: [$P$ の級数の値は、$x = pi$ で $-(1 - 1 \/ 3^3 + dots.c) = -P(0)$ です。図1のグラフでも、$x = pi$ の谷の深さは、$x = 0$ の山の高さと同じです。],
  )
  #pitfall[
    #slip([(2) で定数 $K$ を忘れて、$P = -pi x^2 \/ 8$ とする], [傾きが $-T$ の関数は、上下にずらしたものがいくつもあります。どれが級数と等しいかは、1点の値で決めます。], [$P(0) = 0$ になりますが、級数の $x = 0$ での値は $1 - 1 \/ 27 + dots.c$ で、1に近い正の数です。])
    #slip([$|x| <= pi \/ 2$ の式 $T = pi x \/ 4$ を、$x = pi$ でもそのまま使う], [$x = pi \/ 2$ をこえると、傾き $q$ の符号が変わります。], [$T(pi) = pi^2 \/ 4$ になりますが、級数では $sin n pi = 0$ なので、$T(pi) = 0$ です。])
  ]
  #further[(4) を、四角い波の級数の $x = 0$ での値 $1 - 1 \/ 3 + 1 \/ 5 - dots.c = pi \/ 4 approx 0.785$ と比べます。はじめの3項の和は約 0.867 で、まだ1割も違います。同じ3項でも、$P$ では差が $0.2%$ ほどです。とがったところのない形は、少ない成分でよく表せます。]
]
