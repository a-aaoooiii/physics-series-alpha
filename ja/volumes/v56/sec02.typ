#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図のための数 ─────────────────────────────────────
// 核子1個あたりの結合エネルギー B/A（MeV）。原子の質量の表（AME2020）から。
#let ba-data = ((2, 1.112), (3, 2.573), (4, 7.074), (6, 5.332), (7, 5.606), (9, 6.463), (12, 7.680), (14, 7.476), (16, 7.976), (20, 8.032), (24, 8.261), (28, 8.448), (32, 8.493), (40, 8.551), (56, 8.790), (62, 8.795), (90, 8.710), (120, 8.505), (140, 8.376), (208, 7.867), (238, 7.570))
// 質量公式の係数（MeV）。対の項は図では入れない。
#let aV = 15.75
#let aS = 17.8
#let aC = 0.711
#let aA = 23.7
#let z0(a) = (a / 2) / (1 + aC * calc.pow(float(a), 2 / 3) / (4 * aA))
// 1核子あたりの、表面・クーロン・非対称の項（Z は z0(A)）
#let parts(a) = {
  let z = z0(a)
  (aS * calc.pow(float(a), -1 / 3), aC * z * (z - 1) / calc.pow(float(a), 4 / 3), aA * calc.pow(a - 2 * z, 2) / (a * a))
}

