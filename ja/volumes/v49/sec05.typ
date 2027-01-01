#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：電磁気のポテンシャル（第21・31巻）と線形化重力（この節）の対応表を、2列の箱で。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rows = (
    ([量], [$A^mu$（4元ポテンシャル）], [$h_(mu nu)$、$overline(h)_(mu nu)$]),
    ([変換], [$A^mu -> A^mu + partial^mu chi$], [$h_(mu nu) -> h_(mu nu) - partial_mu xi_nu - partial_nu xi_mu$]),
    ([変わらない量], [電場と磁場（$F_(mu nu)$）], [曲率テンソル（リッチテンソルも）]),
    ([ゲージの条件], [$partial_mu A^mu = 0$], [$partial^mu overline(h)_(mu nu) = 0$]),
    ([方程式], [$square A^mu = -mu_0 J^mu$], [$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$]),
    ([源の保存], [$partial_mu J^mu = 0$], [$partial^mu T_(mu nu) = 0$]),
  )
  let w0 = 2.2
  let w1 = 4.4
  let w2 = 5.6
  let h = 0.62
  rect((0, 0.05), (w0, h + 0.05), fill: c.gray-l, stroke: none)
  rect((w0, 0.05), (w0 + w1, h + 0.05), fill: c.orange-l, stroke: none)
  rect((w0 + w1, 0.05), (w0 + w1 + w2, h + 0.05), fill: c.blue-l, stroke: none)
  content((w0 + w1 / 2, h / 2 + 0.05), lab(size: 8pt)[電磁気（第21・31巻）])
  content((w0 + w1 + w2 / 2, h / 2 + 0.05), lab(size: 8pt)[線形化重力（この節）])
  for (k, (a, b, cc)) in rows.enumerate() {
    let y = -k * h
    line((0, y), (w0 + w1 + w2, y), stroke: 0.4pt + c.line)
    content((0.1, y - h / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[#a])
    content((w0 + 0.1, y - h / 2), anchor: "west", lab(size: 8pt)[#b])
    content((w0 + w1 + 0.1, y - h / 2), anchor: "west", lab(size: 8pt)[#cc])
  }
  line((0, -rows.len() * h), (w0 + w1 + w2, -rows.len() * h), stroke: 0.4pt + c.line)
})

// 図5.2：太陽のふちをかすめる光の曲がり 1.75 秒角の内訳。g_00（時間の部分）だけなら 0.875 秒角（ニュートンの
// 計算と同じ）、g_ij（空間の部分）が同じだけ加わって 1.75 秒角。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.2
  let bh = 0.5
  content((-0.15, 0.6 + bh / 2), anchor: "east", lab(size: 8pt)[一般相対論])
  rect((0, 0.6), (0.875 * s, 0.6 + bh), fill: c.blue.transparentize(55%), stroke: 0.6pt + c.blue)
  rect((0.875 * s, 0.6), (1.75 * s, 0.6 + bh), fill: c.green.transparentize(55%), stroke: 0.6pt + c.green)
  content((0.4375 * s, 0.6 + bh / 2), lab(size: 8pt)[$g_(0 0)$の分])
  content((1.3125 * s, 0.6 + bh / 2), lab(size: 8pt)[$g_(i j)$の分])
  content((1.75 * s + 0.12, 0.6 + bh / 2), anchor: "west", lab(size: 8pt)[1.75 秒角])
  content((-0.15, bh / 2 - 0.3), anchor: "east", lab(size: 8pt)[$g_(0 0)$だけ])
  rect((0, -0.3), (0.875 * s, -0.3 + bh), fill: c.blue.transparentize(55%), stroke: 0.6pt + c.blue)
  content((0.875 * s + 0.12, bh / 2 - 0.3), anchor: "west", lab(size: 8pt)[0.875 秒角（ニュートンの計算と同じ）])
  line((0, -0.5), (0, 1.3), stroke: 0.6pt + c.sub)
})

#opener(no: 5, title: [線形化した重力], subtitle: [平らな時空からの、小さなずれ])

#goals(time: [80〜100分],
  [$g_(mu nu) = eta_(mu nu) + h_(mu nu)$として、$h$の1~次までのクリストッフェル記号とリッチテンソルを求められる],
  [座標の小さな取りかえで$h_(mu nu)$がどう変わるかを求め、電磁気のゲージ変換と対応させて、ローレンツゲージを選べる],
  [#strong[線形化重力]の方程式$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$を導き、止まった質量のまわりでニュートンの重力に戻ることを確かめられる],
)

#prereq[#box[第2節]（アインシュタイン方程式）、#box[第21巻]#sym.wj;#box[第7節]（ゲージ変換、ローレンツゲージ）、#box[第31巻]#sym.wj;#box[第2節]（ダランベール演算子、4#sym.wj;元ポテンシャル）、#box[第48巻]#sym.wj;#box[第5・8節]（弱い重力の計量、ニュートン極限、光の曲がり）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

アインシュタイン方程式には計量やその微分の積が含まれます。こうした非線形の方程式を一般に解くのは困難です。

#box[第3節]では球対称という強い仮定で解けましたが、たとえば2~つの星が回り合う時空は、そう簡単には解けません。

地球の近くや太陽系の中では重力は弱く、遠くの天体から届く重力波による計量の変化もわずかです。

そこで、平らな時空の計量と実際の計量との差を$h_(mu nu)$とし、ずれの1~次までを残します。座標をうまく選ぶと、電磁気のポテンシャルと同じ形の波動方程式が得られます。#box[第6・7節]ではこの式を使って重力波を調べます。

#recall(src: [#box[第2節]、#box[第21巻]#sym.wj;#box[第7節]、#box[第31巻]#sym.wj;#box[第2節]、#box[第48巻]#sym.wj;#box[第5・8節]])[
  - アインシュタイン方程式（#box[第2節]）：$G_(mu nu) = R_(mu nu) - (1 slash 2) g_(mu nu) R$とエネルギー運動量テンソルを結ぶ$G_(mu nu) = 8 pi G T_(mu nu)$です（$c = 1$）。
  - 弱い重力（#box[第48巻]#sym.wj;#box[第5節]）：計量を$g_(mu nu) = eta_(mu nu) + h_(mu nu)$と書き、小さな$h$の2~乗を落としました。止まった質量のまわりでは$h_(0 0) = -2 Phi$（#h(1.2pt)$nabla^2 Phi = 4 pi G rho$）です。
  - 光の曲がり（#box[第48巻]#sym.wj;#box[第8節]）：衝突径数$b$の光は$4 G M slash b$（#box[第48巻]の単位では$4 M slash b$）曲がり、ニュートンの計算ではその半分でした。
  - ダランベール演算子（#box[第31巻]#sym.wj;#box[第2節]）：$square = partial_mu partial^mu = nabla^2 - partial^2 slash partial t^2$（$c = 1$）です。4#sym.wj;元ポテンシャル$A^mu$は、ローレンツゲージで$square A^mu = -mu_0 J^mu$を満たしました。
  - ゲージ変換（#box[第21巻]#sym.wj;#box[第7節]、#box[第31巻]#sym.wj;#box[第2節]）：好きな関数$chi$で$A^mu -> A^mu + partial^mu chi$と変えても、電場と磁場は変わりません。$square chi = -partial_mu A^mu$を満たす$chi$を選ぶと、ローレンツゲージの条件$partial_mu A^mu = 0$を満たすようにできました。
]

#part[小さなずれで書く]

#step(1, [添字の上げ下げと逆行列])[
  $g_(mu nu) = eta_(mu nu) + h_(mu nu)$で、$h$の1~次だけを残します。$h$の添字の上げ下げは、ミンコフスキー計量$eta$で行います（$h^mu""_nu = eta^(mu alpha) h_(alpha nu)$、$h^(mu nu) = eta^(mu alpha) eta^(nu beta) h_(alpha beta)$）。

  $eta$との差は$h$の2~次だからです。トレースを$h = h^mu""_mu = eta^(mu nu) h_(mu nu)$と書きます。逆行列は
  $ g^(mu nu) = eta^(mu nu) - h^(mu nu) $
  です。$(eta_(mu alpha) + h_(mu alpha))(eta^(alpha nu) - h^(alpha nu)) = delta^nu_mu + h_mu""^nu - h_mu""^nu + (h "の2次") = delta^nu_mu$だからです。
]

#definition(title: [定義　線形化重力])[
  計量を平らな時空からの小さなずれ$g_(mu nu) = eta_(mu nu) + h_(mu nu)$で書き、アインシュタイン方程式を$h$の1~次までで扱う近似を、#strong[線形化重力]（linearized gravity）と呼びます。
]

