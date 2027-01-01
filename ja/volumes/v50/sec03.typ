#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：ディラック表示の行列を 2 行 2 列のブロックで見たもの。β（= γ⁰）、α_i、γ^i = βα_i。
// 各ブロックは 2 行 2 列の行列（I は単位行列、σ_i はパウリ行列、0 は零行列）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let blk(ox, name, ents) = {
    let s = 0.85
    rect((ox, 0), (ox + 2 * s, 2 * s), stroke: 0.8pt + c.ink)
    line((ox + s, 0), (ox + s, 2 * s), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((ox, s), (ox + 2 * s, s), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    let (a, b, cc, d) = ents
    content((ox + s / 2, 1.5 * s), lab(size: 9pt)[#a])
    content((ox + 1.5 * s, 1.5 * s), lab(size: 9pt)[#b])
    content((ox + s / 2, 0.5 * s), lab(size: 9pt)[#cc])
    content((ox + 1.5 * s, 0.5 * s), lab(size: 9pt)[#d])
    content((ox - 0.12, s), anchor: "east", lab(size: 9pt)[#name $=$])
  }
  blk(1.25, [$beta = gamma^0$], ([$I$], [$0$], [$0$], [$-I$]))
  blk(5.0, [$alpha_i$], ([$0$], [$sigma_i$], [$sigma_i$], [$0$]))
  blk(8.75, [$gamma^i$], ([$0$], [$sigma_i$], [$-sigma_i$], [$0$]))
  content((5.0 + 0.85, -0.25), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$i = x, y, z$])
  content((8.75 + 0.85, -0.25), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$gamma^i = beta alpha_i$])
})

// 図3.2：クライン-ゴルドン方程式とディラック方程式のくらべ。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rows = (
    ([時間の微分], [2階], [1階]),
    ([波動関数の成分], [1つ（$phi$）], [4つ（$psi_1$〜$psi_4$）]),
    ([係数], [数], [4行4列の行列$alpha_i$、$beta$]),
    ([連続の式の密度], [$ii (phi^* dot(phi) - phi dot(phi)^*) slash (2 m)$（負にもなる）], [$psi^dagger psi >= 0$]),
    ([負のエネルギーの解], [ある], [ある（第4節）]),
    ([スピン], [0], [$1 slash 2$（第4節）]),
  )
  let w0 = 2.9
  let w1 = 6.0
  let w2 = 4.4
  let h = 0.6
  rect((0, 0.05), (w0, h + 0.05), fill: c.gray-l, stroke: none)
  rect((w0, 0.05), (w0 + w1, h + 0.05), fill: c.orange-l, stroke: none)
  rect((w0 + w1, 0.05), (w0 + w1 + w2, h + 0.05), fill: c.blue-l, stroke: none)
  content((w0 + w1 / 2, h / 2 + 0.05), lab(size: 8pt)[クライン-ゴルドン方程式（第1・2節）])
  content((w0 + w1 + w2 / 2, h / 2 + 0.05), lab(size: 8pt)[ディラック方程式（この節）])
  for (k, (a, b, cc)) in rows.enumerate() {
    let y = -k * h
    line((0, y), (w0 + w1 + w2, y), stroke: 0.4pt + c.line)
    content((0.1, y - h / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[#a])
    content((w0 + 0.1, y - h / 2), anchor: "west", lab(size: 8pt)[#b])
    content((w0 + w1 + 0.1, y - h / 2), anchor: "west", lab(size: 8pt)[#cc])
  }
  line((0, -rows.len() * h), (w0 + w1 + w2, -rows.len() * h), stroke: 0.4pt + c.line)
})

#opener(no: 3, title: [ディラック方程式], subtitle: [時間について1#sym.wj;階で、相対論のエネルギーを満たす])

#goals(time: [80〜100#sym.wj;分],
  [時間について1#sym.wj;階で$E^2 = p^2 + m^2$を満たす方程式の係数の条件を導き、係数が少なくとも4#sym.wj;行4#sym.wj;列の行列でなければならないことを説明できる],
  [ディラック表示の行列で#strong[ディラック方程式]を書き、#strong[ガンマ行列]を使った、時間と空間をそろえた形に直せる],
  [ディラック方程式から、負にならない密度$psi^dagger psi$の連続の式を導ける],
)

#prereq[#box[第1・2節]（クライン-ゴルドン方程式、負のエネルギーの問題）、#box[第42巻]#sym.wj;#box[第2節]（パウリ行列、反交換子）、#box[第8巻]#sym.wj;#box[第9節]（エルミート共役）、#box[第9巻]#sym.wj;#box[第1・2・4節]（固有値、トレース、エルミート行列）、#box[第30巻]#sym.wj;#box[第1節]・#box[第31巻]#sym.wj;#box[第1節]（4#sym.wj;元ベクトルの添字と和の規約、4#sym.wj;元勾配）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]で、クライン-ゴルドン方程式の問題は、時間について2#sym.wj;階であることから来ていることを見ました。

シュレディンガー方程式のように時間について1#sym.wj;階の方程式$ii partial_t psi = hat(H) psi$なら、はじめの$psi$だけで時間発展が決まり、負にならない確率密度を作れそうです。

時間と空間を対等に扱うため、空間についても1#sym.wj;階の微分を使うことにします。

そのうえで、相対論のエネルギー運動量関係$E^2 = p^2 + m^2$を満たすには、どうすればよいでしょうか。1928年にディラックが見つけた答えは、係数を行列にし、波動関数に4~つの成分をもたせることでした。

#recall(src: [#box[第1・2節]、#box[第42巻]#sym.wj;#box[第2節]、#box[第8巻]#sym.wj;#box[第9節]、#box[第9巻]#sym.wj;#box[第1・2・4節]、#box[第30巻]#sym.wj;#box[第1節]、#box[第31巻]#sym.wj;#box[第1節]])[
  - クライン-ゴルドン方程式（#box[第1・2節]）：$E^2 = p^2 + m^2$から作った$(square - m^2) phi = 0$は、時間について2#sym.wj;階で、負のエネルギーの解と、負にもなる密度をもちました。
  - パウリ行列と反交換子（#box[第42巻]#sym.wj;#box[第2節]）：
    $ sigma_x = mat(0, 1; 1, 0), quad sigma_y = mat(0, -ii; ii, 0), quad sigma_z = mat(1, 0; 0, -1) $
    はエルミート行列で、反交換子${A, B} = A B + B A$について${sigma_i, sigma_j} = 2 delta_(i j) I$です（$I$は単位行列）。
  - 固有値・トレース・エルミート行列（#box[第9巻]#sym.wj;#box[第1・2・4節]）：エルミート行列（$A^dagger = A$）の固有値は実数です。トレース$op("tr") A$（対角成分の和）は固有値の和で、$op("tr")(X Y) = op("tr")(Y X)$です。エルミート共役（#box[第8巻]#sym.wj;#box[第9節]）は$(A B)^dagger = B^dagger A^dagger$で、列ベクトルでは$psi^dagger psi = sum_a |psi_a|^2$です。
  - 4#sym.wj;元ベクトルの記法（#box[第30巻]#sym.wj;#box[第1節]）と4#sym.wj;元勾配（#box[第31巻]#sym.wj;#box[第1節]）：$x^mu = (t, x, y, z)$（$c = 1$）、#h(1.2pt)$partial_mu = partial slash partial x^mu$、計量は$eta^(mu nu) = "diag"(-1, 1, 1, 1)$で、上と下に同じ添字があれば$0$〜$3$について足します。
]

#part[1#sym.wj;階の方程式を探す]

#step(1, [方程式の形を決める])[
  自然単位系で、時間についても空間についても1#sym.wj;階の方程式
  $ ii (partial psi) / (partial t) = (alpha_x p_x + alpha_y p_y + alpha_z p_z + beta m) psi = (bold(alpha) dot bold(p) + beta m) psi, quad bold(p) = -ii nabla $
  を考えます。$alpha_x$、$alpha_y$、$alpha_z$、$beta$は、時間にも場所にもよらない係数です。もし数なら、$bold(alpha)$は空間の特別な向きを決めてしまい、次のステップの条件も満たせません。

  そこで、これらを$N$#sym.wj;行$N$#sym.wj;列の行列とし、$psi$を$N$~個の成分をもつ列ベクトルとします。ハミルトニアン演算子$hat(H) = bold(alpha) dot bold(p) + beta m$がエルミートになるように、$alpha_i$と$beta$はエルミート行列とします。
]

#step(2, [2#sym.wj;乗して、条件を出す])[
  方程式に、もう1~回$ii partial_t$をはたらかせると、#h(1.2pt)$-partial_t^2 psi = hat(H)^2 psi$です。各成分がクライン-ゴルドン方程式を満たす（$E^2 = p^2 + m^2$が成り立つ）には、$hat(H)^2 = p^2 + m^2$でなければなりません。

  $p_i$どうしは交換するので、行列の順を保って展開すると
  $ hat(H)^2 = sum_i alpha_i^2 p_i^2 + sum_(i < j) (alpha_i alpha_j + alpha_j alpha_i) p_i p_j + m sum_i (alpha_i beta + beta alpha_i) p_i + beta^2 m^2 $
  です。運動量をどう選んでも右辺が$(p_x^2 + p_y^2 + p_z^2 + m^2)I$に等しくなるように、各項の係数を比べます。必要な条件は
  $ alpha_i^2 = beta^2 = I, quad {alpha_i, alpha_j} = 0 quad (i != j), quad {alpha_i, beta} = 0 $
  です。つまり$alpha_x$、$alpha_y$、$alpha_z$、$beta$のどれを2#sym.wj;乗しても単位行列になり、異なる2つの積は順序を入れ替えると符号が変わります。
]

#step(3, [2#sym.wj;行2#sym.wj;列では足りない])[
  2#sym.wj;乗が$I$のエルミート行列の固有値は$plus.minus 1$です。${alpha_i, beta} = 0$の両辺に右から$beta$をかけると、$alpha_i = -beta alpha_i beta$です。

  トレースをとり、$op("tr")(X Y) = op("tr")(Y X)$を使うと
  $ op("tr") alpha_i = -op("tr")(beta alpha_i beta) = -op("tr")(alpha_i beta beta) = -op("tr") alpha_i $
  なので$op("tr") alpha_i = 0$で、同じように$op("tr") beta = 0$です。固有値$+1$と$-1$が同じ数だけあるので、$N$は偶数です。

  $N = 2$では、トレースが0のエルミート行列は、実数の成分のベクトル$bold(a)$で$bold(a) dot bold(sigma)$と書け（#box[第42巻]確認問題2.1(3)）、${bold(a) dot bold(sigma), bold(b) dot bold(sigma)} = 2 (bold(a) dot bold(b)) I$です。

  反交換することは、3~次元のベクトルが直交することと同じなので、たがいに反交換する行列は3~つまでしかとれません。4~つ要るので、$N$は4以上です。
]

#step(4, [4#sym.wj;行4#sym.wj;列の行列を作る])[
  2#sym.wj;行2#sym.wj;列のブロックに分けて書いた
  $ beta = mat(I, 0; 0, -I), quad alpha_i = mat(0, sigma_i; sigma_i, 0) $
  は、条件を満たします（図3.1）。ブロックに分けた行列は、ブロックを数のように見て、順番を変えずに2#sym.wj;行2#sym.wj;列の行列のようにかけられます。これで確かめると
  $ alpha_i^2 = mat(sigma_i^2, 0; 0, sigma_i^2) = I, quad {alpha_i, alpha_j} = mat({sigma_i, sigma_j}, 0; 0, {sigma_i, sigma_j}) = 2 delta_(i j) I, \ alpha_i beta = mat(0, -sigma_i; sigma_i, 0), quad beta alpha_i = mat(0, sigma_i; -sigma_i, 0) $
  で、下の段の2~つの和は0です。$beta^2$は、対角の$I$と$-I$をそれぞれ2#sym.wj;乗して$I$です。この選び方を、ディラック表示（Dirac representation）と呼びます。
]

#definition(title: [定義　ディラック方程式])[
  4~つの成分をもつ波動関数$psi$についての方程式
  $ ii (partial psi) / (partial t) = (bold(alpha) dot bold(p) + beta m) psi, quad bold(p) = -ii nabla $
  を、#strong[ディラック方程式]（Dirac equation）と呼びます。$alpha_i$、$beta$は、どの2~つも反交換し、2#sym.wj;乗が単位行列の、4#sym.wj;行4#sym.wj;列のエルミート行列です。

  SIでは$ii ℏ partial_t psi = (c bold(alpha) dot bold(p) + beta m c^2) psi$です。
]

#zu("3.1", fig31, [ディラック表示の行列を、2#sym.wj;行2#sym.wj;列のブロックで見たもの。$I$は2#sym.wj;行2#sym.wj;列の単位行列、$sigma_i$はパウリ行列、$0$は零行列。])

#readeq[
  - #strong[意味]：時間について1#sym.wj;階なので、はじめの$psi$だけで時間発展が決まります。それでいて、各成分はクライン-ゴルドン方程式を満たし、$E^2 = p^2 + m^2$が成り立ちます。
  - #strong[成分]：4~つの成分の自由度は、スピンの上と下（2~つ）と、正と負のエネルギー（2~つ）にあたることを、#box[第4節]で見ます。
  - #strong[確かめ]：$bold(p) = (0, 0, p)$では
    $ hat(H) = mat(m I, p sigma_z; p sigma_z, -m I) $
    で、ブロックのかけ算で$hat(H)^2 = (p^2 + m^2) I$です。
]

#part[ガンマ行列]

#step(5, [時間と空間をそろえた形])[
  ディラック方程式の両辺に、左から$beta$をかけます。$beta^2 = I$なので
  $ ii beta (partial psi) / (partial t) + ii beta alpha_i (partial psi) / (partial x^i) - m psi = 0 $
  です（$i$について和）。$gamma^0 = beta$、$gamma^i = beta alpha_i$とおくと、和の規約で
  $ (ii gamma^mu partial_mu - m) psi = 0 $
  とまとめられます。時間微分と空間微分が同じ形で並びました。各行列の2#sym.wj;乗を計算すると、時間成分は$(gamma^0)^2 = I$、空間成分は$(gamma^i)^2 = beta alpha_i beta alpha_i = -beta^2 alpha_i^2 = -I$です。

  ちがう添字どうしは反交換します。たとえば$alpha_i beta = -beta alpha_i$から
  $ gamma^0 gamma^i + gamma^i gamma^0 = beta beta alpha_i + beta alpha_i beta = alpha_i - alpha_i = 0 $
  となります。$i != j$なら$alpha_i alpha_j + alpha_j alpha_i=0$なので、$gamma^i$と$gamma^j$も反交換します。計量の時間成分が$-1$であることに注意すると、これらの関係を${gamma^mu, gamma^nu} = -2 eta^(mu nu) I$とまとめられます。
]

#definition(title: [定義　ガンマ行列])[
  ${gamma^mu, gamma^nu} = -2 eta^(mu nu) I$（$mu, nu = 0, 1, 2, 3$）を満たす4#sym.wj;行4#sym.wj;列の行列$gamma^mu$を、#strong[ガンマ行列]（gamma matrices）と呼びます。ディラック表示では
  $ gamma^0 = mat(I, 0; 0, -I), quad gamma^i = mat(0, sigma_i; -sigma_i, 0) $
  です。ディラック方程式は$(ii gamma^mu partial_mu - m) psi = 0$と書けます。
]

#readeq[
  - #strong[符号]：計量を$"diag"(1, -1, -1, -1)$とする本では、同じ行列で${gamma^mu, gamma^nu} = 2 eta^(mu nu)$と書きます。この巻は、#box[第29〜31巻]と同じ$"diag"(-1, 1, 1, 1)$を使うので、マイナスがつきます。
  - #strong[エルミート]：$gamma^0$はエルミートですが、$gamma^i$は$(gamma^i)^dagger = -gamma^i$です（確認問題3.2）。
]

#stuck[
  #qa(
    [ローレンツ変換をすると、$psi$はどう変わるのですか。],
    [$psi$の4~つの成分は、4#sym.wj;行4#sym.wj;列の行列$S$で$psi'(x') = S psi(x)$と混ざり、そうすると方程式の形が変わらないように$S$を選べます（この巻では示しません）。たとえば、$z$#sym.wj;軸のまわりの角$theta$の回転では、$S$は対角に$ee^(-ii theta slash 2)$、$ee^(ii theta slash 2)$、$ee^(-ii theta slash 2)$、$ee^(ii theta slash 2)$が並ぶ行列で、#box[第42巻]のスピン$1 slash 2$の回転と同じく、$2 pi$~回すと$-1$~倍になります。このように変わる量を、スピノル（spinor）と呼びます。],
  )
]

#part[負にならない密度]

#step(6, [連続の式を作る])[
  方程式を$ii partial_t psi = -ii alpha_k partial_k psi + beta m psi$と書きます（$k$について和）。両辺のエルミート共役をとると、$alpha_k$と$beta$はエルミートなので
  $ -ii partial_t psi^dagger = ii (partial_k psi^dagger) alpha_k + m psi^dagger beta $
  です。1~つめの式に左から$psi^dagger$を、2~つめの式に右から$psi$をかけて引くと、$m$の項は打ち消し合い
  $ ii (psi^dagger partial_t psi + (partial_t psi^dagger) psi) = -ii (psi^dagger alpha_k partial_k psi + (partial_k psi^dagger) alpha_k psi) $
  となります。積の微分を使うと、左辺は$ii partial_t (psi^dagger psi)$、右辺は$-ii partial_k (psi^dagger alpha_k psi)$にまとまります。
]

