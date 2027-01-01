#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：磁場Bの中の磁気モーメント1~つのエネルギー。磁場の向きにそろうと −μB（青）、逆向きだと +μB（橙）。
// B = 0では2~つのエネルギーが等しく、Bとともに2μBだけ離れる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 0.75
  line((0, 0), (3.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -2.2 * sy), (0, 2.4 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.35 * sx, 0), anchor: "west", lab(size: 8pt)[$B$])
  content((0.08, 2.45 * sy), anchor: "south-west", lab(size: 8pt)[エネルギー])
  line((0, 0), (3.0 * sx, 2.0 * sy), stroke: 1.2pt + c.orange)
  line((0, 0), (3.0 * sx, -2.0 * sy), stroke: 1.2pt + c.blue)
  content((3.05 * sx, 2.0 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$+mu B$（逆向き）])
  content((3.05 * sx, -2.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$-mu B$（そろう）])
  line((2.0 * sx, -1.333 * sy), (2.0 * sx, 1.333 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (start: ">", end: ">", fill: c.sub, scale: 0.45))
  content((2.05 * sx, 0.45 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$2 mu B$])
})

// 図2.2：磁化M/(nμ) = tanh x（青、x = μB/(k_BT)）。小さなxではx（橙の破線）に沿い（キュリーの法則）、大きなxで1にそろう。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 2.3
  line((0, 0), (4.35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.4 * sx, 0), anchor: "west", lab(size: 8pt)[$mu B slash (k_"B" T)$])
  content((0.08, 1.27 * sy), anchor: "south-west", lab(size: 8pt)[$M slash (n mu)$])
  for k in (1, 2, 3, 4) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8pt)[0])
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0, sy), (4.2 * sx, sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  line((0, 0), (1.15 * sx, 1.15 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(x => calc.tanh(x), 0, 4.2, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  content((1.2 * sx, 1.1 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$M slash (n mu) approx mu B slash (k_"B" T)$])
  content((2.6 * sx, 0.88 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$tanh (mu B slash (k_"B" T))$])
})

#opener(no: 2, title: [常磁性], subtitle: [磁場がそろえ、熱がばらばらにする。せめぎ合いで磁化が決まる])

#goals(time: [70〜90分],
  [磁場の中の磁気モーメント1~つを2~準位系とみて、分配関数から向きの平均を求められる],
  [互いに影響しない磁気モーメントの集まりの磁化を求め、弱い磁場で磁化率が温度に反比例すること（#strong[キュリーの法則]）を導ける],
  [磁化が飽和する条件や、磁化率の大きさを、温度と磁場から見積もれる],
)

#prereq[第5巻第7節（球座標）、第35巻第8節（2~準位系）、第36巻第1・#box[2節]（カノニカル分布、分配関数）、第19巻第10節（磁気モーメント、$U = -bold(m) dot bold(B)$）、第22巻第6・#box[7節]（磁化、磁化率、磁性体の分類）、第2巻第7節（双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第22巻第7節では、常磁性の物質の磁化率が正で小さく、原子の磁気モーメントがそろう場合は、温度が高いほど小さくなることを見ました。

原子がもつ小さな磁気モーメントは、磁場がかかると磁場の向きにそろおうとしますが、熱の運動がそれをばらばらにします。

この節では、互いに影響しない磁気モーメントの集まりを、カノニカル分布で扱います。

この節の結果は、次の節から考える「磁気モーメントどうしが影響し合う系」を調べるときの出発点になります。そこで現れる新しいことは、どれも、この節の結果からのずれとして見えてきます。

#recall(src: [第5巻第7節、第35巻第8節、第36巻第1・#box[2節]、第19巻第10節、第22巻第6・#box[7節]、第2巻第7節])[
  - 球座標（第5巻第7節）では、立体角の要素は$dif Omega=sin theta dif theta dif phi$です。
  - 2~準位系とカノニカル分布（第35巻第8節、第36巻第1・#box[2節]）：エネルギーの差が$epsilon$の2~つの状態の確率の比は$ee^(-beta epsilon)$（$beta = 1 slash (k_"B" T)$）です。1つの分配関数が$z$で、互いに独立で区別できる要素が$N$~個なら$Z = z^N$、$F = -k_"B" T ln Z$、$S = -partial F slash partial T$でした。
  - 磁気モーメント（第19巻第10節）：磁気モーメント$bold(m)$が磁場$bold(B)$の中にあると、ポテンシャルエネルギーは$U = -bold(m) dot bold(B)$です。磁場の向きにそろうほど低くなります。
  - 磁化と磁化率（第22巻第6・#box[7節]）：単位体積あたりの磁気モーメントが磁化$bold(M)$で、$bold(M) = chi_"m" bold(H)$の係数が磁化率です。常磁性では$chi_"m" > 0$で、$abs(chi_"m") << 1$なら$bold(B) approx mu_0 bold(H)$です。
  - 双曲線関数（第2巻第7節）：$2 cosh x = ee^x + ee^(-x)$、$tanh x = sinh x slash cosh x$です。小さな$x$では$tanh x approx x$です。
]

#part[磁気モーメント1~つの向き]

#step(1, [2~つの向きしかとらない磁気モーメント])[
  原子の中の電子は、大きさ$mu = 9.27 times 10^(-24)$~A·m²ほどの磁気モーメントをもちます（この巻の$mu$は磁気モーメントの大きさで、第22巻の透磁率や第36巻の化学ポテンシャルではありません）。

  磁場の向きに$z$軸をとると、この磁気モーメントの$z$成分は、$+mu$か$-mu$の2~つの値しかとらないことが、実験で確かめられています（そのわけは、量子力学で説明されます）。

  この節では、この事実を受け入れて、磁気モーメントの向きを「磁場の向き」か「逆向き」の2~つとします。

  磁場の大きさを$B$とすると、エネルギーは、そろうとき$-mu B$、逆向きのとき$+mu B$です（図2.1）。

  差は$2 mu B$で、第35巻第8節の2~準位系と同じ形です。
]

