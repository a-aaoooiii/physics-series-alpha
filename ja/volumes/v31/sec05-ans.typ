#import "/template/physics.typ": *

#ans-chapter([第5節　電場と磁場の変換])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [磁場だけがある系を、動く系で見たときに現れる電場を求め、不変量で確かめられること。])[
  #strong[(1)]　$beta = 0.80$なので$gamma = 1 \/ sqrt(1 - 0.64) = 5 \/ 3$です。$E_y = 0$、$B_z = 0.50$~Tを変換の式に入れると
  $ E'_y = gamma (0 - V B_z) = -5 / 3 times 0.80 times 3.0 times 10^8 times 0.50 "V/m" = -2.0 times 10^8 "V/m" $
  $ B'_z = gamma B_z = 5 / 3 times 0.50 "T" approx 0.83 "T" $
  で、ほかの成分は0です。電場は$-y$の向きです。

  #strong[(2)]　実験室では$B^2 - E^2 \/ c^2 = 0.25 space "T"^2$、$bold(E) dot bold(B) = 0$です。動く人の系では
  $ B'^2 - E'^2 / c^2 = (5 / 6)^2 - ((2.0 times 10^8) / (3.0 times 10^8))^2 = 25 / 36 - 16 / 36 = 0.25 space "T"^2 $
  で、電場は$y$、磁場は$z$の向きなので$bold(E)' dot bold(B)' = 0$です。どちらも同じです。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [変換の式を展開して、$bold(E) dot bold(B)$が変わらないことを確かめられること。])[
  $E'_x B'_x = E_x B_x$です。残りの2つの積を展開すると
  $ E'_y B'_y = gamma^2 (E_y B_y + V / c^2 E_y E_z - V B_y B_z - V^2 / c^2 E_z B_z) $
  $ E'_z B'_z = gamma^2 (E_z B_z - V / c^2 E_y E_z + V B_y B_z - V^2 / c^2 E_y B_y) $
  です。足すと、$V E_y E_z \/ c^2$と$V B_y B_z$の項は打ち消しあい
  $ E'_y B'_y + E'_z B'_z = gamma^2 (1 - V^2 / c^2)(E_y B_y + E_z B_z) = E_y B_y + E_z B_z $
  です。$gamma^2 (1 - V^2 \/ c^2) = 1$を使いました。$E'_x B'_x$と合わせて、$bold(E)' dot bold(B)' = bold(E) dot bold(B)$です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [不変量から、どちらの場を消せるかを判定し、ベクトルの形の変換の式を使えること。])[
  #strong[(1)]　$bold(E)$は$x$、$bold(B)$は$y$の向きなので$bold(E) dot bold(B) = 0$です。また
  $ B^2 - E^2 / c^2 = E_0^2 / (4 c^2) - E_0^2 / c^2 = -frac(3 E_0^2,4 c^2) < 0 $
  です。どの慣性系でも$E'^2 = c^2 B'^2 + (3 \/ 4) E_0^2 >= (3 \/ 4) E_0^2$なので、電場は0になりません。

  #strong[(2)]　$bold(V) = (c \/ 2) bold(e)_z$、$gamma = 2 \/ sqrt(3)$です。$bold(E)$と$bold(B)$は、どちらも$bold(V)$に垂直です。
  $ bold(V) times bold(B) = frac(c,2) frac(E_0,2 c) (bold(e)_z times bold(e)_y) = -frac(E_0,4) bold(e)_x $
  もう一方の外積では$bold(e)_z times bold(e)_x=bold(e)_y$です。
  $ frac(bold(V) times bold(E),c^2) = frac(1,c^2) frac(c,2) E_0 bold(e)_y = frac(E_0,2 c) bold(e)_y $
  なので
  $ bold(E)' = gamma (E_0 - E_0 / 4) bold(e)_x = 2 / sqrt(3) times frac(3,4) E_0 bold(e)_x = sqrt(3) / 2 E_0 bold(e)_x $
  $ bold(B)' = gamma (E_0 / (2 c) - E_0 / (2 c)) bold(e)_y = bold(0) $
  です。この系では電場だけになり、$E'^2 = (3 \/ 4) E_0^2$は(1)の不変量と合います。
]
]

#block(breakable:false)[
#answer("s5.4", [5.4], aim: [電荷が逆向きに動くときも、導線の系の磁場の力が、電荷の系では同じ向きの電場の力として現れることを、変換の式で確かめられること。])[
  #strong[(1)]　導線から2.0~cmの点の磁場は、#study-ref("read-7")[解説例「導線のそばを動く電荷」]と同じく$-z$の向きで、大きさは
  $ B = (4 pi times 10^(-7) times 2.0) / (2 pi times 2.0 times 10^(-2)) "T" = 2.0 times 10^(-5) "T" $
  です。電荷の速度は$-u bold(e)_x$なので、力は
  $ q (-u bold(e)_x) times (-B bold(e)_z) = q u B (bold(e)_x times bold(e)_z) = -q u B bold(e)_y $
  で、向きは導線に近づく$-y$です。$u B = 1.5 times 10^(-4) times 2.0 times 10^(-5)$~V/m $= 3.0 times 10^(-9)$~V/mなので、大きさは$3.0 times 10^(-9) q$（$q$をCで表すとN）です。

  #strong[(2)]　電荷と一緒に動く系の速度は$bold(V) = -u bold(e)_x$で、$bold(E) = bold(0)$、$bold(V) times bold(B) = -u B bold(e)_y$です。ベクトルの形の変換の式から、$E'_y = gamma (bold(E) + bold(V) times bold(B))_y = -gamma u B approx -3.0 times 10^(-9)$~V/mで、導線へ向かう電場です。電荷は止まっているので、力は$q bold(E)'$だけで、大きさは$gamma q u B$、向きは(1)と同じ$-y$です。$gamma$だけのちがいは、手が止まりやすいところのとおり、4元力の$y$成分が変わらないことから来ます。
]
]
