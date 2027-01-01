#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// ウェイトの平面：横が I3、縦が Y。縦は √3/2 倍して、8~重項が正六角形になるようにする。
#let wpt(i3, y, s) = (i3 * s, y * s * calc.sqrt(3) / 2)

// 図8.1：3（u、d、s）、3̄（ū、d̄、s̄）、3 ⊗ 3̄ の8~重項（中間子）のウェイト。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let panel(ox, pts, edges, title) = {
    line((ox - 1.35 * s, 0), (ox + 1.35 * s, 0), stroke: 0.4pt + c.line)
    line((ox, -1.2 * s), (ox, 1.2 * s), stroke: 0.4pt + c.line)
    content((ox + 1.35 * s, -0.06), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$I_3$])
    content((ox + 0.06, 1.2 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$Y$])
    for (a, b) in edges {
      let pa = wpt(..pts.at(a).slice(0, 2), s)
      let pb = wpt(..pts.at(b).slice(0, 2), s)
      line((ox + pa.at(0), pa.at(1)), (ox + pb.at(0), pb.at(1)), stroke: 0.5pt + c.blue)
    }
    for (i3, y, t, anc) in pts {
      let p = wpt(i3, y, s)
      circle((ox + p.at(0), p.at(1)), radius: 0.07, fill: c.blue, stroke: none)
      let dx = if anc.ends-with("west") { 0.13 } else if anc.ends-with("east") { -0.13 } else { 0 }
      let dy = if anc.starts-with("south") { 0.12 } else if anc.starts-with("north") { -0.12 } else { 0 }
      content((ox + p.at(0) + dx, p.at(1) + dy), anchor: anc, lab(size: 8pt)[#t])
    }
    content((ox, -1.35 * s), anchor: "north", lab(size: 8.5pt)[#title])
  }
  panel(0, ((0.5, 1 / 3, $u$, "west"), (-0.5, 1 / 3, $d$, "east"), (0, -2 / 3, $s$, "west")), ((0, 1), (1, 2), (2, 0)), [$bold(3)$（クォーク）])
  panel(3.5, ((-0.5, -1 / 3, $overline(u)$, "east"), (0.5, -1 / 3, $overline(d)$, "west"), (0, 2 / 3, $overline(s)$, "west")), ((0, 1), (1, 2), (2, 0)), [$overline(bold(3))$（反クォーク）])
  panel(7.2, ((-0.5, 1, $K^0$, "south"), (0.5, 1, $K^+$, "south"), (-1, 0, $pi^-$, "south-east"), (1, 0, $pi^+$, "south-west"), (0, 0, [$pi^0$, $eta$], "south-west"), (-0.5, -1, $K^-$, "north"), (0.5, -1, $overline(K)^0$, "north")), ((0, 1), (1, 3), (3, 6), (6, 5), (5, 2), (2, 0)), [$bold(8)$（中間子）])
})

// 図8.2：3/2 のスピンのバリオンの10~重項。右に各段の質量（MeV）と差。Ω⁻（橙）は 1962 年に予言された。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.05
  // 4つめは札の置き場所：n は点の上、l は点の左、r は点の右（辺の上の点の札は、三角形の外に出して辺の線と重ねない）
  let pts = ((-1.5, 1, $Delta^-$, "n"), (-0.5, 1, $Delta^0$, "n"), (0.5, 1, $Delta^+$, "n"), (1.5, 1, $Delta^(++)$, "n"),
    (-1, 0, $Sigma^(* -)$, "l"), (0, 0, $Sigma^(* 0)$, "n"), (1, 0, $Sigma^(* +)$, "r"),
    (-0.5, -1, $Xi^(* -)$, "l"), (0.5, -1, $Xi^(* 0)$, "r"), (0, -2, $Omega^-$, "r"))
  let P(i3, y) = wpt(i3, y, s)
  line(P(-1.5, 1), P(1.5, 1), P(0, -2), close: true, stroke: 0.5pt + c.blue)
  for (i3, y, t, side) in pts {
    let om = y == -2
    let p = P(i3, y)
    circle(p, radius: 0.08, fill: if om { c.orange } else { c.blue }, stroke: none)
    let (q, anc) = if side == "l" { ((p.at(0) - 0.2, p.at(1)), "east") } else if side == "r" { ((p.at(0) + 0.2, p.at(1)), "west") } else { ((p.at(0), p.at(1) + 0.12), "south") }
    content(q, anchor: anc, lab(size: 8pt, fill: if om { c.orange } else { c.ink })[#t])
  }
  let xm = 2.6
  let ms = ((1, "1232", "uuu〜ddd"), (0, "1385", ""), (-1, "1533", ""), (-2, "1672", ""))
  for (y, m, _) in ms {
    let p = P(0, y)
    line((1.75 * s + 0.1, p.at(1)), (xm - 0.1, p.at(1)), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted"))
    content((xm, p.at(1)), anchor: "west", lab(size: 8pt)[#m MeV])
  }
  for (y, d) in ((0.5, "153"), (-0.5, "148"), (-1.5, "139")) {
    let p = P(0, y)
    content((xm + 1.55, p.at(1)), anchor: "west", lab(size: 7.5pt, fill: c.sub)[差#h(2pt)#d])
  }
  content((xm, P(0, 1).at(1) + 0.45), anchor: "west", lab(size: 7.5pt, fill: c.sub)[質量])
  content((-1.75 * s - 0.15, P(0, 1).at(1)), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$Y = 1$])
  content((-1.75 * s - 0.15, P(0, 0).at(1)), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$Y = 0$])
  content((-1.75 * s - 0.15, P(0, -1).at(1)), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$Y = -1$])
  content((-1.75 * s - 0.15, P(0, -2).at(1)), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$Y = -2$])
})

#opener(no: 8, title: [SU(3)と多重項], subtitle: [3~種類のクォークの組み合わせを、表現の積の分解で数える])

#goals(time: [90〜110分],
  [#strong[特殊ユニタリ群SU(3)]の生成子を#strong[ゲルマン行列]で書き、状態をウェイトで並べられる],
  [#strong[表現の直積の分解] $bold(3) times.o overline(bold(3)) = bold(8) plus.o bold(1)$などを、状態を数えて導ける],
  [色の1~重項と、10~重項の質量の並びから$Omega^-$が予言されたことを説明できる],
)

#prereq[#box[第2節]（既約表現と縮退）、#box[第5節]（SU(2)）、#box[第6節]（表現の積の指標）、#box[第42巻]#sym.wj;#box[第5節]（角運動量の合成）、#box[第43巻]#sym.wj;#box[第1節]（1~次の摂動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

1950~年代、陽子や中性子の仲間（バリオン）と、$pi$中間子の仲間（中間子）が次々に見つかりました。

質量の近い粒子が8~つや10~個の組をつくって並ぶことがわかり、その並び方は、3~つの成分にはたらく群SU(3)の既約表現で説明されました。

この節では、SU(2)をSU(3)に広げ、u、d、sの3~種類のクォークの組み合わせを数えて、粒子の組（多重項、multiplet）がどう現れるかを見ます。

#recall(src: [#box[第2・5・6節]、#box[第42巻]#sym.wj;#box[第5節]、#box[第43巻]#sym.wj;#box[第1節]])[
  - SU(2)（#box[第5節]）：$2 times 2$のユニタリ行列で、行列式が1のものです。単位行列に近い元は$I - ii epsilon sum_a theta_a sigma_a slash 2$と書け、生成子$sigma_a slash 2$はエルミートで、対角和が0です。
  - 既約表現と縮退（#box[第2節]）：ハミルトニアンの対称性の群の、1~つの既約表現をつくる状態は、エネルギーが等しくなります。
  - 表現の積（#box[第6節]、#box[第42巻]#sym.wj;#box[第5節]）：2~つの表現の積の状態では、$z$#sym.wj;成分のような対角の量は足し算になり（$M = m_1 + m_2$）、積は既約表現の和に分かれます。たとえば$1 slash 2$と$1 slash 2$の積の4~つの状態は、入れかえで変わらない3~つ（$J = 1$）と、符号が変わる1~つ（$J = 0$）に分かれます。
  - 1~次の摂動（#box[第43巻]#sym.wj;#box[第1節]）：小さな摂動$hat(H)'$によるエネルギーのずれは、期待値$chevron.l hat(H)' chevron.r$です。
]

#part[SU(3)とゲルマン行列]

#step(1, [SU(3)の生成子を数える])[
  $3 times 3$のユニタリ行列で、行列式が1のものの集まりをSU(3)と呼びます。単位行列に近い元を$U approx I - ii epsilon X$と書くと、$U^dagger U approx I + ii epsilon (X^dagger - X)$が$I$になるので、$X$はエルミートです。

  また、$det(I - ii epsilon X) approx 1 - ii epsilon op("tr") X$が1になるので、$op("tr") X = 0$です。$3 times 3$のエルミート行列は、実数の対角成分3~つと、複素数の非対角成分3~つ（実数で6~つ）の、9~つの実数で決まります。

  対角和が0なので、1~つ減って8~つです。SU(3)には、8~つの生成子があります。
]

#definition(title: [定義　SU(3)とゲルマン行列])[
  $3 times 3$のユニタリ行列で行列式が1のものの群を、#strong[特殊ユニタリ群 SU(3)]（special unitary group）と呼びます。

  生成子$T_a = lambda_a slash 2$（$a = 1, dots, 8$）の$lambda_a$には、次の#strong[ゲルマン行列]（Gell-Mann matrices）を使います。
  $ lambda_1 = mat(0, 1, 0; 1, 0, 0; 0, 0, 0), quad lambda_2 = mat(0, -ii, 0; ii, 0, 0; 0, 0, 0), quad lambda_3 = mat(1, 0, 0; 0, -1, 0; 0, 0, 0), quad lambda_4 = mat(0, 0, 1; 0, 0, 0; 1, 0, 0) $
  $ lambda_5 = mat(0, 0, -ii; 0, 0, 0; ii, 0, 0), quad lambda_6 = mat(0, 0, 0; 0, 0, 1; 0, 1, 0), quad lambda_7 = mat(0, 0, 0; 0, 0, -ii; 0, ii, 0), quad lambda_8 = 1 / sqrt(3) mat(1, 0, 0; 0, 1, 0; 0, 0, -2) $
  どれもエルミートで対角和が0で、$op("tr")(lambda_a lambda_b) = 2 delta_(a b)$です。
]

