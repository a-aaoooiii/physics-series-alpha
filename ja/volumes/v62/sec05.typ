#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"
#import "qcirc.typ": *

// ── 図 ──────────────────────────────────────────────
// 図5.1：状態 cos α|00⟩ + sin α|11⟩ の片方の量子ビット。
// (a) フォン・ノイマン・エントロピー S(ρ_A)（ビット単位、S/ln 2）。α = π/4（ベル状態）で 1 ビット。
// (b) ブロッホ球の中の ρ_A の点 r = (0, 0, cos 2α)。α = 0 で北極、α = π/4 で中心、α = π/2 で南極。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 1.9
  let P = calc.pi
  group({
    xy-axes(x0: 0, x1: P / 2, y0: 0, y1: 1, sx: sx, sy: sy, xt: (), yt: (0.5, 1), xl: [$alpha$], yl: [$S(rho_"A")$（ビット）])
    for (v, tt) in ((P / 8, [$pi slash 8$]), (P / 4, [$pi slash 4$]), (3 * P / 8, [$3 pi slash 8$]), (P / 2, [$pi slash 2$])) {
      line((v * sx, -0.06), (v * sx, 0.06), stroke: 0.5pt + c.sub)
      content((v * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, tt))
    }
    let H2(p) = if p <= 0 or p >= 1 { 0 } else { -(p * calc.ln(p) + (1 - p) * calc.ln(1 - p)) / calc.ln(2) }
    fplot(a => H2(calc.pow(calc.cos(a), 2)), 0, P / 2, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
    circle((P / 4 * sx, sy), radius: 0.05, fill: c.red, stroke: none)
    content((P / 4 * sx, sy), anchor: "south", padding: 0.1, lab(size: 7.5pt, fill: c.red)[ベル状態])
    content((P / 4 * sx, -0.75), lab(size: 8.5pt)[(a)])
  })
  group({
    translate((6.3, 0.9))
    let R = 1.25
    bsphere(R: R)
    line(bP((0, 0, 1), R: R), bP((0, 0, -1), R: R), stroke: 2.2pt + c.orange.transparentize(40%))
    for (a, tt, an, pd) in ((0, [$alpha = 0$], "south-west", 0.15), (P / 8, [$pi slash 8$], "west", 0.08), (P / 4, [$pi slash 4$], "south-west", 0.08)) {
      bdot((0, 0, calc.cos(2 * a)), R: R, col: c.red)
      content(bP((0, 0, calc.cos(2 * a)), R: R), anchor: an, padding: pd, lab(size: 7.5pt, fill: c.red, tt))
    }
    content((0, -R - 0.6), lab(size: 8.5pt)[(b)])
  })
})

#opener(no: 5, title: [部分系の状態とエントロピー], subtitle: [全体の状態から一部分の密度行列を取り出し、もつれの量をはかる])

#goals(time: [70〜90分],
  [2~量子ビットの状態から、片方だけを測るときの確率を決める#strong[縮約密度行列]を、#strong[部分トレース]で求められる],
  [全体が純粋な状態でも、もつれていれば部分は混合状態になることを、ベル状態などで確かめられる],
  [#strong[フォン・ノイマン・エントロピー]を計算し、ボルツマンのエントロピーとの関係と、もつれの量としての意味を説明できる],
)

#prereq[#box[第62巻第3節]・#box[第4節]（ベル状態、密度行列）、#box[第42巻第4節]（テンソル積）、#box[第35巻第4節]（ボルツマンのエントロピー）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第3節]で、ベル状態の片方の量子ビットだけを見ると、どの向きで測っても結果は半分ずつになることを見ました。

これは、#box[第4節]のブロッホ球の中心の$I slash 2$と同じふるまいです。全体は1~つの状態ベクトルで表せるのに、一部分は混合状態のように見えるのです。

実験では、全体のうちの一部分しか手が届かないことがよくあります。相手の量子ビットが遠くにある場合や、量子ビットのまわりの環境がそうです。

この節では、全体の状態から一部分の密度行列を取り出す方法と、その混ざり具合をはかる量を導入し、それがもつれの量になることを見ます。

#recall(src: [#box[第62巻第3節]・#box[第4節]、#box[第42巻第4節]、#box[第35巻第4節]])[
  - 密度行列（#box[第4節]）：$rho = sum_k p_k ketbra(psi_k, psi_k)$で、$chevron.l A chevron.r = op("tr")(rho A)$です。$op("tr") rho = 1$、固有値は0以上で、純粋な状態なら$op("tr") rho^2 = 1$、混合状態なら$op("tr") rho^2 < 1$でした。1~量子ビットでは$rho = (I + bold(r) dot bold(sigma)) slash 2$で、固有値は$(1 plus.minus |bold(r)|) slash 2$です。
  - ベル状態とテンソル積（#box[第3節]、#box[第42巻第4節]）：$ket(Phi^+) = (ket(00) + ket(11)) slash sqrt(2)$などで、量子ビット1だけの演算子は$A times.o I$です。$sum c_(i j) ket(i j)$が積の形に書けるのは$c_(0 0) c_(1 1) - c_(0 1) c_(1 0) = 0$のときに限ります。
  - ボルツマンのエントロピー（#box[第35巻第4節]）：状態数$W$の巨視状態のエントロピーは$S = k_"B" ln W$でした（$k_"B" = 1.380649 times 10^(-23)$~#box[J/K]）。
]

