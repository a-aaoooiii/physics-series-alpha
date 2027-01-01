#import "/template/physics.typ": *

#ans-chapter([第8節　輸送とブラウン運動])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [平均自由行程が数密度に反比例することを使って、圧力による違いを見積もれること。])[
  #strong[(1)]　$n = P slash (k_"B" T)$なので
  $ ell = 1 / (sqrt(2) n sigma) = (k_"B" T) / (sqrt(2) sigma P) $
  で、温度が同じなら圧力に反比例します。断面積は
  $ sigma = pi times (0.37 times 10^(-9))^2 space "m"^2 approx 4.30 times 10^(-19) space "m"^2 $
  で、$k_"B" T = 4.14 times 10^(-21)$~Jなので
  $ ell = (4.14 times 10^(-21)) / (sqrt(2) times 4.30 times 10^(-19) times P) "m" approx (6.8 times 10^(-3) "m") / (P slash "Pa") $
  です。1.0~Paでは$ell approx 6.8$~mm、$1.0 times 10^(-6)$~Paでは$ell approx 6.8 times 10^3$~m（約7~km）です。

  #strong[(2)]　平均自由行程が容器の大きさ（1~m）よりずっと長いので、分子はほかの分子にはほとんどぶつからず、おもに容器の壁にぶつかります。このような薄い気体では、本文の輸送係数の見積もりは使えません。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [平均自由行程を入れた粘性率の式で、大きさと温度による変化を見積もり、圧力によらないことを説明できること。])[
  #strong[(1)]　$ell = 1 slash (sqrt(2) n sigma)$を入れると、$n$が消えて
  $ eta approx 1 / 3 n m chevron.l v chevron.r ell = (m chevron.l v chevron.r) / (3 sqrt(2) sigma) $
  です。$sigma = pi times (0.34 times 10^(-9))^2 space "m"^2 approx 3.63 times 10^(-19) space "m"^2$、
  $ chevron.l v chevron.r = sqrt((8 times 1.381 times 10^(-23) times 300) / (pi times 6.634 times 10^(-26))) "m/s" approx 399 "m/s" $
  なので
  $ eta approx (6.634 times 10^(-26) times 399) / (3 sqrt(2) times 3.63 times 10^(-19)) "Pa·s" approx 1.7 times 10^(-5) "Pa·s" $
  です。実測の$2.3 times 10^(-5)$~Pa·sの約75%で、大きさの程度は合っています。

  #strong[(2)]　$eta$のうち温度で変わるのは$chevron.l v chevron.r prop sqrt(T)$だけなので、温度を4~倍にすると、粘性率は$sqrt(4) = 2$~倍になると予言されます。液体とは逆に、気体の粘性率は温度が高いほど大きくなります。圧力を半分にしても、$n$が消えているので粘性率は変わりません。運ぶ分子の数は半分になりますが、平均自由行程が2~倍にのびるからです。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [アインシュタインの関係式と$b = 6 pi eta a$から拡散係数を求め、3~次元のランダムウォークの広がりに使えること。])[
  #strong[(1)]　$b = 6 pi eta a$なので
  $ D = (k_"B" T) / (6 pi eta a) = (1.381 times 10^(-23) times 293) / (6 pi times 1.0 times 10^(-3) times 1.0 times 10^(-6)) space "m"^2slash"s" approx 2.1 times 10^(-13) space "m"^2slash"s" $
  です。

  #strong[(2)]　3~次元では$chevron.l r^2 chevron.r = 6 D t$なので
  $ t = (chevron.l r^2 chevron.r) / (6 D) = (1.0 times 10^(-10)) / (6 times 2.1 times 10^(-13)) "s" approx 79 "s" $
  です。粒の半径の10~倍ほど広がるのに、1~分あまりかかります。
]
]
