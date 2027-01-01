#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：l = 1 とスピン 1/2 のクレブシュ-ゴルダン係数の表。行は積の基底 |m_l⟩|m_s⟩、列は合成した状態 |J, M⟩。
// どちらも M の大きい順に並べると、0でない係数は M ごとの小さなブロック（オレンジの枠）に集まる。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.4
  let h = 0.62
  let r13 = [$sqrt(1 slash 3)$]
  let r23 = [$sqrt(2 slash 3)$]
  let m13 = [$-sqrt(1 slash 3)$]
  let m23 = [$-sqrt(2 slash 3)$]
  let cols = ([$3 slash 2, 3 slash 2$], [$3 slash 2, 1 slash 2$], [$1 slash 2, 1 slash 2$], [$3 slash 2, -1 slash 2$], [$1 slash 2, -1 slash 2$], [$3 slash 2, -3 slash 2$])
  let rows = ([$|1 chevron.r lr(|arrow.t chevron.r)$], [$|1 chevron.r lr(|arrow.b chevron.r)$], [$|0 chevron.r lr(|arrow.t chevron.r)$], [$|0 chevron.r lr(|arrow.b chevron.r)$], [$lr(|-1 chevron.r) lr(|arrow.t chevron.r)$], [$lr(|-1 chevron.r) lr(|arrow.b chevron.r)$])
  let vals = (
    ([$1$], none, none, none, none, none),
    (none, r13, r23, none, none, none),
    (none, r23, m13, none, none, none),
    (none, none, none, r23, r13, none),
    (none, none, none, r13, m23, none),
    (none, none, none, none, none, [$1$]),
  )
  for i in range(6) {
    for j in range(6) {
      let v = vals.at(i).at(j)
      rect((j * w, -i * h), ((j + 1) * w, -(i + 1) * h), fill: if v == none { white } else { c.blue-l }, stroke: 0.4pt + c.line)
      content(((j + 0.5) * w, -(i + 0.5) * h), lab(size: 8pt, fill: if v == none { c.sub } else { c.ink })[#if v == none [$0$] else [#v]])
    }
    content((-0.1, -(i + 0.5) * h), anchor: "east", lab(size: 8pt)[#rows.at(i)])
  }
  for j in range(6) {
    content(((j + 0.5) * w, 0.08), anchor: "south", lab(size: 8pt)[#cols.at(j)])
  }
  content((-0.1, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.sub)[行：$|m_l chevron.r |m_s chevron.r$ 　列：$J, M$])
  for (i0, n) in ((0, 1), (1, 2), (3, 2), (5, 1)) {
    rect((i0 * w, -i0 * h), ((i0 + n) * w, -(i0 + n) * h), stroke: 1.2pt + c.orange)
  }
  content((6 * w + 0.15, -0.5 * h), anchor: "west", lab(size: 8pt, fill: c.orange)[$M = 3 slash 2$])
  content((6 * w + 0.15, -2 * h), anchor: "west", lab(size: 8pt, fill: c.orange)[$M = 1 slash 2$])
  content((6 * w + 0.15, -4 * h), anchor: "west", lab(size: 8pt, fill: c.orange)[$M = -1 slash 2$])
  content((6 * w + 0.15, -5.5 * h), anchor: "west", lab(size: 8pt, fill: c.orange)[$M = -3 slash 2$])
})

// 図6.2：l = 1 の電子の3つの状態で、スピンの向きによらず電子がある角度の分布（z 軸を含む面。原点からの距離が値、3つとも同じ縮尺）。
// |3/2, 3/2⟩ は 3 sin²θ/(8π)、|3/2, 1/2⟩ は (sin²θ + 4cos²θ)/(8π)、|1/2, 1/2⟩ は 1/(4π) で球対称。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 8.0
  let panels = (
    (0, t => 3 * calc.pow(calc.sin(t), 2) / (8 * calc.pi), [$|3 slash 2, 3 slash 2 chevron.r$]),
    (3.0, t => (calc.pow(calc.sin(t), 2) + 4 * calc.pow(calc.cos(t), 2)) / (8 * calc.pi), [$|3 slash 2, 1 slash 2 chevron.r$]),
    (6.0, t => 1 / (4 * calc.pi), [$|1 slash 2, 1 slash 2 chevron.r$]),
  )
  for (cx, f, t) in panels {
    line((cx, -1.45), (cx, 1.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    curve(th => (cx + k * f(th) * calc.sin(th), k * f(th) * calc.cos(th)), 0, 2 * calc.pi, n: 160, close: true, fill: c.blue-l, stroke: 0.8pt + c.blue)
    content((cx, -1.55), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0.05, 1.5), anchor: "south-west", lab(size: 8pt)[$z$])
})

#opener(no: 6, title: [クレブシュ-ゴルダン係数], subtitle: [合成した状態に積の基底がどれだけ混ざるかを、係数の表にする])

#goals(time: [70〜90分],
  [#strong[クレブシュ-ゴルダン係数]の意味を説明し、$M = m_1 + m_2$以外の係数が0になる理由を言える],
  [いちばん上の状態から下げる演算子と直交性を使って、軌道$l = 1$とスピン$1 slash 2$の係数の表を作れる],
  [係数から、測定の確率を求めたり、積の基底を合成した状態で書き直したりできる],
)

#prereq[第4・#box[5節]（テンソル積、角運動量の合成、3重項と1重項）、第40巻第2・#box[3節]（測定の公理）、第41巻第3・#box[4節]（昇降演算子、球面調和関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子の中の電子の状態は、軌道角運動量とスピンを合成した全体の角運動量$J$で分類されます。一方、磁場をかけたときの力や、光を吸うときの規則は、軌道の$m_l$やスピンの$m_s$ごとに決まっています。

合成した状態に、どの$m_l$と$m_s$の組がどれだけ混ざっているかがわかれば、2~つの見方を行き来できます。

その混ざり方の係数が、この節のクレブシュ-ゴルダン係数です。

#recall(src: [第5節、第40巻第2・#box[3節]、第41巻第3・#box[4節]])[
  - 角運動量の合成（第5節）：$j_1$と$j_2$を合成すると、$J = j_1 + j_2, dots, abs(j_1 - j_2)$で、$M = m_1 + m_2$です。いちばん上の状態を$hat(J)_- = hat(J)_(1 -) + hat(J)_(2 -)$で下げ、残りを直交性で決めて作りました。
  - 昇降演算子（第41巻第3節）：$hat(J)_plus.minus |j, m chevron.r = ℏ sqrt((j minus.plus m)(j plus.minus m + 1)) |j, m plus.minus 1 chevron.r$です。
  - 測定の公理（第40巻第2・#box[3節]）：正規直交基底で$|psi chevron.r = sum c_n |n chevron.r$と書くと$c_n = chevron.l n|psi chevron.r$で、$abs(c_n)^2$がその結果の出る確率です。
  - 球面調和関数（第41巻第4節）：$abs(Y_(1 0))^2 = 3 cos^2 theta slash (4 pi)$、$abs(Y_(1, plus.minus 1))^2 = 3 sin^2 theta slash (8 pi)$です。
]

#part[係数の意味]

#step(1, [2~つの基底])[
  $j_1$と$j_2$を合成した空間には、2~組の正規直交基底があります。1~つは積の基底$|j_1, m_1 chevron.r times.o |j_2, m_2 chevron.r$で、この節では短く$|m_1 chevron.r |m_2 chevron.r$と書きます。

  もう1~つは、第5節で作った$hat(J)^2$と$hat(J)_z$の同時固有状態$|J, M chevron.r$です。片方をもう片方で展開すると、係数は内積で決まります。
]

#definition(title: [定義　クレブシュ-ゴルダン係数])[
  $j_1$と$j_2$を合成した状態$|J, M chevron.r$を、積の基底で
  $ |J, M chevron.r = sum_(m_1, m_2) chevron.l j_1 m_1 thin j_2 m_2|J M chevron.r thin |m_1 chevron.r |m_2 chevron.r $
  と展開したときの係数$chevron.l j_1 m_1 thin j_2 m_2|J M chevron.r$を、#strong[クレブシュ-ゴルダン係数]（Clebsch-Gordan coefficient）と呼びます。
]

#readeq[
  - #strong[0になる係数]：$hat(J)_z = hat(J)_(1 z) + hat(J)_(2 z)$は、$|J, M chevron.r$では$M ℏ$、$|m_1 chevron.r |m_2 chevron.r$では$(m_1 + m_2) ℏ$の値をとります。エルミート演算子の違う固有値の固有状態は直交するので、$m_1 + m_2 != M$の係数は0です。和に残るのは$m_1 + m_2 = M$の項だけです。
  - #strong[確率]：$|J, M chevron.r$の状態で$hat(J)_(1 z)$と$hat(J)_(2 z)$を測り、$m_1 ℏ$と$m_2 ℏ$が出る確率は、対応する係数の絶対値を2乗した値です。
]

