#import "/template/physics.typ": *

#ans-chapter([第7節　近日点移動])

#answer("s7.1", [7.1], aim: [有効ポテンシャルから円軌道の半径・角運動量・エネルギーを求め、いちばん内側の安定な円軌道の意味を数で確かめられること。], back: [#box[第6節]ステップ6の保存量、#study-ref("qs6.3")[確認問題6.3]の動径速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ2の式で$L^2 = 16 M^2$とすると、$r = (16 plus.minus sqrt(256 - 192)) M slash 2 = (16 plus.minus 8) M slash 2$で、$r = 12 M$と$4 M$です。$V$の値は
  $ V(4 M) = -1 / 4 + 16 / (2 times 16) - 16 / 64 = 0, quad V(12 M) = -1 / 12 + 16 / 288 - 16 / 1728 = -1 / 27 approx -0.037 $
  で、図7.1のA（高さ0）とBの高さに一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ2の$M r^2 - L^2 r + 3 M L^2 = 0$を$L^2$について解くと、$L^2 (r - 3 M) = M r^2$から
  $ L^2 = (M r^2) / (r - 3 M) $
  です。左辺は正で、$M r^2$も正なので、$r - 3 M > 0$でなければなりません。円軌道は、安定でも不安定でも$r > 3 M$にあります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　円軌道では$dot(r) = 0$なので、$E^2 = (1 - 2 M slash r)(1 + L^2 slash r^2)$です。（2）から
  $ 1 + L^2 / r^2 = 1 + M / (r - 3 M) = (r - 2 M) / (r - 3 M) = (1 - 2 M slash r) / (1 - 3 M slash r) $
  なので、$E^2 = (1 - 2 M slash r)^2 slash (1 - 3 M slash r)$です。$r = 6 M$では
  $ E^2 = (2 slash 3)^2 / (1 slash 2) = 8 / 9, quad E = (2 sqrt(2)) / 3 approx 0.943 $
  です。遠くで止まっていた物体は$E = 1$なので、円軌道に移るまでに$1 - 0.943 = 0.057$、つまり静止エネルギーの約5.7%を外へ出します。
  ]
]

#answer("s7.2", [7.2], aim: [軌道の方程式を導き、円に近い軌道の小さなずれの方程式から、近日点の進み方と、$r = 6 M$の円軌道が安定と不安定の境目であることを導けること。], back: [#study-ref("qin1")[入口テスト1]の平方根の展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(phi)=L u^2$なので$dot(r)=-L u'$です。有効ポテンシャルに$r=1 slash u$を代入し、エネルギーの式を$phi$で微分すると
  $ u' (L^2 u''-M+L^2 u-3 M L^2 u^2)=0 $
  です。$u' != 0$の区間で$L^2 u'$で割り、折り返し点には連続性を使います。すると$u''+u=M slash L^2+3 M u^2$です。円軌道は$V'=0$より$u_0=M slash L^2+3 M u_0^2$を満たします。$u=u_0+xi$を代入し、$xi^2$を無視すると
  $ xi'' + u_0 + xi = M / L^2 + 3 M (u_0^2 + 2 u_0 xi) $
  です。円軌道の式を引くと$xi'' + xi = 6 M u_0 xi$、つまり$xi'' + (1 - 6 M u_0) xi = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$xi$は$cos(sqrt(1 - 6 M u_0) thin phi)$のように振動し、$xi$がいちばん大きい近日点は、$phi$が$2 pi slash sqrt(1 - 6 M slash r_0)$ふえるごとに来ます。1~周より余分に回る角は
  $ 2 pi (1 / sqrt(1 - 6 M slash r_0) - 1) approx 2 pi times (3 M) / r_0 = (6 pi M) / r_0 $
  です（$(1 - x)^(-1 slash 2) approx 1 + x slash 2$）。これは定理で$e -> 0$、$a = r_0$としたものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$1 - 6 M u_0 = 0$なので$xi'' = 0$で、$xi = xi_0 + xi_1 phi$です。ずれはもとに戻らず、$phi$とともにふえていきます（$r_0 < 6 M$では$1 - 6 M u_0 < 0$で、ずれは指数関数的にふえます）。$r = 6 M$が、安定な円軌道と不安定な円軌道の境目で、#study-ref("read-7")[解説例「いちばん内側の安定な円軌道」]と同じ結論です。
  ]
]

#answer("s7.3", [7.3], aim: [近日点移動の式を惑星にあてはめ、軌道の大きさと離心率への依存を数で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　金星は1~周で$6 pi times 1.48 times 10^3 slash (1.08 times 10^11) approx 2.58 times 10^(-7)$~rad（$e^2$は無視できます）、100~年に$36525 slash 225 approx 162$~周するので
  $ 162 times 2.58 times 10^(-7) "rad" approx 4.19 times 10^(-5) "rad" approx 8.6 med "秒角" $
  です。地球は1~周で$6 pi times 1.48 times 10^3 slash (1.50 times 10^11) approx 1.86 times 10^(-7)$~rad、100~年に約100~周するので、約3.8~秒角です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　離心率が小さければ、1~周あたりの角はほぼ$6 pi M slash a$で、$a^(-1)$に比例します。100~年間の周回数は周期の逆数に比例するので$a^(-3 slash 2)$に比例します。両者の積は$a^(-5 slash 2)$に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　円には特定の近日点がないので、楕円のまま$e$を0に近づけます。#study-ref("read-8")[解説例「水星の近日点移動」]の$2.09 times 10^(-4)$~radに$1-0.206^2$をかけると、極限は約$2.00 times 10^(-4)$~rad、つまり約41.2~秒角です。$1 slash (1-0.206^2) approx 1.044$なので、実際の離心率では約4.4%増えます。
  ]
]
