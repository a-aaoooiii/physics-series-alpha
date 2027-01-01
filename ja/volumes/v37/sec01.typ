#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：分子間のポテンシャルエネルギーの例u(r) = 4ε((σ/r)^12 − (σ/r)^6)（青、ε で割った値）と、
// f(r) = e^(−u/k_BT) − 1（橙：k_BT = ε、橙の破線：k_BT = 3ε）。近すぎるとf = −1、引き合う範囲でf > 0。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 0.85
  let u(r) = 4 * (calc.pow(r, -12) - calc.pow(r, -6))
  line((0.8 * sx, 0), (3.15 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0.8 * sx, -1.35 * sy), (0.8 * sx, 2.1 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.2 * sx, 0), anchor: "west", lab(size: 8pt)[$r slash sigma$])
  for k in (1, 2, 3) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
  }
  for k in (2, 3) {
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  for (v, t) in ((-1, [$-1$]), (1, [1])) {
    line((0.8 * sx, v * sy), (0.8 * sx - 0.08, v * sy), stroke: 0.5pt + c.sub)
    content((0.8 * sx - 0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0.8 * sx, -1 * sy), (3.1 * sx, -1 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  fplot(u, 0.951, 3.1, sx: sx, sy: sy, n: 160, stroke: 1.2pt + c.blue)
  fplot(r => calc.exp(-u(r)) - 1, 0.8, 3.1, sx: sx, sy: sy, n: 200, stroke: 1.2pt + c.orange)
  fplot(r => calc.exp(-u(r) / 3) - 1, 0.8, 3.1, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((1.5 * sx, -0.62 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$u(r) slash epsilon$])
  content((1.45 * sx, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$f(r)$、$k_"B" T = epsilon$（実線）])
  content((1.62 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$f(r)$、$k_"B" T = 3 epsilon$（破線）])
})

// 図1.2：剛体球と弱い引力の模型の第2ビリアル係数B_2 = b'(1 − T_B/T)を、b' で割って描いた。
// 高温でb'（破線）に近づき、ボイル温度T_Bで0を横切り、低温では大きく負になる。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 0.9
  line((0, 0), (3.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -2.4 * sy), (0, 1.5 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.35 * sx, 0), anchor: "west", lab(size: 8pt)[$T slash T_"B"$])
  content((0.08, 1.55 * sy), anchor: "south-west", lab(size: 8pt)[$B_2 slash b'$])
  for k in (1, 2, 3) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx + 0.05, -0.1), anchor: "north-west", lab(size: 8pt)[#k])
  }
  for (v, t) in ((1, [1]), (-1, [$-1$]), (-2, [$-2$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0, sy), (3.2 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(t => 1 - 1 / t, 0.34, 3.2, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
  circle((sx, 0), radius: 0.06, fill: c.blue, stroke: none)
  content((sx - 0.1, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[ボイル温度])
  content((1.9 * sx, 1.12 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[剛体球だけのときの値])
  content((0.62 * sx, -1.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[引力が勝つ])
})

#opener(no: 1, title: [実在気体], subtitle: [分子どうしの力を、状態方程式の補正として数える])

#goals(time: [80〜100分],
  [分子どうしが力を及ぼし合う気体の分配関数を、運動量の部分と位置の部分に分けて書ける],
  [薄い気体の状態方程式を数密度で展開したとき（#strong[ビリアル展開]）の第2の係数を、分子間のポテンシャルエネルギーで表せる],
  [剛体球と弱い引力の模型から、ファン・デル・ワールスの定数$a$、$b$の分子による意味を説明し、分子の大きさを見積もれる],
)

#prereq[第36巻第2・#box[3節]（分配関数、$F = -k_"B" T ln Z$、理想気体の分配関数）、第33巻第8節（ファン・デル・ワールスの状態方程式）、第5巻第7節（球座標の体積要素）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第36巻では、分子どうしが力を及ぼし合わない理想気体を考えました。けれども、実際の気体の分子は、近づきすぎると強く押し返し、少し離れると弱く引き合います。

そのため、圧力を上げると状態方程式$P V = N k_"B" T$からずれ、冷やせば液体になります。

第33巻第8節では、このずれを2~つの定数$a$、$b$を入れたファン・デル・ワールスの状態方程式で表しました。

この節では、分子どうしの力を分配関数に入れて、薄い気体での理想気体からのずれを計算し、$a$と$b$が分子のどんな性質を表しているかを確かめます。

#recall(src: [第36巻第2・#box[3節]、第33巻第8節、第5巻第7節])[
  - 分配関数（第36巻第2・#box[3節]）：$F = -k_"B" T ln Z$、$P = -(partial F slash partial V)_(T, N)$です。理想気体では$Z = z^N slash N!$、$z = V (2 pi m k_"B" T)^(3 slash 2) slash h^3$でした（$beta = 1 slash (k_"B" T)$）。
  - ファン・デル・ワールスの状態方程式（第33巻第8節）：1~molあたりの体積$v$で、$P = R T slash (v - b) - a slash v^2$です。$b$は押し縮められない体積、$a$は引き合う効果を表す正の定数でした。
  - 球座標（第5巻第7節）：向きによらない関数$g(r)$の全空間の積分は、半径$r$の殻の体積$4 pi r^2 dif r$を使って、$integral_0^infinity g(r) 4 pi r^2 dif r$です。
]

#part[分子どうしの力と分配関数]

#step(1, [運動量の部分と位置の部分に分ける])[
  $N$~個の分子のエネルギーを、運動エネルギーと、分子どうしのポテンシャルエネルギー$U$の和とします。
  $ H = sum_(i = 1)^N abs(bold(p)_i)^2 / (2 m) + U(bold(r)_1, dots, bold(r)_N) $
  $U$は位置だけによるので、分配関数の相空間の積分は、運動量の積分と位置の積分の積に分かれます。運動量の積分は理想気体と同じなので
  $ Z &= 1 / (N! h^(3 N)) integral ee^(-beta H) dif^3 p_1 dots.c dif^3 p_N dif^3 r_1 dots.c dif^3 r_N \
    &= 1 / (N!) ((2 pi m k_"B" T)^(3 slash 2) / h^3)^N Q_N, quad Q_N = integral ee^(-beta U) dif^3 r_1 dots.c dif^3 r_N $
  です。力がなければ$U = 0$で$Q_N = V^N$となり、理想気体にもどります。したがって
  $ F = F_"理想" - k_"B" T ln (Q_N / V^N) $
  です。力の効果は、すべて位置の積分$Q_N$（配置積分と呼びます）に入っています。
]

#step(2, [2~つの分子の組に分ける])[
  $U$は、2~つずつの分子の組のポテンシャルエネルギー$u(r_(i j))$の和とします（$r_(i j)$は分子$i$と$j$の距離）。

  図1.1のように、$u(r)$は近すぎると大きな正の値、少し離れると負、遠くでは0に近づきます。指数関数の性質から
  $ ee^(-beta U) = product_(i < j) ee^(-beta u(r_(i j))) = product_(i < j) (1 + f(r_(i j))), quad f(r) = ee^(-beta u(r)) - 1 $
  です。この$f(r)$をマイヤー関数（Mayer function）と呼びます。$f$は、分子どうしが遠ざかると0に近づきます。反発が強いところでは$-1$に近づき、引き合う範囲では正になります（図1.1）。
]

#zu("1.1", fig11, [分子間のポテンシャルエネルギーの例$u(r) = 4 epsilon ((sigma slash r)^12 - (sigma slash r)^6)$（青。$epsilon$は井戸の深さ、$sigma$は$u = 0$になる距離）と、$f(r) = ee^(-u slash (k_"B" T)) - 1$（橙。実線は$k_"B" T = epsilon$、破線は$3 epsilon$）。$f$は、近すぎると$-1$、引き合う範囲で正、遠くで0。])

#step(3, [薄い気体では、組ごとの因子をかけ合わせる])[
  分子の位置を、体積$V$の中にばらばらに選んだとします。1~つの組$(i, j)$について、$f(r_(i j))$の平均は、$j$を$i$のまわりの体積で平均して
  $ chevron.l f chevron.r = 1 / V integral f(r) dif^3 r $
  です。$f$の絶対値は分子の大きさを超える距離では急に小さくなるので、この平均の絶対値は小さくなります。薄い気体では、3~つ以上の分子が同時に近づくことはまれで、組どうしはほぼ独立です。

  そこで、それぞれの組の因子$1 + f$の平均をかけ合わせます。組の数は$N (N - 1) slash 2 approx N^2 slash 2$なので
  $ Q_N / V^N approx (1 + chevron.l f chevron.r)^(N^2 slash 2) approx exp(N^2 / (2 V) integral f(r) dif^3 r) $
  です（$ln (1 + x) approx x$を使いました）。
]

#step(4, [状態方程式の補正])[
  ステップ1の$F$に入れると
  $ F = F_"理想" - k_"B" T N^2 / (2 V) integral f(r) dif^3 r $
  です。$V$で微分すると、$F_"理想"$からは$N k_"B" T slash V$が出て
  $ P = -((partial F) / (partial V))_(T, N) = (N k_"B" T) / V - k_"B" T N^2 / (2 V^2) integral f(r) dif^3 r $
  です。数密度$n = N slash V$で書くと、$P slash (k_"B" T) = n + B_2 n^2$の形になります。
]

#definition(title: [定義　ビリアル展開])[
  気体の状態方程式を、数密度$n$のべきで
  $ P / (k_"B" T) = n + B_2 (T) n^2 + B_3 (T) n^3 + dots $
  と展開したものを、#strong[ビリアル展開]（virial expansion）と呼びます。

  $B_2 (T)$、$B_3 (T)$、…を第2、第3、…のビリアル係数と呼び、第2ビリアル係数は
  $ B_2 (T) = -1 / 2 integral f(r) dif^3 r = -2 pi integral_0^infinity (ee^(-u(r) slash (k_"B" T)) - 1) r^2 dif r $
  です。
]

#readeq[
  - #strong[意味]：$B_2 > 0$なら押し返す効果が勝って理想気体より圧力が高く、$B_2 < 0$なら引き合う効果が勝って低くなります。
  - #strong[単位]：$B_2$は体積の単位をもちます。1~molあたりで書くときは$N_"A"$をかけ、$P slash (R T) = 1 slash v + N_"A" B_2 slash v^2 + dots$です。
  - #strong[符号]：$f = ee^(-beta u) - 1$は、$u > 0$の位置で負、$u < 0$の位置で正なので、積分の前の負の符号で、押し返す部分が$B_2$を正にします。
  - #strong[確かめ]：力がなければ$f = 0$で$B_2 = 0$となり、理想気体の$P = n k_"B" T$にもどります。
]

#part[ファン・デル・ワールスの定数の意味]

#step(5, [剛体球と弱い引力の模型])[
  分子を直径$d$の剛体球とし、$r > d$では弱く引き合う（$u(r) = -u_0 (d slash r)^6$、$u_0 > 0$）とします。$r < d$では$u = infinity$なので$f = -1$です。

  $r > d$では、温度が高く$u_0 << k_"B" T$なら、$ee^(-beta u) - 1 approx -beta u$です。
  $ B_2 = -2 pi [integral_0^d (-1) r^2 dif r + integral_d^infinity (u_0 d^6) / (k_"B" T r^6) r^2 dif r] = (2 pi d^3) / 3 - (2 pi d^3) / 3 u_0 / (k_"B" T) $
  です（$integral_d^infinity r^(-4) dif r = 1 slash (3 d^3)$）。$b' = 2 pi d^3 slash 3$、$a' = b' u_0$とおくと、$B_2 = b' - a' slash (k_"B" T)$です（図1.2）。この式がよい近似になるのは$u_0 << k_"B" T$の高温だけで、$B_2$が0になる温度（$k_"B" T = u_0$）から下では、形の目安です。
]

#step(6, [ファン・デル・ワールスの式と比べる])[
  ファン・デル・ワールスの式を、薄い気体（$b << v$）として$1 slash v$のべきで展開すると、$1 slash (v - b) approx (1 slash v)(1 + b slash v)$なので
  $ P / (R T) approx 1 / v + (b - a slash (R T)) / v^2 $
  です。ステップ5の$B_2$に$N_"A"$をかけ、$k_"B" = R slash N_"A"$を使うと
  $ N_"A" B_2 = N_"A" b' - (N_"A"^2 a') / (R T) $
  です。係数を比べると$b = N_"A" b'$、$a = N_"A"^2 a'$です。$b' = 2 pi d^3 slash 3$は分子1~つの体積$pi d^3 slash 6$の4~倍なので、$b$は「1~molの分子の体積の4~倍」です。

  $a$は、引力の強さ$u_0$と、引力がはたらく範囲の体積の積を表しています。
]