#step(2, [符号の約束])[
  $|J, M chevron.r$は、$J$ごとの組全体に$-1$や$ee^(ii alpha)$をかけても、同じ固有状態の組です。そこで、$|J, J chevron.r$の中の$m_1 = j_1$の項の係数を正に選び、残りは$hat(J)_-$で下げて決める、という約束がよく使われます（コンドン-ショートリーの約束、#box[Condon-Shortley] convention）。

  こうすると、係数はすべて実数になります。第5節の1重項$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$も、粒子1が$arrow.t$の項を正にしてあり、この約束に合っています。
]

#part[軌道$l = 1$とスピン$1 slash 2$]

#step(3, [$J = 3 slash 2$の組])[
  $l = 1$（p）の電子を考えます。軌道の状態を$|m_l chevron.r$（$m_l = 1, 0, -1$）、スピンを$lr(|arrow.t chevron.r)$、$lr(|arrow.b chevron.r)$と書くと、積の基底は6~個で、$J = 3 slash 2$と$1 slash 2$に分かれます（$4 + 2 = 6$）。

  いちばん上は$|3 slash 2, 3 slash 2 chevron.r = |1 chevron.r lr(|arrow.t chevron.r)$です。$hat(J)_- = hat(L)_- + hat(S)_-$をほどこすと
  $ hat(J)_- |1 chevron.r lr(|arrow.t chevron.r) = sqrt(2) ℏ |0 chevron.r lr(|arrow.t chevron.r) + ℏ |1 chevron.r lr(|arrow.b chevron.r) $
  で、左辺は$hat(J)_- |3 slash 2, 3 slash 2 chevron.r = sqrt(3) ℏ |3 slash 2, 1 slash 2 chevron.r$なので
  $ |3 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) |0 chevron.r lr(|arrow.t chevron.r) + sqrt(1 / 3) |1 chevron.r lr(|arrow.b chevron.r) $
  です。同じように下げると（確認問題6.1）
  $ |3 slash 2, -1 slash 2 chevron.r = sqrt(1 / 3) lr(|-1 chevron.r) lr(|arrow.t chevron.r) + sqrt(2 / 3) |0 chevron.r lr(|arrow.b chevron.r) $
  で、最後は$|3 slash 2, -3 slash 2 chevron.r = lr(|-1 chevron.r) lr(|arrow.b chevron.r)$です。
]

