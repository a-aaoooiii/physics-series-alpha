#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// ファン・デル・ワールスの式を、臨界点の値で割った形P/P_c = 8(T/T_c)/(3 v/v_c − 1) − 3/(v/v_c)²で描く。
#let vdw(v, t) = 8 * t / (3 * v - 1) - 3 / (v * v)

// 図8.1：等温線（T = 1.1 T_c、T_c、0.9 T_c）。0.9 T_cの破線の部分は(∂P/∂v)_T > 0で不安定。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 0.4
  let sx = 1.75
  let sy = 1.75
  let Q(v, p) = ((v - x0) * sx, p * sy)
  line(Q(x0, 0), Q(3.45, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line(Q(x0, 0), Q(x0, 1.92), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content(Q(3.47, 0), anchor: "west", lab(size: 8pt)[$v slash v_"c"$])
  content(Q(x0 + 0.03, 1.94), anchor: "south-west", lab(size: 8pt)[$P slash P_"c"$])
  for vt in (1, 2, 3) {
    line(Q(vt, 0), Q(vt, -0.05), stroke: 0.5pt + c.sub)
    content(Q(vt, -0.08), anchor: "north", lab(size: 8pt)[#vt])
  }
  line(Q(x0, 1), (Q(x0, 1).at(0) - 0.08, Q(x0, 1).at(1)), stroke: 0.5pt + c.sub)
  content((Q(x0, 1).at(0) - 0.12, Q(x0, 1).at(1)), anchor: "east", lab(size: 8pt)[1])
  curve(v => Q(v, vdw(v, 1.1)), 0.735, 3.3, stroke: 1.2pt + c.green)
  curve(v => Q(v, vdw(v, 1.0)), 0.592, 3.3, stroke: 1.2pt + c.red)
  curve(v => Q(v, vdw(v, 0.9)), 0.5204, 0.7186, stroke: 1.2pt + c.blue)
  curve(v => Q(v, vdw(v, 0.9)), 0.7186, 1.5285, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  curve(v => Q(v, vdw(v, 0.9)), 1.5285, 3.3, stroke: 1.2pt + c.blue)
  circle(Q(1, 1), radius: 0.06, fill: c.ink, stroke: none)
  content(Q(0.95, 0.928), anchor: "north-west", lab(size: 8pt)[臨界点])
  for (i, col, txt) in ((0, c.green, [$T = 1.1 T_"c"$]), (1, c.red, [$T = T_"c"$]), (2, c.blue, [$T = 0.9 T_"c"$])) {
    let y = 1.78 - 0.2 * i
    line(Q(2.35, y), Q(2.6, y), stroke: 1.2pt + col)
    content(Q(2.65, y), anchor: "west", lab(size: 8pt, fill: col)[#txt])
  }
})

// 図8.2：T = 0.9 T_cの等温線と、等面積則で決まる横線P/P_c ≈ 0.647（v/v_c ≈ 0.603から2.349）。
// 横線より下の面積Aと、上の面積Bが等しい。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 0.2
  let y0 = 0.3
  let sx = 2.1
  let sy = 4.2
  let Q(v, p) = ((v - x0) * sx, (p - y0) * sy)
  let ps = 0.647
  // 面積A（横線より下）とB（横線より上）
  line(..range(41).map(i => { let v = 0.6034 + (1.0905 - 0.6034) * i / 40; Q(v, vdw(v, 0.9)) }), close: true, fill: c.blue-l, stroke: none)
  line(..range(41).map(i => { let v = 1.0905 + (2.3488 - 1.0905) * i / 40; Q(v, vdw(v, 0.9)) }), close: true, fill: c.orange-l, stroke: none)
  line(Q(x0, y0), Q(2.85, y0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line(Q(x0, y0), Q(x0, 1.08), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content(Q(2.87, y0), anchor: "west", lab(size: 8pt)[$v slash v_"c"$])
  content(Q(x0 + 0.02, 1.1), anchor: "south-west", lab(size: 8pt)[$P slash P_"c"$])
  curve(v => Q(v, vdw(v, 0.9)), 0.565, 2.75, stroke: 1.2pt + c.blue)
  line(Q(0.6034, ps), Q(2.3488, ps), stroke: 1.0pt + c.red)
  circle(Q(0.6034, ps), radius: 0.06, fill: c.red, stroke: none)
  circle(Q(2.3488, ps), radius: 0.06, fill: c.red, stroke: none)
  content((Q(0.6034, ps).at(0) - 0.15, Q(0.6034, ps).at(1)), anchor: "east", lab(size: 8pt, fill: c.red)[液体])
  content((Q(2.3488, ps).at(0) + 0.05, Q(2.3488, ps).at(1) + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[気体])
  content(Q(0.8, 0.56), lab(size: 8pt)[A])
  content(Q(1.53, 0.74), anchor: "south", lab(size: 8pt)[B])
  content(Q(1.9, 0.5), anchor: "west", lab(size: 8pt)[AとBの面積が等しい])
})

// 図8.3：ジュール-トムソンの実験。断熱された管の中で、気体を栓に通して、圧力P₁ の側からP₂ の側へ押し出す。
#let fig83 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.1
  line((0, 0), (7.2, 0), stroke: 1.0pt + c.ink)
  line((0, h), (7.2, h), stroke: 1.0pt + c.ink)
  // 栓
  rect((3.4, 0), (3.85, h), fill: c.gray-l, stroke: 0.6pt + c.sub)
  for i in range(5) {
    let y = 0.12 + i * 0.22
    line((3.45, y), (3.8, y + 0.12), stroke: 0.4pt + c.sub)
  }
  // ピストン
  rect((0.7, 0.03), (0.95, h - 0.03), fill: c.blue-l, stroke: 0.8pt + c.blue)
  rect((6.1, 0.03), (6.35, h - 0.03), fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((0.05, h / 2), (0.65, h / 2), stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  line((6.4, h / 2), (7.0, h / 2), stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  content((2.15, h / 2), lab(size: 8pt)[$P_1$, $T_1$])
  content((4.95, h / 2), lab(size: 8pt)[$P_2$, $T_2$])
  content((3.62, -0.1), anchor: "north", lab(size: 8pt)[栓（綿や素焼きの板）])
  content((2.15, h + 0.08), anchor: "south", lab(size: 8pt)[体積$V_1$を押しこむ])
  content((4.95, h + 0.08), anchor: "south", lab(size: 8pt)[体積$V_2$が出る])
})

#opener(no: 8, title: [ファン・デル・ワールス気体], subtitle: [1つの状態方程式から、液体と気体の相転移と臨界点を導く])

#goals(time: [80〜100分],
  [#strong[ファン・デル・ワールスの状態方程式]の2つの定数の役割を説明し、臨界点を求められる],
  [不安定な部分を、#strong[等面積則]で決まる液体と気体の共存に置き換えられる],
  [#strong[ジュール-トムソン効果]を、エンタルピーが一定の膨張として導き、気体が冷えるか温まるかを判定できる],
)

#prereq[第32巻第3節の第一法則と第2〜6節（$F$・$H$・$G$、マクスウェルの関係式、ヤコビアン、安定性、相平衡と相図）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節の#study-ref("read-10")[解説例「引き合う気体のモデルの不安定な部分」]と確認問題5.3では、引き合う気体のモデル$P = n R T slash V - a n^2 slash V^2$が、温度が低く体積が小さいところで不安定になり、圧力が負にもなることを見ました。

実際には、十分に低い温度で気体を圧縮すると、やがて液体が現れます。液体と気体を1つの状態方程式で表せるでしょうか。

この節では、ファン・デル・ワールスが1873年に提案した状態方程式を調べ、第6節で見た相転移と臨界点が、その式から出てくることを確かめます。

最後に、気体を栓に通して圧力を下げると、どんな条件で冷えるのかを調べます。

#recall(src: [第32巻第3節の第一法則と第2〜6節])[
  - 断熱過程の第一法則は$Delta U=W$です。外から気体にした仕事を正とします。
  - 自由エネルギー（第2節）：$G = F + P V$です。1~molあたりのヘルムホルツの自由エネルギー$f = F slash n$を使うと、$mu = f + P v$で、$(partial f slash partial v)_T = -P$です。エンタルピー$H = U + P V$の全微分は、物質量一定で$dif H = T dif S + V dif P$です。
  - マクスウェルの関係式（第3節）：$(partial S slash partial P)_T = -(partial V slash partial T)_P$です。
  - ヤコビアン（第4節）：偏微分はヤコビアンで$(partial u slash partial x)_y = partial(u, y) slash partial(x, y)$と書け、変数$(s, t)$をはさむ連鎖の規則
    $ (partial(u, v)) / (partial(x, y)) = (partial(u, v)) / (partial(s, t)) (partial(s, t)) / (partial(x, y)) $
    が成り立ちます（$(u, v)$を$(x, y)$にとると、逆数の規則も出ます）。
  - 応答係数（第4節）：体膨張率と定圧熱容量は、それぞれ
    $ alpha = 1 / V ((partial V) / (partial T))_P, quad C_P = ((partial H) / (partial T))_P $
    です。
  - 安定性（第5節）：安定な状態では$(partial P slash partial V)_T < 0$（押すと縮む）です。
  - 相平衡（第6節）：液体と気体が共存するのは、温度と圧力が等しく、化学ポテンシャルが等しいときです。共存曲線は臨界点で終わります。
]

#part[ファン・デル・ワールスの状態方程式]

#step(1, [2つの補正を入れる])[
  第5節のモデルには、気体を押し縮めると、圧力がいくらでも下がる欠点がありました。実際の物質には、それ以上は押し縮められない体積があります。

  そこで、1~molあたり$b$の体積を、その押し縮められない分として、理想気体の項の$V$を$V - n b$に置き換えます。

  こうすると、$V$が$n b$に近づくと、圧力が急に大きくなります。引き合う効果の項$-a n^2 slash V^2$は、そのまま残します。
]

#definition(title: [定義　ファン・デル・ワールスの状態方程式])[
  正の定数$a$、$b$を使った状態方程式
  $ P = (n R T) / (V - n b) - (a n^2) / V^2 $
  を、#strong[ファン・デル・ワールスの状態方程式]（van der Waals equation of state）と呼びます。

  モル体積$v = V slash n$で書くと、$P = R T slash (v - b) - a slash v^2$です。$a$と$b$は物質ごとの定数で、この巻では、実験に合うように決める量として扱います。
]

#step(2, [臨界点を求める])[
  温度を決めて、$P$を$v$の関数として描いたものが等温線です（図8.1）。温度が高いと、$v$を大きくすると$P$はいつも下がります。

  温度が低いと、等温線は波打ち、$(partial P slash partial v)_T > 0$の部分ができます。第5節の安定性の条件から、この部分は不安定です。

  2つの場合の境目の温度では、それより低い温度で現れる山と谷が1点に縮み、等温線の傾きが0になる点と、曲がり方が変わる点が重なります。その点では
  $ ((partial P) / (partial v))_T = -(R T) / (v - b)^2 + (2 a) / v^3 = 0, quad ((partial^2 P) / (partial v^2))_T = (2 R T) / (v - b)^3 - (6 a) / v^4 = 0 $
  です。1つ目から$R T = 2 a (v - b)^2 slash v^3$、2つ目から$R T = 3 a (v - b)^3 slash v^4$です。等しいとおいて$a (v - b)^2 slash v^3$で割ると、$2 = 3 (v - b) slash v$なので、$v = 3 b$です。

  これを1つ目に入れると$R T = 2 a (2 b)^2 slash (27 b^3) = 8 a slash (27 b)$で、状態方程式に入れると$P = (8 a slash (27 b)) slash (2 b) - a slash (9 b^2) = a slash (27 b^2)$です。
]

#theorem(title: [ファン・デル・ワールス気体の臨界点])[
  ファン・デル・ワールスの状態方程式の臨界点は
  $ v_"c" = 3 b, quad T_"c" = (8 a) / (27 R b), quad P_"c" = a / (27 b^2) $
  です。$T > T_"c"$の等温線は単調に下がり、$T < T_"c"$の等温線には、不安定な部分があります。
]

#zu("8.1", fig81, [ファン・デル・ワールスの状態方程式の等温線（臨界点の値で割って描いた）。$T = 0.9 T_"c"$の破線の部分は$(partial P slash partial v)_T > 0$で、不安定。])

#readeq[
  - #strong[臨界点で割る]：$P slash P_"c"$、$v slash v_"c"$、$T slash T_"c"$で書き直すと、状態方程式は$a$も$b$も含まない形になります（確認問題8.1）。臨界点で割った量で比べると、どの物質も同じ等温線になる、という予言です。
  - #strong[確かめ]：$a = b = 0$とおくと、理想気体の$P = R T slash v$に戻ります。
  - #strong[$a$と$b$の決め方]：データ集の$a$、$b$は、通常、実際の$T_"c"$と$P_"c"$に合うように決めます。そのため、$T_"c"$と$P_"c"$は合いますが、$v_"c"$などのほかの量はずれます。
]

#example("read-14",split:false,title: [窒素の臨界点])[
  窒素の定数は$a = 0.137$~Pa·m⁶/mol²、$b = 3.87 times 10^(-5)$~m³/molです。臨界点の温度と圧力は
  $ T_"c" = (8 times 0.137) / (27 times 8.314 times 3.87 times 10^(-5)) "K" approx 126 "K" $
  $ P_"c" = 0.137 / (27 times (3.87 times 10^(-5))^2) "Pa" approx 3.39 times 10^6 "Pa" $
  で、実際の値126~K、$3.39 times 10^6$~Paに合います。上の「式を読む」のとおり、$a$と$b$をこの2つに合わせて決めたからです。

  一方、$v_"c" = 3 b approx 1.16 times 10^(-4)$~m³/molは、実際の値$8.9 times 10^(-5)$~m³/molより3割ほど大きくなります。この式は、液体と気体の相転移をよくとらえますが、細かい数までは合いません。
]

#part[等面積則]

#step(3, [共存する圧力を決める])[
  $T < T_"c"$で、モル体積が等温線の不安定な部分にあると、物質は1つの相のままではいられず、液体と気体に分かれます。

  共存する圧力を$P^*$、液体と気体のモル体積を$v_"液"$、$v_"気"$とします。第6節の相平衡の条件は、どちらも等温線の上にあって$P(v_"液") = P(v_"気") = P^*$であることと、$mu_"液" = mu_"気"$です。

  $mu = f + P v$なので、2つ目の条件は$f(v_"気") - f(v_"液") = -P^* (v_"気" - v_"液")$です。左辺は、$(partial f slash partial v)_T = -P$を等温線にそって積分して、$-integral_(v_"液")^(v_"気") P dif v$です。2つを等しいとおくと
  $ integral_(v_"液")^(v_"気") (P - P^*) dif v = 0 $
  です。等温線と横線$P = P^*$にはさまれた部分のうち、横線より下の面積と上の面積が等しくなります（図8.2）。
]

#theorem(title: [等面積則])[
  $T < T_"c"$で液体と気体が共存する圧力$P^*$は、等温線と横線$P = P^*$にはさまれた2#sym.wj;つの部分の面積が等しくなるように決まります。

  これを、#strong[等面積則]（equal area rule）、またはマクスウェルの規則と呼びます。

  実際の等温線は、$v_"液"$から$v_"気"$まで、この横線になります。
]

#zu("8.2", fig82, [$T = 0.9 T_"c"$の等温線と、等面積則で決まる横線（$P^* approx 0.647 P_"c"$）。横線の上では、液体と気体が共存する。])

#readeq[
  - #strong[横線の上]：第6節の確認問題6.3のように、全体の体積で液体と気体の割合が決まり、圧力は$P^*$のまま変わりません。
  - #strong[共存曲線へ]：温度ごとに$P^*$を求めると、相図の液体と気体の共存曲線（蒸気圧の曲線）が得られます。$T$を$T_"c"$に近づけると、$v_"液"$と$v_"気"$が近づき、臨界点で一致します。共存曲線が臨界点で終わるのは、このためです。
  - #strong[横線と曲線の間]：横線の端から山や谷までの部分は、$(partial P slash partial v)_T < 0$で安定性の条件を満たしますが、同じ温度と圧力では、もう一方の相のほうが$mu$が低くなります。沸点をこえても沸騰しない「過熱」の水などが、これに当たります。
]

#part[ジュール-トムソン効果]

#step(4, [栓を通す膨張では、エンタルピーが一定])[
  断熱された管の中に、綿などで作った栓を置き、気体を圧力$P_1$の側から$P_2$の側（$P_2 < P_1$）へ、ゆっくり押し出します（図8.3）。

  ある量の気体が全部栓を通る間に、左のピストンは気体に$P_1 V_1$の仕事をし、右では、気体が外に$P_2 V_2$の仕事をします。熱の出入りはないので、第一法則から
  $ U_2 - U_1 = P_1 V_1 - P_2 V_2, quad "つまり" quad U_1 + P_1 V_1 = U_2 + P_2 V_2 $
  です。栓を通る前と後で、エンタルピー$H = U + P V$が等しくなります。
]

