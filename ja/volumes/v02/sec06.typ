#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：複素平面。z = x + iy、絶対値 r、偏角 θ、共役 z̄
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.0
  let (x0, y0) = (3.0, 2.0)
  xy-axes(x0: -0.6, x1: 4.2, y0: -2.6, y1: 2.8, sx: sc, sy: sc, xt: (), yt: (), xl: [実軸], yl: [虚軸])
  line((0, 0), (x0, y0), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line((0, 0), (x0, -y0), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((x0, -0.06), (x0, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-0.06, y0), (x0, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((x0 + 0.1, y0), anchor: "west", lab(fill: c.blue)[$z = x + ii y$])
  content((x0 + 0.1, -y0), anchor: "west", lab(fill: c.orange)[$overline(z) = x - ii y$])
  content((x0, -0.12), anchor: "north-west", lab(size: 8pt)[$x$])
  content((-0.12, y0), anchor: "east", lab(size: 8pt)[$y$])
  content((x0 / 2 - 0.15, y0 / 2 + 0.12), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$r = |z|$])
  arc((0, 0), start: 0deg, stop: calc.atan2(x0, y0), radius: 0.9, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((1.05, 0.28), anchor: "west", lab(size: 8pt, fill: c.red)[$theta$])
})

// 図6.2：かけ算は、絶対値の積と偏角の和
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.15
  xy-axes(x0: -1.9, x1: 2.6, y0: -0.3, y1: 3.2, sx: sc, sy: sc, xt: (), yt: (), xl: [実軸], yl: [虚軸])
  let pol(r, a) = (r * calc.cos(a * 1deg) * sc, r * calc.sin(a * 1deg) * sc)
  let (rz, az, rw, aw) = (1.6, 25.0, 1.3, 70.0)
  line((0, 0), pol(rz, az), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  line((0, 0), pol(rw, aw), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.45))
  line((0, 0), pol(rz * rw, az + aw), stroke: (paint: c.red, thickness: 1.6pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content(pol(rz, az), anchor: "west", lab(fill: c.blue)[ $z$（$1.6$、$25 degree$）])
  content(pol(rw, aw), anchor: "south-west", lab(fill: c.green)[ $w$（$1.3$、$70 degree$）])
  content(pol(rz * rw, az + aw), anchor: "south-east", lab(fill: c.red)[$z w$（$2.08$、$95 degree$） ])
})

#opener(no: 6, title: [複素数と複素平面], subtitle: [かけ算が回転になる数])

#goals(time: [70〜90分],
  [#strong[複素数]の四則・共役・絶対値を計算し、複素数を平面の点（矢印）として描ける],
  [複素数を#strong[極形式]で表し、かけ算が「絶対値の積・偏角の和」になることを、加法定理から導ける],
  [ド・モアブルの定理で $n$ 乗と $n$ 乗根を求め、平面の回転を複素数のかけ算で表せる],
)

#prereq[第3節（三角関数、加法定理）、高校の数学「複素数」「複素数平面」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

物理には、回転と振動がいたるところに出てきます。第3節では、円を回る点の影が振動になることを見ました。

回転を計算するには、ふつう座標を $x$ と $y$ に分けて、三角関数の加法定理を何度も使います。

ところが、$ii^2 = -1$ となる数 $ii$ を含む「複素数」を使うと、平面の回転が、ただのかけ算になります。

この節では、複素数を平面の上の矢印として描き、かけ算の意味を図形で読めるようにします。複素数は、物理の後半（交流回路、波、量子力学）で、振動や回転を表す言葉として使われます。

#recall(src: [高校の数学、第3節])[
  - 虚数単位：$ii^2 = -1$ となる数を $ii$ と書きます（この本では、立体の $ii$ と書いて、ふつうの文字 $i$ と区別します）。
  - 複素数 $z = x + ii y$（$x$、$y$ は実数）。$x$ を実部、$y$ を虚部と呼びます。計算は、$ii^2 = -1$ を使うほかは、文字式と同じです。
  - 加法定理：次の2つの式です。
    $ cos (a + b) = cos a cos b - sin a sin b, quad sin (a + b) = sin a cos b + cos a sin b $
]

#part[複素数と複素平面]

#definition(title: [定義　複素数と複素平面])[
  実数 $x$、$y$ を使って $z = x + ii y$ と書ける数を#strong[複素数]（complex number）と呼びます。

  $x$ を $op("Re") z$、$y$ を $op("Im") z$ とも書きます。複素数 $z = x + ii y$ を点 $(x, y)$（または原点からその点への矢印）で表した平面を複素平面（complex plane）と呼び、横軸を実軸（real axis）、縦軸を虚軸（imaginary axis）と呼びます。高校の数学では、複素数平面と呼びました。
]

#step(1, [足し算・かけ算・割り算])[
  $z = x + ii y$、$w = u + ii v$ とします。足し算は $z + w = (x + u) + ii (y + v)$ で、矢印の足し算（平行四辺形）と同じです。かけ算は、文字式として展開し、$ii^2 = -1$ を使います。
  $ z w = x u + ii x v + ii y u + ii^2 y v = (x u - y v) + ii (x v + y u) $
  割り算には、次の共役を使います。
]

