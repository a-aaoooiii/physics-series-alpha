#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：ドップラーの広がり。速さ（v_z）のちがう原子の集まりが、それぞれ細い線（自然幅、橙）で光を吸い、合わせると幅の広いガウス型（青）になる。幅の比は目盛りどおりではない。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 2.4
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.7, 0), (3.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
  line((0, -0.05), (0, 0.05), stroke: st)
  content((0, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_0$])
  let G(x) = calc.exp(-x * x / 2)
  let w = 0.09
  for k in range(0, 9) {
    let x0 = -2.4 + 0.6 * k
    let h = G(x0) * 0.62
    line(..range(0, 61).map(i => { let x = x0 - 0.45 + 0.9 * i / 60; (x * sx, h / (1 + (x - x0) * (x - x0) / (w * w)) * sy) }), stroke: 0.7pt + c.orange)
  }
  line(..range(0, 141).map(i => { let x = -3.5 + 7.0 * i / 140; (x * sx, G(x) * sy) }), stroke: 1.0pt + c.blue)
  let hw = 1.1774
  line((-hw * sx, 0.5 * sy), (hw * sx, 0.5 * sy), stroke: 0.5pt + c.blue, mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.3))
  content((hw * sx + 0.25, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[ドップラー幅])
  content((1.0 * sx, 0.97 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[全体（ガウス型）])
  content((-3.6 * sx, 0.72 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[速さごとの線 \ （自然幅）])
})

// 図9.2：半分の高さでの幅 W が同じローレンツ型（自然幅）とガウス型（ドップラー幅）。縦は対数の目盛りで、山の高さを1にそろえた。横は (ω − ω0)/W。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 0.55
  let st = (paint: c.sub, thickness: 0.5pt)
  let ymin = -6.0
  let Y(v) = (v - ymin) * sy
  line((-4.2 * sx, 0), (4.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-4.2 * sx, 0), (-4.2 * sx, Y(0.6)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.5 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$(omega - omega_0) slash W$])
  for (u, l) in ((-4, [$-4$]), (-2, [$-2$]), (0, [$0$]), (2, [$2$]), (4, [$4$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
    content((u * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  for (v, l) in ((0, [$1$]), (-2, [$10^(-2)$]), (-4, [$10^(-4)$]), (-6, [$10^(-6)$])) {
    line((-4.25 * sx, Y(v)), (-4.15 * sx, Y(v)), stroke: st)
    content((-4.3 * sx, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let L(x) = calc.log(1 / (1 + 4 * x * x))
  let Gs(x) = -4 * calc.ln(2) * x * x / calc.ln(10)
  line(..range(0, 161).map(i => { let x = -4 + 8 * i / 160; (x * sx, Y(L(x))) }), stroke: 1.0pt + c.orange)
  let xg = calc.sqrt(6 * calc.ln(10) / (4 * calc.ln(2)))
  line(..range(0, 161).map(i => { let x = -xg + 2 * xg * i / 160; (x * sx, Y(calc.max(Gs(x), ymin))) }), stroke: 1.0pt + c.blue)
  content((2.3 * sx, Y(-1.05)), anchor: "south-west", lab(size: 8pt, fill: c.orange)[ローレンツ型])
  content((0, Y(-3.0)), anchor: "center", lab(size: 8pt, fill: c.blue)[ガウス型])
})

#opener(no: 9, title: [スペクトル線の幅], subtitle: [寿命で決まる幅と、熱運動で決まる幅])

#goals(time: [70〜90分],
  [寿命から#strong[自然幅]を求め、上と下の準位がどちらも崩れるときの幅を説明できる],
  [熱運動によるドップラー効果から、#strong[ドップラー幅]の式を導き、自然幅とくらべられる],
  [ローレンツ型とガウス型のちがいと、均一な広がり・不均一な広がりの意味を説明できる],
)

#prereq[#box[第44巻第2節]（寿命と線の幅）、#box[第28巻第8節]（放射減衰）、#box[第36巻第7節]（マクスウェル分布）、#box[第29巻第7節]（ドップラー効果）、#box[第7・8節]（アインシュタイン係数、線の形）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第8節]では、原子が光を吸ったり出したりする振動数の幅を、線の形$g(omega)$として与えました。その幅は、断面積や、レーザーのしきいを決めます。

この節では、線の幅を決める2~つの主なしくみを調べます。1~つは準位の寿命による幅（自然幅）、もう1~つは原子の熱運動によるドップラー効果の幅（ドップラー幅）です。

ふつうの温度の気体では後者がずっと大きく、それをどう小さくするかが、次の節のレーザー冷却につながります。

#recall(src: [#box[第44巻第2節]、#box[第28巻第8節]、#box[第36巻第7節]、#box[第29巻第7節]])[
  - 寿命と線の幅（#box[第44巻第2節]）：はじめの状態に残る確率が$ee^(-Gamma t)$で減ると、係数は$ee^(-Gamma t slash 2)$で減り、出る光のスペクトルは$1 slash ((omega - omega_0)^2 + Gamma^2 slash 4)$の形で、半分の高さでの幅は$Gamma$、エネルギーの幅は$ℏ Gamma = ℏ slash tau$でした。
  - 放射減衰（#box[第28巻第8節]）：振動する電子は放射でエネルギーを失い、589~nmの光では$1 slash gamma approx 16$~nsで、ナトリウムの原子が光を出し終える時間として測られた値に近くなりました。
  - マクスウェル分布（#box[第36巻第7節]）：温度$T$の気体の分子（質量$m$）の速度の1~つの成分$v_z$は、平均0、分散$k_"B" T slash m$のガウス分布にしたがいます。
  - ドップラー効果（#box[第29巻第7節]）：速さ$V$で近づく光源からの光の振動数は$f_0 sqrt((1 + beta) slash (1 - beta))$（$beta = V slash c$）で、$beta$の1#sym.wj;次では$f_0 (1 + beta)$です。
]

#part[自然幅]

#step(1, [寿命で決まる線の形])[
  上の準位の原子が、光を出して寿命$tau = 1 slash Gamma$で崩れるとき、出る光の波は$ee^(-Gamma t slash 2)$で弱まり、スペクトルは思い出そうの形です。面積が1になるようにすると
  $ g_"L" (omega) = (Gamma slash (2 pi)) / ((omega - omega_0)^2 + Gamma^2 slash 4) $
  で、山の高さは$g_"L" (omega_0) = 2 slash (pi Gamma)$、半分の高さでの幅は$Gamma$です（確認問題9.1）。この形を、#box[第44巻第2節]と同じくローレンツ型と呼びます。

  #box[第3巻第10節]の、減衰する振動子の共鳴の山と同じ形です。下の準位がいちばん下の状態なら、$Gamma$は、上の準位から下のそれぞれの準位への自然放出の速さをすべて足したものです。
]

#step(2, [下の準位も崩れるとき])[
  下の準位も、さらに下へ崩れる準位なら（寿命$tau_1 = 1 slash Gamma_1$）、上と下の準位の係数$c_2$、$c_1$は$ee^(-Gamma_2 t slash 2)$、$ee^(-Gamma_1 t slash 2)$で減ります。

  出る光の波は双極子の期待値に比例し、同じ準位どうしの双極子の行列要素は0なので、期待値は積$c_1^* c_2$に比例して振動し、$ee^(-(Gamma_1 + Gamma_2) t slash 2)$で弱まります。

  線の幅は$Gamma_1 + Gamma_2$で、2~つの準位の幅の和です。
]

#definition(title: [定義　自然幅])[
  準位が自然放出などで崩れることによる、スペクトルの線のローレンツ型の幅$Gamma = Gamma_1 + Gamma_2$（半分の高さでの角振動数の幅）を、#strong[自然幅]（natural linewidth）と呼びます。

  $Gamma_1$、$Gamma_2$は下と上の準位の寿命の逆数で、いちばん下の状態では0です。
]

#example("read-12",split:false,title: [ナトリウムのD線の自然幅])[
  ナトリウムの3pの寿命は16~nsで、下の3sはいちばん下の状態なので
  $ Gamma = 1 / (16 times 10^(-9) "s") = 6.25 times 10^7 space "s"^(-1), quad (Delta nu)_"自然" = Gamma / (2 pi) approx 9.9 "MHz" $
  で、D線の振動数$5.09 times 10^(14)$~Hzの$2 times 10^(-8)$~倍ほどです。#box[第28巻]の放射減衰の見積もりと同じ大きさです。
]

#part[ドップラー幅]

#step(3, [動く原子が吸う振動数])[
  $z$の向きに進む角振動数$omega$の光を、速度の$z$#sym.wj;成分が$v_z$の原子が受けます。原子が光と同じ向きに動く（$v_z > 0$）と光源から遠ざかり、受ける角振動数は1#sym.wj;次で$omega (1 - v_z slash c)$に下がります（相対的な速さで決まるので、思い出そうの$beta$を$-v_z slash c$とします）。

  原子が吸うのは、これが$omega_0$に等しいとき、つまり
  $ omega approx omega_0 (1 + v_z / c) $
  のときです。速度ごとに、吸う振動数がずれます。
]

#step(4, [マクスウェル分布から線の形へ])[
  $v_z$はマクスウェル分布にしたがうので、角振動数$omega$と$omega + dif omega$のあいだで吸う原子の割合は、$v_z = c (omega - omega_0) slash omega_0$と$dif v_z = (c slash omega_0) dif omega$から
  $ g_"D" (omega) dif omega = sqrt(m / (2 pi k_"B" T)) exp(-(m c^2 (omega - omega_0)^2) / (2 k_"B" T omega_0^2)) c / omega_0 dif omega $
  です。分散が$sigma_omega^2 = omega_0^2 k_"B" T slash (m c^2)$のガウス型で、半分の高さでの幅は$2 sqrt(2 ln 2) thin sigma_omega$です（確認問題9.2）。
]

#definition(title: [定義　ドップラー幅])[
  気体の原子の熱運動によるドップラー効果で広がった、スペクトルの線のガウス型の幅
  $ (Delta omega)_"D" = omega_0 sqrt((8 ln 2 thin k_"B" T) / (m c^2)) $
  （半分の高さでの角振動数の幅）を、#strong[ドップラー幅]（Doppler width）と呼びます。
]

