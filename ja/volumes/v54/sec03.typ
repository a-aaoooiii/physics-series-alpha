#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：1~次元の鎖のマグノンの分散関係 ε_k = 4JS(1 − cos ka)（青）と、k が小さいときの近似 2JSa²k²（橙の破線）。
// 点は 12 個のスピンの輪で許される波数。点線は 4JS（1つ下げた状態の期待値、帯のまん中）と 8JS（いちばん上）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 0.30
  let st = (paint: c.sub, thickness: 0.5pt)
  let PI = calc.pi
  line((-3.6 * sx, 0), (3.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 9.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.7 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$k$])
  content((0, 9.4 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$epsilon_k$])
  for (lv, t) in ((4, [$4 J S$]), (8, [$8 J S$])) {
    line((-PI * sx, lv * sy), (PI * sx, lv * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((-PI * sx - 0.06, lv * sy), anchor: "east", lab(size: 7pt, fill: c.sub, t))
  }
  let pts = range(0, 121).map(i => {
    let x = -PI + 2 * PI * i / 120
    (x * sx, 4 * (1 - calc.cos(x)) * sy)
  })
  line(..pts, stroke: 1.0pt + c.blue)
  let xm = calc.sqrt(8.8 / 2)
  let qp = range(0, 61).map(i => {
    let x = -xm + 2 * xm * i / 60
    (x * sx, 2 * x * x * sy)
  })
  line(..qp, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  for m in range(-5, 7) {
    let x = 2 * PI * m / 12
    circle((x * sx, 4 * (1 - calc.cos(x)) * sy), radius: 0.045, fill: c.blue, stroke: none)
  }
  for (x, t) in ((-PI, [$-pi slash a$]), (PI, [$pi slash a$])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub, t))
  }
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[$0$])
  content((PI * sx + 0.08, 8 * sy - 0.22), anchor: "west", lab(size: 7pt, fill: c.blue)[$4 J S (1 - cos k a)$])
  content((-xm * sx, 8.8 * sy + 0.04), anchor: "south", lab(size: 7pt, fill: c.orange)[$2 J S a^2 k^2$])
})

// 図3.2：スピン波の古典的な姿（10 個で1波長）。(a) 斜め横から：どの矢印も z 軸のまわりを少し傾いて回り（破線の円）、
// 回る角度がとなりと 2π/10 ずつずれている。(b) 上から：矢印の横向きの成分。先端を結ぶ線（橙）が波になる。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 0.62
  let nn = 10
  let rho = 0.23
  let f = 0.34
  let H = 1.05
  for j in range(nn + 1) {
    let x = dx * j
    let ph = 2 * calc.pi * j / nn
    circle((x, H), radius: (rho, f * rho), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    circle((x, 0), radius: 0.05, fill: c.sub, stroke: none)
    arr((x, 0), (x + rho * calc.cos(ph), H + f * rho * calc.sin(ph)), color: c.blue, w: 0.9pt, s: 0.45)
  }
  let tip = range(0, 101).map(i => {
    let s = nn * i / 100
    let ph = 2 * calc.pi * s / nn
    (dx * s + rho * calc.cos(ph), H + f * rho * calc.sin(ph))
  })
  line(..tip, stroke: (paint: c.orange, thickness: 0.6pt))
  content((-0.4, H / 2), anchor: "east", lab(size: 7.5pt)[(a)])
  let Y = -0.85
  for j in range(nn + 1) {
    let x = dx * j
    let ph = 2 * calc.pi * j / nn
    circle((x, Y), radius: 0.05, fill: c.sub, stroke: none)
    arr((x, Y), (x + rho * calc.cos(ph), Y + rho * calc.sin(ph)), color: c.blue, w: 0.9pt, s: 0.45)
  }
  let tip2 = range(0, 101).map(i => {
    let s = nn * i / 100
    let ph = 2 * calc.pi * s / nn
    (dx * s + rho * calc.cos(ph), Y + rho * calc.sin(ph))
  })
  line(..tip2, stroke: (paint: c.orange, thickness: 0.6pt))
  content((-0.4, Y), anchor: "east", lab(size: 7.5pt)[(b)])
  let Yl = Y - 0.55
  line((0, Yl), (dx * nn, Yl), stroke: 0.5pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((dx * nn / 2, Yl - 0.08), anchor: "north", lab(size: 7pt, fill: c.sub)[1波長])
})

