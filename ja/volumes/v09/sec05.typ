#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：q = 5x² − 4xy + 8y² = 36 の楕円（青）。主軸 x′（(2, 1) の向き）と y′（(−1, 2) の向き）は緑の破線。半分の長さは 3 と 2
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.5
  let P(x, y) = (s * x, s * y)
  let r5 = calc.sqrt(5)
  let e1 = (2 / r5, 1 / r5)
  let e2 = (-1 / r5, 2 / r5)
  arr(P(-3.6, 0), P(3.8, 0), color: c.sub, w: 0.5pt)
  arr(P(0, -3.2), P(0, 3.4), color: c.sub, w: 0.5pt)
  content(P(3.85, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(0, 3.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line(P(-3.9 * e1.at(0), -3.9 * e1.at(1)), P(3.9 * e1.at(0), 3.9 * e1.at(1)), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  line(P(-3.0 * e2.at(0), -3.0 * e2.at(1)), P(3.0 * e2.at(0), 3.0 * e2.at(1)), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  content(P(4.0 * e1.at(0), 4.0 * e1.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.green)[$x'$])
  content(P(3.0 * e2.at(0) - 0.15, 3.0 * e2.at(1)), anchor: "east", lab(size: 8.5pt, fill: c.green)[$y'$])
  curve(t => {
    let a = 3 * calc.cos(t)
    let b = 2 * calc.sin(t)
    P(a * e1.at(0) + b * e2.at(0), a * e1.at(1) + b * e2.at(1))
  }, 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.1pt))
  arr(P(0, 0), P(3 * e1.at(0), 3 * e1.at(1)), color: c.red, w: 1.1pt)
  arr(P(0, 0), P(2 * e2.at(0), 2 * e2.at(1)), color: c.orange, w: 1.1pt)
  content(P(1.5 * e1.at(0) + 0.1, 1.5 * e1.at(1) - 0.2), anchor: "north-west", lab(size: 8pt, fill: c.red)[3])
  content(P(1.0 * e2.at(0) - 0.15, 1.0 * e2.at(1) - 0.05), anchor: "east", lab(size: 8pt, fill: c.orange)[2])
})

// 図5.2：2次形式の等高線。左：正定値（楕円）、中：正と負の固有値がまざる（双曲線）、右：固有値0がある（平行な直線）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.8
  let B = 1.45
  let frame(ox, ttl) = {
    line((ox - s * B, 0), (ox + s * B, 0), stroke: (paint: c.line, thickness: 0.5pt))
    line((ox, -s * B), (ox, s * B), stroke: (paint: c.line, thickness: 0.5pt))
    content((ox, -s * B - 0.15), anchor: "north", align(center, lab(size: 8pt)[#ttl]))
  }
  let st = (paint: c.blue, thickness: 0.9pt)
  // 左：x² + 2y² = c
  frame(0, [正定値 \ （すべて正）])
  for cc in (0.3, 0.9, 1.8) {
    curve(t => (s * calc.sqrt(cc) * calc.cos(t), s * calc.sqrt(cc / 2) * calc.sin(t)), 0, 2 * calc.pi, n: 80, stroke: st)
  }
  // 中：x² − y² = c
  let ox = 3.4
  frame(ox, [正と負がまざる \ （鞍の形）])
  line((ox - s * 1.35, -s * 1.35), (ox + s * 1.35, s * 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((ox - s * 1.35, s * 1.35), (ox + s * 1.35, -s * 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for cc in (0.3, 1.0) {
    let r = calc.sqrt(cc)
    // x = r cosh u が B をこえない範囲（cosh u <= B / r）
    let um = calc.ln(B / r + calc.sqrt(B * B / (r * r) - 1))
    for sg in (1, -1) {
      curve(u => (ox + sg * s * r * calc.cosh(u), s * r * calc.sinh(u)), -um, um, n: 50, stroke: st)
      curve(u => (ox + s * r * calc.sinh(u), sg * s * r * calc.cosh(u)), -um, um, n: 50, stroke: (paint: c.orange, thickness: 0.9pt))
    }
  }
  // 右：x² = c
  let ox2 = 6.8
  frame(ox2, [0 がある \ （谷の形）])
  for cc in (0.3, 0.9, 1.8) {
    for sg in (1, -1) {
      line((ox2 + sg * s * calc.sqrt(cc), -s * 1.35), (ox2 + sg * s * calc.sqrt(cc), s * 1.35), stroke: st)
    }
  }
})

#opener(no: 5, title: [2次形式], subtitle: [座標軸を回すと、まざった項が消えて2乗の和になる])

#goals(time: [80〜100分],
  [2次の式を、実対称行列を使った#strong[2次形式] $bold(x)^upright(T) A bold(x)$ で書き、ばねのポテンシャルエネルギーの行列が対称になる理由を説明できる],
  [固有ベクトルの向きに座標軸を回す#strong[主軸変換]で、2次形式を2乗の和に直せる],
  [2次形式が#strong[正定値]かどうかを固有値で判定し、つり合いの安定と結びつけられる],
)

#prereq[第2節（トレースと行列式）、第3節（実対称行列の対角化）、第4巻第10節（保存力）、第3巻第11節（平衡点の安定性）、第8巻第8節（2つのおもりの例、直交行列）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第8巻第8節の、3本のばねでつながれた2つのおもりのポテンシャルエネルギーは、ばねの伸びの2乗の和で、展開すると $x_1^2$、$x_2^2$ のほかに、まざった項 $x_1 x_2$ が出てきます。

このまざった項が、2つのおもりの動きをからみ合わせています。まざった項のない形（2乗の和）に直せれば、それぞれの向きの動きを、1つの変数の問題として扱えます。

また、つり合いの位置が安定かどうかは、どの向きにずらしてもポテンシャルエネルギーが増えるかどうかで決まります。

変数が1つなら $U''$ の符号で判定できました（第3巻第11節）が、変数がいくつもあると、向きによって増えたり減ったりするかもしれません。

この節では、2次の式を実対称行列で表し、第3節の対角化で座標軸を回して、この2つの問いに答えます。

#recall(src: [第2・3節、第4巻第10節、第3巻第11節、第8巻第8節])[
  - トレースと行列式（第2節）：2行2列の行列の固有値を $lambda_1$、$lambda_2$ とすると、$op("tr") A = lambda_1 + lambda_2$、$det A = lambda_1 lambda_2$ です。
  - 実対称行列の対角化（第3節）：実対称行列 $A$ は、長さ1の固有ベクトルを列に並べた直交行列 $Q$ で、$Q^upright(T) A Q = D$（対角に固有値が並ぶ）と対角化できます。直交行列は、ベクトルの長さと内積を変えず、$det Q = plus.minus 1$ です（第8巻第8節）。
  - 保存力（第4巻第10節）：ポテンシャルエネルギー $U$ から、$F_x = -partial U \/ partial x$ のように導かれる力です。偏微分の順序を入れかえられるので、$partial F_x \/ partial y = partial F_y \/ partial x$ が成り立ちます。
  - 平衡点の安定性（第3巻第11節）：$U'(x_0) = 0$ の点 $x_0$ のまわりでは
    $ U approx U(x_0) + 1 / 2 U''(x_0) (x - x_0)^2 $
    で、$U''(x_0) > 0$ なら、ずれると戻される力がはたらき、安定です。
]

#part[2次形式]

#definition(title: [定義　2次形式])[
  $n$ 個の変数 $x_1$、…、$x_n$ の、2次の項だけでできた式
  $ q(bold(x)) = sum_(i = 1)^n sum_(j = 1)^n a_(i j) x_i x_j = bold(x)^upright(T) A bold(x) $
  を、#strong[2次形式]（quadratic form）と呼びます。行列 $A$ は、実対称行列に選びます。
]

#step(1, [2次の式を、対称な行列で書く])[
  2変数の $q = 5 x^2 - 4 x y + 8 y^2$ を考えます。$bold(x)^upright(T) A bold(x)$ を成分で書くと
  $ mat(x, y) mat(a_(11), a_(12); a_(21), a_(22)) mat(x; y) = a_(11) x^2 + (a_(12) + a_(21)) x y + a_(22) y^2 $
  なので、$x y$ の係数は $a_(12)$ と $a_(21)$ の和です。$a_(12) = a_(21)$ になるよう、$x y$ の係数 $-4$ を半分ずつ分けて
  $ q = mat(x, y) mat(5, -2; -2, 8) mat(x; y) $
  と書きます。どんな行列 $B$ でも、$bold(x)^upright(T) B bold(x)$ は1つの数なので、転置しても同じです。
  $ bold(x)^upright(T) B bold(x) = (bold(x)^upright(T) B bold(x))^upright(T) = bold(x)^upright(T) B^upright(T) bold(x) $
  そこで $B$ を、対称な $(B + B^upright(T)) \/ 2$ に取りかえても、$bold(x)^upright(T) B bold(x)$ と $bold(x)^upright(T) B^upright(T) bold(x)$ の平均なので、2次形式は変わりません。対称に選んでおけば、第3節の結果がすべて使えます。
]

#step(2, [ばねのポテンシャルエネルギーと、行列が対称な理由])[
  第8巻第8節の、3本の同じばね（ばね定数 $k$）でつながれた2つのおもりのポテンシャルエネルギーは、3本のばねの伸び $x_1$、$x_2 - x_1$、$-x_2$ から
  $ U = 1 / 2 k (x_1^2 + (x_2 - x_1)^2 + x_2^2) = 1 / 2 k (2 x_1^2 - 2 x_1 x_2 + 2 x_2^2) = 1 / 2 k bold(x)^upright(T) K bold(x) $
  で、$K$（1行目が $(2, -1)$、2行目が $(-1, 2)$）は、運動方程式 $m bold(x)'' = -k K bold(x)$ の行列そのものです。実際、一般に $q = bold(x)^upright(T) A bold(x)$（$A$ は対称）を $x_i$ で偏微分すると、$x_i$ を含む項 $a_(i i) x_i^2$ と $2 a_(i j) x_i x_j$（$j != i$）から
  $ (partial q) / (partial x_i) = 2 sum_j a_(i j) x_j = 2 (A bold(x))_i $
  なので、$U = k bold(x)^upright(T) K bold(x) \/ 2$ から導かれる力は $bold(F) = -k K bold(x)$ です。

  逆に、力が $bold(F) = -k K bold(x)$ と書けていて、ポテンシャルエネルギーから導かれる（保存力である）なら、$K$ は必ず対称です。偏微分の順序を入れかえられるので
  $ (partial F_i) / (partial x_j) = -(partial^2 U) / (partial x_j partial x_i) = -(partial^2 U) / (partial x_i partial x_j) = (partial F_j) / (partial x_i) $
  で、$bold(F) = -k K bold(x)$ では $partial F_i \/ partial x_j = -k K_(i j)$ だからです。第3節の初めで見た「ばねの行列が対称になる」理由は、ばねの力が保存力であることでした。
]

#part[主軸変換]

#step(3, [座標軸を回して、まざった項を消す])[
  実対称行列 $A$ を $Q^upright(T) A Q = D$ と対角化する直交行列 $Q$ で、変数を $bold(x) = Q bold(x)'$ と取りかえます（ここでの $'$ は、時間での微分ではなく、新しい座標を表します）。

  $bold(x)^upright(T) = bold(x)'^upright(T) Q^upright(T)$ なので
  $ q = bold(x)^upright(T) A bold(x) = bold(x)'^upright(T) Q^upright(T) A Q bold(x)' = bold(x)'^upright(T) D bold(x)' = lambda_1 x'_1^2 + lambda_2 x'_2^2 + dots.c + lambda_n x'_n^2 $
  で、まざった項が消えて、固有値を係数とする2乗の和になります。$Q$ は直交行列なので長さを変えず、これは座標軸を回す（または折り返す）ことです。

  固有ベクトルの1つの向きを逆にすれば $det Q = 1$ にでき、そのときは回転です。

  $q = 5 x^2 - 4 x y + 8 y^2$ では、$A$ の固有方程式は $lambda^2 - 13 lambda + 36 = (lambda - 4)(lambda - 9) = 0$ で、固有値は4と9です。固有ベクトルは、$lambda = 4$ では $A - 4 I$ の1行目 $(1, -2)$ から $(2, 1)$、$lambda = 9$ では $A - 9 I$ の1行目 $(-4, -2)$ から $(-1, 2)$ です（$det Q = 1$ になる向きに選びました）。

  長さはどちらも $sqrt(5)$ なので、新しい座標は
  $ x' = (2 x + y) / sqrt(5), quad y' = (-x + 2 y) / sqrt(5) $
  です（$bold(x)' = Q^upright(T) bold(x)$）。確かめると
  $ 4 x'^2 + 9 y'^2 = 4 / 5 (4 x^2 + 4 x y + y^2) + 9 / 5 (x^2 - 4 x y + 4 y^2) = 5 x^2 - 4 x y + 8 y^2 $
  で、もとの $q$ に戻ります。$q = 36$ の点は、新しい座標で $x'^2 \/ 9 + y'^2 \/ 4 = 1$ を満たし、$x'$ の向きに半分の長さ3、$y'$ の向きに2の楕円です（図5.1）。
]

#definition(title: [定義　主軸変換])[
  2次形式 $bold(x)^upright(T) A bold(x)$ を、$A$ を対角化する直交行列 $Q$ による取りかえ $bold(x) = Q bold(x)'$ で、2乗の和 $lambda_1 x'_1^2 + dots.c + lambda_n x'_n^2$ に直すことを、#strong[主軸変換]（principal axis transformation）と呼びます。

  新しい座標軸（$A$ の固有ベクトルの向き）を、主軸と呼びます。
]

#zu("5.1", fig51, [$5 x^2 - 4 x y + 8 y^2 = 36$ の楕円（青）。主軸 $x'$（$(2, 1)$ の向き）と $y'$（$(-1, 2)$ の向き）は、$x$ 軸から約 $26.6 degree$ 回した直交する軸（緑の破線）で、この軸で見ると $4 x'^2 + 9 y'^2 = 36$。半分の長さは、$x'$ の向きに3（赤）、$y'$ の向きに2（橙）。])

#part[正定値]

#definition(title: [定義　正定値])[
  零ベクトルでないすべての $bold(x)$ で $q(bold(x)) > 0$ となる2次形式を、#strong[正定値]（positive definite）と呼びます。

  $bold(x)^upright(T) A bold(x)$ が正定値のとき、実対称行列 $A$ も正定値と言います。
]

#step(4, [正定値の見分け方])[
  主軸変換で $q = lambda_1 x'_1^2 + dots.c + lambda_n x'_n^2$ と書いて、各項の符号を見ます。$bold(x) != bold(0)$ は $bold(x)' != bold(0)$ と同じ（$Q$ は長さを変えない）なので

  - 固有値がすべて正なら、どの $bold(x)' != bold(0)$ でも $q > 0$ で、正定値です。
  - 固有値に0か負のもの $lambda_i <= 0$ があれば、その固有ベクトルの向き（$x'_i$ だけが1で、ほかは0）で $q = lambda_i <= 0$ なので、正定値ではありません。

  #strong[実対称行列が正定値であることと、固有値がすべて正であることは同じ]です。

  2行2列なら、固有値を求めなくても判定できます。#strong[$a_(11) > 0$ かつ $det A > 0$ なら正定値]で、その逆も成り立ちます。

  $det A = lambda_1 lambda_2 > 0$ なら、2つの固有値は同じ符号です。$a_(11) = q(1, 0) > 0$ なので、2つとも負（$q$ がいつも負）ではありえません。

  したがって、2つとも正です。逆に正定値なら、$a_(11) = q(1, 0) > 0$、$det A = lambda_1 lambda_2 > 0$ です。$q = 5 x^2 - 4 x y + 8 y^2$ では、$5 > 0$、$det A = 40 - 4 = 36 > 0$ で、正定値です。

  正定値でないときの形は、図5.2のように、等高線（$q$ が同じ値の点を結んだ線）で見分けられます。

  正と負の固有値がまざると、ある向きでは増え、別の向きでは減る鞍の形になります。固有値0があると、その向きには $q$ が変わらず、もう1つの固有値が正なら谷の形になります。
]

#zu("5.2", fig52, [2次形式の等高線（横軸が $x$、縦軸が $y$）。左：$x^2 + 2 y^2$（固有値1と2）は、どの向きにも増えるお椀の形で、等高線は楕円。中：$x^2 - y^2$（固有値1と $-1$）は、等高線が双曲線になり、$q > 0$（青、左右に開く）と $q < 0$（橙、上下に開く）の領域が、$q = 0$ の直線（破線）で分かれる。右：$x^2$（固有値1と0）は、$y$ の向きには変わらず、等高線は平行な直線。])

#step(5, [つり合いの安定と正定値])[
  ばねのポテンシャルエネルギー $U = k bold(x)^upright(T) K bold(x) \/ 2$ を、主軸変換すると
  $ U = 1 / 2 k (lambda_1 x'_1^2 + lambda_2 x'_2^2 + dots.c + lambda_n x'_n^2) $
  です。$x'_i$ の向きだけを見ると、変数1つのポテンシャルエネルギー $k lambda_i x'_i^2 \/ 2$ で、第3巻第11節の判定（2階の微分 $k lambda_i$ が正なら安定）が使えます。

  したがって、力が位置だけで決まるとき、#strong[つり合いが安定（どの向きでも戻される）なのは、$K$ が正定値のとき]です。

  - 第8巻第8節の2つのおもり：$K$ の固有値は1と3（$det K = 3 > 0$、$2 > 0$）で、正定値です。どの向きにずらしても、戻されます。
  - 第3節の輪の上の3つのおもり：固有値は0、3、3で、正定値ではありません。固有値0の向き $(1, 1, 1)$（3つがそろって回る動き）では、$U$ が増えず、戻す力がはたらきません。ずらしたところで止まったままか、動いていればそのまま回り続けます。
  - 固有値に負のものがあれば、その向きにずれると $U$ が下がり、ずれはどんどん大きくなります（不安定）。
]

#readeq[
  - #strong[意味]：主軸の向きごとに、ばね定数 $k lambda_i$ のばねが1本ずつあるのと同じです。
  - #strong[符号]：$lambda_i$ が正の向きは戻され、負の向きは押し出されます（不安定）。
  - #strong[単位]：$K$ と $lambda_i$ は単位のない数で、$k lambda_i x'_i^2 \/ 2$ は N/m × m² = J です。
  - #strong[確かめ]：おもり1つと壁のばね1本なら、$K = (1)$ で $U = k x^2 \/ 2$ に戻ります。
]

#misread[
  「対角の成分がすべて正なら、正定値」は誤りです。$q = x^2 + 4 x y + y^2$ は、対角の成分が1と1で正ですが、$(x, y) = (1, -1)$ では $q = 1 - 4 + 1 = -2$ と負になります。

  行列（1行目が $(1, 2)$、2行目が $(2, 1)$）の固有値は3と $-1$ で、行列式は $1 - 4 = -3 < 0$ です。対角の成分は、座標軸の向きでの値 $q(1, 0)$、$q(0, 1)$ にすぎず、斜めの向きの値は、まざった項で変わります。
]

#stuck[
  #qa(
    [$x y$ の係数を、そのまま $a_(12)$ に入れてはいけませんか。],
    [$a_(12)$ に入れて $a_(21) = 0$ とすると、2次形式としては同じ値になりますが、行列が対称でなくなり、第3節の結果（固有値が実数、固有ベクトルが直交）が使えません。ステップ1の $q$ で、1行目が $(5, -4)$、2行目が $(0, 8)$ の行列にすると、固有値は5と8で、主軸変換の係数4と9になりません。必ず半分ずつ分けて、対称に書きます。],
  )
]

#summary[2次形式 $bold(x)^upright(T) A bold(x)$ は、固有ベクトルの向きに軸を回すと、固有値を係数とする2乗の和になります。固有値がすべて正なら正定値で、つり合いは安定です。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $q = 3 x^2 + 2 x y + 3 y^2$ について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$q = bold(x)^upright(T) A bold(x)$ となる実対称行列 $A$ を書きなさい。],
    [(2)　主軸の向きと、主軸変換したあとの形を求めなさい。],
    [(3)　$q = 4$ の点が作る楕円の、主軸の向きの半分の長さを求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  次の2次形式が正定値かどうかを判定しなさい。正定値でないものは、$q <= 0$ となる $(x, y) != (0, 0)$ を1つ挙げなさい。
  $ "(a)" quad 2 x^2 + 2 x y + y^2 quad quad "(b)" quad 2 x^2 + 6 x y + 3 y^2 quad quad "(c)" quad x^2 + 2 x y + y^2 $
]

#exercise("s5.3", [5.3])[
  2つの同じおもりを、両側の壁とはばね定数 $k$ のばねで、おもりどうしはばね定数 $k_"c"$ のばね（c は、つなぐという意味の英語 coupling の頭文字）でつなぎます。

  つり合いの位置からのずれを $x_1$、$x_2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ポテンシャルエネルギーを $U = bold(x)^upright(T) A bold(x) \/ 2$ と書いたときの、実対称行列 $A$ を求めなさい。また、力 $F_i = -partial U \/ partial x_i$ を求め、$partial F_1 \/ partial x_2 = partial F_2 \/ partial x_1$ を確かめなさい。],
    [(2)　$A$ の固有値と固有ベクトルを求め、$k > 0$、$k_"c" > 0$ なら正定値であることを示しなさい。],
    [(3)　$k = 0$（壁のばねがない）とき、固有値0の固有ベクトルが表す動きを答えなさい。],
  )
]

