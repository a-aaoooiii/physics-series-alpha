#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：1重項の2つの粒子を左右に飛ばし、粒子1は向き a、粒子2は向き b でスピンの成分を測る。結果は +1 か −1。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 0.32, fill: c.orange-l, stroke: 0.8pt + c.orange)
  content((0, 0), lab(size: 8pt)[源])
  content((0, -0.45), anchor: "north", lab(size: 8pt, fill: c.orange)[1重項])
  line((-0.4, 0), (-2.55, 0), stroke: 0.8pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.5))
  line((0.4, 0), (2.55, 0), stroke: 0.8pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.5))
  content((-1.45, 0.12), anchor: "south", lab(size: 8pt)[粒子1])
  content((1.45, 0.12), anchor: "south", lab(size: 8pt)[粒子2])
  for (cx, ang, nm, vec) in ((-3.4, 70deg, [装置1], [$bold(a)$]), (3.4, 20deg, [装置2], [$bold(b)$])) {
    rect((cx - 0.75, -0.75), (cx + 0.75, 0.75), fill: c.blue-l, stroke: 0.8pt + c.blue)
    line((cx - 0.5 * calc.cos(ang), -0.5 * calc.sin(ang)), (cx + 0.5 * calc.cos(ang), 0.5 * calc.sin(ang)), stroke: 1.3pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.55))
    content((cx + 0.5 * calc.cos(ang) + 0.06, 0.5 * calc.sin(ang) - 0.04), anchor: "west", lab(size: 8.5pt, fill: c.blue)[#vec])
    content((cx, -0.85), anchor: "north", lab(size: 8pt)[#nm])
    content((cx, -1.23), anchor: "north", lab(size: 8pt, fill: c.sub)[結果$plus.minus 1$])
  }
  content((-3.4, 0.85), anchor: "south", lab(size: 8pt, fill: c.sub)[向き$bold(a)$の成分])
  content((3.4, 0.85), anchor: "south", lab(size: 8pt, fill: c.sub)[向き$bold(b)$の成分])
})

// 図7.2：2つの向きのなす角 θ と相関 E。1重項は E = −cos θ（青）、前もって値が決まった「直線の模型」は E = −1 + θ/90°（オレンジの破線）。
// 0°、90°、180° では一致し、その間では1重項のほうが強く相関する。点は 60° と 120° の値（解説例）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.6 / 180
  let sy = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -1 * sy - 0.15), (180 * sx + 0.35, -1 * sy - 0.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1 * sy - 0.15), (0, 1 * sy + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((180 * sx + 0.42, -1 * sy - 0.15), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 1 * sy + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$E$])
  line((0, 0), (180 * sx, 0), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  for d in (0, 60, 90, 120, 180) {
    line((d * sx, -1 * sy - 0.21), (d * sx, -1 * sy - 0.09), stroke: st)
    content((d * sx, -1 * sy - 0.25), anchor: "north", lab(size: 8pt, fill: c.sub)[$#d degree$])
  }
  for (v, t) in ((-1, [$-1$]), (0, [$0$]), (1, [$1$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  curve(d => (d * sx, -calc.cos(d * calc.pi / 180) * sy), 0, 180, n: 120, stroke: 1.2pt + c.blue)
  line((0, -1 * sy), (180 * sx, 1 * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (d, e, col) in ((60, -0.5, c.blue), (120, 0.5, c.blue), (60, -1 / 3, c.orange), (120, 1 / 3, c.orange)) {
    circle((d * sx, e * sy), radius: 0.06, fill: col, stroke: none)
  }
  content((5.0, 0.62 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[1重項：$-cos theta$])
  content((5.0, 0.2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[直線の模型：$-1 + theta slash 90 degree$])
})

#opener(no: 7, title: [もつれ], subtitle: [もつれた2粒子の相関は、前もって決まった値と局所性では説明できない])

#goals(time: [80〜100分],
  [#strong[もつれ]た状態を見分け、1重項の2~つの粒子を別々の向きで測ったときの相関を計算できる],
  [前もって決まった値と局所性から、#strong[ベルの不等式]を導ける],
  [1重項がベルの不等式を破る向きの組を示し、実験の結果が意味することと、もつれで信号を送れない理由を説明できる],
)

#prereq[第2節（スピン状態と向き）、第4節（積の形の状態、片方の測定）、第5節（3重項と1重項）、第40巻第2・#box[7節]（測定の公理、同時に測れる観測量）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

1935~年、アインシュタインたちは、第5節の1重項のように、離れた2~つの粒子の一方を測れば、もう一方の結果がかならずわかる状態を取り上げ、「測る前から値が決まっているのに、量子力学はそれを書いていないのではないか」と問いかけました。

長いあいだ、これは考え方の違いで、実験では決められない問題だと思われていました。1964~年、ベルは、前もって値が決まっていて、遠くの装置の向きに左右されないという考え方からは、ある不等式が出て、量子力学はそれを破ることを示しました。

この節では、その議論をたどり、量子力学の相関が、古典的な仕組みで説明できるものとどう違うのかを見ます。

#recall(src: [第2・4・#box[5節]])[
  - 1重項（第5節）：$|0, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$で、粒子を入れかえると$-1$~倍になります。3重項は入れかえで変わりません。
  - 積の形と片方の測定（第4節）：$c_(arrow.t arrow.t) c_(arrow.b arrow.b) - c_(arrow.t arrow.b) c_(arrow.b arrow.t) != 0$の状態は、積の形に書けません。粒子1を測ると、出た結果に合う項だけが残り、規格化し直した状態になります。
  - スピン状態と向き（第2節）：向き$bold(n)$をそろえた状態$chi_(bold(n))$では$chevron.l bold(sigma) chevron.r = bold(n)$で、向き$bold(m)$で測って$+ℏ slash 2$が出る確率は、$bold(m)$と$bold(n)$のなす角$Theta$を使って$cos^2 (Theta slash 2)$です。
]

#part[もつれた状態]

#definition(title: [定義　もつれ])[
  2~つの粒子の状態が、1~つずつの状態の積$|a chevron.r times.o |b chevron.r$の形に書けないとき、その状態を#strong[もつれた状態]（entangled state）と呼び、この性質を#strong[もつれ]（entanglement）と呼びます。
]

#readeq[
  - #strong[例]：1重項と、3重項の$|1, 0 chevron.r$はもつれた状態で、$lr(|arrow.t arrow.t chevron.r)$や$lr(|arrow.b arrow.b chevron.r)$はもつれていません。
  - #strong[意味]：もつれた状態では、粒子1だけの状態を1~つのベクトルでは表せず、2~つの粒子の測定の結果に相関があります。
]

#step(1, [1重項はどの向きでも同じ形])[
  スピンの成分を、$plus.minus ℏ slash 2$のかわりに$plus.minus 1$で表します。向き$bold(a)$の成分が$+1$の状態は$chi_(bold(a))$、$-1$の状態は反対の向きの$chi_(-bold(a))$です。状態
  $ 1 / sqrt(2) (chi_(bold(a)) times.o chi_(-bold(a)) - chi_(-bold(a)) times.o chi_(bold(a))) $
  は、粒子を入れかえると$-1$~倍になります。どの状態も3重項の部分と1重項の部分の和に分けられ、入れかえで3重項の部分は変わらず、1重項の部分だけが$-1$~倍になります。

  全体が$-1$~倍になるなら、3重項の部分は0です。この状態は1重項の定数倍で、規格化されているので、1重項と全体の位相だけが異なります。
]

#step(2, [別々の向きで測る])[
  図7.1のように、粒子1は向き$bold(a)$、粒子2は向き$bold(b)$で測ります。2~つの向きのなす角を$theta$とします。

  違う粒子の演算子は交換するので、先に粒子1を測ったとして考えます。ステップ1の形から、粒子1は$+1$と$-1$が$1 slash 2$ずつ出ます。

  $+1$が出ると粒子2は$chi_(-bold(a))$になり、向き$bold(b)$で$+1$が出る確率は、$-bold(a)$と$bold(b)$のなす角$pi - theta$を使って$cos^2 ((pi - theta) slash 2) = sin^2 (theta slash 2)$です。結果の組（粒子1、粒子2の順）の確率は
  $ P(+, +) = P(-, -) = 1 / 2 sin^2 theta / 2, quad P(+, -) = P(-, +) = 1 / 2 cos^2 theta / 2 $
  です（$P(-, -)$と$P(-, +)$も同じように求まります）。
]

#zu("7.1", fig71, [1重項の2~つの粒子を左右に飛ばし、粒子1は向き$bold(a)$、粒子2は向き$bold(b)$でスピンの成分を測る。結果はそれぞれ$+1$か$-1$。])

#theorem(title: [1重項の相関])[
  1重項の2~つの粒子を向き$bold(a)$、$bold(b)$で測ったとき、粒子1、2の結果$A$、$B$（$plus.minus 1$）の積$A B$の平均は
  $ E(bold(a), bold(b)) = P(+, +) + P(-, -) - P(+, -) - P(-, +) = - cos theta = - bold(a) dot bold(b) $
  です。この$E$を、2~つの結果の相関と呼びます。
]

#readeq[
  - #strong[同じ向き]：$theta = 0$では$E = -1$で、結果はかならず逆です。$theta = 180 degree$ではかならず同じ、$theta = 90 degree$では$E = 0$で、そろい方にかたよりがありません。
  - #strong[片方だけ]：粒子1だけを見ると、$P(+, +) + P(+, -) = 1 slash 2$で、$bold(b)$をどう選んでも$+1$と$-1$は半分ずつです。
]

#part[前もって決まった値で説明できるか]

#step(3, [前もって決まった値の模型])[
  1重項の相関を、次のような考え方で説明できるか調べます。2~つの粒子は、源を出るときに「どの向きで測られたら、どの結果を出すか」を書いた指示書$lambda$を持って出ていきます。

  粒子1の結果は$A(bold(a), lambda) = plus.minus 1$、粒子2の結果は$B(bold(b), lambda) = plus.minus 1$で決まり（値が前もって決まっている）、粒子1の結果は遠くの装置2の向き$bold(b)$によりません。

  これを局所性（locality）と呼び、$lambda$のように状態に書かれていない量を隠れた変数（hidden variable）と呼びます。

  指示書$lambda$の対が、装置の向きの選び方によらない割合$p_lambda$で来るとすると
  $ E(bold(a), bold(b)) = sum_lambda p_lambda A(bold(a), lambda) B(bold(b), lambda) $
  です。同じ向きでかならず逆になる（$E(bold(a), bold(a)) = -1$）には、$B(bold(a), lambda) = -A(bold(a), lambda)$でなければなりません（確認問題7.3）。
]

#step(4, [3~つの向きで比べる])[
  3~つの向き$bold(a)$、$bold(b)$、$bold(c)$をとり、$A(bold(a), lambda)$を短く$A_a$と書きます。$B = -A$と$A_b^2 = 1$から$A_a A_c = A_a A_b A_b A_c$なので
  $ E(bold(a), bold(b)) - E(bold(a), bold(c)) = - sum_lambda p_lambda (A_a A_b - A_a A_c) = - sum_lambda p_lambda A_a A_b (1 - A_b A_c) $
  です。$abs(A_a A_b) = 1$で、$1 - A_b A_c$は0以上なので
  $ abs(E(bold(a), bold(b)) - E(bold(a), bold(c))) <= sum_lambda p_lambda (1 - A_b A_c) = 1 + E(bold(b), bold(c)) $
  です（$sum_lambda p_lambda = 1$と$E(bold(b), bold(c)) = -sum_lambda p_lambda A_b A_c$を使いました）。
]

