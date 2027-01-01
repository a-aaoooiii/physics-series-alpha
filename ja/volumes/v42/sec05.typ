#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.2：j_1 = 2、j_2 = 1 の積の基底 |m_1⟩|m_2⟩（15 個の点）を、横に m_1、縦に m_2 をとって並べた図。
// 右上から左下への斜めの線の上は M = m_1 + m_2 が同じ。線の上の点の数は M = 3, 2, …, −3 で 1, 2, 3, 3, 3, 2, 1。
// 数が増えるたびに新しい J が始まるので、J = 3, 2, 1 になる（7 + 5 + 3 = 15）。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.95
  for M in range(-3, 4) {
    let a = calc.max(-2, M - 1)
    let b = calc.min(2, M + 1)
    line(((a - 0.35) * s, (M - a + 0.35) * s), ((b + 0.35) * s, (M - b - 0.35) * s), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
    content(((b + 0.38) * s, (M - b - 0.38) * s), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$#M$])
  }
  for m1 in range(-2, 3) {
    for m2 in range(-1, 2) {
      circle((m1 * s, m2 * s), radius: 0.075, fill: c.blue, stroke: none)
    }
  }
  for v in range(-2, 3) {
    content((v * s, 1.62 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for v in range(-1, 2) {
    content((-2.62 * s, v * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  content((0, 2.05 * s), anchor: "south", lab(size: 8pt)[$m_1$])
  content((-3.1 * s, 0), anchor: "east", lab(size: 8pt)[$m_2$])
  content((3.0 * s, 1.0 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[破線の端の数字が$M$])
})

// 図5.1：Ĥ = A Ŝ_1·Ŝ_2（A > 0）の準位。3重項（S = 1、3つの状態）は Aℏ²/4、1重項（S = 0）は −3Aℏ²/4 で、差は Aℏ²。
// 縦軸は Aℏ² を単位にしたエネルギー。水素原子の 21 cm の電波は、この差に当たる。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.6
  line((0, -1.0 * sy), (0, 0.6 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 0.62 * sy), anchor: "south", lab(size: 8pt)[$E slash (A ℏ^2)$])
  line((0, 0), (-0.07, 0), stroke: 0.6pt + c.sub)
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[$0$])
  for (y, t) in ((0.25, [$1 slash 4$]), (-0.75, [$-3 slash 4$])) {
    line((0, y * sy), (-0.07, y * sy), stroke: 0.6pt + c.sub)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0.5, 0.25 * sy), (2.6, 0.25 * sy), stroke: 1.4pt + c.orange)
  for k in range(3) {
    circle((0.9 + k * 0.6, 0.25 * sy + 0.14), radius: 0.06, fill: c.orange, stroke: none)
  }
  content((2.7, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[3重項（$S = 1$）])
  line((0.5, -0.75 * sy), (2.6, -0.75 * sy), stroke: 1.4pt + c.blue)
  circle((1.5, -0.75 * sy + 0.14), radius: 0.06, fill: c.blue, stroke: none)
  content((2.7, -0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[1重項（$S = 0$）])
  line((1.2, -0.75 * sy + 0.05), (1.2, 0.25 * sy - 0.05), stroke: 0.6pt + c.ink, mark: (start: ">", end: ">", fill: c.ink, scale: 0.4))
  content((1.27, -0.25 * sy), anchor: "west", lab(size: 8pt)[$A ℏ^2$])
})

#opener(no: 5, title: [角運動量の合成], subtitle: [2~つのスピンの和を1~つの角運動量として調べ、3重項と1重項に分ける])

#goals(time: [70〜90分],
  [2~つの角運動量の和も角運動量の交換関係を満たすことを示せる],
  [2~つのスピン$1 slash 2$を合成して、#strong[3重項と1重項]を作れる],
  [#strong[角運動量の合成]で出る量子数の範囲と、$hat(bold(S))_1 dot hat(bold(S))_2$の値を使える],
)

#prereq[第2節（パウリ行列）、第4節（テンソル積、片方にはたらく演算子）、第40巻第8節（時間発展演算子）、第41巻第2・#box[3節]（角運動量の交換関係、昇降演算子、角運動量の固有値）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水素原子の電子と陽子はどちらもスピン$1 slash 2$をもち、ヘリウム原子には電子が2~つあります。電子が1~つでも、軌道角運動量とスピンという2~つの角運動量があります。

このように角運動量が2~つあるとき、その和も1~つの角運動量としてふるまうでしょうか。この節では、2~つのスピンの和を調べ、全体のスピンの大きさで状態を分けます。

結果は、原子の準位の細かい分かれ方や、宇宙から届く水素原子の21~cmの電波の説明に使われます。

#recall(src: [第2・#box[4節]、第40巻第8節、第41巻第2・#box[3節]])[
  - 角運動量の交換関係と固有値（第41巻第2・#box[3節]）：$[hat(J)_x, hat(J)_y] = ii ℏ hat(J)_z$（$x, y, z$を順にずらした2~つの式も）を満たす$hat(bold(J))$（第41巻では$hat(bold(L))$、$l$と書きました）では、$hat(J)^2$の固有値は$j (j + 1) ℏ^2$（$j = 0, 1 slash 2, 1, 3 slash 2, dots$）、$hat(J)_z$の固有値は$m ℏ$（$m = -j, dots, j$）です。昇降演算子$hat(J)_plus.minus = hat(J)_x plus.minus ii hat(J)_y$は、$hat(J)_plus.minus |j, m chevron.r = ℏ sqrt((j minus.plus m)(j plus.minus m + 1)) |j, m plus.minus 1 chevron.r$を与えます。
  - スピン$1 slash 2$（第2節）：$hat(S)_+ lr(|arrow.b chevron.r) = ℏ lr(|arrow.t chevron.r)$、$hat(S)_- lr(|arrow.t chevron.r) = ℏ lr(|arrow.b chevron.r)$で、$hat(S)_+ lr(|arrow.t chevron.r) = hat(S)_- lr(|arrow.b chevron.r) = 0$です。
  - 片方にはたらく演算子（第4節）：粒子1のスピンは$hat(bold(S))_1 = hat(bold(S)) times.o hat(1)$、粒子2は$hat(bold(S))_2 = hat(1) times.o hat(bold(S))$で、違う粒子の演算子どうしは交換します。
  - 時間発展（第40巻第8節）：$hat(H)$の固有状態$|n chevron.r$（固有値$E_n$）で展開すると、$|psi(t) chevron.r = sum_n ee^(-ii E_n t slash ℏ) |n chevron.r chevron.l n|psi(0) chevron.r$です。
]

#part[和も角運動量]

#step(1, [和の交換関係])[
  2~つのスピンの和$hat(bold(S)) = hat(bold(S))_1 + hat(bold(S))_2$の成分の交換子を計算します。違う粒子の演算子は交換するので、粒子1どうしと粒子2どうしの項だけが残り
  $ [hat(S)_x, hat(S)_y] = [hat(S)_(1 x), hat(S)_(1 y)] + [hat(S)_(2 x), hat(S)_(2 y)] = ii ℏ (hat(S)_(1 z) + hat(S)_(2 z)) = ii ℏ hat(S)_z $
  です。ほかの組も同じなので、和も角運動量の交換関係を満たし、第41巻第3節から、$hat(S)^2$と$hat(S)_z$の固有値は$S (S + 1) ℏ^2$と$M ℏ$（$M = -S, dots, S$）です。
]

#definition(title: [定義　角運動量の合成])[
  2~つの角運動量$hat(bold(J))_1$、$hat(bold(J))_2$（違う粒子のもの、または軌道とスピンのように違う自由度のもの）の和$hat(bold(J)) = hat(bold(J))_1 + hat(bold(J))_2$を1~つの角運動量として扱い、$hat(J)^2$と$hat(J)_z$の同時固有状態を作ることを、#strong[角運動量の合成]（addition of angular momenta）と呼びます。
]

#readeq[
  - #strong[$z$成分]：積の基底$|j_1, m_1 chevron.r times.o |j_2, m_2 chevron.r$では、$hat(J)_z = hat(J)_(1 z) + hat(J)_(2 z)$は決まった値$M ℏ$（$M = m_1 + m_2$）をとります。
  - #strong[大きさ]：$hat(J)^2$には$hat(bold(J))_1 dot hat(bold(J))_2$の項があり、$x$、$y$成分を含むので、積の基底はふつう$hat(J)^2$の固有状態ではありません。合成とは、積の基底の重ね合わせで$hat(J)^2$の固有状態を作ることです。
]

#part[2~つのスピン$1 slash 2$]

#step(2, [いちばん大きな$M$から始める])[
  積の基底の$M$は、$lr(|arrow.t arrow.t chevron.r)$が$1$、$lr(|arrow.t arrow.b chevron.r)$と$lr(|arrow.b arrow.t chevron.r)$が$0$、$lr(|arrow.b arrow.b chevron.r)$が$-1$です。$M = 1$の状態は$lr(|arrow.t arrow.t chevron.r)$だけで、$M <= S$なので$S >= 1$です。

  $S > 1$なら$M = S$の状態もあるはずですが、$M$は1をこえないので、$S = 1$です。$|S, M chevron.r$と書くと、$|1, 1 chevron.r = lr(|arrow.t arrow.t chevron.r)$です。
]

#step(3, [下げる演算子で残りを作る])[
  $hat(S)_- = hat(S)_(1 -) + hat(S)_(2 -)$を$lr(|arrow.t arrow.t chevron.r)$にほどこすと、$ℏ lr(|arrow.b arrow.t chevron.r) + ℏ lr(|arrow.t arrow.b chevron.r)$です。一方、第41巻の係数から$hat(S)_- |1, 1 chevron.r = sqrt(2) ℏ |1, 0 chevron.r$なので
  $ |1, 0 chevron.r = 1 / sqrt(2) (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) $
  です。もう1~回ほどこすと$hat(S)_- |1, 0 chevron.r = sqrt(2) ℏ lr(|arrow.b arrow.b chevron.r)$なので、$|1, -1 chevron.r = lr(|arrow.b arrow.b chevron.r)$です。
]

