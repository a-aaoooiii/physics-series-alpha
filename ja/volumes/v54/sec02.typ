#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：スピンの並び方（模式図）。(a) 強磁性：すべて同じ向き。(b) 反強磁性：となり合うスピンが逆向き（2つの副格子 A・B）。
// (c) フェリ磁性：逆向きだが大きさが違い、全体に磁化が残る。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let row(x0, kind, title) = {
    for i in range(6) {
      let x = x0 + 0.55 * i
      circle((x, 0), radius: 0.07, fill: c.sub, stroke: none)
      let up = if kind == "f" { true } else { calc.rem(i, 2) == 0 }
      let len = if kind == "i" and not up { 0.32 } else { 0.55 }
      let col = if up { c.blue } else { c.orange }
      if up {
        arr((x, -0.28), (x, 0.28), color: col, w: 1.0pt, s: 0.5)
      } else {
        arr((x, len / 2), (x, -len / 2), color: col, w: 1.0pt, s: 0.5)
      }
    }
    content((x0 + 0.55 * 2.5, -0.62), lab(size: 8pt, title))
  }
  row(0, "f", [(a) 強磁性])
  row(4.0, "a", [(b) 反強磁性])
  row(8.0, "i", [(c) フェリ磁性])
})

// 図2.2：磁化率の逆数 1/χ と温度 T（模式図。キュリー定数 C は同じ）。常磁性は原点を通る直線 T/C、
// 強磁性は T > T_C で (T − T_C)/C（T_C で0）、反強磁性は T > T_N で (T + T_N)/C（−T_N に外挿）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.011
  let sy = 0.011
  let st = (paint: c.sub, thickness: 0.5pt)
  let TC = 150
  let TN = 100
  line((-130 * sx, 0), (420 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 330 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((420 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$T$])
  content((0, 330 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$1 slash chi_"m"$])
  // 常磁性
  line((0, 0), (270 * sx, 270 * sy), stroke: 1.0pt + c.sub)
  content((270 * sx + 0.05, 270 * sy), anchor: "west", lab(size: 7pt, fill: c.sub)[常磁性])
  // 強磁性
  line((TC * sx, 0), (410 * sx, (410 - TC) * sy), stroke: 1.0pt + c.blue)
  content((410 * sx + 0.05, (410 - TC) * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[強磁性])
  // 反強磁性：T > T_N は実線、外挿は破線
  line((TN * sx, (TN + TN) * sy), (220 * sx, (220 + TN) * sy), stroke: 1.0pt + c.orange)
  line((-TN * sx, 0), (TN * sx, 2 * TN * sy), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  content((220 * sx + 0.05, (220 + TN) * sy), anchor: "west", lab(size: 7pt, fill: c.orange)[反強磁性])
  // 目盛り
  for (x, t) in ((TC, [$T_"C"$]), (-TN, [$-T_"N"$]), (TN, [$T_"N"$])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub, t))
  }
})

#opener(no: 2, title: [強磁性], subtitle: [スピンをそろえるのは、磁気の力ではなく交換相互作用])

#goals(time: [80〜100分],
  [磁気双極子どうしのエネルギーでは強磁性の温度が説明できないことを見積もり、原因が交換相互作用であることを説明できる],
  [#strong[ハイゼンベルク模型]を書き、交換の大きさの符号で、強磁性と反強磁性を区別できる],
  [平均場近似で、キュリー温度とその上の磁化率（キュリー-ワイスの法則）、その下の自発磁化を、交換の大きさから求められる],
)

#prereq[#box[第1節]（有効磁気モーメント）、#box[第37巻第5節]（平均場近似、自発磁化）、#box[第44巻第6節]（交換相互作用）、#box[第19巻第10節]（磁気双極子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

鉄は1043~Kより低い温度で、磁場をかけなくても磁化をもちます（自発磁化）。ふつうの鉄の塊が磁石になっていないのは、自発磁化の向きがちがう小さな領域に分かれ、打ち消し合っているからです。

