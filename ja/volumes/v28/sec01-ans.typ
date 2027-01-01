#import "/template/physics.typ": *

#ans-chapter([第1節　遅延ポテンシャル])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [遅れ$L \/ c$を周期と比べて、準定常とみてよいかどうかを判断できること。])[
  #strong[(1)]　$(3.84 times 10^8 "m") \/ (3.00 times 10^8 "m/s") = 1.28$~sです。

  #strong[(2)]　準定常とみなせるのは50~Hzのときです。遅れは$L \/ c = 0.3 \/ (3.0 times 10^8)$~s、つまり$1 times 10^(-9)$~sです。50~Hzの周期は$1 \/ 50$~s、つまり$2 times 10^(-2)$~sで、遅れはその$5 times 10^(-8)$~倍しかないので、準定常とみてよいです。2.45~GHzの周期は$1 \/ (2.45 times 10^9)$~s $approx 4.1 times 10^(-10)$~sで、遅れのほうが長いので、準定常とはみられません。回路の中で、場所によって位相がずれます。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [遅延ポテンシャルを微分して場を求め、遅れのある場が、十分に時間がたつと定常電流の場に近づくことを確かめること。])[
  $w = sqrt(c^2 t^2 - s^2)$と書くと、$A_z = (mu_0 I_0 \/ (2 pi)) (ln(w + c t) - ln s)$です。

  #strong[(1)]　$partial w \/ partial t = c^2 t \/ w$なので
  $ (partial) / (partial t) ln(w + c t) = (c^2 t \/ w + c) / (w + c t) = (c (c t + w)) / (w (w + c t)) = c / w $
  です。$phi = 0$なので$E_z = -partial A_z \/ partial t = -mu_0 I_0 c \/ (2 pi w)$です。

  #strong[(2)]　$partial w \/ partial s = -s \/ w$なので
  $ (partial A_z) / (partial s) = (mu_0 I_0) / (2 pi) (-s / (w (w + c t)) - 1 / s) = -(mu_0 I_0) / (2 pi) (s^2 + w^2 + w c t) / (s w (w + c t)) $
  です。$s^2 + w^2 = c^2 t^2$なので、分子は$c t (c t + w)$です。$w + c t$を約分すると
  $ (partial A_z) / (partial s) = -(mu_0 I_0) / (2 pi) (c t) / (s w), quad B_phi = -(partial A_z) / (partial s) = (mu_0 I_0) / (2 pi s) (c t) / w $
  です。

  #strong[(3)]　$t -> infinity$では$w approx c t$なので、$E_z -> 0$、$B_phi -> mu_0 I_0 \/ (2 pi s)$です。第19巻第4節の、限りなく長い直線電流の磁場$mu_0 I \/ (2 pi s)$に近づきます。電流を流し始めた直後には、電場$E_z$（流れと逆向き）が生じていて、これは導線のまわりの磁束が増えることによる誘導の電場です。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [遅延ポテンシャルを具体的な源で書き、ローレンツゲージの条件が電荷の保存から出ていることを、逆の向きから確かめること。])[
  #strong[(1)]　点電荷では、ステップ1の積分は点電荷のポテンシャルの和（第17巻第8節）になり、$phi = q(t - r \/ c) \/ (4 pi epsilon_0 r)$です。$r < c t$では$phi = q_0 (t - r \/ c) \/ (4 pi epsilon_0 tau r)$、$r > c t$では$phi = 0$です。電流がないので$bold(A) = bold(0)$です。$r < c t$では
  $ op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t) = mu_0 epsilon_0 q_0 / (4 pi epsilon_0 tau r) = (mu_0 q_0) / (4 pi tau r) $
  で、0になりません。

  #strong[(2)]　ステップ3で、$[op("div")' bold(J)] = -[partial rho \/ partial t]$と置きかえるところが成り立たなくなります。すると$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t$は0にならず、ポテンシャルはローレンツゲージの条件を満たしません。

  第21巻で、ポテンシャルの2つの波動方程式がマクスウェル方程式と同じになるのは、ローレンツゲージの条件と合わせたときでした。

  条件がこわれると、ステップ1の$phi$、$bold(A)$から作った$bold(E)$、$bold(B)$は、マクスウェル方程式を満たしません。

  もともと、アンペール-マクスウェルの法則の発散をとり、ガウスの法則を使うと連続の式が出るので、電荷が保存しない源には、マクスウェル方程式の解そのものがありません。
]
]
