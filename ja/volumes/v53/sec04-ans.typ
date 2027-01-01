#import "/template/physics.typ": *

#ans-chapter([第4節　強束縛近似])

#answer("s4.1", [4.1], aim: [ブロッホ和がブロッホの定理を満たすことを確かめ、小さな輪の行列を対角化し、帯の形から状態密度のふるまいを読めること。], back: [#box[第45巻]#sym.wj;#box[第3節]の状態密度と#box[第2節]ステップ2の輪の波数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$n' = n - 1$とおくと$ee^(ii k n a) = ee^(ii k a) ee^(ii k n' a)$で、$n'$も輪の上の$N$~個の番号をひとまわりするので
  $ psi_k (x + a) = 1 / sqrt(N) sum_n ee^(ii k n a) phi(x - (n - 1) a) = ee^(ii k a) 1 / sqrt(N) sum_(n') ee^(ii k n' a) phi(x - n' a) = ee^(ii k a) psi_k (x) $
  です（番号がくり返しても$ee^(ii k N a) = 1$なので食いちがいません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　番号を輪のように数えると、各行は対角に$epsilon_0$、両どなりに$-t$で
  $ H = mat(epsilon_0, -t, 0, -t; -t, epsilon_0, -t, 0; 0, -t, epsilon_0, -t; -t, 0, -t, epsilon_0) $
  です。$k a = 2 pi m slash 4$（$m = 0, 1, 2, 3$）として$c_n = ee^(ii k n a)$が固有ベクトルで、固有値は
  $ epsilon_0 - 2 t cos (pi m) / 2 = epsilon_0 - 2 t, quad epsilon_0, quad epsilon_0 + 2 t, quad epsilon_0 $
  です。$m = 1$と$m = 3$（$k = plus.minus pi slash (2 a)$）の$epsilon_0$が2重に縮退しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　状態は$k$の上に間隔$2 pi slash (N a)$で等しく並び、1~つのエネルギーに$plus.minus k$の2~つがあります。幅$upright(d) E$に入る状態の数は$2 (N a slash (2 pi)) upright(d) k$なので
  $ g(E) = (N a) / pi 1 / abs(upright(d) E slash upright(d) k) = N / (2 pi t abs(sin k a)) $
  です。帯の両端（$k = 0$と$k = pi slash a$）では帯が水平で$upright(d) E slash upright(d) k = 0$なので、状態密度が大きくなります。
  ]
]

#answer("s4.2", [4.2], aim: [単純立方格子の帯の値を、ゾーンの代表的な点で求め、帯の幅と底の近くの形を数で見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$cos 0 = 1$、$cos pi = -1$を使うと、4~つの点のエネルギーは、順に
  $ epsilon_0 - 6 t, quad epsilon_0 - 2 t (-1 + 1 + 1) = epsilon_0 - 2 t, quad epsilon_0 - 2 t (-1 - 1 + 1) = epsilon_0 + 2 t, quad epsilon_0 + 6 t $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　3つの余弦の和は$-3$から3まで変わります。帯の上端から下端を引くと$(epsilon_0+6t)-(epsilon_0-6t)=12t$です。したがって幅は$12 t = 1.2$~eVです。底の近くの係数は
  $ t a^2 = 0.10 "eV" med times (0.30 "nm")^2 = 0.0090 space "eV·nm"^2 $
  で、$ℏ^2 slash (2 m) = t a^2$となる質量は
  $ m = m_e times 0.0381 / 0.0090 approx 4.2 m_e $
  です。帯が細いと、底の近くの帯はゆるやかに曲がり、重い粒子のようになります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(k) = (k slash sqrt(3))(1, 1, 1)$では、3~つの成分がどれも$k slash sqrt(3)$で、$cos(k a slash sqrt(3)) approx 1 - k^2 a^2 slash 6$なので
  $ E approx epsilon_0 - 2 t (3 - (k^2 a^2) / 2) = epsilon_0 - 6 t + t a^2 k^2 $
  です。$(1, 0, 0)$の向きでも同じ形になり、底の近くの形は向きによりません。
  ]
]

#answer("s4.3", [4.3], aim: [帯の幅が原子の間隔に敏感なことを見積もり、2~種類の原子の鎖の2~本の帯とすき間を行列から求められること。], back: [#box[第2節]ステップ4の帯の折り返しと#box[第9巻]#sym.wj;#box[第1節]の固有値])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1%縮むと$d - d_0 = -0.003$~nmなので、$t = t_0 ee^(0.003 slash 0.05) = t_0 ee^(0.06) approx 1.062 t_0$です。幅は$t$に比例するので、約6%広がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　位相を原子の位置でつけて、AとBのブロッホ和を
  $ psi_A = 1 / sqrt(N) sum_n ee^(ii k n a) phi_A (x - n a), quad psi_B = 1 / sqrt(N) sum_n ee^(ii k (n a + a slash 2)) phi_B (x - n a - a slash 2) $
  とします。Aのとなりには、#h(1.2pt)$plus.minus a slash 2$の位置にBが1~つずつあるので、2~つのブロッホ和を結ぶ行列要素は$-t (ee^(ii k a slash 2) + ee^(-ii k a slash 2)) = -2 t cos(k a slash 2)$で
  $ H_k = mat(epsilon_A, -2 t cos(k a slash 2); -2 t cos(k a slash 2), epsilon_B) $
  です。2#sym.wj;行2#sym.wj;列の固有値の式から
  $ E_plus.minus (k) = (epsilon_A + epsilon_B) / 2 plus.minus sqrt(((epsilon_A - epsilon_B) / 2)^2 + 4 t^2 cos^2 (k a) / 2) $
  です。$k = pi slash a$では$cos(pi slash 2) = 0$なので、$E = epsilon_A$と$epsilon_B$で、すき間は$abs(epsilon_A - epsilon_B)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$epsilon_A = epsilon_B = epsilon$なら、#h(1.2pt)$abs(k) <= pi slash a$で$E_plus.minus = epsilon plus.minus 2 t cos(k a slash 2)$です。下の帯は、間隔$a slash 2$の鎖の帯$epsilon - 2 t cos(k' a slash 2)$の$abs(k') <= pi slash a$の部分そのものです。上の帯は、$k' = k minus.plus 2 pi slash a$とおくと$cos(k' a slash 2) = -cos(k a slash 2)$なので、その鎖の帯の外側を$2 pi slash a$だけずらして折り返したものです。
  ]
]
