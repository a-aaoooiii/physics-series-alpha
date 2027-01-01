#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：(a, b) から (a + h, b + k) へ、角 (a, b + k) を回って行く
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (6.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.0, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 3.1), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  let A = (2.4, 0.7)
  let B = (2.4, 2.2)
  let C = (4.6, 2.2)
  let gd = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  line(A, (A.at(0), 0), stroke: gd)
  line(C, (C.at(0), 0), stroke: gd)
  line(A, (0, A.at(1)), stroke: gd)
  line(B, (0, B.at(1)), stroke: gd)
  content((A.at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((C.at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$a + h$])
  content((-0.1, A.at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$b$])
  content((-0.1, B.at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$b + k$])
  line(A, C, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  line(A, B, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  line(B, C, stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  for p in (A, B, C) { circle(p, radius: 0.055, fill: c.ink, stroke: none) }
  content((A.at(0) + 0.1, A.at(1) - 0.06), anchor: "north-west", lab(size: 8pt)[$(a, b)$])
  content((B.at(0) - 0.1, B.at(1) + 0.06), anchor: "south-east", lab(size: 8pt)[$(a, b + k)$])
  content((C.at(0) + 0.1, C.at(1)), anchor: "west", lab(size: 8pt)[$(a + h, b + k)$])
  content((A.at(0) - 0.12, (A.at(1) + B.at(1)) / 2), anchor: "east", align(right, lab(size: 8pt, fill: c.green)[$y$ だけ動かす \ $approx (partial f \/ partial y) k$]))
  content(((B.at(0) + C.at(0)) / 2, B.at(1) + 0.1), anchor: "south", align(center, lab(size: 8pt, fill: c.red)[$x$ だけ動かす \ $approx (partial f \/ partial x) h$]))
  content((3.75, 1.2), anchor: "north-west", lab(size: 8pt, fill: c.sub)[同時に動かす])
})

// 図7.2：長方形の面積 S = xy の変化。全微分は2本の帯、残りは角の小さな長方形
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (X, Y, dX, dY) = (3.2, 1.8, 0.95, 0.6)
  rect((0, 0), (X, Y), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.7pt))
  rect((X, 0), (X + dX, Y), fill: c.red-l, stroke: (paint: c.red, thickness: 0.7pt))
  rect((0, Y), (X, Y + dY), fill: c.green-l, stroke: (paint: c.green, thickness: 0.7pt))
  rect((X, Y), (X + dX, Y + dY), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  content((X / 2, Y / 2), lab(size: 9pt)[$S = x y$])
  content((X + dX / 2, Y / 2), lab(size: 8pt, fill: c.red)[$y Delta x$])
  content((X / 2, Y + dY / 2), lab(size: 8pt, fill: c.green)[$x Delta y$])
  content((X + dX + 0.15, Y + dY / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta x Delta y$（角の部分）])
  content((X / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
  content((X + dX / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$Delta x$])
  content((-0.1, Y / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$y$])
  content((-0.1, Y + dY / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$Delta y$])
})

// 図7.3：第6節の山（等高線は 5 m ごと）を、点 (60, 40) で速度 (−0.3, −0.4) m/s で歩く
#let fig73 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.02
  line((-160 * s, 0), (165 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -112 * s), (0, 118 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((165 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 118 * s), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  for hv in (95, 90, 85, 80) {
    let a = calc.sqrt(1000 * (100 - hv))
    let b = a / calc.sqrt(2)
    line(..range(0, 73).map(i => { let th = 360deg * i / 72; (a * calc.cos(th) * s, b * calc.sin(th) * s) }), stroke: (paint: c.blue, thickness: 0.7pt))
    content((-a * s, if hv in (85, 95) { 0.24 } else { -0.24 }), box(fill: white, inset: 0.6pt, lab(size: 8pt, fill: c.blue)[#hv]))
  }
  let P = (60 * s, 40 * s)
  line((96 * s, 88 * s), (12 * s, -24 * s), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(P, (P.at(0) - 0.6 * 0.9, P.at(1) - 0.8 * 0.9), stroke: (paint: c.red, thickness: 1.5pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  circle(P, radius: 0.06, fill: c.ink, stroke: none)
  content((P.at(0) + 0.08, P.at(1)), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(60, 40)$]))
})

#opener(no: 7, title: [全微分と連鎖律], subtitle: [いくつもの変数が同時に動くときの変化])

#goals(time: [70〜90分],
  [$x$ と $y$ を同時に少し動かしたときの $f$ の変化を、#strong[多変数の1次の近似]で求められる],
  [#strong[全微分]の意味を図と式で説明し、いくつもの量のずれが結果に与える影響を見積もれる],
  [動く点の上での値の変わる速さを、#strong[多変数の連鎖律]で計算できる],
)

#prereq[第6節（偏微分、ステップ4の見積もり）、第2巻第1節（1次の近似、積分でずれの上限を見積もる方法、相対的な変化）、第2巻第3節（三角関数の微分）、第1巻第3節（合成関数の微分）、第1巻第5節（微積分の基本定理）、第1巻第9節（運動エネルギー）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節の偏微分は、1つの変数だけを動かしたときの変化の割合でした。けれども、実際の問題では、いくつもの量が同時に変わります。

たとえば、振り子の長さ $ell$ と周期 $T$ をはかって、重力の加速度を $g = 4 pi^2 ell \/ T^2$ で求めるとします。長さと周期の両方が、本当の値から少しずつずれてはかられたら、$g$ はどれだけずれるでしょうか。

また、物体が空間を動くと、$x$、$y$、$z$ がそろって時間とともに変わるので、ポテンシャルエネルギー $U(x, y, z)$ も時間とともに変わります。

その変わる速さは、空間での力学的エネルギーの保存を調べるときに欠かせません。

この節では、いくつもの変数が同時に少し動いたときの変化を、偏微分を組み合わせて表します。

#recall(src: [第2巻第1節、第1巻第3・5・9節、第6節])[
  - 1次の近似（第2巻第1節）：$f(a + h) approx f(a) + f'(a) h$ です。$h$ が小さいほど、ずれは $h$ に比べて小さくなります。
  - 相対的な変化（第2巻第1節）：$y$ が $x^r$ に比例するなら、$Delta y \/ y approx r Delta x \/ x$ です。
  - 合成関数の微分（第1巻第3節）：$x$ が $t$ の関数のとき、$f(x(t))$ を $t$ で微分すると $f'(x(t)) x'(t)$ です。
  - 運動エネルギー（第1巻第9節）：質量 $m$、速さ $v$ の物体の運動エネルギーは $K = (1 \/ 2) m v^2$ です。
  - 偏微分（第6節）：$partial f \/ partial x$ は、ほかの変数を止めて $x$ だけで微分したものです。
  - 基本定理と積分の見積もり（第1巻第5節、第2巻第1節）：$g$ の導関数がなめらかに変わるなら $g(b) - g(a) = integral_a^b g'(u) dif u$ です。幅 $|h|$ の区間のどこでも被積分関数が $-epsilon$ と $epsilon$ のあいだにあれば、その区間での積分は $-epsilon |h|$ と $epsilon |h|$ のあいだにあります（第6節ステップ4でも使いました）。
]

#part[2つの変数を同時に動かす]

#step(1, [角を回って考える])[
  点 $(a, b)$ から、$x$ を $h$、$y$ を $k$ だけ同時に動かしたときの変化 $f(a + h, b + k) - f(a, b)$ を求めます。いっぺんに動かす代わりに、まず $y$ だけを動かして角の点 $(a, b + k)$ へ行き、次に $x$ だけを動かして $(a + h, b + k)$ へ行くと考えます（図7.1）。全体の変化は、2つの変化の和です。
  $ f(a + h, b + k) - f(a, b) = [f(a + h, b + k) - f(a, b + k)] + [f(a, b + k) - f(a, b)] $
  右辺では、角の点での値 $f(a, b + k)$ を引いてから足しているので、2つが打ち消し合います。

  2つ目のかっこは、$x = a$ のまま $y$ だけを $k$ 動かした変化なので、1変数の1次の近似から、$(partial f \/ partial y)(a, b) times k$ に近い値です。

  1つ目のかっこは、$y = b + k$ のまま $x$ だけを $h$ 動かした変化なので、$(partial f \/ partial x)(a, b + k) times h$ に近い値です。$partial f \/ partial x$ がなめらかに変わるなら、$k$ が小さいとき、$(partial f \/ partial x)(a, b + k)$ は $(partial f \/ partial x)(a, b)$ に近いので
  $ f(a + h, b + k) approx f(a, b) + (partial f) / (partial x) (a, b) h + (partial f) / (partial y) (a, b) k $
  です。
]

#zu("7.1", fig71, [点 $(a, b)$ から $(a + h, b + k)$ へ同時に動かす（破線）代わりに、角を回って、$y$ だけ（緑）、次に $x$ だけ（赤）動かす。それぞれの変化は、偏微分 $times$ 動いた量で近似できる。])

#theorem(title: [多変数の1次の近似])[
  $f(x, y)$ の偏微分 $partial f \/ partial x$、$partial f \/ partial y$ がなめらかに変わるなら、小さな $h$、$k$ に対して
  $ f(a + h, b + k) approx f(a, b) + (partial f) / (partial x) (a, b) h + (partial f) / (partial y) (a, b) k $
  です。ずれを、動いた距離 $sqrt(h^2 + k^2)$ で割ったものは、$h$、$k$ を0に近づけると0に近づきます。変数が3つ以上でも、変数ごとの「偏微分 $times$ 動いた量」を足せば同じです。
]

#step(2, [ずれが小さいことを確かめる])[
  近似のずれを
  $ E = f(a + h, b + k) - f(a, b) - (partial f) / (partial x) (a, b) h - (partial f) / (partial y) (a, b) k $
  とします。ステップ1の2つのかっこを、基本定理で積分に書くと
  $ f(a + h, b + k) - f(a, b + k) &= integral_a^(a + h) (partial f) / (partial x) (u, b + k) dif u \
    f(a, b + k) - f(a, b) &= integral_b^(b + k) (partial f) / (partial y) (a, v) dif v $
  です。また、$(partial f \/ partial x)(a, b) h$ は一定の値 $(partial f \/ partial x)(a, b)$ を $a$ から $a + h$ まで積分したもの、$(partial f \/ partial y)(a, b) k$ も同じように書けるので、$E$ は
  $ E = & integral_a^(a + h) ((partial f) / (partial x) (u, b + k) - (partial f) / (partial x) (a, b)) dif u \
    & + integral_b^(b + k) ((partial f) / (partial y) (a, v) - (partial f) / (partial y) (a, b)) dif v $
  と書けます。点 $(a, b)$ を中心とし、点 $(a + h, b + k)$ をふくむ小さな正方形をとると、図7.1の角を回る道もこの正方形の中に入ります。

  この正方形の中で、2つの偏微分が、点 $(a, b)$ での値から $epsilon$ より大きくずれないとします。偏微分はなめらかに変わるので、$h$、$k$ を0に近づけて正方形を小さくすれば、$epsilon$ はいくらでも小さくなります。

  第6節ステップ4と同じ見積もり（第2巻第1節）を2つの積分に使うと、$|E| <= epsilon |h| + epsilon |k|$ です。$|h|$ と $|k|$ は、どちらも距離 $sqrt(h^2 + k^2)$ 以下なので
  $ |E| <= 2 epsilon sqrt(h^2 + k^2) $
  です。$h$、$k$ を0に近づけると $epsilon$ も0に近づくので、$abs(E) \/ sqrt(h^2 + k^2)$ は0に近づきます。
]

#definition(title: [定義　多変数の1次の近似])[
  定理のように、$f(a + h, b + k)$ を $f(a, b) + (partial f \/ partial x)(a, b) h + (partial f \/ partial y)(a, b) k$ で置きかえることを、#strong[多変数の1次の近似]（linear approximation of a function of several variables）と呼びます。置きかえた式は、ずらす量 $h$、$k$ の1次式です。
]

#part[全微分]

#step(3, [変化の主な部分を取り出す])[
  $x$、$y$ の小さな変化を $Delta x$、$Delta y$ とし、そのときの $f$ の本当の変化を $Delta f$ とします。多変数の1次の近似から、$Delta f$ は、$Delta x$、$Delta y$ に比例する部分（$Delta x$、$Delta y$ について1次の部分）$(partial f \/ partial x) Delta x + (partial f \/ partial y) Delta y$ で近似できます。

  その差は、ステップ2から、$Delta x$、$Delta y$ を小さくするほど、それらよりも速く小さくなります。第1巻第2節で $Delta x \/ Delta t$ の極限を $dif x \/ upright(d) t$ と書いたのと同じ約束で、この関係を記号 $upright(d)$ で表したものが全微分です。
]

#definition(title: [定義　全微分])[
  $f(x, y)$ に対して
  $ dif f = (partial f) / (partial x) dif x + (partial f) / (partial y) dif y $
  を、$f$ の#strong[全微分]（total differential）と呼びます。小さな変化 $Delta x$、$Delta y$ に対して $Delta f approx (partial f \/ partial x) Delta x + (partial f \/ partial y) Delta y$ で、そのずれが $Delta x$、$Delta y$ よりも速く小さくなることを表す式です。

  変数が3つなら、右辺に $(partial f \/ partial z) dif z$ を足します。
]

#readeq[
  - #strong[意味]：1つ目の項は「$y$ を止めて、$x$ だけを少し動かしたときの変化」、2つ目の項は「$x$ を止めて、$y$ だけを少し動かしたときの変化」です。小さな変化では、一方の変数だけを変えたときの変化をそれぞれ足せばよい、という式です。
  - #strong[符号]：2つの項の符号が逆なら、2つの項は互いに打ち消し合います。
  - #strong[単位]：$partial f \/ partial x$ の単位は（$f$ の単位）÷（$x$ の単位）なので、それに $dif x$ をかけた各項は、どれも $f$ の単位をもちます。
  - #strong[確かめ]：$dif y = 0$ なら $dif f = (partial f \/ partial x) dif x$ で、1変数の1次の近似（第2巻第1節）に戻ります。
]

全微分が表す1次の部分と本当の変化の違いは、長方形の面積で見るとよくわかります。たて $y$、横 $x$ の長方形の面積 $S = x y$ では、$partial S \/ partial x = y$、$partial S \/ partial y = x$ なので、全微分は $dif S = y dif x + x dif y$ で、1次の部分は $y Delta x + x Delta y$ です。本当の変化は、次のとおりです。
$ Delta S = (x + Delta x)(y + Delta y) - x y = y Delta x + x Delta y + Delta x Delta y $
1次の部分は図7.2の2本の帯の面積で、本当の変化との差は、角の小さな長方形の面積 $Delta x Delta y$ だけです。

$Delta x$、$Delta y$ をどちらも $1 \/ 10$ にすると、帯の面積は $1 \/ 10$ になりますが、角の面積は $1 \/ 100$ になり、帯に比べてずっと速く小さくなります。

#zu("7.2", fig72, [長方形の面積 $S = x y$ を、横に $Delta x$、たてに $Delta y$ だけ広げる。1次の部分 $y Delta x + x Delta y$ は2本の帯（赤・緑）の面積で、本当の変化との差は、角の部分 $Delta x Delta y$（灰色）だけ。])

#example("read-14",title: [振り子で重力の加速度をはかる])[
  振り子の長さ $ell$ と周期 $T$ から、重力の加速度を $g = 4 pi^2 ell \/ T^2$ で求めます（周期の式 $T = 2 pi sqrt(ell \/ g)$ を $g$ について解いた式です）。

  本当の値は $ell = 1.000$~m、$T = 2.000$~s ですが、長さを 5 mm 長く、周期を 0.004 s 短くはかってしまったとします。求めた $g$ は、どれだけずれるでしょうか。

  2つの偏微分は
  $ (partial g) / (partial ell) = (4 pi^2) / T^2 = g / ell, quad (partial g) / (partial T) = -(8 pi^2 ell) / T^3 = -(2 g) / T $
  なので、全微分は $dif g = (g \/ ell) dif ell - (2 g \/ T) dif T$ です。$g$ のずれ $Delta g$ を、その1次の部分 $(g \/ ell) Delta ell - (2 g \/ T) Delta T$ で見積もります。両辺を $g$ で割り、$Delta ell \/ ell = 0.005 \/ 1.000 = 0.005$、$Delta T \/ T = -0.004 \/ 2.000 = -0.002$ を入れると
  $ (Delta g) / g approx (Delta ell) / ell - 2 (Delta T) / T = 0.005 - 2 times (-0.002) = 0.009 $
  で、$g$ は約 0.9% 大きく求まります。本当の値 $g = pi^2 approx 9.87 space "m/s"^2$ に対して、ずれは約 $0.089 space "m/s"^2$ です。
]

周期を 0.2% 短く測った分だけで、$g$ は約 0.4% 大きくなります。符号が逆になり、相対的なずれの大きさが約2倍になるのは、$g$ が $T^(-2)$ に比例するからです。第2巻第1節の式 $Delta y \/ y approx r Delta x \/ x$ で $r = -2$ とした場合です。

全微分は、変数ごとの変化を足し合わせる式です。ずれの向きによっては、各項が打ち消し合うこともあります。

周期を 0.004 s 長くはかっていたなら、$Delta g \/ g approx 0.005 - 0.004 = 0.001$ で、ずれは 0.1% にとどまります。

#part[動く点の上での変化]

#step(4, [時間とともに動く点])[
  点が時間とともに動き、時刻 $t$ での位置が $(x(t), y(t))$ だとします。その点での $f$ の値を $F(t) = f(x(t), y(t))$ と書き、$F$ の変わる速さを求めます。

  短い時間 $Delta t$ のあいだに、$x$ は $Delta x = x(t + Delta t) - x(t)$、$y$ は $Delta y = y(t + Delta t) - y(t)$ だけ変わります。多変数の1次の近似から
  $ Delta F approx (partial f) / (partial x) Delta x + (partial f) / (partial y) Delta y $
  です（偏微分は、点 $(x(t), y(t))$ での値です）。両辺を $Delta t$ で割ると
  $ (Delta F) / (Delta t) approx (partial f) / (partial x) (Delta x) / (Delta t) + (partial f) / (partial y) (Delta y) / (Delta t) $
  です。$Delta t -> 0$ で、$Delta x \/ Delta t -> x'(t)$、$Delta y \/ Delta t -> y'(t)$ です。近似のずれは、ステップ2から $2 epsilon sqrt((Delta x)^2 + (Delta y)^2)$ 以下なので、$Delta t$ で割ると $2 epsilon sqrt((Delta x \/ Delta t)^2 + (Delta y \/ Delta t)^2)$ 以下です。

  $Delta t -> 0$ では $Delta x$、$Delta y$ も0に近づくので、ステップ2の正方形を小さくでき、$epsilon -> 0$ です。根号の部分は $sqrt(x'(t)^2 + y'(t)^2)$ に近づくので、ずれを $Delta t$ で割ったものは0に近づきます。したがって
  $ (dif F) / (dif t) = (partial f) / (partial x) (dif x) / (dif t) + (partial f) / (partial y) (dif y) / (dif t) $
  です。
]