#theorem(title: [ベルの不等式])[
  測定方向の選択と独立に結果が前もって決まっていて、局所性が成り立ち、同じ向きではかならず逆の結果が出るとすると、どの3~つの向き$bold(a)$、$bold(b)$、$bold(c)$についても
  $ abs(E(bold(a), bold(b)) - E(bold(a), bold(c))) <= 1 + E(bold(b), bold(c)) $
  が成り立ちます。これを#strong[ベルの不等式]（Bell's inequality）と呼びます。
]

#readeq[
  - #strong[何を仮定したか]：量子力学は使っていません。使ったのは、前もって決まった値、局所性、向きによらない割合$p_lambda$、同じ向きでの逆の結果だけです。
  - #strong[何を比べるか]：3~つの相関はどれも実験で測れる量なので、不等式が成り立つかどうかは、実験で確かめられます。
]

#example("read-7",split:false,title: [直線の模型と1重項])[
  ステップ3の模型の例として、指示書$lambda$を平面の中の向きとし、どの向きも同じ割合で来るとします。

  粒子1は、$bold(a)$と$lambda$のなす角が$90 degree$より小さければ$+1$、大きければ$-1$を出し、粒子2は$bold(b)$で同じ判定をして符号を逆にします。

  $bold(a)$と$bold(b)$の判定が食い違うと$A B = +1$で、その$lambda$は角$theta$の扇形2~つ分、割合$theta slash 180 degree$なので
  $ E = -(1 - theta / (180 degree)) + theta / (180 degree) = -1 + theta / (90 degree) $
  です。同じ平面の中で、$bold(a)$から$60 degree$~回した向きを$bold(b)$、$120 degree$~回した向きを$bold(c)$とします。模型では$E(bold(a), bold(b)) = E(bold(b), bold(c)) = -1 slash 3$、$E(bold(a), bold(c)) = 1 slash 3$なので、左辺も右辺も$2 slash 3$で、不等式を満たします。

  1重項では$-cos 60 degree = -1 slash 2$、$-cos 120 degree = 1 slash 2$なので
  $ abs(-1 / 2 - 1 / 2) = 1 > 1 + (-1 / 2) = 1 / 2 $
  で、不等式を破ります（図7.2）。
]