#step(2, [クリストッフェル記号とリッチテンソル])[
  クリストッフェル記号は$Gamma^lambda_(mu nu) = (1 slash 2) g^(lambda sigma) (partial_mu g_(sigma nu) + partial_nu g_(sigma mu) - partial_sigma g_(mu nu))$でした（#box[第47巻]#sym.wj;#box[第4節]）。#h(1.2pt)$partial eta = 0$なので、かっこの中は$partial h$で、すでに1~次です。

  前の$g^(lambda sigma)$は$eta^(lambda sigma)$にしてよく
  $ Gamma^lambda_(mu nu) = 1 / 2 eta^(lambda sigma) (partial_mu h_(sigma nu) + partial_nu h_(sigma mu) - partial_sigma h_(mu nu)) $
  です。リッチテンソル$R_(mu nu) = partial_lambda Gamma^lambda_(nu mu) - partial_nu Gamma^lambda_(lambda mu) + (Gamma Gamma "の項")$では、$Gamma Gamma$の項は2~次なので落とします。上の式から
  $ partial_lambda Gamma^lambda_(nu mu) = 1 / 2 (partial_lambda partial_nu h^lambda""_mu + partial_lambda partial_mu h^lambda""_nu - square h_(mu nu)), quad Gamma^lambda_(lambda mu) = 1 / 2 partial_mu h $
  です。右の式では、添字を縮約するとかっこの第1~項と第3~項が打ち消し合います。この2式をリッチテンソルの式に戻すと
  $ R_(mu nu) = 1 / 2 (partial_lambda partial_mu h^lambda""_nu + partial_lambda partial_nu h^lambda""_mu - square h_(mu nu) - partial_mu partial_nu h) $
  です。
]