#part[一部分の密度行列]

#step(1, [片方だけを測る])[
  2~つの量子ビットA（左）とB（右）の状態が、4#sym.wj;行4#sym.wj;列の密度行列$rho$で表されているとします。

  Aだけにかかわる量$O$を測るとき、その期待値は、Bには何もしない$O times.o I$の期待値$op("tr")(rho (O times.o I))$です。

  Aの0・1を測る確率も、$O$を射影演算子にとれば同じ形です。そこで、すべての$O$について
  $ op("tr")(rho_"A" O) = op("tr")(rho (O times.o I)) $
  となる2#sym.wj;行2#sym.wj;列の行列$rho_"A"$を見つければ、Aだけの測定は、すべて$rho_"A"$で計算できます。
]

#step(2, [Bについてだけトレースをとる])[
  成分で書きます。$rho$の成分を$rho_(i j, k l) = mel(i j, rho, k l)$とします。$O times.o I$の$(k l, i j)$#sym.wj;成分は$O_(k i) delta_(l j)$なので（Bの側は何もしない$I$）
  $ op("tr")(rho (O times.o I)) = sum_(i, j, k, l) rho_(i j, k l) O_(k i) delta_(l j) = sum_(i, k) (sum_j rho_(i j, k j)) O_(k i) $
  です。右辺は、かっこの中を成分とする行列と$O$の積のトレースです。したがって、$rho_"A"$の成分は、Bの添字をそろえて足した$(rho_"A")_(i k) = sum_j rho_(i j, k j)$です。
]

#definition(title: [定義　部分トレースと縮約密度行列])[
  2~つの部分A、Bの密度行列$rho$から、Bの添字をそろえて足して
  $ rho_"A" = op("tr")_"B" rho, quad (rho_"A")_(i k) = sum_j mel(i j, rho, k j) $
  をつくる操作を、Bについての#strong[部分トレース]（partial trace）と呼び、$rho_"A"$をAの#strong[縮約密度行列]（reduced density matrix）と呼びます。

  Aだけの測定の確率と期待値は、すべて$rho_"A"$で決まります。
]

#readeq[
  - #strong[積の形なら]：$rho = rho_1 times.o rho_2$なら、$mel(i j, rho, k j) = (rho_1)_(i k) (rho_2)_(j j)$で、$op("tr") rho_2 = 1$から$rho_"A" = rho_1$です。
  - #strong[純粋な状態なら]：$ket(psi) = sum c_(i j) ket(i j)$では$mel(i j, rho, k l) = c_(i j) c_(k l)^*$なので、係数を行がA、列がBの行列$C$に並べると、$(rho_"A")_(i k) = sum_j c_(i j) c_(k j)^*$、つまり$rho_"A" = C C^dagger$です。
  - #strong[Bの側]：Aの添字をそろえて足せば、$rho_"B" = op("tr")_"A" rho$です。
]

#part[もつれていると、部分は混ざっている]

#step(3, [ベル状態の片方])[
  $ket(Phi^+)$では、$c_(0 0) = c_(1 1) = 1 slash sqrt(2)$、ほかは0なので、$C = I slash sqrt(2)$で
  $ rho_"A" = C C^dagger = 1 / 2 I $
  です。ブロッホ球の中心の、完全に混ざった状態です。全体は1~つの状態ベクトルで表せるのに、片方だけを見ると、どの向きで測っても半分ずつで、何の情報もありません。

  一方、積の形$ket(a) times.o ket(b)$では、$C$の成分が$a_i b_j$なので、$rho_"A" = ketbra(a, a)$で、純粋な状態です。
]

#step(4, [純粋さと$det C$])[
  2~量子ビットの純粋な状態では、$rho_"A" = C C^dagger$の2~つの固有値$lambda_1$、$lambda_2$は、和が$op("tr") rho_"A" = sum |c_(i j)|^2 = 1$、積が$det(C C^dagger) = det C (det C)^* = abs(det C)^2$です（固有値の和は$op("tr")$、積は$det$でした。#box[第9巻第2節]、#box[第8巻第5節]）。したがって
  $ op("tr") rho_"A"^2 = lambda_1^2 + lambda_2^2 = (lambda_1 + lambda_2)^2 - 2 lambda_1 lambda_2 = 1 - 2 abs(det C)^2 $
  です。$det C = c_(0 0) c_(1 1) - c_(0 1) c_(1 0)$は、積の形かどうかを見分ける式そのものでした。
]

