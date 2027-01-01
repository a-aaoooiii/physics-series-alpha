#import "/template/physics.typ": *

#ans-chapter([第1節　テンソル])

#answer("s1.1", [1.1], aim: [極座標の取りかえの行列とその逆行列を計算し、反変ベクトルと共変ベクトルの成分を求めて、組み合わせが座標によらないことを確かめられること。], back: [#study-ref("qin1")[入口テスト1]のヤコビアンと連鎖律])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r>0$で、$x = r cos phi$、$y = r sin phi$から
  $ (partial x) / (partial r) = cos phi, quad (partial x) / (partial phi) = -r sin phi, quad (partial y) / (partial r) = sin phi, quad (partial y) / (partial phi) = r cos phi $
  です。行列式は$r$です。逆行列の各行は$(cos phi,sin phi)$と$(-sin phi slash r,cos phi slash r)$です。#study-ref("read-1")[解説例「一様なベクトルを極座標で表す」]で求めたこの逆行列を左からかけると、最初の行の成分は
  $ (partial r) / (partial x) (partial x) / (partial r) + (partial r) / (partial y) (partial y) / (partial r) = cos^2 phi + sin^2 phi = 1 $
  $ (partial r) / (partial x) (partial x) / (partial phi) + (partial r) / (partial y) (partial y) / (partial phi) = -r sin phi cos phi + r sin phi cos phi = 0 $
  です。同じように計算すると、$(phi, r)$の成分は0、$(phi, phi)$の成分は$sin^2 phi + cos^2 phi = 1$なので、積は単位行列です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　極座標では$r = a$、$phi = omega t$なので、$V^r = 0$、$V^phi = omega$です。直交座標では$x = a cos omega t$、$y = a sin omega t$なので、$V^x = -a omega sin phi$、$V^y = a omega cos phi$です。取りかえの式に入れると
  $ V^r = cos phi thin V^x + sin phi thin V^y = 0, quad V^phi = -(sin phi) / a V^x + (cos phi) / a V^y = omega $
  で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$f = r^2$なので、#h(1.2pt)$partial_r f = 2 r$、#h(1.2pt)$partial_phi f = 0$です。$V^r partial_r f + V^phi partial_phi f = 0 times 2 a + omega times 0 = 0$です。これは$dif f slash upright(d) t$で、円の上を動く点では原点からの距離が変わらないことを表します。
  ]
]

#answer("s1.2", [1.2], aim: [テンソルの変わり方の式から、縮約した値と対称性が保たれることを示し、ふつうの偏微分がテンソルにならない例を見つけられること。], back: [#box[第1節]ステップ4・5の縮約と変換則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　変わり方の式で$j = i$として足すと
  $ T'^i""_i = (partial x'^i) / (partial x^k) (partial x^l) / (partial x'^i) T^k""_l = delta^l_k T^k""_l = T^k""_k $
  です（$i$について先に足すと、$(partial x^l slash partial x'^i)(partial x'^i slash partial x^k) = delta^l_k$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　変わり方の式で$i$と$j$を入れかえると
  $ T'_(j i) = (partial x^k) / (partial x'^j) (partial x^l) / (partial x'^i) T_(k l) = (partial x^l) / (partial x'^i) (partial x^k) / (partial x'^j) T_(l k) = T'_(i j) $
  です。2~つめの等号では、和の文字$k$と$l$を入れかえ、$T_(l k) = T_(k l)$を使いました。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　直交座標では$V^x = 1$、$V^y = 0$がどこでも同じなので、偏微分はすべて0です。極座標では$V^r = cos phi$なので、#h(1.2pt)$partial_phi V^r = -sin phi$で、一般には0ではありません。テンソルなら、1~つの座標ですべての成分が0のとき、どの座標でも0のはずです（式を読む）。したがって、#h(1.2pt)$partial_j V^i$はテンソルではありません。取りかえの行列が場所によって変わり、その微分が加わるためです（#box[第4節]で直します）。
  ]
]

#answer("s1.3", [1.3], aim: [回転とローレンツ変換を一般の取りかえの特別な場合として扱い、電磁場テンソルから不変量を作り、成分の変わり方を確かめられること。], back: [#study-ref("qin4")[入口テスト4]の添字の上げ下げ、#box[第31巻]#sym.wj;#box[第3節]の電磁場テンソル])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　回転では、ステップ6のとおり$partial x^k slash partial x'^i = R_(i k)$なので、$T'_(i j) = R_(i k) R_(j l) T_(k l)$（行列で$T' = R T R^upright(T)$）です。ローレンツ変換を逆に解くと$x^nu = (Lambda^(-1))^nu""_mu x'^mu$で、$Lambda$は定数なので、#h(1.2pt)$partial x^nu slash partial x'^mu = (Lambda^(-1))^nu""_mu$です。$A'_mu = eta_(mu nu) A'^nu$は、$Lambda^upright(T) eta Lambda = eta$から$eta Lambda = (Lambda^(-1))^upright(T) eta$なので
  $ A'_mu = eta_(mu nu) Lambda^nu""_rho A^rho = (Lambda^(-1))^sigma""_mu eta_(sigma rho) A^rho = (partial x^sigma) / (partial x'^mu) A_sigma $
  で、共変ベクトルの変わり方です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$F_(mu nu) F^(mu nu)$を、時間と空間の組（$F_(0 i) F^(0 i)$と$F_(i 0) F^(i 0)$）と、空間どうしの組（$F_(i j) F^(i j)$）に分けます。$F_(0 i) = -F^(0 i) = -E_i slash c$（時間の添字が1~つ下がるので符号が変わる）なので、$F_(0 i) F^(0 i) = -(E_x^2 + E_y^2 + E_z^2) slash c^2 = -E^2 slash c^2$で、$F_(i 0) F^(i 0)$も同じです。空間どうしは$F^(1 2) = B_z$などで符号が変わらず、$i < j$と$i > j$の両方から$2 B^2$が出ます。合わせて
  $ F_(mu nu) F^(mu nu) = -2 E^2 / c^2 + 2 B^2 = 2 (B^2 - E^2 / c^2) $
  です。上と下の添字をすべて組にして足した量なので、慣性系によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Lambda^0""_0 = Lambda^1""_1 = gamma$、$Lambda^0""_1 = Lambda^1""_0 = -gamma beta$で、ほかの$Lambda^0""_rho$、$Lambda^1""_sigma$は0です。$F^(0 0) = F^(1 1) = 0$なので、残るのは
  $ F'^(0 1) = Lambda^0""_0 Lambda^1""_1 F^(0 1) + Lambda^0""_1 Lambda^1""_0 F^(1 0) = gamma^2 F^(0 1) - gamma^2 beta^2 F^(0 1) = F^(0 1) $
  です（$F^(1 0) = -F^(0 1)$、$gamma^2 (1 - beta^2) = 1$）。運動の向きの電場$E_x$は変わりません。
  ]
]
