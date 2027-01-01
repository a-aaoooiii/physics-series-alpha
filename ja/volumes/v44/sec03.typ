#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：水素原子の n = 1〜3 の準位を l ごとの列に並べ、電気双極子遷移で許される遷移（青の矢印、Δl = ±1）と、
// 許されない 2s → 1s（赤の破線と ×）を描く。縦の位置は目盛りどおりではない（エネルギーは −13.6/n² eV）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let col = (0, 2.6, 5.2)
  let w = 1.6
  let yy = (0, 2.4, 3.7)
  for (n, e) in ((0, [$-13.6$~eV]), (1, [$-3.4$~eV]), (2, [$-1.5$~eV])) {
    content((-0.25, yy.at(n)), anchor: "east", lab(size: 8pt, fill: c.sub)[#e])
  }
  let lv = ((0, 0, "1s"), (0, 1, "2s"), (1, 1, "2p"), (0, 2, "3s"), (1, 2, "3p"), (2, 2, "3d"))
  for (k, n, t) in lv {
    line((col.at(k), yy.at(n)), (col.at(k) + w, yy.at(n)), stroke: 1.4pt + c.ink)
    if k == 0 {
      content((col.at(k) + 0.05, yy.at(n) + 0.06), anchor: "south-west", lab(size: 8pt)[#t])
    } else if t == "2p" {
      content((col.at(k) + w - 0.05, yy.at(n) - 0.08), anchor: "north-east", lab(size: 8pt)[#t])
    } else {
      content((col.at(k) + w - 0.05, yy.at(n) + 0.06), anchor: "south-east", lab(size: 8pt)[#t])
    }
  }
  for (k, t) in ((0, [$l = 0$（s）]), (1, [$l = 1$（p）]), (2, [$l = 2$（d）])) {
    content((col.at(k) + w / 2, -0.35), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  let ar = (paint: c.blue, thickness: 0.9pt)
  let mk = (end: "stealth", fill: c.blue, scale: 0.45)
  line((col.at(1) + 0.15, yy.at(1) - 0.05), (col.at(0) + 1.35, yy.at(0) + 0.06), stroke: ar, mark: mk)
  line((col.at(1) + 0.2, yy.at(2) - 0.05), (col.at(0) + 1.2, yy.at(1) + 0.06), stroke: ar, mark: mk)
  line((col.at(0) + 1.2, yy.at(2) - 0.05), (col.at(1) + 0.4, yy.at(1) + 0.06), stroke: ar, mark: mk)
  line((col.at(2) + 0.3, yy.at(2) - 0.05), (col.at(1) + 1.0, yy.at(1) + 0.06), stroke: ar, mark: mk)
  line((col.at(0) + 0.45, yy.at(1) - 0.05), (col.at(0) + 0.45, yy.at(0) + 0.06), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
  content((col.at(0) + 0.45, 1.2), lab(size: 11pt, fill: c.red)[×])
  content((col.at(0) + 0.25, 1.2), anchor: "east", lab(size: 8pt, fill: c.red)[許されない])
})

// 図3.2：2つの準位のあいだの、吸収・誘導放出・自然放出。波の矢印が光子 ℏω。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let wave(x0, y0, x1, col) = {
    curve(s => (x0 + (x1 - x0) * s, y0 + 0.09 * calc.sin(2 * calc.pi * 4 * s)), 0, 1, n: 60, stroke: 0.9pt + col)
    line((x1 - 0.05, y0), (x1 + 0.12, y0), stroke: 0.9pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
  }
  for (k, t) in ((0, [吸収]), (1, [誘導放出]), (2, [自然放出])) {
    let x = k * 4.2
    line((x + 1.5, 0), (x + 3.3, 0), stroke: 1.3pt + c.ink)
    line((x + 1.5, 1.4), (x + 3.3, 1.4), stroke: 1.3pt + c.ink)
    content((x + 3.4, 1.4), anchor: "west", lab(size: 8pt, fill: c.sub)[上])
    content((x + 3.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[下])
    content((x + 2.4, -0.35), anchor: "north", lab(size: 8.5pt)[#t])
  }
  wave(0.0, 0.7, 1.4, c.orange)
  circle((2.4, 0), radius: 0.09, fill: c.blue, stroke: none)
  line((2.4, 0.12), (2.4, 1.28), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  wave(4.2, 0.7, 5.6, c.orange)
  circle((6.6, 1.4), radius: 0.09, fill: c.blue, stroke: none)
  line((6.6, 1.28), (6.6, 0.12), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  wave(7.1, 0.85, 8.0, c.orange)
  wave(7.1, 0.5, 8.0, c.orange)
  circle((10.8, 1.4), radius: 0.09, fill: c.blue, stroke: none)
  line((10.8, 1.28), (10.8, 0.12), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  wave(11.3, 0.7, 12.2, c.orange)
})

#opener(no: 3, title: [光の吸収と放出], subtitle: [光の電場を摂動として、遷移の規則と速さを求める])

#goals(time: [80〜100分],
  [原子が光の波長よりずっと小さいことから、光の電場による摂動を電気双極子で近似し（#strong[双極子遷移]）、吸収の速さを求められる],
  [双極子の行列要素が0にならない条件として、#strong[選択則] $Delta l = plus.minus 1$、$Delta m = 0, plus.minus 1$を導ける],
  [#strong[誘導放出]が吸収と同じ速さで起きることを示し、#strong[自然放出]の速さと寿命を見積もれる],
)

#prereq[#box[第1・2節]（振動する摂動、フェルミの黄金律）、#box[第17巻]#box[第10節]（電気双極子）、#box[第23巻]#box[第4節]（電磁波の強度）、#box[第28巻]#box[第4節]（放射電力）、#box[第41巻]#box[第4節]（球面調和関数）、#box[第42巻]#box[第5・6節]（角運動量の合成）、#box[第43巻]#box[第4節]（シュタルク効果）（下の「思い出そう」と本文で確認します）]

#part[なぜこれが必要？]

原子が出す光は、決まった振動数の明るい線（スペクトル線）に分かれます。線の振動数は準位の差で決まりますが、どの組のあいだにも線が出るわけではなく、明るさも線ごとに違います。

ここでは、光の電場を原子への摂動として扱い、#box[第1・2節]の方法で遷移の速さを求めます。そこから、遷移が起きる組を決める規則（選択則）と、光を吸う・光に誘われて出す・ひとりでに出す、の3~つのしくみの関係が見えてきます。

#recall(src: [#box[第2節]、#box[第17巻]#box[第10節]、#box[第23巻]#box[第4節]、#box[第28巻]#box[第4節]、#box[第41巻]#box[第4節]])[
  - フェルミの黄金律（#box[第2節]）：遷移確率の山$g_t (omega)$は、長い時間では積分の中で$2 pi t delta(omega)$とみなせ、連続的な相手への遷移の速さは$(2 pi slash ℏ) abs(V_(f i))^2 rho$です。
  - 電気双極子（#box[第17巻]#box[第10節]）：一様な電場$bold(E)$の中の双極子$bold(p)$のエネルギーは$-bold(p) dot bold(E)$です。
  - 電磁波の強度（#box[第23巻]#box[第4節]）：$bold(E) = bold(E)_0 cos(bold(k) dot bold(r) - omega t)$の電磁波のエネルギー密度の時間平均は$epsilon_0 E_0^2 slash 2$です。
  - 放射電力（#box[第28巻]#box[第4節]）：$p_0 cos omega t$で振動する双極子が出す電力の時間平均は$mu_0 p_0^2 omega^4 slash (12 pi c)$です。
  - 球面調和関数（#box[第41巻]#box[第4節]）：$Y_(l m)$は$phi$に$ee^(ii m phi)$の形でより、空間を反転すると$(-1)^l$~倍になります。$Y_(1 0) = sqrt(3 slash (4 pi)) cos theta$、$Y_(1, plus.minus 1) = minus.plus sqrt(3 slash (8 pi)) sin theta thin ee^(plus.minus ii phi)$です。
]

#part[光の電場による遷移]

#step(1, [双極子の近似])[
  原子の中の電子（電荷$-e$）が、電磁波$bold(E) = E_0 bold(epsilon) cos(bold(k) dot bold(r) - omega t)$（$bold(epsilon)$は電場の向きの単位ベクトル）を受けます。原子の大きさは$a_0 approx 0.05$~nmで、可視光の波長500~nmよりずっと小さいので、原子の中では$bold(k) dot bold(r) approx 0$として、電場は一様とみなせます。

  電子の双極子モーメントの演算子$hat(bold(d)) = -e hat(bold(r))$を使うと、摂動は
  $ hat(V)(t) = -hat(bold(d)) dot bold(E) = -E_0 (bold(epsilon) dot hat(bold(d))) cos omega t = hat(W) ee^(-ii omega t) + hat(W)^dagger ee^(ii omega t), quad hat(W) = -E_0 / 2 bold(epsilon) dot hat(bold(d)) $
  です。
]

#step(2, [いろいろな振動数の光による吸収])[
  ふつうの光は、いろいろな振動数の成分の集まりです。光のエネルギー密度のうち、角振動数が$omega$と$omega + dif omega$のあいだにある分を$u(omega) dif omega$と書くと、その成分の振幅$E_0$は$epsilon_0 E_0^2 slash 2 = u(omega) dif omega$で決まります。

  #box[第1節]のステップ5の遷移確率$P_(i -> f) approx (abs(W_(f i))^2 slash ℏ^2) g_t (omega_(f i) - omega)$（$g_t (omega) = sin^2 (omega t slash 2) slash (omega slash 2)^2$、#box[第2節]）を、成分ごとに足します。成分どうしの位相はばらばらなので、振幅ではなく確率を足せます。

  長い時間では$g_t$が$2 pi t delta(omega - omega_(f i))$になるので
  $ P_(i -> f) = integral abs(bold(epsilon) dot bold(d)_(f i))^2 / (4 ℏ^2) (2 u(omega)) / epsilon_0 g_t (omega_(f i) - omega) dif omega = pi / (epsilon_0 ℏ^2) abs(bold(epsilon) dot bold(d)_(f i))^2 u(omega_(f i)) t $
  です（$bold(d)_(f i) = chevron.l f|hat(bold(d))|i chevron.r$）。時間に比例するので、吸収の速さは$P slash t$です。いろいろな向きと偏りの光が同じだけ来るときは、#h(1.2pt)$abs(bold(epsilon) dot bold(d)_(f i))^2$を向きについて平均した$abs(bold(d)_(f i))^2 slash 3$になり（向きがどれも同じだけあるので、$epsilon_x^2$、$epsilon_y^2$、$epsilon_z^2$の平均はどれも$1 slash 3$、$epsilon_x epsilon_y$などの平均は0です）
  $ R_(i -> f) = pi / (3 epsilon_0 ℏ^2) abs(bold(d)_(f i))^2 u(omega_(f i)) $
  です。
]

#definition(title: [定義　双極子遷移])[
  原子の大きさに比べて光の波長が十分長いとき、光の電場による摂動を$-hat(bold(d)) dot bold(E)$と近似して起きる遷移を、電気#strong[双極子遷移]（electric dipole transition）と呼びます。

  遷移の速さは、双極子の行列要素の大きさの2~乗$abs(bold(d)_(f i))^2$に比例します。
]

#readeq[
  - #strong[行列要素がすべて]：遷移の速さは、光の強さ$u$と、原子の性質$abs(bold(d)_(f i))^2$の積です。$bold(d)_(f i) = 0$の組のあいだには、双極子遷移は起きません。
  - #strong[近似の大きさ]：$k a_0 = 2 pi a_0 slash lambda approx 7 times 10^(-4)$です。$ee^(ii bold(k) dot bold(r))$の次の項を残すと、磁気双極子遷移や電気4重極遷移が出てきますが、速さは$(k a_0)^2$ほど小さくなります（確認問題3.1）。
]

#part[選択則]

#step(3, [$m$についての規則])[
  水素の状態$psi_(n l m) = R_(n l) (r) Y_(l m) (theta, phi)$で行列要素を考えます。成分を$z = r cos theta$と$x plus.minus ii y = r sin theta thin ee^(plus.minus ii phi)$に分けると、それぞれ$Y_(1 0)$と$Y_(1, plus.minus 1)$に比例し、$phi$には$ee^(ii q phi)$（$q = 0, plus.minus 1$）の形でよります。$phi$の積分は
  $ integral_0^(2 pi) ee^(-ii m' phi) ee^(ii q phi) ee^(ii m phi) dif phi = 2 pi delta_(m', m + q) $
  なので、$m' = m + q$、つまり$Delta m = 0$（$z$の成分）か$plus.minus 1$（$x plus.minus ii y$の成分）でなければ0です。
]

#step(4, [$l$についての規則])[
  空間を反転する（$bold(r) -> -bold(r)$）と、$psi_(n l m)$は$(-1)^l$~倍、$bold(r)$は$-1$~倍になります。行列要素の積分は反転で変わらないはずなので、$(-1)^(l' + 1 + l) = 1$、つまり$l' + l$が奇数でなければ0です。

  また、$hat(bold(L))$は1階の微分の演算子なので、積$Y_(1 q) Y_(l m)$にほどこすと、積の微分と同じく、片方ずつにほどこした2~つの項の和になり、2~つの角運動量の和と同じようにはたらきます。

  そのため、$Y_(1 q) Y_(l m)$は、角運動量$1$と$l$の合成（#box[第42巻]#box[第5・6節]。大きさは$abs(l - 1)$から$l + 1$まで）と同じように、$l - 1$、$l$、$l + 1$の球面調和関数の和で書けます。

  $l' = l$はパリティ（偶奇）の規則で除かれるので、残るのは$l' = l plus.minus 1$だけです。演算子$hat(bold(r))$はスピンにはたらかないので、スピンの状態は変わりません。
]

#theorem(title: [選択則（電気双極子遷移）])[
  電気双極子遷移で、行列要素$chevron.l n' l' m'|hat(bold(r))|n l m chevron.r$が0でないのは
  $ Delta l = l' - l = plus.minus 1, quad Delta m = m' - m = 0, plus.minus 1 $
  のときだけで、スピンの状態は変わりません。このような、遷移が起きる組を決める規則を#strong[選択則]（selection rule）と呼びます。
]

#readeq[
  - #strong[光の角運動量]：吸ったり出したりする光が、角運動量$1$を運ぶと考えると、$Delta m = 0, plus.minus 1$と、$l' = l - 1, l, l + 1$は、角運動量の合成の規則そのものです。$l' = l$を除くのは合成の規則ではなく、パリティです（ステップ4）。
  - #strong[出る光の偏り]：$Delta m = 0$の遷移では、双極子は$z$の向きにまっすぐ振動します（#box[第28巻]の振動双極子）。$Delta m = plus.minus 1$では、双極子は$x y$面の中を回るので、$z$の向きに出る光は円偏光です。
]

#zu("3.1", fig31, [水素原子の$n = 1$〜$3$の準位と、電気双極子遷移で許される遷移の例（青）。$Delta l = plus.minus 1$の組だけが結ばれ、2sから1sへの遷移（赤の破線）は許されない。縦の位置は目盛りどおりではない。])

#part[誘導放出と自然放出]

#step(5, [誘導放出])[
  上の準位$|i chevron.r$から下の準位$|f chevron.r$（$E_f < E_i$）への遷移には、$hat(W)^dagger ee^(ii omega t)$の項を使います（#box[第1節]ステップ5）。

  $hat(bold(d))$はエルミート演算子なので、#h(1.2pt)$abs(chevron.l f|bold(epsilon) dot hat(bold(d))|i chevron.r) = abs(chevron.l i|bold(epsilon) dot hat(bold(d))|f chevron.r)$で、ステップ2と同じ計算から、下へ移る速さは、同じ光の中で下から上へ移る速さとちょうど等しくなります。

  光に誘われて、同じ振動数の光を出して下へ移るこの過程が、誘導放出です。
]

#definition(title: [定義　誘導放出と自然放出])[
  上の準位の原子が、入ってきた光（角振動数$omega_(i f)$）に誘われて、同じ振動数・向き・位相の光を出して下の準位へ移ることを、#strong[誘導放出]（stimulated emission）と呼びます。

  光が入ってこなくても、上の準位の原子がひとりでに光を出して下の準位へ移ることを、#strong[自然放出]（spontaneous emission）と呼びます。
]

#step(6, [自然放出の見積もり])[
  光の電場を古典的な波として扱うこの節の計算では、光がないと$hat(V) = 0$なので、自然放出は出てきません。

  自然放出の速さを正しく求めるには、電磁場そのものを量子力学で扱う必要があります（深追い注意）。

  ここでは、古典的な放射の式で見積もります。#h(1.2pt)$|i chevron.r$と$|f chevron.r$を半分ずつ混ぜた状態では、双極子の期待値が角振動数$omega = omega_(i f)$、振幅$abs(bold(d)_(f i))$で振動します（混ぜる割合を変えても、振幅はこの値を超えません）。

  古典的な双極子の振幅を、その2~倍の$p_0 = 2 abs(bold(d)_(f i))$とおき、放射電力（#box[第28巻]#box[第4節]）を光子1~つのエネルギー$ℏ omega$で割ると、単位時間に出る光子の数は
  $ A = (mu_0 (2 abs(bold(d)_(f i)))^2 omega^4) / (12 pi c ℏ omega) = (omega^3 abs(bold(d)_(f i))^2) / (3 pi epsilon_0 ℏ c^3) $
  です（$mu_0 = 1 slash (epsilon_0 c^2)$）。2~倍にしたのは、電磁場を量子力学で扱った正しい計算の結果と、この式がちょうど同じになるように選んだためで、古典的な見積もりだけでは、この係数は決まりません。
]

#zu("3.2", fig32, [2~つの準位のあいだの光のやりとり。吸収（光を吸って上へ）、誘導放出（入ってきた光に誘われて、同じ光をもう1~つ出して下へ）、自然放出（光がなくても、ひとりでに光を出して下へ）。])

#example("read-3",split:false,title: [水素の2pの寿命])[
  水素の$psi_(2 1 0)$から$psi_(1 0 0)$への遷移を考えます。双極子の行列要素は$z$の成分だけで、#box[第43巻]#box[第4節]の双極子の計算から
  $ chevron.l 1 0 0|z|2 1 0 chevron.r = (128 sqrt(2)) / 243 a_0 approx 0.745 a_0, quad abs(bold(d)_(f i))^2 = e^2 (0.745 a_0)^2 $
  です。光子のエネルギーは$13.6 times 3 slash 4 approx 10.2$~eVで、$omega = 10.2 "eV" slash ℏ approx 1.55 times 10^(16)$~s#super[−1] です。数値を入れると
  $ A = (omega^3 e^2 (0.745 a_0)^2) / (3 pi epsilon_0 ℏ c^3) approx 6.3 times 10^8 space "s"^(-1), quad tau = 1 / A approx 1.6 "ns" $
  です（確認問題3.3）。2pから下へは1sしか行き先がないので、これが2pの寿命です。

  一方、2sから1sへの遷移は選択則で許されないので、2sはずっと長く残ります（光子を2~つ同時に出す遷移で、寿命は約0.12~sです）。
]

#stuck[
  #qa(
    [誘導放出が吸収と同じ速さなら、強い光を当てても、上の準位の原子のほうが多くはならないのですか。],
    [ステップ2のように、位相のばらばらな成分が集まった光では、2~つの準位だけなら、そのとおりです。上へ移る速さと下へ移る速さが同じなので、強い光を当てても、上と下の原子の数はせいぜい同じまでにしかなりません（1~つの振動数のそろった光では、#box[第1節]の磁気共鳴のように上と下を行き来するので、上のほうが多い瞬間もあります）。レーザーでは、3~つ以上の準位を使って、別の道すじで上の準位に原子をため、上のほうを多くします（深追い注意）。そこに光が入ると、誘導放出で同じ光がどんどん増えます。],
  )
]

#misread[
  「選択則で許されない遷移は、決して起きない」は誤りです。選択則は電気双極子遷移についての規則で、許されない組でも、磁気双極子遷移や電気4重極遷移、光子を2~つ出す遷移などで、ずっとゆっくりなら起きます。

  2sの寿命が0.12~sほどなのは、その例です。
]

#summary[光の電場による遷移の速さは、双極子の行列要素$abs(bold(d)_(f i))^2$に比例します。\ 選択則は$Delta l = plus.minus 1$、$Delta m = 0, plus.minus 1$で、自然放出の速さは$omega^3$に比例します。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  双極子の近似を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波長500~nmの光で$k a_0$を求めなさい（$a_0 = 0.0529$~nm）。],
    [(2)　$hat(bold(d)) = -e hat(bold(r))$と$-hat(bold(d)) dot bold(E)$から、摂動が$e E_0 (bold(epsilon) dot hat(bold(r))) cos omega t$になることを確かめなさい。],
    [(3)　$z = r sqrt(4 pi slash 3) Y_(1 0)$と、$x plus.minus ii y = minus.plus r sqrt(8 pi slash 3) Y_(1, plus.minus 1)$を確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  選択則を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　3s→1s、3s→2p、3p→1s、3d→1s、3d→2pのうち、電気双極子遷移で許されるものを答えなさい。],
    [(2)　$chevron.l 1 0 0|z|2 0 0 chevron.r = 0$を、空間の反転を使って説明しなさい。],
    [(3)　$psi_(2 1 1)$から$psi_(1 0 0)$への遷移で、$x + ii y$と$x - ii y$の成分のどちらの行列要素が0でないかを、$phi$の積分から答えなさい。],
  )
]

