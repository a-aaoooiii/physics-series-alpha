#import "/template/physics.typ": *

#ans-chapter([第9節　臨界指数])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [ランダウ理論の臨界指数を導き、指数の関係を確かめられること。], back: [第7節ステップ3・5の秩序変数と磁化率])[
  #strong[(1)]　$a = a_0 T_"c" t$です。$t < 0$では、$f' = 2 a m + 4 b m^3 = 0$の0でない解から
  $ m_0 = sqrt(-a / (2 b)) = sqrt((a_0 T_"c") / (2 b)) (-t)^(1 slash 2) $
  で、$beta = 1 slash 2$です。磁化率は第7節のステップ5と同じく、$t > 0$で$1 slash (2 a)$、$t < 0$で$1 slash (-4 a)$です。どちらも$abs(t)^(-1)$に比例するので$gamma = 1$で、同じ$abs(t)$では高温側が低温側の2~倍です。

  #strong[(2)]　$t = 0$では$a = 0$なので、$4 b m^3 = h$から$m = (h slash (4 b))^(1 slash 3)$で、$delta = 3$です。

  #strong[(3)]　$alpha + 2 beta + gamma = 0 + 1 + 1 = 2$、$beta (delta - 1) = (1 slash 2) times 2 = 1 = gamma$で、どちらも成り立ちます。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [2~次元イジング模型の$T_"c"$の厳密な値を平均場近似と比べ、$beta = 1 slash 8$の立ち上がりを数で確かめられること。])[
  #strong[(1)]　$sinh x = (ee^x - ee^(-x)) slash 2 = 1$は、$ee^x$について$ee^(2 x) - 2 ee^x - 1 = 0$なので、$ee^x = 1 + sqrt(2)$（正のほう）です。$x = 2 K_"c"$なので$K_"c" = ln (1 + sqrt(2)) slash 2 approx 0.4407$、$k_"B" T_"c" slash J = 1 slash K_"c" approx 2.269$で、平均場近似の4との比は約0.57です。

  #strong[(2)]　$cosh^2 x - sinh^2 x = 1$から$cosh 2 K_"c" = sqrt(1 + 1) = sqrt(2)$です。

  #strong[(3)]　$m_0 approx (5.0 times 0.001)^(1 slash 8) = 0.005^(1 slash 8) approx 0.52$で、$T_"c"$の0.1%下でも半分ほどあります。平均場近似の$sqrt(3 times 0.001) approx 0.055$の約9~倍で、1%下の約4~倍（#study-ref("read-9")[解説例「$T_"c"$の1%下の自発磁化」]）より差が開きます。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [測定の値から両対数の傾きで臨界指数を求め、平均場近似と比べられること。])[
  #strong[(1)]　ステップ2の式で、$beta = ln (1.61 slash 0.71) slash ln 10 = ln 2.27 slash ln 10 approx 0.82 slash 2.30 approx 0.36$です。

  #strong[(2)]　$-t$が$1 slash 10$になると、値は$10^(-0.36) approx 0.44$~倍になるので、$0.71 times 0.44 approx 0.31$です（状態方程式の値も0.31）。

  #strong[(3)]　$beta = 1 slash 2$なら$10^(1 slash 2) approx 3.2$~倍になるはずですが、実際は$1.61 slash 0.71 approx 2.3$~倍で、図9.2の点は傾き$1 slash 2$の破線よりゆるやかです。平均場近似の値は、アルゴンでは成り立ちません。
]
]
