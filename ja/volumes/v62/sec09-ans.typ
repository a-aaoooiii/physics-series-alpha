#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第9節　量子フーリエ変換])

#answer("s9.1", [9.1], aim: [量子ビット2~個の量子フーリエ変換を行列で計算し、列の正規直交性と、積の形が行列と一致することを確かめられること。], back: [#box[第9節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$F ket(x)$は行列の$x$#sym.wj;列目なので
  $ F ket(0) = 1 / 2 (ket(0) + ket(1) + ket(2) + ket(3)), quad F ket(2) = 1 / 2 (ket(0) - ket(1) + ket(2) - ket(3)) $
  です。$F ket(2)$の成分は$ii^(2 y) slash 2 = (-1)^y slash 2$なので、番号が1~つ進むごとに、位相は$180 degree$ずつ回ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = 1$の列は$(1, ii, -1, -ii) slash 2$、$x = 3$の列は$(1, -ii, -1, ii) slash 2$です。内積は、1つ目の列の成分の共役をとって
  $ 1 / 4 (1 dot 1 + (-ii)(-ii) + (-1)(-1) + ii dot ii) = 1 / 4 (1 - 1 + 1 - 1) = 0 $
  で、直交しています。大きさの2#sym.wj;乗は、どちらも$(1 + 1 + 1 + 1) slash 4 = 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x_1 = x_2 = 1$なので、$0.x_2 = 1 slash 2$、$0.x_1 x_2 = 3 slash 4$で、$ee^(2 pi ii slash 2) = -1$、$ee^(2 pi ii dot 3 slash 4) = -ii$です。
  $ F ket(11) = 1 / 2 (ket(0) - ket(1))(ket(0) - ii ket(1)) = 1 / 2 (ket(00) - ii ket(01) - ket(10) + ii ket(11)) $
  成分は$(1, -ii, -1, ii) slash 2$で、$x = 3$の列と一致します。
  ]
]

#answer("s9.2", [9.2], aim: [小さな量子フーリエ変換の回路を状態でたどり、制御つきの位相のゲートの性質とゲートの数を確かめられること。], back: [#box[第9節]ステップ3〜5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x_1 = 1$、$x_2 = 0$です。1#sym.wj;番目に$H$をかけると$(ket(0) - ket(1)) slash sqrt(2)$です。制御の$x_2$が0なので、$R_2$は何もしません。2#sym.wj;番目に$H$をかけると$(ket(0) + ket(1)) slash sqrt(2)$です。SWAPで並びを逆にすると
  $ F ket(10) = 1 / 2 (ket(0) + ket(1))(ket(0) - ket(1)) = 1 / 2 (ket(00) - ket(01) + ket(10) - ket(11)) $
  で、成分は$(1, -1, 1, -1) slash 2$です。$x = 2$の列（$ii^(2 y) slash 2$）と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　制御が0なら何もせず、制御が1なら標的に$R_k$をかけます。$R_k ket(0) = ket(0)$なので、位相がつくのは$ket(11)$だけで、行列は次のとおりです。
  $ mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, ee^(2 pi ii slash 2^k)) $
  制御と標的を入れ替えても、位相がつくのはやはり両方が1の$ket(11)$だけなので、同じ行列です。図では、どちらを制御に描いてもかまいません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$n (n + 1) slash 2$なので、$n = 10$で55~個、$n = 20$で210~個です。$N log_2 N$は、$n = 10$で$1024 times 10 = 10240$、$n = 20$で$2^20 times 20 approx 2.1 times 10^7$です。ゲートの数は$n^2$の程度でしかふえませんが、$N log_2 N$は$N = 2^n$とともに急にふえます。
  ]
]

#answer("s9.3", [9.3], aim: [周期をもつ重ね合わせのフーリエ変換を等比級数で計算し、周期から最大公約数で約数を求める手順と、うまくいかない場合を確かめられること。], back: [#box[第9節]ステップ6〜9])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　どちらも$N = 8$、$r = 2$、$m = 4$です。$x_0 = 0$では、$tilde(u)_y = (1 slash sqrt(32)) sum_(j = 0)^3 q^j$、$q = ee^(pi ii y slash 2)$です。$y = 0, 4$では$q = 1$で$tilde(u)_y = 4 slash sqrt(32) = 1 slash sqrt(2)$、ほかの$y$では$q^4 = 1$、$q != 1$で0なので、$(ket(0) + ket(4)) slash sqrt(2)$です。$x_0 = 1$では、さらに$ee^(2 pi ii y slash 8)$がかかり、$y = 4$で$ee^(pi ii) = -1$になるので、$(ket(0) - ket(4)) slash sqrt(2)$です。どちらも、$y = 0$と$y = 4$が$1 slash 2$ずつの確率で出ます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$2^x mod 21$は、$x = 0, 1, dots, 6$で$1, 2, 4, 8, 16, 11, 1$なので（$2^6 = 64 = 3 times 21 + 1$）、$r = 6$です。$a^(r slash 2) = 2^3 = 8$で、$8 + 1 = 9$は21で割り切れません。
  $ gcd(8 - 1, 21) = 7, quad gcd(8 + 1, 21) = 3 $
  なので、$21 = 3 times 7$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$14^2 = 196 = 13 times 15 + 1$なので、$r = 2$です。$a^(r slash 2) = 14$で、$14 + 1 = 15$が$M$で割り切れてしまいます。実際、$gcd(13, 15) = 1$、$gcd(15, 15) = 15$で、1と$M$しか得られません。このときは、$a$を選び直します。
  ]
]
