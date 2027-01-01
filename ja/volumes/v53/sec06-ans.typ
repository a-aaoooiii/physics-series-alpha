#import "/template/physics.typ": *

#ans-chapter([第6節　結晶中の電子の運動])

#answer("s6.1", [6.1], aim: [ブロッホ関数の運動量の平均を周期関数で書きかえる計算を確かめ、1~次元と3~次元の帯の傾きから電子の速度の大きさと向きを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$psi_(bold(k)) = ee^(ii bold(k) dot bold(r)) u_(bold(k))$なので、#h(1.2pt)$-ii nabla psi_(bold(k)) = ee^(ii bold(k) dot bold(r)) (bold(k) u_(bold(k)) - ii nabla u_(bold(k)))$です。両辺に$ee^(-ii bold(k) dot bold(r))$をかけると、$ee^(-ii bold(k) dot bold(r)) (-ii nabla) psi_(bold(k)) = (-ii nabla + bold(k)) u_(bold(k))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$v = (W a slash (2 ℏ)) sin k a$の大きさは$k = plus.minus pi slash (2 a) approx plus.minus 3.9 space "nm"^(-1)$で最大で
  $ (W a) / (2 ℏ) = (1.0 times 1.602 times 10^(-19) times 0.40 times 10^(-9)) / (2 times 1.055 times 10^(-34)) "m/s" med approx 3.0 times 10^5 "m/s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(v) = (1 slash ℏ) nabla_(bold(k)) E = (W a slash (6 ℏ))(sin k_x a, sin k_y a, sin k_z a)$で、$bold(k) = (pi slash (2 a))(1, 1, 0)$では$(W a slash (6 ℏ))(1, 1, 0)$です。向きは$(1, 1, 0) slash sqrt(2)$、大きさは$sqrt(2) W a slash (6 ℏ)$です。#h(1.2pt)$nabla_(bold(k)) E$は$E$がいちばん速く増える向きで、$E$が一定の面にそっては$E$が変わらないので、その面に垂直です。速度はこれに比例するので、エネルギーの等しい面に垂直です。
  ]
]

#answer("s6.2", [6.2], aim: [一定の力の中の電子の位置の変化を導き、ブロッホ振動の周期と幅を見積もって、ふつうの結晶で見えない理由を数で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　初期位置と初期波数を0とします。波数は時間に比例して変わります。
  $ ℏ k=F t, quad k a=frac(F a t,ℏ) $
  この位相を群速度の式に入れ、
  $v(t) = (W a slash (2 ℏ)) sin(F a t slash ℏ)$を積分すると
  $ x(t) = (W a) / (2 ℏ) ℏ / (F a) (1 - cos (F a t) / ℏ) = W / (2 F) (1 - cos (F a t) / ℏ) $
  です。電子が$x$だけ進むと、力は$F x$の仕事をします。そのエネルギーは帯のエネルギー$E(k)$にしか入らず、帯の中で変われるのは幅$W$までなので、進める距離は$W slash F$までです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　周期は
  $ T_"B" = (2 pi ℏ) / (e E a) = (6.63 times 10^(-34)) / (1.602 times 10^(-19) times 1.0 times 10^6 times 10 times 10^(-9)) "s" med approx 4.1 times 10^(-13) "s" $
  で、振動数は$1 slash T_"B" approx 2.4 times 10^12$~Hzです。行き来する幅は
  $ W / (e E) = (0.020 "eV") / (e times 1.0 times 10^6 "V/m") = 2.0 times 10^(-8) "m" $
  で、20~nm（超格子の周期の2~つ分）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$3.8 times 10^5 slash (2.1 times 10^10) approx 1.8 times 10^(-5)$で、ゾーンの幅の約5万5000分の1です。
  ]
]

#answer("s6.3", [6.3], aim: [結晶運動量が運動量とちがうことを定在波で確かめ、衝突で逆格子ベクトルだけゆるく保存されることと、1~次元のエネルギーの議論から力の式を導けること。], back: [#box[第3節]ステップ5の定在波と#box[第52巻]#sym.wj;#box[第6節]の図6.2の波数の折り返し])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$psi$は実数の関数なので、$chevron.l hat(p) chevron.r = -ii ℏ integral psi psi' dif x$は純虚数になるはずですが、運動量の平均は実数でなければなりません。したがって0です。実際、#h(1.2pt)$integral cos(pi x slash a) sin(pi x slash a) dif x$は周期ごとに0です。一方、$ℏ k = ℏ pi slash a$は0ではありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　保存から$k' = 0.8 pi slash a + 0.6 pi slash a = 1.4 pi slash a$ですが、これはゾーンの外なので、逆格子ベクトル$2 pi slash a$を引いて$k' = -0.6 pi slash a$です。波数の符号は反転します。速度の向きを決めるには、移った先での帯の傾きが必要です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　帯のエネルギーの変わる割合は$upright(d) E slash upright(d) t = (upright(d) E slash upright(d) k)(upright(d) k slash upright(d) t) = ℏ v (upright(d) k slash upright(d) t)$です。これが力の仕事率$F v$と等しいので、$v != 0$なら$ℏ upright(d) k slash upright(d) t = F$です。
  ]
]
