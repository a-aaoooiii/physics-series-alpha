#import "/template/physics.typ": *

#ans-chapter([第1節　実在気体])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [剛体球の配置積分と第2ビリアル係数を求め、圧力の補正を見積もれること。])[
  #strong[(1)]　剛体球の$ee^(-beta u)$は、2つの中心が$d$より近いと0、遠いと1です。最初の原子の位置について積分すると$V$、もう1つの原子が動けるのは、最初の原子を中心とする半径$d$の球（体積$4 pi d^3 slash 3$）を除いた体積なので、$Q_2 = V (V - 4 pi d^3 slash 3)$です。

  #strong[(2)]　剛体球だけなら、ステップ5で$u_0 = 0$として$B_2 = 2 pi d^3 slash 3$です。
  $ N_"A" B_2 = (2 pi) / 3 (0.34 times 10^(-9))^3 times 6.022 times 10^23 space "m"^3"/mol" approx 5.0 times 10^(-5) space "m"^3"/mol" $
  で、約50~cm³/#sym.wj;molです。

  #strong[(3)]　ずれの割合は$B_2 n = N_"A" B_2 slash v$で、$1 slash v approx P slash (R T) approx 40.1$~mol/#sym.wj;m³なので
  $ N_"A" B_2 slash v approx 5.0 times 10^(-5) times 40.1 approx 2.0 times 10^(-3) $
  です。理想気体より0.2%ほど圧力が高くなります。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [井戸の形のポテンシャルエネルギーで、第2ビリアル係数を近似なしに積分し、ボイル温度を求められること。])[
  #strong[(1)]　$r < d$では$f = -1$、$d < r < 1.5 d$では$f = ee^(beta u_0) - 1$、その外では$f = 0$です。
  $ B_2 = -2 pi [-d^3 / 3 + (ee^(beta u_0) - 1) ((1.5 d)^3 - d^3) / 3] = (2 pi d^3) / 3 [1 - 2.375 (ee^(beta u_0) - 1)] $
  です（$1.5^3 - 1 = 2.375$）。

  #strong[(2)]　$B_2 = 0$から$ee^(beta u_0) = 1 + 1 slash 2.375 approx 1.421$です。$beta u_0 = ln 1.421 approx 0.351$なので、$T_"B" = u_0 slash (0.351 k_"B") approx 2.85 u_0 slash k_"B"$です。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [第2ビリアル係数から、理想気体の近似が使える密度の範囲を見積もれること。])[
  問題で与えた値は$N_"A" B_2 approx -1.62 times 10^(-5)$~m³/#sym.wj;molです。

  ずれの割合$abs(N_"A" B_2) slash v$が0.01になるのは、$1 slash v = 0.01 slash (1.62 times 10^(-5))$~mol/#sym.wj;m³ $approx 6.2 times 10^2$~mol/#sym.wj;m³のときです。

  圧力は、1%の補正を無視して$P approx R T slash v = 8.314 times 300 times 6.2 times 10^2$~Pa $approx 1.5 times 10^6$~Paで、大気圧の約15~倍です（実際の窒素の$N_"A" B_2$は約$-4.5 times 10^(-6)$~m³/#sym.wj;molと小さく、ずれ始める圧力はもっと高いことが知られています）。
]
]
