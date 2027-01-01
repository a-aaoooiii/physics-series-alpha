#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：点電荷のポテンシャル。真空のクーロンのポテンシャル 1/x と、遮蔽されたポテンシャル e^(−x)/x
// （x = r/λ_D、縦軸は φ を Q/(4π ε0 λ_D) で割った値）。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 0.62
  xy-axes(x0: 0, x1: 4.1, y0: 0, y1: 5.0, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1, 2, 3, 4, 5), xl: [$r slash lambda_"D"$], yl: [$phi$（単位$Q slash (4 pi epsilon_0 lambda_"D")$）])
  fplot(x => 1 / x, 0.2, 4.1, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  fplot(x => calc.exp(-x) / x, 0.2, 4.1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  line((2.0 * sx, 3.9 * sy), (2.45 * sx, 3.9 * sy), stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  content((2.5 * sx, 3.9 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[真空（クーロン）$1 slash x$])
  line((2.0 * sx, 3.2 * sy), (2.45 * sx, 3.2 * sy), stroke: (paint: c.blue, thickness: 1.2pt))
  content((2.5 * sx, 3.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[プラズマの中$ee^(-x) slash x$])
})

// 図1.2：いろいろなプラズマの数の密度 n と温度 T（両対数）。破線はデバイの長さが一定の線、
// 赤の線は N_D = 1（log n = 12.28 + 3 log T）。その右下は N_D < 1。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.33
  let sy = 0.55
  let P(ln, lt) = ((ln - 4) * sx, (lt - 2) * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(4, 2), P(34.6, 2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(4, 2), P(4, 9.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in (5, 10, 15, 20, 25, 30) {
    line((P(k, 2).at(0), -0.06), (P(k, 2).at(0), 0.06), stroke: st)
    content((P(k, 2).at(0), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$10^#k$])
  }
  for k in (3, 5, 7, 9) {
    line((-0.06, P(4, k).at(1)), (0.06, P(4, k).at(1)), stroke: st)
    content((-0.1, P(4, k).at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$10^#k$])
  }
  content((P(34.6, 2).at(0) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$n slash"m"^(-3)$])
  content((0, P(4, 9.6).at(1) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$T slash"K"$])
  // デバイの長さが一定の線：log n = 3.68 + log T − 2 log λ_D
  for (lg, txt) in ((-3, [1 mm]), (-6, [1 μm]), (-9, [1 nm])) {
    let b = 3.68 - 2 * lg
    line(P(b + 2, 2), P(b + 9, 9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    content(P(b + 8.4, 9.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$lambda_"D" =$ #txt])
  }
  // N_D = 1
  line(P(18.28, 2), P(33.4, 7.04), stroke: (paint: c.red, thickness: 1pt))
  content(P(27.0, 4.2), anchor: "north-west", lab(size: 8pt, fill: c.red)[$N_"D" = 1$])
  // 点
  let pts = (
    (4.5, 3.9, [星間ガス], "west", (0.12, 0)),
    (12, 3, [電離層], "east", (-0.12, 0)),
    (14, 6, [太陽のコロナ], "east", (-0.12, 0)),
    (17, 4.37, [蛍光灯], "south", (0, 0.1)),
    (20, 8, [核融合], "north", (0, -0.14)),
    (31.78, 7.2, [太陽の中心], "south", (0.15, 0.1)),
  )
  for (ln, lt, txt, anc, off) in pts {
    let (x, y) = P(ln, lt)
    circle((x, y), radius: 0.07, fill: c.blue, stroke: none)
    content((x + off.at(0), y + off.at(1)), anchor: anc, lab(size: 8pt, fill: c.blue, txt))
  }
})

#opener(no: 1, title: [デバイ遮蔽], subtitle: [プラズマの中の電荷は、まわりに集まる電子の雲に隠される])

#goals(time: [70〜90分],
  [電子が静電ポテンシャルの中でボルツマン因子に従って分布することから、ポアソン方程式を1#sym.wj;次まで書き直し、電荷のまわりの#strong[デバイ遮蔽]されたポテンシャルを導ける],
  [デバイの長さと、デバイ球の中の粒子の数を求め、電離した気体が#strong[プラズマ]としてふるまう条件を説明できる],
  [プラズマの中で正と負の電荷がほぼつり合うこと（準中性）を、デバイの長さと結びつけて説明し、いろいろなプラズマのデバイの長さを見積もれる],
)

#prereq[#box[第17巻第7・9節]（静電ポテンシャル、ポアソン方程式）、#box[第36巻第1節]（カノニカル分布）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

気体を数千度より高い温度に熱すると、原子や分子から電子が離れ、電子と正のイオンが入りまじった気体になります。

これを電離と呼びます。太陽、雷、蛍光灯の中、地球の上空の電離層、核融合の実験装置の中は、どれもこのような気体です。

電子もイオンも、遠くまで届くクーロンの力をおよぼし合うので、1~つの粒子は、まわりのたくさんの粒子から同時に力を受けます。

ところが、この気体の中に電荷を1~つ置いても、その電場は遠くまでは届きません。まわりに電子が集まって、電荷を隠してしまうからです。

この節では、その隠される距離を、ポアソン方程式と統計力学から求め、電離した気体を「プラズマ」として扱える条件を調べます。

#recall(src: [#box[第17巻第7・9節]、#box[第36巻第1節]])[
  - 静電ポテンシャルとポアソン方程式（#box[第17巻第7・9節]）：原点の点電荷$Q$の静電ポテンシャルは$phi = Q slash (4 pi epsilon_0 r)$です。電荷密度$rho$のつくるポテンシャルは$nabla^2 phi = -rho slash epsilon_0$を満たし、$phi$が中心からの距離$r$だけで決まるときは
    $ nabla^2 phi = 1 / r^2 (dif) / (dif r) (r^2 (dif phi) / (dif r)) $
    です。電荷$q$の粒子がポテンシャル$phi$の中にもつエネルギーは$q phi$です。
  - カノニカル分布（#box[第36巻第1節]）：温度$T$の熱平衡では、エネルギー$E$の状態にいる確率は、ボルツマン因子$ee^(-E slash (k_"B" T))$に比例します。たとえば、重力の中の気体の数の密度は、高さ$z$とともに$ee^(-m g z slash (k_"B" T))$に比例して減ります。
]

#part[電荷を隠す電子の雲]

#step(1, [電離した気体に電荷を置く])[
  電子の数の密度が$n_0$、1価の正のイオンの数の密度も$n_0$で、全体として電気的に中性な、一様な電離した気体を考えます。

  電子の電荷は$-e$、イオンの電荷は$+e$です。この中の原点に、正の電荷$Q$を置きます。

  電子は$Q$に引き寄せられ、イオンは押しのけられます。ただし、イオンは電子の1836~倍以上重く、ゆっくりとしか動かないので、ここではイオンは一様なまま動かないとします（イオンも動く場合は確認問題1.1）。

  電子は温度$T$の熱平衡にあるとします。ポテンシャル$phi$のところの電子のエネルギーは$-e phi$なので、カノニカル分布から、電子の数の密度は
  $ n_e (bold(r)) = n_0 ee^(e phi(bold(r)) slash (k_"B" T)) $
  です。ボルツマン因子に比例するこの分布を、ボルツマン分布と呼びます。遠くでは$phi -> 0$で、$n_e -> n_0$に戻ります。

  $Q > 0$のまわりでは$phi > 0$なので、電子は集まります。
]

#step(2, [ポアソン方程式を1#sym.wj;次まで書く])[
  原点のほかでは、電荷密度はイオンと電子の分の$rho = e n_0 - e n_e$です。ポアソン方程式は
  $ nabla^2 phi = -e / epsilon_0 (n_0 - n_0 ee^(e phi slash (k_"B" T))) $
  です。電子の熱運動のエネルギーにくらべて、ポテンシャルエネルギーの大きさが小さい（#h(1.2pt)$abs(e phi) << k_"B" T$）ところでは、$ee^x approx 1 + x$を使って
  $ n_0 - n_0 ee^(e phi slash (k_"B" T)) approx -(n_0 e phi) / (k_"B" T) $
  と1#sym.wj;次まで書けます。これを入れると
  $ nabla^2 phi = (n_0 e^2) / (epsilon_0 k_"B" T) phi = phi / lambda_"D"^2, quad lambda_"D" = sqrt((epsilon_0 k_"B" T) / (n_0 e^2)) $
  です。$lambda_"D"$は長さの次元をもつ量で、デバイの長さと呼びます。
]

#step(3, [球対称な解])[
  ポテンシャルは原点からの距離$r$だけで決まります。球対称なラプラシアンは、$u = r phi$とおくと
  $ 1 / r^2 (dif) / (dif r) (r^2 (dif phi) / (dif r)) = (dif^2 phi) / (dif r^2) + 2 / r (dif phi) / (dif r) = 1 / r (dif^2 u) / (dif r^2) $
  と書けます（$u'$などは$r$での微分です。$u'' = r phi'' + 2 phi'$を$r$でわると、真ん中の式になります）。ステップ2の式は$u'' = u slash lambda_"D"^2$になり、解は$u = A ee^(-r slash lambda_"D") + B ee^(r slash lambda_"D")$です。

  遠くで$phi -> 0$なので$B = 0$です。原点のごく近くでは$Q$の電場がほかに勝つので、$phi$は$Q slash (4 pi epsilon_0 r)$に近づかなければならず、$A = Q slash (4 pi epsilon_0)$です。よって
  $ phi(r) = Q / (4 pi epsilon_0 r) ee^(-r slash lambda_"D") $
  です（図1.1）。
]

#zu("1.1", fig11, [点電荷$Q$のポテンシャル。破線は真空のクーロンのポテンシャル、実線はプラズマの中の遮蔽されたポテンシャル（凡例の$x$は$r slash lambda_"D"$）。$r$が$lambda_"D"$をこえると、急に小さくなる。])

#definition(title: [定義　デバイ遮蔽])[
  プラズマの中に置いた電荷のポテンシャルが、まわりにできる逆符号の電荷の雲のために
  $ phi(r) = Q / (4 pi epsilon_0 r) ee^(-r slash lambda_"D"), quad lambda_"D" = sqrt((epsilon_0 k_"B" T) / (n_0 e^2)) $
  のように、距離$lambda_"D"$ほどで指数関数で弱まることを、#strong[デバイ遮蔽]（Debye shielding）と呼びます。

  $lambda_"D"$をデバイの長さ（Debye length）、半径$lambda_"D"$の球をデバイ球（Debye sphere）と呼びます。
]

#readeq[
  - #strong[意味]：電荷を隠す雲の厚さです。電子を集めようとする電気の力と、電子をばらばらに散らそうとする熱運動のかね合いで決まります。
  - #strong[符号]：$Q < 0$なら$phi < 0$で、電子は遠ざけられ、電子の足りない（正にかたよった）雲が$Q$を隠します。式の形は同じです。
  - #strong[単位]：$epsilon_0 k_"B" T slash (n_0 e^2)$は$("C"^2 slash ("N" dot "m"^2)) dot "J" slash ("m"^(-3) dot "C"^2) = "m"^2$で、平方根は長さです。
  - #strong[確かめ]：$T -> 0$では$lambda_"D" -> 0$で、熱運動のない電子は電荷のすぐそばに集まりきります。$r << lambda_"D"$では$ee^(-r slash lambda_"D") approx 1$で、真空のクーロンのポテンシャルに戻ります。
]

#step(4, [雲の電荷は$-Q$])[
  電子の雲の電荷密度は、ステップ2の1#sym.wj;次の式から
  $ rho_e = -e (n_e - n_0) approx -(n_0 e^2) / (k_"B" T) phi = -(epsilon_0 phi) / lambda_"D"^2 $
  です。これを全空間で積分すると、#h(1.2pt)$integral_0^infinity r ee^(-r slash lambda_"D") dif r = lambda_"D"^2$を使って
  $ integral_0^infinity rho_e 4 pi r^2 dif r = -epsilon_0 / lambda_"D"^2 integral_0^infinity Q / (4 pi epsilon_0 r) ee^(-r slash lambda_"D") 4 pi r^2 dif r = -Q / lambda_"D"^2 integral_0^infinity r ee^(-r slash lambda_"D") dif r = -Q $
  です。雲の電荷は、置いた電荷とちょうど打ち消し合います。遠くから見ると、全体の電荷は0で、電場は届きません。
]

#stuck[
  - Q：原点のすぐ近くでは$e phi$は$k_"B" T$より大きくなります。1#sym.wj;次まで書いた式を使ってよいのですか。
  - A：$Q = e$なら、$e phi approx k_"B" T$になるのは、中心からの距離が
    $ e^2 / (4 pi epsilon_0 k_"B" T) = lambda_"D" / (3 N_"D") $
    ほどのところです（$k_"B" T = n_0 e^2 lambda_"D"^2 slash epsilon_0$を入れました。$N_"D"$はデバイ球の中の電子の数です）。$N_"D" >> 1$のプラズマ（ステップ6）では、この長さは$lambda_"D"$よりけたちがいに短くなります（1000~Kの電離層で$1.7 times 10^(-8)$~m、$lambda_"D"$の約$10^(-5)$~倍）。1#sym.wj;次の近似がくずれるのはそのごく小さな球の中だけで、遠くの遮蔽のようすは変わりません。
]

#part[デバイの長さの大きさと、プラズマの条件]

#step(5, [デバイの長さを見積もる])[
  定数を入れると、#h(1.2pt)$sqrt(epsilon_0 k_"B" slash e^2) = sqrt(8.854 times 10^(-12) times 1.381 times 10^(-23)) slash (1.602 times 10^(-19))$は約69なので、温度をK、数の密度を$"m"^(-3)$で測った数値を入れて
  $ lambda_"D" approx 69 sqrt(T / n_0) "m" $
  です。プラズマの物理では、温度を$k_"B" T$の電子ボルトで表すことも多く、$k_"B" T = 1$~eVは$T approx 1.16 times 10^4$~Kです。

  いろいろなプラズマの$n_0$と$T$を図1.2に示します。
]

#zu("1.2", fig12, [いろいろなプラズマの数の密度と温度（両対数）。灰の破線はデバイの長さが一定の線、赤の線はデバイ球の中の電子の数が$N_"D" = 1$の線で、その右下では$N_"D" < 1$になる。])

#example("read-1",split:false,title: [電離層と核融合の装置のデバイの長さ])[
  上空300~kmほどの電離層（$n_0 = 1.0 times 10^12 space "m"^(-3)$、$T = 1000$~K）と、核融合の実験装置の中（$n_0 = 1.0 times 10^20 space "m"^(-3)$、$T = 1.0 times 10^8$~K）のデバイの長さを求めます。
  電離層では
  $ lambda_"D" approx 69 sqrt(1000 / 10^12) "m" med approx 2.2 times 10^(-3) "m" $
  で、核融合の装置の中では
  $ lambda_"D" approx 69 sqrt(10^8 / 10^20) "m" med approx 6.9 times 10^(-5) "m" $
  です。電離層は厚さ数百km、核融合の装置は大きさ数mなので、どちらも系の大きさは$lambda_"D"$よりけたちがいに大きくなっています。
]

#step(6, [プラズマとしてふるまう条件])[
  電離した気体がプラズマとして集団でふるまうには、次の2~つが必要です。

  1~つめは、系の大きさ$L$が$lambda_"D"$よりずっと大きいことです。電荷のかたよりは$lambda_"D"$の距離で隠されるので、それより大きな長さでは、正と負の電荷はほぼつり合います（準中性）。

  大きさ$L$の領域で、電子の密度が$delta n$だけずれたとすると、ポアソン方程式から、ポテンシャルの差は$e delta n L^2 slash epsilon_0$ほどになります。

  熱運動による偏りなら、電位差に$e$を掛けた値はせいぜい$k_"B" T$なので
  $ (delta n) / n_0 lt.tilde (epsilon_0 k_"B" T) / (n_0 e^2 L^2) = lambda_"D"^2 / L^2 $
  で、$L >> lambda_"D"$なら、ずれはごくわずかです。

  2~つめは、デバイ球の中の電子の数
  $ N_"D" = 4 / 3 pi n_0 lambda_"D"^3 $
  が1よりずっと大きいことです。遮蔽する雲に電子がたくさんいて、はじめて電子の密度をなめらかな$n_e (bold(r))$で表せます。

  電子どうしの平均の間隔を$a = n_0^(-1 slash 3)$とすると、となりの電子とのクーロンのエネルギーと熱運動のエネルギーの比は
  $ (e^2 slash (4 pi epsilon_0 a)) / (k_"B" T) = a^2 / (4 pi lambda_"D"^2) approx 0.21 N_"D"^(-2 slash 3) $
  です（$k_"B" T = n_0 e^2 lambda_"D"^2 slash epsilon_0$と$n_0 = a^(-3)$を使い、最後に$N_"D"$で書き直しました）。$N_"D" >> 1$なら、となりどうしの力は熱運動にくらべてずっと弱く、1~つの粒子は、たくさんの粒子がつくるならした場の中を動きます。
]

#definition(title: [定義　プラズマ])[
  電離した気体のうち、系の大きさがデバイの長さ$lambda_"D"$よりずっと大きく（準中性、quasi-neutrality）、デバイ球の中の粒子の数$N_"D" = (4 slash 3) pi n_0 lambda_"D"^3$が1よりずっと大きいものを、#strong[プラズマ]（plasma）と呼びます。

  プラズマの中の粒子は、遮蔽とならした場を通して、集団としてふるまいます。
]

#misread[
  「温度が高いほど電子がよく動くので、電荷はよく隠され、デバイの長さは短くなる」というのは誤りです。

  $lambda_"D" prop sqrt(T)$で、温度が高いほど長くなります。熱運動は、電子が電荷のまわりに集まるのをじゃまするはたらきをするからです。

  金属の表面のように電荷がぴったり打ち消されるのではなく、熱運動のために、隠す雲は$lambda_"D"$の厚さをもちます。
]