#readeq[
  - #strong[割合で決まる]：$(Delta omega)_"D" slash omega_0$は、原子の典型的な速さと光の速さの比$sqrt(k_"B" T slash (m c^2))$の程度で、振動数によりません。
  - #strong[軽くて熱いほど広い]：$sqrt(T slash m)$に比例します。水素のように軽い原子や、温度の高い気体では広くなります。
  - #strong[小さくするには]：温度を下げるしかありません。$T$を$10^(-4)$~倍にしても、幅は$10^(-2)$~倍にしかなりません。
]

#example("read-13",split:false,title: [ナトリウムのD線のドップラー幅])[
  ナトリウムの蒸気（$T = 500$~K、$m = 23 times 1.66 times 10^(-27)$~kg#h(3pt)$approx 3.82 times 10^(-26)$~kg）では
  $ (k_"B" T) / (m c^2) = (1.381 times 10^(-23) times 500) / (3.82 times 10^(-26) times (2.998 times 10^8)^2) approx 2.01 times 10^(-12) $
  です。振動数の幅にすると
  $ (Delta nu)_"D" = 5.09 times 10^(14) "Hz" med times sqrt(8 ln 2 times 2.01 times 10^(-12)) approx 1.7 "GHz" $
  で、自然幅9.9~MHzの約170~倍です。ふつうの温度の気体では、線の幅はほとんどドップラー幅で決まります。
]

