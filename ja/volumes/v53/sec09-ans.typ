#import "/template/physics.typ": *

#ans-chapter([第9節　pn接合])

#answer("s9.1", [9.1], aim: [化学ポテンシャルがそろうことから拡散電位を、空乏層の近似から電場と幅を求め、空乏層の中で流される電流と拡散の電流が大きく打ち消しあっていることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　拡散電位は
  $ e V_"bi" = 0.0259 "eV" med times ln (1.0 times 10^24 times 1.0 times 10^21) / (8.1 times 10^31) = 0.0259 "eV" med times 30.1 approx 0.78 "eV" $
  です。誘電率は$epsilon = 11.7 times 8.854 times 10^(-12) "F/m" med = 1.036 times 10^(-10) "F/m"$です。$N_a >> N_d$なので、$(N_a + N_d) slash (N_a N_d) approx 1 slash N_d$として
  $ W approx sqrt((2 epsilon V_"bi") / (e N_d)) = sqrt((2 times 1.036 times 10^(-10) times 0.78) / (1.602 times 10^(-19) times 1.0 times 10^21)) "m" med approx 1.0 times 10^(-6) "m" $
  です。$x_p = W N_d slash (N_a + N_d) approx 1.0 times 10^(-6) "m" med times 10^(-3) = 1.0$~nmで、空乏層のほとんどは、不純物の少ないn側にあります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$-E$は空乏層の中で正で、三角形の形です。静電ポテンシャルの差は
  $ V_"bi" = phi(x_n) - phi(-x_p) = integral_(-x_p)^(x_n) (-E) dif x = 1 / 2 E_"max" (x_p + x_n) = 1 / 2 E_"max" W $
  です。$N_a x_p = N_d x_n$と$x_p + x_n = W$から$x_n = W N_a slash (N_a + N_d)$なので
  $ E_"max" = (e N_d x_n) / epsilon = e / epsilon (N_a N_d) / (N_a + N_d) W, quad V_"bi" = e / (2 epsilon) (N_a N_d) / (N_a + N_d) W^2 $
  で、$W$について解くとステップ3の式になります。
  ]

  #colbreak()
  #strong[確認問題9.1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　n側（$0 < x < x_n$）では
  $ phi(x_n) - phi(x) = integral_x^(x_n) (-E) dif x' = (e N_d) / epsilon integral_x^(x_n) (x_n - x') dif x' = (e N_d) / (2 epsilon) (x_n - x)^2 $
  です。$n prop ee^(e phi slash (k_"B" T))$で、$x = x_n$で$n = N_d$なので
  $ n(x) = N_d ee^(-e (phi(x_n) - phi(x)) slash (k_"B" T)) = N_d exp(-(e^2 N_d) / (2 epsilon k_"B" T) (x_n - x)^2) = N_d ee^(-(x_n - x)^2 slash (2 L^2)) $
  で、$L^2 = epsilon k_"B" T slash (e^2 N_d)$です。$k_"B" T slash e = 0.0259$~Vを使うと
  $ L = sqrt((1.036 times 10^(-10) times 0.0259) / (1.602 times 10^(-19) times 1.0 times 10^22)) "m" med approx 4.1 times 10^(-8) "m" $
  で、41~nmです。$x_n = 0.22$~μmよりずっと小さいので、空乏層の近似がよく成り立ちます。

  $u = x_n - x$とおくと$|E| = (e N_d slash epsilon) u$なので、$n |E| prop u ee^(-u^2 slash (2 L^2))$です。$u$で微分すると$(1 - u^2 slash L^2) ee^(-u^2 slash (2 L^2))$なので、最大は$u = L$です。そこでは
  $ |E| = (e N_d L) / epsilon = (1.602 times 10^(-19) times 1.0 times 10^22 times 4.1 times 10^(-8)) / (1.036 times 10^(-10)) "V/m" med approx 6.3 times 10^5 "V/m" $
  で、数密度は$n = N_d ee^(-1 slash 2) approx 0.61 N_d$なので
  $ e n (e tau) / m_e^* |E| approx 1.602 times 10^(-19) times 0.61 times 10^22 times 0.135 times 6.3 times 10^5 space "A/m"^2 med approx 8 times 10^7 space "A/m"^2 $
  です。拡散の電流$e D_n n u slash L^2$は逆向きで、これが打ち消すには$D_n = (e tau slash m_e^*) k_"B" T slash e$でなければならず（アインシュタインの関係式）、値は$3.5 times 10^(-3) space "m"^2"/s"$です。
  ]
]

