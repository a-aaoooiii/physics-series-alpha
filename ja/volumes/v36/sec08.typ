#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：気体の中の1~つの分子の道すじ（模式図）。ほかの分子（灰色の円、直径d）にぶつかるたびに向きを変える。
// ぶつかるまでに進む距離の平均が平均自由行程 ℓ。右下は、分子の中心が半径dの円の中を通るとぶつかることを示す断面 σ = πd²。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pts = ((0.2, 0.6), (1.5, 1.3), (2.1, 0.3), (3.6, 0.9), (3.9, 2.0), (5.3, 1.6), (6.0, 0.4))
  for i in range(1, pts.len() - 1) {
    let (p0, p, p1) = (pts.at(i - 1), pts.at(i), pts.at(i + 1))
    let l0 = calc.sqrt(calc.pow(p.at(0) - p0.at(0), 2) + calc.pow(p.at(1) - p0.at(1), 2))
    let l1 = calc.sqrt(calc.pow(p1.at(0) - p.at(0), 2) + calc.pow(p1.at(1) - p.at(1), 2))
    let nx = (p.at(0) - p0.at(0)) / l0 - (p1.at(0) - p.at(0)) / l1
    let ny = (p.at(1) - p0.at(1)) / l0 - (p1.at(1) - p.at(1)) / l1
    let nl = calc.sqrt(nx * nx + ny * ny)
    circle((p.at(0) + 0.18 * nx / nl, p.at(1) + 0.18 * ny / nl), radius: 0.16, fill: c.gray-l, stroke: 0.6pt + c.sub)
  }
  line(..pts, stroke: 1.0pt + c.blue)
  for i in range(0, pts.len() - 1) {
    let p0 = pts.at(i)
    let p1 = pts.at(i + 1)
    let mx = (p0.at(0) + p1.at(0)) / 2
    let my = (p0.at(1) + p1.at(1)) / 2
    line((mx - 0.001 * (p1.at(0) - p0.at(0)), my - 0.001 * (p1.at(1) - p0.at(1))), (mx, my), stroke: 1.0pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.5))
  }
  circle(pts.at(0), radius: 0.07, fill: c.blue, stroke: none)
  content((1.25, 1.6), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$ell$ほど進んでぶつかる])
  // 断面の説明
  circle((8.0, 1.0), radius: 0.42, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  circle((8.0, 1.0), radius: 0.21, fill: c.gray-l, stroke: 0.6pt + c.sub)
  line((8.0, 1.0), (8.0 + 0.297, 1.0 + 0.297), stroke: 0.6pt + c.ink)
  content((8.32, 1.32), anchor: "south-west", lab(size: 8pt)[$d$])
  content((8.0, 0.45), anchor: "north", lab(size: 8pt)[半径$d$の円（$sigma = pi d^2$）])
})

// 図8.2：重力のもとで液体の中に浮かぶ小さな粒。下ほど数密度が大きい（点の数）。粒は抵抗を受けながら一定の速さで沈み（下向きの矢印、流れn v_d）、
// 数密度の差によるランダムウォークの流れ（上向きの矢印、−D dn/dz）とつり合う。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (3.2, 3.4), fill: c.blue-l, stroke: 0.8pt + c.ink)
  let rows = ((0.25, 9), (0.65, 7), (1.05, 5), (1.45, 4), (1.85, 3), (2.25, 2), (2.65, 1), (3.05, 1))
  for (y, k) in rows {
    for j in range(0, k) {
      let x = 0.25 + (j + 0.5) * 2.7 / k + 0.06 * calc.rem(j * 7 + int(y * 10), 3)
      circle((x, y), radius: 0.055, fill: c.ink, stroke: none)
    }
  }
  line((3.7, 2.6), (3.7, 1.6), stroke: 1.0pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  content((3.85, 2.1), anchor: "west", lab(size: 8pt, fill: c.orange)[沈む流れ$n v_"d"$])
  line((3.7, 0.6), (3.7, 1.4), stroke: 1.0pt + c.green, mark: (end: ">", fill: c.green, scale: 0.55))
  content((3.85, 1.0), anchor: "west", lab(size: 8pt, fill: c.green)[拡散の流れ$-D thin upright(d) n slash upright(d) z$])
  line((-0.4, 0.2), (-0.4, 3.2), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
  content((-0.4, 3.25), anchor: "south", lab(size: 8pt)[$z$])
})