#readeq[
  - #strong[SU(2)が中にある]：$lambda_1$、$lambda_2$、$lambda_3$は、左上の$2 times 2$にパウリ行列を置いたものです。1~番めと2~番めの成分（uとd）だけを混ぜるSU(2)が、SU(3)の中に入っています。$lambda_4, lambda_5$は1~番めと3~番め、$lambda_6, lambda_7$は2~番めと3~番めを混ぜます。
]

#step(2, [ウェイトで状態を並べる])[
  8~つの生成子のうち、対角の$T_3 = lambda_3 slash 2$と$T_8 = lambda_8 slash 2$は互いに交換し、同時に対角です。そこで
  $ I_3 = T_3 = op("diag")(1 / 2, -1 / 2, 0), quad Y = 2 / sqrt(3) T_8 = op("diag")(1 / 3, 1 / 3, -2 / 3) $
  とおき、3~つの基底$u = (1, 0, 0)$、$d = (0, 1, 0)$、$s = (0, 0, 1)$を、固有値の組$(I_3, Y)$で表します（ウェイトと呼びます）。$u$は$(1 slash 2, 1 slash 3)$、$d$は$(-1 slash 2, 1 slash 3)$、$s$は$(0, -2 slash 3)$で、平面の上で三角形をつくります（図8.1）。

  $I_3$はアイソスピンの$z$#sym.wj;成分、$Y$はハイパーチャージと呼ばれ、電荷は$Q = I_3 + Y slash 2$で、uが$2 slash 3$、dとsが$-1 slash 3$（電気素量を単位）です。
]

