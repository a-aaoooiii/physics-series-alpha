#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：3価の希土類のイオン（4f の電子 n 個）の、フントの規則による有効磁気モーメント g_J √(J(J+1))（ボーア磁子を単位）。
// 値は n = 0〜14 の順（La〜Lu）。Sm（n = 5）と Eu（n = 6）は、すぐ上の J の準位が近く、測った値は約 1.5 と 3.4 になる。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let mus = (0, 2.535, 3.578, 3.618, 2.683, 0.845, 0, 7.937, 9.721, 10.646, 10.607, 9.581, 7.561, 4.536, 0)
  let names = ("La", "Ce", "Pr", "Nd", "Pm", "Sm", "Eu", "Gd", "Tb", "Dy", "Ho", "Er", "Tm", "Yb", "Lu")
  let sx = 0.62
  let sy = 0.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (14.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 11.8 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((14.6 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$n$])
  content((0, 11.8 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$mu_"eff" slash mu_"B"$])
  for v in (2, 4, 6, 8, 10) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.09, v * sy), anchor: "east", lab(size: 7pt, fill: c.sub)[#v])
  }
  for k in range(15) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
    content((k * sx, -0.48), anchor: "north", lab(size: 8pt, fill: c.sub)[#names.at(k)])
  }
  line(..range(15).map(k => (k * sx, mus.at(k) * sy)), stroke: 0.8pt + c.blue)
  for k in range(15) {
    circle((k * sx, mus.at(k) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((7 * sx - 0.1, 7.937 * sy), anchor: "east", lab(size: 7pt, fill: c.blue)[Gd 7.94])
  content((9 * sx, 10.646 * sy + 0.12), anchor: "south", lab(size: 7pt, fill: c.blue)[Dy 10.6])
  content((3 * sx, 3.618 * sy + 0.12), anchor: "south", lab(size: 7pt, fill: c.blue)[Nd 3.62])
})

// 図1.2：パウリ常磁性。縦はエネルギー、右は磁気モーメントが磁場の向きの電子、左は逆向きの電子の状態密度（どちらも g/2）。
// 磁場で右は μ_B B 下がり、左は μ_B B 上がる（破線は磁場のないとき）。どちらも同じフェルミエネルギー ε_F まで埋まり、
// 右に g(ε_F) μ_B B / 2 だけ多く、左に同じだけ少ない（濃い部分）。δ = μ_B B は見やすいように大きく描いた。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.15
  let ef = 1.0
  let s = 1.35
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  // 右（モーメントが磁場の向き）：x = s √(ε + d)
  let rpts = range(0, 61).map(i => { let e = -d + (ef + d) * i / 60; (s * calc.sqrt(e + d), e * sy) })
  line((0, -d * sy), ..rpts, (0, ef * sy), close: true, fill: c.blue.lighten(75%), stroke: none)
  let rtop = range(0, 21).map(i => { let e = ef - d + d * i / 20; (s * calc.sqrt(e + d), e * sy) })
  line((0, (ef - d) * sy), ..rtop, (0, ef * sy), close: true, fill: c.blue.lighten(35%), stroke: none)
  // 左（逆向き）：x = −s √(ε − d)
  let lpts = range(0, 61).map(i => { let e = d + (ef - d) * i / 60; (-s * calc.sqrt(e - d), e * sy) })
  line((0, d * sy), ..lpts, (0, ef * sy), close: true, fill: c.orange.lighten(75%), stroke: none)
  let lgap = range(0, 21).map(i => { let e = ef + d * i / 20; (-s * calc.sqrt(e - d), e * sy) })
  line((0, ef * sy), ..lgap, (0, (ef + d) * sy), close: true, fill: none, stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  // 曲線
  curve(u => (s * u, (u * u - d) * sy), 0, calc.sqrt(1.3 + d), n: 80, stroke: 1.0pt + c.blue)
  curve(u => (-s * u, (u * u + d) * sy), 0, calc.sqrt(1.3 - d), n: 80, stroke: 1.0pt + c.orange)
  curve(u => (s * u, u * u * sy), 0, calc.sqrt(1.3), n: 60, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(u => (-s * u, u * u * sy), 0, calc.sqrt(1.3), n: 60, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 軸とフェルミエネルギー
  line((0, -0.5), (0, 1.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.45 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$epsilon$])
  line((-1.9, ef * sy), (1.9, ef * sy), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  content((1.95, ef * sy), anchor: "west", lab(size: 7.5pt, fill: c.red)[$epsilon_"F"$])
  // ずれの矢印
  line((0.62, 0), (0.62, -d * sy), stroke: 0.5pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.3))
  content((0.69, -d * sy / 2), anchor: "west", lab(size: 8pt)[$mu_"B" B$])
  line((-0.62, 0), (-0.62, d * sy), stroke: 0.5pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.3))
  content((-0.69, d * sy / 2), anchor: "east", lab(size: 8pt)[$mu_"B" B$])
  content((1.72, 1.32 * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[磁場の向き])
  content((-1.72, 1.32 * sy), anchor: "east", lab(size: 7pt, fill: c.orange)[逆向き])
})

#opener(no: 1, title: [原子と電子の磁性], subtitle: [磁場の中のエネルギーの1#sym.wj;次の項が常磁性、2#sym.wj;次の項が反磁性を生む])

#goals(time: [80〜100分],
  [磁場の中の原子のハミルトニアンを、磁場の1#sym.wj;次の項と2#sym.wj;次の項に分け、それぞれが常磁性と反磁性を生むことを説明できる],
  [角運動量$J$のイオンの磁化率を導き、#strong[有効磁気モーメント]をフントの規則から求め、遷移金属のイオンで軌道角運動量が凍結する理由を説明できる],
  [閉じた殻の原子の#strong[ラーモア反磁性]と、伝導電子の#strong[パウリ常磁性]の磁化率を導き、大きさと温度による変化をくらべられる],
)

#prereq[#box[第22巻第6・7節]（磁化、磁化率）、#box[第37巻第2節]（キュリーの法則）、#box[第41巻第9節]（磁場中のシュレディンガー方程式）、#box[第43巻第6・8節]（ゼーマン効果とランデのg因子、ヘリウム原子）、#box[第44巻第6節]（フントの規則）、#box[第45巻第4節]（縮退フェルミ気体）、#box[第46巻第2・7節]（既約表現、ランデのg因子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第37巻第2節]では、たがいに影響しない磁気モーメント$mu$の集まりの磁化率が、温度に反比例すること（キュリーの法則）を導きました。

そこでは$mu$を与えられた値としました。しかし、実際の物質の多くは反磁性で、磁化率は負です。

また、金属の伝導電子はスピンをもつのに、その磁化率は小さく、温度にほとんどよりません。この節では、磁場の中の原子と電子のエネルギーを量子力学で書き直し、磁気モーメントの大きさがどう決まるか、反磁性がどこから来るか、金属の常磁性がなぜ小さいかを導きます。

#recall(src: [#box[第22巻第6・7節]、#box[第37巻第2節]、#box[第41巻第9節]、#box[第43巻第6・8節]、#box[第44巻第6節]、#box[第45巻第4節]、#box[第46巻第2・7節]])[
  - 磁化と磁化率（#box[第22巻第6・7節]）：単位体積あたりの磁気モーメントが磁化$bold(M)$、$bold(M) = chi_"m" bold(H)$の係数が磁化率です。磁化が小さいときは$bold(B) approx mu_0 bold(H)$です。
  - キュリーの法則（#box[第37巻第2節]）：向きが2~つだけの磁気モーメント$mu$が、1~m³に$n$~個あると、弱い磁場で$chi_"m" = mu_0 n mu^2 slash (k_"B" T)$です。
  - 磁場中のシュレディンガー方程式（#box[第41巻第9節]）：電荷$q$の粒子のハミルトニアンは$(hat(bold(p)) - q bold(A))^2 slash (2 m)$です（電子は$q = -e$）。
  - ゼーマン効果とヘリウム原子（#box[第43巻第6・8節]）：弱い磁場では、角運動量$J$の準位が$E = g_J mu_"B" B m_J$に分かれます（$mu_"B" = e ℏ slash (2 m_e) = 9.27 times 10^(-24)$~J/T）。ランデのg因子は$g_J = 1 + (J (J + 1) + S (S + 1) - L (L + 1)) slash (2 J (J + 1))$です。ヘリウム原子の変分法では、1sの関数の有効核電荷は$27 slash 16$でした。$g_J$の式は、電子がいくつあっても成り立ちます（#box[第46巻第7節]）。
  - フントの規則（#box[第44巻第6節]）：同じ殻の電子は、$S$をできるだけ大きく、次に$L$をできるだけ大きくし、席の半分以下なら$J = abs(L - S)$、半分より多ければ$J = L + S$です。
  - 縮退フェルミ気体（#box[第45巻第4節]）：自由な電子の、体積あたりの状態密度のフェルミエネルギーでの値は$g(epsilon_"F") = 3 n slash (2 epsilon_"F")$です（スピンの2~つの向きをこめて）。
  - 既約表現（#box[第46巻第2節]）：対称性の操作で移り合う状態の組は、その群の表現をつくり、偶然の縮退がなければ、縮退の数は既約表現の次元に等しくなります。
]

#part[磁場の中の原子]

#step(1, [1#sym.wj;次の項と2#sym.wj;次の項])[
  一様な磁場$bold(B)$は、ベクトルポテンシャル$bold(A) = (1 slash 2) bold(B) times bold(r)$で表せます（回転をとると$bold(B)$になり、#h(1.2pt)$nabla dot bold(A) = 0$です）。電子1~つの運動エネルギーは
  $ (hat(bold(p)) + e bold(A))^2 / (2 m_e) = hat(bold(p))^2 / (2 m_e) + e / (2 m_e) (hat(bold(p)) dot bold(A) + bold(A) dot hat(bold(p))) + (e^2 A^2) / (2 m_e) $
  です。$hat(bold(p)) dot bold(A) - bold(A) dot hat(bold(p)) = -ii ℏ nabla dot bold(A) = 0$で、スカラー三重積の入れかえから
  $ bold(A) dot hat(bold(p)) = 1 / 2 (bold(B) times bold(r)) dot hat(bold(p)) = 1 / 2 bold(B) dot (bold(r) times hat(bold(p))) = 1 / 2 bold(B) dot hat(bold(L)) $
  です。スピンの項も足して、原子のすべての電子について和をとると、$z$の向きの磁場$B$では
  $ hat(H) = hat(H)_0 + (mu_"B" B) / ℏ (hat(L)_z + 2 hat(S)_z) + (e^2 B^2) / (8 m_e) sum_i (x_i^2 + y_i^2) $
  です（$hat(L)$、$hat(S)$は全体の角運動量）。$B$の1#sym.wj;次の項は、#box[第43巻第6節]のゼーマン効果の項で、エネルギーを下げる向きに磁気モーメントをそろえます（常磁性）。

  $B$の2#sym.wj;次の項はいつも正で、磁場をかけるとエネルギーが上がる（反磁性）ことを表します。
]

#step(2, [角運動量$J$のイオンの磁化率])[
  殻が埋まりきっていないイオンは、フントの規則で決まる$J$をもちます。磁場の中の$2 J + 1$~個の準位は$E = g_J mu_"B" B m_J$で、磁気モーメントの$z$#sym.wj;成分は$-g_J mu_"B" m_J$です。

  ボルツマン因子で平均すると、$x = g_J mu_"B" B slash (k_"B" T)$として
  $ chevron.l mu_z chevron.r = -g_J mu_"B" (sum_m m ee^(-x m)) / (sum_m ee^(-x m)) $
  です。弱い磁場（$x << 1$）では$ee^(-x m) approx 1 - x m$です。
  $ sum_(m = -J)^J m = 0, quad sum_(m = -J)^J m^2 = (J (J + 1)(2 J + 1)) / 3 $
  を使うと、$chevron.l mu_z chevron.r approx g_J mu_"B" x J (J + 1) slash 3$です。磁化は$M = n chevron.l mu_z chevron.r$なので
  $ chi_"m" = (mu_0 M) / B = (mu_0 n g_J^2 mu_"B"^2 J (J + 1)) / (3 k_"B" T) $
  です。$J = 1 slash 2$、$g_J = 2$では$g_J^2 J (J + 1) = 3$で、#box[第37巻]のキュリーの法則（$mu = mu_"B"$）に戻ります。
]

#definition(title: [定義　有効磁気モーメント])[
  角運動量$J$のイオンの磁化率を、キュリーの法則の形
  $ chi_"m" = (mu_0 n mu_"eff"^2) / (3 k_"B" T), quad mu_"eff" = g_J sqrt(J (J + 1)) thin mu_"B" $
  に書いたときの$mu_"eff"$を、#strong[有効磁気モーメント]（effective magnetic moment）と呼びます。磁化率の温度変化を測ると求まります。
]

#example("read-1",split:false,title: [希土類のイオン])[
  3価のガドリニウムのイオン$"Gd"^(3+)$は、4fの殻（席は14）に電子が7~つあります。フントの規則で、7~つのスピンがすべてそろって$S = 7 slash 2$、$m_l$が$3$から$-3$まで1~つずつなので$L = 0$、$J = 7 slash 2$、$g_J = 2$で
  $ mu_"eff" = 2 sqrt(7 / 2 dot 9 / 2) thin mu_"B" approx 7.94 mu_"B" $
  です。$"Nd"^(3+)$（4fに3~つ）では$S = 3 slash 2$、$L = 3 + 2 + 1 = 6$、席の半分以下なので$J = L - S = 9 slash 2$、$g_J = 8 slash 11$で、$mu_"eff" approx 3.62 mu_"B"$です。どちらも、測った値（約$8.0 mu_"B"$と$3.5 mu_"B"$）とよく合います。

  4fの殻は外側の5sと5pの殻の内側にあって、まわりのイオンの影響をほとんど受けず、自由なイオンと同じ$J$をもちます（図1.1）。
]

