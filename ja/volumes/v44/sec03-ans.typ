#import "/template/physics.typ": *

#ans-chapter([第3節　光の吸収と放出])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [双極子の近似の大きさを見積もり、摂動の形と、座標の成分と球面調和関数の関係を確かめられること。], back: [#box[第41巻]#box[第4節]の球面調和関数])[
  #strong[(1)]　$k = 2 pi slash lambda$なので
  $ k a_0 = (2 pi times 0.0529 "nm") / (500 "nm") approx 6.6 times 10^(-4) $
  です。原子の中では、電場の位相はほとんど変わりません。

  #strong[(2)]　$-hat(bold(d)) dot bold(E) = e hat(bold(r)) dot E_0 bold(epsilon) cos omega t = e E_0 (bold(epsilon) dot hat(bold(r))) cos omega t$です（$bold(k) dot bold(r) approx 0$）。電子の電荷が負なので、符号が入れかわります。

  #strong[(3)]　$r sqrt(4 pi slash 3) Y_(1 0) = r sqrt(4 pi slash 3) sqrt(3 slash (4 pi)) cos theta = r cos theta = z$です。また
  $ minus.plus r sqrt((8 pi) / 3) Y_(1, plus.minus 1) = r sqrt((8 pi) / 3) sqrt(3 / (8 pi)) sin theta thin ee^(plus.minus ii phi) = r sin theta (cos phi plus.minus ii sin phi) = x plus.minus ii y $
  です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [選択則を具体的な遷移に当てはめ、偶奇と$phi$の積分から行列要素が0になる理由を説明できること。])[
  #strong[(1)]　$Delta l = plus.minus 1$のものが許されます。3s→2p（$l$が$0 -> 1$）、3p→1s（$1 -> 0$）、3d→2p（$2 -> 1$）は許され、3s→1s（$0 -> 0$）と3d→1s（$2 -> 0$）は許されません。

  #strong[(2)]　$psi_(1 0 0)$と$psi_(2 0 0)$は、どちらも反転で変わりません（$l = 0$）。$z$は反転で符号が変わるので、積分$integral psi_(1 0 0)^* z psi_(2 0 0) dif^3 r$の中身は、$bold(r)$と$-bold(r)$で打ち消しあい、0です。

  #strong[(3)]　$psi_(2 1 1)$は$ee^(ii phi)$、$psi_(1 0 0)$は$phi$によりません。$x plus.minus ii y$は$ee^(plus.minus ii phi)$なので、$phi$の積分は
  $ integral_0^(2 pi) 1 dot ee^(plus.minus ii phi) ee^(ii phi) dif phi $
  で、0でないのは$ee^(-ii phi)$、つまり$x - ii y$の成分だけです（$Delta m = -1$）。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [自然放出の速さを数値で求めて$omega^3$に比例することを確かめ、同じ光の中の誘導放出の速さとくらべられること。])[
  #strong[(1)]　$omega = 10.2 times 1.60 times 10^(-19) "J" slash (1.055 times 10^(-34) "J" dot "s") approx 1.55 times 10^(16)$~s#super[−1] です。\ $abs(bold(d)_(f i))^2 = (1.60 times 10^(-19) times 0.745 times 5.29 times 10^(-11))^2 approx 3.98 times 10^(-59)$~C²·m²です。
  $ A = ((1.55 times 10^(16))^3 times 3.98 times 10^(-59)) / (3 pi times 8.85 times 10^(-12) times 1.055 times 10^(-34) times (3.00 times 10^8)^3) space "s"^(-1) approx 6.2 times 10^8 space "s"^(-1) $
  なので、寿命は$1 slash A approx 1.6 times 10^(-9)$~sです。#study-ref("read-3")[解説例「水素の2pの寿命」]の$6.3 times 10^8$~s#super[−1] は、定数をもっと細かい値にしたときの値で、寿命はどちらも約1.6~nsです。

  #strong[(2)]　$A$は$omega^3$に比例するので、$(1 slash 2)^3 = 1 slash 8$~倍です。寿命は8~倍長くなります。

  #strong[(3)]　ステップ5から、誘導放出の速さは、同じ光の中で下から上へ移る速さ（ステップ2の$R$）と同じです。これを$A$と等しいとおくと
  $ (pi abs(bold(d)_(f i))^2 u) / (3 epsilon_0 ℏ^2) = (omega^3 abs(bold(d)_(f i))^2) / (3 pi epsilon_0 ℏ c^3), quad u(omega_(i f)) = (ℏ omega^3) / (pi^2 c^3) $
  です。#h(1.2pt)$abs(bold(d)_(f i))^2$と$3 epsilon_0$は両辺で消えるので、行列要素によらず、どの遷移でも同じ式です。
]
]