#step(4, [残った1~つの状態])[
  $M = 0$の空間は2~次元なので、$|1, 0 chevron.r$に直交する状態$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$が残ります。これに$hat(S)_+$をほどこすと、$(ℏ lr(|arrow.t arrow.t chevron.r) - ℏ lr(|arrow.t arrow.t chevron.r)) slash sqrt(2) = 0$です。

  第41巻第3節の$hat(S)^2 = hat(S)_- hat(S)_+ + hat(S)_z^2 + ℏ hat(S)_z$にあてはめると、$hat(S)_+$も$hat(S)_z$も0を与えるので$hat(S)^2$の値は0で、これは$S = 0$の$|0, 0 chevron.r$です。
]

#definition(title: [定義　3重項と1重項])[
  2~つのスピン$1 slash 2$を合成した、全体のスピンが$S = 1$の3~つの状態
  $ |1, 1 chevron.r = lr(|arrow.t arrow.t chevron.r), quad |1, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) / sqrt(2), quad |1, -1 chevron.r = lr(|arrow.b arrow.b chevron.r) $
  を#strong[3重項]（triplet）、$S = 0$の1~つの状態$|0, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$を#strong[1重項]（singlet）と呼びます。
]

#readeq[
  - #strong[数]：$3 + 1 = 4 = 2 times 2$で、テンソル積の次元と合います。
  - #strong[入れかえ]：粒子1と粒子2を入れかえると、3重項はどれも変わらず（対称）、1重項は$-1$~倍になります（反対称）。
  - #strong[1重項]：第4節で見た、積の形に書けない状態です。全体のスピンが0なので、どの向きの成分も和が0で、2~つのスピンの成分はかならず逆向きに出ます（$x$の向きは確認問題5.2）。
]