#zu("1.2", fig12, [剛体球と弱い引力の模型の第2ビリアル係数$B_2 = b' (1 - T_"B" slash T)$（$b'$で割った値）。高温では剛体球だけの値$b'$に近づき、ボイル温度$T_"B"$で0を横切り、低温では引力が勝って負になる。])

第2ビリアル係数が0になる温度を、#emph[ボイル温度]（Boyle temperature）と呼びます。

この温度では、薄い気体がよい近似で$P V = N k_"B" T$を満たします。上の模型では$T_"B" = a' slash (k_"B" b') = a slash (R b)$です。

#example("read-1",split:false,title: [窒素の分子の大きさとボイル温度])[
  窒素では$a = 0.137$~Pa·m⁶/mol²、$b = 3.87 times 10^(-5)$~m³/#sym.wj;molです（第33巻第8節）。$b = N_"A" (2 pi slash 3) d^3$から
  $ d = ((3 b) / (2 pi N_"A"))^(1 slash 3) = ((3 times 3.87 times 10^(-5)) / (2 pi times 6.022 times 10^23))^(1 slash 3) "m" approx 0.31 "nm" $
  で、第36巻第8節の直径の目安0.37~nmに近い値です。ボイル温度は
  $ T_"B" = a / (R b) = 0.137 / (8.314 times 3.87 times 10^(-5)) "K" approx 426 "K" $
  で、実測の約327~Kより高めです。$a$、$b$を臨界点に合わせた（第33巻第8節）ので、この式ではいつも$T_"B" = 27 T_"c" slash 8$ですが、実際の窒素は約$2.6 T_"c"$だからです。

  300~K、$1.013 times 10^5$~Paでは、$N_"A" B_2 = b - a slash (R T) approx -1.62 times 10^(-5)$~m³/#sym.wj;molです。$1 slash v approx P slash (R T) approx 40.6$~mol/#sym.wj;m³なので、ボイル温度を高めに見積もるこの模型での補正$N_"A" B_2 slash v$は約$-7 times 10^(-4)$です。
]