// 図3.3：単純立方格子（S = 1/2）の磁化の減り方 1 − M/M(0)。青：ブロッホの法則 2ζ(3/2)(k_BT/(4πJ))^(3/2)
// （D = Ja²、n = 1/a³）。橙：平均場近似 m = tanh(3mJ/(k_BT))（k_BT_C = 3J）。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.0
  let sy = 25.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 0.135 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$k_"B" T slash J$])
  content((0, 0.135 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$1 - M slash M(0)$])
  for (x, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub, t))
  }
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  for (y, t) in ((0.05, [0.05]), (0.10, [0.10])) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 7pt, fill: c.sub, t))
  }
  let sw = range(0, 101).map(i => {
    let t = i / 100
    (t * sx, 2 * 2.612 * calc.pow(t / (4 * calc.pi), 1.5) * sy)
  })
  line(..sw, stroke: 1.0pt + c.blue)
  let mf = range(1, 101).map(i => {
    let t = i / 100
    let m = 1.0
    for k in range(80) { m = calc.tanh(3 * m / t) }
    (t * sx, (1 - m) * sy)
  })
  line((0, 0), ..mf, stroke: 1.0pt + c.orange)
  content((0.5 * sx, 0.07 * sy), anchor: "east", lab(size: 7pt, fill: c.blue)[スピン波])
  content((0.5 * sx, 0.012 * sy), anchor: "south-west", lab(size: 7pt, fill: c.orange)[平均場近似])
})

#opener(no: 3, title: [スピン波], subtitle: [そろったスピンのずれは、波になって結晶を伝わる])

#goals(time: [80〜100分],
  [強磁性のハイゼンベルク模型で、すべてのスピンがそろった状態がいちばん低いことを示し、スピンを1~つ下げた状態の移り方と、波数の決まった重ね合わせから、スピン波の分散関係を導ける],
  [#strong[マグノン]を準粒子として説明し、1~つのマグノンが結晶全体の磁気モーメントを$g mu_"B"$だけ減らすことを説明できる],
  [マグノンの数をボース分布で数え、低温の磁化の減り方が$T^(3 slash 2)$に比例すること（ブロッホの法則）を導ける],
)

#prereq[#box[第2節]（ハイゼンベルク模型）、#box[第41巻第3節]（昇降演算子）、#box[第42巻第5節]（角運動量の合成）、#box[第52巻第6節]（フォノン、準粒子）、#box[第45巻第3節]・#box[第7節]（波数の点の数え方、ボース-アインシュタイン凝縮）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]の平均場近似では、キュリー温度よりずっと低い温度で、磁化はほとんど減りませんでした（$S = 1 slash 2$では$1 - m approx 2 ee^(-2 T_"C" slash T)$）。

平均場近似では、まわりのスピンを平均の値でおきかえるので、スピンの向きをずらすには、1~つのスピンを交換の磁場にさからって裏返すしかなく、$2 k_"B" T_"C"$ほどのエネルギーがかかるからです。

ところが、実際の強磁性体では低温で磁化の減少量が$T^(3 slash 2)$に比例します。多数のスピンが少しずつ傾いて波を作ると、スピンを1つだけ裏返すよりもずっと小さなエネルギーで磁化が減ります。

この節では、#box[第52巻第6節]で格子振動をフォノンとして扱ったのと同じ考え方で、スピンのずれの波（スピン波）とその量子（マグノン）を導き、磁化の減り方を求めます。