#definition(title: [定義　ジュール-トムソン効果])[
  断熱した管で気体を栓に通すと、エンタルピーを保ったまま圧力が下がります。このときの温度変化は、気体の種類と入口の状態によって異なり、0の場合もあります。

  これを、#strong[ジュール-トムソン効果]（Joule-Thomson effect）と呼びます。
]

#zu("8.3", fig83, [ジュール-トムソンの実験。断熱された管の中で、気体を栓に通して押し出す。通る前と後で、エンタルピーが等しい。])

#step(5, [温度の変わり方を求める])[
  エンタルピーを一定に保つとき、圧力に対する温度の変化率は$(partial T slash partial P)_H$です。分子と分母をそれぞれ$(T,P)$に関するヤコビアンで表すと
  $ ((partial T) / (partial P))_H = (partial(T, H)) / (partial(P, H)) = (partial(T, H) slash partial(T, P)) / (partial(P, H) slash partial(T, P)) = ((partial H slash partial P)_T) / (-C_P) $
  です。分子は、行列式に$(partial T slash partial T)_P = 1$、$(partial T slash partial P)_T = 0$を入れて$(partial H slash partial P)_T$、分母は、行列式
  $ (partial(P, H)) / (partial(T, P)) = ((partial P) / (partial T))_P ((partial H) / (partial P))_T - ((partial P) / (partial P))_T ((partial H) / (partial T))_P = 0 - C_P $
  から来ます。また、$dif H = T dif S + V dif P$とマクスウェルの関係式から
  $ ((partial H) / (partial P))_T = T ((partial S) / (partial P))_T + V = -T ((partial V) / (partial T))_P + V $
  なので
  $ ((partial T) / (partial P))_H = (T (partial V slash partial T)_P - V) / C_P = (V (T alpha - 1)) / C_P $
  です。
]

