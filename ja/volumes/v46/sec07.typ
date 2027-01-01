#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：j と k を合わせた j' の範囲を、矢印の長さのたとえで描く。
// 原点 Oから長さ j の矢印（青）、その先を中心に半径 k の円（橙の破線）。円の上の点までの距離（緑）は |j − k| から j + k。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let jl = 2.4
  let kl = 1.1
  let A = (jl, 0)
  circle(A, radius: kl, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), A, stroke: 1.3pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  let th = 65deg
  let P = (jl + kl * calc.cos(th), kl * calc.sin(th))
  line(A, P, stroke: 1.3pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line((0, 0), P, stroke: 1.3pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.12, 0), anchor: "east", lab(size: 8pt)[O])
  content((0.65, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$j$])
  content((jl + 0.5 * kl * calc.cos(th) + 0.25, 0.5 * kl * calc.sin(th)), anchor: "west", lab(size: 8pt, fill: c.orange)[$k$])
  content((0.5 * (jl + kl * calc.cos(th)) - 0.1, 0.5 * kl * calc.sin(th) + 0.12), anchor: "south-east", lab(size: 8pt, fill: c.green)[$j'$])
  // いちばん近い点と遠い点
  circle((jl - kl, 0), radius: 0.06, fill: c.red, stroke: none)
  circle((jl + kl, 0), radius: 0.06, fill: c.red, stroke: none)
  content((jl - kl - 0.25, -1.3), anchor: "north", lab(size: 7.5pt, fill: c.red)[Oから$|j - k|$])
  content((jl + kl + 0.25, -1.3), anchor: "north", lab(size: 7.5pt, fill: c.red)[Oから$j + k$])
  line((jl - kl, -0.1), (jl - kl - 0.235, -1.18), stroke: 0.4pt + c.red)
  line((jl + kl, -0.1), (jl + kl + 0.235, -1.18), stroke: 0.4pt + c.red)
})