#definition(title: [定義　共役と絶対値])[
  $z = x + ii y$ に対して、$overline(z) = x - ii y$ を $z$ の共役な複素数（complex conjugate）と呼びます。複素平面では、実軸について折り返した点です。

  $|z| = sqrt(x^2 + y^2)$ を $z$ の絶対値（absolute value）と呼びます。原点から点 $z$ までの距離です。
]

$z$ に共役 $overline(z)$ をかけると
$ z overline(z) = (x + ii y)(x - ii y) = x^2 - ii^2 y^2 = x^2 + y^2 = |z|^2 $
です。これを使うと、割り算は分母を実数にできます。
$ z / w = (z overline(w)) / (w overline(w)) = (z overline(w)) / (|w|^2) quad (w != 0) $

#example("read-17",title: [割り算])[
  $(1 + 2 ii) \/ (3 - 4 ii)$ では、分子と分母に $3 + 4 ii$ をかけて
  $ (1 + 2 ii) / (3 - 4 ii) = ((1 + 2 ii)(3 + 4 ii)) / (3^2 + 4^2) = (3 + 4 ii + 6 ii + 8 ii^2) / 25 = (-5 + 10 ii) / 25 = - 1 / 5 + 2 / 5 ii $
  です。
]

#zu("6.1", fig61, [複素平面。$z = x + ii y$ は点 $(x, y)$ で、原点からの距離が絶対値 $r = |z|$、実軸から測った角が偏角 $theta$。共役 $overline(z)$ は、実軸について折り返した点。])

#part[極形式]

#step(2, [距離と角で表す])[
  点 $z = x + ii y$ を、原点からの距離 $r = |z|$ と、実軸の正の向きから測った角 $theta$ で表すと、$x = r cos theta$、$y = r sin theta$ なので
  $ z = r (cos theta + ii sin theta) $
  です（図6.1）。
]

#definition(title: [定義　極形式と偏角])[
  $z = r (cos theta + ii sin theta)$（$r = |z|$）を、$z$ の#strong[極形式]（polar form）と呼びます。$theta$ を $z$ の偏角（argument）と呼び、$arg z$ と書きます。

  $z != 0$ なら、偏角は $2 pi$ の整数倍だけの違いを除いて決まります（$z = 0$ では $r = 0$ で、どの $theta$ でも同じ点になるので、偏角は決まりません）。

  $-pi < theta <= pi$ の範囲にとったものを#strong[偏角の主値]（principal value of the argument）と呼び、$op("Arg") z$ と書きます。
]

#step(3, [かけ算を極形式で見る])[
  $z = r (cos alpha + ii sin alpha)$、$w = s (cos beta + ii sin beta)$ とします。かけ算すると
  $ z w = r s ((cos alpha cos beta - sin alpha sin beta) + ii (sin alpha cos beta + cos alpha sin beta)) $
  で、かっこの中は加法定理そのものなので
  $ z w = r s (cos (alpha + beta) + ii sin (alpha + beta)) $
  です。
]

#theorem(title: [かけ算と割り算の意味])[
  $ |z w| = |z| |w|, quad arg (z w) = arg z + arg w, quad abs(z / w) = (|z|) / (|w|), quad arg (z / w) = arg z - arg w $
  です。割り算の式は $w != 0$ のときに成り立ちます。偏角の式は、$z$ と $w$ がどちらも0でないときに、$2 pi$ の整数倍の違いを除いて成り立ちます。
]

