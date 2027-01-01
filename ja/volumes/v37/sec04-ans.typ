#import "/template/physics.typ": *

#ans-chapter([第4節　1~次元イジング模型])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [転送行列の固有値を求め、トレースで分配関数を計算して、配置を数えた結果と一致することを確かめられること。], back: [#study-ref("qs3.1")[確認問題3.1]の輪の配置])[
  #strong[(1)]　$h = 0$では
  $ cal(T) = mat(ee^(beta J), ee^(-beta J); ee^(-beta J), ee^(beta J)) $
  で、$(ee^(beta J) - lambda)^2 = ee^(-2 beta J)$から$lambda = ee^(beta J) plus.minus ee^(-beta J)$、つまり$2 cosh beta J$と$2 sinh beta J$です。$beta J = 1$では、$lambda_1 approx 3.086$、$lambda_2 approx 2.350$です。

  #strong[(2)]　(1)の値から、$op("tr") cal(T)^4 = lambda_1^4 + lambda_2^4 approx 90.71 + 30.52 = 121.2$です。確認問題3.1の$2 ee^4 + 12 + 2 ee^(-4) approx 121.2$と一致します。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [固有値の微分から磁化を導き、弱い磁場での応答が隣どうしの相互作用で大きくなることを見積もれること。])[
  #strong[(1)]　$K = beta J$、$x = beta h$、$s = sqrt(ee^(2 K) sinh^2 x + ee^(-2 K))$とおくと、$lambda_1 = ee^K cosh x + s$です。
  $ (partial lambda_1) / (partial x) = ee^K sinh x + (ee^(2 K) sinh x cosh x) / s = (ee^K sinh x) / s (s + ee^K cosh x) = (ee^K sinh x) / s lambda_1 $
  なので
  $ m = (partial ln lambda_1) / (partial x) = (ee^K sinh x) / s = (sinh x) / sqrt(sinh^2 x + ee^(-4 K)) $
  です。

  #strong[(2)]　$abs(x) << ee^(-2 K)$なら$sinh x approx x$で、根号の中の$sinh^2 x$は$ee^(-4 K)$にくらべて無視できるので、$m approx x slash ee^(-2 K) = ee^(2 beta J) beta h$です。互いに影響しないときは$m approx beta h$なので、比は$ee^(2 beta J)$です。$k_"B" T = J slash 2$では$ee^4 approx 55$~倍です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [距離から相関を求め、逆に相関の長さから温度を見積もれること。])[
  #strong[(1)]　格子点0から格子点10までには、隣り合う組が10組あります。各組の向きの積の平均が$tanh 1$なので、
  $ chevron.l sigma_0 sigma_10 chevron.r = (tanh 1)^10 approx 0.762^10 approx 0.066 $
  です。向きが一致する確率を$p$とすると、積の平均は$p-(1-p)$です。したがって$p approx 0.533$で、10間隔離れると両端はほぼ独立です。

  #strong[(2)]　低温では$xi approx ee^(2 beta J) slash 2$なので、$ee^(2 beta J) = 200$、$beta J = (ln 200) slash 2 approx 2.65$です。したがって$k_"B" T approx J slash 2.65 approx 0.38 J$で、温度は約$0.38 J slash k_"B"$です。
]
]
