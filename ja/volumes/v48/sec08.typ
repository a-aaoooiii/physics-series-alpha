#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 光の道すじを、u'' + u = 3u²（M = 1）を ψ = π − φ で数値積分して求める（ルンゲ-クッタ）。
// u(0) = 0、u'(0) = 1/b（左の遠くから高さ b で来る光）。点は (x, y) = (−cos ψ / u, sin ψ / u)。
#let null-ray(b, rmax, h: 0.004) = {
  let u = 0.0
  let v = 1.0 / b
  let psi = 0.0
  let pts = ()
  let f(w) = 3 * w * w - w
  while psi < 2.5 * calc.pi {
    if u > 1.0 / rmax { pts.push((-calc.cos(psi) / u, calc.sin(psi) / u)) }
    let k1u = v
    let k1v = f(u)
    let k2u = v + h / 2 * k1v
    let k2v = f(u + h / 2 * k1u)
    let k3u = v + h / 2 * k2v
    let k3v = f(u + h / 2 * k2u)
    let k4u = v + h * k3v
    let k4v = f(u + h * k3u)
    u = u + h / 6 * (k1u + 2 * k2u + 2 * k3u + k4u)
    v = v + h / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
    psi = psi + h
    if u < 0 { break }
  }
  pts
}

// 図8.1：中性子星（R = 5.8M、灰）のそばを通る光の道すじ（M を単位、縦横同じ縮尺）。左から高さ b = 7.5M、10M、14M、20M で来て、
// 星のほうへ曲がる。曲がる角は 56°、34°、21°、14°（弱い重力の式 4M/b では 31°、23°、16°、11°）。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.11
  let xw = 24.0
  let yw = 10.0
  circle((0, 0), radius: 5.8 * s, fill: c.gray-l, stroke: 0.6pt + c.sub)
  content((0, -5.8 * s - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[中性子星])
  line((-xw * s, 0), (xw * s, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  let rays = ((7.5, c.red, [7.5]), (10.0, c.orange, [10]), (14.0, c.green, [14]), (20.0, c.blue, [20]))
  for (b, col, t) in rays {
    let pts = null-ray(b, 80.0).filter(p => calc.abs(p.at(0)) <= xw and p.at(1) >= -yw).map(p => (p.at(0) * s, p.at(1) * s))
    line(..pts, stroke: 1.1pt + col)
    content((-xw * s - 0.08, b * s), anchor: "east", lab(size: 7.5pt, fill: col)[$b = #t M$])
  }
})

// 図8.2：重力レンズ（大げさに描いたもの）。光源 S、レンズの天体 L、観測者 O が一直線。S を出た光は L の上下を距離 b で通り、
// 角 α だけ曲がって O に届く。O は、届いた光の向き（角 θ_E）に像を見る（破線）。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xs = 0.0
  let xl = 4.0
  let xo = 7.0
  let b = 0.9
  line((xs, 0), (xo, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for sg in (1, -1) {
    line((xs, 0), (xl, sg * b), (xo, 0), stroke: 1.2pt + c.orange)
    // 像の向き：O から届いた光の向きを、光源の面までのばす
    let yi = sg * b * (xo - xs) / (xo - xl)
    line((xo, 0), (xs, yi), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
    circle((xs, yi), radius: 0.07, fill: white, stroke: 0.8pt + c.orange)
  }
  content((xs - 0.12, b * (xo - xs) / (xo - xl)), anchor: "east", lab(size: 7.5pt)[像])
  content((xs - 0.12, -b * (xo - xs) / (xo - xl)), anchor: "east", lab(size: 7.5pt)[像])
  circle((xs, 0), radius: 0.08, fill: c.orange, stroke: none)
  content((xs - 0.12, 0), anchor: "east", lab(size: 7.5pt)[光源 S])
  circle((xl, 0), radius: 0.16, fill: c.sub, stroke: none)
  content((xl, -0.25), anchor: "north", lab(size: 7.5pt)[レンズ L])
  circle((xo, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((xo + 0.12, 0), anchor: "west", lab(size: 7.5pt)[観測者 O])
  // θ_E の弧（O のところ）
  let th = calc.atan(b / (xo - xl))
  arc((xo, 0), start: 180deg - th, stop: 180deg, radius: 1.3, anchor: "origin", stroke: 0.6pt + c.ink)
  content((xo - 1.6, 0.2), anchor: "east", lab(size: 7.5pt)[$theta_"E"$])
  // b の寸法
  line((xl, 0.18), (xl, b), stroke: 0.5pt + c.ink, mark: (start: ">", end: ">", scale: 0.4, fill: c.ink))
  content((xl + 0.08, b / 2 + 0.08), anchor: "west", lab(size: 7.5pt)[$b$])
  // 距離
  line((xl, -1.15), (xo, -1.15), stroke: 0.5pt + c.ink, mark: (start: ">", end: ">", scale: 0.4, fill: c.ink))
  content(((xl + xo) / 2, -1.2), anchor: "north", lab(size: 7.5pt)[$D_"L"$])
  line((xs, -2.5), (xo, -2.5), stroke: 0.5pt + c.ink, mark: (start: ">", end: ">", scale: 0.4, fill: c.ink))
  content(((xs + xo) / 2, -2.55), anchor: "north", lab(size: 7.5pt)[$D_"S"$])
})

#opener(no: 8, title: [光の曲がり], subtitle: [太陽のそばを通る星の光は、1.75~秒角曲がる])

#goals(time: [100〜120分],
  [光の世界線（#strong[ヌル測地線]）を固有時の代わりのパラメーターで書き、光の軌道の方程式$u'' + u = 3 M u^2$を導いて、光が円を描く$r = 3 M$を説明できる],
  [太陽のふちを通る光が$4 M slash b$、つまり1.75~秒角曲がることを導ける],
  [#strong[重力レンズ]で、像の輪の角を見積もれる],
)

#prereq[#box[第4節]（測地線方程式）、#box[第6節]（保存量）、#box[第7節]（軌道の方程式の作り方）、#box[第7巻]#sym.wj;#box[第9節]（衝突径数）、#box[第29巻]#sym.wj;#box[第6節]（不変間隔）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

万有引力は質量に比例するので、質量をもたない光が曲がるかどうかは、ニュートンの重力だけでは決まりません。

けれども等価原理によると、自由落下する箱の中で光はまっすぐ進むので、外から見ると、物体と同じように落ちながら進みます（#box[第1節]）。

一般相対論は、太陽のふちをかすめる星の光が1.75~秒角曲がると予言し、1919~年の日食の観測で確かめられました。

この節では、光の世界線の方程式を立てて、この角を導きます。さらに、手前の天体の重力で遠くの天体の像がゆがむ、重力レンズを調べます。

#recall(src: [#box[第4・6・7節]、#box[第7巻]#sym.wj;#box[第9節]、#box[第29巻]#sym.wj;#box[第6節]])[
  - 不変間隔（#box[第29巻]#sym.wj;#box[第6節]）：光の世界線の上では、となりあう2点の間隔が$upright(d) s^2 = 0$です。
  - 測地線方程式（#box[第4節]）：$(1 slash 2) g_(mu nu) dot(x)^mu dot(x)^nu$のオイラー-ラグランジュ方程式が測地線方程式で、その解の上では$g_(mu nu) dot(x)^mu dot(x)^nu$が一定です。
  - 保存量（#box[第6節]）：道すじは赤道面にとれて、そこでのシュヴァルツシルト計量$upright(d) s^2 = -(1 - 2 M slash r) dif t^2 + dif r^2 slash (1 - 2 M slash r) + r^2 dif phi^2$が$t$と$phi$によらないので、$E = (1 - 2 M slash r) dot(t)$と$L = r^2 dot(phi)$が一定です。
  - 軌道の方程式の作り方（#box[第7節]）：$u = 1 slash r$とし、$dot(r) = -L u'$（$'$は$phi$での微分）で$dot(r)^2$の式を$phi$の式に直して、$phi$で微分します。
  - 衝突径数（#box[第7巻]#sym.wj;#box[第9節]）：遠くから進んでくる直線と、それに平行で中心を通る直線の距離$b$です。
]

#part[光の世界線]

#step(1, [固有時の代わりのパラメーター])[
  光の世界線の上では$upright(d) s^2 = 0$なので、固有時はどこでも0で、#box[第4節]のように$tau$で微分できません。

  そこで、世界線にそって別のパラメーター$lambda$をとります。等価原理によると、自由落下する箱の中では、光は直線の世界線$x^mu = x_0^mu + k^mu lambda$（$k^mu$は一定）を進みます。

  箱の中は$Gamma = 0$の座標なので（#box[第4節]の式を読む）、これは測地線方程式の$tau$を$lambda$にかえた式を満たします。

  この式は$(1 slash 2) g_(mu nu) dot(x)^mu dot(x)^nu$のオイラー-ラグランジュ方程式なので、どの座標でも同じ形で成り立ち、解の上で$g_(mu nu) dot(x)^mu dot(x)^nu$は一定です。光ではその値が0です。
]

#definition(title: [定義　ヌル測地線とアフィンパラメーター])[
  $ (dif^2 x^mu) / (dif lambda^2) + Gamma^mu_(alpha beta) (dif x^alpha) / (dif lambda) (dif x^beta) / (dif lambda) = 0, quad g_(mu nu) (dif x^mu) / (dif lambda) (dif x^nu) / (dif lambda) = 0 $
  を満たす曲線を#strong[ヌル測地線]（null geodesic）と呼び、パラメーター$lambda$を#strong[アフィンパラメーター]（affine parameter）と呼びます。光の世界線はヌル測地線です。
]

#readeq[
  - #strong[取りかえてよいパラメーター]：$lambda$を$a lambda + lambda_0$（$a$、$lambda_0$は定数）に取りかえても、同じ形の式です。$lambda^2$のような取りかえでは、余分な項がつきます。
  - #strong[ドット]：この節では、ドットは$lambda$での微分です。保存量$E$、$L$の導き方は、$tau$を$lambda$に変えるだけで#box[第6節]と同じです。
]

#step(2, [光の保存量と衝突径数])[
  赤道面で、規格化の式$g_(mu nu) dot(x)^mu dot(x)^nu = -1$（#box[第4節]）の右辺が0に変わるので、#box[第6節]の確認問題6.3（2）と同じ計算で
  $ dot(r)^2 = E^2 - (1 - (2 M) / r) L^2 / r^2 $
  です。$lambda$を$a$~倍に取りかえると、$E$と$L$はどちらも$1 slash a$~倍になるので、光の道すじを決めるのは比$b = L slash E$です。

  遠くでは$upright(d) t slash upright(d) lambda = E$、$r^2 upright(d) phi slash upright(d) lambda = L$なので、$r^2 upright(d) phi slash upright(d) t = L slash E$です。速さ1でまっすぐ進む光では、これは中心から光の直線までの距離なので、$b$は衝突径数です。
]

#step(3, [光の軌道の方程式])[
  $u = 1 slash r$とおき、$dot(r) = -L u'$を入れて$L^2$で割ると
  $ u'^2 = 1 / b^2 - u^2 + 2 M u^3 $
  です。$phi$で微分すると$2 u' u''=-2u u'+6 M u^2 u'$です。$u' != 0$のところで$2 u'$で割り、孤立した折り返し点では極限をとります。円軌道では$u'=0$が続くので、動径の測地線方程式と光の条件から直接$u=3 M u^2$を得ます。
]

#theorem(title: [定理　光の軌道の方程式])[
  シュヴァルツシルト時空の赤道面を進む光の道すじは、$u = 1 slash r$を$phi$の関数とみると
  $ (dif^2 u) / (dif phi^2) + u = 3 M u^2 $
  に従います。
]

