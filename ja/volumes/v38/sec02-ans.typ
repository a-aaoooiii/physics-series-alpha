#import "/template/physics.typ": *

#ans-chapter([第2節　確率解釈])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [規格化の定数を決め、確率密度の最大の位置と、ある範囲に見つかる確率を求められること。], back: [#study-ref("qin3")[入口テスト3]の確率密度])[
  #strong[(1)]　$x < 0$では$psi = 0$なので、積分は$x >= 0$だけです。$b = 2 slash a$として与えられた積分を使うと
  $ integral_0^infinity A^2 x^2 ee^(-2 x slash a) dif x = A^2 dot 2 / (2 slash a)^3 = (A^2 a^3) / 4 $
  です。この積分を1とおくと$A = 2 slash a^(3 slash 2)$です。

  #strong[(2)]　確率密度は$|psi|^2 = A^2 x^2 ee^(-2 x slash a)$です。微分すると
  $ dif / (dif x) (x^2 ee^(-2 x slash a)) = (2 x - (2 x^2) / a) ee^(-2 x slash a) = (2 x) / a (a - x) ee^(-2 x slash a) $
  で、$0 < x < a$では正、$x > a$では負です。確率密度がいちばん大きいのは$x = a$です。

  #strong[(3)]　$u = 2 x slash a$とおくと、$x = a u slash 2$、$dif x = (a slash 2) dif u$で、$x = a$は$u = 2$です。
  $ integral_0^a 4 / a^3 x^2 ee^(-2 x slash a) dif x = 4 / a^3 (a / 2)^3 integral_0^2 u^2 ee^(-u) dif u = 1 / 2 integral_0^2 u^2 ee^(-u) dif u $
  です。部分積分を2~回使うと
  $ integral u^2 ee^(-u) dif u = -u^2 ee^(-u) + 2 integral u ee^(-u) dif u = -(u^2 + 2 u + 2) ee^(-u) $
  です。したがって$integral_0^2 u^2 ee^(-u) dif u = 2 - 10 ee^(-2)$です。求める確率は
  $ 1 / 2 (2 - 10 ee^(-2)) = 1 - 5 ee^(-2) approx 0.323 $
  で、約32%です。確率密度がいちばん大きい$x = a$より手前に見つかる確率は、半分より小さくなります。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [2~つの波の重ね合わせで、位相の差が縞の位置を決め、全体の位相は何も変えないことを確かめられること。], back: [#study-ref("qin1")[入口テスト1]の複素数])[
  #strong[(1)]　$theta = pi x slash Delta$とおくと、オイラーの公式から$ee^(ii theta) + ee^(-ii theta) = 2 cos theta$なので
  $ |psi_1 + psi_2|^2 = c^2 |2 cos theta|^2 = 4 c^2 cos^2 (pi x slash Delta) $
  です。明るい筋は$cos^2 = 1$、つまり$pi x slash Delta = m pi$（$m$は整数）の$x = m Delta$で、間隔は$Delta$です。

  #strong[(2)]　$ee^(ii alpha slash 2)$をくくり出すと
  $ psi_1 + ee^(ii alpha) psi_2 = c ee^(ii alpha slash 2) (ee^(ii (theta - alpha slash 2)) + ee^(-ii (theta - alpha slash 2))) = 2 c ee^(ii alpha slash 2) cos(theta - alpha / 2) $
  です。$|ee^(ii alpha slash 2)| = 1$なので
  $ |psi_1 + ee^(ii alpha) psi_2|^2 = 4 c^2 cos^2 ((pi x) / Delta - alpha / 2) $
  で、縞は$alpha Delta slash (2 pi)$だけ動きます。$alpha = pi$では$4 c^2 sin^2 (pi x slash Delta)$になり、$x = 0$は暗い筋です。

  #strong[(3)]　$|ee^(ii beta) (psi_1 + psi_2)|^2 = |ee^(ii beta)|^2 |psi_1 + psi_2|^2 = |psi_1 + psi_2|^2$なので、分布はまったく変わりません。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [電子の干渉の縞の間隔を見積もり、電子が1~個ずつ通ることと、確率の足し算と振幅の足し算の違いを確かめられること。], back: [#study-ref("qin2")[入口テスト2]の干渉縞])[
  #strong[(1)]　$K = 100 times 1.60 times 10^(-19)$~J $= 1.60 times 10^(-17)$~Jなので
  $ lambda = h / sqrt(2 m K) = (6.63 times 10^(-34)) / sqrt(2 times 9.11 times 10^(-31) times 1.60 times 10^(-17)) "m" approx 1.23 times 10^(-10) "m" $
  です。明るい筋の間隔は
  $ Delta y = (lambda L) / d = (1.23 times 10^(-10) times 1.0) / (1.0 times 10^(-6)) "m" approx 1.2 times 10^(-4) "m" $
  で、約0.12~mmです。

  #strong[(2)]　電子の速さは
  $ v = sqrt((2 K) / m) = sqrt((2 times 1.60 times 10^(-17)) / (9.11 times 10^(-31))) "m/s" approx 5.9 times 10^6 "m/s" $
  です。電子は$1.0 times 10^(-3)$~sごとに来るので、となりの電子との間隔は
  $ 5.9 times 10^6 times 1.0 times 10^(-3) "m" approx 5.9 times 10^3 "m" $
  で、約6~kmです。1~mの装置の中には、電子がいつも1~個いるかいないかです。

  #strong[(3)]　2~つとも開けたとき、明るい筋の中心では$psi_1 = psi_2$、暗い筋の中心では$psi_2 = -psi_1$なので、確率密度はそれぞれ
  $ (sqrt(P_0) + sqrt(P_0))^2 = 4 P_0, quad (sqrt(P_0) - sqrt(P_0))^2 = 0 $
  です。片方を閉じると、どちらの場所も$P_0$になります。明るい筋の中心では$1 slash 4$に減り、暗い筋の中心では0から$P_0$に増えます。

  スリットを1~つ閉じたのに、電子が来るようになる場所があるのです。
]
]