#exercise("s3.3", [3.3])[
  自然放出の速さを計算し、誘導放出とくらべます。数値は次の値を使います。
  $ e = 1.60 times 10^(-19) "C", quad a_0 = 5.29 times 10^(-11) "m", quad epsilon_0 = 8.85 times 10^(-12) "F/m" $
  $ ℏ = 1.055 times 10^(-34) "J" dot "s", quad c = 3.00 times 10^8 "m/s" $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　水素の2pから1sへの遷移で、光子のエネルギーは10.2~eV、双極子の行列要素の大きさは$0.745 e a_0$です。$A$と寿命を計算しなさい。],
    [(2)　双極子の行列要素が同じで、光子のエネルギーが半分の遷移では、自然放出の速さは何倍ですか。],
    [(3)　いろいろな向きの光が同じだけ来るとき、同じ準位の組の誘導放出の速さ$pi abs(bold(d)_(f i))^2 u(omega_(i f)) slash (3 epsilon_0 ℏ^2)$が、自然放出の速さ$A$と等しくなる$u(omega_(i f))$を求め、#h(1.2pt)$abs(bold(d)_(f i))$によらないことを確かめなさい。],
  )
]

#deepdive[
  自然放出の速さ$A$と、吸収・誘導放出の速さの係数のあいだには、アインシュタインが1916〜17~年に、熱平衡とプランクの放射の式から導いた関係があります（#box[第55巻]#box[第7節]「アインシュタイン係数」）。

  $A$そのものを導くには、電磁場を量子力学で扱い、光子が1~つもないときにも残る電磁場のゆらぎを考えます（#box[第51巻]#box[第5節]「光子」）。

  3~つ以上の準位で上の準位の原子を多くし、誘導放出で光を増やすしくみは、#box[第55巻]#box[第8節]「レーザー」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([光の電場を双極子で近似し、吸収の速さを求められる], [ステップ1・2、定義（双極子遷移）、式を読む（最初）、確認問題3.1・3.3(3)]),
  ([双極子の行列要素から、選択則を導ける], [ステップ3・4、定理（選択則）、式を読む（2~つめ）、図3.1、よくある誤解、確認問題3.2]),
  ([誘導放出が吸収と同じ速さで起きることを示し、自然放出の速さと寿命を見積もれる], [ステップ5・6、定義（誘導放出と自然放出）、図3.2、#study-ref("read-3")[解説例「水素の2pの寿命」]、手が止まりやすいところ、確認問題3.3]),
)

#nextsec([第4節　同種粒子])[
  電子どうしのように、同じ種類の粒子は区別できません。粒子を入れかえても観測できる量が変わらないことから、2~粒子の状態は、入れかえで変わらないものか、符号が変わるものに限られることを導き、ボース粒子とフェルミ粒子を分けます。
]
]
