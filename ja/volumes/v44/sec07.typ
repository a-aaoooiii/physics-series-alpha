#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：散乱の設定。左から z の向きに入ってくる平面波（縦の線が波の山）と、標的（原点）から外へ広がる球面波（円弧）。
// 散乱角 θ の向きの小さな立体角 dΩ に、検出器を置く。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for i in range(5) {
    let x = -5.2 + i * 0.5
    line((x, -1.2), (x, 1.2), stroke: 0.8pt + c.blue)
  }
  line((-5.5, 0), (4.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((-4.2, 1.3), anchor: "south", lab(size: 8pt, fill: c.blue)[入ってくる平面波$ee^(ii k z)$])
  for r in (0.5, 1.0, 1.5, 2.0, 2.5) {
    circle((0, 0), radius: r, stroke: (paint: c.orange, thickness: 0.7pt))
  }
  circle((0, 0), radius: 0.18, fill: c.ink, stroke: none)
  content((0, -0.725), anchor: "center", lab(size: 8pt)[標的])
  let th = 40deg
  line((0, 0), (3.4 * calc.cos(th), 3.4 * calc.sin(th)), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  let d1 = 3.2
  line((d1 * calc.cos(th - 4deg), d1 * calc.sin(th - 4deg)), (d1 * calc.cos(th + 4deg), d1 * calc.sin(th + 4deg)), stroke: 3pt + c.green)
  content((3.45 * calc.cos(th), 3.45 * calc.sin(th)), anchor: "south-west", lab(size: 8pt, fill: c.green)[検出器（立体角$dif Omega$）])
  arc((0, 0), start: 0deg, stop: 40deg, radius: 0.9, anchor: "origin", stroke: 0.6pt + c.ink)
  content((1.05 * calc.cos(20deg), 1.05 * calc.sin(20deg)), anchor: "west", lab(size: 8pt)[$theta$])
  content((1.9, -2.15), anchor: "north-west", lab(size: 8pt, fill: c.orange)[外へ広がる球面波$f(theta, phi) ee^(ii k r) slash r$])
})

// 図7.2：波束で見た散乱。(a) 散乱の前：波束が標的に近づく。(b) 散乱のあと：まっすぐ進む波束と、外へ広がる球殻の形の散乱波が離れる。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pk(x0, y0, col) = {
    for i in range(5) {
      let x = x0 + (i - 2) * 0.16
      let h = 0.55 * calc.exp(-calc.pow((i - 2) / 1.3, 2))
      line((x, y0 - h), (x, y0 + h), stroke: 0.9pt + col)
    }
  }
  for k in range(2) {
    let x0 = k * 5.6
    line((x0 - 0.2, 0), (x0 + 4.4, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((x0 + 2.2, 0), radius: 0.12, fill: c.ink, stroke: none)
  }
  pk(0.6, 0, c.blue)
  line((1.05, 0.0), (1.5, 0.0), stroke: 0.8pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((2.2, -1.75), anchor: "north", lab(size: 8.5pt)[(a)　散乱の前])
  circle((5.6 + 2.2, 0), radius: 1.5, stroke: (paint: c.orange, thickness: 1.6pt))
  pk(5.6 + 2.2 + 1.5, 0, c.blue)
  content((5.6 + 2.2, 1.6), anchor: "south", lab(size: 8pt, fill: c.orange)[散乱された波])
  content((5.6 + 2.2 + 1.85, 0.3), anchor: "west", lab(size: 8pt, fill: c.blue)[そのまま進む波])
  content((5.6 + 2.2, -1.75), anchor: "north", lab(size: 8.5pt)[(b)　散乱のあと])
})

#opener(no: 7, title: [散乱の設定], subtitle: [入ってくる平面波と、外へ広がる球面波で、散乱を表す])

#goals(time: [70〜90分],
  [遠くの定常状態を、入ってくる平面波と外へ広がる球面波の和で書き、球面波の振幅として#strong[散乱振幅]を定義できる],
  [確率流から、微分断面積が散乱振幅の大きさの2~乗になることを導ける],
  [散乱振幅と断面積を行き来し、その大きさを標的の大きさとくらべられる],
)

#prereq[#box[第7巻]#box[第10節]（立体角、微分断面積）、#box[第11巻]#box[第10節]（球面波）、#box[第38巻]#box[第5節]（確率流）、#box[第6巻]#box[第3節]（換算質量）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子核の大きさ、原子核の中の力、素粒子どうしの力は、どれも直接は見えません。私たちにできるのは、粒子を標的にぶつけ、どの向きにどれだけ飛び散るかを測ることです。

#box[第7巻]では、古典力学で粒子の軌道を追って、散乱の向きの分布（微分断面積）を求めました。量子力学では粒子は軌道をもたないので、散乱を波として扱います。

この節では、そのための舞台を作ります。入ってくる波と散乱された波を分け、散乱された波の振幅から、実験で測られる微分断面積を求めます。

#recall(src: [#box[第7巻]#box[第10節]、#box[第11巻]#box[第10節]、#box[第38巻]#box[第5節]])[
  - 微分断面積（#box[第7巻]#box[第10節]）：単位面積・単位時間あたり$J$~個の粒子が入ってくるとき、向き$(theta, phi)$の立体角$dif Omega$に単位時間に散乱される数を$dif N$とすると、$dif sigma slash upright(d) Omega = upright(d) N slash (J upright(d) Omega)$です。すべての向きの立体角は$4 pi$です。
  - 球面波（#box[第11巻]#box[第10節]）：1~点から広がる波の振れ幅は$1 slash r$で小さくなります。球面を通るエネルギーの流れが、半径によらず一定になるからです。
  - 確率流（#box[第38巻]#box[第5節]）：$bold(j) = (ℏ slash m) op("Im")(psi^* nabla psi)$です。
]