// 図2.1：核子1個あたりの結合エネルギー B/A と質量数 A。点は実際の値、曲線は質量公式（最も安定な Z、対の項なし）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.042
  let sy = 0.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (258 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 10.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((258 * sx + 0.1, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$A$])
  content((0, 10.2 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[$B slash A$（MeV）])
  for x in (50, 100, 150, 200, 250) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  for v in (2, 4, 6, 8) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#v])
  }
  let pts = range(10, 251, step: 2).map(a => { let (s, co, asy) = parts(a); (a * sx, (aV - s - co - asy) * sy) })
  line(..pts, stroke: 1.0pt + c.blue)
  for (a, b) in ba-data { circle((a * sx, b * sy), radius: 0.055, fill: c.orange, stroke: none) }
  content((5 * sx + 0.08, 1.112 * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[#super[2]H])
  line((4 * sx + 0.03, 7.074 * sy + 0.06), (13 * sx, 9.3 * sy), stroke: (paint: c.orange, thickness: 0.4pt))
  content((13 * sx + 0.03, 9.3 * sy), anchor: "south-west", lab(size: 7.5pt, fill: c.orange)[#super[4]He])
  content((56 * sx, 8.79 * sy + 0.1), anchor: "south", lab(size: 7.5pt, fill: c.orange)[#super[56]Fe])
  content((208 * sx, 7.867 * sy + 0.12), anchor: "south", lab(size: 7.5pt, fill: c.orange)[#super[208]Pb])
  content((238 * sx, 7.57 * sy - 0.12), anchor: "north", lab(size: 7.5pt, fill: c.orange)[#super[238]U])
  content((150 * sx, 6.4 * sy), anchor: "north", lab(size: 7.5pt, fill: c.blue)[質量公式])
})

// 図2.2：1核子あたりの結合エネルギーの内訳。体積の項から、表面・クーロン・非対称の項を引いていく。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.042
  let sy = 0.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let xs = range(10, 251, step: 2)
  let top = xs.map(a => (a * sx, aV * sy))
  let l1 = xs.map(a => { let (s, co, asy) = parts(a); (a * sx, (aV - s) * sy) })
  let l2 = xs.map(a => { let (s, co, asy) = parts(a); (a * sx, (aV - s - co) * sy) })
  let l3 = xs.map(a => { let (s, co, asy) = parts(a); (a * sx, (aV - s - co - asy) * sy) })
  let band(up, dn, col) = line(..up, ..dn.rev(), close: true, fill: col, stroke: none)
  band(top, l1, c.blue-l)
  band(l1, l2, c.orange-l)
  band(l2, l3, c.green-l)
  line(..top, stroke: 0.6pt + c.sub)
  line(..l1, stroke: 0.6pt + c.blue)
  line(..l2, stroke: 0.6pt + c.orange)
  line(..l3, stroke: 1.0pt + c.ink)
  line((0, 0), (258 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 17.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((258 * sx + 0.1, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$A$])
  content((0, 17.5 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[1核子あたり（MeV）])
  for x in (50, 100, 150, 200, 250) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  for v in (4, 8, 12, 16) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#v])
  }
  let (s, co, asy) = parts(250)
  content((252 * sx, (aV - s / 2) * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue)[表面])
  content((252 * sx, (aV - s - co / 2) * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[クーロン])
  content((252 * sx, (aV - s - co - asy / 2) * sy), anchor: "west", lab(size: 7.5pt, fill: c.green)[非対称])
  content((252 * sx, (aV - s - co - asy) / 2 * sy), anchor: "west", lab(size: 7.5pt, fill: c.ink)[$B slash A$])
  content((130 * sx, aV * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[体積の項$a_V = 15.75$~MeV])
})

#opener(no: 2, title: [結合エネルギー], subtitle: [質量の不足から核子の結びつきを測り、液体の滴の模型で表す])

#goals(time: [80〜100分],
  [原子の質量から原子核の#strong[結合エネルギー]を求め、核子1~個あたりの値が鉄の付近で最大の約8.8~MeVになることを説明できる],
  [体積・表面・クーロン・非対称・対の5~つの項の由来を説明し、#strong[質量公式]を書ける],
  [質量公式から、同じ質量数で最も安定な原子番号を求め、重い原子核で中性子が多い理由を説明できる],
)

#prereq[#box[第30巻第3・4節]（静止エネルギー、不変質量）、#box[第18巻第3節]（静電エネルギー）、#box[第45巻第4節]（縮退フェルミ気体）、#box[第1節]（原子核の半径）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子核の質量を精密に測ると、ばらばらの陽子と中性子の質量の和より、少しだけ軽くなっています。

この質量の不足を、質量欠損（mass defect）とも呼びます。軽くなった分の静止エネルギーが、核子どうしを結びつけているエネルギーです。

いろいろな原子核で調べると、軽いものを除けば、どれも核子1~個あたり8~MeVほどで結びついていて、原子の中の電子の結びつき（数eV）の100#sym.wj;万倍にもなります。

この節では、その値の並び方を、原子核を液体の滴になぞらえた液滴模型（liquid drop model）の簡単な式で表します。

この式は、核分裂や核融合でエネルギーが出るわけ（#box[第10節]）や、どの原子核が安定かを考えるもとになります。

#recall(src: [#box[第30巻第3・4節]、#box[第18巻第3節]、#box[第45巻第4節]、#box[第1節]])[
  - 静止エネルギー（#box[第30巻第3・4節]）：静止している物体は、エネルギー$m c^2$をもちます。部分が結びついた系の質量は、全体の静止系でのエネルギーを$c^2$でわったもので、部分の質量の和とはかぎりません。
  - 静電エネルギー（#box[第18巻第3節]）：半径$R$の球に電荷$Q$が一様に分布しているときの静電エネルギーは
    $ U = (3 Q^2) / (20 pi epsilon_0 R) = 3 / 5 Q^2 / (4 pi epsilon_0 R) $
    です。
  - 縮退フェルミ気体（#box[第45巻第4節]）：スピン$1 slash 2$のフェルミ粒子$N$~個を体積$V$に入れると、温度0では、エネルギーの低い状態から1~つずつ埋まり、フェルミエネルギー$epsilon_"F" = ℏ^2 k_"F"^2 slash (2 m)$（フェルミ波数$k_"F" = (3 pi^2 N slash V)^(1 slash 3)$）までの状態が埋まります。1~粒子あたりの平均のエネルギーは$(3 slash 5) epsilon_"F"$です。
  - 原子核の半径（#box[第1節]）：$R = r_0 A^(1 slash 3)$（$r_0 approx 1.2$~fm）で、核子の密度は約0.14~fm#super[−3]です。また、$e^2 slash (4 pi epsilon_0) = 1.440$~#box[MeV·fm]です。
]

#part[結合エネルギー]

#step(1, [質量の不足])[
  原子核をばらばらの核子にするには、エネルギーを外から与えなければなりません。そのエネルギーを$B$とすると、ばらばらの核子のエネルギーは、原子核のエネルギーより$B$だけ高いので、原子核の質量$m(A, Z)$は
  $ m(A, Z) c^2 = Z m_p c^2 + N m_n c^2 - B $
  です。質量の精密な測定は、原子の質量$M(A, Z)$（電子$Z$~個を含む）で行うことが多いので、$m_p$のかわりに水素原子の質量$M(""^1"H")$を使います。

  どちらにも電子が$Z$~個ずつ含まれるので、電子の質量は打ち消し合い
  $ B = [Z M(""^1"H") + N m_n - M(A, Z)] c^2 $
  です（電子の結びつきのエネルギーは無視します）。質量は原子質量単位u（炭素12の原子の質量の$1 slash 12$）で表し、$1 "u" med = 931.494 "MeV" slash c^2$、$M(""^1"H") = 1.007825$~u、$m_n = 1.008665$~uです。
]

#definition(title: [定義　結合エネルギー])[
  原子核をばらばらの核子にするのに必要なエネルギー$B$を、原子核の#strong[結合エネルギー]（binding energy）と呼びます。原子の質量$M(A, Z)$を使うと
  $ B = [Z M(""^1"H") + N m_n - M(A, Z)] c^2 $
  です。
]

#step(2, [核子1~個あたりの結合エネルギー])[
  ヘリウム4の原子の質量は4.002603~uなので、質量の不足は
  $ 2 times 1.007825 "u" + 2 times 1.008665 "u" - 4.002603 "u" med = 0.030377 "u" $
  です。$B = 28.30$~MeVで、核子1~個あたり$B slash A = 7.07$~MeVです。同じように計算した$B slash A$を並べると、図2.1のようになります。

  目立つのは、$A gt.tilde 12$で$B slash A$が7.5〜8.8~MeVにそろっていることです。核子どうしがすべて引き合うなら、核子の組の数$A (A - 1) slash 2$に比例して、$B slash A$は$A$とともに大きくなるはずです。

  そうならないのは、核力が届く距離が核子の大きさの程度しかなく、1~つの核子は、すぐ隣の核子とだけ結びつくからです。

  $B slash A$は鉄やニッケルの付近で最大の約8.8~MeVになり、それより重い原子核では少しずつ小さくなります。
]

#zu("2.1", fig21, [核子1~個あたりの結合エネルギー$B slash A$。点は実際の原子核、曲線は質量公式（$Z$はステップ7の最も安定な値、対の項は除く）。#super[4]Heは近くの原子核よりずっと上に、#super[12]C、#super[16]Oは曲線より上にあり、特に強く結びついている。])

#part[液体の滴の模型]

#step(3, [体積の項と表面の項])[
  1~つの核子が隣の核子とだけ結びつくのは、液体の分子と同じです。液体を蒸発させるエネルギーが量に比例するように、結合エネルギーはまず核子の数に比例し、$a_V A$と書けます。

  けれども、表面にある核子は、外側に隣の核子がないので、結びつきが少なくなります。表面の核子の数は表面積$4 pi R^2 = 4 pi r_0^2 A^(2 slash 3)$に比例するので、結合エネルギーから$a_S A^(2 slash 3)$を引きます。液体の表面張力と同じ考え方です。
]

#step(4, [クーロンの項])[
  陽子どうしはクーロン力で反発し、そのぶん結合エネルギーは小さくなります。$Z$~個の陽子の電荷が半径$R$の球に一様に分布しているとすると、静電エネルギーは$(3 slash 5) (Z e)^2 slash (4 pi epsilon_0 R)$です。

  ただし、この$Z^2$には、陽子が自分自身と反発する分が含まれています。陽子どうしの組は$Z (Z - 1) slash 2$~個なので、$Z^2$を$Z (Z - 1)$にかえて
  $ E_C = 3 / 5 e^2 / (4 pi epsilon_0 r_0) (Z (Z - 1)) / A^(1 slash 3) = a_C (Z (Z - 1)) / A^(1 slash 3) $
  です。$r_0 = 1.2$~fmなら$a_C = (3 slash 5) times 1.440 slash 1.2 "MeV" med approx 0.72$~MeVです。
]

#step(5, [非対称の項])[
  陽子と中性子は、それぞれパウリの排他原理にしたがいます。原子核の中の核子を、体積$V$の中を自由に動く2~種類のフェルミ粒子の気体とみなすと、中性子$N$~個の運動エネルギーの和は$(3 slash 5) N epsilon_"F" prop N^(5 slash 3)$です。陽子も同じなので、運動エネルギーの和は
  $ E = C (N^(5 slash 3) + Z^(5 slash 3)), quad C = 3 / 5 ℏ^2 / (2 m) ((3 pi^2) / V)^(2 slash 3) $
  です。$x = (N - Z) slash A$を使って
  $ N = A / 2 (1 + x), quad Z = A / 2 (1 - x), quad (1 plus.minus x)^(5 slash 3) approx 1 plus.minus 5 / 3 x + 5 / 9 x^2 $
  とすると
  $ E approx 2 C (A / 2)^(5 slash 3) (1 + 5 / 9 x^2) = 3 / 5 A epsilon_"F" + epsilon_"F" / 3 ((N - Z)^2) / A $
  です。$epsilon_"F"$は$N = Z$のときのフェルミエネルギーで、密度が一定なので$A$によりません。$N$と$Z$がずれると、多い方の核子がより高い状態に入るので、運動エネルギーが$(N - Z)^2 slash A$に比例して増え、結合エネルギーはそのぶん減ります。

  #box[第1節]の密度の半分ずつを陽子と中性子の密度とすると、$epsilon_"F"$は約33~MeVで（確認問題2.2(3)）、係数$epsilon_"F" slash 3$は約11~MeVです。

  実際の係数$a_A$はこの2~倍ほどで、残りは、陽子と中性子のあいだの核力が、同じ種類どうしの核力より強く引き合うことから来ます（重陽子は結合しますが、中性子2~個や陽子2~個は結合しません。#box[第4節]）。
]

#step(6, [対の項])[
  同じ種類の核子は、角運動量が逆向きの2~個が組になると、少し強く結びつきます。そのため、$Z$と$N$がともに偶数の原子核は結合エネルギーが少し大きく、ともに奇数の原子核は少し小さくなります。

  安定な原子核のうち、$Z$と$N$がともに奇数のものは、#super[2]H、#super[6]Li、#super[10]B、#super[14]Nなどわずかです。

  この効果を、$Z$と$N$の偶奇で値の変わる項$delta$で表します。
]

#definition(title: [定義　質量公式])[
  原子核の結合エネルギーを
  $ B(A, Z) = a_V A - a_S A^(2 slash 3) - a_C (Z (Z - 1)) / A^(1 slash 3) - a_A ((A - 2 Z)^2) / A + delta $
  と表した式を、#strong[質量公式]（semi-empirical mass formula）と呼びます。

  多くの原子核の値に合わせると、$a_V = 15.75$、$a_S = 17.8$、$a_C = 0.711$、$a_A = 23.7$、$a_P = 11.2$（単位はMeV）で、$delta$は$Z$と$N$がともに偶数なら$+a_P slash sqrt(A)$、$A$が奇数なら0、ともに奇数なら$-a_P slash sqrt(A)$です。
]

#readeq[
  - #strong[体積の項を基準にする]：核子1~個あたりの体積の項は$a_V = 15.75$~MeVです。ここから表面、クーロン、非対称の各項の大きさを引きます（図2.2）。対の項は陽子数と中性子数の偶奇で符号が変わり、質量数が奇数なら0です。$a_C = 0.711$~MeVはステップ4で半径から見積もった0.72~MeVとよく合います。
  - #strong[表面とクーロンの項]：核子1~個あたりで比べます。質量数$A$が増えるほど表面の項$a_S A^(-1 slash 3)$は小さくなります。陽子の割合を一定とみなすと、クーロンの項はおよそ$A^(2 slash 3)$に比例して大きくなります。両方を引いた$B slash A$は、$A$が#box[50〜60]のあたりで最大になります。確認問題2.3の（3）で確かめます。
  - #strong[核子の量子状態]：非対称の項と対の項には、液体の滴だけでは説明できない核子の性質が現れます。非対称の項の半分ほどはパウリの排他原理による運動エネルギーから、残りは核力から生じます。対の項は同じ種類の核子が対を作るために生じます。
]

#zu("2.2", fig22, [1核子あたりの結合エネルギーの内訳（$Z$はステップ7の最も安定な値）。体積の項から、表面・クーロン・非対称の項を引いた残りが$B slash A$になる。軽い原子核では表面の項が、重い原子核ではクーロンの項が大きい。])

#example("read-2",split:false,title: [鉄56の結合エネルギー])[
  #super[56]Fe（$Z = 26$、$N = 30$）では、$A^(1 slash 3) = 3.826$、$A^(2 slash 3) = 14.637$で、5~つの項は
  $ a_V A = 882.0, quad a_S A^(2 slash 3) = 260.5, quad a_C (26 times 25) / 3.826 = 120.8 $
  $ a_A 4^2 / 56 = 6.8, quad delta = 11.2 / sqrt(56) = 1.5 $
  （単位はMeV）なので、$B = 882.0 - 260.5 - 120.8 - 6.8 + 1.5 = 495.4$~MeVです。原子の質量から求めた値は492.3~MeVで（確認問題2.1(2)）、差は0.6%です。

  5~つの係数だけで、ほとんどの原子核の結合エネルギーが1%ほどの精度で表せます。
]

#part[最も安定な原子番号]

#step(7, [同じ質量数で最も安定な$Z$])[
  $A$が同じで$Z$のちがう原子核のうち、最も安定なのは、原子の質量
  $ M(A, Z) c^2 = Z M(""^1"H") c^2 + (A - Z) m_n c^2 - B(A, Z) $
  が最も小さいものです。対の項を除き、クーロンの項の$Z (Z - 1)$を$Z^2$で近似して、$Z$で微分して0とおくと
  $ -(m_n - M(""^1"H")) c^2 + (2 a_C Z) / A^(1 slash 3) - (4 a_A (A - 2 Z)) / A = 0 $
  です。$(m_n - M(""^1"H")) c^2 = 0.78$~MeVは$4 a_A = 94.8$~MeVにくらべて小さいので除くと
  $ Z_0 = (A slash 2) / (1 + a_C A^(2 slash 3) slash (4 a_A)) approx (A slash 2) / (1 + 0.0075 A^(2 slash 3)) $
  です。$A = 208$では$Z_0 approx 82.3$、$A = 238$では$Z_0 approx 92.4$で、実際に安定な鉛（$Z = 82$）や、$A = 238$の原子核で最も長く生きるウラン（$Z = 92$）とよく合います。

  クーロン力がなければ$Z_0 = A slash 2$ですが、クーロンの項が$Z^2$に比例して大きくなるので、重い原子核ほど、電荷のない中性子を多くもつ方が安定です。

  #super[208]Pbでは$N slash Z = 126 slash 82 approx 1.5$です。$Z_0$からずれた原子核は、#box[第8節]のβ崩壊で$Z$を1~つずつ変えて、$Z_0$に近づきます。
]

#stuck[
  #qa(
    [結合エネルギーは正の量なのに、原子核の質量は小さくなるのですか。],
    [はい。$B$は、ばらばらにするために外から与えるエネルギーです。結びついた原子核のエネルギーは、ばらばらの核子より$B$だけ低いので、質量は$B slash c^2$だけ小さくなります。],
  )
  #qa(
    [原子の質量で計算すると、電子の結びつきのエネルギーの分だけずれませんか。],
    [ずれますが、小さい量です。水素原子では13.6~eV、ウランの原子のすべての電子を合わせても0.8~MeVほどで、ウランの原子核の結合エネルギー1802~MeVの0.05%にもなりません。],
  )
]