割り算の式は、$z = (z \/ w) dot w$ にかけ算の式を使えば得られます。$z$ に $w$ をかけることは、$z$ の矢印の長さを $|w|$ 倍にし（$|w| < 1$ なら縮みます）、$arg w$ だけ回すことです（図6.2）。

#zu("6.2", fig62, [$z$（絶対値 1.6、偏角 $25 degree$）に $w$（絶対値 1.3、偏角 $70 degree$）をかけると、$z w$ の絶対値は $1.6 times 1.3 = 2.08$、偏角は $25 degree + 70 degree = 95 degree$ になる。括弧の中は（絶対値、偏角）。])

#readeq[
  - #strong[意味]：複素数のかけ算は、平面の「拡大と回転」です（$|w| < 1$ なら、拡大は縮小になります）。$|w| = 1$ の $w$ をかけることは、回転だけです。
  - #strong[符号]：偏角は反時計回りを正とします。$overline(w)$ は偏角が $-arg w$ なので、$overline(w)$ をかけると時計回りに回ります。
  - #strong[単位]：物理量を複素数で表すとき、実部と虚部は同じ単位をもちます。$|w| = 1$ の $w$ は単位のない数で、かけても単位は変わりません。
  - #strong[確かめ]：$ii = cos (pi \/ 2) + ii sin (pi \/ 2)$ なので、$ii$ をかけると $90 degree$ 回ります。2回かけると $180 degree$ 回って、$ii^2 = -1$ です。
]

#exercise("E6-8", [平面の回転],kind:[例題])[
点 $(x,y)$ を原点のまわりに角 $theta$ だけ反時計回りに回します。複素数のかけ算を使い、移った先の座標を $x,y,theta$ で表しましょう。

$theta=pi\/2$ のとき、点 $(1,0)$ はどこに移りますか。
]

#part[ド・モアブルの定理と $n$ 乗根]

ステップ3をくり返し使うと、絶対値が1の数 $z$ を $n$ 個かけ合わせた $z^n$ では、偏角が $n$ 倍になります。

#theorem(title: [ド・モアブルの定理])[
  整数 $n$ について
  $ (cos theta + ii sin theta)^n = cos n theta + ii sin n theta $
  です。
]

負の $n$ では、割り算の式から出る次の式を使います。
$ (cos theta + ii sin theta)^(-1) = cos theta - ii sin theta = cos (-theta) + ii sin (-theta) $

#example("read-18",title: [$1$ の $n$ 乗根])[
  $z^n = 1$ となる複素数 $z$ を求めます。$z$ を極形式 $z = r (cos theta + ii sin theta)$ で表すと、ド・モアブルの定理から
  $ z^n = r^n (cos n theta + ii sin n theta) $
  です。これが $1 = 1 dot (cos 0 + ii sin 0)$ に等しいので、$r^n = 1$ から $r = 1$、偏角は $n theta = 2 pi k$（$k$ は整数）です。$k$ が $n$ だけ増えると、偏角 $2 pi k \/ n$ は $2 pi$ 増えて、同じ点に戻ります。

  そのため、異なる点は $k = 0, 1, dots, n - 1$ の
  $ z_k = cos (2 pi k) / n + ii sin (2 pi k) / n quad (k = 0, 1, dots, n - 1) $
  の $n$ 個です。複素平面では、単位円に内接する正 $n$ 角形の頂点に並びます。$n = 3$ なら、$1$ と $-1 \/ 2 plus.minus (sqrt(3) \/ 2) ii$ です。
]

#misread[
  「$sqrt(-4) sqrt(-9) = sqrt((-4)(-9)) = sqrt(36) = 6$」は誤りです。$sqrt(-4) = 2 ii$、$sqrt(-9) = 3 ii$ と決めると、積は $6 ii^2 = -6$ です。実数で成り立つ $sqrt(a) sqrt(b) = sqrt(a b)$ は、$a$、$b$ がどちらも負のときには成り立ちません（片方だけが負なら成り立ちます）。

  負の数の平方根は、まず $ii$ を使った形に直してから計算しましょう。
]

