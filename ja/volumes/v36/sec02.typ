#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：エントロピーS(E)/k_B（ここでは3 ln Eの形。Eの単位は任意）と、傾き β = 1.5の直線。
// 直線が曲線に接するE* = 2で、S/k_B − βEが最大になる。接線の縦軸との交点S(E*)/k_B − βE* = 3 ln 2 − 3 ≈ −0.92がln Z（= −F/(k_B T)）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 0.62
  let bb = 1.5
  let es = 2.0
  let s0 = 3 * calc.ln(es)
  let yi = s0 - bb * es
  line((0, 0), (4.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -2.4 * sy), (0, 4.9 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.7 * sx, 0), anchor: "west", lab(size: 8pt)[$E$])
  content((0.08, 4.95 * sy), anchor: "south-west", lab(size: 8pt)[$S slash k_"B"$])
  fplot(x => 3 * calc.ln(x), 0.45, 4.4, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.blue)
  fplot(x => yi + bb * x, 0, 4.2, sx: sx, sy: sy, n: 2, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  circle((es * sx, s0 * sy), radius: 0.06, fill: c.ink, stroke: none)
  line((es * sx, 0), (es * sx, s0 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((es * sx, 0.12), anchor: "south-east", lab(size: 8pt)[$E^*$])
  circle((0, yi * sy), radius: 0.06, fill: c.red, stroke: none)
  content((-0.15, yi * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$ln Z approx -F slash (k_"B" T)$])
  content((4.42 * sx, 3 * calc.ln(4.4) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$S(E) slash k_"B"$])
  content((3.55 * sx, (yi + bb * 3.55) * sy + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.orange)[傾き$beta$の直線])
})

#opener(no: 2, title: [分配関数], subtitle: [ボルツマン因子の和から自由エネルギーを求める])

#goals(time: [70〜90~分],
  [#strong[分配関数]$Z = sum_i ee^(-beta E_i)$を定義し、エネルギーの平均を$chevron.l E chevron.r = -partial ln Z slash partial beta$で求められる],
  [状態数でまとめて山の頂上だけを残す近似から$F = -k_"B" T ln Z$を導き、エントロピーと圧力を$F$の微分で求められる],
  [互いに影響しない部分からなる系では分配関数が積になることを使い、2~準位系の熱力学の量を求められる],
)

#prereq[第1節（カノニカル分布、ボルツマン因子）、第33巻第2節（ヘルムホルツの自由エネルギー）、第35巻第4・5・8節（ボルツマンのエントロピー、統計力学的温度、2~準位系）]

#part[なぜこれが必要？]

第1節では、カノニカル分布の分母を、確率の和を1にするための数として書きました。じつは、この分母には、系の熱力学の性質がすべて入っています。

分母の対数を$beta=1 slash (k_"B" T)$で微分し、符号を反転すると、エネルギーの平均が求まります。分母の対数に$-k_"B" T$を掛けると自由エネルギーになります。自由エネルギーが分かれば、第33巻で見たように、エントロピーも圧力も、微分するだけで求まります。

第35巻では、状態数$W(E)$を数えてエントロピーを求めました。互いに影響しない部分に分けられる系では、分母の和が部分ごとの和の積になります。この性質を使うと、多数の粒子を含む系でも計算が楽になります。

#recall(src: [第1節、第33巻第2節、第35巻第4・5・8節])[
  - カノニカル分布（第1節）：温度$T$の熱浴に触れた系が微視状態$i$にいる確率は$P_i = ee^(-beta E_i) slash sum_j ee^(-beta E_j)$で、$beta = 1 slash (k_"B" T)$です。
  - ヘルムホルツの自由エネルギー（第33巻第2節）：温度・体積・物質量の関数$F = U - T S$です。$dif F = -S dif T - P dif V + mu dif n$なので、$S = -(partial F slash partial T)_(V, n)$、$P = -(partial F slash partial V)_(T, n)$です。
  - ボルツマンのエントロピー（第35巻第4節）：$S = k_"B" ln W$です。
  - 統計力学的温度（第35巻第5節）：$1 slash T = (partial S slash partial E)_(V, N)$です。
  - 2~準位系（第35巻第8節）：要素$N$~個で、エネルギーは$N epsilon slash (ee^(beta epsilon) + 1)$でした。
]

