#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：(a) 非相対論：E = A/R² − B/R（A = 1、B = 2 の模式図、最小は R₀ = 2A/B = 1）。(b) 相対論的な極限：E = (C − B)/R（C − B = ±0.6）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 0.72
  let ymax = 2.6
  for (ox, title) in ((0, [(a)　電子が非相対論的]), (6.0, [(b)　電子が相対論的])) {
    line((ox, 0), (ox + 4.45 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -ymax * sy), (ox, ymax * sy + 0.25), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 4.5 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$R$])
    content((ox + 0.1, ymax * sy + 0.25), anchor: "west", lab(size: 8pt, fill: c.sub)[$E$])
    content((ox, ymax * sy + 0.75), anchor: "west", lab(size: 8pt)[#title])
  }
  let curve(f, r0, r1, ox: 0) = range(0, 121).map(i => { let r = r0 + i * (r1 - r0) / 120; (ox + r * sx, f(r) * sy) })
  line(..curve(r => 1 / (r * r), 0.63, 4.2), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  line(..curve(r => -2 / r, 0.78, 4.2), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  line(..curve(r => 1 / (r * r) - 2 / r, 0.37, 4.2), stroke: 1.3pt + c.blue)
  line((1 * sx, 0), (1 * sx, -1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((1 * sx, 0.08), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$R_0$])
  content((1.25 * sx, 1.6 * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[電子$prop 1 slash R^2$])
  content((2.2 * sx, -1.6 * sy), anchor: "west", lab(size: 7.5pt, fill: c.green)[重力$prop -1 slash R$])
  content((1.55 * sx, -0.5 * sy), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[合計])
  let ox = 6.0
  line(..curve(r => 0.6 / r, 0.24, 4.2, ox: ox), stroke: 1.3pt + c.blue)
  line(..curve(r => -0.6 / r, 0.24, 4.2, ox: ox), stroke: 1.3pt + c.red)
  content((ox + 1.0 * sx, 0.75 * sy), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[$C > B$：広がる])
  content((ox + 1.0 * sx, -0.75 * sy), anchor: "north-west", lab(size: 7.5pt, fill: c.red)[$C < B$：つぶれる])
})

// 図6.2：質量と半径の関係（一様な密度の見積もり、電子1つあたり 2 m_u）。破線は非相対論の R ∝ M^{−1/3}、青は相対論的なエネルギーを入れて E(R) を最小にした半径。
// 橙の点はシリウスB（質量 1.018 M_⊙：Bond ほか 2017、半径 0.008098 R_⊙ ≈ 5630 km：同論文が引く値）。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rrel = ((0.1500, 13.3485), (0.2000, 12.0030), (0.2500, 11.0154), (0.3000, 10.2367), (0.3500, 9.5931), (0.4000, 9.0427), (0.4500, 8.5599), (0.5000, 8.1280), (0.5500, 7.7354), (0.6000, 7.3737), (0.6500, 7.0368), (0.7000, 6.7199), (0.7500, 6.4194), (0.8000, 6.1323), (0.8500, 5.8561), (0.9000, 5.5889), (0.9500, 5.3288), (1.0000, 5.0743), (1.0500, 4.8240), (1.1000, 4.5765), (1.1500, 4.3305), (1.2000, 4.0848), (1.2500, 3.8379), (1.3000, 3.5883), (1.3500, 3.3343), (1.4000, 3.0735), (1.4500, 2.8034), (1.5000, 2.5198), (1.5500, 2.2169), (1.6000, 1.8849), (1.6500, 1.5043), (1.7000, 1.0237), (1.7200, 0.7646), (1.7300, 0.5986), (1.7400, 0.3690), (1.7450, 0.1640), (1.7462, 0.0000))
  let rnr = ((0.1500, 13.6393), (0.2000, 12.3921), (0.2500, 11.5038), (0.3000, 10.8255), (0.3500, 10.2833), (0.4000, 9.8356), (0.4500, 9.4570), (0.5000, 9.1306), (0.5500, 8.8451), (0.6000, 8.5922), (0.6500, 8.3660), (0.7000, 8.1619), (0.7500, 7.9763), (0.8000, 7.8065), (0.8500, 7.6504), (0.9000, 7.5060), (0.9500, 7.3719), (1.0000, 7.2470), (1.0500, 7.1300), (1.1000, 7.0203), (1.1500, 6.9171), (1.2000, 6.8196), (1.2500, 6.7275), (1.3000, 6.6401), (1.3500, 6.5571), (1.4000, 6.4781), (1.4500, 6.4027), (1.5000, 6.3308), (1.5500, 6.2620), (1.6000, 6.1961), (1.6500, 6.1328), (1.7000, 6.0721), (1.7500, 6.0137), (1.8000, 5.9575), (1.8500, 5.9033))
  let sx = 3.3
  let sy = 0.25
  let P(x, y) = (x * sx, y * sy)
  line(..rnr.map(((a, b)) => P(a, b)), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..rrel.map(((a, b)) => P(a, b)), stroke: 1.3pt + c.blue)
  line(P(1.746, 0), P(1.746, 14.5), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  circle(P(1.018, 5.634), radius: 0.07, fill: c.orange, stroke: none)
  line(P(0, 0), P(2.0, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 16.2), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(2.02, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$M slash M_dot.o$])
  content((0.1, 16.2 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$R$（1000 km）])
  for (x, t) in ((0.5, "0.5"), (1, "1"), (1.5, "1.5")) {
    line(P(x, 0), (x * sx, -0.08), stroke: 0.5pt + c.sub)
    content((x * sx, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  for (y, t) in ((5, "5"), (10, "10"), (15, "15")) {
    line(P(0, y), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  line(P(0.65, 13.6), P(0.8, 13.6), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content(P(0.83, 13.6), anchor: "west", lab(size: 7.5pt, fill: c.sub)[非相対論$R_0 prop M^(-1 slash 3)$])
  line(P(0.65, 12.0), P(0.8, 12.0), stroke: 1.3pt + c.blue)
  content(P(0.83, 12.0), anchor: "west", lab(size: 7.5pt, fill: c.blue)[相対論を入れた見積もり])
  circle(P(0.725, 10.4), radius: 0.07, fill: c.orange, stroke: none)
  content(P(0.83, 10.4), anchor: "west", lab(size: 7.5pt, fill: c.orange)[シリウスB（観測）])
  content(P(1.72, 14.6), anchor: "south", lab(size: 7.5pt, fill: c.red)[上限$approx 1.75 M_dot.o$])
})

#opener(no: 6, title: [縮退圧と白色矮星], subtitle: [温度によらない圧力が、星を支える])

#goals(time: [80〜100分],
  [縮退フェルミ気体の圧力（#strong[縮退圧]）を、エネルギーの体積による微分から導ける],
  [縮退圧のエネルギーと重力のエネルギーをくらべて、白色矮星の半径を見積もれる],
  [電子が相対論的になると星を支えきれなくなることを示し、#strong[チャンドラセカール限界]を見積もれる],
)

#prereq[#box[第4節]（フェルミエネルギー、温度0のエネルギー）、#box[第32巻]#box[第10節]（熱力学の基本関係式）、#box[第6巻]#box[第1・2節]（球殻の定理、重力ポテンシャルエネルギー）、#box[第30巻]#box[第3節]（エネルギー運動量関係）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

太陽のような星は、高温のガスの圧力で、自分の重力を支えています。核融合の燃料を使い果たすと、星の中心部は縮んでいきます。

ところが夜空には、太陽ほどの質量が地球ほどの大きさにつまった星（白色矮星）が見つかっています。

光を出して冷えていくのに、何が重力を支えているのでしょうか。答えは、電子の排他原理による圧力です。

この節では、その圧力を求め、支えられる星の質量に上限があることを示します。

#recall(src: [#box[第4節]、#box[第32巻]#box[第10節]、#box[第6巻]#box[第1・2節]、#box[第30巻]#box[第3節]])[
  - #box[第4節]：温度0のフェルミ粒子のエネルギーは$E_0 = (3 slash 5) N epsilon_"F"$で、電子では$epsilon_"F" = (ℏ^2 slash (2 m)) (3 pi^2 n)^(2 slash 3)$です。運動量$p = ℏ k$で見ると、半径$p_"F" = ℏ k_"F"$（フェルミ運動量）の球の中が埋まっています。
  - 熱力学の基本関係式（#box[第32巻]#box[第10節]）：$dif U = T dif S - P dif V$から、エントロピーを変えないときの圧力は$P = -(partial U slash partial V)_S$です。
  - 万有引力（#box[第6巻]#box[第1・2節]）：密度が中心からの距離だけで決まる球の外では、球の質量$M$が中心に集まっているとみなせます（球殻の定理）。距離$r$にある質量$m$の重力ポテンシャルエネルギーは$-G M m slash r$です。
  - エネルギー運動量関係（#box[第30巻]#box[第3節]）：$E^2 = (p c)^2 + (m c^2)^2$です。$p >> m c$では$E approx p c$です。
]

#part[縮退圧]

#step(1, [体積で微分して圧力を出す])[
  温度0の気体は、ゆっくり押し縮めても、いつもいちばん低いエネルギーの状態にいて、エントロピーは0のままです。

  そのため、圧力は$P = -partial E_0 slash partial V$（$N$は一定）です。$epsilon_"F" prop n^(2 slash 3) = (N slash V)^(2 slash 3)$なので$E_0 prop V^(-2 slash 3)$で、#h(1.2pt)$partial E_0 slash partial V = -(2 slash 3) E_0 slash V$です。したがって
  $ P = 2 / 3 E_0 / V = 2 / 5 n epsilon_"F" $
  です。
]

#definition(title: [定義　縮退圧])[
  温度0のフェルミ粒子の気体がおよぼす圧力を、#strong[縮退圧]（degeneracy pressure）と呼びます。電子（$g_s = 2$）では
  $ P = 2 / 5 n epsilon_"F" = (3 pi^2)^(2 slash 3) / 5 ℏ^2 / m n^(5 slash 3) $
  です。
]

#readeq[
  - #strong[意味]：温度によらず、数密度$n$だけで決まります。押し縮めると、$n^(5 slash 3)$で強くなります。
  - #strong[単位]：$n epsilon_"F"$は$"m"^(-3) times "J" = "N"slash"m"^2$で、圧力です。
  - #strong[確かめ]：$P = (2 slash 3) E_0 slash V$は、単原子分子の理想気体の$P V = N k_"B" T = (2 slash 3) E$と同じ形です。エントロピーを変えずに縮めたとき$E prop V^(-2 slash 3)$になるのは、非相対論的な粒子の気体に共通の性質です。
]

#example("read-6",split:false,title: [金属の電子の縮退圧])[
  銅の電子は$n = 8.47 times 10^28 space "m"^(-3)$、$epsilon_"F" = 1.13 times 10^(-18)$~J（#box[第4節]）なので
  $ P = 2 / 5 times 8.47 times 10^28 times 1.13 times 10^(-18) "Pa" approx 3.8 times 10^10 "Pa" $
  で、約38万気圧です。金属の中では、この圧力が、電子と原子核のあいだの引力とつり合っています。
]

#step(2, [相対論的な電子])[
  運動量$p_"F"$が$m c$に近づくと、エネルギー運動量関係を使う必要があります。$p_"F" >> m c$の極限では$epsilon approx p c$で、状態の数は$p^2$に比例するので、1~粒子あたりの平均は
  $ chevron.l p c chevron.r = (integral_0^(p_"F") p c dot p^2 dif p) / (integral_0^(p_"F") p^2 dif p) = 3 / 4 p_"F" c $
  です。$E_0 = (3 slash 4) N ℏ c k_"F" prop V^(-1 slash 3)$なので、$P = (1 slash 3) E_0 slash V = (1 slash 4) (3 pi^2)^(1 slash 3) ℏ c n^(4 slash 3)$です。押し縮めたときの強まり方が、$n^(5 slash 3)$から$n^(4 slash 3)$に弱まります。
]

#part[白色矮星]

#step(3, [一様な球の重力のエネルギー])[
  質量$M$、半径$R$で、密度が一様な球を考えます。この球を、無限遠から物質を少しずつ運んで積み上げて作ります。

  半径$r$まで積んだ球の質量は$m(r) = M r^3 slash R^3$です。その上に厚さ$dif r$、質量$dif m = 3 M r^2 dif r slash R^3$の球殻を無限遠から運ぶと、球殻の定理から、ポテンシャルエネルギーは$-G m(r) dif m slash r$変わります。全部足すと
  $ U = -integral_0^R (G M r^3) / R^3 (3 M r^2) / (R^3 r) dif r = -(3 G M^2) / R^6 integral_0^R r^4 dif r = -3 / 5 (G M^2) / R $
  です。
]

#step(4, [電子が非相対論的なときの半径])[
  白色矮星は、炭素や酸素の原子核と電子でできています。どちらの原子核も、核子2~つあたりに陽子が1~つなので、電子の数は$N_e = M slash (2 m_u)$です（$m_u$は原子質量単位）。

  星の質量の大半は原子核に由来し、圧力の大半は電子の縮退圧です。密度を一様とすると、$n_e = N_e slash ((4 slash 3) pi R^3)$なので、$3 pi^2 n_e = 9 pi N_e slash (4 R^3)$です。電子のエネルギーは
  $ E_e = 3 / 5 N_e ℏ^2 / (2 m_e) ((9 pi N_e) / 4)^(2 slash 3) 1 / R^2 = A / R^2 $
  で、全体は$E(R) = A slash R^2 - B slash R$（$B = (3 slash 5) G M^2$）です。$upright(d) E slash upright(d) R = -2 A slash R^3 + B slash R^2 = 0$から、エネルギーがいちばん低くなる半径は（図6.1(a)）
  $ R_0 = (2 A) / B = ((9 pi) / 4)^(2 slash 3) ℏ^2 / (m_e G) N_e^(5 slash 3) / M^2 prop M^(-1 slash 3) $
  です。
]

#zu("6.1", fig61, [白色矮星のエネルギーと半径（模式図）。(a)電子が非相対論的なら、電子のエネルギー（橙）と重力のエネルギー（緑）の和（青）が$R_0$で最小になる。(b)電子が相対論的なら、どちらも$1 slash R$に比例し、係数の大小で、広がるか、つぶれ続けるかが決まる。])

#example("read-7",split:false,title: [太陽の質量の白色矮星])[
  太陽の質量$M_dot.o = 1.99 times 10^30$~kg、$m_u = 1.66 times 10^(-27)$~kgとすると、$N_e approx 5.99 times 10^56$で、
  $ R_0 = (3.68 times (1.055 times 10^(-34))^2 times (5.99 times 10^56)^(5 slash 3)) / (9.11 times 10^(-31) times 6.67 times 10^(-11) times (1.99 times 10^30)^2) "m" approx 7.3 times 10^6 "m" $
  です。地球の半径（$6.4 times 10^6$~m）ほどで、平均の密度は$1.2 times 10^9$~#box[kg/m³]です。この星では、$p_"F" approx 0.86 m_e c$で、電子はもう相対論的になりかけています。

  シリウスB（質量$1.02 M_dot.o$）は、半径が約5600~kmと測られています。
]

