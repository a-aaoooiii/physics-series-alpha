#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：水素の 1s の超微細構造。F = 1（3つの状態、+Aℏ²/4）と F = 0（1つ、−3Aℏ²/4）。間隔 Aℏ² ≈ 5.9~μeV（1420~MHz、21~cm）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.6
  line((0, 0), (1.6, 0), stroke: 1.2pt + c.sub)
  content((0.8, 0.12), anchor: "south", lab(size: 7pt, fill: c.sub)[1s#sub[1/2]])
  line((1.6, 0), (2.6, 0.25 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((1.6, 0), (2.6, -0.75 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((2.6, 0.25 * sy), (4.4, 0.25 * sy), stroke: 1.2pt + c.blue)
  line((2.6, -0.75 * sy), (4.4, -0.75 * sy), stroke: 1.2pt + c.blue)
  content((4.5, 0.25 * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[$F = 1$（3つの状態）　$+A ℏ^2 slash 4$])
  content((4.5, -0.75 * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[$F = 0$（1つの状態）　$-3 A ℏ^2 slash 4$])
  line((3.5, 0.25 * sy - 0.04), (3.5, -0.75 * sy + 0.04), stroke: 0.7pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
  content((3.4, -0.25 * sy), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$A ℏ^2$])
  content((3.6, -0.25 * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[1420~MHz（21~cm）])
  line((2.6, 0), (4.4, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

// 図2.2：磁場の中の水素の 1s の4つの状態（陽子の磁気モーメントの項は省く）。縦は E/(Aℏ²)、横は B（T）。
// b = g_e μ_B/(2Aℏ²) ≈ 9.85 /T。m_F = ±1：1/4 ± bB。m_F = 0：−1/4 ± √(1/4 + (bB)²)。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 36.0
  let sy = 0.9
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 9.85
  line((0, -2.0 * sy), (0, 2.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0.158 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.158 * sx + 0.06, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$B$（T）])
  content((0, 2.1 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[$E slash (A ℏ^2)$])
  line((0.05 * sx, -0.05), (0.05 * sx, 0.05), stroke: st)
  for x in (0.10, 0.15) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  for y in (-1, 1) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#y])
  }
  let n = 60
  let curve(f, col, dsh) = line(..range(0, n + 1).map(i => { let x = 0.15 * i / n; (x * sx, f(x) * sy) }), stroke: (paint: col, thickness: 1.0pt, dash: dsh))
  curve(x => 0.25 + b * x, c.blue, none)
  curve(x => 0.25 - b * x, c.blue, "dashed")
  curve(x => -0.25 + calc.sqrt(0.25 + calc.pow(b * x, 2)), c.orange, none)
  curve(x => -0.25 - calc.sqrt(0.25 + calc.pow(b * x, 2)), c.orange, "dashed")
  line((0.0508 * sx, -1.9 * sy), (0.0508 * sx, 1.9 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.0508 * sx + 0.05, 1.85 * sy), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$g_e mu_"B" B = A ℏ^2$])
  content((0.15 * sx + 0.05, (0.25 + b * 0.15) * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$m_F = 1$])
  content((0.15 * sx + 0.05, (0.25 - b * 0.15) * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$m_F = -1$])
  content((0.15 * sx + 0.05, (-0.25 + calc.sqrt(0.25 + calc.pow(b * 0.15, 2))) * sy - 0.12), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$m_F = 0$])
  content((0.15 * sx + 0.05, (-0.25 - calc.sqrt(0.25 + calc.pow(b * 0.15, 2))) * sy + 0.12), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$m_F = 0$])
  content((-0.12, 0.25 * sy + 0.1), anchor: "east", lab(size: 7.5pt, fill: c.blue)[$F = 1$])
  content((-0.12, -0.75 * sy + 0.08), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$F = 0$])
})

#opener(no: 2, title: [超微細構造], subtitle: [原子核の小さな磁石が、電子の準位をさらに細かく分ける])

#goals(time: [80〜100分],
  [原子核の磁気モーメントを核磁子で表し、電子の磁気モーメントよりずっと小さいことを説明できる],
  [s状態の電子が原子核の磁気モーメントから受ける相互作用を、一様に磁化した球の磁場から導ける],
  [電子と原子核の角運動量を合成した$F$で#strong[超微細構造]の準位を求め、水素の21~cmの電波の振動数を導ける],
)

#prereq[#box[第1節]（微細構造）、#box[第42巻第1・3・5節]（スピンの磁気モーメント、磁気回転比、角運動量の合成）、#box[第19巻第10節]（磁気双極子）、#box[第22巻第7節]（一様に磁化した球）、#box[第41巻第7節]（水素原子の波動関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]の微細構造で、水素の1sは1~つの準位1s#sub[1/2]のままでした。ところが、もっと細かく見ると、1sもさらに2~つに分かれています。

その間隔の振動数は約1420~MHz、波長は約21~cmで、宇宙の水素の雲から届くこの電波は、銀河の形を調べる大切な手がかりです（#box[第42巻第5節]の角運動量の合成）。

原因は、原子核（陽子）もスピンと磁気モーメントをもち、それが電子のスピンと相互作用することです。

この節では、その相互作用の大きさを、原子核を小さな磁石とみて導き、21~cmの値を計算で確かめます。

#recall(src: [#box[第1節]、#box[第42巻第1・3・5節]、#box[第19巻第10節]、#box[第22巻第7節]、#box[第41巻第7節]])[
  - スピンの磁気モーメント（#box[第42巻第1・3節]）：電子のスピンの磁気モーメントは$hat(bold(mu))_e = -g_e mu_"B" hat(bold(S)) slash ℏ$（$g_e approx 2.002$、$mu_"B" = e ℏ slash (2 m_e)$）です。陽子の磁気回転比は$gamma = 2.675 times 10^8$~#box[rad/(s·T)]で、磁気モーメントは$gamma hat(bold(S))$でした。
  - 角運動量の合成（#box[第42巻第5節]）：大きさ$1 slash 2$の2~つのスピンを合成すると、合計の大きさが1の3~重項（3~つの状態）と0の1~重項（1~つ）です。$hat(bold(S))_1 dot hat(bold(S))_2 = (hat(S)^2 - hat(S)_1^2 - hat(S)_2^2) slash 2$は、3~重項で$ℏ^2 slash 4$、1~重項で$-3 ℏ^2 slash 4$です。
  - 磁気双極子（#box[第19巻第10節]）：磁気モーメント$bold(m)$が離れた点につくる磁場は
    $ bold(B) = mu_0 / (4 pi) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) / r^3 $
    です。磁場$bold(B)$の中の磁気モーメント$bold(mu)$のエネルギーは$-bold(mu) dot bold(B)$です。
  - 一様に磁化した球（#box[第22巻第7節]）：磁化$bold(M)$で一様に磁化した球の中の磁場は、一様で$bold(B) = (2 slash 3) mu_0 bold(M)$です。
  - 水素原子の波動関数（#box[第41巻第7節]）：1sは$psi_(1 0 0) = ee^(-r slash a_0) slash sqrt(pi a_0^3)$で、原子核の位置での確率密度は$abs(psi(bold(0)))^2 = 1 slash (pi a_0^3)$です。
]

#part[原子核の磁気モーメント]

#step(1, [原子核のスピンと核磁子])[
  陽子や中性子、それらでできた原子核の多くも、核スピン（nuclear spin）と呼ぶスピン$hat(bold(I))$をもちます（炭素12のように$I = 0$のものもあります）。

  陽子は$I = 1 slash 2$です。原子核の磁気モーメントを、電子のボーア磁子の$m_e$を陽子の質量$m_p$にかえた
  $ mu_"N" = (e ℏ) / (2 m_p) = mu_"B" m_e / m_p approx 5.05 times 10^(-27) "J/T" $
  を単位にして
  $ hat(bold(mu))_I = g_I mu_"N" hat(bold(I)) / ℏ $
  と書きます。$mu_"N"$を核磁子（nuclear magneton）、$g_I$を原子核のg因子と呼びます。

  陽子では$g_p approx 5.586$で、磁気モーメントはスピンと同じ向きです（磁気回転比は$g_p mu_"N" slash ℏ approx 2.675 times 10^8$~#box[rad/(s·T)]で、#box[第42巻]の値と同じです）。

  $m_p slash m_e approx 1836$なので、原子核の磁気モーメントは、電子の磁気モーメントの1000分の1ほどの大きさです（陽子では約660分の1）。
]

#step(2, [相互作用の大きさの見積もり])[
  陽子の磁気モーメント$mu_p = (g_p slash 2) mu_"N" approx 1.41 times 10^(-26)$~J/Tが、ボーア半径$a_0$の距離につくる磁場は、およそ
  $ mu_0 / (4 pi) mu_p / a_0^3 approx 10^(-7) times (1.41 times 10^(-26)) / (5.29 times 10^(-11))^3 "T" med approx 9.5 times 10^(-3) "T" $
  です。電子の磁気モーメントがこの磁場から受けるエネルギーは、#box[第1節]の微細構造（$10^(-4)$~eVの程度）よりずっと小さい$5.5 times 10^(-7)$~eV（$mu_"B" times 9.5 times 10^(-3)$~T）ほどです。
]

#part[s状態での相互作用]

#step(3, [外の磁場は、向きについて平均すると0])[
  1sの電子は、原子核のまわりに球対称に広がっています。原子核の外の点での双極子の磁場を、$r$を決めて向きについて平均します。

  $hat(bold(r))$の成分の積の平均は、$x$、$y$、$z$がどれも同じなので$chevron.l hat(r)_i hat(r)_j chevron.r = delta_(i j) slash 3$です（$hat(r)_x^2 + hat(r)_y^2 + hat(r)_z^2 = 1$から、2#sym.wj;乗の平均はそれぞれ$1 slash 3$。$hat(r)_x hat(r)_y$などは、正と負が打ち消して0）。よって
  $ chevron.l 3 (bold(m) dot hat(bold(r))) hat(r)_i - m_i chevron.r = 3 sum_j m_j chevron.l hat(r)_j hat(r)_i chevron.r - m_i = m_i - m_i = 0 $
  で、原子核の外の磁場は、球対称な電子にとっては平均して0です。残るのは、原子核の中の磁場だけです。
]