// 図7.2：j = 1/2 から j' = 3/2 への遷移の強さ（|CG|² の比）。下の準位 m = ±1/2、上の準位 m' = ±1/2, ±3/2。
// 線の太さが強さに比例。q = +1 は橙、q = 0 は緑、q = −1 は青。数字は 1/3 を単位にした強さ。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xs = (-1.5, -0.5, 0.5, 1.5).map(v => v * 1.4)
  let yu = 2.5
  let yl = 0
  for (i, x) in xs.enumerate() {
    line((x - 0.42, yu), (x + 0.42, yu), stroke: 1.2pt + c.ink)
    content((x, yu + 0.12), anchor: "south", lab(size: 7.5pt)[#(("−3/2", "−1/2", "1/2", "3/2").at(i))])
  }
  for i in (1, 2) {
    let x = xs.at(i)
    line((x - 0.42, yl), (x + 0.42, yl), stroke: 1.2pt + c.ink)
    content((x, yl - 0.12), anchor: "north", lab(size: 7.5pt)[#(("", "−1/2", "1/2", "").at(i))])
  }
  content((xs.at(3) + 0.6, yu), anchor: "west", lab(size: 8pt)[$j' = 3 slash 2$（$m'$）])
  content((xs.at(2) + 0.6, yl), anchor: "west", lab(size: 8pt)[$j = 1 slash 2$（$m$）])
  let col(q) = if q == 1 { c.orange } else if q == 0 { c.green } else { c.blue }
  // (下の m の位置, 上の m' の位置, q, 強さ, 数字を置く位置 t, 数字を置く側 ±1)
  let arrows = ((2, 3, 1, 3, 0.4, 1), (2, 2, 0, 2, 0.4, 1), (2, 1, -1, 1, 0.9, 1), (1, 0, -1, 3, 0.4, -1), (1, 1, 0, 2, 0.4, -1), (1, 2, 1, 1, 0.9, -1))
  for (a, b, q, s, t, side) in arrows {
    let cross = s == 1
    let x0 = xs.at(a) + (if q == 0 { 0 } else { 0.12 * q })
    let x1 = xs.at(b) - (if cross { 0.12 * q } else { 0 })
    line((x0, yl + 0.06), (x1, yu - 0.06), stroke: (0.6 * s) * 1pt + col(q), mark: (end: "stealth", fill: col(q), scale: 0.35 + 0.08 * s))
    let lx = x0 + t * (x1 - x0)
    let ly = yl + 0.06 + t * (yu - 0.12)
    let dx = 0.16 * side
    content((lx + dx, ly), anchor: if side > 0 { "west" } else { "east" }, lab(size: 8pt, fill: col(q))[#s])
  }
  line((3.6, 1.7), (4.0, 1.7), stroke: 1.2pt + c.orange)
  content((4.1, 1.7), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$q = +1$])
  line((3.6, 1.3), (4.0, 1.3), stroke: 1.2pt + c.green)
  content((4.1, 1.3), anchor: "west", lab(size: 7.5pt, fill: c.green)[$q = 0$])
  line((3.6, 0.9), (4.0, 0.9), stroke: 1.2pt + c.blue)
  content((4.1, 0.9), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$q = -1$])
})

#opener(no: 7, title: [対称性と選択則], subtitle: [行列要素は、向きで決まる部分と、向きによらない1~つの数に分かれる])

#goals(time: [90〜110分],
  [回転で状態と同じように変わる#strong[既約テンソル演算子]を、交換関係で定義できる],
  [#strong[ウィグナー-エッカルトの定理]を導き、行列要素の比を求められる],
  [定理から選択則と射影定理を導き、ランデのg因子を一般に求められる],
)

#prereq[#box[第6節]（回転群の既約表現）、#box[第42巻]#sym.wj;#box[第6節]（クレブシュ-ゴルダン係数）、#box[第44巻]#sym.wj;#box[第3節]（選択則）、#box[第43巻]#sym.wj;#box[第6節]（ゼーマン効果）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第44巻]#sym.wj;#box[第3節]では、水素原子の波動関数の積分から、光の吸収と放出の選択則を導きました。同じ筋の規則は、波動関数がわからない多電子原子でも原子核でも成り立ちます。

選択則が、回転と空間の反転の対称性で決まるからです。この節では、行列要素が「向きで決まる部分」と「向きによらない1~つの数」の積に分かれることを示し、選択則とランデのg因子を対称性から導きます。

#recall(src: [#box[第6節]、#box[第41巻]#sym.wj;#box[第3節]、#box[第42巻]#sym.wj;#box[第6節]、#box[第44巻]#sym.wj;#box[第3節]、#box[第43巻]#sym.wj;#box[第6節]])[
  - 回転群の既約表現（#box[第6節]、#box[第41巻]#sym.wj;#box[第3節]）：$2 j + 1$~個の状態$|j, m chevron.r$は回転で混ざり合い、$hat(J)_z |j, m chevron.r = m ℏ |j, m chevron.r$と
    $ hat(J)_plus.minus |j, m chevron.r = ℏ sqrt((j minus.plus m)(j plus.minus m + 1)) thin |j, m plus.minus 1 chevron.r $
  - クレブシュ-ゴルダン係数（#box[第42巻]#sym.wj;#box[第6節]）：積の状態$|m_1 chevron.r |m_2 chevron.r$を係数$chevron.l j_1 m_1 thin j_2 m_2|J M chevron.r$で重ねて$|J, M chevron.r$を作ります。係数は実数で、$M = m_1 + m_2$、#h(1.2pt)$abs(j_1 - j_2) <= J <= j_1 + j_2$を満たさなければ0になり、同じ係数で積の状態に戻せます。
  - 選択則（#box[第44巻]#sym.wj;#box[第3節]）：電気双極子遷移は$Delta l = plus.minus 1$、$Delta m = 0, plus.minus 1$のときだけ起きます。$l' = l$が除かれるのは、空間を反転すると$Y_(l m)$が$(-1)^l$~倍になるからです。
  - ランデのg因子（#box[第43巻]#sym.wj;#box[第6節]）：弱い磁場$B$のエネルギーは$(mu_"B" B slash ℏ)(hat(J)_z + hat(S)_z)$で、$j$の準位は$g_J mu_"B" B m$と分かれます。$g_J$の式は$s = 1 slash 2$で導きました。
]

#part[回転で、状態と同じように変わる演算子]

#step(1, [演算子を回す])[
  状態を回転演算子$hat(U) = ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)$で回すと、演算子$hat(A)$の期待値は$chevron.l psi|hat(U)^dagger hat(A) hat(U)|psi chevron.r$になります。位置の期待値は、状態といっしょに回転$R$で回るので
  $ hat(U)^dagger hat(r)_a hat(U) = sum_b R_(a b) hat(r)_b $
  です。$z$#sym.wj;軸のまわりの小さな角$epsilon$では$hat(U) approx 1 - ii epsilon hat(J)_z slash ℏ$で、$x$#sym.wj;成分の両辺は
  $ hat(x) + (ii epsilon) / ℏ [hat(J)_z, hat(x)] = hat(x) - epsilon hat(y) $
  です。$[hat(J)_z, hat(x)] = ii ℏ hat(y)$で、#box[第41巻]#sym.wj;#box[第2節]で確かめた$[hat(L)_z, hat(x)] = ii ℏ hat(y)$と同じです。どの成分でも
  $ [hat(J)_a, hat(V)_b] = ii ℏ sum_c epsilon_(a b c) hat(V)_c $
  となる3~つの演算子の組を、ベクトル演算子と呼びます。$hat(bold(r))$、$hat(bold(p))$、$hat(bold(L))$、$hat(bold(S))$、$hat(bold(J))$はどれもベクトル演算子です。

  $hat(bold(J))$のすべての成分と交換する演算子（回転対称なハミルトニアンなど）は、回しても変わらないので、スカラー演算子と呼びます。
]

