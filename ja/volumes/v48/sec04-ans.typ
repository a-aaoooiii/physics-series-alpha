#import "/template/physics.typ": *

#ans-chapter([第4節　自由落下は測地線])

#answer("s4.1", [4.1], aim: [慣性系で、折れた世界線ほど固有時が短くなることを計算し、時間的な世界線には最長はあっても最短はないことを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　どの区間も速さ0.8なので、固有時は
  $ tau = 10 times sqrt(1 - 0.8^2) = 10 times 0.6 = 6 med "年" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　行きの時間を$t_1$、帰りの時間を$t_2$とすると、行きと帰りの距離が等しく、合計が10~年なので
  $ 0.6 t_1 = 0.8 t_2, quad t_1 + t_2 = 10 quad -> quad t_1 = 40 / 7, quad t_2 = 30 / 7 $
  です。固有時は
  $ tau = 40 / 7 times 0.8 + 30 / 7 times 0.6 = 32 / 7 + 18 / 7 = 50 / 7 approx 7.1 med "年" $
  で、（1）の6~年と図4.1の8~年のあいだにあり、どれも残る双子の10~年より短くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$V = 1$では$sqrt(1 - V^2) = 0$なので、光の世界線の固有時は0です。速さを光に近づけた往復の道では、固有時$10 sqrt(1 - V^2)$はいくらでも0に近づくので、時間的な世界線の固有時には、いちばん短いものはありません。停留するのは、いちばん長いもの（まっすぐな世界線）だけです。
  ]
]

#answer("s4.2", [4.2], aim: [加速する系の測地線方程式を自分で導き、保存量と規格化の条件から速さを求め、落ちる物体が地平線に近づくことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x$について、#h(1.2pt)$partial L slash partial dot(x) = dot(x)$、#h(1.2pt)$partial L slash partial x = -g (1 + g x) dot(t)^2$なので
  $ dot.double(x) + g (1 + g x) dot(t)^2 = 0 $
  です。$t$について、#h(1.2pt)$partial L slash partial dot(t) = -(1 + g x)^2 dot(t)$、#h(1.2pt)$partial L slash partial t = 0$なので
  $ dif / (dif tau) ((1 + g x)^2 dot(t)) = (1 + g x)^2 dot.double(t) + 2 g (1 + g x) dot(x) dot(t) = 0 $
  で、$(1 + g x)^2$で割るとステップ4の2~つめの式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　（1）の2~つめの式から、$E = (1 + g x)^2 dot(t)$は一定です。規格化の条件$g_(mu nu) u^mu u^nu = -1$は
  $ -(1 + g x)^2 dot(t)^2 + dot(x)^2 = -1 $
  なので、$dot(t) = E slash (1 + g x)^2$を入れて
  $ dot(x)^2 = (1 + g x)^2 dot(t)^2 - 1 = E^2 / (1 + g x)^2 - 1 $
  です。$x = 0$で静止していた物体では、$dot(t) = 1$から$E = 1$です。$dot(x)^2 = 1 slash (1 + g x)^2 - 1 >= 0$なので$(1 + g x)^2 <= 1$、つまり$x <= 0$です（$x > -1 slash g$の範囲）。物体は下へしか動けず、落ちていきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$t -> infinity$で$cosh(g t) -> infinity$なので、$1 slash cosh(g t) -> 0$で、$x -> -1 slash g$です。そこでは$g_(t t) = -(1 + g x)^2 = -(1 - 1)^2 = 0$で、静止した時計が止まって見える場所（地平線）です。
  ]
]

#answer("s4.3", [4.3], aim: [自由落下の放物線が固有時をいちばん長くすることを、積分と最大値の計算で確かめ、その大きさをSIで見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(z) = k (T - 2 t)$です。2~つの積分は
  $ integral_0^T g z dif t = g k integral_0^T (T t - t^2) dif t = g k (T^3 / 2 - T^3 / 3) = (g k T^3) / 6 $
  $ integral_0^T 1 / 2 dot(z)^2 dif t = k^2 / 2 integral_0^T (T - 2 t)^2 dif t = k^2 / 2 times T^3 / 3 = (k^2 T^3) / 6 $
  です（2~つめは$u = T - 2 t$とおくと$(1 slash 2) integral_(-T)^T u^2 dif u = T^3 slash 3$）。差は$(T^3 slash 6)(g k - k^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g k - k^2$を$k$で微分すると$g - 2 k$で、$k = g slash 2$で0になり、そこで最大です。そのときの道は
  $ z = g / 2 t (T - t) = (g T) / 2 t - 1 / 2 g t^2 $
  で、初速$g T slash 2$で投げ上げ、加速度$g$で減速するボールの道そのものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = g slash 2$では$(T^3 slash 6)(g^2 slash 2 - g^2 slash 4) = g^2 T^3 slash 24$です。SIに戻すには、#box[第3節]の置きかえのとおり、固有時と$T$を$c$~倍し、$g$を$g slash c^2$にします。ふえる固有時の$c$~倍が$(g slash c^2)^2 (c T)^3 slash 24 = g^2 T^3 slash (24 c)$になるので、ふえる固有時は
  $ (g^2 T^3) / (24 c^2) = (9.8^2 times 2^3) / (24 times (3.0 times 10^8)^2) approx 3.6 times 10^(-16) "s" $
  です。
  ]
]