#readeq[
  - #strong[$M = 0$では直線]：$u'' + u = 0$の解$u = sin(phi - phi_0) slash b$は、$r sin(phi - phi_0) = b$で、中心から距離$b$の直線です（確認問題8.1(1)）。
  - #strong[物体との比較]：#box[第7節]の物体の式から$M slash L^2$の項がなくなった形です。$3 M u^2$の項は、$u$にくらべて$3 M u$の大きさで、太陽のふちでは$6 times 10^(-6)$ほどです。
]

#example("read-9",split:false,title: [光が円を描く半径])[
  $u$が一定の道すじでは、$u = 3 M u^2$から$u = 1 slash (3 M)$、つまり$r = 3 M$で、光が円を描いて回ります。この半径の球面を#strong[光子球]と呼びます。

  $u'^2 = 1 slash b^2 - u^2 (1 - 2 M u)$の$u^2 (1 - 2 M u)$は$u = 1 slash (3 M)$で最大値$1 slash (27 M^2)$をとるので、$b < 3 sqrt(3) M approx 5.2 M$の光は中心へ落ちこみ、$b$がそれより大きい光は戻っていきます（確認問題8.1(2)）。

  円の道すじは、少しずれると離れていくので不安定です。太陽では$3 M = 4.4$~km、太陽の質量の1.4~倍の中性子星でも$6.2$~kmで、どちらも星の中にあります。
]