#step(5, [$hat(bold(S))_1 dot hat(bold(S))_2$の値])[
  $hat(S)^2 = hat(S)_1^2 + hat(S)_2^2 + 2 hat(bold(S))_1 dot hat(bold(S))_2$（違う粒子の演算子は交換）から、$|S, M chevron.r$では
  $ hat(bold(S))_1 dot hat(bold(S))_2 = 1 / 2 (hat(S)^2 - hat(S)_1^2 - hat(S)_2^2) = ℏ^2 / 2 (S (S + 1) - 3 / 4 - 3 / 4) $
  です。3重項では$ℏ^2 slash 4$、1重項では$-3 ℏ^2 slash 4$です。2~つのスピンが$hat(H) = A hat(bold(S))_1 dot hat(bold(S))_2$の形で相互作用すると、3重項と1重項のエネルギーは$A ℏ^2$だけ違います（図5.1）。
]

#example("read-5",split:false,title: [水素原子の21~cmの電波])[
  水素原子のいちばん低い状態では、電子のスピンと陽子のスピンが$A hat(bold(S))_1 dot hat(bold(S))_2$（$A > 0$）の形で相互作用し、1重項が3重項より$A ℏ^2 = 5.87 times 10^(-6)$~eVだけ低くなります。

  3重項から1重項に移るときに出る電磁波の波長は、$h c = 1240$~eV·nmを使って
  $ lambda = (h c) / (A ℏ^2) = 1240 / (5.87 times 10^(-6)) "nm" approx 2.11 times 10^8 "nm" = 21.1 "cm" $
  です。宇宙にある水素の雲からこの電波が届くので、電波望遠鏡で、銀河の中の水素の分布や動きが調べられています。
]