#part[分母に名前をつける]

#definition(title: [定義　分配関数])[
  系のすべての微視状態$i$についてボルツマン因子を足した
  $ Z = sum_i ee^(-beta E_i) $
  を、#strong[分配関数]（partition function）と呼びます。微視状態のエネルギー$E_i$は体積$V$や粒子の数$N$で決まるので、$Z$は$T$、$V$、$N$の関数です。

  カノニカル分布は$P_i = ee^(-beta E_i) slash Z$と書けます。
]

#readeq[
  - #strong[意味]：低い温度では、エネルギーのいちばん低い状態の項だけが残ります。温度が上がると、エネルギーの高い状態の項も大きくなります。いちばん低いエネルギーを0にとると、$Z$は、その温度で系が実際に使える微視状態の数の目安です。
  - #strong[単位]：ボルツマン因子の和なので、$Z$は単位をもたない数です。
  - #strong[確かめ]：エネルギー0か$epsilon$をとる要素1~つでは、$Z = 1 + ee^(-beta epsilon)$です。温度が0に近づくと1に、限りなく高くなると2に近づきます。
]

#step(1, [エネルギーの平均は、$ln Z$の微分])[
  エネルギーの平均は、確率で重みをつけた和です。ボルツマン因子を$beta$で微分すると$-E_i ee^(-beta E_i)$になることを使うと
  $ chevron.l E chevron.r = sum_i E_i P_i = 1 / Z sum_i E_i ee^(-beta E_i) = -1 / Z (partial Z) / (partial beta) = -(partial ln Z) / (partial beta) $
  です（体積と粒子の数は止めて微分します）。$Z$を1回求めておけば、エネルギーの平均は微分1~回で出てきます。

  要素1~つの2~準位系では、$ln Z = ln (1 + ee^(-beta epsilon))$なので
  $ chevron.l E chevron.r = (epsilon ee^(-beta epsilon)) / (1 + ee^(-beta epsilon)) = epsilon / (ee^(beta epsilon) + 1) $
  で、第35巻第8節の結果の要素1~つ分です。
]

#part[分配関数と自由エネルギー]

#step(2, [状態数でまとめる])[
  同じエネルギー$E$の微視状態は$W(E)$~個あり、ボルツマン因子はどれも同じ$ee^(-beta E)$です。そこで、和を、まずエネルギーの値ごとにまとめます。
  $ Z = sum_E W(E) ee^(-beta E) = sum_E exp((S(E)) / k_"B" - beta E) $
  2~つめの形では、$W = ee^(S slash k_"B")$と書きました。第1節ステップ6のとおり、大きな系では、和の項は1~つの$E$のまわりに鋭く集まります。

  その山の頂上を$E^*$とすると、頂上では指数の肩の$E$による微分が0なので
  $ 1 / k_"B" (partial S) / (partial E) (E^*) = beta, quad "つまり" quad (partial S) / (partial E) (E^*) = 1 / T $
  です。系の統計力学的温度が、熱浴の温度$T$と等しくなるエネルギーが、頂上です（図2.1）。
]

#step(3, [山の頂上だけを残す])[
  山の幅は、項の数を数えて、およそ$sqrt(N)$~個ぶんの程度です（第4節で確かめます）。頂上の項$exp(S(E^*) slash k_"B" - beta E^*)$に幅をかけたものが$Z$なので、対数をとると
  $ ln Z approx (S(E^*)) / k_"B" - beta E^* + ln ("幅") $
  です。はじめの2~つの項は$N$に比例して大きくなりますが、幅の対数は$ln N$の程度にしかならないので、捨てられます。両辺に$-k_"B" T$をかけると
  $ -k_"B" T ln Z = E^* - T S(E^*) $
  です。$E^*$は温度$T$での系のエネルギー（内部エネルギー$U$）なので、右辺はヘルムホルツの自由エネルギーです。
]