#part[光の曲がる角]

#step(4, [直線からのずれ])[
  $M = 0$の解を、$phi = pi slash 2$で中心に最も近づく直線$u_0 = sin phi slash b$にとり、$u = u_0 + u_1$（$u_1$は$M$の1~次）とします。$u_1$は
  $ u''_1 + u_1 = 3 M u_0^2 = (3 M) / b^2 sin^2 phi = (3 M) / (2 b^2) (1 - cos 2 phi) $
  を満たします。右辺の定数の項には、定数$3 M slash (2 b^2)$が対応します。$cos 2 phi$の項には、$(cos 2 phi)'' + cos 2 phi = -3 cos 2 phi$なので$(M slash (2 b^2)) cos 2 phi$が対応します。合わせて
  $ u = (sin phi) / b + M / (2 b^2) (3 + cos 2 phi) $
  です（$sin phi$、$cos phi$の項を足しても、$b$や向きを少し変えた光になるだけです）。
]

#step(5, [遠くでの向き])[
  光が遠くにあるのは$u = 0$のところです。$phi$が0に近いところでは$sin phi approx phi$、$cos 2 phi approx 1$なので
  $ phi / b + (2 M) / b^2 = 0, quad phi = -(2 M) / b $
  です。同じように、$phi = pi + delta$（$delta$は小さい）では$sin phi approx -delta$から$delta = 2 M slash b$です。光は$phi = pi + 2 M slash b$の向きから来て、$phi = -2 M slash b$の向きへ去るので、回った角は$pi + 4 M slash b$です。直線なら$pi$なので、次の定理になります。
]