#readeq[
  - #strong[理想気体]：$alpha = 1 slash T$なので$T alpha - 1 = 0$で、温度は変わりません。温度が変わるのは、実在の気体だけです。
  - #strong[符号]：膨張（$dif P < 0$）で、$(partial T slash partial P)_H > 0$なら冷え、$< 0$なら温まります。
  - #strong[単位]：$V slash C_P$はm³/(J/K)、つまりK/Paで、左辺と同じです。
]

#block(breakable:false)[
#step(6, [ファン・デル・ワールス気体では])[
  希薄なファン・デル・ワールス気体では、確認問題8.3で示すように、1~molあたりの定圧熱容量を$c_P$として
  $ ((partial T) / (partial P))_H approx 1 / c_P ((2 a) / (R T) - b) $
  です。引き合う効果（$a$）は冷やす向きに、押し縮められない体積（$b$）は温める向きにはたらきます。

  温度が#strong[逆転温度]（inversion temperature）$T_"inv" = 2 a slash (R b)$より低いと冷え、高いと温まります。

  臨界温度と比べると、$T_"inv" = (27 slash 4) T_"c"$です。
]
]

#stuck[
  #qa(
    [ステップ3では、不安定な部分を通って$f$を積分しています。実際には現れない状態を通ってよいのですか。],
    [使っているのは、ファン・デル・ワールスの式から作った関数$f(T, v)$の、2つの端での値の差だけです。$f$は$T$と$v$の関数なので、臨界点より高い温度を回る道（どこも実際に現れる状態）で差を計算しても、同じ値になります。],
  )
  #qa(
    [ステップ4で、内部エネルギーではなく、エンタルピーが一定になるのはなぜですか。],
    [気体は、押しこまれるときに仕事$P_1 V_1$を受け取り、出ていくときに仕事$P_2 V_2$をします。この2つが等しくないので、$U$は変わります。押しこみと押し出しの仕事まで含めて数えた量が、$H = U + P V$です。],
  )
]