#misread[
  「結合エネルギー$B$が大きい原子核ほど、核子がかたく結びついている」というのは誤りです。$B$はおよそ核子の数に比例して大きくなるので、結びつきのかたさは核子1~個あたりの$B slash A$でくらべます。

  ウランの$B$は鉄の3~倍以上ありますが、$B slash A$は鉄より約1.2~MeV小さく、そのため、ウランを2~つに分けるとエネルギーが出ます（#box[第10節]）。
]

#summary[結合エネルギーは質量の不足の$c^2$~倍で、$B slash A$は鉄の付近で最大の約8.8~MeVです。\ 質量公式は、5~つの項で結合エネルギーを1%ほどの精度で表します。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  原子の質量から結合エネルギーを求めます。$M(""^1"H") = 1.007825$~u、$m_n = 1.008665$~u、$1 "u" med = 931.494 "MeV" slash c^2$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　#super[2]H（2.014102~u）と #super[4]He（4.002603~u）の$B$と$B slash A$を求めなさい。],
    [(2)　#super[56]Fe（55.934936~u）と #super[238]U（238.050788~u）の$B$と$B slash A$を求めなさい。],
    [(3)　#super[4]Heから中性子1~個を取り去って #super[3]He（3.016029~u）にするのに必要なエネルギーを求め、#super[4]Heの$B slash A$とくらべなさい。],
  )
]