#recall(src: [#box[第2節]、#box[第41巻第3節]、#box[第42巻第5節]、#box[第52巻第6節]、#box[第45巻第3節]・#box[第7節]])[
  - ハイゼンベルク模型（#box[第2節]）：$hat(H) = -(2 J slash ℏ^2) sum_(chevron.l i j chevron.r) hat(bold(S))_i dot hat(bold(S))_j$で、$J > 0$ならとなりのスピンが同じ向きのとき低くなります（強磁性）。#h(1.2pt)$sum_(chevron.l i j chevron.r)$はとなり合う組の和で、どの組も1~回だけ数えます。
  - 昇降演算子（#box[第41巻第3節]）：$hat(S)_plus.minus = hat(S)_x plus.minus ii hat(S)_y$は$hat(S)_z$の値を$ℏ$だけ上げ下げし、$hat(S)_plus.minus |S, m chevron.r = ℏ sqrt((S minus.plus m)(S plus.minus m + 1)) |S, m plus.minus 1 chevron.r$です。交換関係だけから導いた式なので、大きさ$S$のスピンにもそのまま使えます。いちばん上の状態では$hat(S)_+ |S, S chevron.r = 0$です。
  - 2~つのスピンの積（#box[第42巻第5節]）：$hat(bold(S))_1 dot hat(bold(S))_2 = hat(S)_(1 z) hat(S)_(2 z) + (hat(S)_(1 +) hat(S)_(2 -) + hat(S)_(1 -) hat(S)_(2 +)) slash 2$です。合計のスピン$hat(bold(S)) = hat(bold(S))_1 + hat(bold(S))_2$を使うと$hat(bold(S))_1 dot hat(bold(S))_2 = (hat(S)^2 - hat(S)_1^2 - hat(S)_2^2) slash 2$で、$hat(S)^2$の固有値は$S_"合" (S_"合" + 1) ℏ^2$です。合計の大きさ$S_"合"$は、合成の規則から$2 S, 2 S - 1, dots, 0$のどれかです。
  - フォノンと準粒子（#box[第52巻第6節]）：$N$~個の原子を輪のようにつないだ列では、波数は$k = 2 pi m slash (N a)$（$m$は整数）に限られ、基準振動のエネルギーのかたまりをフォノンと呼びました。熱平衡のフォノンの数は、化学ポテンシャルが0のボース分布$chevron.l n_k chevron.r = 1 slash (ee^(ℏ omega_k slash (k_"B" T)) - 1)$です。たくさんの粒子が結びついた系の集団の運動を量子化して現れ、決まったエネルギーと、運動量のようにふるまう量をもって、粒子のようにふるまうものを準粒子と呼びました。
  - 波数の点と積分（#box[第45巻第3節]・#box[第7節]）：体積$V$の箱では、波数の点は$(2 pi)^3 slash V$の体積ごとに1~つあります。また$integral_0^infinity x^(1 slash 2) slash (ee^x - 1) dif x = (sqrt(pi) slash 2) zeta(3 slash 2)$、$zeta(3 slash 2) approx 2.612$です。
]

#part[そろった状態と、1~つのスピンのずれ]

#step(1, [すべてそろった状態が、いちばん低い])[
  $J > 0$とし、磁場はかけません。$N$~個のスピンがすべて$hat(S)_z = S ℏ$の状態を$|0 chevron.r$と書きます（磁場がなければ、そろう向きはどれでも同じなので、その向きを$z$#sym.wj;軸にとります）。となり合う組の積を、昇降演算子で
  $ hat(bold(S))_i dot hat(bold(S))_j = hat(S)_(i z) hat(S)_(j z) + 1 / 2 (hat(S)_(i +) hat(S)_(j -) + hat(S)_(i -) hat(S)_(j +)) $
  と書きます。#h(1.2pt)$|0 chevron.r$ではどのスピンもいちばん上なので、$hat(S)_(i +) |0 chevron.r = 0$、$hat(S)_(j +) |0 chevron.r = 0$で、かっこの中の2~つの項は0です。

  残りは$hat(S)_(i z) hat(S)_(j z) |0 chevron.r = S^2 ℏ^2 |0 chevron.r$です。となりの数を$z$とすると、となり合う組は$z N slash 2$~組あるので
  $ hat(H) |0 chevron.r = E_0 |0 chevron.r, quad E_0 = -(2 J) / ℏ^2 times (z N) / 2 times S^2 ℏ^2 = -z J N S^2 $
  です。一方、1~つの組の$hat(bold(S))_i dot hat(bold(S))_j = (hat(S)^2 - hat(S)_i^2 - hat(S)_j^2) slash 2$は、合計の大きさがいちばん大きい$2 S$のとき最大で、その値は
  $ 1 / 2 [2 S (2 S + 1) - 2 S (S + 1)] ℏ^2 = S^2 ℏ^2 $
  です。どの組も$S^2 ℏ^2$をこえないので、エネルギーは$E_0$より低くなれません。#h(1.2pt)$|0 chevron.r$は、いちばん低いエネルギーの状態（基底状態）です。
]

