#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：スピン状態 cos(θ/2)|↑⟩ + e^{iφ} sin(θ/2)|↓⟩ と、それが表す向き n = (sinθ cosφ, sinθ sinφ, cosθ)。
// 球を、x 軸から y 軸の側へ 30°、xy 面から上へ 20° の向きの遠くから見た図（正射影。x は左下、y は右下寄り、z は上。赤道は球の輪郭に内側から接する）。θ は z 軸からの角、φ は x 軸から、n を xy 面に落とした向きまでの角。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.7
  let ex = (-calc.sin(30deg), -calc.sin(20deg) * calc.cos(30deg))
  let ey = (calc.cos(30deg), -calc.sin(20deg) * calc.sin(30deg))
  let ez = (0.0, calc.cos(20deg))
  let P(v) = (R * (v.at(0) * ex.at(0) + v.at(1) * ey.at(0) + v.at(2) * ez.at(0)), R * (v.at(0) * ex.at(1) + v.at(1) * ey.at(1) + v.at(2) * ez.at(1)))
  circle((0, 0), radius: R, stroke: 0.6pt + c.sub)
  curve(t => P((calc.cos(t), calc.sin(t), 0)), 0, 2 * calc.pi, n: 120, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for (v, t) in (((1.25, 0, 0), [$x$]), ((0, 1.25, 0), [$y$]), ((0, 0, 1.25), [$z$])) {
    line((0, 0), P(v), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    content(P((v.at(0) * 1.12, v.at(1) * 1.12, v.at(2) * 1.12)), lab(size: 8pt)[#t])
  }
  let th = 0.85
  let ph = 1.2
  let n = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), calc.cos(th))
  let nproj = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), 0)
  line((0, 0), P(n), stroke: 1.4pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  content(P((n.at(0) * 1.12, n.at(1) * 1.12, n.at(2) * 1.12)), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$bold(n)$])
  line(P(n), P(nproj), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, 0), P(nproj), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(t => P((0.3 * calc.sin(t) * calc.cos(ph), 0.3 * calc.sin(t) * calc.sin(ph), 0.3 * calc.cos(t))), 0.05, th, n: 30, stroke: 0.6pt + c.ink)
  content(P((0.62 * calc.sin(th / 2) * calc.cos(ph), 0.62 * calc.sin(th / 2) * calc.sin(ph), 0.62 * calc.cos(th / 2))), lab(size: 8pt)[$theta$])
  curve(t => P((0.45 * calc.cos(t), 0.45 * calc.sin(t), 0)), 0.0, ph, n: 30, stroke: 0.6pt + c.ink)
  content(P((0.62 * calc.cos(ph / 2), 0.62 * calc.sin(ph / 2), 0)), anchor: "north", lab(size: 8pt)[$phi$])
  content((-0.12, R + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$lr(|arrow.t chevron.r)$])
  content((-0.12, -R - 0.06), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$lr(|arrow.b chevron.r)$])
  circle(P((0, 0, 1)), radius: 0.05, fill: c.blue, stroke: none)
  circle(P((0, 0, -1)), radius: 0.05, fill: c.blue, stroke: none)
})

// 図2.2：シュテルン-ゲルラッハの装置を3つ続ける。z で上のビームだけを通し、次に x で +x だけを通し、最後に z で分ける。
// 最後は、上と下に半分ずつ分かれる（数は、はじめに z の上を通った原子を1とした割合）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let box(x0, t) = {
    rect((x0, -0.42), (x0 + 1.1, 0.42), fill: c.gray-l, stroke: 0.6pt + c.sub)
    content((x0 + 0.55, 0), lab(size: 8pt)[#t])
  }
  line((-0.6, 0), (0, 0), stroke: 1.0pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.4))
  box(0, [SG $z$])
  line((1.1, 0.12), (2.1, 0.35), stroke: 1.0pt + c.blue)
  line((1.1, -0.12), (1.7, -0.35), stroke: 1.0pt + c.blue)
  rect((1.72, -0.5), (1.82, -0.2), fill: c.ink, stroke: none)
  content((1.55, 0.42), anchor: "south", lab(size: 8pt)[$+z$])
  line((2.1, 0.35), (2.5, 0), stroke: 1.0pt + c.blue)
  box(2.5, [SG $x$])
  line((3.6, 0.12), (4.6, 0.35), stroke: 1.0pt + c.blue)
  line((3.6, -0.12), (4.2, -0.35), stroke: 1.0pt + c.blue)
  rect((4.22, -0.5), (4.32, -0.2), fill: c.ink, stroke: none)
  content((4.25, 0.42), anchor: "south", lab(size: 8pt)[$+x$：$1 slash 2$])
  line((4.6, 0.35), (5.0, 0), stroke: 1.0pt + c.blue)
  box(5.0, [SG $z$])
  line((6.1, 0.12), (7.1, 0.45), stroke: 1.0pt + c.blue)
  line((6.1, -0.12), (7.1, -0.45), stroke: 1.0pt + c.blue)
  content((7.15, 0.45), anchor: "west", lab(size: 8pt)[$+z$：$1 slash 4$])
  content((7.15, -0.45), anchor: "west", lab(size: 8pt)[$-z$：$1 slash 4$])
})

