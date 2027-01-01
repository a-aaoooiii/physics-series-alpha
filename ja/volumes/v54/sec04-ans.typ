#import "/template/physics.typ": *

#ans-chapter([第4節　超伝導の現象])

#set text(size:9.7pt)
#set par(leading:0.8em)
#answer("s4.1", [4.1], aim: [完全導体が磁場の変化をさえぎる長さを、プラズマ角振動数と表皮効果に結びつけ、板の中の磁場の変化を微分方程式で求められること。輪の電流の減り方から、抵抗の上限を見積もれること。], back: [#box[第3巻第6節]の2#sym.wj;階線形微分方程式と#box[第24巻第7節]の導体中の電磁波])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分母は$4 pi times 10^(-7) times 1.81 times 10^29 times (1.602 times 10^(-19))^2 approx 5.84 times 10^(-15)$なので
  $ lambda = sqrt((9.109 times 10^(-31)) / (5.84 times 10^(-15))) "m" med approx 1.2 times 10^(-8) "m" $
  です。また、$c^2 = 1 slash (mu_0 epsilon_0)$を使うと
  $ c / omega_"p" = sqrt((epsilon_0 m c^2) / (n e^2)) = sqrt((epsilon_0 m) / (mu_0 epsilon_0 n e^2)) = sqrt(m / (mu_0 n e^2)) = lambda $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　物質の中の電磁波は$ee^(ii (k x - omega t))$、$k = (omega slash c) sqrt(epsilon_"r")$です。$omega << omega_"p"$では$epsilon_"r" approx -omega_"p"^2 slash omega^2$で、#h(1.2pt)$sqrt(epsilon_"r") = ii omega_"p" slash omega$を選ぶと（奥で減る向き）
  $ k = ii omega_"p" / c = ii / lambda, quad ee^(ii k x) = ee^(-x slash lambda) $
  です。減る長さ$lambda$は$omega$によらず、どんなにゆっくりした変化も深さ$lambda$でさえぎられます。

  ふつうの金属の$delta = sqrt(2 slash (mu_0 sigma omega))$は$omega -> 0$で限りなく大きくなり、変わらない磁場は奥まで入ります。また、表皮効果では振動しながら減りますが、ここでは振動せずに減ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif^2 dot(B) slash upright(d) x^2 = dot(B) slash lambda^2$の解は$cosh$と$sinh$の組み合わせで、両面で$dot(B)_0$になり、まん中について対称なものは
  $ dot(B)(x) = dot(B)_0 (cosh((x - d slash 2) slash lambda)) / (cosh(d slash (2 lambda))) $
  です。まん中では$dot(B)_0 slash cosh(d slash (2 lambda))$で、$d >> lambda$では$cosh y approx ee^y slash 2$から、約$2 ee^(-d slash (2 lambda))$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$R t slash L << 1$なら$I = I_0 ee^(-R t slash L) approx I_0 (1 - R t slash L)$で、減った割合は$R t slash L$です。$R t slash L < 10^(-6)$から
  $ R < 10^(-6) times (4 times 10^(-8) "H") / (3.2 times 10^7 "s") approx 1.3 times 10^(-21) space Omega $
  で、時定数は$L slash R > (3.2 times 10^7 "s") slash 10^(-6) = 3.2 times 10^13$~s（約100万年）です。1~年の測定でも、#study-ref("read-5")[解説例「超伝導の輪の抵抗の上限」]の10万年をこえる下限が得られます。
  ]
]