#step(3, [反クォークは、ウェイトが逆向き])[
  状態が$U$で変わるとき、その複素共役は$U^*$で変わります。$U = ee^(-ii theta T_a)$なら$U^* = ee^(-ii theta (-T_a^*))$なので、生成子は$-T_a^*$です。

  対角の$T_3$、$T_8$は実数なので、ウェイトは符号が変わります。この表現を$overline(bold(3))$と書きます。反クォーク$overline(u)$、$overline(d)$、$overline(s)$はこの表現で変わり（理由はこの巻では扱いません）、ウェイトは$(-1 slash 2, -1 slash 3)$、$(1 slash 2, -1 slash 3)$、$(0, 2 slash 3)$です。
]

#zu("8.1", fig81, [ウェイトの平面（横が$I_3$、縦が$Y$の$sqrt(3) slash 2$~倍）。$bold(3)$と$overline(bold(3))$は逆向きの三角形で、その積は、六角形の6~つと中心の3~つ（このうち2~つが8~重項、1~つが1~重項）に並ぶ。])

#part[表現の積を分解する]

#step(4, [積の状態のウェイトは足し算])[
  2つの表現の積では、生成子は$T_a^((1)) + T_a^((2))$です。したがって積の状態のウェイトは、もとの2つのウェイトの和です。またSU(2)の$hat(J)_plus.minus$にあたる、成分を1~つずつ移す演算子が3~組あります。

  $I_plus.minus = T_1 plus.minus ii T_2$はdとuを、$V_plus.minus = T_4 plus.minus ii T_5$はsとuを、$T_6 plus.minus ii T_7$はsとdを結び、図8.1の平面（縦は$Y$の$sqrt(3) slash 2$~倍）の上で、60° ずつ違う3~つの向きに状態を動かします。

  たとえば$V_+$はsをuに移し、ウェイトを$(1 slash 2, 1)$だけ動かします。
]