#stuck[
  #qa(
    [ステップ3で、$(1 + chevron.l f chevron.r)^(N^2 slash 2)$を指数関数にしてよいのはなぜですか。],
    [$chevron.l f chevron.r$は$1 slash V$に比例する小さな数なので、$ln (1 + chevron.l f chevron.r) approx chevron.l f chevron.r$です。$N^2 slash 2$~倍すると$N$に比例し、$F$が系の大きさに比例する形（示量性）になります。],
  )
  #qa(
    [ステップ5の模型は、図1.1のポテンシャルエネルギーとは形が違います。],
    [近すぎると強く押し返し、少し離れると弱く引き合う、という2~つの特徴だけを残した模型です。$B_2$の大まかな形（高温で正、低温で負）は、ポテンシャルエネルギーの細かい形によりません。],
  )
]

#misread[
  「$b$は1~molの分子そのものの体積」は誤りです。2~つの剛体球は、中心どうしが$d$より近づけないので、1~つの分子のまわりの半径$d$の球（分子の体積の8~倍）には、ほかの分子の中心が入れません。

  2~つで1~組なので半分にして、分子の体積の4~倍になります。
]

#summary[分子どうしの力は、薄い気体では$P slash (k_"B" T) = n + B_2 n^2$の補正になります。\ 剛体球と弱い引力の模型で、$B_2 = b' - a' slash (k_"B" T)$です。]