#opener(no: 8, title: [輸送とブラウン運動], subtitle: [ぶつかるまでに進む距離から、拡散・粘性・熱伝導を見積もる])

#goals(time: [80〜100~分],
  [分子どうしがぶつかるまでに進む距離の平均（#strong[平均自由行程]）を求め、空気での大きさを見積もれる],
  [平均自由行程を使って、拡散係数・粘性率・熱伝導率（#strong[輸送係数]）を見積もり、粘性率が圧力によらないことを説明できる],
  [液体の中の小さな粒の拡散係数が$D = k_"B" T slash b$（#strong[アインシュタインの関係式]）になることを導き、ブラウン運動の広がりを見積もれる],
)

#prereq[第1・7節（大気の密度、マクスウェル分布）、第7巻第9節（散乱断面積）、第34巻第3・7・8節（分散の和、ガウス分布の和、ランダムウォーク、拡散係数）、第15巻第9節（流れの密度、熱伝導率、拡散方程式）、第3巻第3節（抵抗力）]

#part[なぜこれが必要？]

ここまでは、平衡にある気体を考えました。けれども、部屋のすみで香水のびんを開けると、においは少しずつ広がり、熱いお茶はまわりの空気で冷めていきます。

こうした、物質やエネルギーや運動量が運ばれる現象（輸送）は、平衡からのずれをもとに戻そうとする動きです。

輸送の速さは、分子どうしがどれくらいの頻度でぶつかるかで決まります。この節では、分子がぶつかるまでに進む距離を求め、それを使って拡散・粘性・熱伝導の係数を見積もります。

最後に、液体の中で小さな粒がふらふら動くブラウン運動（Brownian motion）のようすを、温度と抵抗で表します。

#recall(src: [第1・7節、第7巻第9節、第34巻第3・7・8節、第15巻第9節、第3巻第3節])[
  - マクスウェル分布（第7節）：速度の成分は、平均0、分散$k_"B" T slash m$のガウス分布で、平均の速さは$chevron.l v chevron.r = sqrt(8 k_"B" T slash (pi m))$です（300~Kの窒素で476~m/s。空気もほぼ同じです）。
  - 散乱断面積（第7巻第9節）：単位時間に散乱される数を、入ってくる粒子の流れ（単位面積・単位時間あたりの数）で割ったもので、的の見かけの面積です。
  - ランダムウォーク（第34巻第8節）：1~つの向きの位置の2乗の平均は$chevron.l x^2 chevron.r = 2 D t$、3~次元では$chevron.l r^2 chevron.r = 6 D t$です（$D$は拡散係数）。
  - 流れと拡散方程式（第15巻第9節）：熱の流れの密度は$bold(j) = -kappa nabla T$（$kappa$は熱伝導率）で、連続の式と合わせると拡散方程式になりました。粒子でも、第34巻の拡散方程式$partial n slash partial t = D thin partial^2 n slash partial z^2$を連続の式とくらべると、粒子の流れの密度は$j = -D thin partial n slash partial z$です。
  - 抵抗力（第3巻第3節）：ゆっくり動く小さな物体は、速さに比例する抵抗力$-b v$を受け、一定の力$F$のもとでは、速さ$F slash b$で動きます。
]

#part[ぶつかるまでに進む距離]

#step(1, [ぶつかる回数])[
  気体の分子を、直径$d$の球とみなします。分子の中心間の距離が$d$になると衝突します。相手の中心が半径$d$の円内を通ると衝突するので、衝突断面積は$sigma = pi d^2$です（図8.1）。

  注目する分子が、止まっている分子の中を速さ$v$で進むと、時間$t$のあいだに、体積$sigma v t$の筒の中の$n sigma v t$~個の分子にぶつかります（$n$は数密度）。

  実際には、ほかの分子も動いているので、$v$の代わりに相対速度の大きさの平均を使います。2~つの分子の速度は独立で、成分はどれも分散$k_"B" T slash m$のガウス分布です。

  独立なガウス分布の差もガウス分布で、分散は足し算になる（第34巻#box[第3・7節]）ので、速度の差の成分は分散$2 k_"B" T slash m$のガウス分布です。

  これは質量$m slash 2$の粒子の速度の分布と同じなので、相対速度の大きさの平均は$sqrt(2) chevron.l v chevron.r$です。したがって、1~つの分子が単位時間にぶつかる回数は$sqrt(2) n sigma chevron.l v chevron.r$です。
]