#theorem(title: [定理　部分が純粋な状態になる条件])[
  2~量子ビットの純粋な状態で、片方の縮約密度行列が純粋な状態になるのは、全体が積の形のとき、そしてそのときに限ります。もつれた状態では、部分は必ず混合状態です。
]

#readeq[
  - #strong[理由]：ステップ4から、$op("tr") rho_"A"^2 = 1$は、積の形の条件$det C = 0$と同じです。
  - #strong[固有値]：$lambda_(1, 2) = (1 plus.minus sqrt(1 - 4 abs(det C)^2)) slash 2$です。#h(1.2pt)$abs(det C)$がいちばん大きい$1 slash 2$のとき、$lambda_1 = lambda_2 = 1 slash 2$で、4~つのベル状態はどれもこれにあたります。
]

#part[フォン・ノイマン・エントロピー]

#step(5, [混ざり具合を、1~つの数で表す])[
  密度行列は、直交する固有ベクトル$ket(i)$を、固有値$lambda_i$の確率で混ぜた集まりと同じです（#box[第4節]ステップ3）。

  これらの確率の散らばりを、ボルツマンのエントロピーにならって、対数で数えます。$W$~個の直交する状態が確率$1 slash W$ずつで混ざっているなら、ちょうど$ln W$になるような量として、次の量を使います。
]

#definition(title: [定義　フォン・ノイマン・エントロピー])[
  固有値$lambda_i$の密度行列$rho$と、$rho$の固有値を$ln lambda_i$にかえた行列$ln rho$について
  $ S(rho) = -op("tr")(rho ln rho) = -sum_i lambda_i ln lambda_i $
  を、#strong[フォン・ノイマン・エントロピー]（von Neumann entropy）と呼びます。

  $lambda_i = 0$の項は0とします（$lambda ln lambda -> 0$）。
]

#readeq[
  - #strong[範囲]：純粋な状態（固有値が1~つだけ1）では$S = 0$です。$d$~次元では$rho = I slash d$の$ln d$が最大で（この巻では示しません）、1~量子ビットでは$ln 2$が最大です。
  - #strong[ボルツマンとの関係]：$rho = I slash W$なら$S = -W times (1 slash W) ln (1 slash W) = ln W$で、$k_"B"$をかけるとボルツマンのエントロピー$k_"B" ln W$と同じです。
  - #strong[単位]：$ln 2$を1ビットと数え、$S slash ln 2$がビットで測ったエントロピーです。
]

#step(6, [もつれの量])[
  全体が純粋な状態なら、$S(rho_"A")$がもつれの量のめやすになります。たとえば
  $ ket(psi_alpha) = cos alpha ket(00) + sin alpha ket(11) $
  では$C$が対角で、$rho_"A"$も対角の成分が$cos^2 alpha$、$sin^2 alpha$の行列なので
  $ S(rho_"A") = -cos^2 alpha ln cos^2 alpha - sin^2 alpha ln sin^2 alpha $
  です。$alpha = 0$（積の形$ket(00)$）で0、$alpha = pi slash 4$（ベル状態）で$ln 2$、つまり1ビットです（図5.1）。Bの側も、同じ対角の行列で、$S(rho_"B") = S(rho_"A")$です。

  一般に、全体が純粋な状態なら、$rho_"A"$と$rho_"B"$は同じ固有値をもち（深追い注意）、2~つの部分のエントロピーは等しくなります。確認問題5.1で、例で確かめます。
]

#zu("5.1", fig51, [状態$cos alpha ket(00) + sin alpha ket(11)$の片方の量子ビット。(a)フォン・ノイマン・エントロピー（ビット）。$alpha = pi slash 4$のベル状態で1ビット。(b)ブロッホ球の中の$rho_"A"$の点$(0, 0, cos 2 alpha)$。$alpha$を0から$pi slash 4$まで変えると、北極から中心へ$z$#sym.wj;軸の上を動き、$pi slash 2$で南極に着く。])

#step(7, [全体より、部分のほうが乱雑])[
  ふつうの確率では、全体のことを完全に知っていれば、その一部分のことも完全に分かります。全体のエントロピーは、部分のエントロピー以上です。

  ところがベル状態では、全体は純粋な状態で$S(rho) = 0$なのに、部分は$S(rho_"A") = ln 2$です。全体のことは完全にわかっているのに、部分のことは何も分かりません。

  情報は部分の中ではなく、部分どうしの相関の中にあります。これは、もつれた状態だけがもつ、古典の確率にはない性質です。
]