#theorem(title: [多変数の連鎖律])[
  $f(x, y)$ の偏微分がなめらかに変わり、$x(t)$、$y(t)$ が微分できるなら
  $ upright(d) / (upright(d) t) f(x(t), y(t)) = (partial f) / (partial x) (dif x) / (dif t) + (partial f) / (partial y) (dif y) / (dif t) $
  です。偏微分は点 $(x(t), y(t))$ での値です。変数が3つなら、右辺に $(partial f \/ partial z)(dif z \/ upright(d) t)$ を足します。
]

#definition(title: [定義　多変数の連鎖律])[
  定理の式を、#strong[多変数の連鎖律]（chain rule for functions of several variables）と呼びます。

  1つの変数の合成関数の微分（第1巻第3節）を、変数がいくつもある場合に広げたものです。
]

右辺の各項は、「その変数が動く速さ $times$ その変数の向きに $f$ が変わる割合」です。全微分 $dif f = (partial f \/ partial x) dif x + (partial f \/ partial y) dif y$ の両辺を、かかった時間 $dif t$ で割った形と覚えることもできます。

#example("read-15",title: [山道を歩く])[
  第6節の山 $h(x, y) = 100 - 0.001 x^2 - 0.002 y^2$（単位は m）で、人が点 $(60, 40)$ を、速度 $(dif x \/ upright(d) t, dif y \/ upright(d) t) = (-0.3, -0.4)$~m/s で通りすぎます（図7.3）。

  第6節で求めたとおり、この点では $partial h \/ partial x = -0.12$、$partial h \/ partial y = -0.16$ なので、連鎖律から
  $ (dif h) / (dif t) = (-0.12) times (-0.3) + (-0.16) times (-0.4) = 0.036 + 0.064 = 0.10 "m/s" $
  です。水平に 0.5 m/s で歩きながら、10 秒で約 1 m の割合で登っています。

  確かめに、歩く道を $x = 60 - 0.3 t$、$y = 40 - 0.4 t$（この点を通る時刻を $t = 0$ とする）と書いて $h$ に入れると
  $ h(t) = 100 - 0.001 (60 - 0.3 t)^2 - 0.002 (40 - 0.4 t)^2 $
  です。これを $t$ で微分すると $0.0006 (60 - 0.3 t) + 0.0016 (40 - 0.4 t)$ で、$t = 0$ では $0.036 + 0.064 = 0.10$ となり、一致します。
]