#zu("8.1", fig81, [気体の中の分子の道すじ（模式図）。ほかの分子にぶつかるたびに向きを変える。ぶつかるのは、相手の中心が自分の中心から$d$以内を通るときで、的の面積は$sigma = pi d^2$。])

#definition(title: [定義　平均自由行程])[
  分子がほかの分子にぶつかってから次にぶつかるまでに進む距離の平均を、#strong[平均自由行程]（mean free path）と呼びます。平均の速さを、単位時間にぶつかる回数で割って
  $ ell = (chevron.l v chevron.r) / (sqrt(2) n sigma chevron.l v chevron.r) = 1 / (sqrt(2) n sigma) $
  です。
]

#example("read-8",split:false,title: [室温の空気の平均自由行程])[
  300~K、$1.013 times 10^5$~Paの空気では、$n = P slash (k_"B" T) approx 2.45 times 10^25 space "m"^(-3)$です。分子の直径の目安を$d = 0.37$~nmとすると、$sigma = pi d^2 approx 4.3 times 10^(-19) space "m"^2$なので
  $ ell = 1 / (sqrt(2) times 2.45 times 10^25 times 4.3 times 10^(-19)) "m" approx 6.7 times 10^(-8) "m" $
  です。分子の大きさの約180~倍、分子どうしの平均の間隔（$n^(-1 slash 3) approx 3.4$~nm）の約20~倍です。ぶつかるまでの時間は、$ell slash chevron.l v chevron.r approx 6.7 times 10^(-8) slash 476$~s $approx 1.4 times 10^(-10)$~sです。
]

#part[輸送係数]

#step(2, [運ばれる量の流れ])[
  ある量の密度が、$z$の向きにゆっくり変わっているとします。$z$に垂直な面を通る分子は、平均して$ell$ほど離れたところで最後にぶつかり、その場所の値を運んできます。

  おおまかに、分子の6~分の1ずつが、6~つの向き（$plus.minus x$、$plus.minus y$、$plus.minus z$）に速さ$chevron.l v chevron.r$で動くとみなします。分子1~つが運ぶ量を$q(z)$とすると、面を下から上へ通る流れは$(1 slash 6) n chevron.l v chevron.r q(z - ell)$、上から下へは$(1 slash 6) n chevron.l v chevron.r q(z + ell)$なので、$q(z plus.minus ell)$を$ell$について1次まで展開すると、差し引きの流れの密度は
  $ j approx 1 / 6 n chevron.l v chevron.r (q(z - ell) - q(z + ell)) approx -1 / 3 n chevron.l v chevron.r ell (dif q) / (dif z) $
  です。運ぶ量を変えると、次の3~つの輸送が得られます。
  - #strong[拡散]（diffusion）：同じ種類の分子の一部に印をつけ、その広がりを調べます。これを自己拡散と呼び、印のついた分子の割合を$q$とします（印のついた分子の数密度は$n_1 = n q$）。印のついた分子の流れは$j = -D dif n_1 slash upright(d) z$の形で、$D approx chevron.l v chevron.r ell slash 3$です。
  - #strong[粘性]（viscosity）：$x$の向きの流れの速さ$u(z)$が$z$で変わるときは、運ぶのは運動量$q = m u$です。この流れが面に沿った向きの力（単位面積あたり$eta dif u slash upright(d) z$）になり、$eta approx n m chevron.l v chevron.r ell slash 3$を粘性率（viscosity）と呼びます。
  - #strong[熱伝導]（heat conduction）：運ぶのは分子1~つのエネルギー$q = c T$です（$c$は分子1~つあたりの定積熱容量）。$j = -kappa dif T slash upright(d) z$で、$kappa approx n c chevron.l v chevron.r ell slash 3$です。
]

#definition(title: [定義　輸送係数])[
  拡散係数$D$、粘性率$eta$、熱伝導率$kappa$のように、平衡からのずれ（密度・流れの速さ・温度の勾配）と、それが引き起こす流れとの比例の係数を、#strong[輸送係数]（transport coefficients）と呼びます。気体では、平均自由行程で次のように見積もれます。
  $ D approx 1 / 3 chevron.l v chevron.r ell, quad eta approx 1 / 3 n m chevron.l v chevron.r ell, quad kappa approx 1 / 3 n c chevron.l v chevron.r ell $
]

