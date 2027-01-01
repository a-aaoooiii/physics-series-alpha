#import "/template/physics.typ": *

#ans-chapter([第6節　平行移動と測地線])

#set par(leading:0.93em)
#answer("s6.1", [6.1], aim: [極座標で平行移動と測地線の式を確かめること。], back: [#box[第6節]ステップ1・4の曲線に沿った微分と測地線])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　円の上では$upright(d) r slash upright(d) s = 0$、$upright(d) phi slash upright(d) s = 1$なので、$Gamma^k_(i j)$の$i$は$phi$だけが残ります。$Gamma^r_(phi phi) = -R$、$Gamma^phi_(phi r) = 1 slash R$を使うと
  $ (dif V^r) / (dif phi) - R V^phi = 0, quad (dif V^phi) / (dif phi) + 1 / R V^r = 0 $
  です。$V^r = cos phi$、$V^phi = -sin phi slash R$を入れると
  $ -sin phi - R times (-(sin phi) / R) = 0, quad -(cos phi) / R + (cos phi) / R = 0 $
  です。#study-ref("read-1")[解説例「一様なベクトルを極座標で表す」]のとおり、常に$x$の正の向きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　極座標の測地線の方程式は、#study-ref("read-4")[解説例「極座標の加速度」]の加速度を0とおいた
  $ dot.double(r) - r dot(phi)^2 = 0, quad dot.double(phi) + 2 / r dot(r) dot(phi) = 0 $
  です。$r = sqrt(1 + s^2)$、$phi = arctan s$から
  $ dot(r) = s / sqrt(1 + s^2), quad dot.double(r) = 1 / (1 + s^2)^(3 slash 2), quad dot(phi) = 1 / (1 + s^2), quad dot.double(phi) = -(2 s) / (1 + s^2)^2 $
  です。$r dot(phi)^2 = sqrt(1 + s^2) slash (1 + s^2)^2 = 1 slash (1 + s^2)^(3 slash 2)$なので、1~つめの式は満たします。また
  $ 2 / r dot(r) dot(phi) = 2 / sqrt(1 + s^2) times s / sqrt(1 + s^2) times 1 / (1 + s^2) = (2 s) / (1 + s^2)^2 $
  なので、2~つめの式も満たします。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　(2)の$dot(r)$、$dot(phi)$から
  $ dot(r)^2 + r^2 dot(phi)^2 = s^2 / (1 + s^2) + (1 + s^2) times 1 / (1 + s^2)^2 = 1 $
  で、一定です。$y = s$は直線に沿って測った長さそのものなので、速さは1です。
  ]
]

#answer("s6.2", [6.2], aim: [緯線に沿った平行移動の解を確かめ、球面の測地線の保存量を使って経線と大円を調べられること。], back: [#study-ref("qin3")[入口テスト3]の保存量、#box[第6節]ステップ3・6の緯線と大円])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u = U cos(phi cos theta_0)$、$w = -U sin(phi cos theta_0)$を微分すると
  $ (dif u) / (dif phi) = -U cos theta_0 sin(phi cos theta_0) = cos theta_0 thin w, quad (dif w) / (dif phi) = -U cos theta_0 cos(phi cos theta_0) = -cos theta_0 thin u $
  で、方程式を満たします。$theta_0 = 60 degree$では$cos theta_0 = 1 slash 2$なので、1~周（$phi = 2 pi$）で角$2 pi times 1 slash 2 = pi$、つまり$180 degree$~回ります。$u = -U$、$w = 0$で、南向きだったベクトルが北を向いています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　球面では$L = (1 slash 2) a^2 (dot(theta)^2 + sin^2 theta thin dot(phi)^2)$です。$L$が$phi$を含まないので
  $ dif / (dif s) (a^2 sin^2 theta thin dot(phi)) = 0 $
  で、$sin^2 theta thin dot(phi)$は一定です。経線$phi = phi_0$、$theta = alpha s + beta$（$alpha$、$beta$は定数）を測地線の方程式
  $ dot.double(theta) - sin theta cos theta thin dot(phi)^2 = 0, quad dot.double(phi) + 2 (cos theta) / (sin theta) dot(theta) dot(phi) = 0 $
  に入れると、$dot(phi) = 0$、$dot.double(phi) = 0$、$dot.double(theta) = 0$なので、どちらも満たします。経線は、北極と南極を通る大円です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　緯線に沿った道は、半径$6371 cos 45 degree$ kmの円の$1 slash 4$なので
  $ 6371 times 0.7071 times pi / 2 approx 7076 "km" $
  です。大円の道の長さは、球の中心から2~点へのベクトルのなす角$sigma$で決まります。地球の半径を$R$として
  $ bold(A) = R(cos 45 degree, 0, sin 45 degree), quad bold(B) = R(0, cos 45 degree, sin 45 degree), quad cos sigma = (bold(A) dot bold(B)) / R^2 = sin^2 45 degree = 1 / 2 $
  なので$sigma = 60 degree = pi slash 3$で、長さは$6371 times pi slash 3 approx 6672$~kmです。大円の道のほうが、約400~km短くなります。
  ]
]