#zu("1.1", fig11, [3価の希土類のイオン（4fの電子$n$~個）の有効磁気モーメントを、フントの規則で求めた値。$n = 7$（Gd）で$L = 0$、$n = 9$・10（Dy・Ho）で最大。SmとEuでは、すぐ上の$J$の準位が近く、測った値は約1.5と3.4になる。])

#step(3, [遷移金属のイオンで軌道角運動量が凍結する理由])[
  $"Cr"^(3+)$（3dに3~つ）では、フントの規則で$S = 3 slash 2$、$L = 3$、$J = 3 slash 2$、$g_J = 2 slash 5$なので、$mu_"eff" = 0.77 mu_"B"$になるはずです。ところが、測った値は約$3.8 mu_"B"$で、スピンだけの値$2 sqrt(S (S + 1)) thin mu_"B" = 3.87 mu_"B"$に近いのです。

  3dの殻はイオンのいちばん外側にあり、まわりのイオンがつくる電場（結晶の場）の効果が、スピン軌道相互作用より大きくなります。

  5~つのd軌道は、結晶の対称性の群の既約表現に分かれ、いくつかのエネルギーの組になります（#box[第46巻第2節]）。

  $"Cr"^(3+)$では、3~つの電子がスピンをそろえて低い3~つの軌道に1~つずつ入り、イオンの状態の空間の部分は縮退しません。

  磁場がなければハミルトニアンは実なので、$psi$が解なら$psi^*$も同じ準位の解で、縮退がなければ$psi$は実の関数にとれます。そのとき
  $ chevron.l hat(L)_z chevron.r = -ii ℏ integral psi (partial psi) / (partial phi) dif V = -(ii ℏ) / 2 integral (partial psi^2) / (partial phi) dif V = 0 $
  です（$phi$について1周すると$psi^2$は元に戻るので、積分は0）。軌道の角運動量の期待値が消え、磁気モーメントはスピンだけに由来します。

  これを軌道角運動量の凍結（quenching）と呼びます。
]