#zu("7.3", fig73, [第6節の山の等高線（数は高さ、m）。点 $(60, 40)$ を速度 $(-0.3, -0.4)$~m/s（赤）で通る人の道（破線）。この瞬間の登る速さは、連鎖律から $dif h \/ upright(d) t = 0.10$~m/s。])

#step(5, [2つの変数に取りかえるとき])[
  $x$、$y$ が、別の2つの変数 $u$、$v$ の関数 $x(u, v)$、$y(u, v)$ になっていることもあります。たとえば、平面の点を、原点からの距離 $r$ と、$x$ 軸から測った角 $theta$ で表すと、$x = r cos theta$、$y = r sin theta$ です。

  このとき $F(u, v) = f(x(u, v), y(u, v))$ を $u$ で偏微分するには、$v$ を止めます。すると、点は $u$ だけを変数として動くので、ステップ4の連鎖律がそのまま使えて
  $ (partial F) / (partial u) = (partial f) / (partial x) (partial x) / (partial u) + (partial f) / (partial y) (partial y) / (partial u) $
  です。$v$ についても同じです。

  たとえば $f(x, y) = x y$ では、$partial f \/ partial x = y$、$partial f \/ partial y = x$ です。また、$partial x \/ partial theta = -r sin theta$、$partial y \/ partial theta = r cos theta$ なので
  $ (partial F) / (partial theta) = y (-r sin theta) + x (r cos theta) = r^2 (cos^2 theta - sin^2 theta) = r^2 cos 2 theta $
  です。直接 $F = r^2 cos theta sin theta = (r^2 \/ 2) sin 2 theta$ を $theta$ で微分しても、同じ $r^2 cos 2 theta$ になります。
]

