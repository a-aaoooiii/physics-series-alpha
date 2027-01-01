#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：ウラン238 のα崩壊で、α粒子が感じるポテンシャル（模式図）。r < R は核力の井戸（深さは模式的）、
// r > R はクーロン力 2 × 90 × 1.44 / r MeV。R = 9.3~fm で 27.9~MeV、Q = 4.27~MeV の線は b = 60.7~fm でクーロン力と交わる。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.15
  let sy = 0.075
  let Y(v) = (v + 40) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  let R = 9.3
  let b = 60.7
  let k = 2 * 90 * 1.44
  line((0, 0), (72 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(34)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((72 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$（fm）])
  content((0, Y(34) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$V(r)$（MeV）])
  line((0, Y(0)), (70 * sx, Y(0)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  for x in (20, 40, 60) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (-30, 0, 10, 20, 30) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.1, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  let bar = range(0, 121).map(i => { let r = R + (b - R) * i / 120; (r * sx, Y(k / r)) })
  line(..bar, (b * sx, Y(4.27)), (R * sx, Y(4.27)), close: true, fill: c.orange-l, stroke: none)
  line((0, Y(-30)), (R * sx, Y(-30)), (R * sx, Y(k / R)), stroke: 1.0pt + c.blue)
  let pts = range(0, 121).map(i => { let r = R + (70 - R) * i / 120; (r * sx, Y(k / r)) })
  line(..pts, stroke: 1.0pt + c.blue)
  line((R * sx, Y(4.27)), (b * sx, Y(4.27)), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  line((0, Y(4.27)), (R * sx, Y(4.27)), stroke: (paint: c.ink, thickness: 0.8pt))
  content((b * sx + 0.1, Y(4.27) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.ink)[$Q = 4.27$~MeV])
  content((R * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$R$])
  line((b * sx, 0), (b * sx, Y(4.27)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  content((b * sx + 0.08, 0.15), anchor: "south-west", lab(size: 8pt, fill: c.ink)[$b$])
  content((R * sx + 0.12, Y(k / R) + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[27.9~MeV])
  content((26 * sx, Y(13.5)), anchor: "west", lab(size: 8pt, fill: c.orange)[トンネル効果で抜ける障壁])
  content((R * sx / 2, Y(-26)), anchor: "center", lab(size: 8pt, fill: c.blue)[核力])
})

// 図7.2：ガイガー-ヌッタルの関係。偶数-偶数のα崩壊の半減期（log10、秒）と Z′/√Q（Z′ は娘の原子番号、Q は MeV）。
// 塗った点は実際の値、白い点は WKB 近似の見積もり（R = 1.2(A′^(1/3) + 4^(1/3)) fm、1秒に 10^21 回障壁にあたる）。
#let ga-data = (
  ([#super[232]Th], 43.56, 17.65, 17.55), ([#super[238]U], 43.55, 17.15, 17.06), ([#super[234]U], 40.83, 12.89, 12.63), ([#super[230]Th], 40.29, 12.38, 12.18),
  ([#super[226]Ra], 38.97, 10.70, 10.45), ([#super[222]Rn], 35.53, 5.52, 5.27), ([#super[218]Po], 33.16, 2.27, 1.87), ([#super[214]Po], 29.30, -3.78, -4.22), ([#super[212]Po], 27.40, -6.52, -7.13),
)
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 25.0
  let sx = 0.52
  let sy = 0.17
  let Y(v) = (v + 9) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), ((46 - x0) * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(20.5)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(((46 - x0) * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Z' slash sqrt(Q)$])
  content((0, Y(20.5) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$log_(10)$（半減期 ÷ 1~s）])
  for x in (30, 35, 40, 45) {
    line(((x - x0) * sx, -0.05), ((x - x0) * sx, 0.05), stroke: st)
    content(((x - x0) * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (-5, 0, 5, 10, 15) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.1, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  for (v, l) in ((7.50, [1年]), (0, [1秒])) {
    line((0, Y(v)), ((46 - x0) * sx, Y(v)), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted"))
    content(((46 - x0) * sx, Y(v) + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub, l))
  }
  for (nm, x, y, yp) in ga-data {
    circle(((x - x0) * sx, Y(yp)), radius: 0.1, fill: white, stroke: 0.7pt + c.blue)
    circle(((x - x0) * sx, Y(y)), radius: 0.06, fill: c.orange, stroke: none)
  }
  for (nm, x, y, yp) in ga-data.filter(d => d.at(0) in ([#super[226]Ra], [#super[222]Rn], [#super[218]Po], [#super[212]Po])) {
    content(((x - x0) * sx - 0.15, Y(y) + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.orange, nm))
  }
  content(((43.56 - x0) * sx - 0.16, Y(17.65)), anchor: "south-east", lab(size: 8pt, fill: c.orange)[#super[232]Th])
  content(((43.55 - x0) * sx - 0.16, Y(17.06)), anchor: "north-east", lab(size: 8pt, fill: c.orange)[#super[238]U])
})

#opener(no: 7, title: [α崩壊], subtitle: [クーロン障壁のトンネル効果で、何十けたもちがう半減期を説明する])

#goals(time: [80〜100分],
  [#strong[α崩壊]のエネルギー$Q$を原子の質量から求め、α粒子の運動エネルギーが$Q$のほぼ全部になることを説明できる],
  [α粒子がクーロン力の障壁をトンネル効果で抜けると考え、WKB近似の透過率から指数$G$を導ける],
  [崩壊定数を、障壁にあたる回数と透過率の積で表し、半減期が$Q$によってけた違いに変わることを説明できる],
)

#prereq[#box[第39巻第2節]（トンネル効果）、#box[第43巻第10節]（WKB近似の透過率）、#box[第6節]（半減期）、#box[第2節]（結合エネルギー）、#box[第30巻第4節]（運動量保存）、#box[第6巻第3節]（換算質量）、#box[第1節]（原子核の半径）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ウラン238は、ヘリウム4の原子核（α粒子）を出して崩壊し、その半減期は#box[45億年]です。

ところが、同じようにα粒子を出すポロニウム212の半減期は、わずか0.3マイクロ秒です。

出てくるα粒子のエネルギーは、それぞれ約4~MeVと9~MeVで、2~倍ほどしかちがいません。

それなのに、なぜ半減期は$10^(23)$~倍以上もちがうのでしょうか。1928~年、ガモフ、およびガーニーとコンドンは、これを量子力学のトンネル効果で説明しました。量子力学が原子核に使われた、最初の大きな成功です。

#recall(src: [#box[第39巻第2節]、#box[第43巻第10節]、#box[第6節]、#box[第2節]、#box[第30巻第4節]、#box[第6巻第3節]、#box[第1節]])[
  - トンネル効果とWKB近似の透過率（#box[第39巻第2節]、#box[第43巻第10節]）：エネルギー$E$の粒子は、$V > E$の障壁を、古典力学では越えられませんが、量子力学では確率$T$で抜けます。障壁がゆるやかに変わるとき
    $ T approx ee^(-2 G), quad G = 1 / ℏ integral_(x_1)^(x_2) sqrt(2 m (V(x) - E)) dif x $
    で、$x_1$、$x_2$は$V = E$となる2~つの点です。
  - 半減期（#box[第6節]）：崩壊定数$lambda$と$T_(1 slash 2) = (ln 2) slash lambda$です。
  - 結合エネルギー（#box[第2節]）：$""^4"He"$の結合エネルギーは28.30~MeVと特に大きく、重い原子核の$B slash A$は約7.6~MeVです。
  - 運動量保存（#box[第30巻第4節]）：静止していたものが2~つに分かれると、2~つの運動量は大きさが等しく、向きが逆です。
  - 換算質量（#box[第6巻第3節]）と原子核の半径（#box[第1節]）：2~つの粒子の相対運動は、換算質量$m_1 m_2 slash (m_1 + m_2)$の1~つの粒子の運動と同じです。原子核の半径は$r_0 A^(1 slash 3)$（$r_0 approx 1.2$~fm）です。
]

#part[α崩壊のエネルギー]

#step(1, [放出されるエネルギー])[
  α崩壊では、原子核$(A, Z)$が、$(A - 4, Z - 2)$の原子核とα粒子に分かれます。分かれる前と後の静止エネルギーの差
  $ Q = [M(A, Z) - M(A - 4, Z - 2) - M(""^4"He")] c^2 $
  が、2~つの粒子の運動エネルギーになります（原子の質量で書くと、電子の数は両辺で等しくなります）。$Q > 0$のときだけ、α崩壊が起こります。

  ウラン238では、$M = 238.050788$~u、トリウム234は234.043601~uなので
  $ Q = (238.050788 - 234.043601 - 4.002603) "u" med times c^2 approx 4.27 "MeV" $
  です。2~つの運動量の大きさは等しいので、運動エネルギーは質量に反比例して分けられ、α粒子は$Q (A - 4) slash A approx 4.27 times 234 slash 238 "MeV" med approx 4.20$~MeVをもらいます。

  実際に、ウラン238のα線のエネルギーは4.20~MeVです。
]

#definition(title: [定義　α崩壊])[
  原子核がヘリウム4の原子核（α粒子）を放出して、原子番号が2、質量数が4減る崩壊を、#strong[α崩壊]（alpha decay）と呼びます。

  放出されるエネルギー$Q$のほとんどを、α粒子が運動エネルギーとして持ち去ります。
]

#step(2, [なぜα粒子なのか])[
  重い原子核では、陽子や中性子を1~個だけ出すことは、エネルギーが足りずにできません。それなのにα粒子なら出せるのは、α粒子の結合エネルギーが大きいからです。

  ウラン238とトリウム234の結合エネルギーの差は24.0~MeVで、4~個の核子を取り出すのに必要なエネルギーです（重い原子核の最後の核子は、クーロン力のために、平均の7.6~MeVより弱く結びついています）。

  取り出した4~個がα粒子にまとまると、28.3~MeVが戻ってくるので
  $ Q = 28.3 "MeV" - 24.0 "MeV" med approx 4.3 "MeV" > 0 $
  となります。$A gt.tilde 150$の多くの原子核で$Q > 0$ですが、実際にα崩壊が観測されるのは、ほとんどが$A gt.tilde 200$の原子核です。そのわけは、次の障壁にあります。
]

#part[クーロン障壁とトンネル効果]

#step(3, [α粒子が感じるポテンシャル])[
  α粒子が原子核の中にいるあいだは、核力で引きとめられています。外に出ると、娘の原子核（原子番号$Z' = Z - 2$）とのクーロン力で反発します。

  2~つの原子核が接する距離を$R approx 1.2 (A'^(1 slash 3) + 4^(1 slash 3))$~fm（$A' = A - 4$）とすると、$r > R$でのポテンシャルは
  $ V(r) = (2 Z' e^2) / (4 pi epsilon_0 r) $
  です。ウラン238では、$R approx 9.3$~fmで$V(R) = 2 times 90 times 1.440 slash 9.3 "MeV" med approx 27.9$~MeVで、$Q = 4.27$~MeVよりずっと高い壁です（図7.1）。

  古典力学では、α粒子は、原子核の中か、$V(r) = Q$となる距離
  $ b = (2 Z' e^2) / (4 pi epsilon_0 Q) approx (259.2 "MeV·fm") / (4.27 "MeV") approx 60.7 "fm" $
  の外にしか、いられません。α粒子は、$R < r < b$の障壁を、トンネル効果で抜けて出てくるのです。
]

#zu("7.1", fig71, [ウラン238のα崩壊で、α粒子が感じるポテンシャル（核力の井戸の深さは模式的）。$Q = 4.27$~MeVのα粒子は、$R = 9.3$~fmから$b = 60.7$~fmまでの障壁（橙）を、トンネル効果で抜ける。])

#step(4, [透過率の指数])[
  α粒子と娘の原子核の相対運動なので、質量$m$には換算質量を使います。WKB近似で、障壁を抜ける確率は$T approx ee^(-2 G)$で
  $ G = 1 / ℏ integral_R^b sqrt(2 m (V(r) - Q)) dif r = sqrt(2 m Q) / ℏ integral_R^b sqrt(b / r - 1) dif r $
  です（$V = Q b slash r$を使いました）。$r = b cos^2 theta$とおいて積分すると（確認問題7.2）
  $ G = (sqrt(2 m Q) b) / ℏ (arccos sqrt(R slash b) - sqrt(R / b (1 - R / b))) $
  です。$R << b$なら、かっこの中は$pi slash 2 - 2 sqrt(R slash b)$に近いので
  $ G approx pi Z' e^2 / (4 pi epsilon_0 ℏ c) sqrt((2 m c^2) / Q) - (2 sqrt(2 m Q R b)) / ℏ $
  です（$e^2 slash (4 pi epsilon_0 ℏ c) = 1.440 slash 197.3 approx 1 slash 137$）。$b prop 1 slash Q$なので2~つめの項は$Q$によらず、$G$は$Z' slash sqrt(Q)$の1#sym.wj;次式になります。2~つめの項も小さくはなく、ウラン238では1~つめの約半分です。

  $Q$が小さいほど、$G$は急に大きくなります。
]

#step(5, [崩壊定数と半減期])[
  α粒子は、原子核の中で障壁に何度もぶつかり、そのたびに確率$T$で抜け出します。中でのα粒子の速さを$v$（運動エネルギー約30~MeVで、光の速さの約1#sym.wj;割）とすると、1~秒に障壁にあたる回数は$f approx v slash (2 R) approx 10^(21)$~s#super[−1]で、崩壊定数は
  $ lambda approx f ee^(-2 G) $
  です。$ee^(-2 G)$は$Q$によって何十けたも変わるので、半減期の大きなちがいは、おもに透過率から来ます。

  $log T_(1 slash 2)$はほぼ$Z' slash sqrt(Q)$の1#sym.wj;次式になり、実際の半減期もそう並びます（図7.2）。この関係は、1911~年にガイガーとヌッタルが見つけた、崩壊定数とα線の飛ぶ距離の関係にちなみ、ガイガー-ヌッタルの法則（Geiger-Nuttall law）と呼ばれます。
]

#example("read-7",split:false,title: [ウラン238とポロニウム212の半減期])[
  ウラン238（$Z' = 90$、$Q = 4.27$~MeV）では、換算質量$m c^2 approx 3665$~MeV、$R = 9.3$~fm、$b = 60.7$~fmで、#h(1.2pt)$sqrt(2 m Q) slash ℏ approx 0.897$~fm#super[−1]、かっこの中は約0.808なので
  $ G approx 0.897 times 60.7 times 0.808 approx 44.0, quad ee^(-2 G) approx 6.1 times 10^(-39) $
  です。$lambda approx 10^(21) times 6.1 times 10^(-39) space "s"^(-1) med = 6.1 times 10^(-18) space "s"^(-1)$で、$T_(1 slash 2) approx 1.1 times 10^(17)$~s、約36#sym.wj;億年です（実際は45#sym.wj;億年）。

  同じ計算は、ポロニウム212（$Z' = 82$、$Q = 8.95$~MeV）でもできます（確認問題7.3）。実際の半減期は$3.0 times 10^(-7)$~sで、$Q$が約2~倍になるだけで約$5 times 10^(23)$~倍も短くなります。

  この簡単な見積もりは、そのちがいをほぼ再現します（図7.2）。
]

#zu("7.2", fig72, [α崩壊の半減期（橙、実際の値）と、WKB近似による見積もり（白、1~秒に$10^(21)$~回障壁にあたるとした）。横は$Z' slash sqrt(Q)$（$Q$はMeV）。半減期は24~けた以上にわたって、ほぼ直線に並ぶ。])

#readeq[
  - #strong[$Q$に敏感]：ウラン238で$Q$が1%大きいと、$G$は約0.41小さくなり、半減期は$ee^(0.82)$、約2.3~倍短くなります。
  - #strong[見積もりの精度]：半減期は、$f$のあいまいさで数倍、$R$が0.5~fmちがうと約8~倍変わります。それでも、30〜90ある指数$2 G$にくらべれば小さな差です。
]

#stuck[
  #qa(
    [α粒子は、はじめから原子核の中にあるのですか。],
    [原子核の中に、いつもα粒子がまとまっているわけではありません。核子が一時的に4~個のまとまりをつくる確率がかかり、それは見積もりの$f$の中に入れています。そのため、$f$の値には数倍のあいまいさがあります。],
  )
  #qa(
    [$Q > 0$なら、すぐに崩壊しないのですか。],
    [$Q > 0$はエネルギーが足りるという条件だけです。障壁を抜ける確率が小さければ、何十億年もかかります。$Q$が小さいほど障壁は厚く高くなり、半減期は長くなります。],
  )
  #qa(
    [$r = R$で壁が急に立ち上がるのに、WKB近似を使ってよいのですか。],
    [端では、WKB近似の条件（壁がゆっくり変わる）は満たされません。けれども、急な端で変わるのは透過率の前の係数だけで、指数は変わりません（#box[第43巻第10節]）。半減期のけたは、指数でほぼ決まります。],
  )
]

#misread[
  「α粒子は、障壁の高さ28~MeVより大きなエネルギーをもらって、障壁を越えて出てくる」というのは誤りです。

  α粒子のエネルギーは$Q$の4.27~MeVほどで、障壁を越えるエネルギーはありません。

  量子力学のトンネル効果で、障壁の中を抜けてきます。外で測るα線のエネルギーが$Q$に近いのは、そのためです。
]

#summary[α粒子は$Q$のほとんどを持ち去り、クーロン障壁をトンネル効果で抜けます。\ 透過率$ee^(-2 G)$の指数は$Z' slash sqrt(Q)$の1#sym.wj;次式で、半減期は$Q$で大きく変わります。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  α崩壊のエネルギーを求めます（$1 "u" med = 931.494 "MeV" slash c^2$、$M(""^4"He") = 4.002603$~u）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ラジウム226（226.025410~u）が、ラドン222（222.017578~u）とα粒子に分かれるときの$Q$と、α粒子の運動エネルギーを求めなさい。],
    [(2)　娘の原子核の運動エネルギーは、いくらですか。],
    [(3)　ウラン238とトリウム234の結合エネルギーの差24.0~MeVを、ステップ1の原子の質量から確かめなさい（$M(""^1"H") = 1.007825$~u、$m_n = 1.008665$~u）。],
  )
]

#exercise("s7.2", [7.2])[
  透過率の指数$G$の式を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$r = b cos^2 theta$とおいて、#h(1.2pt)$integral_R^b sqrt(b slash r - 1) dif r = b (arccos sqrt(R slash b) - sqrt((R slash b)(1 - R slash b)))$を示しなさい。],
    [(2)　$R << b$で、かっこの中が$pi slash 2 - 2 sqrt(R slash b)$に近いことを示しなさい。],
    [(3)　$R << b$のとき、$G$が$pi Z' (e^2 slash (4 pi epsilon_0 ℏ c)) sqrt(2 m c^2 slash Q)$から$Q$によらない量を引いたものになることを、$b$の式を入れて導きなさい。],
  )
]

#exercise("s7.3", [7.3])[
  ポロニウム212のα崩壊（$Q = 8.95$~MeV、換算質量$m c^2 = 3657$~MeV）で見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$R = 9.0$~fmでの障壁の高さと、古典的に止まる距離$b$を求めなさい。],
    [(2)　$sqrt(2 m Q) slash ℏ$とかっこの中の値を求め、$G approx 16.2$を確かめなさい。],
    [(3)　$f = 10^(21)$~s#super[−1]として半減期を見積もり、ウラン238の見積もり値$1.1 times 10^(17)$~sより何けた短いかと、そのちがいがおもに何から来るかを答えなさい。],
  )
]

#deepdive[
  原子核どうしがクーロン障壁をトンネル効果で抜けて近づくことは、太陽の中の核融合を可能にしています（#box[第10節]）。

  図7.2に入れなかったポロニウム210は、中性子の数が魔法数の126で、見積もりより約50~倍長い半減期をもちます。

  閉じた殻の中性子がα粒子にまとまる確率が小さくなるためと考えられています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$Q$を求め、α粒子の運動エネルギーが$Q$のほぼ全部になることを説明できる], [ステップ1・2、定義（α崩壊）、よくある誤解、確認問題7.1]),
  ([トンネル効果とWKB近似から、透過率の指数$G$を導ける], [ステップ3・4、図7.1、確認問題7.2]),
  ([崩壊定数を表し、半減期が$Q$でけた違いに変わることを説明できる], [ステップ5、#study-ref("read-7")[解説例「ウラン238とポロニウム212の半減期」]、図7.2、式を読む、手が止まりやすいところ、確認問題7.3]),
)

#nextsec([第8節　β崩壊とニュートリノ])[
  β崩壊で電子のエネルギーが連続的に広がる謎と、それを解いたニュートリノを調べます。
]
]