#theorem(title: [定理　ディラック方程式の連続の式])[
  ディラック方程式の解で
  $ rho = psi^dagger psi = sum_(a = 1)^4 |psi_a|^2, quad bold(j) = psi^dagger bold(alpha) psi $
  とすると、#h(1.2pt)$partial_t rho + nabla dot bold(j) = 0$が成り立ちます。$rho >= 0$です。
]

#readeq[
  - #strong[意味]：密度$rho$は、どの時刻でも負になりません。シュレディンガー方程式と同じく、確率密度と読めます。#box[第2節]の密度の問題は解決しました。
  - #strong[添字で書く]：$overline(psi) = psi^dagger gamma^0$として$j^mu = overline(psi) gamma^mu psi$と書くと
    $ j^0 = psi^dagger (gamma^0)^2 psi = rho, quad j^i = psi^dagger gamma^0 gamma^i psi = psi^dagger alpha_i psi $
    で、連続の式は$partial_mu j^mu = 0$と書けます（$j^mu$が4#sym.wj;元ベクトルとして変わることは、この巻では示しません）。
  - #strong[残った問題]：$hat(H)^2 = p^2 + m^2$なので、$hat(H)$の固有値は$plus.minus sqrt(p^2 + m^2)$で、負のエネルギーの解はまだあります（#box[第4節]）。
]