#step(4, [$J = 1 slash 2$の組])[
  $M = 1 slash 2$の状態は、$|1 chevron.r lr(|arrow.b chevron.r)$と$|0 chevron.r lr(|arrow.t chevron.r)$の2~つの重ね合わせなので
  $ |1 slash 2, 1 slash 2 chevron.r = a |1 chevron.r lr(|arrow.b chevron.r) + b |0 chevron.r lr(|arrow.t chevron.r) $
  とおきます。$|3 slash 2, 1 slash 2 chevron.r$と直交する条件は$a sqrt(1 slash 3) + b sqrt(2 slash 3) = 0$です。規格化し、$m_l = 1$の項を正に選ぶと
  $ |1 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) |1 chevron.r lr(|arrow.b chevron.r) - sqrt(1 / 3) |0 chevron.r lr(|arrow.t chevron.r) $
  です。$hat(J)_-$で下げると、$|1 slash 2, -1 slash 2 chevron.r = sqrt(1 slash 3) |0 chevron.r lr(|arrow.b chevron.r) - sqrt(2 slash 3) lr(|-1 chevron.r) lr(|arrow.t chevron.r)$になります。
]

#zu("6.1", fig61, [$l = 1$とスピン$1 slash 2$のクレブシュ-ゴルダン係数。列が合成した状態$|J, M chevron.r$で、その列の数を係数にして、行の積の基底を足し合わせる。$M$の順に並べると、0でない係数はオレンジの枠の中に集まる。])

#readeq[
  - #strong[列]：どの列も、2乗の和が1（規格化）で、違う列どうしは、同じ行の数をかけて足すと0（直交）です。
  - #strong[行]：表は正規直交基底を取り替える行列で、数が実数なので、行どうしも同じ性質をもちます。行を読むと、積の基底を$|J, M chevron.r$で書き直せます。
]

