#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：斜面（傾き 30°）に沿った正規直交基底 e∥、e⊥ と、重力 (0, −mg) の2つの成分
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 30deg
  let L = 4.6
  // 斜面
  line((0, 0), (L * calc.cos(th), 0), (L * calc.cos(th), L * calc.sin(th)), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: th, radius: 0.9, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((1.05 * calc.cos(th / 2), 1.05 * calc.sin(th / 2)), anchor: "west", lab(size: 8pt)[$30 degree$])
  // 物体の位置
  let d = 2.6
  let O = (d * calc.cos(th), d * calc.sin(th))
  let up = (-calc.sin(th), calc.cos(th))
  let al = (calc.cos(th), calc.sin(th))
  let P = (O.at(0) + 0.25 * up.at(0), O.at(1) + 0.25 * up.at(1))
  let Q(a, b) = (O.at(0) + a * al.at(0) + b * up.at(0), O.at(1) + a * al.at(1) + b * up.at(1))
  line(Q(-0.25, 0), Q(0.25, 0), Q(0.25, 0.5), Q(-0.25, 0.5), close: true, fill: white, stroke: (paint: c.ink, thickness: 0.6pt))
  // 基底
  let s = 1.0
  arr(P, (P.at(0) + s * al.at(0), P.at(1) + s * al.at(1)), color: c.blue, w: 1.2pt)
  arr(P, (P.at(0) + s * up.at(0), P.at(1) + s * up.at(1)), color: c.blue, w: 1.2pt)
  content((P.at(0) + s * al.at(0) + 0.05, P.at(1) + s * al.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(e)_parallel$])
  content((P.at(0) + s * up.at(0) - 0.05, P.at(1) + s * up.at(1)), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$bold(e)_perp$])
  // 重力と2つの部分
  let g = 1.6
  arr(P, (P.at(0), P.at(1) - g), color: c.red, w: 1.3pt)
  content((P.at(0) + 0.08, P.at(1) - g), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[$m bold(g)$])
  let gp = -g * calc.sin(th)
  let gn = -g * calc.cos(th)
  arr(P, (P.at(0) + gp * al.at(0), P.at(1) + gp * al.at(1)), color: c.orange, w: 1.0pt)
  arr(P, (P.at(0) + gn * up.at(0), P.at(1) + gn * up.at(1)), color: c.orange, w: 1.0pt)
  line((P.at(0) + gp * al.at(0), P.at(1) + gp * al.at(1)), (P.at(0), P.at(1) - g), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dashed"))
  line((P.at(0) + gn * up.at(0), P.at(1) + gn * up.at(1)), (P.at(0), P.at(1) - g), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dashed"))
})