#misread[
  「$f(x(t), y(t))$ を $t$ で微分するには、$partial f \/ partial x$ に $dif x \/ upright(d) t$ をかければよい」は誤りです。偏微分を計算するときは $y$ を止めましたが、動く点の上では、$x$ も $y$ も同時に変わります。

  $y$ が変わる分 $(partial f \/ partial y)(dif y \/ upright(d) t)$ を忘れずに足します。全体の変わる速さ $dif F \/ upright(d) t$ と、その一部分 $(partial f \/ partial x)(dif x \/ upright(d) t)$ は、別のものです。
]

#stuck[
  #qa(
    [$dif x$ は、決まった大きさをもつ数ですか。それとも、限りなく小さい量ですか。],
    [この本では、決まった大きさの小さな変化は $Delta x$、$Delta y$ と書き、$dif x$、$dif y$ は極限をとったあとの式にだけ使います。第1巻第2節の $dif x \/ upright(d) t$ と同じ約束です。全微分の式は、$Delta f$ を $(partial f \/ partial x) Delta x + (partial f \/ partial y) Delta y$ で近似したときのずれ（図7.2の角の部分）が、$Delta x$、$Delta y$ を小さくするほどそれらより速く小さくなることを短く表しています。両辺を $Delta t$ で割って極限をとると、ステップ4の連鎖律になります。],
  )
]