#step(5, [電子が相対論的になると])[
  さらに重い星では、電子が相対論的になります。$p_"F" >> m_e c$の極限では、ステップ2から
  $ E_e = 3 / 4 N_e ℏ c ((9 pi N_e) / 4)^(1 slash 3) 1 / R = C / R $
  で、全体は$E = (C - B) slash R$です。$C > B$なら、半径が増すとエネルギーが下がるので星は広がり、電子が非相対論的になったところで止まります。

  $C < B$なら、半径を小さくするほどエネルギーが下がり、星はつぶれ続けます（図6.1(b)）。$C prop M^(4 slash 3)$、$B prop M^2$なので、重い星ほど重力が勝ちます。$C = B$から、支えられる質量の上限は
  $ M_"Ch" = (5 / 4 ((9 pi) / 4)^(1 slash 3))^(3 slash 2) ((ℏ c) / G)^(3 slash 2) 1 / (2 m_u)^2 approx 1.75 M_dot.o $
  です。
]

#definition(title: [定義　チャンドラセカール限界])[
  電子の縮退圧で支えられる星の質量には、上限があります。これを#strong[チャンドラセカール限界]（Chandrasekhar limit）と呼びます。

  $M_"Ch" tilde (ℏ c slash G)^(3 slash 2) slash (2 m_u)^2$の程度で、星の中の密度の変化まで入れて正確に計算すると、約$1.4 M_dot.o$です。
]