// 図7.2：グラム-シュミットの直交化の1段目。v2 から e1 の向きの部分 ⟨e1, v2⟩e1 を引くと、e1 に直交する u2 が残る
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.6
  let P(x, y) = (s * x, s * y)
  let v1 = (2.4, 0.6)
  let v2 = (1.5, 1.4)
  let n1 = calc.sqrt(v1.at(0) * v1.at(0) + v1.at(1) * v1.at(1))
  let e1 = (v1.at(0) / n1, v1.at(1) / n1)
  let k = e1.at(0) * v2.at(0) + e1.at(1) * v2.at(1)
  let pr = (k * e1.at(0), k * e1.at(1))
  // e1 の向きの直線
  line(P(-0.2 * e1.at(0), -0.2 * e1.at(1)), P(2.8 * e1.at(0), 2.8 * e1.at(1)), stroke: (paint: c.line, thickness: 0.5pt))
  arr(P(0, 0), P(..v1), color: c.blue, w: 1.0pt)
  arr(P(0, 0), P(..pr), color: c.orange, w: 2.4pt, s: 0.45)
  arr(P(0, 0), P(..e1), color: c.blue, w: 1.1pt)
  arr(P(0, 0), P(..v2), color: c.ink, w: 1.2pt)
  arr(P(..pr), P(..v2), color: c.red, w: 1.0pt)
  arr(P(0, 0), P(v2.at(0) - pr.at(0), v2.at(1) - pr.at(1)), color: c.red, w: 1.4pt)
  line(P(..v2), P(v2.at(0) - pr.at(0), v2.at(1) - pr.at(1)), stroke: (paint: c.red, thickness: 0.5pt, dash: "dashed"))
  // 直角の印
  let q = 0.12
  let a = (pr.at(0) - q * e1.at(0), pr.at(1) - q * e1.at(1))
  let up = (-e1.at(1), e1.at(0))
  line(P(..a), P(a.at(0) + q * up.at(0), a.at(1) + q * up.at(1)), P(pr.at(0) + q * up.at(0), pr.at(1) + q * up.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  content(P(v1.at(0) + 0.06, v1.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(v)_1$])
  content(P(e1.at(0) * 0.55, e1.at(1) * 0.55 - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$bold(e)_1$])
  content(P(v2.at(0) + 0.06, v2.at(1)), anchor: "west", lab(size: 8.5pt)[$bold(v)_2$])
  content(P(pr.at(0) + 0.05, pr.at(1) - 0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$chevron.l bold(e)_1, bold(v)_2 chevron.r bold(e)_1$])
  content(P((v2.at(0) - pr.at(0)) * 0.5 - 0.06, (v2.at(1) - pr.at(1)) * 0.5), anchor: "east", lab(size: 8.5pt, fill: c.red)[$bold(u)_2$])
})

#opener(no: 7, title: [内積空間と直交基底], subtitle: [大きさと垂直を決め、成分を内積で取り出す])

#goals(time: [80〜100分],
  [#strong[内積空間]の決まりを説明し、ベクトルの大きさと直交を内積で表せる],
  [#strong[正規直交基底]での成分を、内積1回で求められ、#strong[クロネッカーのデルタ]を使って計算を書ける],
  [#strong[グラム-シュミットの直交化]で、基底から正規直交基底を作れる],
)

#prereq[第3節（ベクトル空間）、第4節（1次独立、基底と成分）、第4巻第2節（内積、直交、ある向きの成分）、第1巻第9節（運動エネルギー）、第5巻第3節（重心）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第4節では、基底を決めて、ベクトルを数の組（成分）で表しました。ところが、成分を求めるには、毎回連立方程式を解く必要がありました。

一方、空間の標準基底 $bold(e)_x$、$bold(e)_y$、$bold(e)_z$ では、$bold(B)$ の $x$ 成分は $bold(B) dot bold(e)_x$ と、内積1回で取り出せます。

基底のベクトルが、たがいに垂直で、大きさが1だからです。

この節では、ベクトル空間に内積を入れて、大きさと垂直を決めます。そして、たがいに垂直で大きさ1の基底（正規直交基底）なら、標準基底でなくても、成分が内積1~回で取り出せることを示します。

第10節では、同じことを関数のベクトル空間で行います。

#recall(src: [第3節、第4節、第4巻第2節])[
  - 内積（第4巻第2節）：$bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z = |bold(A)| |bold(B)| cos theta$ です。$bold(A) dot bold(A) = |bold(A)|^2$ で、内積が0の2つのベクトルは直交します。
  - ある向きの成分（第4巻第2節）：単位ベクトル $hat(bold(n))$ について、$bold(B) dot hat(bold(n))$ は $bold(B)$ の $hat(bold(n))$ の向きの成分です。$bold(B)_parallel = (bold(B) dot hat(bold(n))) hat(bold(n))$ を引いた残り $bold(B) - bold(B)_parallel$ は、$hat(bold(n))$ に直交します。
  - 基底と成分（第4節）：基底 $bold(v)_1$、…、$bold(v)_n$ では、どのベクトルも $c_1 bold(v)_1 + dots.c + c_n bold(v)_n$ とただ1通りに書け、$(c_1, dots, c_n)$ がその基底での成分です。
]

#part[内積空間]

#step(1, [内積の決まりを取り出す])[
  第4巻の内積には、次の3つの性質がありました。
  + 入れかえても同じ：$bold(x) dot bold(y) = bold(y) dot bold(x)$
  + 足し算と数倍が外に出る：$(a bold(x) + b bold(y)) dot bold(z) = a thin bold(x) dot bold(z) + b thin bold(y) dot bold(z)$
  + 自分自身との内積は0以上で、0になるのは零ベクトルのときだけ
  大きさ（$|bold(x)| = sqrt(bold(x) dot bold(x))$）や直交は、この3つの性質だけから話を進められます。そこで、成分の積の和でなくても、この3つを満たすものを内積と呼ぶことにします。
]

