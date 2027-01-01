#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) x = 30 のときの e^{ix cos φ} の実部。φ = 0 と π のまわりだけ、ゆっくり変わる。(b) 残る向き：円の上の弧と、球面の上のふた
#let xx0 = 30.0
#let dl = calc.sqrt(2 / xx0) // 1 − cos δ ≈ δ²/2 = 1/x の δ
#let fig-phase = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hp = calc.pi
  let sx = 1.12
  let sy = 0.85
  let q0 = -hp / 2
  let X(t) = (t - q0) * sx
  for m in (0, hp) { rect((X(m - dl), -1.15 * sy), (X(m + dl), 1.15 * sy), fill: c.orange-l, stroke: none) }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(1.5 * hp) + 0.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15 * sy), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (k, tx) in ((1, [$1$]), (-1, [$-1$])) { line((-0.05, k * sy), (0.05, k * sy), stroke: st); content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx)) }
  for (k, tx) in ((-0.5, [$-pi \/ 2$]), (0, [$0$]), (0.5, [$pi \/ 2$]), (1, [$pi$]), (1.5, [$3 pi \/ 2$])) {
    content((X(k * hp), -1.55 * sy), anchor: "base", lab(size: 8pt, fill: c.sub, tx))
  }
  content((X(1.5 * hp) + 0.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi$])
  curve(t => (X(t), sy * calc.cos(xx0 * calc.cos(t))), q0, 1.5 * hp, n: 700, stroke: 0.9pt + c.blue)
})
#let fig-dirs = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let pt(o, a) = (o + R * calc.cos(a), R * calc.sin(a))
  // 平面：円の上の弧
  circle((0, 0), radius: R, stroke: 0.7pt + c.sub)
  for m in (0, calc.pi) { line(..range(0, 21).map(i => pt(0, m - dl + 2 * dl * i / 20)), stroke: 3pt + c.orange) }
  arr((0, 0), (R + 0.45, 0), color: c.blue, w: 0.9pt, s: 0.45)
  content((R + 0.42, 0.07), anchor: "south", lab(size: 8pt, fill: c.blue)[$bold(r)$])
  content((0, -R - 0.12), anchor: "north", lab(size: 8pt)[平面：弧の長さ])
  // 空間：球面の上のふた
  let o = 3.3
  circle((o, 0), radius: R, stroke: 0.7pt + c.sub)
  for (m, sg) in ((0, 1), (calc.pi, -1)) {
    let edge = range(0, 21).map(i => pt(o, m - dl + 2 * dl * i / 20))
    let ell = range(0, 41).map(i => { let a = i / 40 * 2 * calc.pi; (o + sg * R * calc.cos(dl) + 0.10 * calc.cos(a), R * calc.sin(dl) * calc.sin(a)) })
    line(..edge, close: true, fill: c.orange-l, stroke: 1pt + c.orange)
    line(..ell, close: true, fill: c.orange-l, stroke: 1pt + c.orange)
  }
  arr((o, 0), (o + R + 0.45, 0), color: c.blue, w: 0.9pt, s: 0.45)
  content((o + R + 0.42, 0.07), anchor: "south", lab(size: 8pt, fill: c.blue)[$bold(r)$])
  content((o, -R - 0.12), anchor: "north", lab(size: 8pt)[空間：ふたの面積])
})
#let fig-wave = grid(columns: (auto, auto), column-gutter: 16pt, row-gutter: 5pt, align: center + bottom,
  fig-phase, fig-dirs, lab(size: 8pt)[(a) $x = 30$ での $ee^(ii x cos phi)$ の実部], lab(size: 8pt)[(b) 打ち消し合わずに残る向き])