#readeq[
  - #strong[圧力によらない]：$ell = 1 slash (sqrt(2) n sigma)$なので、$eta approx m chevron.l v chevron.r slash (3 sqrt(2) sigma)$と$kappa$には$n$が残りません。気体を薄くすると、運ぶ分子は減りますが、分子が運ぶ距離$ell$がその分のびるからです。マクスウェルはこの予言を、1860年代に実験で確かめました。
  - #strong[大きさ]：#study-ref("read-8")[解説例「室温の空気の平均自由行程」]の空気では、$D approx 1.1 times 10^(-5)$~m²/#sym.wj;s、$eta approx 1.2 times 10^(-5)$~Pa·sです。実測の粘性率$1.8 times 10^(-5)$~Pa·sとくらべると、係数は粗いのですが、大きさの程度は合います。
  - #strong[確かめ]：$D$は、第34巻のランダムウォークで、1歩が$ell$ほど、1歩の時間が$ell slash chevron.l v chevron.r$ほどのときの$a^2 slash (2 tau)$と同じ程度です。
  - #strong[単位]：$n m chevron.l v chevron.r ell$は$"m"^(-3) dot "kg" dot "m/s" dot "m" = "kg/(m·s)" = "Pa·s"$で、粘性率の単位です。
]

#part[ブラウン運動]

#step(3, [重力のもとでのつり合い])[
  液体の中に、小さな粒がたくさん浮かんでいます。粒の質量から、粒が押しのけた液体の質量を引いたものを$m$と書くと、重力と浮力の合力は$m g$です。

  粒は、まわりの液体の分子にたたかれて、ランダムウォークをしています。この運動を#strong[ブラウン運動]（Brownian motion）と呼びます。拡散係数を$D$とすると、数密度に差があれば、多いほうから少ないほうへ$-D dif n slash upright(d) z$の流れが生じます。

  一方、粒は重力で沈み、抵抗力$-b v$とつり合う速さ$v_"d" = m g slash b$で下へ動くので、$n v_"d"$の流れが下向きに生じます（図8.2）。平衡では、2~つの流れが打ち消し合うので
  $ -n v_"d" - D (dif n) / (dif z) = 0, quad "つまり" quad n(z) prop ee^(-v_"d" z slash D) $
  です。ところが、第1節の#study-ref("read-1")[解説例「高さによる大気の密度」]のとおり、温度$T$の平衡ではボルツマン因子から$n(z) prop ee^(-m g z slash (k_"B" T))$です。2~つの指数を等しいとおくと、$v_"d" slash D = m g slash (k_"B" T)$で、$v_"d" = m g slash b$を入れると$D = k_"B" T slash b$です。
]

#zu("8.2", fig82, [重力のもとで液体に浮かぶ小さな粒。下ほど数密度が大きい。沈む流れ（橙）と、数密度の差による拡散の流れ（緑）が打ち消し合って、平衡になる。])

#definition(title: [定義　アインシュタインの関係式])[
  温度$T$の液体の中で、抵抗力の係数$b$（抵抗力$-b v$）をもつ粒の拡散係数は
  $ D = (k_"B" T) / b $
  です。これを#strong[アインシュタインの関係式]（Einstein relation）と呼びます。

  半径$a$の球が粘性率$eta$の液体の中をゆっくり動くときは、流体力学から$b = 6 pi eta a$が知られているので、$D = k_"B" T slash (6 pi eta a)$です。
]

#readeq[
  - #strong[意味]：$D$はゆらぎ（ランダムウォークの広がり）、$1 slash b$は外から力を加えたときの応答（力$F$で速さ$F slash b$）です。第4節と同じく、ゆらぎと応答が温度でつながっています。
  - #strong[単位]：$k_"B" T slash b$は$"J" slash ("N" dot "s/m") = "m"^2slash"s"$で、拡散係数の単位です。
  - #strong[確かめ]：$g$が消えたので、重力がなくても成り立ちます。
]