#readeq[
  - #strong[意味]：量子力学の$ℏ$、相対論の$c$、重力の$G$がそろって初めて決まる質量です。電子の質量$m_e$は入りません。
  - #strong[単位]：$ℏ c slash G$は$"J" dot "m" slash ("N" dot "m"^2 slash "kg"^2) = "kg"^2$なので、$(ℏ c slash G)^(3 slash 2) slash m_u^2$はkgです。
  - #strong[確かめ]：ステップ4の$R_0 prop M^(-1 slash 3)$を、密度を一様としたまま相対論的なエネルギーで最小にすると、$M_"Ch"$で半径が0になります（図6.2）。
]

#zu("6.2", fig62, [白色矮星の質量と半径（密度を一様とした見積もり）。破線は電子を非相対論的とした$R_0 prop M^(-1 slash 3)$、青は相対論的なエネルギーを入れて$E(R)$を最小にした半径で、約$1.75 M_dot.o$で0になる。橙の点はシリウスBの測定値。])

#stuck[
  #qa(
    [白色矮星の中は冷えきっていないのに、温度0の式を使ってよいのですか。],
    [太陽と同じ質量の白色矮星では、電子のフェルミ温度が約20~億Kになります（確認問題6.2(3)）。内部の温度（$10^7$~Kほど）はこれよりずっと低いので、電子はほぼ温度0の分布にいます。],
  )
  #qa(
    [質量のほとんどは原子核なのに、なぜ電子の圧力だけを考えるのですか。],
    [原子核は電子の2万倍ほど重いので縮退せず、1~つあたりのエネルギーは熱の$k_"B" T$（約1~keV）ほどです。縮退した電子は0.1~MeVほどもつので、非相対論の式$P=(2 slash 3) E slash V$で圧力を見積もると、電子の分が原子核の分を上回ります。],
  )
]