#step(5, [$bold(3) times.o overline(bold(3)) = bold(8) plus.o bold(1)$])[
  クォークと反クォークの積の状態$q_i overline(q)_j$は9~つで、ウェイトは足し算から、六角形の6~つと中心の3~つに並びます（図8.1）。

  $q_i overline(q)_j$は行列$M_(i j)$と同じ変わり方$M -> U M U^dagger$をするので、対角和は変わりません。対角和の部分（単位行列に比例する部分）は
  $ (u overline(u) + d overline(d) + s overline(s)) / sqrt(3) $
  で、どの$U$でも変わらない1~重項（$bold(1)$）です。実際、$U^dagger U = I$から
  $ sum_i (U q)_i (U^* overline(q))_i = sum_(j, k) (U^dagger U)_(k j) q_j overline(q)_k = sum_j q_j overline(q)_j $
  です。残りの、対角和が0の8~つは、昇降の演算子で互いに移り合い、これ以上は分かれません（8~重項、$bold(8)$）。
]

#definition(title: [定義　表現の直積の分解])[
  表現の積（直積）の状態を、既約表現の和に分けることを、#strong[表現の直積の分解]（decomposition of a tensor product of representations）と呼びます。SU(3)では
  $ bold(3) times.o overline(bold(3)) = bold(8) plus.o bold(1), quad bold(3) times.o bold(3) = bold(6) plus.o overline(bold(3)), quad bold(3) times.o bold(3) times.o bold(3) = bold(10) plus.o bold(8) plus.o bold(8) plus.o bold(1) $
  です。両辺の状態の数は$9 = 8 + 1$、$9 = 6 + 3$、$27 = 10 + 8 + 8 + 1$で等しくなります。
]

#step(6, [クォーク2~つと3~つ])[
  2~つのクォークの状態は、入れかえで変わらない6~つ（$u u$、$d d$、$s s$、$u d + d u$などの3~つ）と、符号が変わる3~つ（$u d - d u$、$u s - s u$、$d s - s d$）に分かれます。

  2~つに同じ$U$がはたらくので、入れかえの性質は変わらず、2~組は混ざりません。符号が変わる3~つのウェイトは$(0, 2 slash 3)$、$(1 slash 2, -1 slash 3)$、$(-1 slash 2, -1 slash 3)$で、$overline(s)$、$overline(d)$、$overline(u)$と同じなので、$overline(bold(3))$です。

  3~つのクォークでは、$(bold(6) plus.o overline(bold(3))) times.o bold(3)$を考えます。$overline(bold(3)) times.o bold(3) = bold(8) plus.o bold(1)$はステップ5と同じです。$bold(6) times.o bold(3)$の18~個のうち、3~つすべての入れかえで変わらないものは、u、d、sから重複を許して3~つ選ぶ選び方と同じで10~個（$bold(10)$）、残りの8~個が$bold(8)$です。

  $bold(1)$は、3~つすべての入れかえで符号が変わる$u d s$の組み合わせで、$U$の行列式が1なので変わりません。
]

#part[粒子の多重項と色]