#definition(title: [定義　内積空間])[
  ベクトル空間 $V$ の2つのベクトル $bold(x)$、$bold(y)$ に、実数 $chevron.l bold(x), bold(y) chevron.r$ が決まっていて、どのベクトル $bold(x)$、$bold(y)$、$bold(z)$ と実数 $a$、$b$ についても
  $ chevron.l bold(x), bold(y) chevron.r = chevron.l bold(y), bold(x) chevron.r, quad chevron.l a bold(x) + b bold(y), bold(z) chevron.r = a chevron.l bold(x), bold(z) chevron.r + b chevron.l bold(y), bold(z) chevron.r, quad chevron.l bold(x), bold(x) chevron.r >= 0 $
  が成り立ち、$chevron.l bold(x), bold(x) chevron.r = 0$ となるのが $bold(x) = bold(0)$ のときだけであるとき、$chevron.l bold(x), bold(y) chevron.r$ を内積と呼び、内積の決まった $V$ を#strong[内積空間]（inner product space）と呼びます。

  大きさを $|bold(x)| = sqrt(chevron.l bold(x)\, bold(x) chevron.r)$ と決め、$chevron.l bold(x), bold(y) chevron.r = 0$ のとき、$bold(x)$ と $bold(y)$ は直交するといいます。
]

#readeq[
  - #strong[記号]：$RR^n$ のふつうの内積 $x_1 y_1 + dots.c + x_n y_n$ は、これまでどおり $bold(x) dot bold(y)$ とも書きます。山かっこ $chevron.l space , space chevron.r$ は、一般の内積の記号です。
  - #strong[右側]：1つ目と2つ目の決まりを合わせると、右側のベクトルについても、足し算と数倍が外に出て、$chevron.l bold(z), a bold(x) + b bold(y) chevron.r = a chevron.l bold(z), bold(x) chevron.r + b chevron.l bold(z), bold(y) chevron.r$ です。
  - #strong[3つ目の決まり]：大きさ $sqrt(chevron.l bold(x)\, bold(x) chevron.r)$ が決まり、大きさ0のベクトルが零ベクトルだけになるための決まりです。
  - #strong[確かめ]：$RR^n$ のふつうの内積は、3つの決まりを満たします。3つ目は
    $ bold(x) dot bold(x) = x_1^2 + x_2^2 + dots.c + x_n^2 $
    が0以上で、0になるのはすべての $x_i$ が0のときだけだからです。
]

#step(2, [ふつうでない内積の例：質量をかけた内積])[
  質量 $m_1$、$m_2$ の2つのおもりが一直線の上で動くとき、速度の組 $bold(u) = (u_1, u_2)$、$bold(w) = (w_1, w_2)$ について
  $ chevron.l bold(u), bold(w) chevron.r_m = m_1 u_1 w_1 + m_2 u_2 w_2 $
  を考えます。$m_1$ と $m_2$ が正なら、これは3つの決まりを満たします（3つ目は、$m_1 u_1^2 + m_2 u_2^2$ が0以上で、0になるのは $u_1 = u_2 = 0$ のときだけだからです）。

  運動エネルギー $m_1 v_1^2 \/ 2 + m_2 v_2^2 \/ 2$ は、速度の組を $bold(v) = (v_1, v_2)$ として、この内積で $K = chevron.l bold(v), bold(v) chevron.r_m \/ 2$ と書けます。質量の違うおもりの振動を調べるとき、この内積が自然に現れます。
]