#opener(no: 2, title: [パウリ行列], subtitle: [スピンの演算子を2行2列の行列で書き、どの向きのスピンも2成分のベクトルで表す])

#goals(time: [70〜90分],
  [スピンを#strong[パウリ行列]で表し、交換関係と#strong[反交換子]の関係を確かめられる],
  [#strong[スピン状態]を2成分で書き、ある向きのスピンの固有状態を求められる],
  [ある向きにそろえたスピンを、別の向きで測ったときの確率を求められる],
)

#prereq[第1節（スピン）、第41巻第3節（角運動量の固有値、確認問題3.3）、第9巻第4節（エルミート行列）、第40巻第2・#box[4節]（測定の公理、演算子と行列）（下の「思い出そう」で確認します）。ステップ2・4では、第41巻第2節（交換関係）と第40巻第5節（射影演算子）も使います]

#part[なぜこれが必要？]

スピンの状態は、$S_z = ℏ slash 2$と$S_z = -ℏ slash 2$の2~つの状態の重ね合わせです。位置の関数として書く波動関数はなく、状態は2~つの成分をもつベクトルで、演算子は2行2列の行列で表せます（第40巻第4節）。

この節では、スピンの3~つの成分の演算子を行列にまとめ、その性質を調べます。そのうえで、どの向きのスピンも2成分で書けることと、ある向きにそろえたスピンを別の向きで測ると何がどんな確率で出るかを見ます。

#recall(src: [第9巻第4節、第40巻第2・#box[4節]、第41巻第3節])[
  - $l = 1 slash 2$の行列（第41巻確認問題3.3(3)）：$|1 slash 2, 1 slash 2 chevron.r$、$|1 slash 2, -1 slash 2 chevron.r$の順の基底で、$hat(L)_z$の行列は対角に$ℏ slash 2$と$-ℏ slash 2$が並び、$hat(L)_+$の係数は$ℏ$です。
  - エルミート行列（第9巻第4節）：$H^dagger = H$なら固有値は実数で、違う固有値の固有ベクトルは直交します。
  - 測定の公理と行列（第40巻第2・#box[4節]）：観測量$hat(A)$を測ると、固有値$a_n$が確率$|chevron.l n|psi chevron.r|^2$で出ます。正規直交基底での行列の成分は$chevron.l m|hat(A)|n chevron.r$です。
]

#part[スピンの演算子を行列にする]

#step(1, [基底と行列])[
  $S_z = ℏ slash 2$の状態を$lr(|arrow.t chevron.r)$、$S_z = -ℏ slash 2$の状態を$lr(|arrow.b chevron.r)$と書き、この順の基底で行列を作ります。$hat(S)_z$は対角に$ℏ slash 2$、$-ℏ slash 2$が並びます。

  昇降演算子$hat(S)_plus.minus = hat(S)_x plus.minus ii hat(S)_y$は、第41巻と同じく$hat(S)_+ lr(|arrow.b chevron.r) = ℏ lr(|arrow.t chevron.r)$、$hat(S)_+ lr(|arrow.t chevron.r) = 0$、$hat(S)_- lr(|arrow.t chevron.r) = ℏ lr(|arrow.b chevron.r)$、$hat(S)_- lr(|arrow.b chevron.r) = 0$です。$hat(S)_x = (hat(S)_+ + hat(S)_-) slash 2$、$hat(S)_y = (hat(S)_+ - hat(S)_-) slash (2 ii)$から
  $ S_x = ℏ / 2 mat(0, 1; 1, 0), quad S_y = ℏ / 2 mat(0, -ii; ii, 0), quad S_z = ℏ / 2 mat(1, 0; 0, -1) $
  です。
]