#step(2, [1~つ下げたスピンは、となりへ移る])[
  まず、間隔$a$の1~次元の鎖を考えます。$N$~個のスピンを輪のようにつなぎ、となり合う組は$(j, j + 1)$の$N$~組です（$z = 2$、$E_0 = -2 J N S^2$）。$j$番目のスピンだけを1~つ下げた状態を
  $ |j chevron.r = 1 / (ℏ sqrt(2 S)) hat(S)_(j -) |0 chevron.r $
  と書きます。$hat(S)_- |S, S chevron.r = ℏ sqrt(2 S) |S, S - 1 chevron.r$なので、#h(1.2pt)$|j chevron.r$は、$j$番目が$hat(S)_z = (S - 1) ℏ$で、ほかはすべて$S ℏ$の状態です。$hat(H)$を$|j chevron.r$にかけます。

  $j$をふくまない$N - 2$~組は、ステップ1と同じく$S^2 ℏ^2$をかけるだけです。組$(j, j + 1)$の3~つの項は次のとおりです。
  - $hat(S)_(j z) hat(S)_(j + 1, z)$は、$(S - 1) S ℏ^2$をかけます。
  - $hat(S)_(j +) hat(S)_(j + 1, -) slash 2$は、$j + 1$~番目を下げ（係数$ℏ sqrt(2 S)$）、$j$番目を$S - 1$から$S$に上げます（係数$ℏ sqrt((S - (S - 1))(S + (S - 1) + 1)) = ℏ sqrt(2 S)$）。下がったスピンが$j + 1$~番目に移り、$(1 slash 2) times 2 S ℏ^2 |j + 1 chevron.r = S ℏ^2 |j + 1 chevron.r$になります。
  - $hat(S)_(j -) hat(S)_(j + 1, +) slash 2$は、いちばん上の$j + 1$~番目を上げようとするので0です。
  組$(j - 1, j)$も同じで、$(S - 1) S ℏ^2 |j chevron.r + S ℏ^2 |j - 1 chevron.r$になります。まとめると
  $ hat(H) |j chevron.r &= -(2 J) / ℏ^2 [(N - 2) S^2 + 2 S (S - 1)] ℏ^2 |j chevron.r - (2 J) / ℏ^2 S ℏ^2 (|j - 1 chevron.r + |j + 1 chevron.r) \
  &= (E_0 + 4 J S) |j chevron.r - 2 J S (|j - 1 chevron.r + |j + 1 chevron.r) $
  です（$(N - 2) S^2 + 2 S (S - 1) = N S^2 - 2 S$を使いました）。#h(1.2pt)$|j chevron.r$はエネルギーの固有状態ではなく、下がったスピンは、となりへ移っていきます。

  これは、#box[第53巻第4節]の強束縛近似で、電子がとなりの原子へ移る式と同じ形です（となりへ移る行列要素が$-2 J S$）。
]

#step(3, [波数の決まった重ね合わせ])[
  強束縛近似と同じく、波数$k$の重ね合わせ
  $ |k chevron.r = 1 / sqrt(N) sum_(j = 1)^N ee^(ii k j a) |j chevron.r $
  をつくります。輪では$j + N$番目は$j$番目と同じなので、$ee^(ii k N a) = 1$、つまり$k = 2 pi m slash (N a)$です（#box[第52巻第6節]と同じ）。

  ステップ2の式を入れます。#h(1.2pt)$|j - 1 chevron.r$の項は、$j - 1 = j'$とおくと
  $ sum_j ee^(ii k j a) |j - 1 chevron.r = ee^(ii k a) sum_(j') ee^(ii k j' a) |j' chevron.r $
  で、#h(1.2pt)$|j + 1 chevron.r$の項も同じように$ee^(-ii k a)$がつくので
  $ hat(H) |k chevron.r = (E_0 + 4 J S) |k chevron.r - 2 J S (ee^(ii k a) + ee^(-ii k a)) |k chevron.r = [E_0 + 4 J S (1 - cos k a)] |k chevron.r $
  です。#h(1.2pt)$|k chevron.r$はエネルギーの固有状態で、基底状態から測ったエネルギーは
  $ epsilon_k = 4 J S (1 - cos k a) $
  です。$k$が小さいと$1 - cos k a approx (k a)^2 slash 2$で、$epsilon_k approx 2 J S a^2 k^2$です（図3.1）。
]

#zu("3.1", fig31, [1~次元の鎖のマグノンの分散関係$epsilon_k = 4 J S (1 - cos k a)$（青）と、$k$が小さいときの近似$2 J S a^2 k^2$（橙の破線）。点は、12~個のスピンの輪で許される12の波数。点線の$4 J S$は、1~つ下げた状態$|j chevron.r$のエネルギーの期待値（基底状態から測った値）。])