#example("read-9",split:false,title: [顕微鏡で見る粒の動き])[
  半径0.50~μmの球の粒が、293~Kの水（粘性率$1.0 times 10^(-3)$~Pa·s）の中にあります。
  $ D = (1.381 times 10^(-23) times 293) / (6 pi times 1.0 times 10^(-3) times 0.50 times 10^(-6)) space "m"^2slash"s" approx 4.3 times 10^(-13) space "m"^2slash"s" $
  なので、1~つの向きに1~秒で広がる距離は$sqrt(2 D t) approx 0.93$~μmです。顕微鏡で見える大きさです。ペランは1908年ごろ、こうした粒の動きを測り、アインシュタインの関係式から$k_"B"$とアボガドロ定数を求めて、原子が実在することを示しました。
]

#stuck[
  #qa(
    [ステップ2の「6~分の1ずつ6~つの向き」は、乱暴ではありませんか。],
    [係数の数値までは正しくありません。けれども、流れが$n chevron.l v chevron.r ell$に比例し、勾配に比例することはこの考えで正しく出ます。正確な係数を求めるには、平衡から少しずれた速度の分布を計算する必要があります。],
  )
]

#misread[
  「気体を薄くすると、ぶつかる分子が減るので、粘性も熱伝導も小さくなる」は誤りです。運ぶ分子の数は減りますが、平均自由行程がのびて、1~つの分子が遠くから運ぶようになるので、打ち消し合って変わりません。

  ただし、平均自由行程が容器の大きさを超えるほど薄くすると、この打ち消しは成り立たなくなります。
]

#summary[平均自由行程は$ell = 1 slash (sqrt(2) n sigma)$で、拡散係数は$chevron.l v chevron.r ell$に比例します。粘性率にはさらに質量密度、熱伝導率には単位体積あたりの熱容量が掛かります。\ 液体の中の粒の拡散係数は$D = k_"B" T slash b$です（アインシュタインの関係式）。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  300~Kの空気（分子の直径の目安0.37~nm）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平均自由行程が圧力に反比例することを示し、圧力1.0~Paと$1.0 times 10^(-6)$~Paでの平均自由行程を求めなさい。],
    [(2)　$1.0 times 10^(-6)$~Paの真空の容器（大きさ1~m）の中で、分子はおもに何にぶつかりますか。],
  )
]

#exercise("s8.2", [8.2])[
  300~Kのアルゴン（原子の質量$6.634 times 10^(-26)$~kg、直径の目安0.34~nm）について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　粘性率を見積もり、実測の$2.3 times 10^(-5)$~Pa·sとくらべなさい。],
    [(2)　温度を4~倍にすると、粘性率は何#sym.wj;倍になると予言されますか。温度を変えずに圧力を半分にすると、どうなりますか。],
  )
]

#exercise("s8.3", [8.3])[
  半径1.0~μmの球の粒が、293~Kの水（粘性率$1.0 times 10^(-3)$~Pa·s）の中にあります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　拡散係数を求めなさい。],
    [(2)　3~次元の位置の2乗の平均の平方根が10~μmになるまでの時間を求めなさい。],
  )
]

#deepdive[
  アインシュタインは1905年にこの関係式を導き、ブラウン運動の観察で分子の実在を確かめる方法を示しました。

  輸送係数の正確な係数は、平衡から少しずれた速度の分布を、衝突を考えて求める方法で計算します（このシリーズでは扱いません）。

  液体の粘性は第59巻第7節「ナビエ-ストークス方程式」で、ゆっくり動く球の抵抗$6 pi eta a$は第59巻第9節「粘性流の解」で、固体の中の熱の伝わり方は第52巻第7節「格子比熱と熱伝導」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([平均自由行程を求め、空気での大きさを見積もれる], [ステップ1、定義、図8.1、#study-ref("read-8")[解説例「室温の空気の平均自由行程」]、確認問題8.1]),
  ([輸送係数を見積もり、粘性率が圧力によらないことを説明できる], [ステップ2、定義、式を読む、手が止まりやすいところ、よくある誤解、確認問題8.2]),
  ([アインシュタインの関係式を導き、ブラウン運動の広がりを見積もれる], [ステップ3、図8.2、定義、#study-ref("read-9")[解説例「顕微鏡で見る粒の動き」]、確認問題8.3]),
)

#nextsec([第9節　グランドカノニカル分布])[
  エネルギーだけでなく、粒子もやりとりする系の確率の分布を求めます。
]
]