#definition(title: [定義　パウリ行列])[
  次の3~つの行列を、#strong[パウリ行列]（Pauli matrices）と呼びます。
  $ sigma_x = mat(0, 1; 1, 0), quad sigma_y = mat(0, -ii; ii, 0), quad sigma_z = mat(1, 0; 0, -1) $
  スピンの演算子は$hat(bold(S)) = (ℏ slash 2) bold(sigma)$です（$bold(sigma) = (sigma_x, sigma_y, sigma_z)$）。
]

#readeq[
  - #strong[性質]：3~つともエルミートで、固有値は$1$と$-1$です。対角の成分の和（トレース）は0です。
  - #strong[確かめ]：$sigma_x^2 = sigma_y^2 = sigma_z^2 = I$なので、$hat(S)^2 = (ℏ^2 slash 4)(sigma_x^2 + sigma_y^2 + sigma_z^2) = (3 ℏ^2 slash 4) I$です。どのスピン状態も、$s = 1 slash 2$の$s (s + 1) ℏ^2$の固有状態です。
]

#step(2, [行列の積と交換関係])[
  行列をかけると（確認問題2.1）
  $ sigma_x sigma_y = ii sigma_z, quad sigma_y sigma_x = -ii sigma_z $
  です。添字を$x -> y -> z -> x$と順にずらした式も成り立ちます。したがって$[sigma_x, sigma_y] = 2 ii sigma_z$で、$hat(bold(S)) = (ℏ slash 2) bold(sigma)$に直すと
  $ [hat(S)_x, hat(S)_y] = ℏ^2 / 4 times 2 ii sigma_z = ii ℏ hat(S)_z $
  で、角運動量の交換関係（第41巻第2節の$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$と、添字をずらした式）を満たします。一方、$sigma_x sigma_y + sigma_y sigma_x = 0$で、順番を入れかえた積を足すと0になります。
]

#definition(title: [定義　反交換子])[
  2~つの演算子の
  $ {hat(A), hat(B)} = hat(A) hat(B) + hat(B) hat(A) $
  を、#strong[反交換子]（anticommutator）と呼びます。パウリ行列は${sigma_i, sigma_j} = 2 delta_(i j) I$を満たします（$i$、$j$は$x$、$y$、$z$）。
]

#readeq[
  - #strong[意味]：違う成分どうしの反交換子は0、同じ成分では$2 sigma_i^2 = 2 I$です。
  - #strong[積の公式]：交換子と反交換子の和を2で割ると$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$です（$epsilon_(i j k)$は、$i j k$が$x y z$を順にずらした並びなら$1$、2~つを入れかえた並びなら$-1$、ほかは$0$で、$k$について足します）。$(bold(a) times bold(b))_z = a_x b_y - a_y b_x$などとくらべると、$(bold(a) dot bold(sigma))(bold(b) dot bold(sigma)) = (bold(a) dot bold(b)) I + ii (bold(a) times bold(b)) dot bold(sigma)$です。
]

#part[スピン状態と向き]

#definition(title: [定義　スピン状態])[
  $|a|^2 + |b|^2 = 1$を満たす複素数$a$、$b$でつくる
  $ chi = a lr(|arrow.t chevron.r) + b lr(|arrow.b chevron.r) = mat(a; b) $
  を、#strong[スピン状態]（spin state）と呼びます。$S_z$を測ると、$ℏ slash 2$が確率$|a|^2$、$-ℏ slash 2$が確率$|b|^2$で出ます。
]

#step(3, [ある向きのスピンの固有状態])[
  向きを表す単位ベクトルを、角$theta$、$phi$を使って
  $ bold(n) = (sin theta cos phi, sin theta sin phi, cos theta) $
  と書きます。$bold(n)$の向きのスピンの成分は$hat(bold(S)) dot bold(n) = (ℏ slash 2) bold(n) dot bold(sigma)$で、行列は
  $ bold(n) dot bold(sigma) = mat(cos theta, sin theta ee^(-ii phi); sin theta ee^(ii phi), -cos theta) $
  です。積の公式で$bold(a) = bold(b) = bold(n)$とおくと$(bold(n) dot bold(sigma))^2 = I$で、対角成分の和が0なので、固有値は$plus.minus 1$です。どの向きで測っても、スピンの成分は$plus.minus ℏ slash 2$です。

  $0<theta<pi$では、固有値$+1$に対する第1行の式$a cos theta + b sin theta ee^(-ii phi) = a$から、$b slash a=ee^(ii phi)(1-cos theta) slash (sin theta)=ee^(ii phi) tan (theta slash 2)$です。両端では直接、北極なら上、南極なら下の状態を選びます。全体の位相を除いて規格化すると
  $ chi_(bold(n)) = cos theta / 2 lr(|arrow.t chevron.r) + ee^(ii phi) sin theta / 2 lr(|arrow.b chevron.r) $
  です。
]