#summary[電荷のポテンシャルは、デバイの長さ$lambda_"D"$をこえると指数関数で弱まります。\ 系が$lambda_"D"$より大きく、デバイ球に粒子が多ければ、プラズマです。]

#exercise("E1-0", [2つの距離で測った電位],kind:[例題])[
一様なプラズマに小さな正の点電荷を置きました。無限遠を基準に測ると、電荷から4.0~mmでの電位は2.0~mmでの電位の4#sym.wj;分の1でした。

線形近似が成り立つとして、デバイの長さを求めてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  イオンも動ける場合のデバイの長さを求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　電子は温度$T_e$、イオン（電荷$+e$）は温度$T_i$の熱平衡にあり、イオンの数の密度は$n_i = n_0 ee^(-e phi slash (k_"B" T_i))$に従うとします。ポアソン方程式を1#sym.wj;次まで書いて、次の式を示しなさい。
    $ 1 / lambda_"D"^2 = (n_0 e^2) / (epsilon_0 k_"B" T_e) + (n_0 e^2) / (epsilon_0 k_"B" T_i) $],
    [(2)　$T_i = T_e$のとき、$lambda_"D"$は、イオンが動かないときの何倍ですか。],
  )
]

#exercise("s1.2", [1.2])[
  原点の電荷$Q$と、そのまわりの電子の雲をあわせた電荷を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　半径$r$の球の内側にある電荷の合計が$Q_"内" (r) = Q (1 + r slash lambda_"D") ee^(-r slash lambda_"D")$となることを示しなさい。],
    [(2)　$r = lambda_"D"$と$r = 3 lambda_"D"$で、$Q_"内"$は$Q$の何倍ですか。],
    [(3)　ガウスの法則で求めた電場$Q_"内" (r) slash (4 pi epsilon_0 r^2)$が、#h(1.2pt)$-upright(d) phi slash upright(d) r$と一致することを確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  蛍光灯の管の中の放電は、電子の数の密度が$1.0 times 10^17 space "m"^(-3)$、電子の温度が$k_"B" T = 2.0$~eVほどです。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　電子の温度をKで表し、デバイの長さを求めなさい。],
    [(2)　管の太さ2.5~cmとデバイの長さの比と、デバイ球の中の電子の数$N_"D"$を求め、管の中の気体がプラズマとしてふるまうか答えなさい。],
    [(3)　管の太さを$L$として、熱運動でできる電子の密度のずれ$delta n slash n_0$がおよそどこまでかを、ステップ6の式で見積もりなさい。],
  )
]