#zu("7.2", fig72, [2~つの向きのなす角$theta$と相関$E$。1重項は$-cos theta$、前もって値が決まった直線の模型は$-1 + theta slash 90 degree$。$0 degree$、$90 degree$、$180 degree$では一致するが、その間では1重項のほうが強く相関する。点は#study-ref("read-7")[解説例「直線の模型と1重項」]の$60 degree$と$120 degree$の値。])

#step(5, [実験とその意味])[
  1970~年代から、もつれた光子の偏光を使って、同じ形の実験がくり返されてきました。実際の装置では同じ向きでの完全な相関がわずかにくずれるので、それを仮定しない形の不等式（深追い注意）を使います。

  結果は量子力学の予言どおりで、その不等式は破れていました。2015~年には、検出の取りこぼしや装置どうしの通信といった抜け穴をふさいだ実験でも、破れが確かめられています。

  もつれた光子の実験でベルの不等式の破れを確かめ、量子情報の研究を切り開いた研究者に、2022年のノーベル物理学賞が贈られました。

  実験結果は、測定方向の選択とは独立に各方向の結果が決まっていて、遠くの相手の設定には左右されないという模型の予測と一致しません。

  1重項の片方だけを測ると、どの方向を選んでも結果は半々です。ベルの不等式が制限するのは、2人が結果を持ち寄って比べたときの相関です。
]