#step(3, [直交するベクトルは、1次独立])[
  零ベクトルでない $bold(v)_1$、…、$bold(v)_k$ が、どの2つも直交しているとします。
  $ c_1 bold(v)_1 + c_2 bold(v)_2 + dots.c + c_k bold(v)_k = bold(0) $
  の両辺と $bold(v)_j$ との内積をとると、$bold(v)_j$ 自身との項のほかはすべて0なので
  $ c_j chevron.l bold(v)_j, bold(v)_j chevron.r = 0 $
  です。$chevron.l bold(v)_j, bold(v)_j chevron.r > 0$ なので $c_j = 0$ で、これがどの $j$ でも成り立ちます。したがって、#strong[たがいに直交するベクトルは、1次独立です]。
]

#part[正規直交基底]

#definition(title: [定義　クロネッカーのデルタ])[
  $i$ と $j$ が等しいとき1、違うとき0になる記号
  $ delta_(i j) = cases(1 quad (i = j), 0 quad (i != j)) $
  を、#strong[クロネッカーのデルタ]（Kronecker delta）と呼びます。単位行列の $(i, j)$ 成分は $delta_(i j)$ です。
]

#definition(title: [定義　正規直交基底])[
  内積空間の基底 $bold(e)_1$、…、$bold(e)_n$ が
  $ chevron.l bold(e)_i, bold(e)_j chevron.r = delta_(i j) $
  を満たすとき、つまり、どれも大きさ1で、どの2つも直交するとき、この基底を#strong[正規直交基底]（orthonormal basis）と呼びます。

  「正規」は大きさが1であること、「直交」はたがいに直交することを表します。
]

#step(4, [成分は、内積1回で取り出せる])[
  正規直交基底で $bold(x) = c_1 bold(e)_1 + dots.c + c_n bold(e)_n$ のとき、両辺と $bold(e)_i$ との内積をとると
  $ chevron.l bold(e)_i, bold(x) chevron.r = sum_j c_j chevron.l bold(e)_i, bold(e)_j chevron.r = sum_j c_j delta_(i j) = c_i $
  です。和の中で $delta_(i j)$ が0でないのは $j = i$ の項だけなので、$c_i$ だけが残ります。#strong[正規直交基底での成分は、$c_i = chevron.l bold(e)_i, bold(x) chevron.r$ で、連立方程式を解く必要はありません]。

  同じ計算で、内積と大きさも成分で書けます。$bold(y) = sum_j d_j bold(e)_j$ とすると
  $ chevron.l bold(x), bold(y) chevron.r = sum_i sum_j c_i d_j delta_(i j) = sum_i c_i d_i, quad |bold(x)|^2 = sum_i c_i^2 $
  です。2つ目は、三平方の定理をどの次元にも広げたものです。
]