#step(4, [3~次元の格子])[
  3~次元でも同じです。スピン$j$から、となりの$z$~個の格子点へのベクトルを$bold(delta)$と書くと、ステップ2と同じ計算で
  $ hat(H) |j chevron.r = (E_0 + 2 z J S) |j chevron.r - 2 J S sum_(bold(delta)) |j + bold(delta) chevron.r $
  となります（#h(1.2pt)$|j + bold(delta) chevron.r$は、$j$から$bold(delta)$だけ離れた格子点のスピンを下げた状態）。$j$番目の格子点の位置を$bold(R)_j$として$|bold(k) chevron.r = N^(-1 slash 2) sum_j ee^(ii bold(k) dot bold(R)_j) |j chevron.r$とすると、
  $ epsilon_(bold(k)) = 2 J S sum_(bold(delta)) (1 - cos bold(k) dot bold(delta)) $
  です（$bold(delta)$と$-bold(delta)$が組になるので、$ee^(ii bold(k) dot bold(delta))$の和は$cos bold(k) dot bold(delta)$の和になります）。$k$が小さいと$1 - cos x approx x^2 slash 2$から、$epsilon_(bold(k)) approx J S sum_(bold(delta)) (bold(k) dot bold(delta))^2$です。

  1辺$a$の単純立方格子では、$bold(delta)$は$(plus.minus a, 0, 0)$、$(0, plus.minus a, 0)$、$(0, 0, plus.minus a)$の6~つで、
  $ sum_(bold(delta)) (bold(k) dot bold(delta))^2 = 2 a^2 (k_x^2 + k_y^2 + k_z^2) = 2 a^2 k^2 $
  なので、$epsilon_(bold(k)) approx 2 J S a^2 k^2$です。
]

#definition(title: [定義　マグノン])[
  強磁性のハイゼンベルク模型で、そろったスピンのずれが波数$bold(k)$の波として広がった状態を、スピン波（spin wave）と呼びます。

  そのエネルギーのかたまり$epsilon_(bold(k))$をもつ準粒子を、#strong[マグノン]（magnon）と呼びます。

  マグノンが1~つあると、スピンの合計の$z$#sym.wj;成分は$ℏ$だけ小さくなります。
]

#theorem(title: [定理　スピン波の分散関係])[
  強磁性のハイゼンベルク模型（となりへのベクトル$bold(delta)$、交換の大きさ$J > 0$、スピンの大きさ$S$）で、マグノン1~つのエネルギーは
  $ epsilon_(bold(k)) = 2 J S sum_(bold(delta)) (1 - cos bold(k) dot bold(delta)) $
  です。$k$が小さいとき、単純立方格子では$epsilon_(bold(k)) approx D k^2$、$D = 2 J S a^2$です。$D$を、スピン波の硬さ（spin-wave stiffness）と呼びます。
]

#readeq[
  - #strong[$k = 0$]：$bold(k) = bold(0)$では$epsilon_(bold(k)) = 0$です。このときの$|bold(k) chevron.r$は$sum_j hat(S)_(j -) |0 chevron.r$に比例し、そろった状態$|0 chevron.r$を全体として少し傾けたものです。1~つの組の$hat(bold(S))_i dot hat(bold(S))_j = (hat(S)^2 - hat(S)_i^2 - hat(S)_j^2) slash 2$は、すべてのスピンを同じだけ回しても変わらないので、#box[第41巻第10節]と同じ理由で、$hat(H)$は$sum_j hat(S)_(j -)$と交換し、エネルギーは$E_0$のままです。
  - #strong[$k$が小さい]：$epsilon_(bold(k)) prop k^2$で、波長が長いほど、エネルギーはいくらでも小さくなります。となりどうしの向きの差が小さいほど、交換のエネルギーの損が小さいからです。平均場近似の、1~つのスピンを裏返す$2 k_"B" T_"C"$ほどのエネルギーとは大違いです。
  - #strong[帯の幅]：1~次元の鎖のいちばん大きい値は、$k = pi slash a$の$8 J S$です。1~つ下げた状態$|j chevron.r$のエネルギーの期待値$4 J S$は、帯のまん中にあります（図3.1）。
]

#step(5, [スピン波の姿])[
  マグノンが1~つの状態$|bold(k) chevron.r$では、どの$|j chevron.r$も重みは$1 slash N$で、どのスピンでも$hat(S)_z$の期待値は$S ℏ - ℏ slash N$です。

  1~つぶんの下がりが、全体に薄く広がっています。同じ波数のマグノンがたくさん集まると、古典的な波に近づきます。

  スピンを古典的な矢印とみると、それぞれの矢印が$z$#sym.wj;軸のまわりを少し傾いて回り（歳差運動）、となりとの回る角度が$bold(k) dot bold(delta)$ずつずれた波になります（図3.2）。

  となりどうしの矢印がほとんど平行なので、交換のエネルギーの損は小さくてすみます。
]