この領域を磁区（magnetic domain）と呼びますが、この巻では扱いません。#box[第37巻第5節]では、となり合う向きをそろえる相互作用$J$を置いたイジング模型から、平均場近似で、ある温度より下で自発磁化が現れることを導きました。

では、原子の磁気モーメントをそろえる相互作用は何でしょうか。この節では、まず磁気モーメントどうしの磁気の力が小さすぎることを確かめ、#box[第44巻第6節]の交換相互作用が原因であることを示します。

そのうえで、スピンの模型（ハイゼンベルク模型）を平均場近似で解き、キュリー温度とその上下の磁化を求めます。

#recall(src: [#box[第1節]、#box[第37巻第5節]、#box[第44巻第6節]、#box[第19巻第10節]])[
  - 有効磁気モーメント（#box[第1節]）：たがいに影響しないイオン（1~m³に$n$~個）の磁化率は、キュリー定数を$C = mu_0 n mu_"eff"^2 slash (3 k_"B")$として$chi_"m" = C slash T$です。磁気モーメントがスピンだけに由来するときは、$hat(bold(mu)) = -g mu_"B" hat(bold(S)) slash ℏ$（$g = 2$）、$mu_"eff"^2 = g^2 S (S + 1) mu_"B"^2$です。
  - 平均場近似（#box[第37巻第5節]）：まわりの向きを平均の値でおきかえ、1~つの向きだけの問題にします。向きが2~つのイジング模型では、自発磁化$m$が$m = tanh(m T_"C" slash T)$を満たし、$T_"C"$のすぐ下で$m approx sqrt(3 (1 - T slash T_"C"))$でした（#box[第37巻]の$T_"c"$を、この巻では$T_"C"$と書きます）。
  - 交換相互作用（#box[第44巻第6節]）：電子どうしの反発と、波動関数の反対称性から、2~つのスピンのエネルギーは$-(2 K slash ℏ^2) hat(bold(S))_1 dot hat(bold(S))_2$の形の項をもち、$K$はeVほどです。
  - 磁気双極子（#box[第19巻第10節]）：磁気モーメント$mu$が、軸の上の距離$r$につくる磁場は$mu_0 mu slash (2 pi r^3)$です。
]

#part[スピンをそろえる力]

#step(1, [磁気の力では小さすぎる])[
  磁気モーメント$mu_"B"$の原子が、間隔0.25~nmで、軸の上に同じ向きに並んでいるとします。

  1~つが、となりのつくる磁場$mu_0 mu_"B" slash (2 pi r^3)$の中で下がるエネルギーは
  $ U = (mu_0 mu_"B"^2) / (2 pi r^3) = (4 pi times 10^(-7) times (9.27 times 10^(-24))^2) / (2 pi times (0.25 times 10^(-9))^3) "J" med approx 1.1 times 10^(-24) "J" $
  で、$6.9 times 10^(-6)$~eV、温度にして$U slash k_"B" approx 0.08$~Kです。鉄の自発磁化が1043~Kまで続くことは、この大きさでは説明できません。

  スピンをそろえているのは、それより3けたほど大きい交換相互作用です（#box[第44巻第6節]）。
]

#step(2, [交換相互作用をスピンの模型にする])[
  #box[第44巻第6節]では、同じ原子の2~つの電子のエネルギーが$-(2 K slash ℏ^2) hat(bold(S))_1 dot hat(bold(S))_2$の形の項をもつことを見ました。

  となり合う原子の電子どうしにも、同じ形の項があります。原子$i$の全体のスピンを$hat(bold(S))_i$とし、となり合う原子どうしの交換の大きさを$J$と書くと（#box[第44巻]の$K$にあたる量です）、結晶のスピンのエネルギーは次の形になります。

  $J$の値は、原子の軌道の重なり方で決まり、正のことも負のこともあります（#box[第44巻]の、同じ原子の中の$K$はいつも正でした）。
]