#exercise("s5.4", [5.4])[
  長さ $ell$ の糸につるした質量 $m$ の2つの振り子のおもりを、ばね定数 $k$ のばねでつなぎます。

  振れの角 $theta_1$、$theta_2$ が小さいとき、ポテンシャルエネルギーは
  $ U = 1 / 2 m g ell (theta_1^2 + theta_2^2) + 1 / 2 k ell^2 (theta_1 - theta_2)^2 $
  と近似できます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$U = bold(theta)^upright(T) A bold(theta) \/ 2$（$bold(theta) = (theta_1, theta_2)$）となる実対称行列 $A$ を書きなさい。],
    [(2)　$A$ の固有値と主軸の向きを求め、つり合いが安定であることを示しなさい。],
  )
]

#deepdive[
  一般のポテンシャルエネルギーも、多変数のテイラー展開（第13巻第4節「微小振動の一般論」）で、つり合いの近くでは2階の偏微分を並べた対称な行列の2次形式になり、固有値に0がなければ同じ判定ができます。

  回る物体では、運動エネルギーの主軸が、ぶれずに回れる軸です（第13巻第7節「慣性テンソル」）。
]

#part[要点・関連節]

#clear-check(
  ([2次の式を実対称行列で書き、ばねの行列が対称になる理由を説明できる], [2~次形式の定義、ステップ1・2、手が止まりやすいところ、確認問題5.1(1)・5.3(1)]),
  ([主軸変換で、2次形式を2乗の和に直せる], [ステップ3、主軸変換の定義、図5.1、確認問題5.1・5.4]),
  ([正定値かどうかを判定し、つり合いの安定と結びつけられる], [正定値の定義、ステップ4・5、図5.2、よくある誤解、確認問題5.2〜5.4]),
)

#nextsec([第6節　連立微分方程式と行列])[
  次の節では、たがいに影響しながら変わる量を、微分方程式 $bold(x)' = A bold(x)$（$'$ は時刻での微分）で表し、対角化で、ばらばらの方程式に分けて解きます。
]