#summary[全微分 $dif f = (partial f \/ partial x) dif x + (partial f \/ partial y) dif y$ は、変数ごとの変化の和です。\ 動く点の上では、連鎖律 $dif F \/ upright(d) t = (partial f \/ partial x) x' + (partial f \/ partial y) y'$ が成り立ちます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  半径 $r = 3.0$~cm、高さ $H = 10.0$~cm の円柱の缶を作るつもりが、半径を 0.1 cm、高さを 0.2 cm 大きく作ってしまいました。缶の体積は $V = pi r^2 H$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial V \/ partial r$ と $partial V \/ partial H$ を求め、$r = 3.0$~cm、$H = 10.0$~cm での値を答えなさい。],
    [(2)　全微分を使って体積の増加を見積もり、実際の増加と比べなさい（$pi$ を残した形でかまいません）。差がどんな項から来るかも答えなさい。],
  )
]

#exercise("s7.2", [7.2])[
  物体の質量 $m$ と速さ $v$ をはかって、運動エネルギー $K = (1 \/ 2) m v^2$ を求めます。質量を 1% 大きく、速さを 2% 小さくはかってしまいました。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　全微分を使って、$dif K \/ K$ を $dif m \/ m$ と $dif v \/ v$ で表しなさい。],
    [(2)　求めた $K$ は、本当の値からおよそ#box[#set text(cjk-latin-spacing: none);何%] ずれますか。実際のずれとも比べなさい。],
  )
]

