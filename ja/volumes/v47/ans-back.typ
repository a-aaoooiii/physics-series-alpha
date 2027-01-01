#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [反変と共変の成分の変わり方を、具体的な座標で計算し、積や外積がテンソルとして変わることを示せること。], back: [#box[第1節]ステップ2〜5の反変と共変、テンソルの変換則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$partial x' slash partial x = 1$、#h(1.2pt)$partial x' slash partial y = 1$、#h(1.2pt)$partial y' slash partial x = 0$、#h(1.2pt)$partial y' slash partial y = 1$なので
  $ V'^1 = 1 times 0 + 1 times 1 = 1, quad V'^2 = 0 times 0 + 1 times 1 = 1 $
  です。逆に解くと$x = x' - y'$、$y = y'$なので、$f = x' - y'$で、$W'_1 = 1$、$W'_2 = -1$です。もとの座標では$W = (1, 0)$、$V = (0, 1)$で$W_i V^i = 0$、新しい座標でも$1 times 1 + (-1) times 1 = 0$で、変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$U'^i = (partial x'^i slash partial x^k) U^k$、$V'^j = (partial x'^j slash partial x^l) V^l$をかけると
  $ T'^(i j) = U'^i V'^j = (partial x'^i) / (partial x^k) (partial x'^j) / (partial x^l) U^k V^l = (partial x'^i) / (partial x^k) (partial x'^j) / (partial x^l) T^(k l) $
  で、上の添字ごとに$partial x' slash partial x$が1~つずつかかる$(2, 0)$#sym.wj;型のテンソルです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　共変ベクトルの変わり方から
  $ A'_(i j) = (partial x^k) / (partial x'^i) (partial x^l) / (partial x'^j) W_k U_l - (partial x^k) / (partial x'^j) (partial x^l) / (partial x'^i) W_k U_l $
  です。第2~項の和の文字$k$と$l$の名前を取りかえると、$(partial x^k slash partial x'^i)(partial x^l slash partial x'^j) W_l U_k$なので
  $ A'_(i j) = (partial x^k) / (partial x'^i) (partial x^l) / (partial x'^j) (W_k U_l - W_l U_k) = (partial x^k) / (partial x'^i) (partial x^l) / (partial x'^j) A_(k l) $
  で、$(0, 2)$#sym.wj;型のテンソルです。新しい座標でも$A'_(j i) = W'_j U'_i - W'_i U'_j = -A'_(i j)$で、反対称はどの座標でも成り立ちます。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [座標の式から計量を求め、逆行列で添字を上げ、計量から角度と長さを読めること。], back: [#box[第2節]ステップ1〜4、#study-ref("read-2")[解説例「極座標の勾配」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dif x = 2 u dif u - 2 v dif v$、$dif y = 2 v dif u + 2 u dif v$なので
  $ dif x^2 + dif y^2 = (4 u^2 + 4 v^2) dif u^2 + (4 v^2 + 4 u^2) dif v^2 + 2 (-4 u v + 4 u v) dif u dif v $
  です。$dif u dif v$の項は0で、$dif s^2 = 4 (u^2 + v^2)(dif u^2 + dif v^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　計量は対角なので、$g^(u u) = g^(v v) = 1 slash (4 (u^2 + v^2))$、$g^(u v) = 0$です。$f = x = u^2 - v^2$の微分は$partial_u f = 2 u$、#h(1.2pt)$partial_v f = -2 v$なので
  $ g^(i j) partial_j f = 1 / (4 (u^2 + v^2)) (2 u, -2 v) = 1 / (2 (u^2 + v^2)) (u, -v) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g_(u v) = 0$なので、2~つの向きのなす角の余弦は0で、$90 degree$です。$(1, 1)$では$g_(u u) = 8$なので、長さは$sqrt(8) dif u = 2 sqrt(2) dif u$です。実際に$v=1$を保って$u$を$1$から$1+h$まで増やすと、道のりは
  $ integral_1^(1+h) 2 sqrt(u^2+1) dif u approx 2 sqrt(2) h $
  です。ここでは$h>0$を小さくとり、被積分関数を出発点での値に置きかえました。$0.01$進むには$dif u = 0.01 slash (2 sqrt(2)) approx 0.0035$です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [曲面の表し方から第一基本形式と面積を求め、面に沿った円周の長さから曲がりの大きさを計算できること。], back: [#box[第3節]ステップ3〜5、#study-ref("read-3")[解説例「地球の上の円」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(r)_rho = (cos phi, sin phi, rho slash a)$、$bold(r)_phi = (-rho sin phi, rho cos phi, 0)$なので
  $ E = 1 + rho^2 / a^2, quad F = 0, quad G = rho^2, quad dif s^2 = (1 + rho^2 / a^2) dif rho^2 + rho^2 dif phi^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　面積要素は$sqrt(E G - F^2) dif rho dif phi$で、係数は次のとおりです。
  $ sqrt(E G - F^2) = rho sqrt(1 + rho^2 / a^2) $
  $w = 1 + rho^2 slash a^2$とおくと、$rho dif rho = (a^2 slash 2) dif w$なので
  $ integral_0^(2 pi) integral_0^(rho_1) rho sqrt(1 + rho^2 / a^2) dif rho dif phi = 2 pi times a^2 / 2 integral_1^(1 + rho_1^2 slash a^2) sqrt(w) dif w = (2 pi a^2) / 3 ((1 + rho_1^2 / a^2)^(3 slash 2) - 1) $
  です。$rho_1 << a$では$(1 + x)^(3 slash 2) approx 1 + 3 x slash 2$から$pi rho_1^2$に戻ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　頂点から$phi$が一定の線に沿った距離は
  $ s = integral_0^rho sqrt(1 + t^2 / a^2) dif t = integral_0^rho (1 + t^2 / (2 a^2) + dots.c) dif t = rho + rho^3 / (6 a^2) + dots.c $
  です。$C = 2 pi rho$なので$2 pi s - C = pi rho^3 slash (3 a^2) + dots.c$、$s^3 = rho^3 + dots.c$で
  $ lim_(s -> 0) 3 / pi (2 pi s - C) / s^3 = 3 / pi times pi / (3 a^2) = 1 / a^2 $
  です。頂点では、半径$a$の球面と同じ曲がりです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [計量からクリストッフェル記号を求め、共変成分の共変微分を計算できること。], back: [#box[第4節]の定理「クリストッフェル記号と計量」、#study-ref("qs4.1")[確認問題4.1(2)]、#box[第2節]ステップ4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(rho rho) = A$、$g_(phi phi) = rho^2$はどちらも$rho$だけの関数で、$g^(rho rho) = 1 slash A$、$g^(phi phi) = 1 slash rho^2$です。#box[第4節]の定理から
  $ Gamma^rho_(rho rho) = 1 / 2 g^(rho rho) partial_rho g_(rho rho) = A' / (2 A), quad Gamma^rho_(phi phi) = -1 / 2 g^(rho rho) partial_rho g_(phi phi) = -rho / A, quad Gamma^phi_(rho phi) = 1 / 2 g^(phi phi) partial_rho g_(phi phi) = 1 / rho $
  です。ほかの成分（$Gamma^rho_(rho phi)$、$Gamma^phi_(rho rho)$、$Gamma^phi_(phi phi)$）は、$phi$での微分か$g_(rho phi) = 0$の微分しか含まないので0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$V_k = g_(k j) V^j$なので$V_rho = 0$、$V_phi = rho^2$です。#h(1.2pt)$nabla_j V_k = partial_j V_k - Gamma^m_(j k) V_m = partial_j V_k - Gamma^phi_(j k) rho^2$から
  $ nabla_rho V_rho = 0, quad nabla_rho V_phi = 2 rho - 1 / rho rho^2 = rho, quad nabla_phi V_rho = 0 - 1 / rho rho^2 = -rho, quad nabla_phi V_phi = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$nabla_rho V_phi + nabla_phi V_rho = rho - rho = 0$、$2 nabla_rho V_rho = 0$、$2 nabla_phi V_phi = 0$なので、すべての$j$、$k$で0です。平面の直交座標では、$V_x = -y$、$V_y = x$から$partial_x V_x = partial_y V_y = 0$、#h(1.2pt)$partial_x V_y + partial_y V_x = 1 - 1 = 0$で、同じ式が成り立ちます（$A = 1$の極座標では、この流れは$V^phi = 1$です）。テンソルの式なので、1~つの座標で成り立てば、どの座標でも成り立ちます（#box[第1節]の式を読む）。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [計量の行列式から面積要素とラプラシアンを作り、知っている関数で確かめられること。], back: [#box[第5節]の定理「共変発散」、ステップ1・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g = 16 (u^2 + v^2)^2$なので、面積要素は$sqrt(g) dif u dif v = 4 (u^2 + v^2) dif u dif v$です。
  $ integral_0^1 integral_0^1 4 (u^2 + v^2) dif u dif v = 4 (1 / 3 + 1 / 3) = 8 / 3 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sqrt(g) g^(u u) = sqrt(g) g^(v v) = 1$なので
  $ nabla^2 f = 1 / sqrt(g) (partial_u (sqrt(g) g^(u u) partial_u f) + partial_v (sqrt(g) g^(v v) partial_v f)) = 1 / (4 (u^2 + v^2)) (partial_u^2 f + partial_v^2 f) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = u^2 - v^2$では$partial_u^2 x + partial_v^2 x = 2 - 2 = 0$なので$nabla^2 x = 0$です。$x^2 + y^2 = (u^2 + v^2)^2$では
  $ partial_u^2 (u^2 + v^2)^2 = 12 u^2 + 4 v^2, quad partial_v^2 (u^2 + v^2)^2 = 4 u^2 + 12 v^2 $
  で、和は$16 (u^2 + v^2)$です。$4 (u^2 + v^2)$で割って$nabla^2 (x^2 + y^2) = 4$で、直交座標の$partial_x^2 + partial_y^2$と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [円すい面の測地線と平行移動を計算し、切り開いた平面で理由を説明できること。], back: [#box[第6節]ステップ3・5、#study-ref("fig-6.1")[図6.1]、#study-ref("qs3.1")[確認問題3.1]の円すい])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(rho rho) = 1$、$g_(phi phi) = rho^2 sin^2 alpha$から、$Gamma^rho_(phi phi) = -rho sin^2 alpha$、$Gamma^phi_(rho phi) = Gamma^phi_(phi rho) = 1 slash rho$、ほかは0です。測地線の方程式は
  $ dot.double(rho) - rho sin^2 alpha thin dot(phi)^2 = 0, quad dot.double(phi) + 2 / rho dot(rho) dot(phi) = 0 $
  です。2~つめに$rho^2$をかけると$upright(d)(rho^2 dot(phi)) slash upright(d) s = rho^2 dot.double(phi) + 2 rho dot(rho) dot(phi) = 0$なので、$rho^2 dot(phi)$は一定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif psi = sin alpha dif phi$なので$dif s^2 = upright(d) rho^2 + rho^2 dif psi^2$で、平面の極座標と同じです。$phi$が$0$から$2 pi$まで変わると、$psi$は$0$から$2 pi sin alpha$までで、円すいを切り開いた中心角$2 pi sin alpha$の扇形になります。平面の測地線は直線なので、円すいの測地線は、扇形の上の直線です（扇形の2~つの辺は、つながっています）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$rho = rho_0$に沿って$s = phi$とすると、平行移動の方程式は$upright(d) V^rho slash upright(d) phi = rho_0 sin^2 alpha V^phi$、$upright(d) V^phi slash upright(d) phi = -V^rho slash rho_0$です。長さのある成分$u = V^rho$、$w = rho_0 sin alpha V^phi$では
  $ (dif u) / (dif phi) = sin alpha thin w, quad (dif w) / (dif phi) = -sin alpha thin u $
  で、#box[第6節]のステップ3と同じ形です。1~周でその場所の$(rho, phi)$の向きに対して$2 pi sin alpha$、$alpha = 30 degree$では$180 degree$~回ります。

  切り開いた扇形の上では、ベクトルは同じ向きのまま運ばれ、$(rho, phi)$の向きのほうが中心角$2 pi sin alpha$だけ回るからです。

  平面なら$(rho, phi)$の向きは$2 pi$~回るので、戻ったベクトルは出発の向きと同じですが、円すいでは$2 pi (1 - sin alpha) = 180 degree$ずれます。

  頂点以外では$R = 0$ですが、この円は頂点を囲み、このずれの分の曲がりが、とがった頂点に集まっています。頂点を囲まない閉じた道では、回りません。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [回転対称な面の曲率テンソルとガウス曲率を一般の形で計算し、回転放物面と球面にあてはめられること。], back: [#box[第7節]ステップ4・5、#study-ref("qout4")[到達テスト4(1)]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　定義で$i = rho$、$j = phi$、$k = rho$、$l = phi$とおきます。$Gamma^rho_(rho phi) = 0$、$Gamma^phi_(phi phi) = 0$なので
  $ R^rho""_(phi rho phi) = partial_rho Gamma^rho_(phi phi) + Gamma^rho_(rho rho) Gamma^rho_(phi phi) - Gamma^rho_(phi phi) Gamma^phi_(rho phi) $
  です。#h(1.2pt)$partial_rho (-rho slash A) = -1 slash A + rho A' slash A^2$なので
  $ R^rho""_(phi rho phi) = -1 / A + (rho A') / A^2 - (rho A') / (2 A^2) + 1 / A = (rho A') / (2 A^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R_(rho phi rho phi) = g_(rho rho) R^rho""_(phi rho phi) = rho A' slash (2 A)$、$g = A rho^2$なので、$K = (rho A' slash (2 A)) slash (A rho^2) = A' slash (2 rho A^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回転放物面では$A' = 2 rho slash a^2$なので
  $ K = 1 / (a^2 (1 + rho^2 slash a^2)^2) $
  で、頂点（$rho = 0$）では$1 slash a^2$です。#study-ref("qout3")[到達テスト3(3)]で円周から求めた値と一致します。球面では$A' = (2 rho slash a^2)(1 - rho^2 slash a^2)^(-2)$、$A^2 = (1 - rho^2 slash a^2)^(-2)$なので、$K = (2 rho slash a^2) slash (2 rho) = 1 slash a^2$です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [2~次元のリッチテンソルとスカラー曲率をガウス曲率から求め、曲率の積分を計算し、縮約したビアンキの恒等式を使えること。], back: [#box[第8節]ステップ2・6、#study-ref("qs8.3")[確認問題8.3]、#box[第7節]の「式を読む」の大きな領域])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~次元では$R_(j l) = K g_(j l)$、$R = 2 K$なので、$A = 1 + rho^2 slash a^2$として
  $ R_(rho rho) = K A = 1 / (a^2 A), quad R_(phi phi) = K rho^2 = rho^2 / (a^2 A^2), quad R_(rho phi) = 0, quad R = 2 / (a^2 A^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　面積要素は$sqrt(A) rho dif rho dif phi$なので
  $ integral K dif A = 2 pi integral_0^(rho_1) rho / (a^2 A^(3 slash 2)) dif rho $
  です。$w = A$とおくと$rho dif rho slash a^2 = upright(d) w slash 2$なので
  $ integral K dif A = pi integral_1^W w^(-3 slash 2) dif w = 2 pi (1 - 1 / sqrt(W)), quad W = 1 + rho_1^2 / a^2 $
  です。$rho_1 -> infinity$では$2 pi$に近づきます。半径$a$の半球面は$K = 1 slash a^2$、面積$2 pi a^2$なので、#h(1.2pt)$integral K dif A = 2 pi$で、同じ値です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　3~次元なので$g^(i m) g_(m i) = 3$で
  $ R_(j l) = g^(i m) R_(m j i l) = k (3 g_(j l) - g_(j l)) = 2 k g_(j l), quad R = 6 k $
  です。$R^(i j) - (1 slash 2) g^(i j) R = 2 k g^(i j) - 3 k g^(i j) = -k g^(i j)$なので、縮約したビアンキの恒等式は
  $ 0 = nabla_i (-k g^(i j)) = -g^(i j) partial_i k $
  です（#h(1.2pt)$nabla g = 0$、スカラーの共変微分はふつうの微分）。$g_(j m)$をかけると$partial_m k = 0$で、$k$は定数です。
  ]
]