#theorem(title: [スピン状態と向き])[
  どのスピン状態も、全体にかかる位相を除けば、ある向き$bold(n)$をそろえた状態$chi_(bold(n))$です。$|a| = cos (theta slash 2)$（$0 <= theta <= pi$）と、$b$と$a$の位相の差$phi$から、向き$bold(n)$が決まります（図2.1）。

  その状態では$chevron.l bold(sigma) chevron.r = bold(n)$です。
]

#readeq[
  - #strong[意味]：スピン状態の2~つの複素数は、規格化と全体の位相の分を除くと、2~つの角$theta$、$phi$になります。どんなスピン状態も、どこかの向きを向いたスピンです。
  - #strong[半分の角]：$theta = pi$（$-z$の向き）で$chi_(bold(n)) = ee^(ii phi) lr(|arrow.b chevron.r)$です。角が$theta slash 2$で入るので、空間で反対の向きの状態が、直交する状態になります。
  - #strong[期待値]：$chevron.l sigma_z chevron.r = cos^2 (theta slash 2) - sin^2 (theta slash 2) = cos theta$などを計算すると、$chevron.l bold(sigma) chevron.r = bold(n)$になります（確認問題2.2）。
]

#zu("2.1", fig21, [スピン状態$cos (theta slash 2) lr(|arrow.t chevron.r) + ee^(ii phi) sin (theta slash 2) lr(|arrow.b chevron.r)$が表す向き$bold(n)$（橙）。$theta$は$z$軸からの角、$phi$は$x$軸から、$bold(n)$を$x y$面に落とした向きまでの角。破線は$x y$面の円（赤道）で、北極が$lr(|arrow.t chevron.r)$、南極が$lr(|arrow.b chevron.r)$。])

#part[別の向きで測る]

#step(4, [別の向きで測る確率])[
  向き$bold(n)$にそろえたスピンを、向き$bold(m)$で測ります。$bold(m) dot bold(sigma)$の固有値$1$の状態$chi_(bold(m))$への射影演算子$hat(P)_+ = |chi_(bold(m)) chevron.r chevron.l chi_(bold(m))|$（第40巻第5節）は$(I + bold(m) dot bold(sigma)) slash 2$です（$chi_(bold(m))$はそのまま残し、固有値$-1$の状態は0にするからです）。

  $+ℏ slash 2$が出る確率は$|chevron.l chi_(bold(m))|chi_(bold(n)) chevron.r|^2 = chevron.l chi_(bold(n))|hat(P)_+|chi_(bold(n)) chevron.r$なので
  $ P_+ = chevron.l chi_(bold(n))|hat(P)_+|chi_(bold(n)) chevron.r = 1 / 2 (1 + bold(m) dot chevron.l bold(sigma) chevron.r) = 1 / 2 (1 + bold(m) dot bold(n)) = cos^2 Theta / 2 $
  です。$Theta$は$bold(n)$と$bold(m)$のなす角です。
]

#example("read-2",split:false,title: [3~つの装置を続けて通す])[
  シュテルン-ゲルラッハの装置で、$+z$の向きのビームだけを取り出し、次の装置で$x$の向きに分けて$+x$だけを取り出し、最後にまた$z$の向きで分けます（図2.2）。図では$+z$の側が上の枝です。

  2~つ目の装置では$Theta = 90 degree$なので、$+x$が確率$cos^2 45 degree = 1 slash 2$です。取り出した原子の状態は$chi_(+x) = (lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) slash sqrt(2)$なので、3~つ目の装置では$+z$と$-z$がそれぞれ確率$1 slash 2$で出ます。

  はじめに$+z$だった原子が、途中で$x$を測ったために、$-z$にも出てきます。$x$を測った直後の状態は、測る前の状態ではなく$chi_(+x)$だからです（第40巻第2節）。
]

#zu("2.2", fig22, [シュテルン-ゲルラッハの装置（SG）を3~つ続けたときの、ビームの割合（はじめの装置で$+z$を通った原子を1とする）。もう一方のビームは、黒い板で止める。])

