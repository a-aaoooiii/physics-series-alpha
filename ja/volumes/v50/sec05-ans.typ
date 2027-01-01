#import "/template/physics.typ": *

#ans-chapter([第5節　電磁場との結合])

#answer("s5.1", [5.1], aim: [運動量に電磁場を入れた$bold(pi)$の交換関係を求め、電磁場の中のディラック方程式を書いて、ゲージ変換で形が変わらないことを確かめられること。], back: [#box[第41巻]#sym.wj;#box[第9節]のゲージ変換と位相])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$[p_x, A_y] = -ii partial_x A_y$、$[A_x, p_y] = ii partial_y A_x$で、$[p_x, p_y] = 0$、$[A_x, A_y] = 0$なので
  $ [pi_x, pi_y] = [p_x - q A_x, p_y - q A_y] = -q [p_x, A_y] - q [A_x, p_y] = ii q (partial_x A_y - partial_y A_x) = ii q B_z $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電磁場の中のディラック方程式は$ii partial_t psi = (bold(alpha) dot bold(pi) + beta m + q A^0) psi$です。積の微分で$-ii nabla (ee^(ii q Lambda) psi) = ee^(ii q Lambda) (q (nabla Lambda) psi - ii nabla psi)$なので
  $ (-ii nabla - q bold(A) - q nabla Lambda) (ee^(ii q Lambda) psi) = ee^(ii q Lambda) (-ii nabla - q bold(A)) psi $
  です。$q (nabla Lambda) psi$の項が打ち消し合います。時間の微分から出る$-q (partial_t Lambda) psi$は、$q A^0$が$q (A^0 - partial_t Lambda)$に変わる分と打ち消し合うので、方程式の形は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$op("rot") bold(A)$の$z$#sym.wj;成分は$partial_x A_y - partial_y A_x = B slash 2 + B slash 2 = B$で、$x$、$y$#sym.wj;成分は0なので、$z$の向きの一様な磁場$B$です。$pi_x = p_x + q B y slash 2$、$pi_y = p_y - q B x slash 2$で、$[p_x, x] = -ii$、$[y, p_y] = ii$から
  $ [pi_x, pi_y] = -(q B) / 2 [p_x, x] + (q B) / 2 [y, p_y] = (ii q B) / 2 + (ii q B) / 2 = ii q B $
  で、(1)と一致します。
  ]
]

#answer("s5.2", [5.2], aim: [パウリ行列の積の公式から$(bold(sigma) dot bold(pi))^2$を計算してスピンの磁気モーメントの項を出し、g = 2から共鳴の磁場を求め、実験の値とのちがいの意味を述べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(bold(sigma) dot bold(a))(bold(sigma) dot bold(b)) = sum_(i, j) sigma_i a_i sigma_j b_j = sum_(i, j) sigma_i sigma_j a_i b_j$です（$a_i$はパウリ行列と交換します）。$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$を入れると
  $ sum_(i, j) (delta_(i j) + ii epsilon_(i j k) sigma_k) a_i b_j = bold(a) dot bold(b) + ii sigma_k epsilon_(i j k) a_i b_j = bold(a) dot bold(b) + ii bold(sigma) dot (bold(a) times bold(b)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　(1)で$bold(a)=bold(b)=bold(pi)$とします。外積の成分で$i$と$j$を入れ替えた項を組にすると
  $ (bold(pi) times bold(pi))_k=frac(1,2) epsilon_(i j k) [pi_i,pi_j]=ii q epsilon_(i j k) partial_i A_j=ii q B_k $
  です。外積の前の$ii$と交換子から出た$ii$を掛けると$-1$です。したがって
  $ (bold(sigma) dot bold(pi))^2=pi^2+ii bold(sigma) dot (ii q bold(B))=pi^2-q bold(sigma) dot bold(B) $
  となります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　共鳴の条件は$2 mu_"B" B = h f$なので
  $ B = (h f) / (2 mu_"B") = (4.14 times 10^(-15) times 9.8 times 10^9) / (2 times 5.79 times 10^(-5)) "T" approx 0.35 "T" $
  です。最小結合のディラック方程式は$g=2$を予言します。実験値$2.0023$との差は小さいものの、0ではありません。電子と電磁場を場の理論で扱うと、最初の補正として$g-2 approx alpha slash pi$が得られます。第5節の「深追い注意」でこの値を実験値と比べています。
  ]
]

#answer("s5.3", [5.3], aim: [ディラック方程式から、一様な磁場の中の電子のエネルギーを相対論のまま求め、非相対論の極限と相対論の効果の大きさを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$q = -e$、$bold(B) = (0, 0, B)$では、#h(1.2pt)$-q bold(sigma) dot bold(B) = e B sigma_z$です。$bold(A)$は$z$#sym.wj;成分をもたないので$pi_z = p_z$で、$pi^2 = pi_perp^2 + p_z^2$です。ステップ2・3の式は
  $ (E^2 - m^2) phi = (pi_perp^2 + p_z^2 + e B sigma_z) phi $
  です。$pi_perp^2$の固有値$(2 n + 1) e B$、$sigma_z = plus.minus 1$を入れると、$E^2 = m^2 + p_z^2 + e B (2 n + 1 plus.minus 1)$です。上向き（#h(1.2pt)$+$）では$2 (n + 1) e B$、下向き（#h(1.2pt)$-$）では$2 n e B$なので、まとめて$E^2 = m^2 + p_z^2 + 2 N e B$（$N = 0, 1, 2, dots$）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E = m sqrt(1 + (p_z^2 + 2 N e B) slash m^2) approx m + (p_z^2 + 2 N e B) slash (2 m)$なので
  $ E - m approx (N e B) / m + p_z^2 / (2 m) = N omega_"c" + p_z^2 / (2 m) $
  で、図5.2のエネルギー$N omega_"c"$に、$z$の向きの運動エネルギーを足したものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$e B slash m^2 = omega_"c" slash m = 1.16 times 10^(-3) "eV" slash (0.511 times 10^6 "eV") approx 2.3 times 10^(-9)$です。$E - m$に対する相対論の補正はこの程度の割合で、とても小さく、10~Tの磁場の中の電子は非相対論でよく表せます。
  ]
]
