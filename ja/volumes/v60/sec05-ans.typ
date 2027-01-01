#import "/template/physics.typ": *

#ans-chapter([第5節　磁気流体力学とアルヴェン波])

#answer("s5.1", [5.1], aim: [磁気圧の大きさを見積もり、プラズマの圧力との比$beta$を求められること。], back: [#box[第5節]ステップ4の磁気圧])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$p_B = B^2 slash (2 mu_0) = 1.0^2 slash (2 times 4 pi times 10^(-7))$~Pa $approx 4.0 times 10^5$~Paで、約4気圧です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　プラズマの圧力は
  $ p = 2 times 1.0 times 10^20 times 1.381 times 10^(-23) times 1.0 times 10^8 "Pa" med approx 2.8 times 10^5 "Pa" $
  です。5.0~Tの磁気圧は
  $ p_B = 5.0^2 / (2 times 4 pi times 10^(-7)) "Pa" med approx 9.9 times 10^6 "Pa" $
  なので、$beta approx 2.8 times 10^5 slash (9.9 times 10^6) approx 0.028$で、約3%です。磁気圧はプラズマの圧力より十分大きく、磁場でプラズマを押さえておけます。
  ]
]

#answer("s5.2", [5.2], aim: [粘りけのない流体の渦度の式を導いて誘導方程式とくらべ、磁気レイノルズ数から磁束の凍結がよく成り立つかを判断し、誘導方程式の拡散の項を3~つの式から導けること。], back: [#box[第5節]ステップ2・3と#box[第59巻第5節]の渦度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　公式を入れると、運動方程式は
  $ (partial bold(v)) / (partial t) - bold(v) times bold(omega) = -nabla (p / rho + g z + v^2 / 2) $
  です。勾配の回転は0です。左辺で$nabla times (partial bold(v) slash partial t) = partial bold(omega) slash partial t$を使うと
  $ (partial bold(omega)) / (partial t) = nabla times (bold(v) times bold(omega)) $
  です。$sigma -> infinity$の誘導方程式$partial bold(B) slash partial t = nabla times (bold(v) times bold(B))$と同じ形で、$bold(B)$が$bold(omega)$にあたります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　液体ナトリウムでは$R_"m" = 4 pi times 10^(-7) times 1.0 times 10^7 times 1.0 times 1.0 approx 13$、コロナでは$R_"m" = 4 pi times 10^(-7) times 1.0 times 10^6 times 1.0 times 10^7 times 1.0 times 10^4 approx 1.3 times 10^11$です。コロナでは拡散の項がけたちがいに小さく、磁束の凍結がとてもよく成り立ちます。実験室の液体金属では、拡散の項も無視できません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　流体が止まっているので、オームの法則は$bold(J) = sigma bold(E)$です。#h(1.2pt)$nabla times bold(B) = (partial B_y slash partial x) bold(e)_z$を$nabla times bold(B) = mu_0 bold(J)$に入れると
  $ J_z = 1 / mu_0 (partial B_y) / (partial x), quad E_z = J_z / sigma = 1 / (mu_0 sigma) (partial B_y) / (partial x) $
  です。$bold(E) = E_z (x, t) bold(e)_z$の回転は$-(partial E_z slash partial x) bold(e)_y$なので、ファラデーの法則$partial bold(B) slash partial t = -nabla times bold(E)$の$y$#sym.wj;成分は
  $ (partial B_y) / (partial t) = (partial E_z) / (partial x) = 1 / (mu_0 sigma) (partial^2 B_y) / (partial x^2) $
  です。誘導方程式の拡散の項だけが残り、磁場は拡散方程式に従ってしみ出します。
  ]
]

#answer("s5.3", [5.3], aim: [アルヴェン速度を見積もり、アルヴェン波の磁場と速度の関係から、磁力線が流体と一緒に動くことを確かめられること。], back: [#box[第5節]ステップ5・6の磁束の凍結と横波])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$rho_0 = 5.0 times 10^6 times 1.673 times 10^(-27) space "kg/m"^3 med approx 8.4 times 10^(-21) space "kg/m"^3$なので
  $ v_"A" = (5.0 times 10^(-9)) / sqrt(4 pi times 10^(-7) times 8.4 times 10^(-21)) "m/s" med approx 4.9 times 10^4 "m/s" $
  で、約49~#box[km/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial v_x slash partial z = -k V sin(k z - omega t)$なので、誘導方程式から$partial b_x slash partial t = -B_0 k V sin(k z - omega t)$です。#h(1.2pt)$partial cos(k z - omega t) slash partial t = omega sin(k z - omega t)$なので、時間で積分して
  $ b_x = -(B_0 k) / omega V cos(k z - omega t) = -B_0 / v_"A" v_x $
  です（一定の項は0としました）。運動方程式に入れると、左辺$rho_0 omega V sin(k z - omega t)$と右辺$(B_0^2 k slash (mu_0 v_"A")) V sin(k z - omega t)$が、$v_"A"^2 = B_0^2 slash (mu_0 rho_0)$、$omega = v_"A" k$で一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$xi_x = -(V slash omega) sin(k z - omega t)$なので
  $ (partial xi_x) / (partial z) = -(k V) / omega cos(k z - omega t) = -v_x / v_"A" = b_x / B_0 $
  です。磁力線の傾きが流体のずれの傾きと同じなので、磁力線は流体と一緒にずれています。
  ]
]
