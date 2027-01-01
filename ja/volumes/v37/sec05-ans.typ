#import "/template/physics.typ": *

#ans-chapter([第5節　平均場近似])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [自己無撞着方程式を数で解き、$T_"c"$の近くの近似式の精度を確かめられること。])[
  #strong[(1)]　初めに$m=1$とし、$tanh (2m)$の値を次の$m$に使います。順に計算すると、$tanh 2 approx 0.964$、$tanh 1.928 approx 0.959$、$tanh 1.918 approx 0.958$と変化が小さくなるので、$m approx 0.96$です。

  #strong[(2)]　$T_"c" slash T = 10 slash 9 approx 1.111$なので、$m - tanh (10 m slash 9)$が0になる$m$を探します。この値は、$m = 0.50$で約$-0.005$、$m = 0.55$で約$+0.005$と符号が変わるので、解はそのあいだです。さらに$m = 0.525$で約$-0.0001$、$m = 0.53$で約$+0.001$なので、解は0.525と0.53のあいだで、2~桁で$m approx 0.53$です。近似式は$sqrt(3 times 0.1) approx 0.55$で、4%ほど大きめです。$T$が$T_"c"$に近いほど、近似式はよく合います。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [キュリー-ワイスの法則の形から、測った磁化率で$T_"c"$を見積もれること。])[
  #strong[(1)]　2~つの温度の値から
  $ 1.0 times 10^(-3) = C / (700 "K" - theta), quad 5.0 times 10^(-4) = C / (770 "K" - theta) $
  です。温度をケルビン単位で表し、2式の比を取ると$770 - theta = 2 (700 - theta)$から$theta = 630$~K、$C = 1.0 times 10^(-3) times 70$~K $= 0.070$~Kです。

  #strong[(2)]　ステップ5の$chi_"m" = C slash (T - T_"c")$と同じ形なので、$theta$は平均場近似の$T_"c"$にあたり、約630~Kでそろい始めると見積もれます。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [実効的な磁場から自己無撞着方程式を立て、$T_"c"$での磁場への応答が、ふつうの比例とは違うべきになることを導けること。], back: [#study-ref("qin1")[入口テスト1]の双曲線関数の展開])[
  #strong[(1)]　実効的な磁場は$h_"実効" = h + z J m$なので、自己無撞着方程式は$m = tanh (beta (z J m + h))$です。$T = T_"c"$では$beta z J = 1$なので、$m = tanh (m + beta h)$です。展開すると
  $ m approx (m + beta h) - (m + beta h)^3 / 3 $
  で、両辺の$m$が打ち消し合います。$beta h$は$m$にくらべて小さいので、3~乗の中では無視して$beta h approx m^3 slash 3$、つまり$m approx (3 beta h)^(1 slash 3) = (3 h slash (k_"B" T_"c"))^(1 slash 3)$です。

  #strong[(2)]　$T > T_"c"$では$m$は$h$に比例しますが、$T_"c"$では$h^(1 slash 3)$に比例し、$h -> 0$で傾き$dif m slash upright(d) h$が発散します。
]
]
