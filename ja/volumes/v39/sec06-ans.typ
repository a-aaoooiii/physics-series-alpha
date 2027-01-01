#import "/template/physics.typ": *

#ans-chapter([第6節　デルタ関数ポテンシャル])

#answer("s6.1", [6.1], aim: [方程式の積分から傾きのとびを導き、その向きから束縛状態があるかを判断し、束縛状態の確率と広がりを計算できること。], back: [#study-ref("qin4")[入口テスト4]のデルタ関数、第6節ステップ1〜3])[
  #strong[(1)]　方程式$-(ℏ^2 slash (2 m)) phi'' + lambda delta(x) phi = E phi$を$-epsilon$から$epsilon$まで積分すると
  $ -ℏ^2 / (2 m) (phi'(epsilon) - phi'(-epsilon)) + lambda phi(0) = E integral_(-epsilon)^epsilon phi dif x $
  で、右辺は$epsilon -> 0$で0なので、傾きのとびは$phi'(0^+) - phi'(0^-) = +(2 m lambda slash ℏ^2) phi(0)$です（ステップ1の$alpha$を$-lambda$にしたもの）。

  $E < 0$の偶関数$A ee^(-kappa abs(x))$では、とびは$-2 kappa A$なので
  $ -2 kappa A = (2 m lambda) / ℏ^2 A, quad kappa = -(m lambda) / ℏ^2 < 0 $
  となり、$kappa > 0$（遠くで減る）に反します。奇関数は、ステップ3と同じ理由で解がありません。したがって束縛状態はありません。

  #strong[(2)]　$|phi|^2 = kappa ee^(-2 kappa abs(x))$なので
  $ integral_(-1 slash kappa)^(1 slash kappa) kappa ee^(-2 kappa abs(x)) dif x = 2 kappa integral_0^(1 slash kappa) ee^(-2 kappa x) dif x = 1 - ee^(-2) approx 0.86 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$integral_0^infinity x^2 ee^(-b x) dif x = 2 slash b^3$（部分積分2~回）で$b = 2 kappa$とすると
  $ chevron.l x^2 chevron.r = 2 kappa integral_0^infinity x^2 ee^(-2 kappa x) dif x = 2 kappa dot 2 / (2 kappa)^3 = 1 / (2 kappa^2) $
  です。
  ]
]

#block(width:100%,breakable:false)[
#answer("s6.2", [6.2], aim: [デルタ関数ポテンシャルを、有限井戸の極限として確かめられること。], back: [#study-ref("qs3.1")[確認問題3.1]の浅い井戸])[
  #strong[(1)]　$V_0 = alpha slash (2 a)$なので
  $ R^2 = (2 m V_0 a^2) / ℏ^2 = (2 m a^2) / ℏ^2 dot alpha / (2 a) = (m alpha a) / ℏ^2 $
  です。$a -> 0$で$R -> 0$なので、$R < pi slash 2$になれば、束縛状態の数（$2 R slash pi$以上の最小の整数）は1です。

  #strong[(2)]　$xi$が小さいので、$tan xi approx xi$から$eta approx xi^2$です。すると$eta$は$xi$よりずっと小さいので、$xi^2 + eta^2 = R^2$から$xi approx R$で、$eta approx R^2$です。
  $ kappa = eta / a approx R^2 / a = (m alpha) / ℏ^2 $
  です。

  #strong[(3)]　井戸の底から測ったエネルギーを$E$とします。外側を基準にすれば$E-V_0$で、(2)の極限を使うと
  $ E-V_0=-frac(ℏ^2 kappa^2,2 m) -> -frac(ℏ^2,2 m) (frac(m alpha,ℏ^2))^2=-frac(m alpha^2,2 ℏ^2) $
  です。外側を基準にすると井戸の底は限りなく下がりますが、束縛エネルギーは有限の値に近づきます。
]
]

#block(width:100%,breakable:false)[
#answer("s6.3", [6.3], aim: [反射率の式から条件を求め、振幅の位相を読み、引力と斥力の違いが位相だけに出ることを確かめられること。], back: [#study-ref("qin1")[入口テスト1]の位相、第6節ステップ4・5])[
  #strong[(1)]　$R = E_alpha slash (E + E_alpha) <= 0.1$から$E >= 9 E_alpha = 9.0$~eVです。

  #strong[(2)]　$beta^2 = E_alpha slash E = 1 slash 4$で、引力なので$beta = 1 slash 2$です。
  $ t = 1 / (1 - ii slash 2) = (1 + ii slash 2) / (1 + 1 slash 4) = 0.8 + 0.4 ii, quad r = t - 1 = -0.2 + 0.4 ii $
  です。$r$の大きさの2乗は0.04 + 0.16 = 0.2で、反射率の式の値$1 slash 5$と合います。

  $r$の偏角は$pi - arctan 2 approx 117 degree$で、はね返る波は、$x = 0$で来る波より約$117 degree$位相がずれます。

  #strong[(3)]　斥力では$beta = -1 slash 2$で、$t = 1 slash (1 + ii slash 2) = 0.8 - 0.4 ii$、$r = -0.2 - 0.4 ii$です。大きさは同じで、位相のずれが$-117 degree$と逆向きになるだけです。
]
]
