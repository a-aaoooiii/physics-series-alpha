#import "/template/physics.typ": *

#ans-chapter([第7節　ランダウ減衰])

#answer("s7.1", [7.1], aim: [マクスウェル分布のランダウ減衰の式で、減衰の割合と、弱まるまでの振動の回数を求め、波長による違いの大きさを確かめられること。], back: [#box[第7節]ステップ4・5の減衰率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$omega_"r" slash omega_"p" = sqrt(1 + 3 times 0.16) = sqrt(1.48) approx 1.22$です。
  $ abs(gamma) / omega_"p" approx sqrt(pi / 8) 1 / 0.064 exp(-1 / 0.32 - 3 / 2) = 9.79 times ee^(-4.63) approx 0.096 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega_"r" slash (2 pi abs(gamma)) approx 1.22 slash (2 pi times 0.096) approx 2.0$で、約2~回です。波長がデバイの長さの$2 pi slash 0.40 approx 16$~倍の波は、2~回ほど振動するあいだに弱まってしまいます。#study-ref("read-6")[解説例「何回振動すると弱まるか」]の最後の「デバイの長さの十数倍より短い波長の電子の波は、プラズマの中をほとんど伝わらない」は、このことです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$abs(gamma) slash omega_"p" approx sqrt(pi slash 8) slash 0.008 times exp(-12.5 - 1.5) approx 78.3 times 8.3 times 10^(-7) approx 6.5 times 10^(-5)$です。（1）の約$1 slash 1500$で、波長が2~倍になるだけで、減衰はとても弱くなります。
  ]
]

#answer("s7.2", [7.2], aim: [極の両側で発散する部分が相殺し、半円に沿う積分の符号が経路で変わることを確かめ、因果律から極の下を通る理由を説明できますか。], back: [#box[第7節]ステップ1〜3の積分路と主値積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral dif v slash (v - u) = ln abs(v - u)$なので
  $ integral_(u - a)^(u - epsilon) (dif v) / (v - u) + integral_(u + epsilon)^(u + a) (dif v) / (v - u) = (ln epsilon - ln a) + (ln a - ln epsilon) = 0 $
  で、$epsilon -> 0$の極限も0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　極の下をまわる半円に沿った積分は$ii pi times 1 = ii pi$です。主値積分は0なので、合わせて$ii pi$です。上をまわるときは時計回りで、$theta$は$pi$から0まで減ります。したがって半円に沿った積分も、積分全体も$-ii pi$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$op("Im") omega > 0$、$k > 0$なら$op("Im") (omega slash k) = op("Im") omega slash k > 0$なので、極は実軸の上から近づきます。因果律から、$chi(omega)$は$op("Im") omega > 0$で実軸に沿った積分で決まる正則な関数です。その値を変えずに実数の$omega$までつなぐには、極が積分路をまたがないよう、積分路がいつも極の下を通らなければなりません。だから、極の下をまわる積分路（値$ii pi$）が因果律に合います。上をまわる積分路（値$-ii pi$）は$op("Im") omega < 0$からつないだ関数で、原因より前に結果が現れる解に対応します。
  ]
]

#answer("s7.3", [7.3], aim: [速いビームのある分布で、位相速度での分布の傾きの符号を求め、波が強まる場合があることを説明できること。], back: [#box[第7節]ステップ4・6の共鳴と分布の傾き])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M'(v; v_0, s) = -((v - v_0) slash s^2) M(v; v_0, s)$です。$v = 3.5$で、マクスウェル分布の項は
  $ 0.9 times (-3.5) times (ee^(-3.5^2 slash 2)) / sqrt(2 pi) approx 0.9 times (-3.5) times 8.7 times 10^(-4) approx -2.7 times 10^(-3) $
  です。ビームの項は、$(v - v_0)^2 slash (2 s^2) = 0.25 slash 0.5 = 0.5$から
  $ 0.1 times 0.5 / 0.25 times (ee^(-0.5)) / (0.5 sqrt(2 pi)) approx 0.1 times 2 times 0.48 approx 9.7 times 10^(-2) $
  です。和は約$+0.094$で、$F'_0 > 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$F'_0 (u) > 0$なので、ステップ4の符号の関係（$gamma$は$F'_0 (u)$と同じ符号）とステップ6のしくみから、波は強まります。位相速度より少し速いビームの電子のほうが、少し遅い電子より多いので、遅くされる電子のほうが多く、電子の運動エネルギーが波に移ります。エネルギーは、ビームの電子の運動エネルギーからきます。なお、このビームは強いので、ステップ4の式で$omega_"r" approx omega_"p"$、$k approx omega_"p" slash u$とすると、$v_"t" = 1$の単位で$gamma approx (pi slash 2) u^2 F'_0 (u) omega_"p" approx 1.8 omega_"p"$となり、#h(1.2pt)$abs(gamma) << omega_"r"$という前提が成り立ちません。ここで確かめたのは、強まるか弱まるかの向きだけです（分散関係を数値で解いても、位相速度が$3.5 v_"t"$の波は強まります。このシリーズでは解きません）。
  ]
]