#zu("3.2", fig32, [スピン波の古典的な姿（10~個で1波長）。(a)斜め横から見たところ：どの矢印も$z$#sym.wj;軸のまわりを少し傾いて回り（破線の円）、回る角度がとなりと$2 pi slash 10$ずつずれている。(b)上から見たところ：矢印の横向きの成分。先端を結ぶ線（橙）が波になる。])

#part[熱平衡のマグノンと磁化]

#step(6, [マグノンは、磁化を減らすボース粒子])[
  マグノン1~つで、スピンの合計の$z$#sym.wj;成分は$ℏ$小さくなります。磁気モーメントは$hat(bold(mu)) = -g mu_"B" hat(bold(S)) slash ℏ$なので、結晶全体の磁気モーメントの大きさは$g mu_"B"$だけ小さくなります。

  マグノンが少ないうちは、それぞれを、たがいに影響しない準粒子として扱えます。同じ波数にいくつも入れるのでボース粒子で、フォノンと同じく数を一定に保つ条件はないので、熱平衡の数は化学ポテンシャルが0のボース分布
  $ chevron.l n_(bold(k)) chevron.r = 1 / (ee^(epsilon_(bold(k)) slash (k_"B" T)) - 1) $
  に従います。
]

#step(7, [低温のマグノンの数])[
  体積$V$の結晶のマグノンの総数は$sum_(bold(k)) chevron.l n_(bold(k)) chevron.r$です。波数の点は$(2 pi)^3 slash V$ごとに1~つなので、和を積分にかえると、体積あたりの数は
  $ n_"mag" = integral (dif^3 k) / (2 pi)^3 1 / (ee^(epsilon_(bold(k)) slash (k_"B" T)) - 1) $
  です。低温では、$epsilon_(bold(k))$が$k_"B" T$ほどまでの、$k$の小さいマグノンしか出てこないので、$epsilon_(bold(k)) approx D k^2$とし、積分の上限を無限大にしてかまいません。

  球座標で$dif^3 k = 4 pi k^2 dif k$とし、$x = D k^2 slash (k_"B" T)$とおくと、$k = (k_"B" T slash D)^(1 slash 2) x^(1 slash 2)$、$dif k = (1 slash 2)(k_"B" T slash D)^(1 slash 2) x^(-1 slash 2) dif x$なので
  $ n_"mag" = 1 / (2 pi^2) integral_0^infinity (k^2 dif k) / (ee^(D k^2 slash (k_"B" T)) - 1) = 1 / (4 pi^2) ((k_"B" T) / D)^(3 slash 2) integral_0^infinity x^(1 slash 2) / (ee^x - 1) dif x $
  です。積分は$(sqrt(pi) slash 2) zeta(3 slash 2)$なので、$(4 pi)^(3 slash 2) = 8 pi^(3 slash 2)$を使って
  $ n_"mag" = sqrt(pi) / (8 pi^2) zeta(3 / 2) ((k_"B" T) / D)^(3 slash 2) = zeta(3 / 2) ((k_"B" T) / (4 pi D))^(3 slash 2) $
  です。
]

#theorem(title: [定理　ブロッホの$T^(3 slash 2)$則])[
  低温の強磁性体の磁化は
  $ M(T) = M(0) [1 - zeta(3 slash 2) / (n S) ((k_"B" T) / (4 pi D))^(3 slash 2)] $
  で、$1 - M(T) slash M(0)$は$T^(3 slash 2)$に比例します。$M(0) = n g mu_"B" S$は0~Kの磁化、$n$は体積あたりのスピンの数、$D$はスピン波の硬さです。
]

#example("read-4",split:false,title: [鉄の磁化の減り方])[
  中性子の散乱で測ると、鉄のスピン波の硬さは$D approx 2.8 space "meV·nm"^2$で、ジュールで書くと$4.5 times 10^(-40) space "J·m"^2$です。300~Kでは$k_"B" T = 4.14 times 10^(-21)$~Jなので
  $ (k_"B" T) / (4 pi D) = (4.14 times 10^(-21)) / (4 pi times 4.5 times 10^(-40)) space "m"^(-2) med = 7.3 times 10^17 space "m"^(-2) $
  $ n_"mag" = 2.612 times (7.3 times 10^17)^(3 slash 2) space "m"^(-3) med approx 1.6 times 10^27 space "m"^(-3) $
  です。鉄の原子は$n = 8.5 times 10^28 space "m"^(-3)$で、1~つが約$2.22 mu_"B"$の磁気モーメントをもち、マグノン1~つは$2 mu_"B"$を減らす（$g = 2$）ので
  $ (M(0) - M(T)) / M(0) = (2 n_"mag") / (2.22 n) = (2 times 1.6 times 10^27) / (2.22 times 8.5 times 10^28) approx 0.017 $
  です。測った鉄の磁化も、室温では0~Kより約2%小さく、よく合います。
]