#zu("5.1", fig51, [$hat(H) = A hat(bold(S))_1 dot hat(bold(S))_2$（$A > 0$）の準位。3重項（3~つの状態）は$A ℏ^2 slash 4$、1重項は$-3 A ℏ^2 slash 4$で、差は$A ℏ^2$。])

#part[一般の合成]

#step(6, [状態を$M$ごとに数える])[
  $j_1$と$j_2$を合成します（$j_1 >= j_2$とします）。積の基底は$(2 j_1 + 1)(2 j_2 + 1)$~個で、$M = m_1 + m_2$ごとに数えると、図5.2のように、いちばん大きな$M = j_1 + j_2$から1~つ下がるたびに1~つずつ増え、$M = j_1 - j_2$からはしばらく同じ数で、最後は減っていきます。

  1~つの$J$は$M = J, J - 1, dots, -J$に1~つずつ状態をもつので、数が1~つ増える$M$ごとに、新しい$J$が始まります。
]

#theorem(title: [角運動量の合成の規則])[
  $j_1$と$j_2$を合成すると、全体の量子数$J$は
  $ J = j_1 + j_2, quad j_1 + j_2 - 1, quad dots, quad abs(j_1 - j_2) $
  の値を1~つずつとります。
]

#readeq[
  - #strong[数の確かめ]：$J$ごとに$2 J + 1$~個の状態があり、合計は$(2 j_1 + 1)(2 j_2 + 1)$になります（確認問題5.3）。
  - #strong[ベクトルの三角形]：大きさ$j_1$と$j_2$のベクトルを足すと、和の大きさは$abs(j_1 - j_2)$から$j_1 + j_2$の間です。量子力学では、その間の値を1ずつとびとびにとります。
]

#zu("5.2", fig52, [$j_1 = 2$、$j_2 = 1$の積の基底（15~個の点）を、$m_1$と$m_2$で並べた図。破線の上は$M = m_1 + m_2$が同じで、点の数は$M = 3, 2, dots, -3$の順に1、2、3、3、3、2、1。$J = 3, 2, 1$になる。])

#stuck[
  #qa(
    [$lr(|arrow.t arrow.b chevron.r)$は全体の$M$が0なので、$S = 0$の1重項ではないのですか。],
    [$M = 0$の状態は、$S = 1$にも$S = 0$にもあります。$lr(|arrow.t arrow.b chevron.r) = (|1, 0 chevron.r + |0, 0 chevron.r) slash sqrt(2)$なので、全体のスピンの大きさを測ると、$S = 1$（$hat(S)^2 = 2 ℏ^2$）と$S = 0$が$1 slash 2$ずつ出ます。$M$だけでは$S$は決まりません。],
  )
]