#exercise("E1-0", [2つの密度で圧力を比べる],kind:[例題])[
同じ温度の気体で、数密度$n$が$2.0 times 10^26 space "m"^(-3)$のとき、圧力は同じ数密度の理想気体より1.2%低くなりました。

第2ビリアル係数までの近似で$B_2$を求めてください。数密度を半分にすると圧力は初めの何#sym.wj;倍になりますか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  アルゴンの原子を、直径0.34~nmの剛体球とみなします（引力は考えません）。定数は$N_"A"=6.022 times 10^23$~/mol、$R=8.314$~#box[J/(mol·K)]とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原子が2~つだけのときの配置積分$Q_2$を求めなさい（壁の効果は考えません）。],
    [(2)　1~molあたりの第2ビリアル係数$N_"A" B_2$を求めなさい。],
    [(3)　$1.0 times 10^5$~Pa、300~Kで、圧力の理想気体からのずれの割合を求めなさい。],
  )
]

#exercise("s1.2", [1.2])[
  分子間のポテンシャルエネルギーが、$r < d$で$infinity$、$d < r < 1.5 d$で$-u_0$、$r > 1.5 d$で0の模型（井戸の形）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　第2ビリアル係数を、近似を使わずに求めなさい。],
    [(2)　ボイル温度を$u_0 slash k_"B"$で表しなさい。],
  )
]