#exercise("s2.2", [2.2])[
  質量公式の項を、原子核の性質から見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　#super[208]Pbのクーロンの項$a_C Z (Z - 1) slash A^(1 slash 3)$を求め、結合エネルギー1636~MeVとくらべなさい。],
    [(2)　#super[15]N（$Z = 7$）と #super[15]O（$Z = 8$）は、陽子と中性子の数を入れかえた組です。核力は陽子と中性子を入れかえても変わらないとして、結合エネルギーの差115.49 − 111.96~MeVがクーロンの項の差だけで決まるとし、原子核の半径$R$を求めなさい。],
    [(3)　陽子と中性子の密度をそれぞれ0.069~fm#super[−3]、核子の静止エネルギーを939~MeVとして、フェルミ波数$k_"F"$、フェルミエネルギー$epsilon_"F"$、ステップ5の係数$epsilon_"F" slash 3$を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  質量公式を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　#super[208]Pb（$Z = 82$）の結合エネルギーを質量公式で求め、1636.4~MeVとくらべなさい。],
    [(2)　$A = 120$と$A = 140$で、最も安定な$Z_0$を求めなさい。実際に安定な原子核の主なものは、それぞれスズ（$Z = 50$）とセリウム（$Z = 58$）です。$Z_0$が$A slash 2$より小さくなる理由も、質量公式の項から説明しなさい。],
    [(3)　$Z = A slash 2$とし、クーロンの項を$a_C Z^2 slash A^(1 slash 3)$で近似し、非対称と対の項を除くと、$B slash A approx a_V - a_S A^(-1 slash 3) - a_C A^(2 slash 3) slash 4$です。これが最大になる$A$を求めなさい。],
  )
]