#definition(title: [定義　ハイゼンベルク模型])[
  格子点$i$に大きさ$S$のスピン$hat(bold(S))_i$を置き、ハミルトニアンを
  $ hat(H) = -(2 J) / ℏ^2 sum_(chevron.l i j chevron.r) hat(bold(S))_i dot hat(bold(S))_j + (g mu_"B" B) / ℏ sum_i hat(S)_(i z) $
  とする模型を、#strong[ハイゼンベルク模型]（Heisenberg model）と呼びます。

  $sum_(chevron.l i j chevron.r)$はとなり合う組の和で、どの組も1~回だけ数えます。$J > 0$ではとなりのスピンが同じ向きのとき低く（強磁性）、$J < 0$では逆向きのとき低くなります。

  後者を反強磁性（antiferromagnetism）と呼びます（図2.1）。
]

#zu("2.1", fig21, [スピンの並び方（模式図）。(a)強磁性：すべて同じ向き。(b)反強磁性：となり合うスピンが逆向き。(c)フェリ磁性（ferrimagnetism）：逆向きだが大きさが違い、全体に磁化が残る。])

#part[平均場近似]

#step(3, [交換の効果を磁場におきかえる])[
  スピン$i$のまわりの$z$~個のスピンを、平均$chevron.l hat(bold(S)) chevron.r$でおきかえます。スピン$i$のエネルギーの交換の部分は$-(2 J z slash ℏ^2) chevron.l hat(bold(S)) chevron.r dot hat(bold(S))_i$です。

  磁化は$bold(M) = n chevron.l hat(bold(mu)) chevron.r = -n g mu_"B" chevron.l hat(bold(S)) chevron.r slash ℏ$なので、$chevron.l hat(bold(S)) chevron.r = -ℏ bold(M) slash (n g mu_"B")$、$hat(bold(S))_i = -ℏ hat(bold(mu))_i slash (g mu_"B")$を入れると
  $ -(2 J z) / ℏ^2 chevron.l hat(bold(S)) chevron.r dot hat(bold(S))_i = -hat(bold(mu))_i dot bold(B)_"交換", quad bold(B)_"交換" = (2 z J) / (n g^2 mu_"B"^2) bold(M) $
  です。スピン$i$は、外からの磁場$bold(B)$に、磁化に比例する磁場$bold(B)_"交換"$を足した磁場の中の、自由なスピンとして扱えます。

  $bold(B)_"交換" = lambda mu_0 bold(M)$と書くと、$lambda = 2 z J slash (mu_0 n g^2 mu_"B"^2)$です。
]

#step(4, [キュリー温度より上の磁化率])[
  自由なスピンの磁化は、#box[第1節]のキュリーの法則で$mu_0 M = (C slash T) times (B + B_"交換")$です（磁化が小さいとき）。$B_"交換" = lambda mu_0 M$を入れて$M$について解くと
  $ mu_0 M (1 - (C lambda) / T) = C / T B, quad chi_"m" = (mu_0 M) / B = C / (T - T_"C"), quad T_"C" = lambda C $
  です。$lambda$と$C$を入れると$T_"C" = (2 z J slash (mu_0 n g^2 mu_"B"^2)) times mu_0 n g^2 S (S + 1) mu_"B"^2 slash (3 k_"B")$で、次の定理になります。
]

#theorem(title: [定理　キュリー-ワイスの法則])[
  ハイゼンベルク模型の平均場近似では、$T > T_"C"$の磁化率は
  $ chi_"m" = C / (T - T_"C"), quad k_"B" T_"C" = (2 z J S (S + 1)) / 3 $
  です（$C$は#box[第1節]のキュリー定数、$z$はとなりの数）。$T_"C"$を#strong[キュリー温度]（Curie temperature）と呼びます。
]

