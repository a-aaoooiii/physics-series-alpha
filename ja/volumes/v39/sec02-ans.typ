#import "/template/physics.typ": *

#ans-chapter([第2節　トンネル効果])

#answer("s2.1", [2.1], aim: [壁の中でも確率流が一定で、はね返らなかった分が流れていることを確かめ、厚い壁の近似の精度を見積もれること。], back: [第38巻第5節の確率流、第2節ステップ4])[
  #strong[(1)]　$phi' = kappa (C sinh kappa x + D cosh kappa x)$です。$cosh kappa x$、$sinh kappa x$を$cosh$、$sinh$と略して書くと
  $ phi^* phi' = kappa (|C|^2 cosh sinh class("binary", +) C^* D cosh^2 class("binary", +) D^* C sinh^2 + |D|^2 sinh cosh) $
  です。$|C|^2$、$|D|^2$の項は実数で、$op("Im")(D^* C) = -op("Im")(C^* D)$なので
  $ op("Im")(phi^* phi') = kappa op("Im")(C^* D)(cosh^2 kappa x - sinh^2 kappa x) = kappa op("Im")(C^* D) $
  です。確率流は$(ℏ kappa slash m) op("Im")(C^* D)$で、$x$によりません。

  #strong[(2)]　ステップ2から$C = 1 + r$、$D = ii k (1 - r) slash kappa$なので
  $ C^* D = (ii k) / kappa (1 + r^*)(1 - r) = (ii k) / kappa (1 - |r|^2 + r^* - r) $
  です。$r^* - r = -2 ii op("Im") r$は純虚数なので、$ii k slash kappa$をかけると実数になり、虚部に入りません。したがって$op("Im")(C^* D) = (k slash kappa)(1 - |r|^2)$で、確率流は$(ℏ k slash m)(1 - |r|^2)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = V_0 slash 2$では$V_0^2 slash (4 E (V_0 - E)) = 1$なので、正確な式は
  $ T = 1 / (1 + sinh^2 2.0) = 1 / (cosh^2 2.0) approx 0.0707 $
  です。厚い壁の式は$16 times (1 slash 2)(1 slash 2) ee^(-4.0) = 4 ee^(-4.0) approx 0.0733$で、差は約4%です。$kappa a = 2$くらいでも、厚い壁の式でかなりよく見積もれます。
  ]
]

#block(width:100%,breakable:false)[
#answer("s2.2", [2.2], aim: [トンネル効果の透過率を数で見積もり、壁の幅と高さへの敏感さを確かめられること。], back: [#study-ref("read-3")[解説例「原子1~個ぶんのすき間」]の減衰の指数])[
  #strong[(1)]　$V_0 - E = 1.0$~eVなので
  $ kappa = sqrt(2 times 9.11 times 10^(-31) times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 5.12 times 10^9 space "m"^(-1) $
  で、$kappa a approx 5.12$です。厚い壁の式で
  $ T approx (16 times 2.0 times 1.0) / 3.0^2 ee^(-10.24) approx 3.56 times 3.6 times 10^(-5) approx 1.3 times 10^(-4) $
  です（正確な式でも同じ値です）。

  #strong[(2)]　$T$は$ee^(-2 kappa a)$に比例するので、幅が1.0~nmふえると$ee^(-2 times 5.12) approx 3.6 times 10^(-5)$~倍になります（$T approx 4.6 times 10^(-9)$）。

  #strong[(3)]　$V_0 - E = 1.5$~eVになるので、$kappa' = kappa sqrt(1.5) approx 6.27 times 10^9 space "m"^(-1)$、$kappa' a approx 6.27$です。
  $ T' approx (16 times 2.0 times 1.5) / 3.5^2 ee^(-12.54) approx 3.92 times 3.6 times 10^(-6) approx 1.4 times 10^(-5) $
  なので、約0.11~倍（9分の1ほど）です。高さを0.5~eV上げただけで、大きく変わります。
]
]

#block(width:100%,breakable:false)[
#answer("s2.3", [2.3], aim: [壁を越えるエネルギーでの透過率の式を読み、すべて通り抜ける条件と、$E -> V_0$での値を求められること。], back: [#study-ref("qin1")[入口テスト1]の双曲線関数、第2節ステップ5])[
  #strong[(1)]　$k' = 2 pi slash lambda'$なので、$k' a = n pi$は$a = n lambda' slash 2$です。半波長が壁の幅にちょうど$n$~個入ります。

  #strong[(2)]　いちばん低いのは$n = 1$で、$k'^2 a^2 = 2 m (E - V_0) a^2 slash ℏ^2 = pi^2$です。$2 m V_0 a^2 slash ℏ^2 = 9$なので
  $ (E - V_0) / V_0 = pi^2 / 9, quad E = (1 + pi^2 / 9) V_0 approx 2.10 V_0 $
  です。

  #strong[(3)]　$E -> V_0$では$k' -> 0$なので、$sin k' a approx k' a$です。$k'^2 = 2 m (E - V_0) slash ℏ^2$を入れると
  $ (V_0^2 sin^2 k' a) / (4 E (E - V_0)) approx (V_0^2) / (4 E (E - V_0)) dot (2 m (E - V_0) a^2) / ℏ^2 = (m V_0^2 a^2) / (2 ℏ^2 E) -> (m V_0 a^2) / (2 ℏ^2) $
  なので、$T -> 1 slash (1 + m V_0 a^2 slash (2 ℏ^2))$です。(2)の壁では、$m V_0 a^2 slash (2 ℏ^2) = 9 slash 4$なので、$T -> 1 slash (1 + 9 slash 4) approx 0.31$です。$E < V_0$の式で$E -> V_0$としても（$sinh kappa a approx kappa a$）、同じ値になります。
]
]
