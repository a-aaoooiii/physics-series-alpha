#import "/template/physics.typ": *

#ans-chapter([第11節　固体の比熱])

#answer("s11.1", [11.1], aim: [アインシュタイン模型の高温の極限と室温の値を確かめ、低温でデバイ模型とどれほどちがうかを数でくらべられること。], back: [#study-ref("qs10.2")[確認問題10.2]の振動の熱容量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x << 1$では$ee^x approx 1 + x$、$ee^x - 1 approx x (1 + x slash 2)$なので
  $ (x^2 ee^x) / (ee^x - 1)^2 approx (x^2 (1 + x)) / (x^2 (1 + x slash 2)^2) approx (1 + x) / (1 + x) = 1 $
  で、$C -> 3 N k_"B"$です（$x^2$の項まで残すと$1 - x^2 slash 12$です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = 1320 slash 300 = 4.40$、$x^2 = 19.4$、$ee^x approx 81.5$なので
  $ C = 3 R (x^2 ee^x) / (ee^x - 1)^2 approx 3 times 8.31 times (19.4 times 81.5) / (80.5)^2 "J" slash ("mol" dot "K") approx 6.1 "J" slash ("mol" dot "K") $
  です。$3 R approx 24.9$~#box[J/(mol·K)]の4~分の1ほどで、ダイヤモンドの熱容量が室温でも小さいことを説明します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = 20$のアインシュタイン模型と、$T^3$の式のデバイ模型は
  $ 400 times ee^(-20) approx 8 times 10^(-7), quad (4 pi^4) / 5 times 0.05^3 approx 9.7 times 10^(-3) $
  で、デバイ模型の値はアインシュタイン模型の約1万倍です。
  ]
]

#answer("s11.2", [11.2], aim: [振動の数で上限を決める考えを式にし、音速からデバイ温度を求めて、熱容量から求めた値と合うことを確かめられること。], back: [#box[第3節]ステップ5の波の状態数、#box[第11節]ステップ3・4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral_0^(omega_"D") 3 V omega^2 slash (2 pi^2 v^3) dif omega = V omega_"D"^3 slash (2 pi^2 v^3) = 3 N$なので、$omega_"D"^3 = 6 pi^2 v^3 N slash V$、つまり$omega_"D" = v (6 pi^2 n)^(1 slash 3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　同じ角振動数の幅に入る振動の数は音速の3~乗に反比例します。縦波が1つ、横波が2つなので、横波の分を2~倍にします。単位を$"s"^3 slash "m"^3$として
  $ 1 / v_"L"^3 approx 9.27 times 10^(-12), quad 2 / v_"T"^3 approx 1.58 times 10^(-10), quad 3 / v^3 approx 1.67 times 10^(-10) $
  なので、$v = (3 slash (1.67 times 10^(-10)))^(1 slash 3)$は約$2.62 times 10^3$~#box[m/s]です。$(6 pi^2 times 8.47 times 10^28)^(1 slash 3)$は約$1.71 times 10^10 space "m"^(-1)$なので
  $ theta_"D" = (ℏ v (6 pi^2 n)^(1 slash 3)) / k_"B" approx (1.055 times 10^(-34) times 2.62 times 10^3 times 1.71 times 10^10) / (1.381 times 10^(-23)) "K" approx 342 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　343~Kとよく合います。音の速さという力学の量と、熱容量という熱の量が、同じデバイ温度でつながっています。
  ]
]

#answer("s11.3", [11.3], aim: [$T^3$の熱容量からエントロピーを求めて第三法則を確かめ、測った係数からデバイ温度を逆に求められること。], back: [#box[第33巻]#box[第4節]の第三法則、#study-ref("read-12")[解説例「銅の低温の熱容量」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$S = integral_0^T A T'^2 dif T' = A T^3 slash 3$で、$T -> 0$で0になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$S = 4.8 times 10^(-5) times 10^3 slash 3 approx 0.016$~#box[J/(mol·K)]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$A = 1944 slash theta_"D"^3$なので
  $ theta_"D" = (1944 / (2.48 times 10^(-5)))^(1 slash 3) "K" approx 428 "K" $
  です。
  ]
]
