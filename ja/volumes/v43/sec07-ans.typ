#import "/template/physics.typ": *

#ans-chapter([第7節　変分法])

#answer("s7.1", [7.1], aim: [多項式の試しの関数で積分を計算してエネルギーの平均を求め、基底状態に直交する試しの関数が励起状態の上からの近似を与える理由を説明できること。])[
  #strong[(1)]　$x^2 (L - x)^2 = L^2 x^2 - 2 L x^3 + x^4$を積分して
  $ L^2 L^3 / 3 - 2 L L^4 / 4 + L^5 / 5 = L^5 (1 / 3 - 1 / 2 + 1 / 5) = L^5 / 30 $
  です。

  #strong[(2)]　$u = x - L slash 2$とおくと
  $ psi = -u (L^2 / 4 - u^2), quad psi' = -(L^2 / 4 - 3 u^2) $
  で、積分は$-L slash 2 < u < L slash 2$です。2乗した
  $ psi'^2 = 9 u^4 - 3 / 2 L^2 u^2 + L^4 / 16 , quad psi^2 = u^6 - L^2 / 2 u^4 + L^4 / 16 u^2 $
  はどちらも偶関数なので、$0 < u < L slash 2$の積分の2~倍にして
  $ integral psi'^2 dif u = 2 (9 / 5 (L / 2)^5 - L^2 / 2 (L / 2)^3 + L^4 / 16 L / 2) = L^5 (9 / 80 - 1 / 8 + 1 / 16) = (L^5) / 20 $
  $ integral psi^2 dif u = 2 (1 / 7 (L / 2)^7 - L^2 / 10 (L / 2)^5 + L^4 / 48 (L / 2)^3) = L^7 (1 / 448 - 1 / 160 + 1 / 192) = (L^7) / 840 $
  なので
  $ E[psi] = ℏ^2 / (2 m) (L^5 slash 20) / (L^7 slash 840) = (21 ℏ^2) / (m L^2) $
  です。本当の値は$4 pi^2 ℏ^2 slash (2 m L^2) approx 19.74 ℏ^2 slash (m L^2)$で、約6%高い値です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$psi$は中央について奇関数なので、偶関数の基底状態$phi_1$と直交し、展開に$phi_1$の成分が入りません。ステップ2と同じ計算で、和に残るいちばん低いエネルギーは$E_2$なので、$E[psi] >= E_2$です。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [ガウス型の積分で$chevron.l 1 slash r chevron.r$を計算し、指数関数型の試しの関数で最小値を求めて、本当の基底状態と一致する理由を言えること。])[
  #strong[(1)]　$|psi|^2 = ee^(-2 b r^2)$で、体積の要素$4 pi r^2 dif r$を使うと
  $ chevron.l 1 / r chevron.r = (integral_0^infinity r ee^(-2 b r^2) dif r) / (integral_0^infinity r^2 ee^(-2 b r^2) dif r) = (1 slash (4 b)) / (sqrt(pi slash (2 b)) slash (8 b)) = 2 sqrt((2 b) / pi) $
  です。

  #strong[(2)]　$dif E slash upright(d) a = -ℏ^2 slash (m_e a^3) + k slash a^2 = 0$から$a = ℏ^2 slash (m_e k) = a_0$です。ここで本当に最小になるか、逆数$u=1 slash a$を使って確かめます。
  $ E=frac(ℏ^2,2m_e) (u-frac(1,a_0))^2-frac(k,2a_0) $
  2乗の係数が正で、$u=1 slash a_0$なら2乗の項が0になります。最小値は
  $ E(a_0) = ℏ^2 / (2 m_e a_0^2) - k / a_0 = E_"R" - 2 E_"R" = -E_"R" $
  です。

  #strong[(3)]　試しの関数に$a=a_0$を入れると、厳密な基底状態$ee^(-r slash a_0)$と同じ形になります。規格化定数が違っても、エネルギーの平均をとるときに分子と分母で打ち消し合います。変分原理の下限に達するので、これより低い値を与える$a$はありません。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [別の形の試しの関数で振動子のエネルギーを上から近似し、エネルギーの誤りが波動関数の誤りの2乗になることと、試しの関数が全空間をおおうと厳密になることを説明できること。], back: [#study-ref("qs1.3")[確認問題1.3]の2準位系])[
  #strong[(1)]　$dif E slash upright(d) a = -ℏ^2 slash (2 m a^3) + m omega^2 a = 0$から$a^4 = ℏ^2 slash (2 m^2 omega^2)$、つまり$a^2 = ℏ slash (sqrt(2) m omega)$です。最小値は
  $ ℏ^2 / (4 m) (sqrt(2) m omega) / ℏ + (m omega^2) / 2 ℏ / (sqrt(2) m omega) = (sqrt(2) / 4 + sqrt(2) / 4) ℏ omega = (sqrt(2)) / 2 ℏ omega approx 0.707 ℏ omega $
  で、$ℏ omega slash 2$より約41%高い値です。

  #strong[(2)]　$hat(H) |0 chevron.r = E_0 |0 chevron.r$と$chevron.l 0|chi chevron.r = 0$から$chevron.l 0|hat(H)|chi chevron.r = 0$なので
  $ E[psi] = (E_0 + epsilon^2 chevron.l chi|hat(H)|chi chevron.r) / (1 + epsilon^2) $
  です。$E_0 = E_0 (1 + epsilon^2) slash (1 + epsilon^2)$を引くと、$E[psi] - E_0 = epsilon^2 (chevron.l chi|hat(H)|chi chevron.r - E_0) slash (1 + epsilon^2)$です。$|chi chevron.r = sum_n d_n |n chevron.r$（$sum_n |d_n|^2 = 1$）と展開すると$chevron.l chi|hat(H)|chi chevron.r = sum_n E_n |d_n|^2 >= E_0$なので、右辺は0以上です。

  #strong[(3)]　2~つの状態の組み合わせは、2~準位の系のすべての状態を表せます。ステップ5の行列は$hat(H)$そのものなので、対角化すれば厳密な固有値と固有状態が出ます。
]
]