#step(4, [原子核の中の磁場])[
  原子核を、半径$R$（$10^(-15)$~mほど）の、一様に磁化した小さな球とみなします。磁化は$bold(M) = bold(mu)_I slash (4 pi R^3 slash 3)$で、中の磁場は$(2 slash 3) mu_0 bold(M)$です。

  $R$は$a_0$よりずっと小さいので、電子の確率密度は原子核の中でほぼ一定の$abs(psi(bold(0)))^2$で、電子が原子核の中にいる確率は$abs(psi(bold(0)))^2 times 4 pi R^3 slash 3$です。電子が感じる磁場の平均は
  $ chevron.l bold(B) chevron.r = 2 / 3 mu_0 bold(mu)_I / (4 pi R^3 slash 3) times abs(psi(bold(0)))^2 (4 pi R^3) / 3 = (2 mu_0) / 3 abs(psi(bold(0)))^2 bold(mu)_I $
  で、原子核の大きさ$R$によりません。原子核の位置に確率密度をもつs状態の電子だけが、この磁場を感じます。

  この形の相互作用を、接触相互作用（contact interaction）と呼びます。
]

#step(5, [超微細構造のハミルトニアン])[
  電子の磁気モーメント$hat(bold(mu))_e = -g_e mu_"B" hat(bold(S)) slash ℏ$が、ステップ4の磁場の中でもつエネルギーは
  $ hat(H)_"hf" = -hat(bold(mu))_e dot chevron.l bold(B) chevron.r = (2 mu_0) / 3 abs(psi(bold(0)))^2 g_e mu_"B" g_I mu_"N" (hat(bold(S)) dot hat(bold(I))) / ℏ^2 = A hat(bold(I)) dot hat(bold(S)) $
  です。ここで
  $ A = (2 mu_0) / (3 ℏ^2) g_e mu_"B" g_I mu_"N" abs(psi(bold(0)))^2 $
  とおきました。陽子では$g_p > 0$なので$A > 0$で、電子と陽子のスピンが同じ向きのとき、エネルギーが高くなります（電子の磁気モーメントはスピンと逆向きなので、2~つの磁気モーメントが逆向きになるからです）。
]