#example("read-3",split:false,title: [鉄の交換の大きさ])[
  鉄は体心立方格子（$z = 8$）で、原子の磁気モーメントは約$2.2 mu_"B"$なので、$S approx 1$とします。$k_"B" T_"C" = 8.617 times 10^(-5) times 1043$~eV $approx 0.090$~eVから
  $ J = (3 k_"B" T_"C") / (2 z S (S + 1)) = (3 times 0.090 "eV") / (2 times 8 times 2) approx 8.4 times 10^(-3) "eV" $
  です。ステップ1の磁気のエネルギーの約1000~倍です。ただし、鉄の3dの電子は結晶の中を動き回るので、決まった大きさのスピンを原子ごとに置くこの模型は、大まかな目安です。
]

#zu("2.2", fig22, [温度と磁化率の逆数。互いに作用しないスピンでは直線が原点を通る。キュリー-ワイスの法則に従う高温側の直線を延ばすと、強磁性体ではキュリー温度$T_"C"$、反強磁性体では$-T_"N"$で温度軸と交わる。$T_"N"$はネール温度（Néel temperature）。確認問題2.3で導く。])

#step(5, [キュリー温度より下の自発磁化])[
  $S = 1 slash 2$では、スピン$i$の磁気モーメントの$z$#sym.wj;成分は$plus.minus mu_"B"$の2~つだけで、#box[第37巻]のイジング模型と同じ形の問題になります。

  磁場$B + lambda mu_0 M$の中の2~つの向きの平均から、磁化の割合$m = M slash (n mu_"B")$は
  $ m = tanh (mu_"B" (B + lambda mu_0 n mu_"B" m)) / (k_"B" T) $
  です。$S = 1 slash 2$のキュリー定数は$C = mu_0 n mu_"B"^2 slash k_"B"$なので、$B = 0$では
  $ (lambda mu_0 n mu_"B"^2) / k_"B" = lambda C = T_"C", quad m = tanh (m T_"C") / T $
  で、#box[第37巻第5節]と同じ式です。$T < T_"C"$で0でない解が現れ、$T_"C"$のすぐ下で$m approx sqrt(3 (1 - T slash T_"C"))$、$T -> 0$で$m -> 1$です。
]

#readeq[
  - #strong[符号]：$J > 0$なら$T_"C" > 0$で、$1 slash chi_"m"$の直線は正の温度で0になります（図2.2）。
  - #strong[大きさ]：$k_"B" T_"C"$は、となりの数と交換の大きさの積$z J$の程度です。meVの$J$で、数百Kから1000~Kほどのキュリー温度になります。
  - #strong[平均場の限界]：低温の磁化の減り方は、測ると$T^(3 slash 2)$に比例し、平均場近似の$ee^(-2 T_"C" slash T)$ほどの減り方よりずっと速くなります。その理由は#box[第3節]のスピン波です。
]

#stuck[
  #qa(
    [交換相互作用はクーロンの力から来るのに、なぜスピンの積の形で書けるのですか。],
    [パウリの排他原理のため、スピンがそろうと空間の波動関数が反対称になり、電子どうしが近づきにくくなって、クーロンの反発が変わります。スピンの向きがエネルギーを決めるのは、この空間の部分を通してです。スピンが2~つの電子では、そのちがいがちょうど$hat(bold(S))_1 dot hat(bold(S))_2$の値で書けます（#box[第44巻第6節]）。],
  )
]

#misread[
  「強磁性体は、原子の小さな磁石が、たがいの磁気の力で同じ向きにそろったもの」というのは誤りです。

  磁気の力のエネルギーは0.1~Kほどの温度にしかあたりません（ステップ1）。そろえているのは、クーロンの力と排他原理から生じる交換相互作用です。
]

#summary[スピンをそろえるのは交換相互作用で、ハイゼンベルク模型で表せます。\ 平均場近似で$T > T_"C"$のとき、$chi_"m" = C slash (T - T_"C")$、$k_"B" T_"C" = 2 z J S (S + 1) slash 3$です。]