#set text(size:9.4pt)
#set par(leading:0.72em)
#answer("s4.2", [4.2], aim: [臨界磁場の温度による変化から、凝縮エネルギー、エントロピーの差、熱容量の跳びを熱力学で求め、エネルギーのすき間と同位体効果の大きさを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　体積あたりは
  $ (mu_0 H_"c"^2) / 2 = 0.031^2 / (2 times 4 pi times 10^(-7)) space "J/m"^3 med approx 3.8 times 10^2 space "J/m"^3 $
  です。電子1~つあたりでは
  $ (3.8 times 10^2 "J") / (1.48 times 10^29) approx 2.6 times 10^(-27) "J" med = 1.6 times 10^(-8) "eV" $
  で、$k_"B" T_"c" = 8.617 times 10^(-5) times 3.7$~eV $approx 3.2 times 10^(-4)$~eVの、約$5 times 10^(-5)$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$t = T slash T_"c"$とすると$dif H_"c" slash upright(d) T = -2 H_"c" (0) t slash T_"c"$なので
  $ S_"n" - S_"s" = -mu_0 H_"c" (dif H_"c") / (dif T) = (2 mu_0 H_"c" (0)^2) / T_"c" (t - t^3) $
  です。$t = 0$と$t = 1$で0です。$dif (t - t^3) slash upright(d) t = 1 - 3 t^2 = 0$から、$t = 1 slash sqrt(3)$で最大です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　磁場のないとき$G_"s" = G_"n" - mu_0 H_"c"^2 slash 2$です。$S = -partial G slash partial T$を使うと
  $ S_"s" = S_"n" + mu_0 H_"c" (dif H_"c") / (dif T) $
  です。$C = T partial S slash partial T$から
  $ C_"s" - C_"n" = mu_0 T [((dif H_"c") / (dif T))^2 + H_"c" (dif^2 H_"c") / (dif T^2)] $
  で、$T_"c"$では$H_"c" = 0$なので
  $ C_"s" - C_"n" = mu_0 T_"c" ((dif H_"c") / (dif T))^2 $
  です。放物線では$T_"c"$で$dif H_"c" slash upright(d) T = -2 H_"c" (0) slash T_"c"$なので、$C_"s" - C_"n" = 4 mu_0 H_"c" (0)^2 slash T_"c"$です。鉛では
  $ (4 times 0.080^2) / (4 pi times 10^(-7) times 7.2) "J/(m³·K)" med approx 2.8 times 10^3 "J/(m³·K)" $
  で、超伝導の側の熱容量が大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$2 Delta approx 3.5 times 8.617 times 10^(-5) times 7.2$~eV $approx 2.2 times 10^(-3)$~eVで、吸収が始まる振動数は
  $ nu = (2 Delta) / h approx (2.2 times 10^(-3) times 1.602 times 10^(-19) "J") / (6.626 times 10^(-34) "J·s") approx 5.3 times 10^11 "Hz" $
  です。$T_"c"$は原子核の質量$M$の$-1 slash 2$~乗に比例するので
  $ T_"c" = 7.20 "K" med times sqrt(208 / 204) approx 7.27 "K" $
  で、質量数208の鉛より約0.07~K高くなります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s4.3", [4.3], aim: [ラプラス方程式の解で超伝導体の球のまわりの磁場を求め、形によって表面の磁場が強まり、臨界磁場より弱い磁場で超伝導が崩れ始めることを示せること。], back: [#box[第16巻第5・6節]の球座標での勾配とラプラシアン])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$psi = f(r) cos theta$の形では、球座標のラプラシアンの角度の部分が
  $ 1 / (r^2 sin theta) partial / (partial theta) (sin theta (partial cos theta) / (partial theta)) = -(2 cos theta) / r^2 $
  なので、#h(1.2pt)$nabla^2 psi = [f'' + (2 slash r) f' - 2 f slash r^2] cos theta$です。$f = r$では$0 + 2 slash r - 2 slash r = 0$、$f = r^(-2)$では$6 r^(-4) - 4 r^(-4) - 2 r^(-4) = 0$で、どちらも0です。表面の法線成分は
  $ B_r = -mu_0 (partial psi) / (partial r) = mu_0 H_0 (1 - R^3 / r^3) cos theta $
  で、$r = R$で0です。遠くでは$psi -> -H_0 r cos theta = -H_0 z$なので、$bold(H) = -nabla psi -> H_0 bold(e)_z$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　表面では$H_r = 0$で、接線成分は
  $ H_theta = -1 / r (partial psi) / (partial theta) = -H_0 (1 + R^3 / (2 r^3)) sin theta = -3 / 2 H_0 sin theta quad (r = R) $
  です。大きさは$(3 slash 2) H_0 sin theta$で、赤道では$(3 slash 2) H_0$、極では0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(3 slash 2) H_0 = H_"c"$から$H_0 = (2 slash 3) H_"c"$です。鉛では$mu_0 H_0 = (2 slash 3) times 0.080$~T $approx 0.053$~Tです。$(2 slash 3) H_"c" < H_0 < H_"c"$では、常伝導と超伝導の部分がまざった状態になります。
  ]
]