#definition(title: [定義　超微細構造])[
  原子核のスピンにともなう磁気モーメントと、電子の相互作用によって、原子のエネルギー準位が、微細構造よりさらに細かく分かれることを、#strong[超微細構造]（hyperfine structure）と呼びます。

  準位は、原子核のスピン$hat(bold(I))$と電子の角運動量$hat(bold(J))$を合成した全角運動量$hat(bold(F)) = hat(bold(I)) + hat(bold(J))$の大きさ$F$で区別されます。
]

#part[水素の21~cmの電波]

#step(6, [合成した角運動量$F$で分ける])[
  水素の1sでは、電子は$J = S = 1 slash 2$（この節では、多電子の原子と同じく、#box[第1節]の$j$と$m_s$を大文字の$J$、$m_S$で書きます）、陽子は$I = 1 slash 2$なので、$F = 1$（3~つの状態）と$F = 0$（1~つの状態）です。

  $hat(bold(F)) = hat(bold(I)) + hat(bold(S))$の2#sym.wj;乗から
  $ hat(bold(I)) dot hat(bold(S)) = 1 / 2 (hat(F)^2 - hat(I)^2 - hat(S)^2) $
  で、$F$を決めた状態では$(ℏ^2 slash 2)(F (F + 1) - 3 slash 2)$です。エネルギーは
  $ F = 1 : + (A ℏ^2) / 4, quad F = 0 : -(3 A ℏ^2) / 4 $
  で、間隔は$A ℏ^2$です（図2.1）。3~つの状態と1~つの状態の重みつきの平均は$3 times 1 slash 4 - 3 slash 4 = 0$で、重心は動きません。
]

