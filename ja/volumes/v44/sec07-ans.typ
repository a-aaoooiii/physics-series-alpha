#import "/template/physics.typ": *

#ans-chapter([第7節　散乱の設定])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [平面波と球面波が、ポテンシャルが0の領域で方程式を満たすか確かめること。])[
  #strong[(1)]　$r u = ee^(ii k r)$なので、$dif^2 (r u) slash upright(d) r^2 = -k^2 ee^(ii k r)$です。$r$で割って$nabla^2 u = -k^2 u$です。

  #strong[(2)]　$ee^(ii k z)$は$z$だけの関数で、#h(1.2pt)$partial^2 slash partial z^2$で$-k^2$~倍になるので、#h(1.2pt)$nabla^2 ee^(ii k z) = -k^2 ee^(ii k z)$です。

  #strong[(3)]　時間の因子をかけると
  $ ee^(-ii k r) / r ee^(-ii omega t) = ee^(-ii (k r + omega t)) / r $
  で、位相が一定の面は$r = -omega t slash k + med "一定"$と、時間とともに中心へ縮みます。中心へ集まってくる波なので、標的から出ていく散乱された波には使いません。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [平面波と球面波の確率流を計算し、微分断面積の式を導けること。], back: [#box[第38巻]#box[第5節]の確率流])[
  #strong[(1)]　$psi^* partial psi slash partial z = ee^(-ii k z) (ii k) ee^(ii k z) = ii k$なので、$j_z = (ℏ slash m) k$です。

  #strong[(2)]　$partial psi slash partial r = f (ii k slash r - 1 slash r^2) ee^(ii k r)$なので
  $ psi^* (partial psi) / (partial r) = abs(f)^2 / r (ii k / r - 1 / r^2) = abs(f)^2 ((ii k) / r^2 - 1 / r^3) $
  です。$1 slash r^3$の項は実数なので虚部には入らず、$j_r = (ℏ k slash m) abs(f)^2 slash r^2$です。

  #strong[(3)]　立体角$dif Omega$の面積$r^2 dif Omega$を単位時間に通る数は$j_r r^2 dif Omega = (ℏ k slash m) abs(f)^2 dif Omega$です。入ってくる流れ$J = ℏ k slash m$で割ると、$dif sigma slash upright(d) Omega = abs(f)^2$です。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [剛体球の断面積を求め、散乱振幅から標的の大きさを見積もれること。])[
  #strong[(1)]　$dif b slash upright(d) theta = -(a slash 2) sin(theta slash 2)$なので
  $ b / (sin theta) abs((dif b) / (upright(d) theta)) = (a cos(theta slash 2) dot (a slash 2) sin(theta slash 2)) / (2 sin(theta slash 2) cos(theta slash 2)) = a^2 / 4 $
  です。向きによらないので、$sigma = 4 pi times a^2 slash 4 = pi a^2$で、球を正面から見た面積です。

  #strong[(2)]　$sigma = 4 pi times (5 "fm")^2 approx 314 space "fm"^2$で、$1 "b" = 100 space "fm"^2$なので約3.1~bです。剛体球なら$pi a^2 = 4 pi abs(f)^2$から、半径$a = 2 abs(f) = 10$~fmにあたります。

  #strong[(3)]　$u = cos theta$、$dif Omega = 2 pi dif u$とします。#h(1.2pt)$integral_(-1)^1 (1 + u)^2 dif u = 8 slash 3$なので
  $ sigma = 2 pi abs(A)^2 times 8 / 3 = (16 pi) / 3 abs(A)^2 $
  です。
]
]