#stuck[
  #qa(
    [粒子1を測った瞬間に、遠くの粒子2の状態が変わるなら、光より速く情報が送れてしまうのではありませんか。],
    [送れません。粒子2だけを見ている人には、粒子1をどの向きで測っても、測らなくても、$+1$と$-1$が半分ずつ出るだけです（式を読む、確認問題7.2）。相関は、2~人の記録をふつうの通信で持ち寄って比べたときに、はじめて見えます。],
  )
]

#misread[
  「1重項の2~つの粒子は、源を出るときにスピンがある向き$bold(n)$とその逆の向きにそろっていて（$chi_(bold(n)) times.o chi_(-bold(n))$）、測るとその向きがわかるだけだ」は誤りです。

  そうだとすると、同じ向き$bold(a)$で測っても、$bold(n)$が$bold(a)$からずれた分だけ結果がそろうことがあり、かならず逆になる1重項の性質が出ません（確認問題7.3(3)）。

  結果まで前もって決めた模型（#study-ref("read-7")[解説例「直線の模型と1重項」]）なら逆にできますが、ベルの不等式に縛られます。
]

#summary[積の形に書けない状態がもつれた状態で、1重項の相関は$E = -cos theta$です。\ 1重項は、前もって決まった値と局所性から出るベルの不等式を破ります。]

#exercise("E7-0", [同じ結果の割合から角度を知る],kind:[例題])[
スピン$1 slash 2$の対を毎回同じ1重項に用意し、片方ずつ別の軸で測ります。各結果を$plus.minus 1$で表すと、2人の結果が同じになる確率は$3 slash 4$でした。