#theorem(title: [係数の直交性])[
  クレブシュ-ゴルダン係数（実数）は
  $ sum_(m_1, m_2) chevron.l j_1 m_1 thin j_2 m_2|J M chevron.r chevron.l j_1 m_1 thin j_2 m_2|J' M' chevron.r = delta_(J J') delta_(M M') $
  を満たし、積の基底は、$M = m_1 + m_2$として
  $ |m_1 chevron.r |m_2 chevron.r = sum_J chevron.l j_1 m_1 thin j_2 m_2|J M chevron.r thin |J, M chevron.r $
  と書き直せます。
]

#step(5, [逆向きの書き直し])[
  1~つ目の式は、$|J, M chevron.r$が正規直交することを、展開した係数で書いたものです。2~つ目の式の係数は、測定の公理から$chevron.l J, M|(|m_1 chevron.r |m_2 chevron.r)$で、これは定義の係数の複素共役、つまり同じ実数です。たとえば図6.1の3~行めを読むと
  $ |0 chevron.r lr(|arrow.t chevron.r) = sqrt(2 / 3) |3 slash 2, 1 slash 2 chevron.r - sqrt(1 / 3) |1 slash 2, 1 slash 2 chevron.r $
  で、この状態の全体の角運動量を測ると、$J = 3 slash 2$が確率$2 slash 3$、$J = 1 slash 2$が確率$1 slash 3$で出ます。
]

#example("read-6",split:false,title: [$l = 1$の電子の角度の分布])[
  $|1 slash 2, 1 slash 2 chevron.r$の状態の電子が、スピンの向きによらず、角度$(theta, phi)$の向きに見つかる確率の密度を求めます。軌道の部分を球面調和関数で書くと、状態は
  $ sqrt(2 / 3) Y_(1 1) lr(|arrow.b chevron.r) - sqrt(1 / 3) Y_(1 0) lr(|arrow.t chevron.r) $
  です。$lr(|arrow.t chevron.r)$と$lr(|arrow.b chevron.r)$は直交するので、スピンの2~通りの確率を足し
  $ 2 / 3 abs(Y_(1 1))^2 + 1 / 3 abs(Y_(1 0))^2 = 2 / 3 dot (3 sin^2 theta) / (8 pi) + 1 / 3 dot (3 cos^2 theta) / (4 pi) = 1 / (4 pi) $
  です。角度によらず、$l = 0$（s）の状態と同じように球対称です。同じ計算で、$|3 slash 2, 3 slash 2 chevron.r$は$3 sin^2 theta slash (8 pi)$で$z$軸のまわりの輪の形、$|3 slash 2, 1 slash 2 chevron.r$は$(sin^2 theta + 4 cos^2 theta) slash (8 pi)$で$z$軸の向きにのびた形です（図6.2）。
]

#zu("6.2", fig62, [$l = 1$の電子の3~つの状態で、スピンの向きによらず電子が見つかる角度の分布。$z$軸（破線）を含む面で描き、原点からの距離が値（3~つとも同じ縮尺）。$|1 slash 2, 1 slash 2 chevron.r$は球対称。])

#stuck[
  #qa(
    [係数の符号が、本によって違うことがあるのはなぜですか。],
    [ステップ2の約束の選び方が違うからです。たとえば、$j_1$と$j_2$を合成する順番を入れかえると、$J$によっては組全体の符号が逆になります。確率は係数の2乗なので変わりませんが、違う$J$の状態を重ね合わせる計算では、1~つの本の約束でそろえて使います。],
  )
]

#misread[
  「$J = 1 slash 2$の状態では、軌道角運動量とスピンが打ち消しあって、軌道角運動量が0になる」は誤りです。

  図6.1の6~つの状態は、どれも$l = 1$の軌道だけからできていて、$hat(L)^2$の値は$2 ℏ^2$です。$J = 1 slash 2$になるのは、$hat(bold(L))$と$hat(bold(S))$の和の大きさが小さい組み合わせだからです（確認問題6.3）。
]

#summary[$|J, M chevron.r$を積の基底で表す係数が、クレブシュ-ゴルダン係数です。\ 下げる演算子と直交性で作り、係数の2乗が測定の確率です。]

#exercise("E6-0", [軌道とスピンのどちらが下がるか],kind:[例題])[
軌道角運動量$l=2$とスピン$s=1 slash 2$を合成します。$J=5 slash 2$、$M=3 slash 2$の状態を積の基底に展開し、$S_z$が負になる確率を求めてください。

