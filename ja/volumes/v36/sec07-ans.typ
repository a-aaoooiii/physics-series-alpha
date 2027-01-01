#import "/template/physics.typ": *

#ans-chapter([第7節　気体分子運動論])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [速さの分布の積分を変数の取りかえで計算し、平均の速さを導いて、数で求められること。])[
  #strong[(1)]　$u = v^2$とおくと$dif u = 2 v dif v$なので
  $ integral_0^infinity v^3 ee^(-a v^2) dif v = integral_0^infinity v^2 ee^(-a u) (dif u) / 2 = 1 / 2 integral_0^infinity u ee^(-a u) dif u = 1 / (2 a^2) $
  です（$integral_0^infinity u ee^(-a u) dif u = 1 slash a^2$）。$a = m slash (2 k_"B" T)$として
  $ chevron.l v chevron.r = 4 pi (a / pi)^(3 slash 2) integral_0^infinity v^3 ee^(-a v^2) dif v = 4 pi (a / pi)^(3 slash 2) 1 / (2 a^2) = 2 / sqrt(pi a) = sqrt((8 k_"B" T) / (pi m)) $
  です。

  #strong[(2)]　$k_"B" T = 4.14 times 10^(-21)$~Jなので
  $ chevron.l v chevron.r = sqrt((8 times 4.14 times 10^(-21)) / (pi times 6.646 times 10^(-27))) "m/s" approx 1.26 times 10^3 "m/s" $
  $ v_"rms" = sqrt((3 times 4.14 times 10^(-21)) / (6.646 times 10^(-27))) "m/s" approx 1.37 times 10^3 "m/s" $
  です。窒素の約2.6~倍で、質量の比$28 slash 4 = 7$の平方根です。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [穴から出ていく流束を速度の分布の積分で求め、質量による違いを見積もれること。])[
  #strong[(1)]　$a = m slash (2 k_"B" T)$とすると、$integral_0^infinity v_x ee^(-a v_x^2) dif v_x = 1 slash (2 a) = k_"B" T slash m$です。$v_y$、$v_z$の積分は、ガウス分布の全体なので1です。したがって
  $ Phi = n (m / (2 pi k_"B" T))^(1 slash 2) (k_"B" T) / m = n sqrt((k_"B" T) / (2 pi m)) $
  です。$n chevron.l v chevron.r slash 4 = (n slash 4) sqrt(8 k_"B" T slash (pi m)) = n sqrt(k_"B" T slash (2 pi m))$なので、一致します。

  #strong[(2)]　同じ温度と数密度では、流束は$1 slash sqrt(m)$に比例するので、比は$sqrt(352 slash 349) approx 1.0043$です。軽いほうが0.43%だけ多く出ていきます。1~回では少ししか分けられないので、ウランの濃縮では、この操作を何千回もくり返しました。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [速度の1~つの成分の分布を使い、原子の運動による光の波長のずれを見積もれること。], back: [第28巻第8節の放射の反作用による線の幅])[
  #strong[(1)]　$v_x$は平均0、標準偏差$sqrt(k_"B" T slash m)$のガウス分布にしたがいます。
  $ sqrt((k_"B" T) / m) = sqrt((1.381 times 10^(-23) times 500) / (3.82 times 10^(-26))) "m/s" approx 425 "m/s" $
  なので、波長のずれの標準偏差は
  $ (lambda sqrt(k_"B" T slash m)) / c = (589 times 10^(-9) times 425) / (3.00 times 10^8) "m" approx 8.4 times 10^(-13) "m" $
  です。

  #strong[(2)]　$8.4 times 10^(-13) slash (1.2 times 10^(-14)) approx 70$で、原子の運動による広がりのほうが、約70~倍大きくなります。第28巻の幅は高さが半分以上の幅で、ガウス分布ではこの幅が標準偏差の$2 sqrt(2 ln 2) approx 2.4$~倍なので、同じ幅どうしでくらべると約160~倍です。気体の出す光の線の幅は、ふつう原子の運動で決まります。
]
]