#example("read-13",title: [斜面に沿った基底で、重力を分ける])[
  傾き $30 degree$ の斜面の上に、質量 1.0 kg の物体があります（図7.1）。水平に $x$ 軸、鉛直上向きに $y$ 軸をとり、斜面に沿って上る向きと、斜面に垂直な向きの単位ベクトルを
  $ bold(e)_parallel = (cos 30 degree, sin 30 degree), quad bold(e)_perp = (-sin 30 degree, cos 30 degree) $
  とします。大きさと直交を確かめると
  $ bold(e)_parallel dot bold(e)_parallel = bold(e)_perp dot bold(e)_perp = cos^2 30 degree + sin^2 30 degree = 1, quad bold(e)_parallel dot bold(e)_perp = 0 $
  なので、正規直交基底です。重力 $m bold(g) = (0, -9.8)$~N の成分は、内積1回ずつで
  $ m bold(g) dot bold(e)_parallel = -9.8 sin 30 degree = -4.9, quad m bold(g) dot bold(e)_perp = -9.8 cos 30 degree approx -8.5 $
  です。斜面に沿って下向きに 4.9 N、斜面を押す向きに 8.5 N で、高校で学んだ分け方と同じです。

  確かめると、$4.9^2 + 8.5^2 approx 96 approx 9.8^2$ で、三平方の定理も成り立っています。
]

#zu("7.1", fig71, [斜面に沿った正規直交基底 $bold(e)_parallel$、$bold(e)_perp$（青）。重力 $m bold(g)$（赤）は、それぞれとの内積を成分として、2つの部分（橙）に分かれる。])

#part[グラム-シュミットの直交化]

#step(5, [直交しない基底から、正規直交基底を作る])[
  1次独立な $bold(v)_1$、$bold(v)_2$、$bold(v)_3$ から、正規直交基底を作ります。第4巻の「ある向きの成分を引くと、その向きに直交する部分が残る」をくり返します。

  + $bold(v)_1$ を大きさで割って、$bold(e)_1 = bold(v)_1 \/ abs(bold(v)_1)$ とします。
  + $bold(v)_2$ から、$bold(e)_1$ の向きの部分 $chevron.l bold(e)_1, bold(v)_2 chevron.r bold(e)_1$ を引いて、大きさで割ります（図7.2）。
    $ bold(u)_2 = bold(v)_2 - chevron.l bold(e)_1, bold(v)_2 chevron.r bold(e)_1, quad bold(e)_2 = bold(u)_2 / (|bold(u)_2|) $
  + $bold(v)_3$ から、$bold(e)_1$ と $bold(e)_2$ の向きの部分を引いて、大きさで割ります。
    $ bold(u)_3 = bold(v)_3 - chevron.l bold(e)_1, bold(v)_3 chevron.r bold(e)_1 - chevron.l bold(e)_2, bold(v)_3 chevron.r bold(e)_2, quad bold(e)_3 = bold(u)_3 / (|bold(u)_3|) $

  $bold(u)_2$ が $bold(e)_1$ に直交することは、内積の決まりから
  $ chevron.l bold(e)_1, bold(u)_2 chevron.r = chevron.l bold(e)_1, bold(v)_2 chevron.r - chevron.l bold(e)_1, bold(v)_2 chevron.r chevron.l bold(e)_1, bold(e)_1 chevron.r = 0 $
  とわかります（$chevron.l bold(e)_1, bold(e)_1 chevron.r = 1$）。$bold(u)_3$ も同じように、$bold(e)_1$ と $bold(e)_2$ の両方に直交します。また、$bold(u)_2$ は零ベクトルになりません。

  もし $bold(u)_2 = bold(0)$ なら、$bold(v)_2$ が $bold(v)_1$ の数倍になって、1次独立に反するからです。$bold(u)_3$ も同じです。できた3つはステップ3から1次独立なので、3次元の空間では基底です。
]

#definition(title: [定義　グラム-シュミットの直交化])[
  1次独立なベクトルの組から、ステップ5のように、前のベクトルの向きの部分を順に引いて大きさで割り、正規直交なベクトルの組を作る方法を、#strong[グラム-シュミットの直交化]（Gram-Schmidt orthogonalization）と呼びます。4つ以上のベクトルでも、同じ手順をくり返します。
]

#zu("7.2", fig72, [グラム-シュミットの直交化の2つ目の手順。$bold(v)_2$（黒）から、$bold(e)_1$（青）の向きの部分（橙）を引くと、$bold(e)_1$ に直交する $bold(u)_2$（赤）が残る。])

