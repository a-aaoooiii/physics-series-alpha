#import "/template/physics.typ": *

#ans-chapter([第1節　デバイ遮蔽])

#answer("s1.1", [1.1], aim: [電子とイオンがともにボルツマン分布に従うとき、デバイの長さの逆数の2乗が両者の項の和になることを導けますか。], back: [#box[第1節]ステップ1・2の電荷密度の近似])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$e phi$が$k_"B" T_e$と$k_"B" T_i$より小さいところでは、$ee^x approx 1 + x$から
  $ n_e approx n_0 (1 + (e phi) / (k_"B" T_e)), quad n_i approx n_0 (1 - (e phi) / (k_"B" T_i)) $
  です。$rho = e (n_i - n_e) approx -n_0 e^2 phi (1 slash (k_"B" T_e) + 1 slash (k_"B" T_i))$をポアソン方程式に入れると
  $ nabla^2 phi = -rho / epsilon_0 = ((n_0 e^2) / (epsilon_0 k_"B" T_e) + (n_0 e^2) / (epsilon_0 k_"B" T_i)) phi $
  です。これを$nabla^2 phi = phi slash lambda_"D"^2$と書くと、$1 slash lambda_"D"^2$は2~つの項の和になります。イオンは電荷から遠ざかり、電子と同じ向きに電荷を隠すので、遮蔽が強まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T_i = T_e$なら、$1 slash lambda_"D"^2$はイオンが動かないときの2~倍なので、$lambda_"D"$は$1 slash sqrt(2) approx 0.71$~倍です。
  ]
]

#answer("s1.2", [1.2], aim: [遮蔽の雲の電荷を積分して、内側の電荷の合計が距離とともに減るようすを求め、ガウスの法則とポテンシャルの勾配が一致することを確かめられること。], back: [#box[第1節]ステップ4の球内の電荷と#box[第17巻第6節]のガウスの法則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　本文のステップ4の$rho_e = -epsilon_0 phi slash lambda_"D"^2$を使うと、半径$r$の球の内側の雲の電荷は
  $ integral_0^r rho_e 4 pi r'^2 dif r' = -Q / lambda_"D"^2 integral_0^r r' ee^(-r' slash lambda_"D") dif r' $
  です。部分積分で
  $ integral_0^r r' ee^(-r' slash lambda_"D") dif r' = lambda_"D"^2 (1 - (1 + r / lambda_"D") ee^(-r slash lambda_"D")) $
  なので、$Q$を足して
  $ Q_"内" (r) = Q - Q (1 - (1 + r / lambda_"D") ee^(-r slash lambda_"D")) = Q (1 + r / lambda_"D") ee^(-r slash lambda_"D") $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r = lambda_"D"$では$2 ee^(-1) approx 0.74$~倍、$r = 3 lambda_"D"$では$4 ee^(-3) approx 0.20$~倍です。デバイの長さの数倍で、電荷はほとんど隠されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$phi = (Q slash (4 pi epsilon_0)) ee^(-r slash lambda_"D") slash r$を微分すると
  $ -(dif phi) / (dif r) = Q / (4 pi epsilon_0) (ee^(-r slash lambda_"D") / (lambda_"D" r) + ee^(-r slash lambda_"D") / r^2) = Q / (4 pi epsilon_0 r^2) (1 + r / lambda_"D") ee^(-r slash lambda_"D") = (Q_"内" (r)) / (4 pi epsilon_0 r^2) $
  で、一致します。
  ]
]

#answer("s1.3", [1.3], aim: [eVで表した温度からデバイの長さとデバイ球の中の粒子の数を求め、身近な放電がプラズマの条件を満たすかを判断し、準中性のずれの大きさを見積もれること。], back: [#box[第1節]ステップ5・6のデバイ球と準中性])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k_"B" T = 1$~eVは約$1.16 times 10^4$~Kなので、$T approx 2.3 times 10^4$~Kです。
  $ lambda_"D" approx 69 sqrt((2.3 times 10^4) / (1.0 times 10^17)) "m" med approx 3.3 times 10^(-5) "m" $
  で、約33~μmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　管の太さとの比は$0.025 slash (3.3 times 10^(-5)) approx 7.6 times 10^2$です。デバイ球の中の電子の数は
  $ N_"D" = 4 / 3 pi times 1.0 times 10^17 times (3.3 times 10^(-5))^3 approx 1.5 times 10^4 $
  です。管はデバイの長さよりずっと太く、$N_"D"$も1よりずっと大きいので、管の中の気体はプラズマとしてふるまいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ6の式から
  $ (delta n) / n_0 lt.tilde lambda_"D"^2 / L^2 = (1 / (7.6 times 10^2))^2 approx 1.7 times 10^(-6) $
  です。管の太さはデバイの長さの760~倍ほどあるので、熱運動でできる電荷のかたよりは、電子の密度の100#sym.wj;万分の2ほどにすぎません。

  管の中では、正と負の電荷がほぼつり合っています（準中性）。
  ]
]