#part[反磁性と、伝導電子の常磁性]

#step(4, [閉じた殻の原子の反磁性])[
  殻がすべて埋まった原子（希ガスや、多くのイオン）では$L = S = 0$で、1#sym.wj;次の項は消えます。残るのは2#sym.wj;次の項で、球対称な状態では$chevron.l x^2 chevron.r = chevron.l y^2 chevron.r = chevron.l z^2 chevron.r = chevron.l r^2 chevron.r slash 3$なので、エネルギーの増え方は
  $ Delta E = (e^2 B^2) / (8 m_e) sum_i chevron.l x_i^2 + y_i^2 chevron.r = (e^2 B^2) / (12 m_e) sum_i chevron.l r_i^2 chevron.r $
  です。磁気モーメントは$mu_z = -partial Delta E slash partial B = -(e^2 B slash (6 m_e)) sum_i chevron.l r_i^2 chevron.r$で、磁場と逆向きです。1~m³に$n$~個の原子では
  $ chi_"m" = -(mu_0 n e^2) / (6 m_e) sum_i chevron.l r_i^2 chevron.r $
  で、負で温度によりません。電子の軌道が広いほど大きくなります。
]

#definition(title: [定義　ラーモア反磁性])[
  磁場の2#sym.wj;乗の項によって、原子の電子の運動が磁場を打ち消す向きの磁気モーメントを生むことを、#strong[ラーモア反磁性]（Larmor diamagnetism）と呼びます。

  どの原子にもありますが、永久の磁気モーメントをもつ原子では、常磁性に隠れます。
]