#zu("2.1", fig21, [磁場の中の磁気モーメント1~つのエネルギー。磁場の向きにそろうと$-mu B$（青）、逆向きだと$+mu B$（橙）。磁場が強いほど、2~つのエネルギーの差$2 mu B$は大きい。])

#step(2, [分配関数と、向きの平均])[
  $x = mu B slash (k_"B" T)$とおきます。磁気モーメント1~つの分配関数は
  $ z = ee^(beta mu B) + ee^(-beta mu B) = 2 cosh x $
  です。磁気モーメントの$z$成分$mu_z$の平均は、確率で重みをつけて
  $ chevron.l mu_z chevron.r = (mu ee^x - mu ee^(-x)) / (ee^x + ee^(-x)) = mu tanh x $
  です。$ln z$を$B$で微分しても、$(1 slash beta) partial ln z slash partial B = mu tanh x$と同じ結果が出ます。
]

#step(3, [磁化と、弱い磁場での磁化率])[
  磁気モーメントが単位体積あたり$n$~個あり、互いに影響しないとすると、磁化は
  $ M = n chevron.l mu_z chevron.r = n mu tanh (mu B) / (k_"B" T) $
  です（図2.2）。磁場が弱く$mu B << k_"B" T$なら、$tanh x approx x$なので$M approx n mu^2 B slash (k_"B" T)$です。常磁性の磁化率は小さいので$B approx mu_0 H$とおけて、磁化率は次の形になります。
]

#definition(title: [法則　キュリーの法則])[
  互いに影響しない磁気モーメントの集まりの磁化率は、弱い磁場で
  $ chi_"m" = M / H = (mu_0 n mu^2) / (k_"B" T) = C / T, quad C = (mu_0 n mu^2) / k_"B" $
  と、温度に反比例します。これを#strong[キュリーの法則]（Curie's law）、$C$をキュリー定数と呼びます。
]

#readeq[
  - #strong[意味]：磁場はモーメントをそろえ、熱はばらばらにします。温度が2~倍になると、同じ磁場でそろう度合いが半分になります。
  - #strong[単位]：$mu B$はエネルギー（J）なので、$mu_0 n mu^2 slash (k_"B" T) = n mu (mu_0 mu) slash (k_"B" T)$は（A/m）×（T·m/A）×（A·m²）/Jで、単位のない数です。
  - #strong[符号]：$chi_"m" > 0$で、磁化は磁場と同じ向きです（常磁性）。
  - #strong[確かめ]：$T -> infinity$では$chi_"m" -> 0$で、熱がモーメントをすっかりばらばらにします。
]

#zu("2.2", fig22, [磁化$M slash (n mu) = tanh (mu B slash (k_"B" T))$（青）。磁場が弱いか温度が高いと、$mu B slash (k_"B" T)$に比例し（橙の破線、キュリーの法則）、磁場が強いか温度が低いと1に近づく（すべてそろう）。])

#example("read-2",split:false,title: [硫酸銅の結晶の常磁性])[
  硫酸銅の青い結晶（$"CuSO"_4 dot 5"H"_2"O"$）の銅のイオンは、それぞれおよそ電子1~つ分の磁気モーメント$mu = 9.27 times 10^(-24)$~A·m²をもち、数密度は$n = 5.5 times 10^27 space "m"^(-3)$です。300~Kでは
  $ chi_"m" = (4 pi times 10^(-7) times 5.5 times 10^27 times (9.27 times 10^(-24))^2) / (1.381 times 10^(-23) times 300) approx 1.4 times 10^(-4) $
  で、第22巻のアルミニウムの値より1~桁大きい常磁性です。1~Tの磁場でも$mu B slash (k_"B" T) approx 2.2 times 10^(-3)$なので、磁化は飽和の値$n mu$の0.2%ほどです。

  一方、1~Kで1~Tなら$mu B slash (k_"B" T) approx 0.67$、$tanh 0.67 approx 0.59$で、磁化は飽和の値の約59%です（磁場の向きのモーメントが79%、逆向きが21%）。
]