#answer("s9.2", [9.2], aim: [空乏層の幅の電圧による変化から静電容量を求め、正孔の注入と拡散から$J_s$の第2#sym.wj;項を導き、電流の温度による変化を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電圧$V$では、ステップ3の$V_"bi"$を$V_"bi" - V$にかえて
  $ W = sqrt((2 epsilon (V_"bi" - V)) / e (N_a + N_d) / (N_a N_d)), quad (dif W) / (dif V) = -W / (2 (V_"bi" - V)) $
  です。$N_a x_p = N_d x_n$から$x_n = W N_a slash (N_a + N_d)$なので$Q = A e W N_a N_d slash (N_a + N_d)$で
  $ C = abs((dif Q) / (dif V)) = A e (N_a N_d) / (N_a + N_d) W / (2 (V_"bi" - V)) = (epsilon A) / W $
  です（最後に$W^2$の式を使いました）。間隔$W$の平行板コンデンサーと同じ形です。0~Vでは$W = 0.43$~μmで
  $ C = (1.036 times 10^(-10) times 1.0 times 10^(-6)) / (4.3 times 10^(-7)) "F" med approx 2.4 times 10^(-10) "F" $
  で、約240~pFです。逆方向の電圧では障壁が高くなります。幅は電位差の平方根に比例するので
  $ W(-5 "V")=0.43 "μm" med times sqrt(5.72 slash 0.72) approx 1.2 "μm" $
  です。静電容量は幅に反比例するので
  $ C(-5 "V") approx 240 "pF" med times sqrt(0.72 slash 5.72) approx 85 "pF" $
  となります。測定から濃度を調べるときには、幅の式を使って
  $ 1/C^2=frac(2,e epsilon A^2) (1/N_a+1/N_d)(V_"bi"-V) $
  と書きます。$1 slash C^2$を縦軸、$V$を横軸に取ると直線になります。一方の濃度が分かれば、傾きからもう一方の濃度を求められます。
  ]

  #colbreak()
  #strong[確認問題9.2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　空乏層の端からn側の奥へ測った距離を$x'$とします。n側の奥には電場がほとんどないので、注入された正孔の増加分$delta p$は、ステップ6と同じく
  $ 0 = D_p (dif^2 delta p) / (dif x'^2) - (delta p) / tau_p, quad delta p(x') = delta p(0) ee^(-x' slash L_p) $
  です（$L_p = sqrt(D_p tau_p)$）。端で奥へ向かう正孔の流れは$D_p delta p(0) slash L_p$で、正孔は正なので、電流もp側からn側への$e D_p delta p(0) slash L_p$です。

  ステップ5から$delta p(0) = (n_i^2 slash N_d)(ee^(e V slash (k_"B" T)) - 1)$なので、$e n_i^2 D_p slash (L_p N_d)$が$J_s$の第2#sym.wj;項です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$J >> J_s$なので$V = (k_"B" T slash e) ln(J slash J_s)$で、$J_s = K T^3 ee^(-E_g slash (k_"B" T))$（$K$は定数）とおくと
  $ V = (k_"B" T) / e (ln J - ln K - 3 ln T) + E_g / e $
  です。$T$で微分すると
  $ (dif V) / (dif T) = k_"B" / e (ln J - ln K - 3 ln T) - (3 k_"B") / e = (V - E_g slash e) / T - (3 k_"B") / e $
  です。300~Kで$V = 0.0259 "V" med times ln((1.0 times 10^3) slash (1.2 times 10^(-7))) = 0.0259 "V" med times 22.8 approx 0.59$~Vなので
  $ (dif V) / (dif T) = (0.59 - 1.12) / 300 "V/K" - 3 times 8.617 times 10^(-5) "V/K" med approx -2.0 times 10^(-3) "V/K" $
  で、温度が1~K上がるごとに約2~mV下がります。この変化は、温度計に使われます。
  ]
]

#answer("s9.3", [9.3], aim: [光でできた電流を加えたダイオードの式から、太陽電池の開放電圧と最大の電力を求め、発光ダイオードの光の波長をすき間から見積もれること。], back: [#box[第38巻]#sym.wj;#box[第3節]の光子のエネルギーと波長])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$J = 0$とおくと$ee^(e V slash (k_"B" T)) = 1 + J_L slash J_s$なので
  $ V_"oc" = (k_"B" T) / e ln(1 + J_L / J_s) = 0.0259 "V" med times ln(1 + 300 / (1.2 times 10^(-7))) = 0.0259 "V" med times 21.6 approx 0.560 "V" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　取り出せる電力は$P = -J V = V (J_L - J_s (ee^(e V slash (k_"B" T)) - 1))$です。$V$で微分して0とおくと
  $ J_L - J_s (ee^(e V slash (k_"B" T)) - 1) - (e V) / (k_"B" T) J_s ee^(e V slash (k_"B" T)) = 0 $
  なので、$(1 + e V slash (k_"B" T)) ee^(e V slash (k_"B" T)) = 1 + J_L slash J_s = ee^(e V_"oc" slash (k_"B" T))$です。対数をとると
  $ V_m = V_"oc" - (k_"B" T) / e ln(1 + (e V_m) / (k_"B" T)) $
  です。右辺に値を入れてくり返すと
  $ V_m &= 0.560 "V" - 0.0259 "V" med times ln 22.6 approx 0.479 "V" \
  V_m &= 0.560 "V" - 0.0259 "V" med times ln 19.5 approx 0.483 "V" $
  となり、もう1回くり返しても0.483~Vなので、$V_m approx 0.48$~Vです。そのときの電流は、条件の式から
  $ J_s ee^(e V_m slash (k_"B" T)) = (J_L + J_s) / (1 + e V_m slash (k_"B" T)) approx 300 / 19.6 space "A/m"^2 med approx 15 space "A/m"^2 $
  なので、大きさは$300 - 15 = 285 space "A/m"^2$で
  $ P = 0.483 "V" med times 285 space "A/m"^2 med approx 138 space "W/m"^2 $
  です。日光の1000~#box[W/m]#super[2]の約14%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$h c = 6.626 times 10^(-34) times 2.998 times 10^8$~#box[J·m] $= 1.986 times 10^(-25)$~#box[J·m] $= 1240$~#box[eV·nm]なので、$lambda = h c slash E_g$は、ヒ化ガリウムで$1240 slash 1.42$~nm $approx 873$~nm（目に見えない近赤外）、窒化ガリウムで$1240 slash 3.4$~nm $approx 365$~nm（紫外）です。青い光は、窒化ガリウムにインジウムを混ぜてすき間を小さくしてつくります。
  ]
]