#exercise("s7.3", [7.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　山の高さを $h(x,y)=100-0.001 x^2-0.002 y^2$ とします。$x,y,h$ は m で表した数値です。点 $(60, 40)$ を速度 $(0.4, -0.3)$~m/s で通る人の、この瞬間の $dif h \/ upright(d) t$ を求め、その意味を答えなさい。],
    [(2)　平面の上の点が、半径 $R$ の円の上を $x = R cos omega t$、$y = R sin omega t$ と動きます。$k_1$、$k_2$ を正の定数として、$U(x, y) = (1 \/ 2)(k_1 x^2 + k_2 y^2)$ の $dif U \/ upright(d) t$ を連鎖律で求めなさい。また、$k_1 = k_2$ のとき $dif U \/ upright(d) t = 0$ となる理由を、$U$ の形から説明しなさい。],
  )
]

#exercise("s7.4", [7.4])[
  平面の点を、原点からの距離 $r$ と、$x$ 軸から測った角 $theta$ を使って、$x = r cos theta$、$y = r sin theta$ と表します。$f(x, y) = x^2 - y^2$ とし、$F(r, theta) = f(r cos theta, r sin theta)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ5の連鎖律を使って、$partial F \/ partial r$ と $partial F \/ partial theta$ を求めなさい。],
    [(2)　$F$ を $r$ と $theta$ で直接書き（$cos 2 theta = cos^2 theta - sin^2 theta$ を使います）、(1) と一致することを確かめなさい。],
  )
]