#stuck[
  #qa(
    [磁気モーメントは、矢印のようにどの向きにも向けられないのですか。],
    [古典的にはそう考えることもでき、確認問題2.1で計算します。そのときも、弱い磁場では$chi_"m"$が$1 slash T$に比例し、係数が$1 slash 3$になるだけです。ここで扱う電子の磁気モーメントについては、2~つの向きしかとらないことが実験でわかっています。],
  )
]

#misread[
  「温度が低いほど磁化率が大きいのだから、温度を下げればいくらでも大きな磁化が得られる」は誤りです。

  キュリーの法則は$mu B << k_"B" T$のときの近似で、低温では磁化は$n mu$で頭打ちになります（図2.2）。
]

#summary[磁気モーメント1~つの向きの平均は$mu tanh (mu B slash (k_"B" T))$です。\ 弱い磁場では、磁化率は温度に反比例します（キュリーの法則）。]

#exercise("E2-0", [磁化から逆向きの個数を知る],kind:[例題])[
同じ大きさの磁気モーメントが互いに影響せず、磁場と同じ向きか逆向きをとります。一定の磁場で熱平衡にあり、磁化は飽和値の60%です。

逆向きの割合を求めてください。磁場を保ったまま絶対温度を2~倍にし、再び平衡にしたときの磁化は飽和値の何#sym.wj;倍ですか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  磁気モーメントが、大きさ$mu$のまま、どの向きにも向けられるとします（古典的な模型）。磁場との角を$theta$とすると、エネルギーは$-mu B cos theta$で、向きの確率は立体角$dif Omega = sin theta dif theta dif phi$にボルツマン因子をかけたものに比例します。

  $coth x = cosh x slash sinh x$と書きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = mu B slash (k_"B" T)$として、$chevron.l cos theta chevron.r = coth x - 1 slash x$を示しなさい。],
    [(2)　小さな$x$では$chevron.l cos theta chevron.r approx x slash 3$となることを示し、磁化率を本文の結果とくらべなさい。],
  )
]

#exercise("s2.2", [2.2])[
  $k_"B"=1.381 times 10^(-23)$~J/Kとします。
  磁場$B$の中の、互いに影響しない磁気モーメント$N$~個の集まりを考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エントロピーが$S = N k_"B" [ln (2 cosh x) - x tanh x]$（$x = mu B slash (k_"B" T)$）となることを示しなさい。],
    [(2)　$S$は$B slash T$だけで決まります。熱を出入りさせずに磁場をゆっくり弱めると、温度はどうなりますか。$mu = 9.27 times 10^(-24)$~A·m²のとき、1.0~K、2.0~Tから0.010~Tまで弱めたときの温度と、はじめと終わりの磁化が飽和の値の何#sym.wj;倍かを求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  ある常磁性の結晶の磁化率を測ると、100~Kで$4.4 times 10^(-4)$、200~Kで$2.2 times 10^(-4)$でした。$mu_0=4 pi times 10^(-7)$~T·m/A、$k_"B"=1.381 times 10^(-23)$~J/Kとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　キュリーの法則に合っているかを確かめ、キュリー定数を求めなさい。],
    [(2)　磁気モーメントの数密度が$5.5 times 10^27 space "m"^(-3)$のとき、磁気モーメントの大きさ$mu$を求めなさい。],
  )
]

#deepdive[
  ピエール・キュリーは1895年、酸素などの常磁性の物質の磁化率が絶対温度に反比例することを見つけました。

  確認問題2.1の$coth x - 1 slash x$は、ランジュバンが1905年に古典的な模型から求めたものです。電子の磁気モーメントが2~つの向きしかとらないことは、第42巻第1節「スピン」で扱います。

  確認問題2.2の方法（断熱消磁）は、1930年代から、1~Kよりずっと低い温度を作るのに使われてきました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([磁気モーメント1~つを2~準位系とみて、向きの平均を求められる], [ステップ1・2、図2.1]),
  ([磁化を求め、キュリーの法則を導ける], [ステップ3、法則、思い出そうの球座標、式を読む、確認問題2.1・2.3]),
  ([飽和する条件や磁化率の大きさを見積もれる], [図2.2、#study-ref("read-2")[解説例「硫酸銅の結晶の常磁性」]、思い出そうのエントロピー、確認問題2.2]),
)

#nextsec([第3節　イジング模型])[
  磁気モーメントどうしが、隣どうしでそろおうとする模型を作ります。
]
]
