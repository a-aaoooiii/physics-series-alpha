#import "/template/physics.typ": *

#ans-chapter([第5節　電子比熱])

#answer("s5.1", [5.1], aim: [ゾンマーフェルト展開を支える2~つの積分を自分で計算し、状態密度が一定のときは$mu$に$(k_"B" T)^2$の補正がないことを正確な式で確かめ、$E - E_0$を表せること。], back: [#study-ref("qin3")[入口テスト3]の部分積分、#study-ref("qs3.1")[確認問題3.1]の平面での状態密度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$-partial f slash partial epsilon = ee^x slash (k_"B" T (ee^x + 1)^2)$で、$dif epsilon = k_"B" T dif x$なので
  $ integral_(-infinity)^infinity ee^x / (ee^x + 1)^2 dif x = [-1 / (ee^x + 1)]_(-infinity)^infinity = 0 - (-1) = 1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x > 0$では$1 slash (ee^x + 1) = sum_(n = 1)^infinity (-1)^(n - 1) ee^(-n x)$です。部分積分を3~回くり返すと
  $ integral_0^infinity x^3 ee^(-n x) dif x = 3 / n integral_0^infinity x^2 ee^(-n x) dif x = 6 / n^2 integral_0^infinity x ee^(-n x) dif x = 6 / n^4 $
  なので、積分は$6 sum (-1)^(n - 1) slash n^4$です。偶数の項$sum 1 slash (2 n)^4 = (1 slash 16) sum 1 slash n^4$を2~回引くと、$6 (1 - 1 slash 8) pi^4 slash 90 = 7 pi^4 slash 120$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y = (epsilon - mu) slash (k_"B" T)$とおくと、$upright(d) slash upright(d) y [-ln(1 + ee^(-y))] = 1 slash (ee^y + 1)$なので
  $ N = g_0 k_"B" T integral_(-mu slash (k_"B" T))^infinity (dif y) / (ee^y + 1) = g_0 k_"B" T ln(1 + ee^(mu slash (k_"B" T))) $
  です。温度0では$N = g_0 epsilon_"F"$なので、$mu = epsilon_"F" + k_"B" T ln(1 - ee^(-epsilon_"F" slash (k_"B" T)))$です。$k_"B" T = 0.1 epsilon_"F"$では$mu slash epsilon_"F" - 1 = 0.1 ln(1 - ee^(-10)) approx -4.5 times 10^(-6)$です。$g' = 0$なので、ゾンマーフェルト展開では$(k_"B" T)^2$の項がなく、合っています（残るずれは$ee^(-epsilon_"F" slash (k_"B" T))$の程度）。

  エネルギーは$H = epsilon g_0$、$H' = g_0$で、温度の2~乗までなら$mu=epsilon_"F"$としてよいので、$E = E_0 + (pi^2 slash 6) g_0 (k_"B" T)^2$です。
  ]
]

#answer("s5.2", [5.2], aim: [自由な電子の模型で$gamma$と室温の電子比熱を計算し、測定とのずれを質量のちがいとして読めること。], back: [#study-ref("qs4.1")[確認問題4.1]のフェルミ面での状態密度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~molでは$N k_"B" = R$なので
  $ gamma = pi^2 / 2 R / T_"F" = (4.93 times 8.31) / (3.76 times 10^4) "J" slash ("mol" dot "K"^2) approx 1.09 "mJ" slash ("mol" dot "K"^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$C = gamma T approx 1.09 times 10^(-3) times 300 approx 0.33$~#box[J/(mol·K)]で、$3 R approx 24.9$~#box[J/(mol·K)]の約1.3%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g(epsilon_"F") = 3 N slash (2 epsilon_"F")$で、$epsilon_"F" = (ℏ^2 slash (2 m))(3 pi^2 n)^(2 slash 3)$は$n$が同じなら$1 slash m$に比例するので、$g(epsilon_"F")$は$m$に比例します。$gamma$も$m$に比例するので、$m^* slash m = 1.38 slash 1.09 approx 1.3$です。
  ]
]

#answer("s5.3", [5.3], aim: [電子と格子振動の熱容量を温度ごとにくらべ、測定から$gamma$を取り出す方法を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma T = A T^3$から
  $ T = sqrt(gamma / A) = sqrt(0.695 / 0.048) "K" approx 3.8 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~Kでは、電子は0.695、原子の振動は0.048（単位は#box[mJ/(mol·K)]）で、電子は約94%です。10~Kでは6.95と48で、電子は約13%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$C slash T = gamma + A T^2$は$T^2$の1次式なので、$C slash T$を$T^2$に対してかくと直線になります。縦軸との交点が$gamma$、傾きが$A$です。曲線を合わせるより、直線を引くほうが、電子と格子振動の熱容量をはっきり分けられます。
  ]
]