#zu("3.3", fig33, [単純立方格子（$S = 1 slash 2$）の磁化の減り方。青はブロッホの法則、橙は平均場近似（$k_"B" T_"C" = 3 J$）。平均場近似では、低温の磁化がほとんど減らない。])

#readeq[
  - #strong[$T^(3 slash 2)$の由来]：出てくるマグノンは$D k^2 lt.tilde k_"B" T$、つまり$k lt.tilde sqrt(k_"B" T slash D)$のもので、その数は波数の空間の球の体積$prop k^3 prop T^(3 slash 2)$に比例します。
  - #strong[平均場との違い]：単純立方格子・$S = 1 slash 2$では$D = 2 J S a^2 = J a^2$、$n S = 1 slash (2 a^3)$なので、ブロッホの法則は$1 - M slash M(0) = 2 zeta(3 slash 2) (k_"B" T slash (4 pi J))^(3 slash 2)$です。図3.3では、この減り方が平均場近似よりずっと大きくなっています。平均場近似には、波長の長い、エネルギーの小さいずれが入っていないからです。
  - #strong[使える範囲]：マグノンの数が$n S$よりずっと少ない低温だけです。温度が上がると、$k$の大きいマグノンやマグノンどうしの相互作用を無視できなくなるので、キュリー温度の近くでは使えません。
]

#stuck[
  #qa(
    [マグノン1~つの状態では、どのスピンが下がっているのですか。],
    [どれか1~つではありません。#h(1.2pt)$|bold(k) chevron.r$は、$N$~個のどの格子点が下がった状態も、同じ重み$1 slash N$で重ね合わせたものです。どのスピンでも$hat(S)_z$の期待値は$S ℏ - ℏ slash N$で、1~つぶんの下がりが全体に薄く広がっています（ステップ5）。],
  )
  #qa(
    [格子振動のエネルギーは、$k$が小さいと$k$に比例したのに、マグノンはなぜ$k^2$なのですか。],
    [格子振動では、ばねの式から$omega_k^2$が$1 - cos k a$に比例し、$omega_k$はその平方根なので$k$に比例しました（#box[第9巻第9節]）。スピン波では、エネルギー$epsilon_k$そのものが$1 - cos k a$に比例するので（ステップ3）、$k^2$に比例します。],
  )
]

#misread[
  「低温で磁化が減るのは、ところどころのスピンが熱で1~つずつ裏返るから」というのは誤りです。1~つのスピンを裏返すには$2 k_"B" T_"C"$ほどのエネルギーがかかり、低温ではほとんど起きません。

  磁化を減らしているのは、たくさんのスピンが少しずつ傾いた、波長の長いスピン波（マグノン）です。
]

#summary[スピン波の量子をマグノンと呼びます。長波長では$epsilon_(bold(k)) approx D k^2$です。\ マグノンはボース分布に従い、低温の3~次元強磁性体では磁化が$T^(3 slash 2)$に比例して減ります。]