2つの測定方向のなす角を$0 degree$から$180 degree$の範囲で求め、両方が$+1$になる確率も答えてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  もつれた状態を見分け、相関を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(lr(|arrow.t arrow.t chevron.r) + lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r) + lr(|arrow.b arrow.b chevron.r)) slash 2$は、もつれていますか。$(lr(|arrow.t arrow.t chevron.r) + lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) slash sqrt(3)$についても答えなさい。],
    [(2)　$(lr(|arrow.t arrow.t chevron.r) + lr(|arrow.b arrow.b chevron.r)) slash sqrt(2)$を$x$の向きの状態$lr(|plus.minus chevron.r) = (lr(|arrow.t chevron.r) plus.minus lr(|arrow.b chevron.r)) slash sqrt(2)$で書き直し、$z$の向きでも$x$の向きでも、2~つの結果がかならず同じになることを示しなさい。],
    [(3)　1重項で、粒子1を$z$の向き、粒子2を$x$の向きで測るときの4~つの確率と$E$を求め、$-cos 90 degree$と比べなさい。],
  )
]

#exercise("s7.2", [7.2])[
  1重項の相関を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2方向のなす角を$theta$とします。符号がそろう2通りは各$sin^2 (theta slash 2) slash 2$、異なる2通りは各$cos^2 (theta slash 2) slash 2$です。確率の和が1になり、結果の積の平均が$E=-cos theta$になることを確かめなさい。],
    [(2)　粒子2で$+1$が出る確率$P(+, +) + P(-, +)$は、$bold(a)$の選び方によらず$1 slash 2$になることを示し、もつれで信号を送れない理由を説明しなさい。],
    [(3)　平面の中で$bold(b)$を$bold(a)$から$45 degree$、$bold(c)$を$90 degree$の向きにとると、1重項はベルの不等式を破ることを示し、実験で破れが見つかったことの意味を説明しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  前もって決まった値の模型を調べます。(1)と(2)では、測定方向と独立な確率$p_lambda$で指示書$lambda$を配ります。各粒子の結果$A(bold(a),lambda), B(bold(b),lambda)$は自分の方向と指示書だけで決まり、値は$plus.minus 1$です。相関$E$は積の平均です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$E(bold(a), bold(a)) = -1$なら、$B(bold(a), lambda) = -A(bold(a), lambda)$が、$p_lambda > 0$のすべての指示書で成り立つことを示しなさい。],
    [(2)　どの単位ベクトル$bold(n)$でも$E(bold(n),bold(n))=-1$とします。このとき、$abs(E(bold(a), bold(b)) + E(bold(a), bold(c))) <= 1 - E(bold(b), bold(c))$も成り立つことを示しなさい。],
    [(3)　2~つの粒子が、平面内の向き$bold(n)$と$-bold(n)$をそろえた積の形の状態$chi_(bold(n)) times.o chi_(-bold(n))$で来て、$bold(n)$が平面の中で一様にばらつくとします。同じ平面の2方向$bold(a)$、$bold(b)$のなす角を$theta$とします。このとき、$E = -(cos theta) slash 2$になることを示し、$E(bold(a), bold(a)) = -1$にならないことを確かめなさい。],
  )
]

#deepdive[
  確認問題7.3では、対ごとに違う向きの積の状態を用意します。方向を知らなくても、測定結果の積の平均は、方向ごとに計算してから平均できます。

  たとえば、方向の違う2種類の対が同じ割合で届く場合を考えます。各種類の相関を$E_1,E_2$とすると、全体の相関は$(E_1+E_2) slash 2$です。連続した方向を等しく混ぜるときは、和を角度についての積分に置き換えます。

  一方、1重項では、測定方向をどちらも同じ向きにすると相関は常に$-1$です。別々の軸での相関を比べる前に、まず同じ軸で2つの予測を比べてみましょう。記録を照合するときは、同じ対の結果を組にします。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([もつれた状態を見分け、1重項の2~つの粒子を別々の向きで測ったときの相関を計算できる], [定義（もつれ）、式を読む、ステップ1・2、図7.1、定理（1重項の相関）、確認問題7.1・7.2]),
  ([前もって決まった値と局所性から、ベルの不等式を導ける], [ステップ3・4、定理（ベルの不等式）、式を読む、確認問題7.3]),
  ([1重項がベルの不等式を破る向きの組を示し、実験の結果が意味することと、もつれで信号を送れない理由を説明できる], [#study-ref("read-7")[解説例「直線の模型と1重項」]、図7.2、ステップ5、手が止まりやすいところ、よくある誤解、確認問題7.2]),
)

#nextsec([第43巻　量子力学Ⅵ])[
  厳密には解けない問題を、解ける問題からのずれとして少しずつ近似する摂動論と、変分法・WKB近似を学びます。

  この巻のスピンと角運動量の合成は、原子の準位が磁場やスピン軌道相互作用で分かれる様子を計算するときに使います。
]
]
