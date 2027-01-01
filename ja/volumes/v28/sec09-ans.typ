#import "/template/physics.typ": *

#ans-chapter([第9節　動く点電荷のポテンシャル])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [遅れた時刻を具体的に求め、係数と遅れが打ち消し合うことを数で確かめること。])[
  #strong[(1)]　$v=0.60c$で、前方では$-c t_"r"=X-v t_"r"$です。したがって
  $ t_"r" = -X / (c - v) = -3.0 / (1.2 times 10^8) "s" = -2.5 times 10^(-8) "s", quad R = c (0 - t_"r") = 7.5 "m" $
  です。電荷の位置は$x=v t_"r"=-4.5$~mでした。

  #strong[(2)]　前方では$hat(bold(R)) dot bold(v) \/ c=0.60$です。$7.5 times (1-0.60)=3.0$より、分母に入る長さは今の距離3.0~mと一致します。

  #strong[(3)]　後方では$-c t_"r"=v t_"r"-X$なので
  $ t_"r" = X / (c + v) = -3.0 / (4.8 times 10^8) "s" approx -6.25 times 10^(-9) "s", quad R = c (0 - t_"r") approx 1.875 "m" $
  です。遅れた位置は$-1.125$~mで、点$X$より右です。後方では速度の成分の符号が逆になり、やはり$1.875 times (1+0.60)=3.0$です。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [リエナール-ヴィーヒェルトポテンシャルの導き方を、ベクトルポテンシャルでくり返せること。])[
  ステップ2と同じく、$bold(J)(bold(r)', t_"r")$を時刻$t'$の積分で書き、先に空間の積分をすると
  $ bold(A)(bold(r), t) = (mu_0 q) / (4 pi) integral (bold(v)(t') delta(g(t'))) / abs(bold(r) - bold(w)(t')) dif t' $
  です。$bold(v)(t')$がかかっているだけで、デルタ関数の変数変換は$phi$と同じなので
  $ bold(A) = mu_0 / (4 pi) (q bold(v)) / (R (1 - hat(bold(R)) dot bold(v) \/ c)) = mu_0 / (4 pi) (q bold(v)) / (R - bold(R) dot bold(v) \/ c) $
  です。係数は$delta(g(t'))$の変数変換で生じる$1 \/ g'(t_"r")$です。$mu_0 epsilon_0=1 \/ c^2$から$bold(A)=bold(v) phi \/ c^2$です。
]
]

#pagebreak(weak:true)
#answer("s9.3", [9.3], aim: [一定の速度で動く電荷のポテンシャルを、どの点でも今の位置で書き直せること。])[
  #strong[(1)]　時刻$t'$の電荷の位置は$(v t', 0, 0)$です。遅れた時刻の条件$c(t - t_"r") = abs(bold(r) - bold(w)(t_"r"))$で、$x - v t_"r" = x - v(t - u) = D + v u$なので
  $ c^2 u^2 = (D + v u)^2 + y^2 $
  です。$u$の2次方程式$(c^2 - v^2) u^2 - 2 D v u - (D^2 + y^2) = 0$の2つの解の積は負なので、正の解は1つで
  $ u = (D v + sqrt(c^2 D^2 + (c^2 - v^2) y^2)) / (c^2 - v^2) $
  です（根号の中は$D^2 v^2 + (c^2 - v^2)(D^2 + y^2) = c^2 D^2 + (c^2 - v^2) y^2$と整理しました）。

  #strong[(2)]　$R = c u$で、$bold(R)$の$x$成分は$D + v u$なので$bold(R) dot bold(v) = v (D + v u)$です。根号の部分を$S$と書くと
  $ R - (bold(R) dot bold(v)) / c = c u - v / c (D + v u) = (c^2 - v^2) / c u - (v D) / c = (D v + S) / c - (v D) / c = S / c $
  で、$S \/ c = sqrt(D^2 + (1 - v^2 \/ c^2) y^2)$です。したがって
  $ phi = q / (4 pi epsilon_0 sqrt(D^2 + (1 - v^2 \/ c^2) y^2)) $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　ポテンシャルの絶対値は、動く電荷の方が大きくなります。$D=0$とおくと
  $ phi = 1 / (4 pi epsilon_0) q / (abs(y) sqrt(1 - v^2 \/ c^2)) $
  で、静止した電荷の$q \/ (4 pi epsilon_0 abs(y))$の$1 \/ sqrt(1 - v^2 \/ c^2)$倍です。$v = 0.60 c$なら1.25倍です。速く動く電荷のポテンシャルは、運動に垂直な向きに強まり、$y = 0$の直線上（$abs(D)$だけで決まる）とは違う形になります。
  ]
]
