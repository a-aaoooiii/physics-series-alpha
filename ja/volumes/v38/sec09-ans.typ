#import "/template/physics.typ": *

#ans-chapter([第9節　演算子と期待値])

#answer("s9.1", [9.1], aim: [ガウス型の波束で、位置と運動量の期待値と広がりを、演算子を使って計算できること。], back: [#study-ref("qin3")[入口テスト3]の分散、第9節ステップ2])[
  #strong[(1)]　$|psi|^2 = (2 pi sigma^2)^(-1 slash 2) ee^(-x^2 slash (2 sigma^2))$なので、$integral |psi|^2 dif x = (2 pi sigma^2)^(-1 slash 2) sqrt(2 pi) sigma = 1$です。$x |psi|^2$は奇関数なので$chevron.l x chevron.r = 0$、$chevron.l x^2 chevron.r = (2 pi sigma^2)^(-1 slash 2) sqrt(2 pi) sigma^3 = sigma^2$で、$sigma_x = sigma$です。

  #strong[(2)]　$psi' = (ii k_0 - x slash (2 sigma^2)) psi$なので
  $ chevron.l p chevron.r = -ii ℏ integral psi^* psi' dif x = -ii ℏ lr(chevron.l ii k_0 - x / (2 sigma^2) chevron.r) = -ii ℏ dot ii k_0 = ℏ k_0 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　積の微分をもう1回使うと、$psi'' = ((ii k_0 - x slash (2 sigma^2))^2 - 1 slash (2 sigma^2)) psi$です。$chevron.l x chevron.r = 0$、$chevron.l x^2 chevron.r = sigma^2$を使うと
  $ chevron.l p^2 chevron.r = -ℏ^2 lr(chevron.l -k_0^2 - (ii k_0) / sigma^2 x + x^2 / (4 sigma^4) - 1 / (2 sigma^2) chevron.r) = ℏ^2 (k_0^2 - 1 / (4 sigma^2) + 1 / (2 sigma^2)) = ℏ^2 k_0^2 + ℏ^2 / (4 sigma^2) $
  です。$sigma_p^2 = chevron.l p^2 chevron.r - chevron.l p chevron.r^2 = ℏ^2 slash (4 sigma^2)$なので、$sigma_p = ℏ slash (2 sigma)$、$sigma_x sigma_p = ℏ slash 2$です。
  ]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [2~つの定常状態の重ね合わせで、エネルギー・位置・運動量の期待値を計算し、$chevron.l p chevron.r = m upright(d) chevron.l x chevron.r slash upright(d) t$を確かめられること。], back: [#study-ref("qs8.1")[確認問題8.1]の時間発展])[
  #strong[(1)]　$c_1 = c_2 = 1 slash sqrt(2)$なので、$chevron.l H chevron.r = (E_1 + E_2) slash 2 = (E_1 + 4 E_1) slash 2 = 5 E_1 slash 2$です。

  #strong[(2)]　$|phi_n|^2$は中央について左右対称なので、$integral_0^L phi_n x phi_n dif x = L slash 2$です。$phi_1$、$phi_2$は実数なので
  $ chevron.l x chevron.r = 1 / 2 (L / 2 + L / 2) + 1 / 2 (ee^(ii omega t) + ee^(-ii omega t)) integral_0^L phi_1 x phi_2 dif x = L / 2 - (16 L) / (9 pi^2) cos omega t $
  です。

  #strong[(3)]　$integral_0^L phi_n phi'_n dif x = [phi_n^2 slash 2]_0^L = 0$なので、残るのは交わりの項だけで
  $ chevron.l p chevron.r = -(ii ℏ) / 2 (ee^(-ii omega t) (-8 / (3 L)) + ee^(ii omega t) 8 / (3 L)) = -(ii ℏ) / 2 dot 8 / (3 L) dot 2 ii sin omega t = (8 ℏ) / (3 L) sin omega t $
  です。一方、$omega = 3 E_1 slash ℏ = 3 pi^2 ℏ slash (2 m L^2)$なので
  $ m (dif chevron.l x chevron.r) / (dif t) = m (16 L) / (9 pi^2) omega sin omega t = (16 dot 3) / (9 dot 2) ℏ / L sin omega t = (8 ℏ) / (3 L) sin omega t $
  で、等しくなります。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [運動量の演算子の計算に慣れ、運動量の2乗の期待値が負にならないことと、定常状態の期待値が変わらないことを示せること。])[
  #strong[(1)]　積の微分で$hat(p)(x psi) = -ii ℏ (psi + x psi') = -ii ℏ psi + x (hat(p) psi)$なので、$hat(p)(x psi) - x (hat(p) psi) = -ii ℏ psi$です。

  #strong[(2)]　$hat(p)^2 psi = -ℏ^2 psi''$なので、部分積分をすると（遠くでは$psi = 0$）
  $ chevron.l p^2 chevron.r = -ℏ^2 integral psi^* psi'' dif x = -ℏ^2 [psi^* psi']_(-infinity)^infinity + ℏ^2 integral (psi^*)' psi' dif x = ℏ^2 integral |psi'|^2 dif x $
  です（$(psi^*)' = (psi')^*$）。$|psi'|^2 >= 0$なので$chevron.l p^2 chevron.r$は負にならず、運動エネルギーの期待値$chevron.l p^2 chevron.r slash (2 m)$も負になりません。

  #strong[(3)]　$psi = phi ee^(-ii E t slash ℏ)$では、$hat(A)$は場所だけに作用するので、$ee^(-ii E t slash ℏ)$は定数として外に出ます。
  $ chevron.l A chevron.r = integral phi^* ee^(ii E t slash ℏ) hat(A) (phi ee^(-ii E t slash ℏ)) dif x = integral phi^* hat(A) phi dif x $
  で、時刻によりません。
]
]