#part[ゲージ変換]

#step(3, [座標の小さな取りかえ])[
  座標を$x'^mu = x^mu + xi^mu (x)$と少しだけずらします（$xi$は$h$と同じくらい小さい）。計量の変わり方の式で、#h(1.2pt)$partial x^alpha slash partial x'^mu = delta^alpha_mu - partial_mu xi^alpha$を使い、$h$や$xi$の2~次を落とすと
  $ g'_(mu nu) = (delta^alpha_mu - partial_mu xi^alpha)(delta^beta_nu - partial_nu xi^beta)(eta_(alpha beta) + h_(alpha beta)) = eta_(mu nu) + h_(mu nu) - partial_mu xi_nu - partial_nu xi_mu $
  です（$xi_nu = eta_(nu alpha) xi^alpha$）。新しい座標でも$g' = eta + h'$の形で、
  $ h'_(mu nu) = h_(mu nu) - partial_mu xi_nu - partial_nu xi_mu $
  です。座標を取りかえただけで、時空そのものは同じです。実際、#h(1.2pt)$partial_mu xi_nu + partial_nu xi_mu$をステップ2のリッチテンソルの式に入れると0になり、曲率テンソルも変わりません（確認問題5.2(1)）。

  電磁気で$A^mu -> A^mu + partial^mu chi$としても場が変わらないのと同じ形なので、この変換もゲージ変換と呼びます（図5.1）。
]