#deepdive[
  偏微分がそろって存在するだけでは、多変数の1次の近似が成り立たないことがあります。たとえば、原点以外で $f(x, y) = x y \/ (x^2 + y^2)$、原点で $f(0, 0) = 0$ とします。

  $x$ 軸の上でも $y$ 軸の上でも $f = 0$ なので、原点での偏微分はどちらも0です。ところが、直線 $y = x$ の上では、原点にどれだけ近くても $f = 1 \/ 2$ で、1次の近似が予想する0に近づきません。

  定理で「偏微分がなめらかに変わる」ことを条件にしたのは、このような関数を除くためです。また、#study-ref("read-14")[解説例「振り子で重力の加速度をはかる」]では、ずれの大きさと向きがわかっている場合を扱いました。

  はかるたびにばらつく誤差を、全微分を使って合わせる方法は、第34巻第9節「誤差の伝播」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2つの変数を同時に少し動かしたときの変化を、多変数の1次の近似で表せる], [ステップ1・2、定理「多変数の1次の近似」、図7.1、確認問題7.1]),
  ([全微分の意味を図と式で説明し、いくつもの量のずれによる影響を見積もれる], [ステップ3、全微分の定義、式を読む、図7.2、#study-ref("read-14")[解説例「振り子で重力の加速度をはかる」]、確認問題7.1(2)・7.2]),
  ([動く点の上での変わる速さを、多変数の連鎖律で計算できる], [ステップ4・5、定理「多変数の連鎖律」、#study-ref("read-15")[解説例「山道を歩く」]、図7.3、よくある誤解、確認問題7.3・7.4]),
)

#nextsec([第8節　勾配])[
  #study-ref("read-15")[解説例「山道を歩く」]と確認問題7.3(1) では、歩く向きによって、登る速さ $dif h \/ upright(d) t$ が変わりました。

  連鎖律の右辺は、偏微分を並べた $(partial h \/ partial x, partial h \/ partial y)$ と、速度 $(dif x \/ upright(d) t, dif y \/ upright(d) t)$ の内積の形をしています。次の節では、偏微分を並べたこのベクトル（勾配）を導入し、いちばん急に登れる向きや、等高線との関係を調べます。
]
]
