#import "/template/physics.typ": *

#ans-chapter([第12節　古典極限])

#answer("s12.1", [12.1], aim: [熱的ド・ブロイ波長を数で求め、$n lambda^3 slash g_s$で古典近似が使えるかを判断し、銅でこの比が1になる温度がフェルミ温度に近いことを確かめられること。], back: [#box[第4節]のフェルミ温度、#study-ref("read-13")[解説例「空気の分子と、金属の電子」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分母は$sqrt(2 pi times 9.11 times 10^(-31) times 1.38 times 10^(-23) times 300) approx 1.54 times 10^(-25)$なので
  $ lambda = (6.63 times 10^(-34)) / (1.54 times 10^(-25)) "m" approx 4.3 times 10^(-9) "m" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$lambda^3 approx 8.0 times 10^(-26)$~m³なので、$n lambda^3 approx 8.0 times 10^(-4)$、$n lambda^3 slash 2 approx 4.0 times 10^(-4)$です。1よりずっと小さいので、ボルツマン分布でよい近似です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda = (2 slash n)^(1 slash 3) = (2 slash (8.47 times 10^28))^(1 slash 3) "m" approx 2.87 times 10^(-10)$~mです。$lambda = h slash sqrt(2 pi m_e k_"B" T)$を$T$について解くと
  $ T = h^2 / (2 pi m_e k_"B" lambda^2) approx (6.63 times 10^(-34))^2 / (2 pi times 9.11 times 10^(-31) times 1.38 times 10^(-23) times (2.87 times 10^(-10))^2) "K" approx 6.8 times 10^4 "K" $
  で、フェルミ温度と同じ程度です。これより低い温度では、電子は縮退しています。
  ]
]

#answer("s12.2", [12.2], aim: [古典極限の化学ポテンシャルと$N!$を、状態密度と大分配関数から自分で導けること。], back: [#study-ref("qin3")[入口テスト3]のガンマ関数、#box[第36巻]#box[第9節]の大分配関数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral_0^infinity sqrt(epsilon) ee^(-epsilon slash (k_"B" T)) dif epsilon = Gamma(3 slash 2) (k_"B" T)^(3 slash 2) = (sqrt(pi) slash 2)(k_"B" T)^(3 slash 2)$なので、#box[第7節]確認問題7.1(2)と同じ計算で
  $ g_s V / (4 pi^2) ((2 m) / ℏ^2)^(3 slash 2) sqrt(pi) / 2 (k_"B" T)^(3 slash 2) = g_s V ((m k_"B" T) / (2 pi ℏ^2))^(3 slash 2) = g_s V ((2 pi m k_"B" T) / h^2)^(3 slash 2) = (g_s V) / lambda^3 $
  です（$h = 2 pi ℏ$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k_"B" T$は約0.0259~eVで、$ln(1.7 times 10^(-7))$は約$-15.6$なので
  $ mu approx 0.0259 times (-15.6) "eV" approx -0.40 "eV" $
  です。分子の回転を入れると、1~粒子の分配関数が#box[第10節]の$Z_"回転"$~倍になるので、$mu$はさらに$k_"B" T ln Z_"回転"$（0.1~eVほど）下がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y = ee^(mu slash (k_"B" T)) z$とおくと
  $ Xi = exp(y) = sum_N y^N / N! = sum_N ee^(N mu slash (k_"B" T)) z^N / N! $
  です。$Xi = sum_N ee^(N mu slash (k_"B" T)) Z_N$と、$ee^(N mu slash (k_"B" T))$の係数をくらべると、$Z_N = z^N slash N!$です。
  ]
]

#answer("s12.3", [12.3], aim: [最初の量子補正を自分で導き、ヘリウム4とヘリウム3で補正の向きと大きさを見積もれること。], back: [#box[第2巻]#box[第4節]のテイラー展開、#box[第12節]ステップ5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$N = w partial ln Xi slash partial w = (g_s V slash lambda^3)(w minus.plus w^2 slash 2^(3 slash 2))$なので、$a = w minus.plus w^2 slash 2^(3 slash 2)$です。これを
  $ w = a plus.minus w^2 / 2^(3 slash 2) $
  と書きかえ、右辺の小さい項に1次の近似$w approx a$を入れると、$w approx a plus.minus a^2 slash 2^(3 slash 2)$です。これを$ln Xi$に入れると
  $ ln Xi approx (g_s V) / lambda^3 (a plus.minus a^2 / 2^(3 slash 2) minus.plus a^2 / 2^(5 slash 2)) = (g_s V) / lambda^3 (a plus.minus a^2 / 2^(5 slash 2)) $
  です。ここで$1 slash 2^(3 slash 2) - 1 slash 2^(5 slash 2) = 1 slash 2^(5 slash 2)$を使いました。$P V = k_"B" T ln Xi$と$(g_s V slash lambda^3) a = N$から
  $ P approx n k_"B" T (1 plus.minus a / 2^(5 slash 2)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ボース粒子なので負の符号で、#h(1.2pt)$-0.13 slash 2^(5 slash 2) approx -0.13 slash 5.66 approx -0.023$、つまり約$-2.3$%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda$は$sqrt(4 slash 3) approx 1.15$~倍で、$n lambda^3$は$1.15^3 approx 1.54$~倍の約0.20です。$a = 0.20 slash 2 = 0.10$で、フェルミ粒子なので正の符号の$+0.10 slash 5.66 approx +0.018$、つまり約$+1.8$%です。
  ]
]