#answer("s6.3", [6.3], aim: [測地線の方程式を変分と共変微分の両方から確かめ、計量が一定の面では測地線が直線になることを説明できること。], back: [#study-ref("qin3")[入口テスト3]の変分、#box[第6節]ステップ2の内積])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r$について、#h(1.2pt)$partial L slash partial dot(r) = dot(r)$、#h(1.2pt)$partial L slash partial r = r dot(phi)^2$なので
  $ dot.double(r) - r dot(phi)^2 = 0 $
  です。$phi$について、#h(1.2pt)$partial L slash partial dot(phi) = r^2 dot(phi)$、#h(1.2pt)$partial L slash partial phi = 0$なので
  $ dif / (dif s) (r^2 dot(phi)) = r^2 dot.double(phi) + 2 r dot(r) dot(phi) = 0 $
  で、$r^2$で割ると$dot.double(phi) + (2 slash r) dot(r) dot(phi) = 0$です。これは#study-ref("read-4")[解説例「極座標の加速度」]の$a^r = 0$、$a^phi = 0$と同じ式です。平らな面の測地線は、加速度が0の運動、つまり一定の速さの直線です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ふつうの微分で積の微分をすると
  $ dif / (dif s) (g_(i j) U^i V^j) = partial_k g_(i j) dot(x)^k U^i V^j + g_(i j) (dif U^i) / (dif s) V^j + g_(i j) U^i (dif V^j) / (dif s) $
  です。$upright(d) U^i slash upright(d) s = D U^i slash upright(d) s - Gamma^i_(k l) dot(x)^k U^l$（$V$も同じ）を入れ、和の文字を付けかえてまとめると
  $ dif / (dif s) (g_(i j) U^i V^j) = (partial_k g_(i j) - Gamma^l_(k i) g_(l j) - Gamma^l_(k j) g_(i l)) dot(x)^k U^i V^j + g_(i j) (D U^i) / (dif s) V^j + g_(i j) U^i (D V^j) / (dif s) $
  です。かっこの中は、下の添字ごとに$-Gamma$の項を足した$nabla_k g_(i j)$です。これが0なので、第1~項が消えて、ステップ2の式になります。

  $nabla g = 0$は、「計量（内積の決め方）が平行移動と両立している」ことを表します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　計量の成分$g_(phi phi) = b^2$、$g_(z z) = 1$が定数なので、クリストッフェル記号はすべて0です。測地線の方程式は$dot.double(phi) = 0$、$dot.double(z) = 0$で、$phi = s$、$z = k s$はどちらも満たします。円柱を切り開くと、$X = b phi$、$z$が平面の直交座標になり（$upright(d) s^2 = upright(d) X^2 + upright(d) z^2$）、らせんは傾き$k slash b$の直線$z = (k slash b) X$に見えます。
  ]
]