#zu("2.1", fig21, [水素の1sの超微細構造。1s#sub[1/2]が、$F = 1$（3~つの状態）と$F = 0$（1~つの状態）に分かれる。点線はもとの高さで、状態の数で重みをつけた平均は動かない。])

#step(7, [21~cmを計算する])[
  1sの$abs(psi(bold(0)))^2 = 1 slash (pi a_0^3)$を入れると、間隔は
  $ A ℏ^2 = (2 mu_0 g_e mu_"B" g_p mu_"N") / (3 pi a_0^3) $
  です。$g_e = 2.002$、$mu_"B" = 9.274 times 10^(-24)$~J/T、$g_p = 5.586$、$mu_"N" = 5.051 times 10^(-27)$~J/T、$a_0 = 5.292 times 10^(-11)$~mを入れると
  $ A ℏ^2 &approx (2 times 4 pi times 10^(-7) times 1.857 times 10^(-23) times 2.821 times 10^(-26)) / (3 pi times 1.482 times 10^(-31)) "J" \
  &approx 9.43 times 10^(-25) "J" med approx 5.88 times 10^(-6) "eV" $
  です。振動数と波長は
  $ nu = (A ℏ^2) / h approx 1.42 times 10^9 "Hz", quad lambda = c / nu approx 0.211 "m" $
  で、21~cmの電波です。測った値1420.4~MHzとは0.2%ほどしか違いません（残りの差は、陽子も少し動くことなどによる補正です）。

  ステップ2の見積もりより1~桁大きいのは、係数$8 slash 3$と、$g_e approx 2$、$g_p mu_"N" = 2 mu_p$の分です。
]

#theorem(title: [定理　水素の1sの超微細構造])[
  水素の1sの準位は、電子と陽子のスピンの合成$F = 1$、$F = 0$に分かれ、間隔は
  $ Delta E = A ℏ^2 = (2 mu_0 g_e mu_"B" g_p mu_"N") / (3 pi a_0^3) approx 5.9 times 10^(-6) "eV" $
  で、振動数1420~MHz（波長21~cm）の電磁波に当たります。
]

