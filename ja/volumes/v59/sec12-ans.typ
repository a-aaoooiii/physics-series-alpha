#import "/template/physics.typ": *

#ans-chapter([第12節　音波])

#answer("s12.1", [12.1], aim: [気体の音速を温度と気体の種類で表し、管の端での圧力の条件から、共鳴の振動数を求められること。], back: [#box[第11巻第5節]の定在波と境界条件])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分子1~つの質量$m$は$M slash N_"A"$、$R = N_"A" k_"B"$なので、$k_"B" T slash m = R T slash M$です。したがって$c = sqrt(gamma R T slash M)$です。比は
  $ sqrt(303.15 / 273.15) approx 1.05 $
  で、30~°Cの音速は0~°Cより5%ほど大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]
  $ c = sqrt((5 slash 3 times 8.31 times 293) / (4.0 times 10^(-3))) "m/s" med approx 1.0 times 10^3 "m/s" $
  で、空気の約3~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　閉じた端では空気が動かず、オイラー方程式から$partial p' slash partial x = 0$です。開いた端では$p' = 0$です。圧力の変化について、#box[第11巻]の「一方が自由端、他方が固定端」の弦と同じ条件なので、管の長さが4#sym.wj;分の1波長の奇数倍になります。振動数は$(2 n - 1) c slash (4 L)$で、$343 slash 1.2$~Hz $approx 286$~Hz、その3~倍の858~Hz、5~倍の$1.43$~kHzです。
  ]
]

#answer("s12.2", [12.2], aim: [1#sym.wj;次まで書いた式から速度も波動方程式に従うことを導き、平面波の変位・圧力・強さの関係を使って、空気と水の音をくらべられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v_x = (P slash (rho_0 c)) cos(k x - omega t)$を$t$で積分して
  $ u_x = -P / (rho_0 c omega) sin(k x - omega t) $
  です。$omega = c k$なので
  $ (partial u_x) / (partial x) = -(P k) / (rho_0 c omega) cos(k x - omega t) = -P / (rho_0 c^2) cos(k x - omega t) $
  で、#h(1.2pt)$-rho_0 c^2 thin partial u_x slash partial x = p'$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x$だけによるゆらぎで、1#sym.wj;次まで書いた連続の式とオイラー方程式は
  $ (partial rho') / (partial t) + rho_0 (partial v_x) / (partial x) = 0, quad rho_0 (partial v_x) / (partial t) = -(partial p') / (partial x) = -c^2 (partial rho') / (partial x) $
  です。オイラー方程式を$t$で微分し、連続の式を入れると
  $ rho_0 (partial^2 v_x) / (partial t^2) = -c^2 (partial) / (partial x) (partial rho') / (partial t) = rho_0 c^2 (partial^2 v_x) / (partial x^2) $
  で、$v_x$も速さ$c$の波動方程式に従います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　水では$rho_0 c = 1.0 times 10^3 times 1.5 times 10^3 "kg/(m²·s)" med = 1.5 times 10^6 "kg/(m²·s)"$で、空気の$413 "kg/(m²·s)"$の約3600~倍です。$I = P^2 slash (2 rho_0 c)$から
  $ P = sqrt(2 rho_0 c I) = sqrt(2 times 1.5 times 10^6 times 1.2 times 10^(-3)) "Pa" med approx 60 "Pa" $
  で、水の速さの振れ幅は$P slash (rho_0 c) = 60 slash (1.5 times 10^6)$~#box[m/s] $= 4.0 times 10^(-5)$~#box[m/s]です。#study-ref("read-15")[解説例「大きな音のゆらぎの大きさ」]の空気（1.0~Pa、$2.4 times 10^(-3)$~#box[m/s]）とくらべると、同じ強さでも、水では圧力が約60~倍、速さが約60#sym.wj;分の1です。
  ]
]

#answer("s12.3", [12.3], aim: [固体の運動方程式を成分で確かめ、縦波と横波の速さの比や到着時間の差を使えること。], back: [#box[第11節]ステップ2・3のフックの法則とポアソン比])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_(x x) = lambda nabla dot bold(u) + 2 mu thin partial u_x slash partial x$、$sigma_(x y) = mu (partial u_x slash partial y + partial u_y slash partial x)$、$sigma_(x z) = mu (partial u_x slash partial z + partial u_z slash partial x)$を微分して足すと
  $ f_x = lambda (partial (nabla dot bold(u))) / (partial x) + mu nabla^2 u_x + mu (partial) / (partial x) ((partial u_x) / (partial x) + (partial u_y) / (partial y) + (partial u_z) / (partial z)) = (lambda + mu) (partial (nabla dot bold(u))) / (partial x) + mu nabla^2 u_x $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nu_"P" = lambda slash (2 (lambda + mu))$から$lambda slash mu = 2 nu_"P" slash (1 - 2 nu_"P")$なので
  $ c_"L" / c_"T" = sqrt((lambda + 2 mu) / mu) = sqrt((2 (1 - nu_"P")) / (1 - 2 nu_"P")) $
  です。$nu_"P" = 0.25$では$sqrt(3) approx 1.73$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　距離を$d$とすると、$d slash 3.5 - d slash 6.0 = 10$（kmとs）なので
  $ d = 10 / (1 slash 3.5 - 1 slash 6.0) "km" med approx 84 "km" $
  です。
  ]
]