#exercise("E3-0", [同じエネルギーをもつ2つの波],kind:[例題])[
格子間隔$a$の強磁性鎖でマグノンのエネルギーは$epsilon(k)=4J S (1-cos(k a))$です。$J,S>0$とします。#h(1.2pt)$-pi < k a <= pi$でエネルギーが$2J S$になる波数をすべて求め、群速度を比べてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  マグノンのエネルギーを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$S = 1 slash 2$のスピン4~個の輪で、1~つの組の$hat(bold(S))_i dot hat(bold(S))_j$がとりうる値から、#h(1.2pt)$|0 chevron.r$のエネルギー$E_0$より低い状態がないことを示しなさい。また、マグノン1~つの4~つの状態のエネルギー$epsilon_k$を求め、その和が、4~つの状態$|j chevron.r$の$chevron.l j|hat(H)|j chevron.r - E_0$の和に等しいことを確かめなさい。],
    [(2)　体心立方格子（立方体の1辺$a$、となりは$(plus.minus a slash 2, plus.minus a slash 2, plus.minus a slash 2)$の8~つ）でも、$k$が小さいと$epsilon_(bold(k)) approx 2 J S a^2 k^2$になることを示しなさい。鉄で$J = 8.4$~meV、$S = 1$、$a = 0.287$~nmとして$D$を求め、測った値$2.8 space "meV·nm"^2$と比べなさい。],
    [(3)　1~次元の鎖で、$1 - cos x approx x^2 slash 2 - x^4 slash 24$を使い、$epsilon_k$が$2 J S a^2 k^2$から1%ずれる$k a$と、そのときの波長を求めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  熱平衡のマグノンを調べます。鉄の原子の数密度は$n=8.5 times 10^28 space "m"^(-3)$、スピン波の硬さは$D=4.5 times 10^(-40) space "J·m"^2$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　マグノンを準粒子と呼べるわけと、マグノン1~つで結晶全体の磁気モーメントが$g mu_"B"$だけ小さくなるわけを説明しなさい。また、鉄の磁化が0~Kより1%だけ小さくなる温度を求めなさい。300~Kでの減少率は1.7%とし、ブロッホの法則を使います。],
    [(2)　マグノンの体積あたりのエネルギーが$u = (3 slash 2) zeta(5 slash 2) k_"B" T (k_"B" T slash (4 pi D))^(3 slash 2)$になることを示し、体積あたりの熱容量を求めなさい。#h(1.2pt)$integral_0^infinity x^(3 slash 2) slash (ee^x - 1) dif x = Gamma(5 slash 2) zeta(5 slash 2)$、$Gamma(5 slash 2) = 3 sqrt(pi) slash 4$、$zeta(5 slash 2) approx 1.341$を使いなさい。],
    [(3)　鉄の1~Kで、(2)の熱容量を、格子振動の熱容量$(12 pi^4 slash 5) n k_"B" (T slash theta_"D")^3$（デバイ温度$theta_"D" = 470$~K）と比べなさい。温度を下げると、どちらが大きくなりますか。],
  )
]

#exercise("s3.3", [3.3])[
  次元とマグノンの数の関係を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2~次元の強磁性体で、面積あたりのマグノンの数$integral dif^2 k slash (2 pi)^2 dot 1 slash (ee^(D k^2 slash (k_"B" T)) - 1)$が、$k -> 0$の近くで発散することを示しなさい。],
    [(2)　スピンが結晶の決まった向きを好むと、マグノンのエネルギーは$epsilon_(bold(k)) = Delta + D k^2$（$Delta > 0$）になります。このときの、2~次元の面積あたりのマグノンの数を求めなさい。],
    [(3)　(2)の数は、$Delta slash (k_"B" T) = 10^(-2)$と$10^(-4)$のとき、$k_"B" T slash (4 pi D)$の何倍ですか。$Delta -> 0$でどうなりますか。],
  )
]

#deepdive[
  スピン波は、ブロッホが1930~年に考え、$T^(3 slash 2)$則を導きました。マグノンのエネルギーと波数の関係は、フォノンと同じく、中性子の非弾性散乱で測れます（中性子は磁気モーメントをもつので、マグノンを作ったり消したりします）。

  スピンを古典的な矢印とみて、となりのスピンからのトルクで運動方程式を立てても、同じ分散関係$ℏ omega = epsilon_(bold(k))$の歳差運動の波が得られます。

  1~次元や2~次元では、スピンが好む向きがなければ、$k$の小さいマグノンの数が発散し（確認問題3.3）、どんなに低い温度でもそろいが壊れます。

  相互作用が近くのスピンどうしだけにはたらくなら、この結論が近似によらず成り立つことを、マーミンとワグナーが1966~年に示しました。

  好む向きがあれば（確認問題3.3(2)）、2~次元でもそろいは保てます。反強磁性体のスピン波のエネルギーは、$k$が小さいと$k$に比例します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([すべてそろった状態が基底状態であることを示せる], [ステップ1、確認問題3.1(1)]),
  ([1~つ下げた状態の移り方から、スピン波の分散関係を導ける], [ステップ2〜4、定理、図3.1、式を読む、確認問題3.1]),
  ([マグノンを準粒子として説明し、結晶全体の磁気モーメントを$g mu_"B"$だけ減らすことを説明できる], [ステップ5・6、定義、図3.2、手が止まりやすいところ、よくある誤解、確認問題3.2(1)]),
  ([低温の磁化の減り方（ブロッホの法則）を導ける], [ステップ7、定理、#study-ref("read-4")[解説例「鉄の磁化の減り方」]、図3.3、式を読む、確認問題3.2・3.3]),
)

#nextsec([第4節　超伝導の現象])[
  金属の電気抵抗が、ある温度で突然0になる超伝導と、磁場を押し出すマイスナー効果を、実験の事実から整理します。
]
]