#readeq[
  - #strong[大きさの順]：ボーアの準位（10~eVの程度）、微細構造（その$alpha^2$~倍ほどで$10^(-4)$~eVの程度）、超微細構造（$10^(-6)$〜$10^(-5)$~eVの程度）の順に小さくなります。超微細構造が小さいのは、原子核の磁気モーメントが電子の1000分の1ほどしかないためです。
  - #strong[s状態だけ]：接触相互作用は$abs(psi(bold(0)))^2$に比例するので、原子核の位置で0になる$l >= 1$の状態では0です。$l >= 1$では、原子核の外の双極子の磁場と軌道の運動による、もっと小さな超微細構造が残ります。
  - #strong[遷移の遅さ]：$F = 1$と$F = 0$はどちらも1sなので電気双極子の遷移は許されず（#box[第44巻第3節]）、ずっと遅い磁気双極子の遷移です。振動数も小さいので、ひとつの原子が光を出すまでに平均で約1000万年かかります（この巻では計算しません）。それでも、宇宙には水素がとても多いので、電波として観測できます。
]

#step(8, [ほかの原子と、時間の標準])[
  電子の角運動量が$J$、原子核のスピンが$I$のときも、s状態の電子1~つが外側にある原子（アルカリ原子）では$hat(H)_"hf" = A hat(bold(I)) dot hat(bold(J))$の形になり、$F$は$abs(I - J)$から$I + J$までです。

  $F$の準位のエネルギーは$(A ℏ^2 slash 2)(F (F + 1) - I (I + 1) - J (J + 1))$なので、となり合う準位の間隔は
  $ E(F) - E(F - 1) = (A ℏ^2) / 2 (F (F + 1) - (F - 1) F) = A ℏ^2 F $
  で、$F$に比例します。これを、間隔の規則（interval rule）と呼びます。
]

#example("read-2",split:false,title: [セシウムの原子時計])[
  セシウム133は$I = 7 slash 2$で、いちばん低い状態は6s#sub[1/2]（$J = 1 slash 2$）なので、$F = 3$と$F = 4$に分かれます。

  間隔は$A ℏ^2 times 4$で、その振動数は、ちょうど
  $ nu_"Cs" = 9 thin 192 thin 631 thin 770 "Hz" $
  と決められています。1~秒は、この電磁波が9 192 631 770~回振動する時間として定義されています（1967~年から）。

  間隔の規則から$A ℏ^2 = h times 2.298$~GHzで、水素の値（$h times 1.42$~GHz）より大きいのは、原子核の電荷が大きく、外側の6sの電子も原子核の近くで大きな確率密度をもつからです。
]

#step(9, [磁場をかけると])[
  水素の1sに、$z$の向きの磁場$B$をかけます。陽子の磁気モーメントの項は電子の約1/660なので省くと、ハミルトニアンは$A hat(bold(I)) dot hat(bold(S)) + (g_e mu_"B" B slash ℏ) hat(S)_z$です。

  電子と陽子のスピンの$z$#sym.wj;成分で決まる4~つの状態$|m_S, m_I chevron.r$を使い（$hat(F)_z = hat(I)_z + hat(S)_z$の量子数は$m_F = m_S + m_I$）、$hat(bold(I)) dot hat(bold(S)) = hat(I)_z hat(S)_z + (hat(I)_+ hat(S)_- + hat(I)_- hat(S)_+) slash 2$と書きます（スピン$1 slash 2$の昇降演算子は$hat(S)_+ lr(|arrow.b chevron.r) = ℏ lr(|arrow.t chevron.r)$、$hat(S)_- lr(|arrow.t chevron.r) = ℏ lr(|arrow.b chevron.r)$で、ほかは0。#box[第42巻第5節]）。

  $lr(|arrow.t arrow.t chevron.r)$と$lr(|arrow.b arrow.b chevron.r)$は、昇降演算子の項で0になるので、そのまま固有状態で
  $ E = (A ℏ^2) / 4 plus.minus (g_e mu_"B" B) / 2 quad (m_F = plus.minus 1) $
  です。#h(1.2pt)$lr(|arrow.t arrow.b chevron.r)$と$lr(|arrow.b arrow.t chevron.r)$は、昇降演算子の項で互いに移り合い（行列要素は$A ℏ^2 slash 2$）、2#sym.wj;行2#sym.wj;列の行列の固有値として
  $ E = -(A ℏ^2) / 4 plus.minus sqrt(((A ℏ^2) / 2)^2 + ((g_e mu_"B" B) / 2)^2) quad (m_F = 0) $
  です（ブライト-ラビの式。確認問題2.3）。$B = 0$では$F = 1$の3~つと$F = 0$の1~つにもどり、強い磁場では、電子のスピンの向きで2~組に分かれます（図2.2）。

  2~つの効果が同じ程度になるのは$g_e mu_"B" B approx A ℏ^2$、つまり$B approx 0.05$~Tです。
]