#theorem(title: [定理　光の曲がり])[
  シュヴァルツシルト時空で、衝突径数$b$の光は、天体のほうへ
  $ Delta phi = (4 M) / b $
  だけ曲がります（$M << b$。SIでは$4 G M slash (c^2 b)$）。
]

#zu("8.1", fig81, [中性子星（半径$5.8 M$）のそばを通る光（縦横同じ縮尺）。曲がる角は$b = 7.5 M$で$56 degree$、$20 M$で$14 degree$（$4 M slash b$では$31 degree$、$11 degree$）。])

#readeq[
  - #strong[ニュートンの2~倍]：光を速さ1の粒子とみなしてニュートンの重力で曲げると$2 M slash b$です（確認問題8.2(2)）。一般相対論の値はその2~倍で、残りの半分は、空間の曲がり（$g_(r r)$）から来ます（深追い注意）。
  - #strong[強い重力]：$b$が$M$の数倍だと、角は$4 M slash b$よりずっと大きくなります（図8.1）。
]


#example("read-10",split:false,title: [太陽のふちをかすめる光])[
  太陽の$M = 1.48$~km、半径$b = 6.96 times 10^8$~mを入れると
  $ Delta phi = (4 times 1.48 times 10^3) / (6.96 times 10^8) approx 8.5 times 10^(-6) "rad" approx 1.75 med "秒角" $
  です。観測者は光が届いた方向に星を見ます。光は太陽のほうへ曲がるので、届いた光をまっすぐ逆にたどると、星は実際よりも太陽から離れて見えます。

  1919~年の皆既日食で星の位置のずれが測られ、およそこの大きさ（1.6〜2.0~秒角）であることがわかりました。

  いまは電波の観測で、予言と1万分の1ほどの精度で一致しています。
]

#part[重力レンズ]