#example("read-2",split:false,title: [ヘリウムの気体])[
  ヘリウム原子の2~つの電子を、#box[第43巻第8節]の、有効核電荷$Z' = 27 slash 16$の1sの関数で表します。

  水素のような1sの状態では$chevron.l r^2 chevron.r = 3 a_0^2 slash Z'^2$（$a_0$はボーア半径。#box[第43巻第4節]）なので
  $ chevron.l r^2 chevron.r = (3 times (0.0529 "nm")^2) / (27 slash 16)^2 approx 2.95 times 10^(-3) space "nm"^2 $
  です。2~つの電子の和は$5.90 times 10^(-21) space "m"^2$です。0 °C、1気圧の気体（1~m³に$2.69 times 10^25$~個）では
  $ chi_"m" = -(mu_0 n e^2) / (6 m_e) sum_i chevron.l r_i^2 chevron.r approx -1.59 times 10^11 space "m"^(-2) med times 5.90 times 10^(-21) space "m"^2 med approx -9.4 times 10^(-10) $
  で、測った値（約$-1.1 times 10^(-9)$）と1#sym.wj;割あまりのちがいで合います。
]

#step(5, [伝導電子のパウリ常磁性])[
  金属の伝導電子は、スピンの磁気モーメント$mu_"B"$をもちます。磁場をかけると、磁気モーメントが磁場の向きの電子のエネルギーは$mu_"B" B$だけ下がり、逆向きの電子は$mu_"B" B$だけ上がります。

  それぞれの向きの状態密度は$g(epsilon) slash 2$です。電子は、どちらの向きも同じフェルミエネルギーまで埋まるように移るので、磁場の向きの電子が、逆向きより
  $ n_arrow.t - n_arrow.b = 2 times g(epsilon_"F") / 2 times mu_"B" B = g(epsilon_"F") mu_"B" B $
  だけ多くなります（図1.2）。$n_arrow.t$、$n_arrow.b$は、磁気モーメントが磁場の向きの電子と、逆向きの電子の数密度です。

  磁化は$M = mu_"B" (n_arrow.t - n_arrow.b)$なので
  $ chi_"m" = mu_0 mu_"B"^2 g(epsilon_"F") = (3 mu_0 n mu_"B"^2) / (2 epsilon_"F") $
  で、正で温度によりません。向きを変えられるのは、フェルミエネルギーのすぐ近くの電子だけなので、すべての電子が自由に向きを変えるキュリーの法則の$mu_0 n mu_"B"^2 slash (k_"B" T)$の、$(3 slash 2)(k_"B" T slash epsilon_"F")$~倍しかありません。
]