#misread[
  「気体は、膨張させればいつも冷える」は誤りです。希薄な気体の近似では、逆転温度より低いときに冷えます。

  ヘリウムや水素は、室温が逆転温度より高いので、室温で栓を通すとわずかに温まります。液体にするには、まず別の方法で逆転温度より下まで冷やします。
]

#summary[$T < T_"c"$の不安定な部分は、等面積則で決まる液体と気体の共存に置き換わります。\ 栓を通す膨張では$H$が一定で、$(partial T slash partial P)_H = V (T alpha - 1) slash C_P$です。]

#exercise("E8-0", [栓の前後の温度差],kind:[例題])[
気体が断熱した栓を通り、エンタルピーを保ったまま圧力が0.50~MPa下がります。入口で$T=300$~K、$v=2.0$~L/mol、$alpha=0.0035 space "K"^(-1)$、$c_P=25$~#box[J/(mol·K)]です。

入口での微分係数を使って出口と入口の温度差を見積もってください。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$tilde(P) = P slash P_"c"$、$tilde(v) = v slash v_"c"$、$tilde(T) = T slash T_"c"$を使うと、ファン・デル・ワールスの状態方程式が$tilde(P) = 8 tilde(T) slash (3 tilde(v) - 1) - 3 slash tilde(v)^2$となることを示しなさい。],
    [(2)　二酸化炭素の臨界点$T_"c" = 304$~K、$P_"c" = 7.38 times 10^6$~Paに合う$a$と$b$を求めなさい。],
    [(3)　$P_"c" v_"c" slash (R T_"c")$を求め、実際の物質の値（0.23〜0.31ほど）と比べなさい。],
  )
]

