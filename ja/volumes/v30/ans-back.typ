#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [4元ベクトルの内積で、時間的・空間的・光的を見分け、時間的なベクトルと直交するベクトルが空間的であることを示せること。4元テンソルの変わり方を説明できること。], back: [第1節（ステップ2・3・5、#study-ref("read-1")[解説例「内積が変わらないことを数で確かめる」]）、第2節（ステップ2、深追い注意）、第29巻第6節（時間的・空間的・光的）])[
  #strong[(1)]　$A_mu A^mu = -25 + 9 + 0 + 4 = -12$、$B_mu B^mu = -4 + 4 = 0$、$A_mu B^mu = -10 + 6 = -4$です。$A$は時間的、$B$は光的です。

  #strong[(2)]　$A$は時間的なので、$A$の空間成分が0になる慣性系があり、そこで$A^mu = (a, 0, 0, 0)$（$a != 0$）です。内積はどの慣性系でも同じなので、その系で$A_mu C^mu = -a C^0 = 0$から$C^0 = 0$です。すると$C_mu C^mu = (C^1)^2 + (C^2)^2 + (C^3)^2$で、正（空間的）か、すべての成分が0です。

  #strong[(3)]　$U_mu U^mu = -c^2$を$tau$で微分すると$U_mu (dif U^mu \/ upright(d) tau) = 0$で、$U$は時間的です。(2)から、$dif U^mu \/ upright(d) tau$は空間的か0です。物体が止まって見える瞬間の慣性系では、その時間成分は0で、空間成分は物体の加速度です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$A'^mu = Lambda^mu""_rho A^rho$、$B'^nu = Lambda^nu""_sigma B^sigma$なので、$T'^(mu nu) = A'^mu B'^nu$は$Lambda^mu""_rho Lambda^nu""_sigma T^(rho sigma)$に等しく、4元テンソルの変わり方です。$eta_(mu nu) T^(mu nu) = A_nu B^nu = -4$は(1)の内積で、どの慣性系でも変わりません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [止まった粒子の2体崩壊を4元運動量の保存だけで解き、ローレンツ変換で実験室のエネルギーに直せること。保存則が慣性系によらないわけを説明できること。], back: [第4節（ステップ1・3、#study-ref("read-8")[解説例「止まった$pi^+$中間子の崩壊」]、確認問題4.1）、第1節（ステップ1）、第2節（ステップ3・4）])[
  #strong[(1)]　第4節ステップ3の式で
  $ E_p = (1115.7^2 + 938.3^2 - 139.6^2) / (2 times 1115.7) "MeV" approx 943.7 "MeV" $
  です。$pi^-$のエネルギーは、残りの$1115.7 - 943.7 = 172.0$~MeVです。運動量の大きさは
  $ p c = sqrt(943.7^2 - 938.3^2) "MeV" approx 101 "MeV" $
  で、$p approx 101$~MeV$\/c$です（$pi^-$から求めても同じです）。

  #strong[(2)]　真前・真後ろは、$Lambda$の止まった系での向きです。$Lambda$の系で$x$の向きに出る陽子の#box[4元運動量]は$(E_p \/ c, p, 0, 0)$です。実験室は、$Lambda$の系に対して$-x$の向きに$beta = 0.60$で動いているので、時間成分は$gamma (E_p \/ c + beta p)$（$gamma = 1.25$）になります。真前では
  $ E = 1.25 times (943.7 + 0.60 times 100.5) "MeV" approx 1255 "MeV" $
  真後ろでは$1.25 times (943.7 - 60.3)$~MeV $approx 1104$~MeVです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　4元運動量の和は$P'^mu = Lambda^mu""_nu P^nu$と1次式で変わるので、前と後の和が$Lambda$の系で等しければ、実験室でも等しくなります。速度は速度の合成の式のように1次式では変わらないので、$m bold(u)$の和は、ある慣性系で保存しても、別の慣性系で保存するとは限りません（第2節ステップ3）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [光子の4元運動量で2つの光子の不変質量を表し、崩壊の開く角を求められること。光子の4元運動量の変換からドップラー効果を出せること。], back: [第4節（ステップ2、定義「不変質量」）、第6節（ステップ1・2、定義「光子、光子の4元運動量」）])[
  #strong[(1)]　止まった$pi^0$では運動量の和が0なので、2つの光子は逆向きで、運動量の大きさが等しくなります。光子では$E = p c$なので、エネルギーも等しく、それぞれ$135.0 \/ 2 = 67.5$~MeVです。

  #strong[(2)]　$k_1$、$k_2$を2つの光子の4元運動量とすると、$k_(1 mu) k_1^mu = k_(2 mu) k_2^mu = 0$なので
  $ -M^2 c^2 = (k_1 + k_2)_mu (k_1 + k_2)^mu = 2 k_(1 mu) k_2^mu = 2 (-(E_1 E_2) / c^2 + (E_1 E_2) / c^2 cos psi) $
  です。$c^2$をかけて符号を変えると、$M^2 c^4 = 2 E_1 E_2 (1 - cos psi)$です。

  #strong[(3)]　$E_1 = E_2 = 0.50$~GeVなので、$0.135^2 = 2 times 0.50^2 (1 - cos psi)$で、$1 - cos psi approx 0.0365$、$psi approx 15.5 degree$です。速い$pi^0$の光子は、前向きにせまい角で出ます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　この$pi^0$では$gamma = 1000 \/ 135.0 approx 7.41$、$gamma beta = sqrt(gamma^2 - 1) approx 7.34$です。止まった$pi^0$から真前に出る光子の4元運動量$(E \/ c)(1, 1, 0, 0)$（$E = 67.5$~MeV）を、$pi^0$が速さ$beta c$で動く系へ変換すると、エネルギーは
  $ gamma (1 + beta) times 67.5 "MeV" approx 14.7 times 67.5 "MeV" approx 995 "MeV" $
  です。倍率$gamma (1 + beta) = sqrt((1 + beta) \/ (1 - beta))$は、近づく光源のドップラー効果の式と同じです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [正面衝突と止まった標的の衝突を、不変質量で比べられること。], back: [第4節（ステップ2・4、深追い注意）])[
  #strong[(1)]　運動量の和が0なので、$M c^2$は全エネルギー14.0~TeVに等しく、$M = 14.0$~TeV$\/c^2$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　一方の陽子を静止させると、全運動量は入射陽子の運動量$bold(p)_a$です。不変質量を求める式に、実験室での全エネルギー$E_a + m c^2$を代入します。
  $ M^2 c^4 &= (E_a + m c^2)^2 - (p_a c)^2 \
    &= (E_a^2 - (p_a c)^2) + 2 E_a m c^2 + m^2 c^4 \
    &= 2 m^2 c^4 + 2 E_a m c^2 $
  最後の行では、入射陽子のエネルギー運動量関係を使いました。正面衝突と同じ不変質量を得るには、$M c^2 = 14.0$~TeVが必要です。単位をGeVにそろえると
  $ E_a = (M^2 - 2 m^2) / (2 m) c^2 = (14000^2 - 2 times 0.938^2) / (2 times 0.938) "GeV" approx 1.0 times 10^8 "GeV" = 1.0 times 10^5 "TeV" $
  です。正面からぶつける場合の陽子1つのエネルギー7.0~TeVの、およそ15000倍が必要です。大部分のエネルギーは、反応のあとの粒子をひとかたまりで動かすのに使われます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [双曲線運動の式を、加速と減速を組み合わせた旅に使えること。], back: [第5節（ステップ3、#study-ref("read-11")[解説例「地上の重力と同じ加速度で進むロケット」]、確認問題5.2）、第2巻第7節（双曲線関数の逆関数）])[
  #strong[(1)]　$phi = g tau \/ c$とおくと、$x = (c^2 \/ g)(cosh phi - 1)$です。$x = 2.0$~光年から$cosh phi approx 3.06$、$sinh phi = sqrt(cosh^2 phi - 1) approx 2.89$です。$ee^phi = cosh phi + sinh phi$なので
  $ phi = ln (3.06 + 2.89) approx 1.78, quad tau_1 = c / g phi approx 0.97 med "年" times 1.78 approx 1.7 med "年" $
  です。

  #strong[(2)]　前半と後半で進む距離は等しく、乗員が感じる加速度の大きさも同じです。後半の速さの変化を到着時から逆にたどると、前半と一致します。したがって所要時間は、地球の時計でもロケットの時計でも前半の2倍です。ロケットの時計では、丸める前の値を使うと
  $ 2 tau_1 approx 3.5 med "年" $
  かかります。地球の時計では、(1)の$sinh phi approx 2.89$から
  $ 2 t_1 = 2 c / g sinh phi approx 2 times 0.97 med "年" times 2.89 approx 5.6 med "年" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　中間点で、$u = c tanh phi = c sqrt(1 - 1 \/ cosh^2 phi) approx 0.95 c$です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [磁場の中の飛跡から運動量を求め、エネルギー運動量関係で、質量の違う粒子の速さを比べられること。4元力をふつうの力で表せること。], back: [第5節（ステップ1・4、定義「4元力」、#study-ref("read-12")[解説例「大きな加速器の陽子」]）、第3節（ステップ3）])[
  #strong[(1)]　$p = e B r = 1.60 times 10^(-19) times 1.5 times 2.0$~kg·m/s $= 4.8 times 10^(-19)$~kg·m/sです。

  $p c = e B r c$なので、$B r c = 1.5 times 2.0 times 3.0 times 10^8$~V $= 9.0 times 10^8$~V（T·m²/s = V）から、$p c = 9.0 times 10^8$~eV、$p = 900$~MeV$\/c$です。

  #strong[(2)]　陽子では$E = sqrt(900^2 + 938.3^2)$~MeV $approx 1300$~MeVで、$u \/ c = p c \/ E approx 0.69$です。#box[$pi$中間子]では$E = sqrt(900^2 + 139.6^2)$~MeV $approx 911$~MeVで、$u \/ c approx 0.988$です。

  #strong[(3)]　3.0~mを飛ぶ時間は、陽子が$3.0 "m" \/ (0.692 times 3.0 times 10^8 "m/s") approx 14.4$~ns、$pi$中間子が$3.0 "m" \/ (0.988 times 3.0 times 10^8 "m/s") approx 10.1$~nsで、差は約4.3~nsです。運動量が同じでも、質量によって速さが違うので、飛ぶ時間を測れば、どちらの粒子かを見分けられます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$K^mu = upright(d) p^mu \/ upright(d) tau$は、$dif t \/ upright(d) tau = gamma_u$で時間の微分に直し、$dif E \/ upright(d) t = bold(F) dot bold(u)$と$dif bold(p) \/ upright(d) t = bold(F)$を入れると、$K^mu = gamma_u ((bold(F) dot bold(u)) \/ c, bold(F))$です。$bold(F) = e bold(u) times bold(B)$は$bold(u)$と垂直なので$K^0 = 0$で、エネルギー$gamma_u m c^2$と速さは変わらず、向きだけが変わります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [コンプトン散乱の式から、電子が受け取るエネルギーの最大値を求め、測定の分布と結びつけられること。], back: [第6節（ステップ3、定義「コンプトン散乱」、確認問題6.3）])[
  #strong[(1)]　入射エネルギーを$E$とします。散乱後のエネルギーの逆数を左辺に残します。
  $ 1/E' = 1/E + (1 - cos theta)/(m c^2) $
  両辺に$E$をかけてから逆数をとると
  $ E' = E / (1 + (E \/ (m c^2))(1 - cos theta)) $
  です。

  #strong[(2)]　電子が受け取る運動エネルギーは$K = E - E'$です。$K$が最大になるのは、光子のエネルギー$E'$が最小になるときです。
  $ -1 <= cos theta <= 1, quad 0 <= 1 - cos theta <= 2 $
  したがって、(1)の分母は$theta = 180 degree$で最大になります。このとき
  $ E' = 662 / (1 + 2 times 662 \/ 511) "keV" approx 184 "keV" $
  です。入射エネルギーからこの値を引きます。
  $ K_"最大" approx (662 - 184) "keV" = 478 "keV" $

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　電子が受け取るエネルギー$E - E'$は、散乱の角$theta$が大きいほど大きく、真後ろの散乱で最大の478~keVになります。どの角に散乱しても、それより大きなエネルギーは受け取れないので、分布はその値で急に途切れます。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [光子の4元運動量と4元運動量保存を、光を出して進むロケットに使い、静止エネルギーと運動エネルギーを区別できること。], back: [第4節（ステップ1、定義「4元運動量保存」）、第6節（ステップ1）、第3節（ステップ1、定義「静止エネルギー」）])[
  #strong[(1)]　出した光のエネルギーの和を$E_gamma$とします。光はすべて後ろ向きなので、運動量の和は後ろ向きに$E_gamma \/ c$です。前と後で、時間成分と運動の向きの成分を比べると
  $ M_0 c = gamma M_1 c + E_gamma / c, quad 0 = gamma M_1 beta c - E_gamma / c quad (gamma = 1 / sqrt(1 - beta^2)) $
  です。2つの式を足すと$M_0 = gamma M_1 (1 + beta)$です。
  $ gamma (1 + beta) = (1 + beta) / sqrt((1 - beta)(1 + beta)) = sqrt((1 + beta) / (1 - beta)) $
  なので、2乗して$(1 + beta) \/ (1 - beta) = (M_0 \/ M_1)^2$です。

  #strong[(2)]　$(1 + 0.60) \/ (1 - 0.60) = 4$なので、$M_0 \/ M_1 = 2$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　1つめの式から$E_gamma = M_0 c^2 - gamma M_1 c^2$で、$gamma > 1$なので$(M_0 - M_1) c^2$より小さくなります。その差$(gamma - 1) M_1 c^2$は、ロケットの運動エネルギーになりました。

  $beta$が小さいときは、$gamma = (1 - beta^2)^(-1 \/ 2) approx 1 + beta^2 \/ 2$（$beta^2$について1次まで）なので、差は$M_1 (beta c)^2 \/ 2$に近づき、ニュートン力学の運動エネルギーに戻ります。
  ]
]
