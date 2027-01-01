#import "/template/physics.typ": *

#ans-chapter([第3節　磁場中のスピン])

#answer("s3.1", [3.1], aim: [交換関係からスピンの演算子の動きを導き、具体的な状態で期待値が磁場のまわりを回ることと、歳差の振動数の大きさを確かめられること。], back: [#study-ref("qin3")[入口テスト3]の時間発展、第3節ステップ1・2])[
  #strong[(1)]　$[hat(S)_x, hat(H)] = omega_0 [hat(S)_x, hat(S)_z] = -ii ℏ omega_0 hat(S)_y$を$ii ℏ$で割ると、$upright(d) hat(S)_x slash upright(d) t = -omega_0 hat(S)_y$です。同じように$[hat(S)_y, hat(H)] = ii ℏ omega_0 hat(S)_x$から$upright(d) hat(S)_y slash upright(d) t = omega_0 hat(S)_x$、$[hat(S)_z, hat(H)] = 0$から$upright(d) hat(S)_z slash upright(d) t = 0$です。

  #strong[(2)]　$hat(H) = omega_0 hat(S)_z$なので、$ee^(-ii hat(H) t slash ℏ)$は$lr(|arrow.t chevron.r)$に$ee^(-ii omega_0 t slash 2)$を、$lr(|arrow.b chevron.r)$に$ee^(ii omega_0 t slash 2)$をかけます。
  $ chi(t) = 1 / sqrt(2) (ee^(-ii omega_0 t slash 2) lr(|arrow.t chevron.r) + ee^(ii omega_0 t slash 2) lr(|arrow.b chevron.r)) $
  です。第2節の確認問題2.2(2)の式で$a^* b = ee^(ii omega_0 t) slash 2$なので
  $ chevron.l S_x chevron.r = ℏ / 2 cos omega_0 t, quad chevron.l S_y chevron.r = ℏ / 2 sin omega_0 t, quad chevron.l S_z chevron.r = 0 $
  で、$x y$面の中を角振動数$omega_0$で回ります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$f = g mu_"B" B slash h = 2.00 times 9.27 times 10^(-24) times 0.50 slash (6.63 times 10^(-34))$~Hz $approx 1.4 times 10^10$~Hzで、1~周する時間は$1 slash f approx 7.2 times 10^(-11)$~sです。
  ]
]

#answer("s3.2", [3.2], aim: [回転演算子で、回る磁場の向きが止まって見えることを確かめ、共鳴とずれがあるときの、向きが入れかわる時間と確率を求められること。], back: [第2節ステップ2の反交換子、第3節ステップ4・5])[
  #strong[(1)]　$sigma_z sigma_x = -sigma_x sigma_z$から、$sigma_z$の偶数乗は$sigma_x$と交換し、奇数乗は符号が変わります。そのため$ee^(-ii alpha sigma_z slash 2) sigma_x = sigma_x ee^(ii alpha sigma_z slash 2)$で
  $ R sigma_x R^dagger = sigma_x ee^(ii alpha sigma_z) = sigma_x (cos alpha thin I + ii sin alpha thin sigma_z) = cos alpha thin sigma_x + ii sin alpha thin sigma_x sigma_z $
  です。$sigma_x sigma_z = -ii sigma_y$なので、$cos alpha thin sigma_x + sin alpha thin sigma_y$です。$sigma_y$でも同じように$R sigma_y R^dagger = sigma_y ee^(ii alpha sigma_z)$で、$sigma_y sigma_z = ii sigma_x$なので、2~つ目の式になります。$hat(U) = R(-omega t)$なので、$alpha = -omega t$とおいた2~つの式に$cos omega t$と$sin omega t$をかけて足すと、$sigma_x$の係数は$cos^2 omega t + sin^2 omega t = 1$、$sigma_y$の係数は0です。

  $ℏ slash 2$をかけると、求めるスピンの回転の式になります。

  #strong[(2)]　真下に向けるまでは$t = pi slash omega_1 = 1 slash (2 times 1.0 times 10^5)$~s $= 5.0 times 10^(-6)$~sです。$x y$面に倒すのは$P_arrow.b = 1 slash 2$になるときで、その半分の$2.5 times 10^(-6)$~sです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[確認問題3.2　解答の続き]

  #strong[(3)]　$Omega = sqrt(2) omega_1$なので、いちばん大きな値は$omega_1^2 slash Omega^2 = 1 slash 2$です。最初に現れるのは$Omega t slash 2 = pi slash 2$のときで
  $ t = pi / Omega = pi / (sqrt(2) omega_1) approx 2.2 / omega_1 $
  です。
  ]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [陽子と電子の共鳴の振動数を見積もり、振動する磁場が、逆向きに回る2~つの磁場に分けられることを示せること。], back: [第3節ステップ3、#study-ref("read-3")[解説例「MRIと陽子の磁気共鳴」]])[
  #strong[(1)]　$42.58 times 3.0$~MHz $approx 128$~MHzです。

  #strong[(2)]　$h f = g mu_"B" B$から
  $ B = (h f) / (g mu_"B") = (6.63 times 10^(-34) times 9.5 times 10^9) / (2.00 times 9.27 times 10^(-24)) "T" approx 0.34 "T" $
  です。

  #strong[(3)]　$B_1 (cos omega t, sin omega t, 0)$と$B_1 (cos omega t, -sin omega t, 0)$を足すと、$y$成分が打ち消し合い、$(2 B_1 cos omega t, 0, 0)$になります。1~つ目は反時計回り、2~つ目は時計回りに回る磁場です。
]
]