#exercise("s8.2", [8.2])[
  臨界点の近くで、$pi = P slash P_"c" - 1$、$tau = T slash T_"c" - 1$、$omega = v slash v_"c" - 1$とおくと、等温線は
  $ pi = 4 tau - 6 tau omega - 3 / 2 omega^3 $
  と近似できます（$pi$は円周率ではありません）。$tau < 0$として答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　不安定になる$omega$の範囲を求めなさい。],
    [(2)　$pi - 4 tau$が$omega$の奇関数であることを使って、等面積則から共存する$pi^*$と、液体と気体の$omega$を求めなさい。],
    [(3)　$v_"気" - v_"液"$が、$sqrt(T_"c" - T)$に比例して0に近づくことを示しなさい。],
  )
]

#exercise("s8.3", [8.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　希薄なファン・デル・ワールス気体では、$a$と$b$の1次までで$v approx R T slash P + b - a slash (R T)$です。これを使って、$(partial T slash partial P)_H approx (2 a slash (R T) - b) slash c_P$を導きなさい。],
    [(2)　300~Kの窒素を栓に通して、圧力を$1.0 times 10^6$~Pa下げると、温度はおよそどれだけ変わりますか。$a=0.137$~Pa·m⁶/mol²、$b=3.87 times 10^(-5)$~m³/mol、$c_P = 29.1$~#box[J/#sym.wj;(mol·K)]とします。],
    [(3)　ヘリウム（$a = 3.46 times 10^(-3)$~Pa·m⁶/mol²、$b = 2.38 times 10^(-5)$~m³/mol）の逆転温度を求め、300~Kで栓に通すと冷えるか温まるかを答えなさい。],
  )
]

#pagebreak(weak:true)
#deepdive[
  $a$と$b$の分子による意味は第37巻第1節「実在気体」で、確認問題8.2の指数$1 slash 2$が実際の物質では約0.33になることは第37巻第9節「臨界指数」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2つの定数の役割を説明し、臨界点を求められる], [ステップ1・2、#study-ref("read-14")[解説例「窒素の臨界点」]、確認問題8.1]),
  ([不安定な部分を、等面積則で2相共存に置き換えられる], [第5節ステップ4、本節ステップ3、図8.2、確認問題8.2]),
  ([ジュール-トムソン効果で冷えるか温まるかを判定できる], [ステップ4〜6、確認問題8.3]),
)
]