#example("read-14",title: [空間の基底を直交化する])[
  $bold(v)_1 = (1, 1, 0)$、$bold(v)_2 = (1, 0, 1)$、$bold(v)_3 = (0, 1, 1)$（第4節の#study-ref("read-7")[解説例「3つのベクトルが1次独立であることを確かめる」]で1次独立とわかった3つ。順番は変えています）を、ふつうの内積で直交化します。

  1つ目：$|bold(v)_1| = sqrt(2)$ なので、$bold(e)_1 = (1, 1, 0) \/ sqrt(2)$ です。

  2つ目：$bold(e)_1 dot bold(v)_2 = 1 \/ sqrt(2)$ なので
  $ bold(u)_2 = (1, 0, 1) - 1 / sqrt(2) dot 1 / sqrt(2) (1, 1, 0) = (1 / 2, -1 / 2, 1) $
  です。$|bold(u)_2|^2 = 1 \/ 4 + 1 \/ 4 + 1 = 3 \/ 2$ なので、$bold(e)_2 = bold(u)_2 \/ abs(bold(u)_2) = (1, -1, 2) \/ sqrt(6)$ です。

  3つ目：$bold(e)_1 dot bold(v)_3 = 1 \/ sqrt(2)$、$bold(e)_2 dot bold(v)_3 = (0 - 1 + 2) \/ sqrt(6) = 1 \/ sqrt(6)$ なので
  $ bold(u)_3 = (0, 1, 1) - (1 / 2, 1 / 2, 0) - (1 / 6, -1 / 6, 2 / 6) = (-2 / 3, 2 / 3, 2 / 3) $
  です。$|bold(u)_3| = 2 \/ sqrt(3)$ なので、$bold(e)_3 = (-1, 1, 1) \/ sqrt(3)$ です。

  確かめると、3つの組の内積は
  $ bold(e)_1 dot bold(e)_2 = (1 - 1 + 0) / sqrt(12) = 0, quad bold(e)_1 dot bold(e)_3 = (-1 + 1 + 0) / sqrt(6) = 0, quad bold(e)_2 dot bold(e)_3 = (-1 - 1 + 2) / sqrt(18) = 0 $
  で、どれも大きさ1です。
]

#misread[
  「直交する基底なら、成分は $chevron.l bold(w)_i, bold(x) chevron.r$ そのもの」は誤りです。大きさが1でない直交基底 $bold(w)_i$ では、$bold(x) = sum_j c_j bold(w)_j$ と $bold(w)_i$ の内積から、$c_i = chevron.l bold(w)_i, bold(x) chevron.r \/ chevron.l bold(w)_i, bold(w)_i chevron.r$ と、大きさの2乗で割る必要があります。

  たとえば $bold(w)_1 = (1, 1)$、$bold(w)_2 = (1, -1)$ で $bold(x) = (3, 1)$ なら、$bold(w)_1 dot bold(x) = 4$ ですが、$c_1 = 4 \/ 2 = 2$ です（第4節の図4.2の $bold(b) = 2 bold(w)_1 + bold(w)_2$）。
]

#stuck[
  #qa(
    [$sum_j c_j delta_(i j) = c_i$ の計算で、なぜ $c_i$ だけが残るのかがわかりません。],
    [$i$ を1つ決めて、和を書き出してみます。たとえば $i = 2$、$n = 3$ なら
      $ c_1 delta_(21) + c_2 delta_(22) + c_3 delta_(23) = c_1 times 0 + c_2 times 1 + c_3 times 0 = c_2 $
      です。$delta_(i j)$ は、添字がそろった項だけを選び出す「ふるい」の役をします。],
  )
]