#definition(title: [定義　パウリ常磁性])[
  伝導電子のスピンの磁気モーメントが、パウリの排他原理のもとで磁場の向きに少しだけそろうことで生じる、温度によらない常磁性を、#strong[パウリ常磁性]（Pauli paramagnetism）と呼びます。
]

#zu("1.2", fig12, [パウリ常磁性。縦はエネルギー、右は磁気モーメントが磁場の向きの電子、左は逆向きの電子の状態密度（破線は磁場のないとき）。磁場で右は$mu_"B" B$下がり、左は上がる。どちらも同じ$epsilon_"F"$まで埋まるので、右の電子が濃い部分だけ多く、左は点線の部分だけ少ない。ずれは大きく描いた。])

#readeq[
  - #strong[符号]：1#sym.wj;次の項は常磁性（$chi_"m" > 0$）、2#sym.wj;次の項は反磁性（$chi_"m" < 0$）を生みます。
  - #strong[温度]：永久の磁気モーメントの常磁性は$1 slash T$で変わり、ラーモア反磁性とパウリ常磁性は温度によりません。
  - #strong[大きさ]：室温で、イオンの常磁性は$10^(-3)$ほど、パウリ常磁性は$10^(-5)$ほど、固体のラーモア反磁性は$-10^(-5)$ほどです。
]

#stuck[
  #qa(
    [電子はどれもスピンと軌道の角運動量をもつのに、閉じた殻の原子は、なぜ常磁性にならないのですか。],
    [埋まった殻では、$m_l$と$m_s$のすべての状態に電子が1~つずつ入り、$L$も$S$も0になります。この状態に、1#sym.wj;次の項の$hat(L)_z + 2 hat(S)_z$をかけると0になるので、残るのは2#sym.wj;次の反磁性の項だけです。],
  )
]

#misread[
  「反磁性は、反磁性体と呼ばれる特別な物質だけがもつ性質」というのは誤りです。2#sym.wj;次の項はどの原子にもあり、すべての物質がラーモア反磁性をもちます。

  常磁性の物質では、それより大きな常磁性に隠れているだけです。
]