#misread[
  「白色矮星は、重いほど大きい」は誤りです。$R_0 prop M^(-1 slash 3)$で、重いほど小さくなります。強い重力を支えるには、電子をより高い密度まで押し縮めて、縮退圧を高める必要があるからです。
]

#summary[縮退圧は$P = (2 slash 5) n epsilon_"F" prop n^(5 slash 3)$で、相対論的になると$n^(4 slash 3)$に弱まります。\ 白色矮星は重いほど小さく（$R prop M^(-1 slash 3)$）、質量の上限は約$1.4 M_dot.o$です。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  縮退圧の性質を調べます。$m_e=9.11 times 10^(-31)$~kg、$m_u=1.66 times 10^(-27)$~kg、$c=3.00 times 10^8$~#box[m/s]、$ℏ=1.055 times 10^(-34)$~#box[J·s]、$1 "eV"=1.60 times 10^(-19)$~Jとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　相対論的な極限で$E_0 prop V^(-1 slash 3)$を使って、$P = (1 slash 3) E_0 slash V$を導きなさい。],
    [(2)　非相対論の縮退圧で、体積弾性率$K = -V (partial P slash partial V)$が$(5 slash 3) P$に等しいことを示し、ナトリウム（$n = 2.65 times 10^28 space "m"^(-3)$、$epsilon_"F" = 3.24$~eV）について求めなさい。],
    [(3)　電子の$p_"F"$が$m_e c$になる数密度を求め、電子1~つあたり$2 m_u$の質量があるときの質量密度を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  白色矮星を見積もります（$M_dot.o = 1.99 times 10^30$~kg）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　一様な球を非相対論的な電子が支える模型で、$0.6 M_dot.o$の白色矮星の半径を、$1 M_dot.o$の$7.3 times 10^6$~mから求めなさい。],
    [(2)　$1 M_dot.o$、半径$7.3 times 10^6$~mの白色矮星の平均の密度を求め、水の密度$1.0 times 10^3 space "kg/m"^3$の何倍か答えなさい。],
    [(3)　この星の電子は$x = p_"F" slash (m_e c) approx 0.86$です。運動エネルギーで測ったフェルミエネルギー$(sqrt(1 + x^2) - 1) m_e c^2$と、フェルミ温度を求めなさい（$m_e c^2 = 0.511$~MeV、$k_"B"=8.62 times 10^(-5)$~#box[eV/K]）。],
  )
]

