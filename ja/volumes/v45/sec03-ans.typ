#import "/template/physics.typ": *

#ans-chapter([第3節　自由粒子の状態密度])

#answer("s3.1", [3.1], aim: [状態密度を相空間の体積から確かめ、2~次元と1~次元の状態密度を、同じ数え方で求められること。], back: [#study-ref("qin3")[入口テスト3]の球座標、#box[第41巻]#box[第1節]の箱の状態数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$p = ℏ k$、$dif p = ℏ dif k$、$h = 2 pi ℏ$なので
  $ g_s V (4 pi p^2 dif p) / h^3 = g_s V (4 pi ℏ^3 k^2 dif k) / (8 pi^3 ℏ^3) = g_s V / (2 pi^2) k^2 dif k $
  です。これは$N(k) = g_s V k^3 slash (6 pi^2)$を$k$で微分して$dif k$をかけたもので、$g(epsilon) dif epsilon$と同じ状態の数です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~つの点が面積$(2 pi)^2 slash A$を占めるので、$N(k) = g_s pi k^2 A slash (4 pi^2) = g_s A k^2 slash (4 pi)$です。$k^2 = 2 m epsilon slash ℏ^2$を入れると$N = g_s A m epsilon slash (2 pi ℏ^2)$で、$epsilon$で微分すると$g = g_s A m slash (2 pi ℏ^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$abs(k_x) <= k$の点の数は$2 k slash (2 pi slash L) = k L slash pi$なので、$N = g_s L sqrt(2 m epsilon) slash (pi ℏ)$です。$epsilon$で微分すると
  $ g(epsilon) = (g_s L) / (pi ℏ) sqrt(2 m) 1 / (2 sqrt(epsilon)) = (g_s L) / (pi ℏ) sqrt(m / (2 epsilon)) $
  です。
  ]
]

#answer("s3.2", [3.2], aim: [状態の数が$epsilon^(3 slash 2)$で増えることを使い、状態の間隔が熱のエネルギーよりはるかに小さいことと、埋まるエネルギーを見積もれること。], back: [#study-ref("read-3")[解説例「1~cm³の箱の中の電子の状態」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$N prop epsilon^(3 slash 2)$なので
  $ N(5.0 "eV") = 4.53 times 10^21 times 5.0^(3 slash 2) approx 5.1 times 10^22 $
  です。$g = upright(d) N slash upright(d) epsilon = (3 slash 2) N slash epsilon approx 1.5 times 10^22$~個/eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　間隔は$1 slash g approx 6.6 times 10^(-23)$~eVで、$k_"B" T$の約$3 times 10^(-21)$~倍です。和を積分にかえる近似は、とてもよく成り立ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$epsilon = 1.0 "eV" times (8.47 times 10^22 slash (4.53 times 10^21))^(2 slash 3) approx 1.0 "eV" times 18.7^(2 slash 3) approx 7.0$~eVです。
  ]
]

#answer("s3.3", [3.3], aim: [光子の状態の数を波数の格子から求め、目に見える光の状態がどれだけあるかを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　偏光が2~つなので、状態の数は
  $ N = (2 V k^3) / (6 pi^2) = (V k^3) / (3 pi^2) = (V omega^3) / (3 pi^2 c^3) $
  です（$k = omega slash c$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega = 2 pi c slash lambda$を入れると$N = 8 pi V slash (3 lambda^3)$です。400~nmと700~nmの差は
  $ (8 pi times 1.0 times 10^(-6)) / 3 (1 / (4.0 times 10^(-7))^3 - 1 / (7.0 times 10^(-7))^3) approx 1.1 times 10^14 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　空気の分子の数の約20万分の1です。1~cm³の箱の中でも、目に見える光の状態は$10^14$ほどもあり、ほとんど連続とみなせます。
  ]
]