#step(7, [中間子とバリオンの多重項])[
  $bold(3) times.o overline(bold(3))$の8~重項には、$pi^+ = u overline(d)$、$K^+ = u overline(s)$などの中間子が並びます（図8.1）。たとえば$K^+$のウェイトは$(1 slash 2 + 0, 1 slash 3 + 2 slash 3) = (1 slash 2, 1)$で、電荷は$1 slash 2 + 1 slash 2 = 1$です。

  $bold(3) times.o bold(3) times.o bold(3)$の8~重項には、スピン$1 slash 2$の陽子$p = u u d$、中性子$n = u d d$、$Lambda$、$Sigma$、$Xi$が、10~重項にはスピン$3 slash 2$の$Delta$、$Sigma^*$、$Xi^*$、$Omega^-$が並びます（図8.2）。
]

#step(8, [色の1~重項])[
  クォークは、u、d、sの種類のほかに、3~つの「色」の成分をもちます。色にもSU(3)がはたらき、自然界に単独で現れる粒子は、色について1~重項（$bold(1)$）の状態だけです。

  $bold(3) times.o overline(bold(3))$（クォークと反クォーク）と$bold(3) times.o bold(3) times.o bold(3)$（クォーク3~つ）には$bold(1)$がありますが、$bold(3) times.o bold(3) = bold(6) plus.o overline(bold(3))$（クォーク2~つ）にはありません。

  単独のクォークや、クォーク2~つでできた粒子が見つからないことと合っています。色の1~重項の粒子だけが単独で現れることは、実験で確かめられている規則で、この巻ではその理由を扱いません。
]

#example("read-9",split:false,title: [10~重項の質量と、$Omega^-$の予言])[
  sクォークがu、dより少し重いことを、sの数$N_s$に比例する摂動$delta dot N_s$として扱います。

  3~つのクォークでは$Y = (3 - N_s) slash 3 - 2 N_s slash 3 = 1 - N_s$なので、$N_s = 1 - Y$です。摂動のないSU(3)の対称性のもとでは、10~重項の10の状態は同じ質量$M_0$をもちます（#box[第2節]）。

  摂動は対角の生成子$Y$で書けるので、1~次の摂動で
  $ M = M_0 + delta (1 - Y) $
  となり、質量は$Y$の段ごとに等間隔に並びます。$Delta$、$Sigma^*$、$Xi^*$の質量（この節では、静止エネルギー$M c^2$をMeVで書きます）1232、1385、1533~MeVの差は153、148~MeVで、ほぼ等しくなります。

  1962~年、ゲルマンは、10~重項の一番下（$Y = -2$、sが3~つ、電荷$-1$）に、まだ見つかっていない粒子$Omega^-$があり、質量は約1680~MeVだと予言しました。

  $Omega^-$は1964~年にブルックヘブン国立研究所で見つかり、いまの値は1672~MeVです。
]

#zu("8.2", fig82, [スピン$3 slash 2$のバリオンの10~重項。$Y$の段ごとにsが1~つずつ増え、質量はほぼ等間隔に重くなる。一番下の$Omega^-$（橙）は、見つかる前に予言された。])

#stuck[
  #qa(
    [sクォークの質量が違うのに、SU(3)の対称性で考えてよいのですか。],
    [対称性はくずれていますが、くずれ方が小さく、決まった形（$Y$に比例）なので、多重項の並びはそのまま残り、質量の差は1~次の摂動で表せます。10~重項の質量の差は150~MeVほどで、質量そのものの1~割ほどです。くずれた対称性でも、多重項の数え方と、くずれ方の規則があれば、予言ができます。],
  )
]

#misread[
  「u、d、sのSU(3)と、色のSU(3)は同じもの」は誤りです。数学としては同じ群ですが、はたらく相手が違います。

  u、d、sのSU(3)は、sが重いのでくずれた（近似の）対称性です。色のSU(3)は、くずれていない対称性で、強い力の理論のもとになります。
]

#summary[SU(3)の多重項は、ウェイトを並べ、表現の積を分解して数えます。\ $bold(3) times.o overline(bold(3))$と$bold(3) times.o bold(3) times.o bold(3)$の分解が、中間子とバリオンの多重項です。]

#exercise("E8-0", [中心に重なる3つの状態],kind:[例題])[
クォークと反クォークの積の状態を、$i overline(j)$の係数が第$i$#sym.wj;行第$j$#sym.wj;列に入る行列$A$で表します。変換は$A -> U A U^dagger$です。