#stuck[
  #qa(
    [スピンの向きが$bold(n)$なら、$x$成分も$y$成分も$z$成分も決まっているのではありませんか。],
    [決まっているのは$bold(n)$の向きの成分$+ℏ slash 2$だけです。$x$成分を測ると、$plus.minus ℏ slash 2$のどちらかが確率で出て、平均が$(ℏ slash 2) n_x$になります。3~つの成分は交換しないので、同時に値を決めることはできません（第40巻第7節）。$bold(n)$は、成分の期待値を並べたベクトルです。],
  )
]

#misread[
  「$+z$の状態と$-z$の状態は、角が$180 degree$ちがうので、内積は$cos 180 degree = -1$になる」という考え方は誤りです。2~つの状態は直交していて、内積は0です。

  スピン状態どうしの内積の大きさは、向きのなす角の半分を使って$|cos (Theta slash 2)|$になります。
]

#summary[スピンは$hat(bold(S)) = (ℏ slash 2) bold(sigma)$で表され、どのスピン状態も、ある向きをそろえた状態です。\ 向き$bold(m)$で測ると、$+ℏ slash 2$が確率$(1 + bold(m) dot bold(n)) slash 2$で出ます。]

#exercise("E2-0", [符号を変えると見分けられるか],kind:[例題])[
スピン$1 slash 2$の$z$基底を上、下の順に並べます。成分が$(1,ii) slash sqrt(2)$と$(1,-ii) slash sqrt(2)$の2つの状態を、測定を1~回だけ行って見分けます。

$x,y,z$のどの軸を選べばよいですか。ほかの軸では見分けられない理由も説明してください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  パウリ行列の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　行列の積を計算して、$sigma_x sigma_y = ii sigma_z$、$sigma_y sigma_x = -ii sigma_z$、$sigma_y sigma_z = ii sigma_x$を確かめ、$[sigma_x, sigma_y]$と${sigma_x, sigma_y}$を求めなさい。],
    [(2)　$sigma_x$と$sigma_y$の固有値$1$の、長さ1の固有ベクトルを求めなさい。],
    [(3)　2行2列のエルミート行列が、実数$c_0$と実数のベクトル$bold(c)$で$c_0 I + bold(c) dot bold(sigma)$と書けることを示しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  スピン状態$chi = (3 lr(|arrow.t chevron.r) + 4 ii lr(|arrow.b chevron.r)) slash 5$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$S_z$を測ったときに出る値と確率を求めなさい。],
    [(2)　$chevron.l sigma_x chevron.r$、$chevron.l sigma_y chevron.r$、$chevron.l sigma_z chevron.r$を求め、大きさ1のベクトルになることを確かめなさい。],
    [(3)　この状態が向きをそろえている$bold(n)$の角$theta$、$phi$を求め、定理と合うことを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  向きを変えて測ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$+z$の状態を、$z$軸から$60 degree$傾いた向きで測ると、$+ℏ slash 2$が出る確率はいくつですか。],
    [(2)　$hat(P)_+ = (I + bold(m) dot bold(sigma)) slash 2$について、$hat(P)_+^2 = hat(P)_+$を、積の公式を使って示しなさい。],
    [(3)　最初に$+z$を選び、次に$+x$を選び、最後に$z$成分を測ります。最初に選んだ原子の数を基準にします。2~つ目の装置を取りはずすと、3~つ目の装置で$-z$に出る割合はいくつですか。2~つ目の装置があるときとくらべなさい。],
  )
]

#deepdive[
  図2.1の球面上の点は、規格化したスピン状態を表します。2つの成分に同じ位相をかけても、点は動きません。

  $z$軸のまわりに角$alpha$だけ回す演算子は$ee^(-ii alpha sigma_z slash 2)$で、$alpha = 2 pi$では$-I$になります（第41巻確認問題10.3(2)）。

  したがって、1~周すると状態ベクトルの符号は変わりますが、各軸での測定確率は変わりません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([スピンをパウリ行列で表し、交換関係と反交換子の関係を確かめられる], [ステップ1・2、定義（パウリ行列、反交換子）、式を読む、確認問題2.1]),
  ([スピン状態を2成分で書き、ある向きのスピンの固有状態を求められる], [定義（スピン状態）、ステップ3、定理、図2.1、手が止まりやすいところ、確認問題2.2]),
  ([ある向きにそろえたスピンを、別の向きで測ったときの確率を求められる], [ステップ4、#study-ref("read-2")[解説例「3~つの装置を続けて通す」]、図2.2、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　磁場中のスピン])[
  磁場の中でスピンの向きがどう動くかを調べます。スピンは磁場のまわりを一定の速さで回り、回る磁場を加えると、向きをひっくり返せます。
]
]
