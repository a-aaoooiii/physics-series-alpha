#import "/template/physics.typ": *

#ans-chapter([第9節　部分波展開])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [部分波展開の係数と、位相のずれで書いた断面積を確かめ、1~つの部分波による断面積の上限を見積もれること。], back: [#study-ref("qin5")[入口テスト5]の球ベッセル関数、#box[第26巻]#box[第8節]の直交性])[
  #strong[(1)]　$integral_(-1)^1 ee^(ii x t) dif t = (ee^(ii x) - ee^(-ii x)) slash (ii x) = 2 sin x slash x$なので、半分は$sin x slash x = j_0 (x)$です。部分積分で
  $ integral_(-1)^1 t ee^(ii x t) dif t = [(t ee^(ii x t)) / (ii x)]_(-1)^1 - 1 / (ii x) integral_(-1)^1 ee^(ii x t) dif t = (2 cos x) / (ii x) - (2 sin x) / (ii x^2) $
  です。$1 slash ii = -ii$なので、これは$2 ii (sin x slash x^2 - cos x slash x) = 2 ii j_1 (x)$で、$3 slash 2$~倍は$3 ii j_1 (x)$です。

  #strong[(2)]　$dif Omega = 2 pi dif t$（$t = cos theta$）なので
  $ sigma = 2 pi integral_(-1)^1 abs(f)^2 dif t = (2 pi) / k^2 sum_l sum_n (2 l + 1)(2 n + 1) ee^(ii (delta_l - delta_n)) sin delta_l sin delta_n integral_(-1)^1 P_l P_n dif t $
  です。積分は$l != n$で0、$l = n$で$2 slash (2 l + 1)$なので、$sigma = (4 pi slash k^2) sum (2 l + 1) sin^2 delta_l$です。

  #strong[(3)]　$l = 0$の最大は$4 pi slash k^2 = 4 pi$~fm² $approx 12.6$~fm²で、0.126~bです。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [剛体球の位相のずれから、遅い粒子の断面積が古典的な値の4~倍になることを確かめること。])[
  #strong[(1)]　外の$u_0 = A sin(k r + delta_0)$が$r = a$で0になるのは、$k a + delta_0$が$pi$の整数倍のときです。球がない$a -> 0$で$delta_0 -> 0$になるように選んで、$delta_0 = -k a$です。

  #strong[(2)]　$sigma = 4 pi sin^2 (0.10) slash k^2 = 4 pi a^2 times sin^2 (0.10) slash 0.010 approx 12.5 a^2$で、$pi a^2$の約3.99~倍です。

  #strong[(3)]　$E = 1.0 times 1.602 times 10^(-19)$~Jなので
  $ k = sqrt(2 m E) / ℏ = sqrt(2 times 1.675 times 10^(-27) times 1.602 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 2.20 times 10^11 space "m"^(-1) $
  で、$k a approx 2.2 times 10^11 times 5.0 times 10^(-15) approx 1.1 times 10^(-3)$です。$k a << 1$なので、$l >= 1$の部分波はほとんど散乱されません。断面積は$4 pi a^2 = 4 pi times 25$~fm² $approx 314$~fm²で、約3.1~bです。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [井戸のつなぎの条件から遅い粒子の散乱振幅を求め、ボルン近似が強い井戸でくずれることを確かめること。], back: [#study-ref("qs8.2")[確認問題8.2]の井戸のボルン近似])[
  #strong[(1)]　中の$u_0 = B sin K r$と外の$A sin(k r + delta_0)$について、$r = a$で値と傾きが等しいので、$B sin K a = A sin(k a + delta_0)$、$B K cos K a = A k cos(k a + delta_0)$です。2~つ目を1~つ目で割ると、$K cot K a = k cot(k a + delta_0)$です。

  #strong[(2)]　$x = K_0 a = sqrt(0.50) approx 0.707$で、$tan 0.707 approx 0.854$なので
  $ f approx a ((tan x) / x - 1) = a (0.854 / 0.707 - 1) approx 0.21 a $
  です。ボルン近似の$0.17 a$を約25%上回り、この強さでも、ボルン近似は目安にとどまります。

  #strong[(3)]　$tan 1.5 approx 14.10$なので
  $ f approx a (14.10 / 1.5 - 1) approx 8.4 a, quad sigma approx 4 pi times 8.4^2 a^2 approx 8.9 times 10^2 a^2 $
  です。ボルン近似では$f = a x^2 slash 3 = 0.75 a$、$sigma approx 7.1 a^2$で、断面積は100~倍以上ちがいます。$K_0 a = 1.5$は、束縛状態が現れる$pi slash 2 approx 1.571$のすぐ手前です。
]
]