#step(4, [トレースを逆にしたずれと、ローレンツゲージ])[
  式を簡単にするため、トレースを逆にした量
  $ overline(h)_(mu nu) = h_(mu nu) - 1 / 2 eta_(mu nu) h $
  を使います。$eta^(mu nu) eta_(mu nu) = 4$なので$overline(h) = h - 2 h = -h$で、逆に$h_(mu nu) = overline(h)_(mu nu) - (1 slash 2) eta_(mu nu) overline(h)$です。ゲージ変換では、$h$が$-2 partial_alpha xi^alpha$だけ変わるので
  $ overline(h)'_(mu nu) = overline(h)_(mu nu) - partial_mu xi_nu - partial_nu xi_mu + eta_(mu nu) partial_alpha xi^alpha $
  です。この発散をとると、第3~項と第4~項の発散が打ち消して
  $ partial^mu overline(h)'_(mu nu) = partial^mu overline(h)_(mu nu) - square xi_nu $
  です。$square xi_nu = partial^mu overline(h)_(mu nu)$を満たす$xi$を選べば（電磁気の$chi$と同じく、源のある波動方程式なので解があります）、新しい座標では
  $ partial^mu overline(h)_(mu nu) = 0 $
  にできます。これを、電磁気にならって、重力のローレンツゲージと呼びます。
]

#zu("5.1", fig51, [電磁気のポテンシャルと線形化重力の対応。どちらも、ゲージ変換で変わらない量が物理的な量で、ローレンツゲージでは源のある波動方程式になる。])

#part[線形化した方程式]

#step(5, [ローレンツゲージでの方程式])[
  ローレンツゲージでは、$h^lambda""_nu = overline(h)^lambda""_nu - (1 slash 2) delta^lambda_nu overline(h)$と$partial_lambda overline(h)^lambda""_nu = 0$から
  $ partial_lambda h^lambda""_nu = -1 / 2 partial_nu overline(h) = 1 / 2 partial_nu h $
  です。ステップ2の式の第1~項と第2~項はどちらも$(1 slash 2) partial_mu partial_nu h$になり、第4~項と打ち消して
  $ R_(mu nu) = -1 / 2 square h_(mu nu), quad R = eta^(mu nu) R_(mu nu) = -1 / 2 square h $
  です。アインシュタインテンソルは
  $ G_(mu nu) = -1 / 2 square h_(mu nu) + 1 / 4 eta_(mu nu) square h = -1 / 2 square (h_(mu nu) - 1 / 2 eta_(mu nu) h) = -1 / 2 square overline(h)_(mu nu) $
  なので、$G_(mu nu) = 8 pi G T_(mu nu)$は次の形になります。
]

#theorem(title: [定理　線形化したアインシュタイン方程式])[
  ローレンツゲージ$partial^mu overline(h)_(mu nu) = 0$では、アインシュタイン方程式は$h$の1~次で
  $ square overline(h)_(mu nu) = -16 pi G T_(mu nu) $
  になります（$c = 1$）。
]

#readeq[
  - #strong[意味]：10~個の成分$overline(h)_(mu nu)$が、それぞれ電磁気の$A^mu$と同じ形の波動方程式を満たします。源の変化は、光と同じ速さで伝わります（#box[第6節]）。
  - #strong[符号]：電磁気の$square A^mu = -mu_0 J^mu$と同じ符号です。止まった正の質量からは$overline(h)_(0 0) > 0$が生じます（ステップ6）。
  - #strong[単位]：$h$は単位のない数です。SIでは右辺は$-16 pi G T_(mu nu) slash c^4$です。
  - #strong[確かめ]：両辺の発散をとると、左辺はゲージの条件から0なので、#h(1.2pt)$partial^mu T_(mu nu) = 0$が必要です。これは、$h$の1~次の近似での保存の式（#box[第1節]）です。
]