#step(2, [ベクトル演算子の球成分])[
  ベクトル演算子から、次の3~つを作ります（球成分）。
  $ hat(V)_(+1) = -(hat(V)_x + ii hat(V)_y) / sqrt(2), quad hat(V)_0 = hat(V)_z, quad hat(V)_(-1) = (hat(V)_x - ii hat(V)_y) / sqrt(2) $
  交換関係から、たとえば$[hat(J)_z, hat(V)_x plus.minus ii hat(V)_y] = ii ℏ hat(V)_y plus.minus ℏ hat(V)_x = plus.minus ℏ (hat(V)_x plus.minus ii hat(V)_y)$です。また
  $ [hat(J)_+, hat(V)_z] = [hat(J)_x, hat(V)_z] + ii [hat(J)_y, hat(V)_z] = -ii ℏ hat(V)_y - ℏ hat(V)_x = sqrt(2) ℏ hat(V)_(+1) $
  です。ほかも同じように計算すると、次のようになります。
  $ [hat(J)_z, hat(V)_q] = q ℏ hat(V)_q, quad [hat(J)_plus.minus, hat(V)_q] = ℏ sqrt((1 minus.plus q)(2 plus.minus q)) thin hat(V)_(q plus.minus 1) $
  これは、$hat(J)_z$と$hat(J)_plus.minus$が状態$|1, q chevron.r$にはたらく規則と同じです。
]

#definition(title: [定義　既約テンソル演算子])[
  $2 k + 1$~個の演算子$hat(T)_q^k$（$q = -k, dots, k$）が
  $ [hat(J)_z, hat(T)_q^k] = q ℏ hat(T)_q^k, quad [hat(J)_plus.minus, hat(T)_q^k] = ℏ sqrt((k minus.plus q)(k plus.minus q + 1)) hat(T)_(q plus.minus 1)^k $
  を満たすとき、階数$k$の#strong[既約テンソル演算子]（irreducible tensor operator）と呼びます。

  回転で、状態$|k, q chevron.r$と同じように変わる演算子です。$k = 0$はスカラー演算子、$k = 1$はベクトル演算子の球成分です。
]

#readeq[
  - #strong[関数を掛ける演算子]：$hat(L)_a$は微分なので、関数$f(bold(r))$を掛ける演算子との交換子は、$hat(L)_a f$という関数を掛ける演算子です（スピンの部分とは交換するので、$hat(J)_a$でも同じです）。球面調和関数に$r^k$を掛けた$r^k Y_(k q)$は、$hat(L)_plus.minus$で$q$が上げ下げされるので、階数$k$の既約テンソル演算子です。$k = 1$は$hat(r)_q$に比例し、$k = 2$、$q = 0$は$3 z^2 - r^2$に比例して、電荷の分布の4~重極モーメントを表します。
]

