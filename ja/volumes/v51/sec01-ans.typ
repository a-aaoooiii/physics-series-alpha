#import "/template/physics.typ": *

#ans-chapter([第1節　場のラグランジアン])

#answer("s1.1", [1.1], aim: [4#sym.wj;元の形のラグランジアン密度からクライン-ゴルドン方程式を導き、平面波のエネルギーの密度を求め、相互作用の項の単位を判断し、その項があってもエネルギーが保存することを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$partial_mu phi thin partial^mu phi = eta^(mu nu) partial_mu phi thin partial_nu phi$なので、#h(1.2pt)$partial cal(L) slash partial (partial_mu phi) = -eta^(mu nu) partial_nu phi = -partial^mu phi$、#h(1.2pt)$partial cal(L) slash partial phi = -m^2 phi$です。方程式は
  $ -partial_mu partial^mu phi + m^2 phi = 0 $
  です。#h(1.2pt)$partial_mu partial^mu = -partial_t^2 + nabla^2$なので、$(nabla^2 - partial_t^2 - m^2) phi = 0$で、クライン-ゴルドン方程式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$pi = dot(phi) = A omega sin(bold(k) dot bold(x) - omega t)$、#h(1.2pt)$nabla phi = -A bold(k) sin(bold(k) dot bold(x) - omega t)$なので
  $ cal(H) = 1 / 2 A^2 (omega^2 + k^2) sin^2(bold(k) dot bold(x) - omega t) + 1 / 2 m^2 A^2 cos^2(bold(k) dot bold(x) - omega t) $
  です。$sin^2$と$cos^2$の時間平均はどちらも$1 slash 2$で、$k^2 + m^2 = omega^2$なので、平均は
  $ A^2 / 4 (omega^2 + k^2 + m^2) = A^2 / 4 times 2 omega^2 = 1 / 2 omega^2 A^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$cal(L)$と$phi^4$はどちらも$"eV"^4$なので、$lambda$は単位のない数です。#h(1.2pt)$partial cal(L) slash partial phi = -m^2 phi - (lambda slash 6) phi^3$なので、方程式は$dot.double(phi) - nabla^2 phi + m^2 phi + (lambda slash 6) phi^3 = 0$です。$pi = dot(phi)$のままなので、エネルギーの密度は
  $ cal(H) = 1 / 2 pi^2 + 1 / 2 (nabla phi)^2 + 1 / 2 m^2 phi^2 + lambda / (4!) phi^4 $
  です。ステップ4と同じく$nabla phi dot nabla dot(phi)$の項を部分積分すると
  $ (dif H) / (dif t) = integral dot(phi) (dot.double(phi) - nabla^2 phi + m^2 phi + lambda / 6 phi^3) dif^3 x = 0 $
  で、かっこの中は、いま書いた場の方程式から0です。
  ]
]

#answer("s1.2", [1.2], aim: [複素スカラー場を2~つの実スカラー場に分け、保存する流れの成分を書いて連続の式を示し、#box[第50巻]の密度との関係を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$abs(dot(phi))^2 = dot(phi)^* dot(phi) = (1 slash 2)(dot(phi)_1 - ii dot(phi)_2)(dot(phi)_1 + ii dot(phi)_2) = (1 slash 2)(dot(phi)_1^2 + dot(phi)_2^2)$で、ほかの2~つの項も同じなので
  $ cal(L) = (1 / 2 dot(phi)_1^2 - 1 / 2 (nabla phi_1)^2 - 1 / 2 m^2 phi_1^2) + (1 / 2 dot(phi)_2^2 - 1 / 2 (nabla phi_2)^2 - 1 / 2 m^2 phi_2^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　積を展開すると
  $ phi^* dot(phi) = 1 / 2 (phi_1 dot(phi)_1 + phi_2 dot(phi)_2) + ii / 2 (phi_1 dot(phi)_2 - phi_2 dot(phi)_1) $
  なので、$j^0 = ii (phi^* dot(phi) - phi dot(phi)^*) = -2 "Im"(phi^* dot(phi))$で
  $ j^0 = phi_2 dot(phi)_1 - phi_1 dot(phi)_2, quad bold(j) = phi_1 nabla phi_2 - phi_2 nabla phi_1 $
  です。$dot.double(phi)_a = nabla^2 phi_a - m^2 phi_a$（$a = 1, 2$）を使うと
  $ partial_t j^0 = phi_2 dot.double(phi)_1 - phi_1 dot.double(phi)_2 = phi_2 nabla^2 phi_1 - phi_1 nabla^2 phi_2, quad nabla dot bold(j) = phi_1 nabla^2 phi_2 - phi_2 nabla^2 phi_1 $
  です（$dot(phi)_1 dot(phi)_2$、#h(1.2pt)$nabla phi_1 dot nabla phi_2$、$m^2$の項は打ち消し合います）。足すと$partial_t j^0 + nabla dot bold(j) = 0$です。$phi_2 = 0$なら$j^0 = 0$で、実数の場は電荷をもちません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$phi^* dot(phi)$のうち、時間で平均して残るのは$-ii omega abs(a)^2 + ii omega abs(b)^2$なので、$j^0$の時間平均は
  $ ii times 2 ii omega (abs(b)^2 - abs(a)^2) = 2 omega (abs(a)^2 - abs(b)^2) $
  です。#box[第50巻]の密度の時間平均$(omega slash m)(abs(a)^2 - abs(b)^2)$の$2 m$~倍で、ステップ6の式を読むのとおりです。
  ]
]

#answer("s1.3", [1.3], aim: [ばねの床に乗った弦が、1~次元のスカラー場と同じ形のラグランジアン密度をもつことを確かめ、質量にあたる量を求められること。], back: [#box[第31巻]#sym.wj;#box[第8節]の弦のラグランジアン密度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u = phi slash sqrt(rho)$とおくと$cal(L) = (1 slash 2) phi_t^2 - (S slash (2 rho)) phi_x^2 - (kappa slash (2 rho)) phi^2$です。$tau = v t$とすると$phi_t = v phi_tau$なので
  $ cal(L) = v^2 (1 / 2 phi_tau^2 - 1 / 2 phi_x^2 - 1 / 2 kappa / S phi^2) $
  で、かっこの中は1~次元のスカラー場のラグランジアン密度で、$m^2 = kappa slash S$です。前の$v^2$と、$dif t = upright(d) tau slash v$は作用全体の定数倍なので、方程式を変えません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$m = sqrt(kappa slash S) = sqrt(1.0 times 10^2 slash (1.0 times 10^2)) space "m"^(-1) = 1.0 space "m"^(-1)$です。いちばん低い角振動数は$k -> 0$の$omega = v m = sqrt(kappa slash rho) = sqrt(1.0 times 10^2 slash (1.0 times 10^(-2)))$~#box[rad/s] $= 1.0 times 10^2$~#box[rad/s]で、#box[第31巻]#sym.wj;#box[第8節]で求めた値と同じです。
  ]
]