#zu("2.2", fig22, [磁場の中の水素の1sの4~つの準位（陽子の磁気モーメントの項は省いた）。縦はエネルギーを$A ℏ^2$で割ったもの。弱い磁場では$F = 1$の3~つが等しい間隔で分かれ、強い磁場では電子のスピンの向きで2~組に分かれる。点線は$g_e mu_"B" B = A ℏ^2$（約0.05~T）。])

#stuck[
  #qa(
    [原子核の中の磁場だけで決まるのに、なぜ原子核の大きさによらないのですか。],
    [原子核を小さくすると、磁化$bold(M) = bold(mu)_I slash (4 pi R^3 slash 3)$は$R^3$に反比例して大きくなり、中の磁場も強くなります。一方、電子がその中にいる確率は$R^3$に比例して小さくなります。2~つの効果が打ち消し合い、平均の磁場は$(2 mu_0 slash 3) abs(psi(bold(0)))^2 bold(mu)_I$になります（ステップ4）。],
  )
  #qa(
    [#box[第42巻第5節]の角運動量の合成の$A ℏ^2 = 5.87 times 10^(-6)$~eVは、どこから来たのですか。],
    [この節のステップ7の式です。電子の確率密度が原子核の位置でどれだけあるかと、2~つの磁気モーメントの大きさで決まります。式で計算すると$5.88 times 10^(-6)$~eVで、$5.87 times 10^(-6)$~eVは、測った1420.4~MHzに$h$をかけた値です。],
  )
]

#misread[
  「原子核の磁気モーメントは、陽子1~つでも電子と同じくらいの大きさ」というのは誤りです。磁気モーメントの単位は$e ℏ slash (2 m)$で、質量に反比例します。

  陽子の磁気モーメントは約$2.79 mu_"N"$で、電子の$mu_"B"$の約660分の1です。超微細構造が微細構造よりずっと小さいのは、このためです。
]

#summary[原子核の磁気モーメントは、電子の1000分の1ほどです。\ 水素の1sは、$F = 1$と$F = 0$に21~cmの電波の分だけ分かれます。]