#step(6, [止まった質量のまわり])[
  止まった物質（$T_(0 0) = rho$、ほかの成分は小さい）がつくる、時間によらない場では$square = nabla^2$です。$overline(h)_(0 0)$の式は$nabla^2 overline(h)_(0 0) = -16 pi G rho$で、#h(1.2pt)$nabla^2 Phi = 4 pi G rho$とくらべて$overline(h)_(0 0) = -4 Phi$です。

  ほかの成分は源が小さいので0とします。トレースは$overline(h) = eta^(0 0) overline(h)_(0 0) = 4 Phi$なので、$h_(mu nu) = overline(h)_(mu nu) - (1 slash 2) eta_(mu nu) overline(h)$から
  $ h_(0 0) = -4 Phi + 1 / 2 times 4 Phi = -2 Phi, quad h_(i j) = 0 - 1 / 2 delta_(i j) times 4 Phi = -2 Phi delta_(i j) $
  です。計量は
  $ upright(d) s^2 = -(1 + 2 Phi) dif t^2 + (1 - 2 Phi)(dif x^2 + dif y^2 + dif z^2) $
  です。$g_(0 0)$は#box[第48巻]のニュートン極限と一致します。低速の物体の加速度はこの成分だけで決まりますが、空間の対角成分にも同じ大きさの補正$-2 Phi$が現れます。
]

#example("read-7",split:false,title: [光の曲がりの半分は、空間の曲がり])[
  ステップ6の計量で、$x$の向きに進む光を考えます。$upright(d) s^2 = 0$から
  $ (dif x) / (dif t) = sqrt((1 + 2 Phi) / (1 - 2 Phi)) approx 1 + 2 Phi $
  です（$Phi$の1~次）。重力源に近いところ（$Phi$が負で、絶対値が大きい）ほど、座標で測った光の速さは遅く、光は屈折するように重力源の側へ曲がります。

  もし$g_(i j)$の$-2 Phi$がなければ、#h(1.2pt)$sqrt(1 + 2 Phi) approx 1 + Phi$で、遅れ方は半分です。屈折と同じく、曲がる角は光の進む向きに垂直な向きの遅れ方の違いで決まるので、曲がる角も半分です。

  #box[第48巻]#sym.wj;#box[第8節]の光の曲がり$4 G M slash b$のうち、$g_(0 0)$による半分$2 G M slash b$は、光を速さ$c$の粒子とみたニュートン力学の計算と同じで、残りの半分は空間の曲がりによるものです（図5.2）。太陽のふちでは、それぞれ0.875~秒角です。
]

#zu("5.2", fig52, [太陽のふちをかすめる光は1.75~秒角曲がります。時間成分$g_(0 0)$による角度を青、空間成分$g_(i j)$による角度を緑で示しました。どちらも0.875~秒角です。])

#misread[
  ゲージを変えると$h_(mu nu)$の値が変わります。それでも、線形近似で求めた曲率はゲージ変換で変わりません。たとえば、自由落下する粒子どうしの相対加速度を測れば、潮汐力を生む曲率が分かります。

  電磁気でも、$A^mu$は選び方で変わりますが、電場と磁場は変わりません。ステップ6の計量も、ローレンツゲージという座標の選び方で書いたものです。
]

#summary[$g = eta + h$の1~次では、座標の取りかえは$h$のゲージ変換です。\ ローレンツゲージでは、方程式は$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$になります。]