#zu("2.1", fig21, [エントロピー$S(E) slash k_"B"$（青）と、傾き$beta$の直線（橙の破線）。$S slash k_"B" - beta E$が最大になるのは、直線が曲線に接する$E^*$で、そこでは系の温度が$T$に等しい。接線の縦軸との交点が$ln Z approx -F slash (k_"B" T)$になる。])

#theorem(title: [分配関数と自由エネルギー])[
  大きな系では、温度$T$のヘルムホルツの自由エネルギーは
  $ F(T, V, N) = -k_"B" T ln Z(T, V, N) $
  です。エントロピーと圧力は、$S = -(partial F slash partial T)_(V, N)$、$P = -(partial F slash partial V)_(T, N)$で求まります。
]

#readeq[
  - #strong[意味]：分配関数は、和の中身が$ee^(S slash k_"B" - beta E)$なので、エネルギーとエントロピーの「せめぎ合い」を表します。図2.1の接線の作り方は、第33巻で$U$から$F$を作ったルジャンドル変換と同じ形です。
  - #strong[確かめ]：$U = F + T S = F - T (partial F slash partial T)$に$F = -k_"B" T ln Z$を入れ、$beta$で書き直すと、$U = -partial ln Z slash partial beta$で、ステップ1の$chevron.l E chevron.r$と一致します（確認問題2.3）。
  - #strong[記号]：この巻では物質量$n$ではなく粒子の数$N$を変数にします。$(partial F slash partial N)_(T, V)$は粒子1~個あたりの化学ポテンシャルで、第33巻の1~molあたりの$mu$の$1 slash N_"A"$~倍です。
]

#part[互いに影響しない部分]

#step(4, [分配関数は、かけ算になる])[
  系が2~つの部分a、bからなり、エネルギーが$E = E_"a" + E_"b"$と足し算で、それぞれの微視状態を別々に選べるとします。全体の微視状態は組$(i, j)$なので
  $ Z = sum_(i, j) ee^(-beta (E_(upright(a), i) + E_(upright(b), j))) = (sum_i ee^(-beta E_(upright(a), i))) (sum_j ee^(-beta E_(upright(b), j))) = Z_"a" Z_"b" $
  です。対数をとると、$ln Z$も自由エネルギーも足し算になります。同じ要素が$N$~個あり、結晶の中の決まった場所にあるように、要素どうしを区別できるなら、要素1~つの分配関数を$z$として$Z = z^N$です（気体の粒子のように区別できない場合は、第3節で扱います）。
]

#example("read-2",split:false,title: [2~準位系の自由エネルギーとエントロピー])[
  エネルギー0か$epsilon$をとる要素が1~mol（$N = N_"A"$）あり、$epsilon slash k_"B" = 10$~K、温度5.0~Kとします。

  $Z = (1 + ee^(-beta epsilon))^N$なので
  $ F = -N k_"B" T ln (1 + ee^(-beta epsilon)), quad U = (N epsilon) / (ee^(beta epsilon) + 1) $
  です。$beta epsilon = 2.0$、$N k_"B" = R$なので
  $ F = -8.314 times 5.0 times ln (1 + ee^(-2)) "J" approx -5.28 "J", quad U = (8.314 times 10) / (ee^2 + 1) "J" approx 9.91 "J" $
  です。エントロピーは$S = (U - F) slash T approx (9.91 + 5.28) slash 5.0 approx 3.04$~J/Kで、すべての要素が上下どちらにでもいられる極限の$R ln 2 approx 5.76$~J/Kより小さくなります。
]

#stuck[
  #qa(
    [ステップ3で、山の幅を捨ててよいのはなぜですか。幅が$sqrt(N)$なら、大きな数ではありませんか。],
    [$Z$そのものは幅の分だけ大きくなりますが、自由エネルギーに入るのは対数です。$N = 10^(23)$でも$ln sqrt(N) approx 26$で、$N$に比例する$S slash k_"B"$や$beta E^*$（$10^(23)$の程度）にくらべれば無視できます。],
  )
  #qa(
    [エネルギーの基準を変えると、$Z$はどう変わりますか。],
    [すべての$E_i$に$E_0$を足すと、$Z$は$ee^(-beta E_0)$~倍になり、$F$は$E_0$だけ増えます。エントロピー$S = -partial F slash partial T$や確率は変わりません。$F$や$U$は、基準のとり方まで含めて読む量です。],
  )
]

