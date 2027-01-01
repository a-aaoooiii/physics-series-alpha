#import "/template/physics.typ": *

#ans-chapter([第10節　分子の比熱])

#answer("s10.1", [10.1], aim: [回転の分配関数の2~つの極限から、平均のエネルギーと熱容量を自分で導き、室温の分子がどのくらいの$l$まで回っているかを見積もれること。], back: [#box[第41巻]#box[第3節]の角運動量、#study-ref("qin2")[入口テスト2]の平均エネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$beta = 1 slash (k_"B" T)$とすると$Z_"回転" approx 1 slash (beta k_"B" theta_"r")$なので、$ln Z_"回転" = -ln beta - ln(k_"B" theta_"r")$です。平均のエネルギーは$-partial ln Z_"回転" slash partial beta = 1 slash beta = k_"B" T$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$3 ee^(-2 theta_"r" slash T)$は小さいので$ln Z_"回転" approx 3 ee^(-2 theta_"r" slash T)$です。$E = k_"B" T^2 partial ln Z_"回転" slash partial T$を使うと
  $ E approx k_"B" T^2 times 3 ee^(-2 theta_"r" slash T) (2 theta_"r") / T^2 = 6 k_"B" theta_"r" ee^(-2 theta_"r" slash T) $
  で、$T$で微分すると$C approx 12 k_"B" (theta_"r" slash T)^2 ee^(-2 theta_"r" slash T)$です。$T = 0.2 theta_"r"$では$12 times 25 times ee^(-10) approx 0.014$で、$C approx 0.014 k_"B"$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$l (l + 1) = T slash theta_"r" = 300 slash 2.9 approx 103$なので、$l approx 10$です。室温の窒素は、$l$が10ほどの状態まで、たくさんの回転の状態に分かれています。
  ]
]

#answer("s10.2", [10.2], aim: [振動の熱容量の式を導き、振動の温度と室温の比から、振動が熱を受け取れる分子と振動が凍っている分子を区別できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = ℏ omega slash (k_"B" T)$で、$upright(d) x slash upright(d) T = -x slash T$です。$x$で微分すると
  $ frac(upright(d),upright(d) x) frac(1,ee^x-1)=-frac(ee^x,(ee^x-1)^2) $
  です。これに$-x slash T$をかけると符号が正になります。零点エネルギーは$T$によらないので
  $ C = upright(d) / (upright(d) T) (ℏ omega) / (ee^x - 1) = (ℏ omega ee^x) / (ee^x - 1)^2 x / T = k_"B" (x^2 ee^x) / (ee^x - 1)^2 $
  です（$ℏ omega slash T = k_"B" x$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = 805 slash 300 approx 2.68$で、$x^2 approx 7.20$、$ee^x approx 14.6$なので
  $ C_"振動" / k_"B" approx (7.20 times 14.6) / (13.6)^2 approx 0.57 $
  です。並進と回転はそれぞれ$3 slash 2$と1を加えます。1~molあたりに直すと
  $ c_V slash R approx 3 slash 2 + 1 + 0.57 approx 3.1 $
  です。振動が凍ったときの2.5と、古典論の3.5の間にあります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = 6.33$、$x^2 approx 40.1$、$ee^x approx 561$なので、$C_"振動" slash k_"B" approx 40.1 times 561 slash 560^2 approx 0.072$です。1000~Kでも、振動はほとんど凍っています。
  ]
]

#answer("s10.3", [10.3], aim: [換算質量から回転の温度を求め、温度ごとに並進、回転、振動の熱容量を足して全体を見積もれること。], back: [#box[第6巻]#box[第3節]の換算質量、#box[第10節]ステップ3・4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　換算質量は$"H"_2$で$1.008 slash 2 = 0.504$~u、HDで$1.008 times 2.014 slash 3.022 approx 0.672$~uです。$theta_"r" prop 1 slash mu$なので、$theta_"r" approx 87.6 times 0.504 slash 0.672 "K" approx 65.7$~Kです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　300~Kでは$x = 5490 slash 300 approx 18.3$で、$C_"振動" approx k_"B" x^2 ee^(-x) approx 4 times 10^(-6) k_"B"$なので、$c_V slash R approx 2.50$です。3000~Kでは$x approx 1.83$、$ee^x approx 6.23$で
  $ C_"振動" / k_"B" approx (3.35 times 6.23) / (5.23)^2 approx 0.76 $
  なので、$c_V slash R approx 3.3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta_"v" = (ℏ slash k_"B") sqrt(k slash mu)$で、原子が重い（$mu$が大きい）ほど、結合が弱い（$k$が小さい）ほど小さくなります。$theta_"v"$が室温に近づくと、$x$が小さくなって、振動による熱容量が増えます。塩素（805~K）と水素（6330~K）のちがいがその例です。水素とHD（5490~K）は、ばね定数が同じで質量だけがちがい、$theta_"v"$は$sqrt(0.504 slash 0.672) approx 0.87$~倍です。
  ]
]