#exercise("s6.3", [6.3])[
  星を支えられる質量の上限を調べます（$ℏ c = 3.16 times 10^(-26)$~#box[J·m]、$G = 6.67 times 10^(-11)$~#box[N·m²/kg²]、$m_u = 1.66 times 10^(-27)$~kg、$M_dot.o = 1.99 times 10^30$~kg）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　一様な球の半径を$R$とし、重力のエネルギーを$-B slash R$、極相対論的な電子のエネルギーを$C slash R$とします。$B=3G M^2 slash 5$、$C=(3 slash 4) N_e ℏ c (9pi N_e slash 4)^(1 slash 3)$、$N_e=M slash (2m_u)$です。$C=B$から$M_"Ch"$の式を導き、$M_dot.o$の何倍か求めなさい。],
    [(2)　電子1~つあたりの質量が$m_u$の星（水素だけの星）なら、上限は何倍になるか答えなさい。],
    [(3)　同じ組成の星で$R prop M^(-1 slash 3)$と近似すると、電子の$x = p_"F" slash (m_e c)$が$M^(2 slash 3)$に比例することを示し、$1 M_dot.o$の$x approx 0.86$から、$x = 1$になる質量を求めなさい。],
  )
]

#deepdive[
  チャンドラセカールは1930~年、インドからイギリスへ向かう船の上で、電子が相対論的になると白色矮星の質量に上限が生じることに気づいたといわれています。

  この節では、密度を一様として、エネルギーをくらべる見積もりで上限を出しました。星の中の圧力と重力のつり合い（静水圧平衡）から上限を見直し、中心からの距離ごとに解いた結果（定義の約$1.4 M_dot.o$）を使う議論と、電子のかわりに中性子の縮退圧で支えられる星（中性子星）は、#box[第58巻]#box[第7節]「白色矮星と中性子星」で扱います。

  ステップ4の$m_e$と$2 m_u$を中性子の質量にかえると、$1.4 M_dot.o$で半径は10~kmほどになります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([縮退圧をエネルギーの微分から導ける], [ステップ1・2、定義（縮退圧）、式を読む（縮退圧）、#study-ref("read-6")[解説例「金属の電子の縮退圧」]、確認問題6.1]),
  ([白色矮星の半径を見積もれる], [ステップ3・4、図6.1(a)、#study-ref("read-7")[解説例「太陽の質量の白色矮星」]、手が止まりやすいところ、よくある誤解、確認問題6.2]),
  ([チャンドラセカール限界を見積もれる], [ステップ5、図6.1(b)・図6.2、定義（チャンドラセカール限界）、式を読む（チャンドラセカール限界）、確認問題6.3]),
)

#nextsec([第7節　ボース-アインシュタイン凝縮])[
  こんどはボース粒子の気体を冷やします。ある温度より下で、粒子がいちばん低い状態に大量に集まることを示します。
]
]
