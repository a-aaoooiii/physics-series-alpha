#import "/template/physics.typ": *

#ans-chapter([第8節　リッチテンソル])

#answer("s8.1", [8.1], aim: [2~次元の曲率テンソルをガウス曲率で書いた式を確かめ、負の曲率の面と、正負が入りまじるトーラスで、リッチテンソル・スカラー曲率・曲率の積分を計算できること。], back: [#box[第8節]ステップ2の縮約、#study-ref("read-8")[解説例「トーラスの曲率」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$i = 2$、$j = 1$、$k = 1$、$l = 2$を入れると
  $ R_(2 1 1 2) = K (g_(2 1) g_(1 2) - g_(2 2) g_(1 1)) = -K (g_(1 1) g_(2 2) - g_(1 2)^2) = -K g $
  です。#box[第7節]のステップ5の$R_(2 1 1 2) = -R_(1 2 1 2) = -K g$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$K = -1$なので、ステップ2から$R_(j l) = -g_(j l)$、$R = 2 K = -2$です。成分では
  $ R_(x x) = R_(y y) = -1 / y^2, quad R_(x y) = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g = b^2 (c + b cos v)^2$なので$sqrt(g) = b (c + b cos v)$です。#study-ref("read-8")[解説例「トーラスの曲率」]の$K$をかけると
  $ K sqrt(g) = (cos v) / (b (c + b cos v)) times b (c + b cos v) = cos v $
  で、トーラス全体（$u$も$v$も$0$から$2 pi$）で積分すると
  $ integral K dif A = integral_0^(2 pi) integral_0^(2 pi) cos v dif v dif u = 2 pi times 0 = 0 $
  です。外側の正の曲率と、内側の負の曲率が、ちょうど打ち消し合います。
  ]
]

#set par(leading:0.90em)
#answer("s8.2", [8.2], aim: [局所的に平らな座標で計量の2~階微分から曲率を求めること。], back: [#study-ref("qin5")[入口テスト5]の展開、#box[第8節]ステップ3・4の局所的に平らな座標])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　指定の点で0以外の成分は$Gamma^r_(phi phi) = -r_0$、$Gamma^phi_(r phi) = Gamma^phi_(phi r) = 1 slash r_0$です。ステップ3の式から
  $ x'^1 = x^1 + 1 / 2 Gamma^r_(phi phi) (x^2)^2 = (r - r_0) - r_0 / 2 phi^2 $
  $ x'^2 = x^2 + 1 / 2 (Gamma^phi_(r phi) + Gamma^phi_(phi r)) x^1 x^2 = phi + ((r - r_0) phi) / r_0 = (r phi) / r_0 $
  です。直交座標は、$cos phi = 1 - phi^2 slash 2 + dots.c$、$sin phi = phi + dots.c$から、2~次までで
  $ X = r (1 - phi^2 / 2) - r_0 = (r - r_0) - r_0 / 2 phi^2 + dots.c, quad Y = r phi + dots.c $
  です（$(r - r_0) phi^2$は3~次なので落とします）。$x'^1 = X$、$r_0 x'^2 = Y$で、新しい座標は、2~次まで直交座標そのもの（$x'^2$は$r_0$で割った目盛り）です。

  最後に$x'^2$を$r_0$~倍すれば、指定の点で$g' = delta$になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta = pi slash 2$では$sin theta = 1$、$cos theta = 0$なので
  $ Gamma^theta_(phi phi) = -sin theta cos theta = 0, quad Gamma^phi_(theta phi) = Gamma^phi_(phi theta) = (cos theta) / (sin theta) = 0 $
  で、ほかの成分ははじめから0です。計量の1~階微分$partial_theta g_(phi phi) = 2 a^2 sin theta cos theta$も、ここでは0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ4の式で$i = theta$、$j = phi$、$k = theta$、$l = phi$とおくと
  $ R_(theta phi theta phi) = 1 / 2 (partial_phi partial_theta g_(theta phi) + partial_theta partial_phi g_(phi theta) - partial_theta partial_theta g_(phi phi) - partial_phi partial_phi g_(theta theta)) $
  です。$g_(theta phi) = 0$と$g_(theta theta) = a^2$は定数なので、第3~項だけが残ります。
  $ a^2 sin^2 theta = a^2 / 2 (1 - cos 2 theta) $
  なので$partial_theta^2 g_(phi phi) = 2 a^2 cos 2 theta$で
  $ R_(theta phi theta phi) = -a^2 cos 2 theta = -a^2 cos pi = a^2 $
  です。#box[第7節]の$a^2 sin^2 theta$も、$theta = pi slash 2$で$a^2$です。
  ]
]

#answer("s8.3", [8.3], aim: [曲率テンソルの対称性を使って縮約の計算をし、縮約したビアンキの恒等式が、3~次元の球面や定数の項を足した形でも成り立つことを確かめられること。], back: [#box[第8節]ステップ4・6の対称性と縮約])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g^(j l) R^i""_(j l m) = g^(i n) g^(j l) R_(n j l m)$です。組を入れかえ、さらに後ろの2~つを入れかえると
  $ R_(n j l m) = R_(l m n j) = -R_(l m j n) $
  です。$g^(j l) R_(l m j n) = R^j""_(m j n) = R_(m n)$（上げた添字と3~つめの添字の縮約）なので
  $ g^(j l) R^i""_(j l m) = -g^(i n) R_(m n) = -g^(i n) R_(n m) = -R^i""_m $
  です（リッチテンソルは対称）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g^(i m) g_(m i) = delta^i_i = 3$、$g^(i m) g_(m l) = delta^i_l$なので
  $ R_(j l) = g^(i m) R_(m j i l) = 1 / a^2 (g^(i m) g_(m i) g_(j l) - g^(i m) g_(m l) g_(j i)) = 1 / a^2 (3 g_(j l) - g_(j l)) = (2 g_(j l)) / a^2 $
  です。$R = g^(j l) R_(j l) = 2 times 3 slash a^2 = 6 slash a^2$で
  $ R^(i j) - 1 / 2 g^(i j) R = (2 g^(i j)) / a^2 - (3 g^(i j)) / a^2 = -g^(i j) / a^2 $
  です。$a$は定数で、$g^(i j)$の共変微分は0（(3)の説明）なので、発散は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g^(i j) g_(j k) = delta^i_k$を共変微分すると、$delta^i_k$の成分は定数で、上と下の$Gamma$の項が打ち消すので右辺は0です。#h(1.2pt)$nabla g_(j k) = 0$と合わせて$(nabla_m g^(i j)) g_(j k) = 0$で、$g_(j k)$の逆行列をかけて$nabla_m g^(i j) = 0$です。したがって
  $ nabla_i (R^(i j) - 1 / 2 g^(i j) R + Lambda g^(i j)) = nabla_i (R^(i j) - 1 / 2 g^(i j) R) + Lambda nabla_i g^(i j) = 0 + 0 = 0 $
  です。
  ]
]