#definition(title: [定義　重力レンズ])[
  手前の天体の重力で、その向こうにある天体の光が曲がり、像の位置がずれたり、像がいくつもできたり、明るく見えたりすることを#strong[重力レンズ]（gravitational lensing）と呼びます。
]

#step(6, [像の輪の角])[
  光源S、レンズの天体L、観測者Oが一直線に並ぶとします。OからLまでの距離を$D_"L"$、Sまでを$D_"S"$、LからSまでを$D_"LS" = D_"S" - D_"L"$とします。

  Sを出た光がLの横を距離$b$で通り、曲がってOに届くとき、Oから見たLと像の向きのなす角を$theta_"E"$とすると、$theta_"E" = b slash D_"L"$です（図8.2）。

  光の傾きは、SからLまでが$b slash D_"LS"$、LからOまでが$b slash D_"L"$なので、曲がった角は
  $ alpha = b / D_"LS" + b / D_"L" = (b D_"S") / (D_"L" D_"LS") $
  です。これが$4 M slash b$に等しいので$b^2 = 4 M D_"L" D_"LS" slash D_"S"$で
  $ theta_"E" = b / D_"L" = sqrt((4 M D_"LS") / (D_"L" D_"S")) $
  です。観測者、レンズ、光源が一直線に並ぶと、この直線のまわりに光の道すじを回しても同じ条件を満たします。そのため、像は角半径$theta_"E"$の輪になります。これをアインシュタインリングと呼びます。
]

#zu("8.2", fig82, [重力レンズ（角を大きく描いたもの）。光源Sを出た光は、レンズの天体Lの上下を通って曲がり、観測者Oに届く。Oは、届いた光の向き（角$theta_"E"$）に像を見る。3~つが一直線なら、像は輪になる。])

#example("read-11",split:false,title: [星による重力レンズ])[
  太陽と同じ質量の星（$M = 1.48$~km）がレンズで、$D_"L" = 4$~kpc、$D_"S" = 8$~kpcとします。1~pc $= 3.09 times 10^16$~mなので
  $ D_"LS" / (D_"L" D_"S") = 1 / (8 "kpc") = 1 / (2.47 times 10^20 "m") $
  で
  $ theta_"E" = sqrt((4 times 1.48 times 10^3) / (2.47 times 10^20)) approx 4.9 times 10^(-9) "rad" approx 1 times 10^(-3) med "秒角" $
  です。像は分けて見えないほど近いのですが、レンズの星が光源の前を横切るとき、光源が明るくなるようすが、実際に観測されています。
]

#stuck[
  #qa(
    [光は質量がないのに、なぜ重力で曲がるのですか。],
    [一般相対論では、重力は物体にはたらく力ではなく、時空の曲がりです。光も物体も、曲がった時空の「まっすぐな線」（測地線）を進むので、質量によらずに曲がります。等価原理から言えば、自由落下する箱の中でまっすぐ進む光は、外から見ると、箱と一緒に落ちています。],
  )
]

#misread[
  「太陽のそばの星は、光が曲がるので、太陽のほうへずれて見える」は誤りです。光は太陽のほうへ曲がって届くので、届いた向きをたどった先、つまり太陽から離れる向きにずれて見えます。
]

#summary[光の世界線は、アフィンパラメーターで書いたヌル測地線です。\ 衝突径数$b$の光は$4 M slash b$曲がり、太陽のふちでは1.75~秒角です。]

#exercise("E8-0", [輪の大きさから星の質量を測る],kind:[例題])[
$G=c=1$とします。観測者から星までの距離は$10^20$~mで、星の真後ろにある光源までの距離はその2~倍です。

重力レンズが作る輪の直径が$2.0 times 10^(-8)$#sym.wj;ラジアンのとき、星の質量を長さで求めてください。宇宙の膨張は無視します。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  光の道すじを調べます（$G = c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　規格化の式$g_(mu nu) dot(x)^mu dot(x)^nu = 0$と保存量$E$、$L$から、光の軌道の方程式を導きなさい。また$M = 0$で、$u = sin(phi - phi_0) slash b$が$u'' + u = 0$と$u'^2 + u^2 = 1 slash b^2$を満たし、中心から距離$b$の直線を表すことを確かめなさい。],
    [(2)　$W(u) = u^2 (1 - 2 M u)$が$u = 1 slash (3 M)$で最大値$1 slash (27 M^2)$をとることを示し、遠くから来た光が中心へ落ちこむ$b$の範囲を求めなさい。],
    [(3)　中性子星（$M = 2.07$~km、$R = 12$~km）の表面をかすめる光の衝突径数$b$を求めなさい。$b > R$であることは、何を意味しますか。],
  )
]