#misread[
  「分配関数は確率の和なので、いつも1になる」は誤りです。$Z$はボルツマン因子の和で、確率はボルツマン因子を$Z$で割ったものです。

  確率の和が1になるのは、$Z$で割っているからです。$Z$そのものは温度や体積で変わり、その変わり方に熱力学の情報が入っています。
]

#summary[分配関数$Z = sum_i ee^(-beta E_i)$から、$chevron.l E chevron.r = -partial ln Z slash partial beta$、$F = -k_"B" T ln Z$が出ます。\ 互いに影響しない部分からなる系では、分配関数は積で、自由エネルギーは和です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  確認問題1.1と同じ、エネルギーが$0$、$epsilon$、$2 epsilon$の3~つの微視状態だけをとる系です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　分配関数を$x = ee^(-beta epsilon)$で書き、$chevron.l E chevron.r = -partial ln Z slash partial beta$から平均のエネルギーを求めなさい。$k_"B" T = epsilon$のときの値が、確認問題1.1と一致することを確かめなさい。],
    [(2)　温度が0に近づくときの$F$の値と、高温での$F$の近似式を答えなさい。],
  )
]

#exercise("s2.2", [2.2])[
  1~つの粒子が、エネルギー$0, epsilon, 2 epsilon, 3 epsilon, dots$の状態をどれでもとれるとします（第35巻第2節の、エネルギーの粒を分ける模型の粒子1~つです）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　分配関数が$z = 1 slash (1 - ee^(-beta epsilon))$になることを示しなさい。],
    [(2)　$chevron.l E chevron.r = epsilon slash (ee^(beta epsilon) - 1)$で、$k_"B" T >> epsilon$ではおよそ$k_"B" T$になることを示しなさい。],
    [(3)　熱容量を求め、$k_"B" T >> epsilon$と$k_"B" T << epsilon$での値を答えなさい。],
  )
]

#exercise("s2.3", [2.3])[
  カノニカル分布の確率を$P_i = ee^(-beta E_i) slash Z$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　自由エネルギーを$T$で微分して、エントロピーが$S = k_"B" (ln Z + beta chevron.l E chevron.r)$と書けることを示しなさい。また、$U = F + T S$が$-partial ln Z slash partial beta$に等しいことを確かめなさい。],
    [(2)　$S = -k_"B" sum_i P_i ln P_i$と書けることを示しなさい。],
    [(3)　$Z prop V^N$（比例の係数は$T$と$N$だけで決まる）となる系の圧力を求めなさい。],
  )
]

#exercise("s2.4", [2.4])[
  エネルギー0か$epsilon$をとる要素$N$~個が、結晶の決まった場所にあり、互いに影響しません。分配関数を書き、高温と低温の極限でのエントロピーを求めなさい。
]

#deepdive[
  分配関数の記号$Z$は、ドイツ語のZustandssumme（状態の和）の頭文字です。$S = -k_"B" sum_i P_i ln P_i$（確認問題2.3）は、確率で書いたエントロピーの式で、量子力学では確率の代わりに密度行列を使って書きかえられます（第62巻第5節「部分系の状態とエントロピー」）。

  粒子どうしが力を及ぼし合う気体の分配関数は、第37巻第1節「実在気体」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分配関数を定義し、エネルギーの平均を$ln Z$の微分で求められる], [定義、式を読む、ステップ1、確認問題2.1・2.2]),
  ([山の頂上だけを残す近似から$F = -k_"B" T ln Z$を導き、$S$と$P$を求められる], [ステップ2・3、図2.1、定理、手が止まりやすいところ、確認問題2.3]),
  ([分配関数が積になることを使い、2~準位系の熱力学の量を求められる], [ステップ4、#study-ref("read-2")[解説例「2~準位系の自由エネルギーとエントロピー」]、よくある誤解、確認問題2.4]),
)

#nextsec([第3節　理想気体の分配関数])[
  気体の分配関数を、ガウス積分で計算します。第35巻で状態数から導いた結果が、数行の微分で出てきます。
]
]