#part[遠くでの波の形]

#step(1, [定常的な散乱の状態])[
  質量$m$、エネルギー$E = ℏ^2 k^2 slash (2 m)$の粒子が、$z$の向きから、原点のまわりにあるポテンシャル$V(bold(r))$に入ってくるとします。

  $V$は遠くでは十分速く0に近づくとします。質量$m_1$、$m_2$の2~つの粒子どうしの散乱も、重心とともに動く座標で見れば、$m$を換算質量$m_1 m_2 slash (m_1 + m_2)$に置きかえた、この問題になります（#box[第6巻]#box[第3節]）。

  時間に依存しないシュレディンガー方程式の解のうち、散乱を表すものを探します。遠くでは$V = 0$なので、$psi$は$(nabla^2 med + med k^2) psi = 0$を満たします。
]

#step(2, [平面波と球面波])[
  入ってくる粒子は平面波$ee^(ii k z)$で表せます。散乱された粒子は、標的から外へ広がる波です。$r > 0$では
  $ nabla^2 ee^(ii k r) / r = 1 / r (dif^2) / (dif r^2) (r ee^(ii k r) / r) = -k^2 ee^(ii k r) / r $
  なので、$ee^(ii k r) slash r$も$(nabla^2 med + med k^2) psi = 0$の解です。時間の因子$ee^(-ii omega t)$（$omega = E slash ℏ$）をかけると$ee^(ii (k r - omega t))$で、外へ広がる波です。#h(1.2pt)$nabla^2$で$f$を向きで微分して出る項は$1 slash r^3$の大きさで遠くでは無視できるので、振幅は向きによって違ってよく、遠くの波は
  $ psi approx ee^(ii k z) + f(theta, phi) ee^(ii k r) / r quad (r -> infinity) $
  の形になります。
]