#part[2~つの広がりのちがい]

#step(5, [均一な広がりと不均一な広がり])[
  自然幅のように、どの原子も同じ幅の線で光を吸ったり出したりする広がりを、均一な広がり（homogeneous broadening）と呼びます。

  原子どうしの衝突で光の波の位相が乱されるときの広がりも、均一な広がりです。一方ドップラー幅は、速さのちがう原子が、ちがう振動数のところで、それぞれ自然幅の細い線で吸うことで生じます（図9.1）。

  これを不均一な広がり（inhomogeneous broadening）と呼びます。両方があるときの線の形は、速さごとのローレンツ型の線を、ガウス型の割合で足し合わせたもので、ドップラー幅が自然幅よりずっと広ければ、中心はガウス型に、遠くのすそはローレンツ型に近くなります（図9.2）。
]

#zu("9.1", fig91, [ドップラーの広がり。速さ$v_z$のちがう原子の集まりが、それぞれ自然幅の細い線（橙）で光を吸い、合わせると幅の広いガウス型（青）になる。幅の比は目盛りどおりではない（ナトリウムのD線では約170~倍）。])

#zu("9.2", fig92, [半分の高さでの幅$W$が同じローレンツ型（橙、自然幅など）とガウス型（青、ドップラー幅）。縦は対数の目盛りで、山の高さを1にそろえた。ローレンツ型のすそは$(omega - omega_0)^(-2)$でゆっくり下がり、ガウス型のすそはとても速く下がる。])