#exercise("E2-0", [超微細構造の重心],kind:[例題])[
核スピン$I=1$と電子の角運動量$J=1 slash 2$を合成します。相互作用のエネルギーは$A [F(F+1)-I(I+1)-J(J+1)] slash 2$で、$A>0$です。2つの準位の間隔を求め、各準位に属する状態の数で重みをつけた平均が分裂前の値に戻ることを確かめてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  核磁子と、相互作用の大きさを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$m_p = 1.673 times 10^(-27)$~kgとして$mu_"N"$を求め、$mu_"B" slash mu_"N"$を答えなさい。],
    [(2)　陽子の磁気モーメントの大きさ$(g_p slash 2) mu_"N"$を求め、電子の$mu_"B"$の何分の1か答えなさい。陽子の磁気回転比$g_p mu_"N" slash ℏ$を求め、#box[第42巻]の値とくらべなさい。],
    [(3)　ステップ3で、$hat(r)_x^2$の向きについての平均が$1 slash 3$になることを、$hat(r)_x = sin theta cos phi$を球面で積分して確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  水素と重水素の超微細構造を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　原子核を半径$R$の一様に磁化した球とみて、s状態の超微細構造の間隔が、$R$によらず$abs(psi(bold(0)))^2$に比例することを示しなさい。水素の2sの波動関数は次の式です。2sの間隔は、1sの何倍ですか。
    $ psi_(2 0 0) = 1 / sqrt(8 pi a_0^3) (1 - r / (2 a_0)) ee^(-r slash (2 a_0)) $],
    [(2)　重水素の原子核（重陽子）は$I = 1$、$g_d approx 0.857$です。1sの$F$の値を答え、間隔の規則から、間隔のエネルギーが$A_d ℏ^2 times 3 slash 2$になることを示しなさい（$A_d$は$g_p$を$g_d$にかえた値）。],
    [(3)　(2)の間隔を振動数で求めなさい（電子の確率密度は水素と同じとします）。],
  )
]

#exercise("s2.3", [2.3])[
  磁場の中の水素の1sを調べます（陽子の磁気モーメントの項は省きます）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$lr(|arrow.t arrow.b chevron.r)$#h(1.2pt)、#h(1.2pt)$lr(|arrow.b arrow.t chevron.r)$（左が電子、右が陽子の$m$）の組で、ハミルトニアンの行列が、対角に$-A ℏ^2 slash 4 plus.minus g_e mu_"B" B slash 2$、非対角に$A ℏ^2 slash 2$をもつことを示し、固有値を求めなさい。],
    [(2)　弱い磁場で、$F = 1$の3~つの準位が$m_F g_e mu_"B" B slash 2$だけずれることを、(1)と$m_F = plus.minus 1$の結果から確かめなさい。$m_F = 0$の2~つの準位は、磁場の何乗に比例してずれますか。],
    [(3)　$B = 0.10$~Tで、4~つの準位を$A ℏ^2$を単位として求めなさい（$g_e mu_"B" slash (A ℏ^2) approx 19.7$~/T）。],
  )
]

#deepdive[
  1951~年、ユーエンとパーセルは、天の川の水素の雲からの21~cmの電波を初めて受けました。

  電波は星間のちりに吸収されにくいので、銀河の渦巻きの腕の形や、銀河の回転の速さ（ドップラー効果から）が調べられ、目に見える星だけでは回転の速さを説明できないこと（暗黒物質の手がかり）にもつながりました。

  原子核のスピンが$I >= 1$で、電子の角運動量も$J >= 1$のときは、原子核の電荷の分布が球からずれていることによる電気4~重極の超微細構造も加わります（重水素の1sのような$J = 1 slash 2$の準位にはありません。重陽子の4~重極モーメントは#box[第56巻第4節]「重陽子」）。

  磁場の中の超微細構造の準位（ステップ9）は、水素メーザーや、磁場で原子を選び分ける実験にも使われます。

  原子時計は、いまではセシウムより高い振動数の光の遷移を使う光格子時計などが、$10^(-18)$の精度に達しています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([原子核の磁気モーメントを核磁子で表し、電子よりずっと小さいことを説明できる], [ステップ1・2、よくある誤解、確認問題2.1(1)(2)]),
  ([s状態の接触相互作用を、一様に磁化した球の磁場から導ける], [ステップ3〜5、手が止まりやすいところ、確認問題2.1(3)・2.2(1)]),
  ([$F$で超微細構造の準位を求め、21~cmの振動数を導ける], [ステップ6〜9、定義、定理、式を読む、#study-ref("read-2")[解説例「セシウムの原子時計」]、図2.1・2.2、確認問題2.2(2)(3)・2.3]),
)

#nextsec([第3節　多電子原子])[
  電子がたくさんある原子を、ほかの電子の平均の場の中の1~つの電子として扱う中心力場近似で調べ、周期表のしくみを量子力学で理解します。
]
]