#definition(title: [定義　散乱振幅])[
  散乱の定常状態が、遠くで$psi approx ee^(ii k z) + f(theta, phi) ee^(ii k r) slash r$の形になるとき、外へ広がる球面波の振幅$f(theta, phi)$を、#strong[散乱振幅]（scattering amplitude）と呼びます。単位は長さです。
]

#zu("7.1", fig71, [散乱の設定。$z$の向きに入ってくる平面波と、標的から外へ広がる球面波。散乱角$theta$の向きの立体角$dif Omega$に、検出器を置く。])

#part[微分断面積]

#step(3, [入ってくる流れと、散乱された流れ])[
  平面波$ee^(ii k z)$の確率流は$ℏ k slash m = v$で、単位面積を単位時間に$v$~個（確率密度1あたり）の粒子が通ります。

  散乱された波$f ee^(ii k r) slash r$の、外向きの確率流は、遠くで$r$で微分すると
  $ j_r = ℏ / m op("Im")(psi^* (partial psi) / (partial r)) approx ℏ / m op("Im")((f^* ee^(-ii k r)) / r (ii k f ee^(ii k r)) / r) = v abs(f)^2 / r^2 $
  です（確認問題7.2）。立体角$dif Omega$の面積は$r^2 dif Omega$なので、単位時間にそこを通る数は$upright(d) N = v abs(f)^2 dif Omega$で、$r$によりません。

  入ってくる流れ$J = v$で割ると、次の定理になります。
]

#theorem(title: [散乱振幅と微分断面積])[
  微分断面積は、散乱振幅の大きさの2~乗です。
  $ (dif sigma) / (dif Omega) = abs(f(theta, phi))^2, quad sigma = integral abs(f)^2 dif Omega $
]

#readeq[
  - #strong[入ってくる波との重なり]：ステップ3では、散乱された波だけの流れを使いました。入ってくる平面波は、ビームの幅の外にはないので、横の向きに置いた検出器には、散乱された波だけが届きます（図7.2）。2~つの波が重なる真正面の向きでは、その干渉が大事になります（#box[第10節]）。
  - #strong[単位]：$abs(f)^2$は面積の単位で、断面積と合います。
]

#zu("7.2", fig72, [波束で見た散乱。散乱のあとでは、そのまま進む波と、外へ広がる散乱された波が、空間の中で分かれる。横に置いた検出器には、散乱された波だけが届く。])

#example("read-8",split:false,title: [遅い中性子と陽子の散乱])[
  エネルギーの低い中性子を陽子（水素の原子核）にぶつけると、重心とともに動く座標で見て、どの向きにも同じ強さで散乱され、断面積は$sigma approx 20$~bです（1~bは$10^(-28)$~m²）。

  $f$が向きによらないとすると、$sigma = 4 pi abs(f)^2$から
  $ abs(f) = sqrt(sigma / (4 pi)) = sqrt((20 times 10^(-28) space "m"^2) / (4 pi)) approx 1.3 times 10^(-14) "m" $
  です。陽子の大きさや核力が届く距離（約$2 times 10^(-15)$~m）より、6~倍ほど大きい値です。古典的な粒子の衝突では、断面積は力が届く範囲の面積ほどにしかなりませんが、量子力学では、その面積をはるかに超えることがあります（#box[第9・10節]）。
]

#stuck[
  #qa(
    [ステップ2で、時間をふくまない定常状態を使うのはなぜですか。散乱は、粒子が来て、ぶつかって、飛び去る、時間の中のできごとではありませんか。],
    [実際の粒子は波束で、時間の中で動きます。けれども、エネルギーの幅が十分せまい波束は、ほぼ1~つのエネルギーの定常状態の重ね合わせで、遠くでの散乱の向きの分布は、その定常状態の$f$で決まります。ビームが絶え間なく入ってくる実験は、定常状態そのものと考えることもできます。],
  )
]