#stuck[
  #qa(
    [線の幅は、測る装置の精度が足りないせいではないのですか。],
    [装置の分解能による広がりもありますが、自然幅とドップラー幅は、原子そのものと気体の状態で決まり、どんなに精密に測っても残ります。自然幅は、準位が有限の寿命しかないことによるもので、エネルギーと時間の関係$ℏ Gamma = ℏ slash tau$の表れです。],
  )
  #qa(
    [ドップラー幅の中の1~つの振動数のレーザー光は、どの原子に吸われるのですか。],
    [ステップ3の式で、その振動数に合う$v_z$をもった原子の集まりだけです。たとえばナトリウムで、光の振動数を中心から500~MHz高くすると、吸うのは光と同じ向きに約290~#box[m/s]で動く原子だけです（確認問題9.3）。光が原子の速さを選べることが、次の節で使われます。],
  )
]

#misread[
  「気体の温度を下げていけば、線の幅はいくらでも細くなる」というのは誤りです。小さくなるのはドップラー幅だけで、自然幅は準位の寿命で決まっているので残ります。

  自然幅より細い線を得るには、寿命の長い準位の組（原子時計の遷移など）を使います。
]

#summary[自然幅は、寿命で決まるローレンツ型の幅$Gamma = Gamma_1 + Gamma_2$です。\ ドップラー幅は熱運動によるガウス型の幅で、ふつうの気体ではずっと広いです。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  自然幅を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ1の$g_"L" (omega)$の面積が1で、山の高さが$2 slash (pi Gamma)$、半分の高さでの幅が$Gamma$であることを示しなさい。],
    [(2)　水素の2pの寿命は1.6~nsです。1sへの遷移（ライマン$alpha$線）の自然幅を、振動数とエネルギーで求めなさい（$ℏ = 6.58 times 10^(-16)$~eV·s）。],
    [(3)　上の準位の寿命が10~ns、下の準位の寿命が20~nsの遷移の自然幅を、振動数で求めなさい。幅が2~つの準位の幅の和になる理由も、ステップ2の係数の減り方から説明しなさい。],
  )
]

#exercise("s9.2", [9.2])[
  ドップラー幅を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ4のガウス型で、半分の高さになる$omega$を求め、ドップラー幅の式を導きなさい。],
    [(2)　ナトリウムのD線のドップラー幅を、300~Kで求めなさい。],
    [(3)　水素のライマン$alpha$線（波長121.6~nm、$m = 1.67 times 10^(-27)$~kg）のドップラー幅を、300~Kで求め、確認問題9.1(2)の自然幅とくらべなさい。],
  )
]

#exercise("s9.3", [9.3])[
  2~つの線の形をくらべます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　半分の高さでの幅$W$が同じローレンツ型とガウス型で、中心から$5 W$離れたところの高さを、それぞれの山の高さとの比で求めなさい。],
    [(2)　ガウス型の山の高さ$g_"D" (omega_0)$を、半分の高さでの幅$Delta omega$で表し、#box[第8節]で使った見積もり$1 slash Delta omega$とくらべなさい。],
    [(3)　ナトリウムのD線より500~MHz高い光を吸う原子の$v_z$を求め、500~Kの$sqrt(k_"B" T slash m)$とくらべなさい。ドップラー幅を不均一な広がりと呼ぶ理由も説明しなさい。],
  )
]

#deepdive[
  同じ振動数の強い光と弱い光を気体の中で逆向きに通すと、両方に合うのは$v_z = 0$の原子だけで、弱い光の吸収に自然幅ほどの細いくぼみが現れます（飽和吸収分光）。

  ドップラー幅に隠れた線を見るこうしたレーザーの精密な分光は、1981~年と2005~年のノーベル物理学賞の対象になりました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([寿命から自然幅を求め、両方の準位が崩れるときの幅を説明できる], [ステップ1・2、定義（自然幅）、#study-ref("read-12")[解説例「ナトリウムのD線の自然幅」]、よくある誤解、確認問題9.1]),
  ([ドップラー幅の式を導き、自然幅とくらべられる], [ステップ3・4、定義（ドップラー幅）、式を読む、#study-ref("read-13")[解説例「ナトリウムのD線のドップラー幅」]、確認問題9.2]),
  ([2~つの線の形のちがいと、均一・不均一な広がりを説明できる], [ステップ5、図9.1・9.2、手が止まりやすいところ、確認問題9.3]),
)

#nextsec([第10節　レーザー冷却])[
  光を吸うたびに原子が受け取る運動量と、ドップラー効果で速さを選ぶしくみを組み合わせて、原子の気体を1 mKより低い温度まで冷やします。
]
]