#stuck[
  #qa(
    [偏角が「$2 pi$ の整数倍の違いを除いて」決まる、というのはどういうことですか。],
    [$cos theta$ と $sin theta$ は $2 pi$ ごとに同じ値をくり返すので、$theta$ と $theta + 2 pi$ は同じ点を表します。たとえば $ii$ の偏角は $pi \/ 2$ とも $5 pi \/ 2$ とも $-3 pi \/ 2$ とも言えます。1つに決めたいときは、$-pi < theta <= pi$ の範囲にとった主値 $op("Arg") z$ を使います。ただし、$op("Arg") (z w) = op("Arg") z + op("Arg") w$ は、右辺が範囲からはみ出すと成り立たないので、主値どうしの足し算では、$2 pi$ を足し引きして範囲に戻す必要があります。],
  )
]

#summary[複素数は平面の点で表せ、$z overline(z) = |z|^2$ です。極形式 $z = r (cos theta + ii sin theta)$ で表すと、\ かけ算は絶対値の積と偏角の和（平面の拡大と回転）になり、$n$ 乗では偏角が $n$ 倍になります。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $z = 2 + 3 ii$、$w = 1 - ii$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z + w$、$z w$、$overline(z)$、$|z|$ を求めなさい。],
    [(2)　$z \/ w$ を $x + ii y$ の形で求めなさい。],
    [(3)　$z$、$w$、$z + w$ を複素平面に矢印で描き、$z + w$ が $z$ と $w$ の作る平行四辺形の対角線になっていることを確かめなさい。],
  )
]

#exercise("s6.2", [6.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$1 + ii$、$-1 + sqrt(3) ii$、$-2 ii$ を極形式で表しなさい（偏角は主値）。],
    [(2)　$(1 + ii)(-1 + sqrt(3) ii)$ の絶対値と偏角を、(1) の結果から求めなさい。また、展開して計算した結果の絶対値と一致することを確かめなさい。],
    [(3)　割り算の式 $abs(z \/ w) = abs(z) \/ abs(w)$ と $arg (z \/ w) = arg z - arg w$ を、$z = (z \/ w) dot w$ にかけ算の式を使って導きなさい。$w != 0$ とし、偏角の式ではさらに $z != 0$ とします。偏角は $2 pi$ の整数倍の違いを除いて考えます。],
  )
]

#exercise("s6.3", [6.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ド・モアブルの定理を使って、$(1 + ii)^8$ を求めなさい。],
    [(2)　$z^3 = 8 ii$ となる複素数 $z$ を、すべて $x + ii y$ の形で求めなさい。],
  )
]

#exercise("s6.4", [6.4])[
  点 $(3, 1)$ を、原点のまわりに次の角だけ反時計回りに回した点の座標を、複素数のかけ算で求めなさい。また、どちらの点も原点からの距離が変わらないことを確かめなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$90 degree$],
    [(2)　$60 degree$],
  )
]

#deepdive[
  複素数は、$ii^2 = -1$ という約束だけから作った「想像上の数」に見えるかもしれません。けれども、加減乗除がすべてでき、かけ算が平面の回転になるという性質は、平面の幾何そのものです。

  さらに、量子力学では、複素数は計算の便利な道具をこえて、状態を表す波動関数そのものが複素数の値をとります（第38巻第2節「確率解釈」）。

  複素数の関数の微分は第25巻第3節「正則関数」で、積分は第25巻第6節「複素積分」で、本格的に扱います。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([複素数の四則・共役・絶対値を計算し、複素平面に描ける], [ステップ1、複素数・共役と絶対値の定義、#study-ref("read-17")[解説例「割り算」]、図6.1、確認問題6.1]),
  ([極形式に直し、かけ算が「絶対値の積・偏角の和」になることを導ける], [ステップ2・3、極形式の定義、図6.2、確認問題6.2]),
  ([ド・モアブルの定理で $n$ 乗と $n$ 乗根を求められる], [ド・モアブルの定理、#study-ref("read-18")[解説例「$1$ の $n$ 乗根」]、確認問題6.3]),
  ([平面の回転を、複素数のかけ算で計算できる], [#study-ref("qE6-8")[例題「平面の回転」]、確認問題6.4]),
)

#nextsec([第7節　オイラーの公式])[
  極形式の $cos theta + ii sin theta$ は、かけ算で偏角が足し合わさりました。これは、指数関数 $upright(e)^(a) upright(e)^(b) = upright(e)^(a + b)$ と同じ性質です。次の節では、この2つが本当に同じものであること、$upright(e)^(ii theta) = cos theta + ii sin theta$ を、テイラー級数から導きます。
]