#misread[
  「2~つのスピンが同じ向きなら、$hat(bold(S))_1 dot hat(bold(S))_2$は大きさの積$(sqrt(3) ℏ slash 2)^2 = 3 ℏ^2 slash 4$になる」は誤りです。3重項の値は$ℏ^2 slash 4$です。

  2~つのスピンの$x$、$y$成分は決まった値をもたないので、古典的なベクトルのように、そろえて並べることはできません。
]

#summary[角運動量を合成すると、$J$は$abs(j_1 - j_2)$から$j_1 + j_2$までを1ずつとります。\ 2~つのスピン$1 slash 2$は、3重項（$S = 1$）と1重項（$S = 0$）に分かれます。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  2~つのスピンの和を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(bold(S))_1 dot hat(bold(S))_2 = hat(S)_(1 z) hat(S)_(2 z) + (hat(S)_(1 +) hat(S)_(2 -) + hat(S)_(1 -) hat(S)_(2 +)) slash 2$を示しなさい。],
    [(2)　(1)を使って、$lr(|arrow.t arrow.t chevron.r)$で$hat(S)^2 = 2 ℏ^2$になることを確かめなさい。],
    [(3)　$hat(S)^2 lr(|arrow.t arrow.b chevron.r)$を計算し、$lr(|arrow.t arrow.b chevron.r)$が$hat(S)^2$の固有状態でないことを示しなさい。],
    [(4)　差$hat(bold(S))_1 - hat(bold(S))_2$は、角運動量の交換関係を満たさないことを示しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  1重項と、スピンどうしの相互作用を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1重項を$x$の向きの状態$lr(|plus.minus chevron.r) = (lr(|arrow.t chevron.r) plus.minus lr(|arrow.b chevron.r)) slash sqrt(2)$で書き直すと、$(lr(|+ - chevron.r) - lr(|- + chevron.r)) slash sqrt(2)$の形（全体の符号を除く）になることを示しなさい。],
    [(2)　$hat(H) = A hat(bold(S))_1 dot hat(bold(S))_2$で、はじめ$lr(|arrow.t arrow.b chevron.r)$の状態が、時刻$t$に$lr(|arrow.b arrow.t chevron.r)$に見つかる確率を求めなさい。],
    [(3)　水素の波長21~cmの電波を出す準位差は$A ℏ^2=5.87 times 10^(-6)$~eVです。振動数を求めなさい（$h = 4.14 times 10^(-15)$~eV·s）。],
  )
]

#exercise("s5.3", [5.3])[
  一般の合成の規則を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$j_1 = 1$と$j_2 = 1 slash 2$を合成したときの$J$の値を答え、状態の数が合うことを確かめなさい。],
    [(2)　$j_1 = j_2 = 2$では、$J$の値を答え、状態の数の合計が$5 times 5 = 25$になることを確かめなさい。],
    [(3)　3~つのスピン$1 slash 2$を合成すると、全体の$J$は何と何が、それぞれいくつずつ出ますか。],
  )
]

#deepdive[
  3重項と1重項では、2つのスピンの内積の値が違います。内積に比例する相互作用を考えると、全体のスピンの値からエネルギーを求められます。

  合成した状態を積の基底で書くときの係数は、次の節で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2~つの角運動量の和も角運動量の交換関係を満たすことを示せる], [ステップ1、定義（角運動量の合成）、式を読む、確認問題5.1]),
  ([2~つのスピン$1 slash 2$を合成して、3重項と1重項を作れる], [ステップ2〜4、定義（3重項と1重項）、手が止まりやすいところ、確認問題5.1・5.2]),
  ([角運動量の合成で出る量子数の範囲と、$hat(bold(S))_1 dot hat(bold(S))_2$の値を使える], [ステップ5・6、定理、図5.1・5.2、#study-ref("read-5")[解説例「水素原子の21~cmの電波」]、よくある誤解、確認問題5.2・5.3]),
)

#nextsec([第6節　クレブシュ-ゴルダン係数])[
  合成した状態$|J, M chevron.r$を、積の基底で書いたときの係数を求めます。軌道角運動量$1$とスピン$1 slash 2$の合成を例に、係数の表の作り方を学びます。
]
]