#zu("3.2", fig32, [クライン-ゴルドン方程式とディラック方程式のくらべ。ディラック方程式で密度の問題は解決するが、負のエネルギーの解は残る。])

#misread[
  「ディラック方程式の4~つの成分は、時空の4~つの向き（$t$、$x$、$y$、$z$）に対応する4#sym.wj;元ベクトルだ」は誤りです。

  $psi$の成分の数4は、反交換する4~つの行列を作るのに必要な大きさから決まったもので、ローレンツ変換での変わり方も、4#sym.wj;元ベクトルとはちがいます（手が止まりやすいところ）。

  $x^mu$の添字の4~つと、たまたま同じ数なだけです。
]

#summary[係数を4#sym.wj;行4#sym.wj;列の反交換する行列にすると、1#sym.wj;階で$E^2 = p^2 + m^2$を満たせます。\ ディラック方程式の密度$psi^dagger psi$は、負になりません。]

#exercise("E3-0", [流れを変える相対位相],kind:[例題])[
ディラック表示で、ある点の波動関数が$psi=(1,0,0,ee^(ii theta))^upright(T) slash sqrt(2)$です。$alpha_i$の対角ブロックは0で、非対角ブロックはどちらも$sigma_i$です。

自然単位系で密度と流れの全成分を求め、流れを$y$#sym.wj;軸の正の向きにする位相を1つ挙げてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  係数の条件を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(H) = bold(alpha) dot bold(p) + beta m$の2#sym.wj;乗を展開し、$hat(H)^2 = p^2 + m^2$となるための条件を導きなさい。],
    [(2)　条件から、$op("tr") beta = 0$を示しなさい。],
    [(3)　${bold(a) dot bold(sigma), bold(b) dot bold(sigma)} = 2 (bold(a) dot bold(b)) I$を示し、2#sym.wj;行2#sym.wj;列では、たがいに反交換し2#sym.wj;乗が$I$のエルミート行列が4~つとれない理由を説明しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  ディラック表示の行列を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$alpha_x$と$beta$を4#sym.wj;行4#sym.wj;列の行列として成分で書き、$alpha_x beta + beta alpha_x = 0$を確かめなさい。],
    [(2)　ディラック方程式に左から$beta$をかけて、$(ii gamma^mu partial_mu - m) psi = 0$の形に直しなさい。また、$gamma^1 = beta alpha_x$を成分で書き、$(gamma^1)^2 = -I$と$(gamma^1)^dagger = -gamma^1$を確かめなさい。],
    [(3)　次の行列も、ステップ2の条件を満たすことを示しなさい（別の表示です）。
      $ alpha'_i = mat(-sigma_i, 0; 0, sigma_i), quad beta' = mat(0, I; I, 0) $],
  )
]