下げる演算子の係数は$ℏ sqrt((j+m)(j-m+1))$とします。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $l = 1$とスピン$1 slash 2$の係数を確かめます。$M=1 slash 2$で積の基底を$|0 chevron.r lr(|arrow.t chevron.r),|1 chevron.r lr(|arrow.b chevron.r)$の順にとります。$J=3 slash 2,1 slash 2$の成分はそれぞれ$(sqrt(2),1) slash sqrt(3)$、$(-1,sqrt(2)) slash sqrt(3)$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|3 slash 2, 1 slash 2 chevron.r$に$hat(J)_-$をほどこして、$|3 slash 2, -1 slash 2 chevron.r$を求めなさい。],
    [(2)　$|1 slash 2, 1 slash 2 chevron.r$が規格化されていて、$|3 slash 2, 1 slash 2 chevron.r$と直交することを確かめなさい。],
    [(3)　$hat(J)_+ |1 slash 2, 1 slash 2 chevron.r = 0$を確かめなさい。],
  )
]

#exercise("s6.2", [6.2])[
  軌道$l=1$とスピン$s=1 slash 2$を合成します。必要な係数は最上端から下げて求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|3 slash 2, 1 slash 2 chevron.r$で$L_z$と$S_z$を測るときの値の組と確率を答え、期待値の和が$ℏ slash 2$になることを確かめなさい。],
    [(2)　$|1 chevron.r lr(|arrow.b chevron.r)$を$|J, M chevron.r$で書き直し、$J$の確率を求めなさい。],
    [(3)　$|3 slash 2, 1 slash 2 chevron.r$の角度の分布$(sin^2 theta+4 cos^2 theta) slash (8 pi)$を、球面全体で積分すると1になることを確かめなさい。],
  )
]

#exercise("s6.3", [6.3])[
  ほかの合成と、$hat(bold(L)) dot hat(bold(S))$の値を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2~つのスピン$1 slash 2$の合成で、$M = 0$のブロック（行は$lr(|arrow.t arrow.b chevron.r)$、$lr(|arrow.b arrow.t chevron.r)$、列は$|1, 0 chevron.r$、$|0, 0 chevron.r$）の係数の表を書き、この2~つの列に$lr(|arrow.t arrow.t chevron.r)$と$lr(|arrow.b arrow.b chevron.r)$が入らない理由を言いなさい。],
    [(2)　$j_1 = j_2 = 1$の合成で、$|2, 1 chevron.r$を求め、それに直交する$|1, 1 chevron.r$を、それぞれ$m_1=1$の項の係数が正になるように求めなさい。],
    [(3)　$hat(J)^2 = hat(L)^2 + hat(S)^2 + 2 hat(bold(L)) dot hat(bold(S))$を使って、$l = 1$とスピン$1 slash 2$の$J = 3 slash 2$と$J = 1 slash 2$の状態での$hat(bold(L)) dot hat(bold(S))$の値を求めなさい。],
  )
]

#deepdive[
  係数には一般の式（ラカーの公式）や、対称性が見やすいウィグナーの3j記号もありますが、この巻ではステップ3・4の作り方で十分です。

  $M$が同じ状態を1組ずつ取り出し、各列の長さが1で、異なる列の内積が0になるかを確かめましょう。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([クレブシュ-ゴルダン係数の意味を説明し、$M = m_1 + m_2$以外の係数が0になる理由を言える], [ステップ1・2、定義、式を読む（最初）、手が止まりやすいところ、確認問題6.3]),
  ([いちばん上の状態から下げる演算子と直交性を使って、$l = 1$とスピン$1 slash 2$の係数の表を作れる], [ステップ3・4、図6.1、確認問題6.1]),
  ([係数から、測定の確率を求めたり、積の基底を合成した状態で書き直したりできる], [ステップ5、定理、式を読む（2~つ目）、#study-ref("read-6")[解説例「$l = 1$の電子の角度の分布」]、図6.2、よくある誤解、確認問題6.2]),
)

#nextsec([第7節　もつれ])[
  1重項のように、積の形に書けない2粒子の状態を「もつれた状態」と呼びます。離れた2~つの粒子を測ったときの相関が、前もって決まった値と局所性を仮定するどんな仕組みでも説明できないことを、ベルの不等式で示します。
]
]
