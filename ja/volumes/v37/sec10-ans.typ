#import "/template/physics.typ": *

#ans-chapter([第10節　ゆらぎと普遍性])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [相関関数の和から磁化率を求め、転送行列で求めた磁化と一致することを確かめられること。], back: [第4節ステップ5の鎖の相関、#study-ref("qs4.2")[確認問題4.2]])[
  #strong[(1)]　$x = tanh K$（$0 < x < 1$）とおくと、等比級数の和から
  $ sum_(r = -infinity)^infinity x^abs(r) = 1 + 2 (x + x^2 + dots) = 1 + (2 x) / (1 - x) = (1 + x) / (1 - x) $
  です。$x = sinh K slash cosh K$を入れると
  $ (1 + x) / (1 - x) = (cosh K + sinh K) / (cosh K - sinh K) = ee^K / ee^(-K) = ee^(2 K) $
  なので、$chi = beta ee^(2 K)$です。

  #strong[(2)]　$abs(beta h) << ee^(-2 K)$のとき、$sinh beta h approx beta h$で、根号の中の$sinh^2 beta h$は$ee^(-4 K)$にくらべて無視できるので
  $ m approx (beta h) / sqrt(ee^(-4 K)) = beta h ee^(2 K) $
  です。$chi = partial m slash partial h = beta ee^(2 K)$で、(1)と一致します。

  #strong[(3)]　$chi = beta ee^(2 K) = 2 beta (ee^(2 K) slash 2) approx 2 beta xi$です。低温の鎖では$chi slash beta$が相関長にほぼ比例します。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [$ee^(-r slash xi) slash r$の形の相関関数が、平均場近似の式を満たすことを確かめ、相関長の大きさを見積もれ、液体がにごるわけを説明できること。], back: [#study-ref("qin5")[入口テスト5]の球対称なラプラシアン])[
  #strong[(1)]　$phi = ee^(-r slash xi) slash r$とおくと、$phi' = -ee^(-r slash xi) (1 slash (xi r) + 1 slash r^2)$なので、$r^2 phi' = -ee^(-r slash xi) (r slash xi + 1)$です。これを$r$で微分すると
  $ (r^2 phi')' = (ee^(-r slash xi)) / xi (r / xi + 1) - (ee^(-r slash xi)) / xi = (r ee^(-r slash xi)) / xi^2 $
  で、$r^2$で割ると$nabla^2 phi = ee^(-r slash xi) slash (xi^2 r) = phi slash xi^2$です。

  #strong[(2)]　$phi = 1 slash r$では$r^2 phi' = -1$で一定なので、$r > 0$で$nabla^2 phi = 0$です。(1)で$xi -> infinity$とした形とも合います。

  #strong[(3)]　$xi = ell slash sqrt(z t)$を$t$について解くと
  $ t = ell^2 / (z xi^2) = (0.30)^2 / (6 times 500^2) approx 6.0 times 10^(-8) $
  です。$T_"c" = 300$~Kなら、$T_"c"$の上$2 times 10^(-5)$~Kほどです。平均場近似の$nu = 1 slash 2$では、相関長はなかなかのびません。

  #strong[(4)]　液体と気体では密度が秩序変数で、磁化率が相関関数の和だったのと同じく、縮みやすさ（圧縮率）は密度のゆらぎの連動の和で決まります。臨界点では圧縮率が発散するので、密度のゆらぎが大きく、遠くまで連動します。密度のむらが大きいほど光は強く散らばるので、液体が白くにごって見えます。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [ゆらぎと平均の比を臨界指数で書き、平均場近似が正しくなる次元と、実際の指数の関係を確かめ、普遍性を説明できること。], back: [第9節ステップ6のスケーリング関係])[
  #strong[(1)]　$R prop abs(t)^(-gamma) abs(t)^(d nu) slash abs(t)^(2 beta) = abs(t)^(d nu - gamma - 2 beta)$です。$gamma + 2 beta = 2 - alpha$なので、$R prop abs(t)^(d nu - 2 + alpha)$です。

  #strong[(2)]　指数は$d slash 2 - 2$で、$d = 3$では$-1 slash 2$（$R$は大きくなる）、$d = 4$では0、$d = 5$では$1 slash 2$（$R -> 0$）です。

  #strong[(3)]　2~次元は$2 times 1 - 2 + 0 = 0$、3~次元は$3 times 0.630 - 2 + 0.110 = 0.000$です。どちらも0で、$T_"c"$に近づいても、ゆらぎと平均の比は一定のままです。ここで比べた系では、ゆらぎの2乗平均と平均の2乗が同じべきで変わります（$d nu = 2 - alpha$）。

  #strong[(4)]　$T_"c"$の近くで相関長が格子の間隔よりずっと長くなると、格子の形（隣が4~つか6~つか）や$J$の大きさは、ならされて見えなくなります。残るのは、空間の次元（2）、秩序変数の成分の数（1）、相互作用が近くにしか届かないことで、2~つの格子でどれも同じです。そのため同じ普遍性のクラスに入り、$beta = 1 slash 8$も同じです。$T_"c"$は$J$と格子の形で決まるので、格子ごとにちがいます。
]
]