#part[ウィグナー-エッカルトの定理]

#step(3, [$hat(T)_q^k |j, m chevron.r$は積の状態のようにふるまう])[
  $hat(J)_z hat(T) = hat(T) hat(J)_z + [hat(J)_z, hat(T)]$なので、$hat(J)_z hat(T)_q^k |j, m chevron.r = (m + q) ℏ thin hat(T)_q^k |j, m chevron.r$です。同じように
  $ hat(J)_plus.minus hat(T)_q^k |j, m chevron.r = hat(T)_q^k (hat(J)_plus.minus |j, m chevron.r) + [hat(J)_plus.minus, hat(T)_q^k] |j, m chevron.r $
  で、第1項は$m$を、第2項は$q$を1~つずらします。これは、積の状態$|j, m chevron.r |k, q chevron.r$に$hat(J)_plus.minus^((1)) + hat(J)_plus.minus^((2))$がはたらく規則と同じです。

  つまり、積の状態に$hat(J)$をはたらかせてから$|j, m chevron.r |k, q chevron.r$を$hat(T)_q^k |j, m chevron.r$に置きかえても、置きかえてからはたらかせても、同じ結果になります。
]

#step(4, [クレブシュ-ゴルダン係数で組み直す])[
  積の状態から$|J, M chevron.r$を作るのと同じ係数で、次の状態を作ります。
  $ |Phi_(J, M) chevron.r = sum_(m, q) chevron.l j m thin k q|J M chevron.r thin hat(T)_q^k |j, m chevron.r $
  ステップ3から、$hat(J)_z$と$hat(J)_plus.minus$は$|Phi_(J, M) chevron.r$に、#h(1.2pt)$|J, M chevron.r$と同じ規則ではたらきます（#h(1.2pt)$|Phi_(J, M) chevron.r$は0のこともあり、規格化されているとは限りません）。

  $hat(J)^2 = hat(J)_- hat(J)_+ + hat(J)_z^2 + ℏ hat(J)_z$なので、$hat(J)^2 |Phi_(J, M) chevron.r = J (J + 1) ℏ^2 |Phi_(J, M) chevron.r$です。エルミート演算子の固有値が違う状態は直交するので、#h(1.2pt)$chevron.l j', m'|Phi_(J, M) chevron.r$は、$J = j'$、$M = m'$のときしか0でない値をとれません。さらに
  $ chevron.l j', m' + 1|hat(J)_+|Phi_(j', m') chevron.r & = ℏ sqrt((j' - m')(j' + m' + 1)) thin chevron.l j', m' + 1|Phi_(j', m' + 1) chevron.r \
  & = ℏ sqrt((j' + m' + 1)(j' - m')) thin chevron.l j', m'|Phi_(j', m') chevron.r $
  です。1~行めは$hat(J)_+$を右の状態に、2~行めは$hat(J)_+^dagger = hat(J)_-$として左の状態にはたらかせました。係数が同じなので、#h(1.2pt)$chevron.l j', m'|Phi_(j', m') chevron.r$は$m'$によりません。

  最後に、逆の関係$hat(T)_q^k |j, m chevron.r = sum_J chevron.l j m thin k q|J M chevron.r thin |Phi_(J, M) chevron.r$と$chevron.l j', m'|$の内積をとると、和の中で残るのは$J = j'$の項$chevron.l j m thin k q|j' m' chevron.r thin chevron.l j', m'|Phi_(j', m') chevron.r$だけです。この$m'$によらない$chevron.l j', m'|Phi_(j', m') chevron.r$を、換算行列要素（reduced matrix element）と呼び、#h(1.2pt)$chevron.l j'||T^k||j chevron.r$と書きます。
]

