#import "/template/physics.typ": *

#ans-chapter([第2節　振動する電気双極子])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [振動双極子のスカラーポテンシャルの2つの項を具体的に書き、$k r$で大きさの比が決まることを確かめること。])[
  #strong[(1)]　$p(t_"r") = p_0 cos omega t_"r"$、$dot(p)(t_"r") = -p_0 omega sin omega t_"r"$なので
  $ phi = (p_0 cos theta) / (4 pi epsilon_0 r^2) (cos omega t_"r" - (omega r) / c sin omega t_"r") = (p_0 cos theta) / (4 pi epsilon_0 r^2) (cos omega t_"r" - k r sin omega t_"r") $
  です。

  #strong[(2)]　2つ目の項の振れ幅は1つ目の$k r$倍なので、比は$k r = 0.1$で0.1、1で1、10で10です。近くでは静的な項が、遠くでは変わる割合の項が主です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [振動双極子のポテンシャルが、ローレンツゲージの条件を満たすことを、具体的な微分で確かめること。])[
  #strong[(1)]　$A_z$は$r$を通して$z$によるので、$partial A_z \/ partial z$は$partial A_z \/ partial r$に$partial r \/ partial z$をかけたものです（連鎖律）。$r = sqrt(x^2 + y^2 + z^2)$から$partial r \/ partial z = z \/ r = cos theta$です。

  #strong[(2)]　$A_z = (mu_0 \/ (4 pi)) dot(p)(t - r \/ c) \/ r$を$r$で微分すると、$dot(p)(t - r \/ c)$の微分は$-dot.double(p) \/ c$なので
  $ op("div") bold(A) = cos theta (partial A_z) / (partial r) = -(mu_0 cos theta) / (4 pi) ((dot.double(p)) / (r c) + (dot(p)) / r^2) $
  です。一方、$phi$を$t$で微分すると
  $ mu_0 epsilon_0 (partial phi) / (partial t) = mu_0 epsilon_0 (cos theta) / (4 pi epsilon_0) ((dot(p)) / r^2 + (dot.double(p)) / (r c)) = (mu_0 cos theta) / (4 pi) ((dot(p)) / r^2 + (dot.double(p)) / (r c)) $
  です（$p$とその微分は、どれも遅れた時刻の値）。2つの和は0です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [アンテナの電流から双極子モーメントを求め、短いアンテナの条件を確かめること。])[
  #strong[(1)]　$lambda = c \/ f = 30$~mで、$d = 0.50$~mはその60分の1なので、$d << lambda$です。

  #strong[(2)]　$dot(p) = I d$で、$p = p_0 cos omega t$なら$dot(p)$の振れ幅は$omega p_0$なので、$omega p_0 = I_0 d$です。
  $ p_0 = (I_0 d) / omega = (2.0 times 0.50) / (2 pi times 1.0 times 10^7) "C·m" approx 1.6 times 10^(-8) "C·m" $
  です。
]
]