#stuck[
  #qa(
    [ベル状態の片方は$rho_"A" = I slash 2$でした。それなら、量子ビットAは「$ket(0)$か$ket(1)$のどちらかに決まっていて、それがわからないだけ」なのではありませんか。],
    [そうではありません。$I slash 2$は、$ket(plus.minus)$の半々の集まりとも区別できませんでした（#box[第4節]ステップ4）。Aだけをどう測っても半分ずつになる、ということしか言えません。しかも、Bといっしょに測れば、$ket(0)$・$ket(1)$でも$ket(plus.minus)$でも完全な相関が現れます。],
  )
]

#misread[
  「片方の縮約密度行列が$I slash 2$なら、2~つの量子ビットはもつれている」は、全体が混合状態のときには誤りです。

  $ket(00)$と$ket(11)$を半分ずつ混ぜた集まりでも、$rho_"A" = I slash 2$になります（確認問題5.2）。定理が言えるのは、全体が純粋な状態の場合です。
]

#summary[Aだけの測定は、Bについての部分トレース$rho_"A" = op("tr")_"B" rho$で決まります。\ 全体が純粋なら、$S(rho_"A")$がもつれの量で、ベル状態は1ビットです。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  状態$ket(psi) = (ket(00) + ket(01) + ket(10)) slash sqrt(3)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　係数の行列$C$を書き、$rho_"A" = C C^dagger$を求めなさい。Bの添字をそろえて足す定義からも、同じ結果になることを確かめなさい。Aだけを$ket(plus.minus)$で測って$+$が出る確率も、$rho_"A"$から求めなさい。],
    [(2)　$op("tr") rho_"A"^2$と$rho_"A"$の固有値を求め、$S(rho_"A")$をビットで求めなさい。],
    [(3)　$rho_"B"$を求め、$S(rho_"B") = S(rho_"A")$を確かめなさい。],
  )
]

#exercise("s5.2", [5.2])[
  いろいろな2~量子ビットの集まりで、部分を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$ket(Psi^-)$の$rho_"A"$と$S(rho_"A")$を求めなさい。],
    [(2)　$ket(+) ket(0)$の$rho_"A"$、$rho_"B"$を求め、どちらも純粋状態になることを確かめなさい。],
    [(3)　$ket(00)$と$ket(11)$を半分ずつ混ぜた集まり（#box[第4節]の確認問題4.3の$rho_2$）の$rho_"A"$を求めなさい。全体のエントロピー$S(rho)$と、部分のエントロピー$S(rho_"A")$を、ベル状態の場合と比べなさい。$S(rho_"A")$がもつれの量になっているのはどちらですか。],
  )
]

#exercise("s5.3", [5.3])[
  エントロピーの大きさを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　固有値が$0.9$と$0.1$の密度行列のエントロピーを、自然対数とビットの両方で求めなさい。],
    [(2)　$n$~個の量子ビットの、完全に混ざった状態$I slash 2^n$のエントロピーが$n$~ビットになることを示しなさい。],
    [(3)　$10^23$~個のスピンが完全に混ざった状態にあるとき、$k_"B" S$を#box[J/K]で求めなさい。],
  )
]

#deepdive[
  2~つの部分からなる純粋な状態は、AとBのそれぞれで基底をうまく選び直すと、必ず$sum_i sqrt(lambda_i) ket(a_i) ket(b_i)$の形に書けます（シュミット分解）。

  ここで$ket(a_i)$と$ket(b_i)$はそれぞれ正規直交で、$lambda_i$は$rho_"A"$と$rho_"B"$の共通の固有値です。2~つの部分のエントロピーが等しいのは、このためです。

  部分のエントロピーは、物性物理やブラックホールの研究でも、もつれをはかる量として使われています。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([部分トレースで縮約密度行列を求め、片方だけの測定を計算できる], [ステップ1・2、定義（部分トレースと縮約密度行列）、確認問題5.1・5.2]),
  ([もつれていれば部分は混合状態になることを確かめられる], [ステップ3・4、定理、手が止まりやすいところ、よくある誤解、確認問題5.2]),
  ([フォン・ノイマン・エントロピーを計算し、ボルツマンのエントロピーやもつれの量との関係を説明できる], [ステップ5〜7、定義（フォン・ノイマン・エントロピー）、図5.1、確認問題5.1・5.3]),
)

#nextsec([第6節　量子テレポーテーション])[
  ベル状態では、片方だけには何の情報もなく、情報は2~つの量子ビットの相関に入っていました。次の節では、この相関と2ビットの古典的な通信を使って、知らない量子状態を、量子ビットそのものを運ばずに遠くへ移す方法を組み立てます。
]
]