#theorem(title: [ウィグナー-エッカルトの定理])[
  階数$k$の既約テンソル演算子の行列要素は
  $ chevron.l j', m'|hat(T)_q^k|j, m chevron.r = chevron.l j m thin k q|j' m' chevron.r thin chevron.l j'||T^k||j chevron.r $
  と書けます。$m$、$m'$、$q$によるのはクレブシュ-ゴルダン係数だけで、#strong[換算行列要素] $chevron.l j'||T^k||j chevron.r$は$m$、$m'$、$q$によらない1~つの数です。

  これを#strong[ウィグナー-エッカルトの定理]（Wigner-Eckart theorem）と呼びます。

  状態にエネルギーなどほかの量子数がついていてもかまいません（換算行列要素は、それらにはよります）。
]

#readeq[
  - #strong[向きと中身]：クレブシュ-ゴルダン係数は、回転の対称性だけで決まる「向きの部分」です。換算行列要素は、波動関数の中身で決まる「大きさ」です。同じ$j$、$k$、$j'$の行列要素は、すべて1~つの数で決まります。
  - #strong[0になる組]：クレブシュ-ゴルダン係数は、$m' != m + q$のときと、$j'$が$abs(j - k)$から$j + k$の範囲に入らないときに、かならず0です（図7.1）。範囲の中でも、$j = k = j' = 1$、$m = q = m' = 0$の係数のように0になることがあります。
]

#zu("7.1", fig71, [$j$と$k$を合わせた$j'$の範囲を、矢印の長さにたとえた図。円の上の点までの距離は$abs(j - k)$から$j + k$まで。量子力学では、その間の、1ずつ違う値をとる。])

#part[選択則と射影定理]

#step(5, [選択則])[
  電気双極子遷移の行列要素$chevron.l f|hat(r)_q|i chevron.r$は、$k = 1$の場合です。定理から、0でないのは
  $ Delta m = m' - m = q = 0, plus.minus 1, quad j' = j - 1, j, j + 1 quad (j = j' = 0 med "は除く") $
  のときだけです。$j = 0$から$j' = 0$が除かれるのは、0と1を合わせても0にはならず、#h(1.2pt)$chevron.l 0 0 thin 1 q|0 0 chevron.r = 0$だからです。

  この規則は、電子がいくつあっても、原子核でも成り立ちます。さらに、$hat(bold(r))$は空間の反転で符号を変えるので、状態の偶奇も変わらなければなりません。

  1~つの電子の軌道では、$j$を$l$として$l' = l, l plus.minus 1$のうち、偶奇で$l' = l$が除かれ、#box[第44巻]の$Delta l = plus.minus 1$が出てきます。

  期待値（$j' = j$）にも同じことが言えます。4~重極モーメント（$k = 2$）の期待値は、$j$が$abs(j - 2)$から$j + 2$の範囲に入る、つまり$j >= 1$でないと0です。

  スピン$1 slash 2$の陽子は4~重極モーメントをもちませんが、$j = 1$の重陽子は約$0.286$~$e dot "fm"^2$の4~重極モーメントをもちます。
]

#example("read-7",split:false,title: [遷移の強さの比])[
  $j = 1 slash 2$の準位から$j' = 3 slash 2$の準位への遷移で、$m = 1 slash 2$から出る3~つの遷移の強さ$abs(chevron.l 3 slash 2\, m'|hat(r)_q|1 slash 2\, 1 slash 2 chevron.r)^2$の比を求めます。定理から、比は$chevron.l 1 slash 2 thin 1 slash 2 thin 1 q|3 slash 2 thin m' chevron.r^2$の比です。

  $|3 slash 2, 3 slash 2 chevron.r = |1 slash 2 chevron.r |1, 1 chevron.r$の両辺に$hat(J)_- = hat(J)_-^((1)) + hat(J)_-^((2))$をはたらかせると
  $ sqrt(3) ℏ thin |3 slash 2, 1 slash 2 chevron.r = ℏ thin lr(|-1 slash 2 chevron.r) |1, 1 chevron.r + sqrt(2) ℏ thin |1 slash 2 chevron.r |1, 0 chevron.r $
  なので
  $ |3 slash 2, 1 slash 2 chevron.r = sqrt(1 / 3) thin lr(|-1 slash 2 chevron.r) |1, 1 chevron.r + sqrt(2 / 3) thin |1 slash 2 chevron.r |1, 0 chevron.r $
  です。もう1回$hat(J)_-$をはたらかせると（左辺は$2 ℏ |3 slash 2, -1 slash 2 chevron.r$#h(1.2pt)）
  $ |3 slash 2, -1 slash 2 chevron.r = sqrt(2 / 3) thin lr(|-1 slash 2 chevron.r) |1, 0 chevron.r + sqrt(1 / 3) thin |1 slash 2 chevron.r |1, -1 chevron.r $
  です。#h(1.2pt)$|1 slash 2 chevron.r$を含む項の係数から、$q = +1, 0, -1$の強さの比は$1 : 2 slash 3 : 1 slash 3 = 3 : 2 : 1$です（図7.2）。この比は、原子の種類にも換算行列要素の値にもよりません。
]