#exercise("E2-0", [逆磁化率の直線を延ばす],kind:[例題])[
2つの副格子の間だけに交換相互作用がある結晶で、高温の逆磁化率$1 slash chi_"m"$は温度に対して直線になります。

200~Kで600、400~Kで1000です。平均場近似でキュリー定数と、直線が温度軸を切る温度を求めてください。

この温度をワイス温度と呼びます。隣り合うスピンがどちら向きに並びやすいかを答えてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  交換の大きさを見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ1の磁気のエネルギーを、間隔0.50~nmで求めなさい。温度にするといくらですか。],
    [(2)　ニッケル（面心立方格子$z = 12$、$T_"C" = 627$~K）で、$S = 1 slash 2$として$J$を求めなさい。],
    [(3)　ある常磁性の物質の$1 slash chi_"m"$を温度に対して描くと直線で、300~Kで2500、600~Kで7500でした。キュリー定数と$T_"C"$を求め、強磁性になるかを答えなさい。],
  )
]

#exercise("s2.2", [2.2])[
  自発磁化を調べます（$S = 1 slash 2$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$m = tanh(m T_"C" slash T)$を、$tanh x approx x - x^3 slash 3$で展開し、$T_"C"$のすぐ下の$m$を求めなさい。],
    [(2)　$T = T_"C" slash 2$の$m$を、$m = tanh 2 m$をくり返し計算して、小数2~桁まで求めなさい。],
    [(3)　$T -> 0$で、$1 - m$が$2 ee^(-2 T_"C" slash T)$に近づくことを示しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  反強磁性（$J < 0$）を、平均場近似で調べます。格子を2~つの副格子A、Bに分け、どの格子点も、となりの$z$~個はすべてもう一方の副格子にあるとします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　副格子Aのスピンが感じる交換の磁場は、副格子Bの磁化$bold(M)_B$（体積あたり、$n slash 2$~個ぶん）を使って$-(4 z abs(J) slash (n g^2 mu_"B"^2)) bold(M)_B$になることを示しなさい。],
    [(2)　$T$が高いとき、それぞれの副格子がキュリーの法則（キュリー定数$C slash 2$）に従うとして、全体の磁化率が$chi_"m" = C slash (T + T_"N")$の形になることを示し、$T_"N"$を求めなさい。],
    [(3)　$M_A = -M_B$の自発的な並びが現れる温度が、(2)の$T_"N"$に等しいことを示しなさい（ネール温度）。],
  )
]

#deepdive[
  磁化に比例する内部の磁場という考えは、ワイスが1907~年に出しました（分子場）。その大きさが磁気の力では説明できないことの答えが、ハイゼンベルクが1928~年に示した交換相互作用です。

  磁鉄鉱（$"Fe"_3"O"_4$）は、大きさの違うスピンが逆向きに並ぶフェリ磁性体で、古くから天然の磁石として知られていました。

  鉄やニッケルのように、磁性のもとになる電子が結晶の中を動き回る金属では、バンドの電子のスピンが分かれる模型（ストーナー模型）でも強磁性を説明できます。この巻ではこの模型を扱いません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([磁気の力が小さすぎることを見積もり、交換相互作用が原因だと説明できる], [ステップ1、手が止まりやすいところ、よくある誤解、確認問題2.1(1)]),
  ([ハイゼンベルク模型を書き、強磁性と反強磁性を区別できる], [ステップ2、定義、図2.1、確認問題2.3(1)]),
  ([平均場近似でキュリー-ワイスの法則とキュリー温度を求められる], [ステップ3・4、定理、#study-ref("read-3")[解説例「鉄の交換の大きさ」]、図2.2、式を読む、確認問題2.1(2)(3)・2.3(2)(3)]),
  ([キュリー温度より下の自発磁化を求められる], [ステップ5、確認問題2.2]),
)

#nextsec([第3節　スピン波])[
  低温の強磁性体で、そろったスピンの向きのずれが波として伝わることを導き、その量子（マグノン）で磁化の減り方を説明します。
]
]