#exercise("s1.3", [1.3])[
  300~Kの窒素について、ファン・デル・ワールスの式から得た$N_"A" B_2 approx -1.62 times 10^(-5)$~m³/#sym.wj;molを使います。$R=8.314$~#box[J/(mol·K)]とします。

  圧力が理想気体の値から1%ずれる$1 slash v$（mol/m³）と、そのときのおよその圧力を求めなさい。
]

#deepdive[
  ファン・デル・ワールスは1873年に、分子の大きさと引力を入れた状態方程式を提案しました。図1.1の形の$u(r)$は、レナード-ジョーンズが1924年に使ったもので、今でも気体や液体の計算に広く使われます。

  3~つ以上の分子が近づく効果まで数えて、ビリアル係数を順に求める方法はマイヤーが1937年に作りました。

  液体になるところでは、この展開は使えなくなり、第3節から考える「多くの粒子がそろう」見方が必要になります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分子どうしの力を入れた分配関数を、運動量の部分と配置積分に分けて書ける], [ステップ1・2、図1.1、確認問題1.1]),
  ([第2ビリアル係数を、分子間のポテンシャルエネルギーで表せる], [ステップ3・4、定義、式を読む、手が止まりやすいところ、確認問題1.1・1.2]),
  ([ファン・デル・ワールスの$a$、$b$の意味を説明し、分子の大きさを見積もれる], [ステップ5・6、図1.2、#study-ref("read-1")[解説例「窒素の分子の大きさとボイル温度」]、よくある誤解、確認問題1.3]),
)

#nextsec([第2節　常磁性])[
  力を及ぼし合わない磁気モーメントの集まりが、磁場の中でどれだけそろうかを求めます。
]
]