#zu("7.2", fig72, [$j = 1 slash 2$から$j' = 3 slash 2$への遷移の強さ（数字は$1 slash 3$を単位にした、クレブシュ-ゴルダン係数の2~乗。線の太さが強さに比例）。どちらの$m$から出ても、強さの合計は同じ。])

#step(6, [射影定理])[
  $j' = j$（$j != 0$）のとき、ベクトル演算子$hat(bold(V))$の行列要素と、$hat(bold(J))$（これもベクトル演算子）の行列要素は、同じクレブシュ-ゴルダン係数をもつので比例します。

  $x$、$y$、$z$の成分は球成分の組み合わせなので、成分ごとに$chevron.l j, m'|hat(V)_a|j, m chevron.r = c chevron.l j, m'|hat(J)_a|j, m chevron.r$で、$c$は$m$、$m'$によりません。

  $hat(J)_a$は$j$もほかの量子数も変えないので、$hat(bold(V)) dot hat(bold(J)) = sum_a hat(V)_a hat(J)_a$の期待値は$c chevron.l hat(bold(J)) dot hat(bold(J)) chevron.r = c thin j (j + 1) ℏ^2$です。したがって
  $ chevron.l j, m|hat(V)_z|j, m chevron.r = (chevron.l hat(bold(V)) dot hat(bold(J)) chevron.r) / (j (j + 1) ℏ^2) m ℏ $
  です。同じ$j$の状態の中では、$hat(bold(V))$は$hat(bold(J))$の向きへの射影のようにふるまいます。これを射影定理（projection theorem）と呼びます。
]

#example("read-8",split:false,title: [ランデのg因子を一般の$L$、$S$、$J$で求める])[
  多電子原子で、全体の軌道角運動量$L$、スピン$S$、角運動量$J$が決まった状態を考えます。磁場のエネルギーは$(mu_"B" B slash ℏ)(hat(J)_z + hat(S)_z)$です。

  $hat(bold(V)) = hat(bold(S))$に射影定理を使います。$hat(bold(L)) = hat(bold(J)) - hat(bold(S))$の2~乗は$hat(bold(L))^2 = hat(bold(J))^2 - 2 hat(bold(S)) dot hat(bold(J)) + hat(bold(S))^2$なので（$hat(J)_a$と$hat(S)_a$は交換します）
  $ chevron.l hat(bold(S)) dot hat(bold(J)) chevron.r = ℏ^2 / 2 (J (J + 1) + S (S + 1) - L (L + 1)) $
  です。したがって$chevron.l S_z chevron.r = m ℏ (J (J + 1) + S (S + 1) - L (L + 1)) slash (2 J (J + 1))$で
  $ E = g_J mu_"B" B m, quad g_J = 1 + (J (J + 1) + S (S + 1) - L (L + 1)) / (2 J (J + 1)) $
  です。#box[第43巻]で$s = 1 slash 2$から求めた式が、電子がいくつあっても成り立ちます。
]

#stuck[
  #qa(
    [換算行列要素の定義が、本によって違うのはなぜですか。],
    [クレブシュ-ゴルダン係数の並べ方や、#h(1.2pt)$sqrt(2 j' + 1)$を外に出すかどうかで、本ごとに定義が少しずつ違います。違うのは全体にかかる定数や符号だけで、行列要素の比や選択則は変わりません。比べるときは、その本の定理の式を確かめましょう。],
  )
]

#misread[
  「ウィグナー-エッカルトの定理があれば、行列要素はすべて計算できる」は誤りです。定理が決めるのは、行列要素の比と、0になる組です。

  換算行列要素そのものは、波動関数から計算するか、測って決めるしかありません。
]

