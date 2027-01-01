#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [ボーア磁子の値と、フントの規則とランデのg因子から、原子の基底状態の角運動量を言えること。], back: [#box[第42巻第1節]のボーア磁子、#box[第44巻第6節]のフントの規則、#box[第43巻第6節]のランデのg因子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ mu_"B" = (e ℏ) / (2 m_e) = (1.602 times 10^(-19) times 1.055 times 10^(-34)) / (2 times 9.109 times 10^(-31)) "J/T" med approx 9.28 times 10^(-24) "J/T" $
  です（くわしい値は$9.274 times 10^(-24)$~J/T）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2pの軌道は$m_l = 1, 0, -1$の3~つです。フントの規則の1~つめで、3~つの電子が上向きのスピンで3~つの軌道に1~つずつ入り、4~つめは下向きのスピンで$m_l = 1$に入ります。$S = 3 slash 2 - 1 slash 2 = 1$、$L = abs(1 + 0 - 1 + 1) = 1$です。殻の半分より多く埋まっているので、$J = L + S = 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]
  $ g_J = 1 + (J (J + 1) + S (S + 1) - L (L + 1)) / (2 J (J + 1)) = 1 + (6 + 2 - 2) / 12 = 3 / 2 $
  です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [2~つの状態の磁気モーメントの平均からキュリーの法則を導き、平均場近似とランダウ理論で秩序が現れる理由を言えること。], back: [#box[第36巻第1節]のボルツマン因子と#box[第37巻第2・5・7節]の磁化と相転移])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　磁気モーメントが$mu_z$の状態のエネルギーは$-mu_z B$です。$x = mu_"B" B slash (k_"B" T)$とおくと、ボルツマン因子で平均して
  $ chevron.l mu_z chevron.r = mu_"B" (ee^x - ee^(-x)) / (ee^x + ee^(-x)) = mu_"B" tanh x $
  です。弱い磁場（$x << 1$）では$tanh x approx x$なので$M = n chevron.l mu_z chevron.r approx n mu_"B"^2 B slash (k_"B" T)$で、$B approx mu_0 H$から
  $ chi_"m" = M / H = (mu_0 M) / B = (mu_0 n mu_"B"^2) / (k_"B" T) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$y = m$と$y = tanh(m T_"C" slash T)$のグラフの交わりが解です。右辺は原点での傾きが$T_"C" slash T$で、$m > 0$では傾きがだんだん小さくなり、$1$に近づきます。$T < T_"C"$では、原点の近くで右辺が直線$y = m$より上にあり、やがて$1$で頭打ちになるので、$m > 0$で直線と交わります（$m < 0$にも同じ解があります）。$T >= T_"C"$では、右辺の傾きはどこでも1以下なので、交わりは$m = 0$だけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial f slash partial m = 2 a (T - T_"C") m + 4 b m^3 = 0$の、0でない解で
  $ m^2 = (a (T_"C" - T)) / (2 b) $
  です。$T < T_"C"$では、これが$m = 0$より$f$を低くします。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [数密度からフェルミ波数とフェルミエネルギーを求め、状態密度の値を導き、ボース分布の低いエネルギーでの形を言えること。], back: [#box[第45巻第2〜4節]のボース分布、状態密度、縮退フェルミ気体])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ k_"F" = (3 pi^2 n)^(1 slash 3) = (3 pi^2 times 1.81 times 10^29 space "m"^(-3))^(1 slash 3) approx 1.75 times 10^10 space "m"^(-1) $
  で、$17.5 space "nm"^(-1)$です。フェルミエネルギーは
  $ epsilon_"F" = (ℏ^2 k_"F"^2) / (2 m_e) = 0.0381 space "eV·nm"^2 med times (17.5 space "nm"^(-1))^2 approx 11.7 "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　スピンの2~つの向きをこめると、フェルミ球の中の状態の数から$n = k_"F"^3 slash (3 pi^2)$で、$k_"F" = sqrt(2 m_e epsilon_"F") slash ℏ$なので
  $ n = 1 / (3 pi^2) ((2 m_e epsilon_"F") / ℏ^2)^(3 slash 2) $
  です。フェルミエネルギーを$epsilon$にかえたものが、エネルギー$epsilon$までの状態の数（体積あたり）なので、それを$epsilon$で微分して、$epsilon = epsilon_"F"$とおくと
  $ g(epsilon_"F") = (upright(d) n) / (upright(d) epsilon) = 3 / 2 n / epsilon_"F" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平均の数は
  $ chevron.l n chevron.r = 1 / (ee^(epsilon slash (k_"B" T)) - 1) $
  です。$epsilon << k_"B" T$では$ee^(epsilon slash (k_"B" T)) - 1 approx epsilon slash (k_"B" T)$なので、$chevron.l n chevron.r approx k_"B" T slash epsilon$で、1よりずっと大きくなります。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [ベクトルポテンシャルとゲージ変換、最小結合のハミルトニアンと波動関数の位相のかえ方、ランダウ準位の間隔を言えること。], back: [#box[第16巻第4節]のベクトルポテンシャル、#box[第21巻第7節]のゲージ変換、#box[第41巻第9節]のランダウ準位])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　回転の成分は
  $ (nabla times bold(A))_x = (partial A_z) / (partial y) - (partial A_y) / (partial z) = 0, quad (nabla times bold(A))_y = (partial A_x) / (partial z) - (partial A_z) / (partial x) = 0, quad (nabla times bold(A))_z = (partial A_y) / (partial x) - (partial A_x) / (partial y) = B $
  です。勾配の回転はいつも0（#h(1.2pt)$nabla times nabla chi = bold(0)$）なので、#h(1.2pt)$nabla times (bold(A) + nabla chi) = nabla times bold(A)$で、磁場は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]
  $ hat(H) = (hat(bold(p)) - q bold(A))^2 / (2 m) + V, quad hat(bold(p)) = -ii ℏ nabla $
  です。波動関数を$ee^(ii q chi slash ℏ) psi$にかえると、$hat(bold(p)) (ee^(ii q chi slash ℏ) psi) = ee^(ii q chi slash ℏ) (hat(bold(p)) + q nabla chi) psi$なので
  $ (hat(bold(p)) - q bold(A) - q nabla chi) (ee^(ii q chi slash ℏ) psi) = ee^(ii q chi slash ℏ) (hat(bold(p)) - q bold(A)) psi $
  です。これをもう1回くり返しても同じなので、新しい$bold(A)$と新しい波動関数で、同じ形の方程式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ランダウ準位の間隔は$ℏ omega_"c" = ℏ e B slash m_e$で
  $ (1.055 times 10^(-34) times 1.602 times 10^(-19) times 1.0) / (9.109 times 10^(-31)) "J" med approx 1.86 times 10^(-23) "J" med approx 0.116 "meV" $
  です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [アンペールの法則の回転をとる計算と、磁場のエネルギー密度、$bold(B)$・$bold(H)$・$bold(M)$の関係、相の共存の条件を言えること。], back: [#box[第16巻第7節]の回転、#box[第20巻第6節]の磁場のエネルギー、#box[第22巻第6・7節]の磁化、#box[第33巻第7節]の共存曲線])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　アンペールの法則の両辺の回転をとります。ベクトル解析の公式から
  $ nabla times (nabla times bold(B)) = nabla (nabla dot bold(B)) - nabla^2 bold(B) = -nabla^2 bold(B) $
  なので、#h(1.2pt)$-nabla^2 bold(B) = mu_0 nabla times bold(J)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]
  $ B^2 / (2 mu_0) = (0.10)^2 / (2 times 4 pi times 10^(-7)) space "J/m"^3 med approx 4.0 times 10^3 space "J/m"^3 $
  です。物質の中では$bold(B) = mu_0 (bold(H) + bold(M))$なので、$bold(M) = -bold(H)$なら$bold(B) = bold(0)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2~つの相を1、2とすると
  $ (upright(d) P) / (upright(d) T) = (S_2 - S_1) / (V_2 - V_1) $
  です（潜熱$L = T (S_2 - S_1)$を使えば$L slash (T (V_2 - V_1))$）。温度と圧力が決まると、ギブスの自由エネルギーの低い相が実現します。
  ]
]
