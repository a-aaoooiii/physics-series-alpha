#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 f = cos(πx/2)（灰の太線）、p（青の実線）、t（橙の破線）。右 ずれ f − p（青）と f − t（橙の破線）。0 ≤ x ≤ 1（左右対称）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pi = calc.pi
  let A = 15 / pi - 180 / (pi * pi * pi)
  let f(x) = calc.cos(pi * x / 2)
  let p(x) = 2 / pi + A * (x * x - 1 / 3)
  let t(x) = 1 - pi * pi * x * x / 8
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 4.2
  // 左
  let sy = 2.2
  line((-0.15, 0), (sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3 * sy), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(x => (x * sx, f(x) * sy), 0, 1, stroke: (paint: c.line, thickness: 3.2pt))
  curve(x => (x * sx, p(x) * sy), 0, 1, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(x => (x * sx, t(x) * sy), 0, 1, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx + 0.04, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$1$])
  content((0.62 * sx, 0.72 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$f$（太い線）と $p$（青）])
  line((0.61 * sx, 0.74 * sy), (0.52 * sx, 0.7 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.83 * sx, -0.16 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$t$])
  // 右：ずれ。縦は 10 倍ほどに引きのばす
  let ox = 7.1
  let sz = 10
  line((ox - 0.15, 0), (ox + sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.05 * sz), (ox, 0.264 * sz), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, 0.27 * sz), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ])
  for (k, tx) in ((0.1, [$0.1$]), (0.2, [$0.2$])) {
    line((ox - 0.06, k * sz), (ox + 0.06, k * sz), stroke: st)
    content((ox - 0.12, k * sz), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((ox + sx, -0.06), (ox + sx, 0.06), stroke: st)
  content((ox + sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
  curve(x => (ox + x * sx, (f(x) - p(x)) * sz), 0, 1, stroke: (paint: c.blue, thickness: 1.3pt))
  curve(x => (ox + x * sx, (f(x) - t(x)) * sz), 0, 1, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((ox + 0.76 * sx, 1.35), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$f - t$])
  content((ox + 0.42 * sx, -0.3), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$f - p$])
})

#solution([5], level: "hatten", title: [いちばん近い2次式と、テイラー展開], aim: [「線形結合の中でいちばん近いもの」が、内積で取り出した成分で作れることを三平方の定理で示し、関数の近似に使うこと。近さの測り方が違えば、いちばん近いものも違うと説明すること。], fuda: "8-4, 8-7, 8-10, 2-4", back: [第7節の正規直交基底での成分と大きさの2乗、第4節の次元と基底、第10節の関数の内積、第2巻第4節のテイラー展開])[
  #plan[
    (1) は、平面に下ろした垂線の足がいちばん近い点になるのと同じ考えです。成分を内積で取り出した線形結合を $p$ とすると、残り $f - p$ が、線形結合のすべてに直交します。あとは三平方の定理です。

    (2) は、(1) をそのまま使います。与えられた3つの関数は大きさが1でないので、大きさの2乗で割ることを忘れないようにします。積分は、偶関数・奇関数の性質と部分積分で計算します。

    (3) の $abs(f - p)^2$ は、差を2乗して積分しなくても、(1) の結果から引き算で出ます。
  ]
  #solve[
    #strong[(1)]　内積で取り出した成分を使って
    $ p = chevron.l e_1, f chevron.r e_1 + chevron.l e_2, f chevron.r e_2 + dots.c + chevron.l e_n, f chevron.r e_n $
    とおきます。残り $f - p$ と $e_j$ の内積をとると、$p$ の中で $e_j$ との内積が0でないのは $e_j$ の項だけなので
    $ chevron.l e_j, f - p chevron.r = chevron.l e_j, f chevron.r - chevron.l e_j, f chevron.r = 0 $
    です。$f - p$ は、$e_1$、…、$e_n$ のどれにも直交するので、それらの線形結合のすべてに直交します。

    線形結合 $g$ を、どれか1つ考えます。$p - g$ も $e_1$、…、$e_n$ の線形結合なので、$f - p$ と直交します。$f - g = (f - p) + (p - g)$ の大きさの2乗を展開すると、2つの内積の項が0になって
    $ abs(f - g)^2 = abs(f - p)^2 + abs(p - g)^2 >= abs(f - p)^2 $
    です。等号が成り立つのは $abs(p - g) = 0$、つまり $g = p$ のときだけです。いちばん近いのは $p$ です。

    同じように、$f = p + (f - p)$ の2つの部分は直交するので、$abs(f)^2 = abs(p)^2 + abs(f - p)^2$ です。$abs(p)^2$ は成分の2乗の和なので、次のようになります。
    $ abs(f - p)^2 = abs(f)^2 - sum_i chevron.l e_i, f chevron.r^2 $

    #kotae[いちばん近いのは、内積で取り出した成分で作った $p = sum_i chevron.l e_i, f chevron.r e_i$。\ そのとき $abs(f - p)^2 = abs(f)^2 - sum_i chevron.l e_i, f chevron.r^2$。]

    #strong[(2)]　2次以下の多項式の全体は、$1$、$x$、$x^2$ を基底とする3次元のベクトル空間です。$1$、$x$、$x^2 - 1 \/ 3$ は、たがいに直交する、0でない3つの関数なので1次独立で、この空間の基底です。

    大きさを1にそろえた基底は、それぞれを大きさで割ったものです。関数 $phi$ を大きさ $abs(phi)$ で割った $e = phi \/ abs(phi)$ では、$e$ の向きの部分は
    $ chevron.l e, f chevron.r e = (chevron.l phi, f chevron.r) / abs(phi)^2 phi $
    です。そこで、3つの関数について、$f$ との内積と、大きさの2乗を求めます。

    #strong[$1$ について]。$abs(1)^2 = integral_(-1)^1 1 dif x = 2$ です。$f$ との内積は、次のとおりです。
    $ chevron.l 1, f chevron.r = integral_(-1)^1 cos (pi x) / 2 dif x = [2 / pi sin (pi x) / 2]_(-1)^1 = 4 / pi $

    #strong[$x$ について]。$x cos(pi x \/ 2)$ は、$x$ を $-x$ に変えると符号が変わる奇関数なので、$-1$ から1までの積分は0です。$p$ に $x$ の項はありません。

    #strong[$x^2 - 1 \/ 3$ について]。まず、$x^2 cos(pi x \/ 2)$ の積分を部分積分で求めます。$cos(pi x \/ 2)$ の原始関数は $(2 \/ pi) sin(pi x \/ 2)$ なので
    $ integral_(-1)^1 x^2 cos (pi x) / 2 dif x = [2 / pi x^2 sin (pi x) / 2]_(-1)^1 - 4 / pi integral_(-1)^1 x sin (pi x) / 2 dif x $
    です。1つ目の項は $(2 \/ pi)(1 + 1) = 4 \/ pi$ です。残りの積分も、$sin(pi x \/ 2)$ の原始関数 $-(2 \/ pi) cos(pi x \/ 2)$ を使って、もう1回部分積分します。
    $ integral_(-1)^1 x sin (pi x) / 2 dif x = [-2 / pi x cos (pi x) / 2]_(-1)^1 + 2 / pi integral_(-1)^1 cos (pi x) / 2 dif x = 0 + 2 / pi dot 4 / pi = 8 / pi^2 $
    （$cos(plus.minus pi \/ 2) = 0$ なので、角かっこの項は0です。）したがって
    $ integral_(-1)^1 x^2 cos (pi x) / 2 dif x = 4 / pi - 4 / pi dot 8 / pi^2 = 4 / pi - 32 / pi^3 $
    です。$1 \/ 3$ の分は $chevron.l 1, f chevron.r$ の $1 \/ 3$ なので、内積は次のとおりです。
    $ chevron.l x^2 - 1 / 3, f chevron.r = 4 / pi - 32 / pi^3 - 1 / 3 dot 4 / pi = 8 / (3 pi) - 32 / pi^3 $

    大きさの2乗は、展開して積分します。
    $ abs(x^2 - 1 / 3)^2 = integral_(-1)^1 (x^4 - 2 / 3 x^2 + 1 / 9) dif x = 2 / 5 - 4 / 9 + 2 / 9 = 8 / 45 $

    #strong[まとめる]。それぞれの部分を足します。
    $ p(x) &= 1 / 2 dot 4 / pi + 45 / 8 (8 / (3 pi) - 32 / pi^3) (x^2 - 1 / 3) \
      &= 2 / pi + (15 / pi - 180 / pi^3) (x^2 - 1 / 3) $
    数値を入れます。$15 \/ pi - 180 \/ pi^3 = 4.774650 - 5.805270 = -1.030620$、定数の項は $0.636620 + 1.030620 \/ 3 = 0.980160$ です。

    #kotae[$p(x) = 2 \/ pi + (15 \/ pi - 180 \/ pi^3)(x^2 - 1 \/ 3) approx 0.980 - 1.031 x^2$。]

    #strong[(3)]　$cos u = 1 - u^2 \/ 2 + dots.c$ に $u = pi x \/ 2$ を入れると、テイラー展開は $t(x) = 1 - (pi^2 \/ 8) x^2$ です。$pi^2 \/ 8 = 1 \/ (8 times 0.101321) approx 1.234$ なので、値は次の表のとおりです。

    #align(center, table(
      columns: 4, stroke: 0.5pt + c.line, inset: (x: 11pt, y: 5pt), align: center,
      [], [$f$], [$p$], [$t$],
      [$x = 0$], [$1$], [$0.980$], [$1$],
      [$x = 1$], [$0$], [$-0.050$], [$-0.234$],
    ))

    #strong[ずれの大きさの2乗]。$cos^2 (pi x \/ 2) = (1 + cos pi x) \/ 2$ から、$abs(f)^2 = 1$ です。(1) の結果から、成分の2乗を引きます。大きさを1にそろえた成分の2乗は $chevron.l phi, f chevron.r^2 \/ abs(phi)^2$ なので
    $ abs(f - p)^2 = 1 - 1 / 2 (4 / pi)^2 - 45 / 8 (8 / (3 pi) - 32 / pi^3)^2 $
    です。2つ目の項は $8 \/ pi^2$ です。3つ目のかっこの中と合わせて、数値にします。
    $ 8 / pi^2 = 0.810568, quad 8 / (3 pi) - 32 / pi^3 = 0.848827 - 1.032048 = -0.183221 $
    $(45 \/ 8) times 0.183221^2 = 0.188831$ なので
    $ abs(f - p)^2 = 1 - 0.810568 - 0.188831 approx 0.0006 $
    で、$abs(f - t)^2 = 0.0125$ のおよそ20分の1です。

    #zu([1], fig1, [左：$f$（灰色の太い線）、$p$（青）、$t$（橙の破線）。右：ずれを縦に引きのばしたもの。どれも左右対称なので、$0 <= x <= 1$ だけを描いた。$f - p$ は正と負に小さく振れ、$f - t$ は、はじめはほとんど0で、端に向かって急に大きくなる。])

    #strong[「近い」の意味]。$t$ は、$x = 0$ という1点で、値も、傾きも、2階微分も $f$ と等しくなるように作った多項式です。だから $x = 0$ のすぐそばでは、$t$ のほうが正確です。その先のずれは $x^4$ に比例して増えるので、$x = 1$ では $0.234$ にもなります。

    $p$ は、区間全体でのずれの2乗を足し合わせた量 $integral_(-1)^1 (f - p)^2 dif x$ が、いちばん小さくなるように作った多項式です。どの1点でもぴったり合う必要はなく、$x = 0$ でも $0.020$ ずれています。そのかわり、ずれが区間全体に小さく散らばっています（図1の右）。

    1点のまわりだけを調べるなら $t$、区間のどこでも使うなら $p$ が向いています。「近い」は、何で測るかを決めてはじめて意味をもつ言葉です。

    #kotae[値は表のとおり。$abs(f - p)^2 approx 0.0006$ で、$abs(f - t)^2$ のおよそ20分の1。\ $t$ は $x = 0$ のすぐそばで近く、$p$ は区間全体のずれの2乗の和で測って近い。]
  ]
  #verify(
    unit: [$x$ も $f$ も単位のない数なので、係数も内積も単位のない数です。(1) の式は、$f$ が単位をもつときも、両辺が（$f$ の大きさの単位）の2乗でそろいます。],
    limit: [$f$ がはじめから2次以下の多項式なら、$f$ 自身が $e_1$、$e_2$、$e_3$ の線形結合なので、$p = f$ で、ずれは0です。たとえば $f = x^2$ では、成分は $1$ が $1 \/ 3$、$x^2 - 1 \/ 3$ が1で、$p = 1 \/ 3 + (x^2 - 1 \/ 3) = x^2$ に戻ります。],
    number: [残り $f - p$ は1と直交するはずなので、$f$ と $p$ を区間全体で積分した値は等しくなります。計算すると
      $ integral_(-1)^1 p dif x = 2 times 0.980160 - 2 / 3 times 1.030620 = 1.27324, quad integral_(-1)^1 f dif x = 4 / pi = 1.27324 $
      で、一致します。図1の右で、青い線の正の部分と負の部分の面積が打ち消し合うのは、このためです。],
  )
  #pitfall[
    #slip([大きさの2乗で割らずに、$p = chevron.l 1, f chevron.r + chevron.l x^2 - 1 \/ 3, f chevron.r (x^2 - 1 \/ 3)$ とする], [$1$ と $x^2 - 1 \/ 3$ は、直交しますが、大きさが1ではありません。], [$x = 0$ での値が $1.273 + 0.061 = 1.334$ になります。$f$ の最大値は1なので、大きすぎることで気づけます。])
    #slip([$x^2 - 1 \/ 3$ のかわりに $x^2$ を使い、$1$ と $x^2$ の部分を別々に取り出して足す], [$1$ と $x^2$ は直交しません（内積は $2 \/ 3$）。別々に取り出すと、同じ部分を二重に数えます。], [$p = 0.637 + 0.603 x^2$ となり、$x = 0$ から端へ向かって増えます。$f$ は端へ向かって減るので、形が逆です。])
    #slip([(3) の引き算を、3桁の数で計算する], [$1$ と、成分の2乗の和 $0.9994$ という近い数どうしの引き算なので、上の3桁が消えてしまいます。], [$1 \/ pi^3$ を $0.0323$ とすると、$abs(f - p)^2$ は $-0.003$ と負になります。大きさの2乗が負になることはありません。])
  ]
  #further[
    直交する多項式を $x^4$ まで作って同じことをすると、$abs(f - p)^2$ は約 $3 times 10^(-7)$ まで小さくなります。$1$、$x$、$x^2 - 1 \/ 3$ の先を続けて作る多項式は、第26巻第7節「ルジャンドル多項式」で扱います。測った点の値だけがわかっているときに、同じ考えで直線や曲線を当てはめるのが、第34巻第10節「最小二乗法」です。
  ]
]
