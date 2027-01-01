#import "/template/physics.typ": *

#ans-chapter([第4節　分岐])

#answer("s4.1", [4.1], aim: [円の上の力学系でサドルノード分岐を見つけ、固定点が消えたあとの「通りにくさ」から周期を見積もれること。], back: [#box[第4節]ステップ2と#study-ref("read-3")[解説例「固定点が消えたあとの通りにくさ」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sin theta = omega slash a < 1$から、固定点は$theta_1 = arcsin(omega slash a)$（$0 < theta_1 < pi slash 2$）と$theta_2 = pi - theta_1$の2~つです。$f(theta) = omega - a sin theta$として$f'(theta) = -a cos theta$なので、$f'(theta_1) = -a cos theta_1 < 0$で安定、$f'(theta_2) = a cos theta_1 > 0$で不安定です。振り子は$theta_1$で止まります（トルクと重力のつり合い）。$omega -> a$では$theta_1$と$theta_2$が$pi slash 2$に近づいてぶつかり、$omega > a$で消えます。サドルノード分岐です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$phi = theta - pi slash 2$とおくと$sin theta = cos phi approx 1 - phi^2 slash 2$なので
  $ dot(phi) approx (omega - a) + a / 2 phi^2 $
  です。$phi = sqrt(2 slash a) thin psi$とおくと$dot(psi) = sqrt(a slash 2) thin ((omega - a) + psi^2)$で、#study-ref("read-3")[解説例「固定点が消えたあとの通りにくさ」]と同じ形（向きは逆で、#h(1.2pt)$abs(mu) = omega - a$）です。通り抜ける時間は、#study-ref("read-3")[解説例「固定点が消えたあとの通りにくさ」]の$pi slash sqrt(abs(mu))$を$sqrt(a slash 2)$で割って
  $ T approx pi / sqrt(omega - a) sqrt(2 / a) = pi sqrt(2 / (a (omega - a))) $
  です。$omega$が$a$に近いと、1~周の時間のほとんどは、この通り抜けにかかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega -> a$では$omega^2 - a^2 = (omega - a)(omega + a) approx 2 a (omega - a)$なので
  $ (2 pi) / sqrt(omega^2 - a^2) approx (2 pi) / sqrt(2 a (omega - a)) = pi sqrt(2 / (a (omega - a))) $
  で、（2）と一致します。
  ]
]

#answer("s4.2", [4.2], aim: [有効ポテンシャルの極値からつり合いと安定性を求め、分岐点の近くで角度が平方根で変わることから、ピッチフォーク分岐を見つけられること。], back: [#box[第4節]ステップ4のピッチフォーク分岐])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$U'_"eff" (theta) = m g R sin theta - m Omega^2 R^2 sin theta cos theta = m R sin theta thin (g - Omega^2 R cos theta)$です。0になるのは、$theta = 0$、$theta = pi$と、$cos theta = g slash (Omega^2 R)$を満たす$plus.minus theta_0$です。$theta_0$があるのは$g slash (Omega^2 R) < 1$、つまり$Omega > Omega_"c" = sqrt(g slash R)$のときです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$cos theta_0 = Omega_"c"^2 slash Omega^2$で、$Omega$が$Omega_"c"$に近いと$theta_0$は小さいので、$1 - theta_0^2 slash 2 approx Omega_"c"^2 slash Omega^2$から
  $ theta_0^2 approx (2 (Omega + Omega_"c")(Omega - Omega_"c")) / Omega^2 approx (4 (Omega - Omega_"c")) / Omega_"c" $
  です。$theta_0$は$sqrt(Omega - Omega_"c")$に比例します（標準形の$x^* = plus.minus sqrt(mu)$と同じ形）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$U''_"eff" (theta) = m g R cos theta - m Omega^2 R^2 cos 2 theta$です。$theta = 0$では$m R (g - Omega^2 R)$なので、$Omega < Omega_"c"$なら安定、$Omega > Omega_"c"$なら不安定です。$theta = pi$では$-m R (g + Omega^2 R) < 0$で、いつも不安定です。#h(1.2pt)$plus.minus theta_0$では、$cos theta_0 = g slash (Omega^2 R)$を入れると$m Omega^2 R^2 sin^2 theta_0 > 0$で、安定です。$Omega < Omega_"c"$では$theta = 0$（真下）だけが安定で、$Omega > Omega_"c"$では真下が不安定になり、左右対称な2~つのつり合い$plus.minus theta_0 = plus.minus arccos(g slash (Omega^2 R))$が生まれて安定になります。$Omega -> infinity$で$theta_0 -> pi slash 2$です。$theta = pi$はいつも不安定（破線）です。$theta -> -theta$の対称性のある、ピッチフォーク分岐です（分岐点は$Omega_"c" = sqrt(g slash R)$）。
  ]
]

#answer("s4.3", [4.3], aim: [リミットサイクルが2~つ生まれて消える範囲と安定性を求め、分岐点の近くで半径が平方根で変わることを確かめ、ヒステリシスを説明できること。], back: [#box[第4節]ステップ5・6のホップ分岐])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r > 0$で$mu + r^2 - r^4 = 0$なので、$r^2 = (1 plus.minus sqrt(1 + 4 mu)) slash 2$です。正の実数になる範囲は、プラスの根では$mu >= -1 slash 4$、マイナスの根では$-1 slash 4 <= mu < 0$です（$mu = -1 slash 4$で2~つは重なって$r^2 = 1 slash 2$）。$mu$が負で0に近いと$sqrt(1 + 4 mu) approx 1 + 2 mu$なので、小さいほうは$r^(* 2) approx -mu$、つまり$r^* approx sqrt(-mu)$で、分岐点からの距離の平方根に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g'(r) = mu + 3 r^2 - 5 r^4$に$mu = r^(* 4) - r^(* 2)$を入れると
  $ g'(r^*) = 2 r^(* 2) - 4 r^(* 4) = 2 r^(* 2) (1 - 2 r^(* 2)) $
  です。#h(1.2pt)$+$の根では$r^(* 2) > 1 slash 2$で$g' < 0$（安定）、#h(1.2pt)$-$の根では$r^(* 2) < 1 slash 2$で$g' > 0$（不安定）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　原点は$g'(0) = mu$から、$mu < 0$で安定、$mu > 0$で不安定です。$mu = -0.5$から上げていくと、$mu < 0$のあいだは原点にとどまり、振幅は0です。$mu = 0$をこえると原点が不安定になり、状態は外の安定なリミットサイクルへとびうつって、振幅は約$r^* = 1$に急に大きくなり、そのあと$mu = 0.1$で$r^* = sqrt((1 + sqrt(1.4)) slash 2) approx 1.04$まで少し大きくなります。下げていくと、外のリミットサイクルは$mu = -1 slash 4$まで残るので、振幅は$r^* = 1 slash sqrt(2) approx 0.71$までゆっくり小さくなり、$mu = -1 slash 4$をこえたところで消えて、状態は原点に落ち、振幅は0になります。行きは$mu = 0$、帰りは$mu = -1 slash 4$で変わるので、ヒステリシスがあります。
  ]
]