#summary[弱い磁場で、独立なイオンの磁化率はキュリーの法則に従い、$mu_"eff" = g_J sqrt(J (J + 1)) thin mu_"B"$です。\ 閉じた殻のラーモア反磁性と縮退した電子のパウリ常磁性は、この近似では温度によりません。]

#exercise("E1-0", [2~種類のイオンを含む塩],kind:[例題])[
互いに作用しないイオンが同数ずつ2~種類あります。有効磁気モーメントはそれぞれ$2 mu_"B"$と$4 mu_"B"$です。弱い磁場でキュリーの法則に従うとき、全イオンを同じ1~種類とみなして磁化率から求めた有効磁気モーメントはどれだけですか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  イオンの有効磁気モーメントを求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$"Fe"^(3+)$（3dに5~つ）、$"Ce"^(3+)$（4fに1~つ）、$"Ho"^(3+)$（4fに10）の$S$、$L$、$J$、$g_J$と、$mu_"eff"$を求めなさい。],
    [(2)　$sum_(m = -J)^J m^2 = J (J + 1)(2 J + 1) slash 3$を、$J = 1$と$J = 3 slash 2$で確かめなさい。],
    [(3)　4fの殻に電子が7~個ある3価のガドリニウムイオンを1~m³あたり$1.0 times 10^28$~個含む塩の、300~Kでの磁化率を求めなさい。],
    [(4)　軌道角運動量が3dのイオンで凍結しやすく、4fのイオンで凍結しにくい理由を説明しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  ラーモア反磁性を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(A) = (1 slash 2) bold(B) times bold(r)$の回転が$bold(B)$になり、発散が0であることを確かめなさい。],
    [(2)　$z$の向きの磁場で、$(bold(B) times bold(r))^2 = B^2 (x^2 + y^2)$を示しなさい。],
    [(3)　半径0.10~nmほどの軌道の電子1~つで、1~Tの磁場の2#sym.wj;次の項のエネルギーと、1#sym.wj;次の項のエネルギー$mu_"B" B$の比を見積もりなさい。],
  )
]

#exercise("s1.3", [1.3])[
  パウリ常磁性を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ナトリウム（$n = 2.53 times 10^28 space "m"^(-3)$、$epsilon_"F" = 3.14$~eV）のパウリ常磁性の磁化率を求めなさい。],
    [(2)　同じ数の自由なスピンがキュリーの法則に従うとしたときの、300~Kの磁化率を求め、(1)との比が$(3 slash 2)(k_"B" T slash epsilon_"F")$になることを確かめなさい。],
    [(3)　イオンをふくむ金属の磁化率から、温度によらないパウリ常磁性とラーモア反磁性を除いて、イオンの常磁性だけを取り出すには、どうすればよいですか。],
  )
]

#deepdive[
  古典的な統計力学で磁場の中の電荷の運動を扱うと、磁化はいつも0になります（ボーア-ファン・リューエンの定理）。

  磁性は量子力学の現象です。伝導電子の軌道の運動も、ランダウ準位（#box[第41巻第9節]「磁場中の荷電粒子」）に分かれることから反磁性を生み、自由な電子ではパウリ常磁性の$-1 slash 3$~倍になります（ランダウ反磁性）。

  この定理とランダウ反磁性は、この巻では導きません。#box[第4節]の超伝導体は、磁化率が$-1$の完全な反磁性体です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([磁場の中のハミルトニアンを1#sym.wj;次と2#sym.wj;次の項に分け、常磁性と反磁性の起こりを説明できる], [ステップ1、式を読む、手が止まりやすいところ、確認問題1.2(1)(2)]),
  ([イオンの磁化率と有効磁気モーメントを求め、軌道角運動量が凍結する理由を説明できる], [ステップ2・3、定義（有効磁気モーメント）、#study-ref("read-1")[解説例「希土類のイオン」]、図1.1、確認問題1.1]),
  ([ラーモア反磁性とパウリ常磁性の磁化率を導き、大きさと温度による変化をくらべられる], [ステップ4・5、定義（ラーモア反磁性・パウリ常磁性）、#study-ref("read-2")[解説例「ヘリウムの気体」]、図1.2、よくある誤解、確認問題1.2(3)・1.3]),
)

#nextsec([第2節　強磁性])[
  電子のスピンどうしが交換相互作用でそろい、磁場がなくても磁化が生じる強磁性を、平均場近似で調べます。
]
]