#exercise("E5-0", [トレースを2回逆にする],kind:[例題])[
計量の符号を$(-,+,+,+)$とします。ある点でトレースを逆にしたずれは$overline(h)_(0 0)=6 epsilon$だけが0でありません。元のずれの対角成分を求め、変換し直して確認してください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $h$の1~次の計算を確かめます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ2の式から、ローレンツゲージでは$R_(mu nu) = -(1 slash 2) square h_(mu nu)$になることを示し、線形化した方程式を導きなさい。],
    [(2)　時間によらない$h_(0 0) = -2 Phi$、$h_(i j) = -2 Phi delta_(i j)$、$h_(0 i) = 0$について、$Gamma^i_(0 0)$と$Gamma^0_(0 i)$を求めなさい。],
    [(3)　（2）の計量で、ゆっくり動く物体の加速度$-Gamma^i_(0 0)$がニュートンの$-partial_i Phi$になることを確かめなさい。],
  )
]

#exercise("s5.2", [5.2])[
  ゲージ変換を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$h_(mu nu) = partial_mu xi_nu + partial_nu xi_mu$をステップ2の式に入れ、$R_(mu nu) = 0$になることを示しなさい。],
    [(2)　ステップ4の$partial^mu overline(h)'_(mu nu) = partial^mu overline(h)_(mu nu) - square xi_nu$を確かめなさい。],
    [(3)　$xi^0 = epsilon t$、$xi^i = 0$（$epsilon$は小さな定数）のとき、$h'_(0 0)$を求めなさい。これは時計の単位をどう変えたことにあたり、$Phi$にとってどんな意味がありますか。],
  )
]

#exercise("s5.3", [5.3])[
  止まった質量のまわりを調べます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　質量$M$の点のまわりで、$overline(h)_(0 0) = 4 G M slash r$が$nabla^2 overline(h)_(0 0) = -16 pi G rho$を満たす（$r != 0$で$nabla^2 (1 slash r) = 0$）ことと、$g_(i j) = (1 + 2 G M slash r) delta_(i j)$になることを示しなさい。],
    [(2)　弱い静的な重力で$g_(0 0)=-(1+2 Phi)$、$g_(0 i)=0$とします。$g_(i j)=delta_(i j)$に$-2 Phi delta_(i j)$の補正を加えます。$g_(i j)$の補正がない場合とある場合の、座標で測った光の速さを$Phi$の1~次で求め、光の曲がりが2~倍になる理由を説明しなさい。],
    [(3)　地球の表面（$Phi = -7.0 times 10^(-10)$）で、座標で測った光の速さは、1からどれだけずれていますか。],
  )
]

#deepdive[
  線形化重力では、重力の場そのもののエネルギーは$h$の2~次なので、方程式の右辺に入りません。

  重力波が運ぶエネルギーを求めるには、2~次の項まで考える必要があり、その結果を#box[第7節]で使います。

  レーダーの電波が太陽のそばを往復するときに生じるシャピロ遅延にも、ステップ6の空間成分$g_(i j)$が関係します。1960~年代の終わりから、惑星や探査機との電波の往復でこの遅れが確かめられています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$h$の1~次までのクリストッフェル記号とリッチテンソルを求められる], [ステップ1・2、定義（線形化重力）、確認問題5.1]),
  ([座標の小さな取りかえとゲージ変換を対応させ、ローレンツゲージを選べる], [ステップ3・4、図5.1、よくある誤解、確認問題5.2]),
  ([線形化したアインシュタイン方程式を導き、止まった質量のまわりでニュートンの重力に戻ることを確かめられる], [ステップ5・6、定理（線形化したアインシュタイン方程式）、式を読む、#study-ref("read-7")[解説例「光の曲がりの半分は、空間の曲がり」]、図5.2、確認問題5.1(1)・5.3]),
)

#nextsec([第6節　重力波])[
  物質のない場所では$square overline(h)_(mu nu) = 0$で、これは光の速さで伝わる波の方程式です。この波（重力波）の形と、通りすぎるときに物体の間隔がどう変わるかを調べます。
]
]