#misread[
  「散乱振幅$f$は、散乱される確率なので、1より小さい数だ」は誤りです。$f$は長さの単位をもつ振幅で、#h(1.2pt)$abs(f)^2$は立体角あたりの面積（微分断面積）です。

  入ってくる流れ$J$をかけると単位時間に散乱される数で、確率になるのは、断面積をビームの断面の面積で割ったとき（ビームの中の1~つの粒子が散乱される確率）です。
]

#summary[遠くの波は$ee^(ii k z) + f(theta, phi) ee^(ii k r) slash r$で、$f$が散乱振幅です。\ 微分断面積は$dif sigma slash upright(d) Omega = abs(f)^2$で、全体の断面積はその積分です。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  遠くの波の形を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球対称な関数$u(r)$では、#h(1.2pt)$nabla^2 u$は$r u$を$r$で2~回微分して$r$で割ったものです。これを使って、$r > 0$で$nabla^2 (ee^(ii k r) slash r) = -k^2 ee^(ii k r) slash r$を示しなさい。],
    [(2)　$ee^(ii k z)$が$(nabla^2 med + med k^2) psi = 0$を満たすことを確かめなさい。],
    [(3)　$ee^(-ii k r) slash r$も同じ方程式の解ですが、散乱された波には使いません。その理由を、時間の因子をかけて説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  流れから微分断面積を導きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$ee^(ii k z)$の確率流が、$z$の向きに$ℏ k slash m$になることを示しなさい。],
    [(2)　$psi = f ee^(ii k r) slash r$の外向きの確率流を、$1 slash r^2$の項まで正しく計算し、$1 slash r^3$の項が出ないことを確かめなさい（$f$は$r$によらない）。],
    [(3)　(1)・(2)から、$dif sigma slash upright(d) Omega = abs(f)^2$を導きなさい。],
  )
]

#exercise("s7.3", [7.3])[
  断面積の大きさを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　古典的な剛体球（半径$a$）では、衝突径数$b$と散乱角$theta$が$b = a cos(theta slash 2)$の関係です。#box[第7巻]の式$dif sigma slash upright(d) Omega = (b slash sin theta) abs(dif b slash upright(d) theta)$から、$dif sigma slash upright(d) Omega = a^2 slash 4$を示し、$sigma = pi a^2$を確かめなさい。],
    [(2)　$abs(f) = 5$~fmで向きによらない散乱の断面積を、バーン（b）の単位で求めなさい（1~fmは$10^(-15)$~m）。(1)の剛体球で同じ断面積になるのは、半径がいくつのときですか。],
    [(3)　$f(theta) = A (1 + cos theta)$のとき、全体の断面積を求めなさい。],
  )
]

#deepdive[
  波動関数の振幅の2~乗を確率と読む考え方は、1926~年にボルンが、まさにこの散乱の計算の中で、散乱された波の振幅の2~乗が、粒子がその向きへ飛ぶ確率を表す、という形で示しました。

  真正面の向きでは、入ってくる平面波と散乱された波が干渉し、標的の後ろの「影」をつくります。この影の深さが、全体の断面積と結びつくことを、#box[第10節]の光学定理で見ます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([遠くの波を平面波と球面波の和で書き、散乱振幅を定義できる], [ステップ1・2、定義、図7.1、手が止まりやすいところ、確認問題7.1]),
  ([確率流から、微分断面積が$abs(f)^2$になることを導ける], [ステップ3、定理、式を読む、図7.2、よくある誤解、確認問題7.2]),
  ([散乱振幅と断面積を行き来し、標的の大きさとくらべられる], [#study-ref("read-8")[解説例「遅い中性子と陽子の散乱」]、確認問題7.3]),
)

#nextsec([第8節　ボルン近似])[
  シュレディンガー方程式を、外へ広がる球面波のグリーン関数を使った積分の形に書き直します。ポテンシャルが弱いとき、散乱振幅がポテンシャルのフーリエ変換で近似できること（ボルン近似）を導き、遮蔽されたクーロンの力に当てはめて、ラザフォードの散乱公式を量子力学から導きます。
]
]