#exercise("s8.2", [8.2])[
  曲がる角の大きさを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　木星（$M = 1.41$~m、半径$6.99 times 10^7$~m）のふちをかすめる光の曲がりを、秒角で求めなさい。],
    [(2)　光を速さ1の粒子とみなし、直線$x = t$、$y = b$にそってニュートンの引力を受けるとして、横向きに受ける速度$integral_(-infinity)^infinity M b slash (b^2 + t^2)^(3 slash 2) dif t$から、曲がる角が$2 M slash b$になることを示しなさい（$G = c = 1$）。],
    [(3)　白色矮星のシリウスB（$M = 1.51$~km、半径$5.6 times 10^6$~m）のふちをかすめる光は、何分角曲がりますか（1~分角は60~秒角）。],
    [(4)　ステップ4で、中心に最も近づく向きを$phi = 0$にとり、$u_0 = cos phi slash b$から同じ計算をして、曲がる角が$4 M slash b$になることを確かめなさい。],
  )
]

#exercise("s8.3", [8.3])[
  重力レンズの輪を見積もります（1~pc $= 3.09 times 10^16$~m）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　太陽の質量の0.5~倍の星が$D_"L" = 2$~kpcにあり、光源が$D_"S" = 8$~kpcにあるときの$theta_"E"$を、秒角で求めなさい。],
    [(2)　$D_"S"$を決めたとき、レンズの面での輪の半径$b = theta_"E" D_"L"$が最大になるのは、$D_"L" = D_"S" slash 2$のときであることを示しなさい。],
    [(3)　$D_"L" = 1$~Gpcにある、質量が太陽の$10^12$~倍の銀河（$M = 1.48 times 10^15$~m）がレンズで、光源が$D_"S" = 2$~Gpcにあるときの$theta_"E"$を、秒角で求めなさい（宇宙の膨張による距離のちがいは考えない）。],
  )
]

#deepdive[
  太陽のそばを通る電波は、曲がるだけでなく、遅れて届きます（シャピロ遅延）。2002~年に土星へ向かう探査機カッシーニとの電波のやりとりで測られ、この遅れが、一般相対論の予言と10万分の2ほどの精度で一致することが、2003~年に報告されました。

  遅れの計算も、この節のヌル測地線と保存量でできます。式を読むの「残りの半分」は、規格化の式で$g_(r r)$を1に置きかえてステップ2〜5と同じ計算をすると、曲がる角が$2 M slash b$になることで確かめられます。

  時間の部分と空間の部分が半分ずつ加わることは、#box[第49巻]#sym.wj;#box[第5節]「線形化した重力」で、弱い重力の計量から確かめます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([光の世界線をヌル測地線として書き、保存量を使える], [ステップ1・2、定義（ヌル測地線）、式を読む（1~つめ）、確認問題8.1(1)(3)]),
  ([光の軌道の方程式を導き、$r = 3 M$を説明できる], [ステップ3、定理（光の軌道の方程式）、#study-ref("read-9")[解説例「光が円を描く半径」]、確認問題8.1]),
  ([光が$4 M slash b$曲がることを導ける], [ステップ4・5、定理（光の曲がり）、図8.1、#study-ref("read-10")[解説例「太陽のふちをかすめる光」]、よくある誤解、確認問題8.2]),
  ([重力レンズの輪の角を見積もれる], [定義（重力レンズ）、ステップ6、図8.2、#study-ref("read-11")[解説例「星による重力レンズ」]、確認問題8.3]),
)

#nextsec([第9節　衛星の時計])[
  GPS衛星の時計が、地上の時計にくらべて1~日に約38~マイクロ秒進むことを、重力による進みと、速さによる遅れの両方から計算します。
]
]
