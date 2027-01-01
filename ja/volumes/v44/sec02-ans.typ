#import "/template/physics.typ": *

#ans-chapter([第2節　フェルミの黄金律])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [遷移確率の山の面積とデルタ関数の変数変換を確かめ、1~次元の状態密度を数えて求められること。], back: [#study-ref("qin2")[入口テスト2]のデルタ関数の変数変換])[
  #strong[(1)]　$u = omega t slash 2$とおくと$dif omega = 2 dif u slash t$、$omega slash 2 = u slash t$なので
  $ integral_(-infinity)^infinity (sin^2 (omega t slash 2)) / (omega slash 2)^2 dif omega = integral_(-infinity)^infinity (t^2 sin^2 u) / u^2 (2 dif u) / t = 2 t pi $
  です。

  #strong[(2)]　デルタ関数の変数変換$delta(c x) = delta(x) slash abs(c)$で、$c = 1 slash ℏ$、$x = E_f - E_i$とおくと
  $ delta(omega_(f i)) = delta((E_f - E_i) / ℏ) = ℏ delta(E_f - E_i) $
  です。

  #strong[(3)]　運動量の大きさが$p$より小さい状態は、#h(1.2pt)$abs(2 pi ℏ n slash L) < p$、つまり$abs(n) < p L slash (2 pi ℏ)$の整数$n$なので、およそ$2 p L slash (2 pi ℏ) = p L slash (pi ℏ)$~個です。$p = sqrt(2 m E)$で$upright(d) p slash upright(d) E = m slash p$なので
  $ rho(E) = L / (pi ℏ) m / p = L / (pi ℏ) sqrt(m / (2 E)) $
  です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [3~次元の状態密度を数えて求め、黄金律の速さと寿命・エネルギーの幅の大きさを見積もれること。], back: [#box[第40巻]#box[第1節]の周期境界条件と運動量])[
  #strong[(1)]　どの向きにもくり返すので、運動量の各成分は$2 pi ℏ slash L$の整数倍です。運動量の空間で、1~つの状態は1~辺$2 pi ℏ slash L$の立方体を占めるので、半径$p$の球の中の状態の数は、球の体積をその立方体の体積で割った$(4 pi p^3 slash 3) L^3 slash (2 pi ℏ)^3$です。$E$で微分すると、$upright(d) p slash upright(d) E = m slash p$から
  $ rho(E) = (4 pi p^2 L^3) / (2 pi ℏ)^3 m / p = (L^3 m p) / (2 pi^2 ℏ^3) = (L^3 m sqrt(2 m E)) / (2 pi^2 ℏ^3) $
  です。

  #strong[(2)]　$Gamma$は$v^2 slash delta$に比例します。$v^2$は半分、$delta$も半分なので、$Gamma$は変わりません。

  #strong[(3)]　寿命は$tau = 1 slash Gamma = 1.0 times 10^(-8)$~sで、エネルギーの幅は
  $ ℏ Gamma = 6.58 times 10^(-16) "eV" dot "s" times 1.0 times 10^8 space "s"^(-1) approx 6.6 times 10^(-8) "eV" $
  です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [指数関数の崩れ方から平均の時間と半減期を求め、ローレンツ型のスペクトルの幅を確かめられること。])[
  #strong[(1)]　部分積分すると
  $ integral_0^infinity t Gamma ee^(-Gamma t) dif t = [-t ee^(-Gamma t)]_0^infinity + integral_0^infinity ee^(-Gamma t) dif t = 0 + 1 / Gamma = tau $
  です。

  #strong[(2)]　$ee^(-t slash tau) = 1 slash 2$から、$t = tau ln 2 approx 0.69 tau$です。

  #strong[(3)]　山の高さは$omega = omega_0$での$4 slash Gamma^2$です。$omega - omega_0 = plus.minus Gamma slash 2$では、分母が$Gamma^2 slash 4 + Gamma^2 slash 4 = Gamma^2 slash 2$なので値は$2 slash Gamma^2$で、ちょうど半分です。
]
]
