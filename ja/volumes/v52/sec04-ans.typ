#import "/template/physics.typ": *

#ans-chapter([第4節　ブリルアンゾーン])

#answer("s4.1", [4.1], aim: [格子点の上の波で、逆格子ベクトルだけずれた波数が同じ波を表すことを使い、波数をゾーンにしまい、許される波数を数えられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~つの波のずれの比は
  $ ee^(ii (1.8 pi slash a) n a) / ee^(ii (-0.2 pi slash a) n a) = ee^(ii 2 pi n) = 1 $
  なので、すべての$n$で同じです（波数の差$2 pi slash a$は逆格子ベクトル）。$3.6 pi slash a$からは$2 pi slash a$の2~倍を引いて、$3.6 pi slash a - 4 pi slash a = -0.4 pi slash a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　輪につながる条件$ee^(ii k dot 6 a) = 1$から$k = 2 pi m slash (6 a) = m pi slash (3 a)$（$m$は整数）です。#h(1.2pt)$-pi slash a < k <= pi slash a$に入るのは$m = -2, -1, 0, 1, 2, 3$で
  $ k = -(2 pi) / (3 a), quad -pi / (3 a), quad 0, quad pi / (3 a), quad (2 pi) / (3 a), quad pi / a $
  の6~つです。原子の数と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = pi slash a$では$ee^(ii pi n) = (-1)^n$なので、ずれは$+1, -1, +1, dots$と1~つおきに逆向きです。$k = -pi slash a$では$ee^(-ii pi n) = (-1)^n$で、同じです。2~つの波数の差$2 pi slash a$が逆格子ベクトルだからです。
  ]
]

#answer("s4.2", [4.2], aim: [正方格子のブラッグ面からゾーンを作り、高いゾーンの断片を戻して面積を比べ、ブラッグ反射の条件を満たす逆格子ベクトルを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　逆格子点は$bold(G) = (2 pi slash a)(h, l)$（$h$、$l$は整数）です。いちばん近い4~つ$(plus.minus 2 pi slash a, 0)$、$(0, plus.minus 2 pi slash a)$のブラッグ面$bold(k) dot bold(G) = G^2 slash 2$は$k_x = plus.minus pi slash a$、$k_y = plus.minus pi slash a$で、正方形を作ります。2#sym.wj;番目に近い$(2 pi slash a)(plus.minus 1, plus.minus 1)$のブラッグ面は、たとえば$(2 pi slash a)(k_x + k_y) = (1 slash 2)(2 pi slash a)^2 dot 2$から$k_x + k_y = 2 pi slash a$で、正方形とは角$(pi slash a, pi slash a)$で接するだけです。もっと遠い逆格子点のブラッグ面は原点からさらに遠く、正方形を切りません。面積は
  $ ((2 pi) / a)^2 = (2 pi)^2 / a^2 = (2 pi)^2 / V_"c" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　右の三角形は、頂点が$(pi slash a, pi slash a)$、$(2 pi slash a, 0)$、$(pi slash a, -pi slash a)$です。$bold(G) = (-2 pi slash a, 0)$だけずらすと、頂点は$(-pi slash a, pi slash a)$、$(0, 0)$、$(-pi slash a, -pi slash a)$になり、第1ゾーンの左の4分の1の三角形と重なります。上・左・下の三角形も、それぞれ$(0, -2 pi slash a)$、$(2 pi slash a, 0)$、$(0, 2 pi slash a)$だけずらすと、下・右・上の4分の1に重なり、4~つで正方形をちょうど埋めます。面積は1~つ$pi^2 slash a^2$で、4~つで$(2 pi slash a)^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(G) = (2 pi slash a)(h, l)$を入れると
  $ 2 bold(k) dot bold(G) + G^2 = ((2 pi) / a)^2 (h + l / 2 + h^2 + l^2) $
  なので、条件は$h^2 + h + l^2 + l slash 2 = 0$、つまり
  $ (h + 1 / 2)^2 + (l + 1 / 4)^2 = 5 / 16 $
  です。整数$h$では$(h + 1 slash 2)^2$は$1 slash 4, 9 slash 4, dots$なので$h = 0$か$-1$で、$(l + 1 slash 4)^2 = 1 slash 16$から$l = 0$です（$l = -1 slash 2$は整数でない）。

  $bold(G) = 0$を除くと、$bold(G) = (-2 pi slash a, 0)$だけです。反射した波の波数は$bold(k) + bold(G) = (pi slash a)(-1, 1 slash 2)$で、$bold(k)$はゾーンの境目$k_x = pi slash a$の上にあります。
  ]
]

#answer("s4.3", [4.3], aim: [ゾーンの形と体積からブラッグ反射の条件を説明できますか。], back: [#box[第3節]ステップ3のブラッグ条件と#study-ref("read-3")[解説例「銅の回折の角」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　逆格子は1辺$2 pi slash a$の単純立方格子です。各成分の絶対値が$pi slash a$以下なら、どの成分も0が最も近い逆格子座標です。1つでも超えれば、その軸の隣の逆格子点のほうが近くなります。したがってゾーンは1辺$2 pi slash a$の立方体です。面の中心、辺の中点、頂点では絶対値が$pi slash a$の成分が順に1つ、2つ、3つで、ほかは0です。距離は順に$pi slash a$、$sqrt(2) pi slash a$、$sqrt(3) pi slash a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　逆格子点$(2 pi slash a)(n_1,n_2,n_3)$では整数の和$n_1+n_2+n_3$が偶数です。最も近い12点は$(2 pi slash a)(plus.minus 1,plus.minus 1,0)$と成分を入れ替えた点です。$(1,1,0)$の方向の垂直二等分面は$k_x+k_y=2 pi slash a$です。符号と軸の組を変えると、問題の3つの不等式を得ます。

  1辺$2 pi slash a$の立方体の外で$k_x>pi slash a$なら、$abs(k_y),abs(k_z)<=2 pi slash a-k_x$です。断面は正方形で、$k_x=2 pi slash a$で点になります。各面に高さ$pi slash a$の角錐が1つずつ付くので、体積は
  $ ((2 pi) / a)^3 + 6 times 1 / 3 ((2 pi) / a)^2 pi / a = 8 pi^3 / a^3 + 8 pi^3 / a^3 = 16 pi^3 / a^3 $
  です。$(2 pi)^3 slash V_"c" = 8 pi^3 slash (a^3 slash 2) = 16 pi^3 slash a^3$と一致します。
  ゾーンはこの立体に含まれ、体積も同じです。したがって遠い逆格子点のブラッグ面がさらに切り取る部分はありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$G != 0$なら$G>=2 sqrt(3) pi slash a$です。$k<sqrt(3) pi slash a$なら
  $ abs(2 bold(k) dot bold(G)) <= 2 k G < G^2 $
  となり、$2 bold(k) dot bold(G)+G^2=0$は成り立ちません。$k<15.1 space "nm"^(-1)$を波長で表すと
  $ lambda=2 pi slash k > 2a slash sqrt(3) approx 0.417 "nm" $
  です。$(1 1 1)$面の間隔は$d=a slash sqrt(3) approx 0.208$~nmで、$lambda>2d$なら反射は起こりません。

  波長500~nmの可視光も$k approx 0.013 space "nm"^(-1)$で、この範囲に入ります。
  ]
]