#summary[内積で大きさと直交が決まります。正規直交基底では成分が $c_i = chevron.l bold(e)_i, bold(x) chevron.r$ で求まり、その基底は直交化で作れます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  $RR^2$ の2つのベクトル $bold(x) = (x_1, x_2)$、$bold(y) = (y_1, y_2)$ について、次のものが内積の決まりを満たすかどうかを答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$m_1 x_1 y_1 + m_2 x_2 y_2$（$m_1 > 0$、$m_2 > 0$）],
    [(2)　$x_1 y_1 - x_2 y_2$],
  )
]

#exercise("s7.2", [7.2])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(e)_1 = (3 \/ 5, 4 \/ 5)$、$bold(e)_2 = (-4 \/ 5, 3 \/ 5)$ が、$RR^2$ の正規直交基底であることを確かめなさい。また、$bold(x) = (2, 1)$ のこの基底での成分を内積で求め、$|bold(x)|^2$ が成分の2乗の和に等しいことを確かめなさい。],
    [(2)　単位行列 $I$ の $(i, j)$ 成分が $delta_(i j)$ であることを使って、$(A I)_(i j) = sum_k a_(i k) delta_(k j)$ から $A I = A$ を示しなさい（$A$ は $n$ 行 $n$ 列）。],
  )
]

#exercise("s7.3", [7.3])[
  $bold(v)_1 = (1, 1, 1)$、$bold(v)_2 = (1, 2, 3)$ を、ふつうの内積でグラム-シュミットの直交化をして、直交する大きさ1の2つのベクトル $bold(e)_1$、$bold(e)_2$ を作りなさい。
]

#exercise("s7.4", [7.4])[
  質量 $m_1 = 1.0$~kg と $m_2 = 2.0$~kg の2つのおもりの速度の組に、ステップ2の質量をかけた内積 $chevron.l bold(u), bold(w) chevron.r_m = m_1 u_1 w_1 + m_2 u_2 w_2$ を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(w)_1 = (1, 1)$ と $bold(w)_2 = (2, -1)$ は、この内積では直交するが、ふつうの内積では直交しないことを確かめなさい。],
    [(2)　速度が $bold(v) = a bold(w)_1 + b bold(w)_2$（単位は m/s）のとき、運動エネルギー $K = chevron.l bold(v), bold(v) chevron.r_m \/ 2$ を $a$ と $b$ で表しなさい。],
  )
]

#deepdive[
  一般の内積空間でも、$|chevron.l bold(x), bold(y) chevron.r| <= |bold(x)| |bold(y)|$（コーシー-シュワルツの不等式）が示せるので、$cos theta = chevron.l bold(x), bold(y) chevron.r \/ (|bold(x)| |bold(y)|)$ で、2つのベクトルの「角」も決められます。

  第10節では、関数どうしの内積を積分で作り、$sin$ や $cos$ の関数が直交することを見ます。無限個のベクトルの正規直交基底で関数を表すのが、第10巻第2節「フーリエ級数」です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([内積空間の決まりを説明し、ベクトルの大きさと直交を内積で表せる], [ステップ1〜3、内積空間の定義、式を読む、確認問題7.1・7.4]),
  ([正規直交基底での成分を、内積1回で求められ、クロネッカーのデルタを使って計算を書ける], [クロネッカーのデルタと正規直交基底の定義、ステップ4、#study-ref("read-13")[解説例「斜面に沿った基底で、重力を分ける」]、図7.1、よくある誤解、手が止まりやすいところ、確認問題7.2]),
  ([グラム-シュミットの直交化で、基底から正規直交基底を作れる], [ステップ5、グラム-シュミットの直交化の定義、図7.2、#study-ref("read-14")[解説例「空間の基底を直交化する」]、確認問題7.3]),
)

#nextsec([第8節　基底の取り替え])[
  この節では、1つの正規直交基底で成分を取り出しました。次の節では、基底を別の基底に取りかえたとき、同じベクトルの成分がどう変わるかを、行列で表します。

  正規直交基底どうしの取りかえは、回転行列を一般にした「直交行列」になります。
]
]