#solution([4], level: "hyojun", title: [あらゆる向きから来る波を重ねると], aim: [平面波の重ね合わせと、ベッセル関数・球ベッセル関数を結びつけること。遠くでの小さくなり方を、位相のそろう向きの割合として見積もること。], fuda: "27-3, 27-7, 11-10", back: [第3節のベッセル関数の級数と球ベッセル関数、第7節の向きの積分、第11巻第10節の平面波と波数ベクトル])[
  #plan[
    (1) と (2) は、向きについての平均を計算します。平面では級数、空間では $u = cos alpha$ の置きかえが使えます。(3) では、重ねた波がどんな方程式の、どんな条件の解なのかを見て、解が1つに決まることを使います。(4) では、位相がゆっくり変わる向きがどれだけあるかを、円の上の長さと、球面の上の面積で数えます。
  ]
  #solve[
    #strong[(1)]　$ee^(ii x cos phi) = sum_j (ii x cos phi)^j \/ j!$ を、項ごとに平均します。$j$ が奇数の項では、$phi$ を $phi + pi$ にすると $cos^j phi$ の符号が変わるので、1周の積分は0です。残るのは偶数 $j = 2 n$ の項で、$ii^(2 n) = (-1)^n$ です。与えられた積分の値を入れると、$(2 n)!$ が打ち消し合います。
    $ psi_"平面" = sum_(n = 0)^infinity ((-1)^n x^(2 n)) / ((2 n)!) dot ((2 n)!) / (4^n (n!)^2) = sum_(n = 0)^infinity (-1)^n / (n!)^2 (x / 2)^(2 n) $
    最後に $x^(2 n) \/ 4^n = (x \/ 2)^(2 n)$ を使いました。これは $J_0 (x)$ の級数です。
    #kotae[奇数の項は消え、偶数の項の和が $J_0 (x)$ の級数になる。]

    #strong[(2)]　$bold(r)$ の向きを軸にした球座標をとります。立体角は $dif Omega = sin alpha dif alpha dif beta$ です（$beta$ は $bold(r)$ のまわりの方位角）。中身は $beta$ によらないので、$beta$ の積分は $2 pi$ です。$u = cos alpha$ とおくと $dif u = -sin alpha dif alpha$ で、$alpha$ が0から $pi$ まで動くと、$u$ は1から $-1$ まで動きます。
    $ psi_"空間" = 1 / (4 pi) dot 2 pi integral_(-1)^1 ee^(ii x u) dif u = 1 / 2 dot (ee^(ii x) - ee^(-ii x)) / (ii x) = (sin x) / x $
    最後に $ee^(ii x) - ee^(-ii x) = 2 ii sin x$ を使いました。
    #kotae[$psi_"空間" = (1 \/ 2) integral_(-1)^1 ee^(ii x u) dif u = sin x \/ x = j_0 (x)$。]

    #strong[(3)]　重ねた波の性質を、3つ確かめます。

    1つめは方程式です。1つの平面波は $nabla^2 ee^(ii bold(k) dot bold(r)) = -k^2 ee^(ii bold(k) dot bold(r))$ を満たします。どの波も $k$ が同じで、方程式は線形なので、重ねた波も $nabla^2 psi + k^2 psi = 0$ を満たします。

    2つめは向きです。すべての向きの波を同じ大きさで重ねているので、全体を原点のまわりに回しても、もとと同じ重ね合わせです。だから $psi$ は $bold(r)$ の向きによらず、$r$ だけの関数です。

    3つめは原点の値です。原点では、どの波も1なので、平均も1で、有限です。

    平面では、向きによらない解は $J_0 (k r)$ と $N_0 (k r)$ の組み合わせです。$N_0$ は $r -> 0$ で限りなく大きくなるので、原点で有限な $psi$ には入りません。残った $J_0 (k r)$ の定数倍のうち、原点で1になるのは $J_0 (0) = 1$ から $J_0 (k r)$ そのものです。空間でも同じように、$cos k r \/ (k r)$ が除かれ、$r -> 0$ で $sin k r \/ (k r) -> 1$ なので、$sin k r \/ (k r)$ そのものに決まります。
    #kotae[同じ $k$ の波の和なので方程式を満たし、向きによらず、原点で1。そのような解は、平面で $J_0 (k r)$、空間で $sin k r \/ (k r)$ だけ。]

    #strong[(4)]　$phi = 0$ の近くでは、位相 $x cos phi$ は端の値 $x$ に近く、$phi$ を変えてもほとんど変わりません（図1 (a)）。位相が $x$ から1以内なのは、$x (1 - cos phi) <= 1$ の向きです。$x$ が大きければ $phi$ は小さいので、$1 - cos phi approx phi^2 \/ 2$ を使います。
    $ phi^2 / 2 <= 1 / x quad "より" quad abs(phi) <= delta, quad delta = sqrt(2 / x) $
    $phi = pi$ の近くも同じです。

    平面では、残る向きは円の上の2つの弧で、1つの弧の角は $2 delta$ です。1周 $2 pi$ に対する割合は、次のとおりです。
    $ (2 times 2 delta) / (2 pi) = 2 / pi sqrt(2 / x) approx 0.90 / sqrt(x) $

    空間では、残る向きは球面の上の2つの「ふた」です（図1 (b)）。球面では、立体角は $u = cos alpha$ の幅に比例します。$u$ の全体の幅は2で、残るのは $1 - 1 \/ x <= u <= 1$ と、反対側の $-1 <= u <= -1 + 1 \/ x$ です。
    $ (1 \/ x + 1 \/ x) / 2 = 1 / x $

    $J_0$ の振れ幅 $sqrt(2 \/ (pi x)) approx 0.80 \/ sqrt(x)$、$j_0$ の振れ幅 $1 \/ x$ と比べると、$x$ の何乗で小さくなるかは、どちらも合っています。係数は「1以内」という決め方しだいなので、平面でずれるのは当然です。空間で係数まで合ったのは、決め方がたまたまちょうどよかったからです。

    残る向きの幅 $delta$ は、平面でも空間でも同じ $sqrt(2 \/ x)$ です。違うのは数え方です。平面では、向きは円にそって1列に並ぶので、割合は幅 $delta$ に比例します。空間では、向きは球面に広がるので、割合はふたの面積、つまり $delta^2$ に比例します。だから平面では $1 \/ sqrt(x)$、空間では $1 \/ x$ で小さくなります。
    #kotae[平面は $(2 \/ pi) sqrt(2 \/ x) approx 0.90 \/ sqrt(x)$（振れ幅は $0.80 \/ sqrt(x)$）、空間は $1 \/ x$（振れ幅も $1 \/ x$）。\ 残る向きは、平面では弧の長さ、空間では面積で数えるので、べきが違う。]
  ]
  #zu([1], fig-wave, [(a) 色をつけた $phi = 0$ と $pi$ のまわりだけ、波の値がゆっくり変わる。ほかの向きでは、細かく振動して打ち消し合う。(b) 残る向き。平面では2つの弧、空間では2つのふたになる。])
  #verify(
    unit: [$x = k r$ は 1/m と m の積で、単位がありません。割合も比なので、単位のない $J_0$、$j_0$ の値と比べられます。],
    limit: [$x$ が小さいとき、$ee^(ii x cos phi) approx 1 + ii x cos phi - (x^2 \/ 2) cos^2 phi$ です。$cos^2$ の平均は、円の上では $1 \/ 2$、球面の上では $1 \/ 3$ なので、$psi_"平面" approx 1 - x^2 \/ 4$、$psi_"空間" approx 1 - x^2 \/ 6$ です。$J_0$ と $sin x \/ x$ の展開と合っています。],
    number: [$x = 10$ では、$J_0 (10) = -0.246$ です。振れ幅の式は $0.80 \/ sqrt(10) approx 0.25$、見積もった割合は $0.90 \/ sqrt(10) approx 0.28$ で、同じくらいの大きさです。],
  )
  #pitfall[
    #slip([空間の平均を、$(1 \/ pi) integral_0^pi ee^(ii x cos alpha) dif alpha$ とする], [球面では、軸の近くの向きは少なく、真横の向きが多いので、$sin alpha$ の重みが要ります。], [この積分は $J_0 (x)$ になります。$x = pi$ で $-0.30$ となり、正しい $sin pi \/ pi = 0$ と合いません。])
    #slip([$phi = 0$ のまわりだけを数える], [$phi = pi$ のまわりでも、位相はゆっくり変わります。], [割合が半分の $0.45 \/ sqrt(x)$ になります。残る波の位相がどれも $x$ に近いので、和が実数になりません。(1) の答え $J_0 (x)$ が実数であることと合わず、気づけます。])
    #slip([残る向きの幅を $1 \/ x$ とする], [$cos phi$ は $phi = 0$ で傾きが0なので、$1 - cos phi$ は $phi$ ではなく $phi^2$ に比例します。], [平面の割合が $(2 \/ pi) \/ x$ になり、$J_0$ の振れ幅 $1 \/ sqrt(x)$ と、べきが合いません。])
  ]
  #further[
    $sin k r \/ (k r) = (ee^(ii k r) - ee^(-ii k r)) \/ (2 ii k r)$ と分けると、中心へ集まる球面波と、外へ広がる球面波が、同じ大きさで重なっています。平均する前の1つの平面波を、$l$ ごとの球面波に分ける式は、第44巻第9節「部分波展開」で使います。向きについて平均すると、$l = 0$ だけが残ったのです。
  ]
]
