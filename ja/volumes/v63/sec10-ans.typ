#import "/template/physics.typ": *

#ans-chapter([第10節　モンテカルロ積分])

#answer("s10.1", [10.1], aim: [少ない点で実際に見積もり、独立な値の平均の分散から標準偏差$sigma_f slash sqrt(N)$を導いて、点の数で精度がどう変わるかを確かめられること。], back: [#box[第10節]ステップ1・2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2#sym.wj;乗は0.0144、0.2809、0.7569、0.1296、0.5041で、和は1.6859です。区間の幅は1なので、$hat(I) = 1.6859 slash 5 approx 0.337$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chevron.l f^2 chevron.r = integral_0^1 x^4 dif x = 1 slash 5$、$chevron.l f chevron.r = 1 slash 3$なので、$sigma_f^2 = 1 slash 5 - 1 slash 9 = 4 slash 45 approx 0.0889$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　区間の幅は1なので$hat(I) = (f(x_1) + dots.c + f(x_N)) slash N$です。たがいに独立な確率変数の和の分散は、分散の和（#box[第34巻第3節]）なので、和の分散は$N sigma_f^2$で、$N$で割った$hat(I)$の分散は$N sigma_f^2 slash N^2 = sigma_f^2 slash N$、標準偏差は$sigma_f slash sqrt(N)$です。$N$が大きいと、中心極限定理から、$hat(I)$はこの標準偏差のガウス分布に近づきます。$N = 10^4$では$sqrt(0.0889 slash 10^4) approx 0.0030$です。5#sym.wj;点では$sqrt(0.0889 slash 5) approx 0.13$で、（1）の誤差0.004は、たまたま標準偏差よりずっと小さかったことになります。5#sym.wj;点の見積もりは、ふつうは0.13ほどずれます。
  ]
]

#set text(size:12pt)
#set par(leading:1.65em)
#answer("s10.2", [10.2], aim: [次元の高い積分で、点が当たりにくいとモンテカルロ法の点の数がふえることと、それでも格子より少なくてすむことを見積もれること。], back: [#box[第10節]ステップ3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　立方体の体積は$2^10 = 1024$なので、$p = 2.55 slash 1024 approx 2.49 times 10^(-3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sqrt((1 - p) slash (p N)) = 0.01$から
  $ N = (1 - p) / (p times 10^(-4)) = 0.9975 / (2.49 times 10^(-7)) approx 4.0 times 10^6 $
  です。球の中に入るのは約400点に1点です。400万点を選んでも、体積の見積もりに使える球内の点は約1万点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$10^10$~点です。しかも、格子の点（各方向に$plus.minus 0.1$、#h(1.2pt)$plus.minus 0.3$、…、#h(1.2pt)$plus.minus 0.9$）のうち球に入る点を数えると、体積の見積もりは約2.80で、10%もずれます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s10.3", [10.3], aim: [累積分布の逆関数で密度にしたがう点を作り、重みの平均で積分を見積もって、分散の比から要る点の数を求められること。], back: [#box[第10節]ステップ4・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　累積分布は
  $ F(x) = integral_0^x 2 / 3 (1 + t) dif t = 2 / 3 (x + x^2 / 2) $
  です。$F(x) = u$を書きなおすと$x^2 + 2 x - 3 u = 0$で、$0 <= x <= 1$の解は$x = -1 + sqrt(1 + 3 u)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$u = 0.2$、$0.5$、$0.8$から
  $ x approx 0.2649, 0.5811, 0.8439, quad w approx 1.5455, 1.6963, 1.8917 $
  で、平均は約1.7112です。$ee - 1 approx 1.7183$との差は$-0.007$で、3#sym.wj;点でもかなり近い値です。$w$の値がそろっているのは、$p$が$ee^x$に近い形だからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　標準偏差は$sigma slash sqrt(N)$なので、同じにするには、点の数を分散の比だけ少なくできます。分散は約9#sym.wj;分の1なので、$900 slash 9 = 100$~点です。ただし、$f$が大きいのに$p$がとても小さい場所があると、そこで$w = f slash p$がとても大きくなり、分散がかえってふえることがあります。$p$は、$f$の大きい場所で小さくなりすぎないように選びます。
  ]
]