#deepdive[
  質量公式は、ワイツゼッカー（1935~年）とベーテたちが作りました。実際の結合エネルギーから質量公式の値を引いた差は、$Z$や$N$が2、8、20、28、50、82、126のとき、そこから離れた原子核の差より数MeVほど大きく、原子核が特に強く結びついていることがわかります。

  これが#box[第5節]の魔法数です。また、クーロン力を除いて$A$を限りなく大きくすると、$B slash A$は$a_V approx 16$~MeVに近づきます。

  このような一様に広がった核子の集まりを核物質（nuclear matter）と呼び、中性子星の内部を考えるもとになります（#box[第58巻第7節]「白色矮星と中性子星」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([原子の質量から結合エネルギーを求め、$B slash A$の並び方を説明できる], [ステップ1・2、定義（結合エネルギー）、図2.1、手が止まりやすいところ、よくある誤解、確認問題2.1]),
  ([5~つの項の由来を説明し、質量公式を書ける], [ステップ3〜6、定義（質量公式）、式を読む、図2.2、#study-ref("read-2")[解説例「鉄56の結合エネルギー」]、確認問題2.2・2.3(1)(3)]),
  ([最も安定な原子番号を求め、重い原子核で中性子が多い理由を説明できる], [ステップ7、確認問題2.3(2)]),
)

#nextsec([第3節　核力])[
  核子どうしを結びつけている核力は、短い距離でだけはたらきます。その形を、中間子の交換から湯川ポテンシャルとして導きます。
]
]