#deepdive[
  図1.2の太陽の中心は$N_"D" approx 10$で、プラズマの条件をぎりぎり満たすところにあります。白色矮星の中のように、さらに密度が高く$N_"D" lt.tilde 1$になると、となりの粒子どうしの力が熱運動に負けず、粒子が液体や固体のように並ぼうとします。

  このような強く結合したプラズマは、このシリーズでは扱いません。また、遮蔽のもとになったボルツマン分布は、電子の速度の分布までふくめて扱うと、時間によらない解として導き直せます（#box[第6節]「ブラソフ方程式」）。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電子のボルツマン分布とポアソン方程式から、デバイ遮蔽されたポテンシャルを導き、雲の電荷が$-Q$になることを示せる], [ステップ1〜4、定義（デバイ遮蔽）、図1.1、式を読む、手が止まりやすいところ、確認問題1.1・1.2]),
  ([デバイの長さとデバイ球の中の粒子の数を求め、プラズマとしてふるまう条件を説明できる], [ステップ5・6、定義（プラズマ）、#study-ref("read-1")[解説例「電離層と核融合の装置のデバイの長さ」]、確認問題1.3]),
  ([準中性をデバイの長さと結びつけて説明し、いろいろなプラズマのデバイの長さを見積もれる], [ステップ6、図1.2、よくある誤解、確認問題1.3]),
)

#nextsec([第2節　プラズマ振動])[
  遮蔽は、電子が動いて電荷のかたよりを打ち消すはたらきでした。電子は質量をもつので、かたよりを打ち消したところで止まれずに行きすぎ、振動します。

  その振動の角振動数を、ガウスの法則と運動方程式から求めます。
]
]
