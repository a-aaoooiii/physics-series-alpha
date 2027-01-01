#import "/template/physics.typ": *

#ans-chapter([第8節　3~次元の調和振動子])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [直交座標と球座標の2~通りで、同じエネルギーの状態の数を数え、一致することを確かめられること。], back: [第8節ステップ2・5の状態数と量子数])[
  #strong[(1)]　$n_x + n_y + n_z = 3$の組は、$(3, 0, 0)$の並べかえが3~個、$(2, 1, 0)$の並べかえが6~個、$(1, 1, 1)$が1~個で、合わせて10~個です。

  #strong[(2)]　$N = 3 = 2 n_r + l$なので、$l = 3$（$n_r = 0$）と$l = 1$（$n_r = 1$）です。$2 l + 1$の和は$7 + 3 = 10$で、(1)と一致します。

  #strong[(3)]　直交座標では$(N + 1)(N + 2) slash 2 = 5 times 6 slash 2 = 15$~個です。球座標では$l = 4, 2, 0$で、$9 + 5 + 1 = 15$~個です。
]
]

#answer("s8.2", [8.2], aim: [級数を方程式に入れて漸化式を導き、具体的な状態を作って、期待値からポテンシャルエネルギーとエネルギーの関係を確かめられること。], back: [第8節ステップ3〜6の動径方程式])[
  #strong[(1)]　$g = sum b_k rho^k$から
  $ g'' = sum b_k k (k - 1) rho^(k - 2), quad (2 (l + 1)) / rho g' = sum 2 (l + 1) k b_k rho^(k - 2), quad -2 rho g' = -sum 2 k b_k rho^k $
  です。初めの2~つで$k$を$k + 2$にずらすと、$rho^k$の係数は
  $ (k + 2)(k + 1) b_(k + 2) + 2 (l + 1)(k + 2) b_(k + 2) - 2 k b_k + (epsilon - 2 l - 3) b_k = 0 $
  で、$(k + 2)(k + 1 + 2 l + 2) = (k + 2)(k + 2 l + 3)$で割ると、ステップ4の漸化式です。$rho^(-1)$の項は、$k = 1$の$g''$の項が$1 times 0 = 0$なので、$2 (l + 1) b_1 rho^(-1)$だけです。これが0なので$b_1 = 0$です。

  #strong[(2)]　$N = 3$、$l = 1$は$n_r = 1$で、$epsilon = 2 N + 3 = 9$です。漸化式で$k = 0$とおくと
  $ b_2 = (0 + 2 + 3 - 9) / (2 times 5) b_0 = -2 / 5 b_0 $
  で、$k = 2$では分子が$4 + 2 + 3 - 9 = 0$なので、$g = 1 - 2 rho^2 slash 5$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N = 0$では$u = rho ee^(-rho^2 slash 2)$です。$integral_0^infinity rho^2 ee^(-rho^2) dif rho = sqrt(pi) slash 4$、$integral_0^infinity rho^4 ee^(-rho^2) dif rho = 3 sqrt(pi) slash 8$（ガウス積分）なので
  $ chevron.l r^2 chevron.r = ell^2 (3 sqrt(pi) slash 8) / (sqrt(pi) slash 4) = 3 / 2 ell^2 $
  です。$chevron.l V chevron.r = m omega^2 chevron.l r^2 chevron.r slash 2 = (3 slash 4) m omega^2 ell^2 = (3 slash 4) ℏ omega$で、エネルギー$3 ℏ omega slash 2$の半分です。
  ]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [直交座標の状態の重ね合わせが、球座標の$l$の決まった状態になることを、具体的な関数で確かめられること。], back: [第4節ステップ8、#study-ref("read-8")[解説例「$N = 1$の3~つの状態」]])[
  #strong[(1)]　$ell = 1$では$phi_2 (x) prop (2 x^2 - 1) ee^(-x^2 slash 2)$です。3~つの状態は、規格化の定数が同じなので、そのまま足して
  $ ((2 x^2 - 1) + (2 y^2 - 1) + (2 z^2 - 1)) ee^(-r^2 slash 2) = (2 r^2 - 3) ee^(-r^2 slash 2) $
  です。

  #strong[(2)]　ステップ6の状態は$R = u slash r prop (1 - 2 r^2 slash 3) ee^(-r^2 slash 2)$で、$-3$をかけると$(2 r^2 - 3) ee^(-r^2 slash 2)$になります。$r$だけの関数なので$l = 0$で、(1)と一致します。

  #strong[(3)]　方位角を使って積を展開すると、$x y = (r^2 sin^2 theta slash (4 ii))(ee^(2 ii phi) - ee^(-2 ii phi))$は$l = 2$、$m = plus.minus 2$の重ね合わせです。したがって$x y ee^(-r^2 slash 2)$は$l = 2$の状態です。
]
]
