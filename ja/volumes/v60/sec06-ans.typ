#import "/template/physics.typ": *

#ans-chapter([第6節　ブラソフ方程式])

#answer("s6.1", [6.1], aim: [エネルギーだけの関数が定常なブラソフ方程式を満たすことを確かめ、速度で積分してボルツマン分布を出せること。], back: [#box[第6節]ステップ5の定常解と#box[第1節]ステップ1の電子の密度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$f$の指数の中を$-epsilon slash (k_"B" T)$（$epsilon = m v^2 slash 2 + q phi$）とおくと
  $ (partial f) / (partial x) = -(q phi'(x)) / (k_"B" T) f, quad (partial f) / (partial v) = -(m v) / (k_"B" T) f $
  です。これを入れると
  $ v (partial f) / (partial x) - q / m phi'(x) (partial f) / (partial v) = -(q v phi') / (k_"B" T) f + (q v phi') / (k_"B" T) f = 0 $
  で、満たします。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ガウス分布の積分$integral_(-infinity)^infinity sqrt(m slash (2 pi k_"B" T)) ee^(-m v^2 slash (2 k_"B" T)) dif v = 1$から、$n(x) = n_0 ee^(-q phi(x) slash (k_"B" T))$です。#box[第1節]のボルツマン分布です。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.35em)
#answer("s6.2", [6.2], aim: [ブラソフ方程式を速度で平均して、連続の式と、圧力をふくむ流体の運動方程式を導けること。], back: [#box[第6節]ステップ6の速度積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral partial f slash partial t dif v = partial n slash partial t$、#h(1.2pt)$integral v thin partial f slash partial x dif v = partial (n u) slash partial x$です。第3#sym.wj;項は、#h(1.2pt)$integral partial f slash partial v dif v = [f]_(-infinity)^infinity = 0$なので0です。よって$partial n slash partial t + partial (n u) slash partial x = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　部分積分で、#h(1.2pt)$integral v thin partial f slash partial v dif v = [v f]_(-infinity)^infinity - integral f dif v = -n$です（速さが大きいところでは$v f -> 0$）。方程式に$v$をかけて積分すると
  $ (partial (n u)) / (partial t) + (partial) / (partial x) integral v^2 f dif v - (q E) / m n = 0 $
  で、移項すれば求める式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$integral v^2 f dif v = n u^2 + p slash m$を入れて、#h(1.2pt)$partial (n u) slash partial t + partial (n u^2) slash partial x$を展開すると
  $ u ((partial n) / (partial t) + (partial (n u)) / (partial x)) + n ((partial u) / (partial t) + u (partial u) / (partial x)) $
  です。最初のかっこは（1）から0なので、$n (partial u slash partial t + u thin partial u slash partial x) + (1 slash m) partial p slash partial x = q E n slash m$で、$m$をかけると求める式になります。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.35em)
#answer("s6.3", [6.3], aim: [逆向きの2~つのビームの分散関係を導き、ゆらぎが時間とともに大きくなる場合があることを確かめられること。], back: [#box[第6節]ステップ7・8の分散関係と部分積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~つあたりの分布は$F_0 (v) = (delta(v - u_0) + delta(v + u_0)) slash 2$です（$delta$は、その点だけに集まった分布を表す関数で、#h(1.2pt)$integral delta(v - a) g(v) dif v = g(a)$）。$u = omega slash k$として
  $ integral F_0 / (v - u)^2 dif v = 1 / 2 (1 / (u_0 - u)^2 + 1 / (u_0 + u)^2) $
  なので、分散関係は$1 = (omega_"p"^2 slash (2 k^2)) (k^2 slash (omega - k u_0)^2 + k^2 slash (omega + k u_0)^2)$で、求める式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　通分すると$1 = omega_"p"^2 (omega^2 + k^2 u_0^2) slash (omega^2 - k^2 u_0^2)^2$です。$omega_"p" = 1$の単位で$x = omega^2$、$k^2 u_0^2 = 1 slash 2$とおくと
  $ (x - 1 / 2)^2 = x + 1 / 2, quad x^2 - 2 x - 1 / 4 = 0, quad x = 1 plus.minus sqrt(5) / 2 $
  です。$x = 1 - sqrt(5) slash 2 approx -0.118$では$omega^2 < 0$で、$omega = plus.minus ii sqrt(0.118) omega_"p" approx plus.minus 0.34 ii omega_"p"$です。$ee^(-ii omega t)$は$omega = 0.34 ii omega_"p"$のとき$ee^(0.34 omega_"p" t)$となり、ゆらぎは時間とともに大きくなります。

  大きくなる割合は$0.34 omega_"p"$です。エネルギーは、ビームの運動エネルギーからきます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s6.4", [6.4], aim: [相空間の流れが縮まないことの意味と、係数3の出どころを確かめられること。], back: [#box[第6節]ステップ3の相空間とステップ8の熱運動の補正])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(a) = -(b slash m) bold(v)$なので$nabla_(bold(v)) dot bold(a) = -3 b slash m$で、0ではありません。相空間の点の集まりの体積は$ee^(-3 b t slash m)$~倍に縮みます。ステップ3の式のかっこの中の$f nabla_(bold(v)) dot bold(a) = -(3 b slash m) f$が残り、道すじに沿って$f$は$(3 b slash m) f$の割合でふえるので、変わらないとはいえません。道すじに沿って$f$が変わらないのは、ローレンツ力のように$nabla_(bold(v)) dot bold(a) = 0$の力のときです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$v$の平均は0、$v^2$の平均は$integral_(-a)^a v^2 slash (2 a) dif v = a^2 slash 3$です。ステップ8と同様に
  $ 1 approx omega_"p"^2 / omega^2 (1 + (k^2 a^2) / omega^2), quad omega^2 approx omega_"p"^2 + k^2 a^2 = omega_"p"^2 + 3 k^2 (a^2 / 3) $
  で、$v^2$の平均$a^2 slash 3$の前の係数は3です。係数3は展開の$3 v^2 slash u^2$からきていて、分布の形によりません（1~次元で、熱の出入りのない圧縮の$p prop n^3$の指数にあたります）。
  ]
]