#summary[行列要素は、クレブシュ-ゴルダン係数と換算行列要素の積です。\ 係数が0の組から選択則が、$j' = j$から射影定理とランデのg因子が出ます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  ベクトル演算子と既約テンソル演算子を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[hat(L)_z, hat(x)] = ii ℏ hat(y)$、$[hat(L)_z, hat(y)] = -ii ℏ hat(x)$を使って、$[hat(L)_z, hat(x) plus.minus ii hat(y)] = plus.minus ℏ (hat(x) plus.minus ii hat(y))$を示しなさい。],
    [(2)　ベクトル演算子の交換関係から、$[hat(J)_-, hat(V)_0] = sqrt(2) ℏ hat(V)_(-1)$を示しなさい。],
    [(3)　スカラー演算子（$k = 0$）の行列要素$chevron.l j', m'|hat(T)_0^0|j, m chevron.r$は、$j' = j$、$m' = m$を満たさなければ0になり、その値は$m$によらないことを、定理を使わずに、角運動量との交換関係から示しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  選択則を、定理から読みとります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電気双極子遷移で、$j = 0$、$1 slash 2$、$2$の準位から行ける$j'$をそれぞれ答えなさい。],
    [(2)　$k = 2$で、空間の反転で符号を変えない演算子による遷移（電気4~重極遷移）で、軌道$l = 0$と$l = 1$からそれぞれ行ける$l'$を答えなさい。],
    [(3)　水素の2sから1sへ光を1~つ出して移る遷移は、電気双極子遷移でも電気4~重極遷移でも起きないことを説明しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  行列要素の比を求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$j = 1$の状態で$chevron.l 1, 1|hat(V)_z|1, 1 chevron.r = a$のとき、#h(1.2pt)$chevron.l 1, 0|hat(V)_z|1, 0 chevron.r$と$chevron.l 1, -1|hat(V)_z|1, -1 chevron.r$を求めなさい。],
    [(2)　$L = 1$、$S = 1$の原子の準位$J = 2$と$J = 1$のランデのg因子を求めなさい。],
    [(3)　階数1の演算子による$j=1 slash 2$から$j'=3 slash 2$への遷移で、各球成分の強さをクレブシュ-ゴルダン係数の絶対値の2~乗で比べます。$m = -1 slash 2$から出る3~つの遷移の強さの比を求め、合計が$m = 1 slash 2$のときと同じになることを確かめなさい。],
  )
]

#deepdive[
  重陽子の4~重極モーメントは、2~つの核子の相対運動が$l = 0$の状態だけでなく、$l = 2$の状態も少し混ざっていることを示しています。

  核子のあいだの力が、スピンの向きと位置の向きの関係による部分をもつからです（#box[第56巻]#sym.wj;#box[第4節]「重陽子」）。

  同じ考え方は回転以外の群でも使え、#box[第8節]のSU(3)では、粒子の質量のあいだの関係が導かれます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([既約テンソル演算子を交換関係で定義し、ベクトル演算子の球成分を作れる], [ステップ1・2、定義（既約テンソル演算子）、式を読む（1~つめ）、確認問題7.1(1)(2)]),
  ([ウィグナー-エッカルトの定理を導き、行列要素の比を求められる], [ステップ3・4、定理（ウィグナー-エッカルトの定理）、#study-ref("read-7")[解説例「遷移の強さの比」]、図7.2、手が止まりやすいところ、よくある誤解、確認問題7.1(3)・7.3(3)]),
  ([定理から選択則と射影定理を導き、ランデのg因子を求められる], [ステップ5・6、図7.1、#study-ref("read-8")[解説例「ランデのg因子を一般の$L$、$S$、$J$で求める」]、確認問題7.2・7.3(1)(2)]),
)

#nextsec([第8節　SU(3)と多重項])[
  回転の群SU(2)を、3~つの成分をもつSU(3)に広げます。u、d、sの3~種類のクォークの組み合わせを、表現の直積の分解で数え、陽子や中性子の仲間（8~重項）や、$Omega^-$#h(1.2pt);を予言した10~重項が現れるようすを見ます。
]
]