$u overline(u),d overline(d),s overline(s)$の中から1~重項を取り出し、残りの空間の正規直交基底を1組求めてください。3つの積の状態は正規直交しています。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  ゲルマン行列とウェイトを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("tr")(lambda_8^2) = 2$と、$[lambda_1, lambda_2] = 2 ii lambda_3$を確かめなさい。],
    [(2)　$N times N$のユニタリ行列で行列式が1のものの群$upright("SU")(N)$の生成子の数が$N^2 - 1$になることを示し、$N = 2$、$3$で確かめなさい。],
    [(3)　$overline(u)$、$overline(d)$、$overline(s)$の電荷を、$Q = I_3 + Y slash 2$から求めなさい。],
  )
]

#exercise("s8.2", [8.2])[
  表現の積の状態を数えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(3) times.o overline(bold(3))$の9~つの状態のウェイトをすべて求め、六角形の6~つと中心の3~つに並ぶことを確かめなさい。],
    [(2)　$K^- = s overline(u)$と$overline(K)^0 = s overline(d)$のウェイトと電荷を求めなさい。],
    [(3)　$V_+ = T_4 + ii T_5$を行列で書き、$s$を$u$に移すことと、$u$にはたらくと0になることを確かめなさい。],
  )
]

#exercise("s8.3", [8.3])[
  バリオンの多重項を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　10~重項の$Delta^(++) = u u u$と$Omega^- = s s s$のウェイトと電荷を求めなさい。],
    [(2)　$Delta$、$Sigma^*$、$Xi^*$の質量（1232、1385、1533~MeV）の差の平均を使って、$Omega^-$の質量を見積もり、1672~MeVと比べなさい。],
    [(3)　$bold(3) times.o bold(3) times.o bold(3)$の状態の数27を、$bold(6) times.o bold(3)$と$overline(bold(3)) times.o bold(3)$に分けて、$10 + 8 + 8 + 1$になることを確かめなさい。],
    [(4)　色について、クォーク2~つと反クォーク2~つの状態$(bold(3) times.o overline(bold(3))) times.o (bold(3) times.o overline(bold(3)))$に1~重項があるかを、クォークと反クォークの積を8~重項と1~重項に分けて答えなさい。],
  )
]

#deepdive[
  8~重項では、sの数が同じ$Lambda$と$Sigma$の質量が違うので、$Y$に比例するずれだけでは足りません。

  #box[第7節]の定理をSU(3)に広げると、もう1~つの形のずれが加わり、$(M_N + M_Xi) slash 2 = (3 M_Lambda + M_Sigma) slash 4$（ゲルマン-大久保の質量公式。$N$は核子）が導かれます。

  左辺は1129~MeV、右辺は1135~MeVで、よく合います。$Omega^-$は、3~つのsクォークがスピンもそろった、入れかえで変わらない状態です。

  パウリの排他原理と合うためには、色について入れかえで符号が変わる必要があり、それが色の1~重項です。

  クォークは#box[第57巻]#sym.wj;#box[第1節]「素粒子と相互作用」で、アイソスピンとフレーバー対称性は#box[第57巻]#sym.wj;#box[第4節]「アイソスピンとフレーバー」で、色の力は#box[第57巻]#sym.wj;#box[第9節]「強い相互作用」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([SU(3)の生成子をゲルマン行列で書き、状態をウェイトで並べられる], [ステップ1〜3、定義（SU(3)とゲルマン行列）、式を読む、図8.1、確認問題8.1]),
  ([表現の直積の分解を、状態を数えて導ける], [ステップ4〜6、定義（表現の直積の分解）、確認問題8.2・8.3(3)]),
  ([色の1~重項と、10~重項の質量の並びから$Omega^-$の予言を説明できる], [ステップ7・8、#study-ref("read-9")[解説例「10~重項の質量と、$Omega^-$の予言」]、図8.2、手が止まりやすいところ、よくある誤解、確認問題8.3(1)(2)(4)]),
)

#nextsec([第47巻　テンソルと曲がった空間])[
  #box[第13巻]の2~階のテンソルと#box[第31巻]の電磁場テンソルを、一般の座標の取り替えに広げ、曲がった空間の計量・測地線・曲率を、球面のような身近な曲面で計算します。

  一般相対論の数学の準備です。この巻のSU(3)の続き（クォークと、そのあいだの力）は、#box[第57巻]（素粒子物理）で扱います。
]
]