#exercise("s3.3", [3.3])[
  密度と流れを調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ディラック方程式から、#h(1.2pt)$partial_t (psi^dagger psi) + nabla dot (psi^dagger bold(alpha) psi) = 0$を導きなさい。],
    [(2)　$psi = (1, 0, 0, 0)^upright(T) ee^(-ii m t)$がディラック方程式の解であることを確かめ、$rho$と$bold(j)$を求めなさい（$upright(T)$は転置）。],
    [(3)　$E = sqrt(p^2 + m^2)$として、$psi = (1, 0, p slash (E + m), 0)^upright(T) ee^(ii (p z - E t))$の$rho$と$j_z$を求め、$j_z slash rho = p slash E$を示しなさい。],
  )
]

#deepdive[
  ディラック方程式で、速さの演算子$upright(d) hat(bold(x)) slash upright(d) t = ii [hat(H), hat(bold(x))]$を計算すると$bold(alpha)$になり、その成分の固有値は$plus.minus 1$（光の速さ）です。

  電子の位置は、平均の動きのまわりで、幅$1 slash m$ほど、角振動数$2 m$ほどの小刻みな震え（ツィッターベヴェーグング、Zitterbewegung）をしていると読めます。

  これは正と負のエネルギーの成分がまざることから来ていて、#box[第6節]では、ダーウィン項をこの震えの効果として読みます。

  ガンマ行列の表示はほかにもあり、確認問題3.2(3)の表示は、質量の小さい粒子を扱う素粒子の物理でよく使われます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([係数の条件を導き、4#sym.wj;行4#sym.wj;列の行列が必要なことを説明できる], [ステップ1〜3、確認問題3.1]),
  ([ディラック方程式を書き、ガンマ行列を使った形に直せる], [ステップ4・5、定義（ディラック方程式）、定義（ガンマ行列）、図3.1、式を読む（2~つ）、手が止まりやすいところ、よくある誤解、確認問題3.2]),
  ([負にならない密度の連続の式を導ける], [ステップ6、定理（ディラック方程式の連続の式）、式を読む（定理のあと）、図3.2、確認問題3.3]),
)

#nextsec([第4節　ディラック方程式の解])[
  止まった粒子と動く粒子の、ディラック方程式の平面波の解を求めます。4~つの成分が、スピンの向きと、エネルギーの符号を表すことがわかります。
]
]
