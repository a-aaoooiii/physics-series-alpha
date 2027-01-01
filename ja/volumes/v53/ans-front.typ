#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [周期的な関数のフーリエ係数を求め、逆格子ベクトルとブリルアンゾーンを1~次元と2~次元で言えること。], back: [#box[第10巻]#sym.wj;#box[第2・3節]のフーリエ級数と#box[第52巻]#sym.wj;#box[第2・4節]の逆格子とゾーン])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$cos(2 pi x slash a) = (ee^(2 pi ii x slash a) + ee^(-2 pi ii x slash a)) slash 2$なので
  $ V(x) = -U ee^(2 pi ii x slash a) - U ee^(-2 pi ii x slash a) $
  です。$V_(2 pi slash a) = V_(-2 pi slash a) = -U$で、ほかの$V_G$（$V_0$も）は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　逆格子ベクトルは$G = 2 pi n slash a$（$n$は整数）、ブリルアンゾーンは$-pi slash a < k <= pi slash a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　逆格子は1辺$2 pi slash a$の正方格子で、ブリルアンゾーンは$abs(k_x) <= pi slash a$、#h(1.2pt)$abs(k_y) <= pi slash a$の正方形です。Γ は$(0, 0)$、Xは$(pi slash a, 0)$、Mは$(pi slash a, pi slash a)$です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [自由な粒子のエネルギーをeVで見積もり、縮退した2~つの状態が混ざると$plus.minus abs(V)$だけ分かれることと、水素原子の大きさが質量と誘電率でどう変わるかを言えること。], back: [#box[第38巻]#sym.wj;#box[第3節]の平面波、#box[第43巻]#sym.wj;#box[第3節]の縮退、#box[第41巻]#sym.wj;#box[第6節]の水素原子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E = ℏ^2 k^2 slash (2 m_e)$です。$ℏ^2 slash (2 m_e) = 0.0381$~#box[eV·nm]#super[2]なので
  $ E = 0.0381 space "eV·nm"^2 med times (pi / (0.30 "nm"))^2 approx 4.18 "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　固有値は、$(E_1 - lambda)^2 - abs(V)^2 = 0$から$lambda = E_1 plus.minus abs(V)$です。$V=0$なら行列は単位行列の$E_1$~倍で、どの0でないベクトルも固有ベクトルです。以下では$V != 0$とします。

  $lambda = E_1 + abs(V)$では、1#sym.wj;行めの式$-abs(V) x + V y = 0$から$y = (V^* slash abs(V)) x$です。規格化した固有ベクトルは
  $ lambda = E_1 + abs(V) : quad 1 / sqrt(2) (1, V^* / abs(V)), quad quad lambda = E_1 - abs(V) : quad 1 / sqrt(2) (1, -V^* / abs(V)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　基底状態のエネルギーとボーア半径は
  $ E_1 = -(m_e e^4) / (2 (4 pi epsilon_0)^2 ℏ^2) approx -13.6 "eV", quad a_0 = (4 pi epsilon_0 ℏ^2) / (m_e e^2) approx 0.0529 "nm" $
  です。$E_1$は質量に比例し、$epsilon_0$の2#sym.wj;乗に反比例するので$(m^* slash m_e) slash epsilon_"r"^2$~倍、$a_0$は質量に反比例し$epsilon_0$に比例するので$epsilon_"r" m_e slash m^*$~倍です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [フェルミ分布がボルツマン因子に近づく範囲を確かめ、数密度からフェルミエネルギーを求め、状態密度の積分に使うガンマ関数の値を言えること。], back: [#box[第45巻]#sym.wj;#box[第2〜4節]のフェルミ気体と#box[第10巻]#sym.wj;#box[第7節]のガンマ関数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分母の指数は$(E-mu) slash (k_"B" T)=3$です。フェルミ分布とボルツマン因子を順に計算します。
  $ f=frac(1,ee^3+1) approx 0.0474, quad ee^(-3) approx 0.0498 $
  ボルツマン因子の方が大きくなります。フェルミ分布を基準にした相対誤差は
  $ frac(ee^(-3)-f,f)=ee^(-3)(ee^3+1)-1=ee^(-3) $
  なので約5%です。指数が大きいほど、分母の1を無視したときの誤差は小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　フェルミ波数は
  $ k_"F" = (3 pi^2 n)^(1 slash 3) = (3 pi^2 times 8.5 times 10^28 space "m"^(-3))^(1 slash 3) approx 1.36 times 10^10 space "m"^(-1) $
  で、$13.6 space "nm"^(-1)$です。フェルミエネルギーは
  $ (ℏ^2 k_"F"^2) / (2 m_e) = 0.0381 space "eV·nm"^2 med times (13.6 space "nm"^(-1))^2 approx 7.0 "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ガンマ関数$Gamma(s) = integral_0^infinity x^(s - 1) ee^(-x) dif x$で$s = 3 slash 2$とおいたものです。$Gamma(s + 1) = s Gamma(s)$と$Gamma(1 slash 2) = sqrt(pi)$から、$Gamma(3 slash 2) = sqrt(pi) slash 2 approx 0.886$です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [正と負の電荷の層の電場と静電ポテンシャルの差をポアソン方程式で求め、サイクロトロン角振動数と、拡散の流れとアインシュタインの関係式を言えること。], back: [#box[第17巻]#sym.wj;#box[第9節]のポアソン方程式、#box[第19巻]#sym.wj;#box[第2節]の円運動、#box[第36巻]#sym.wj;#box[第8節]の拡散])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E = -upright(d) phi slash upright(d) x$なので、ポアソン方程式は$upright(d) E slash upright(d) x = rho slash epsilon$です。$x = -a$で$E = 0$から積分すると、#h(1.2pt)$-a < x < 0$で$E = -(rho_0 slash epsilon)(x + a)$、$x = 0$で$E = -rho_0 a slash epsilon$、$0 < x < a$で$E = -(rho_0 slash epsilon)(a - x)$で、$x = a$で0に戻ります。電位の差は$-E$の三角形の面積で
  $ phi(a) - phi(-a) = integral_(-a)^a (-E) dif x = 1 / 2 times (rho_0 a) / epsilon times 2 a = (rho_0 a^2) / epsilon $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega_c = e B slash m_e = 1.602 times 10^(-19) times 1.0 slash (9.109 times 10^(-31))$~#box[rad/s] $approx 1.76 times 10^11$~#box[rad/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　流れの密度は$j = -D thin upright(d) n slash upright(d) x$で、多いほうから少ないほうへ流れます。拡散係数は$D = k_"B" T slash b$（アインシュタインの関係式）です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [分散関係から群速度を求め、ゾーンの境目で0になることと、輪につながった3~つの状態の固有値を求められること。], back: [#box[第11巻]#sym.wj;#box[第9節]の群速度と#box[第9巻]#sym.wj;#box[第1・9節]の固有値と輪の振動])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$0 < k <= pi slash a$では$omega = 2 omega_0 sin(k a slash 2)$なので、$v_"g" = upright(d) omega slash upright(d) k = omega_0 a cos(k a slash 2)$です。$k -> 0$で$omega_0 a$、$k = pi slash a$で0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　行列は、すべての成分が1の行列$J$を使って$-t (J - I)$と書けます。$J$の固有値は$3$（固有ベクトル$(1, 1, 1)$）と$0$（2~つ。成分の和が0のベクトル）なので、固有値は$-t (3 - 1) = -2 t$と、#h(1.2pt)$-t (0 - 1) = t$（2~つ）です。
  ]
]
