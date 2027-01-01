#import "/template/physics.typ": *

#ans-chapter([第10節　ホール効果])

#answer("s10.1", [10.1], aim: [磁場の中のドルーデ模型で、横の電場がないと電流が曲がることを確かめ、ホール係数から運び手の数を読み、移動度と$omega_c tau$を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子では$q tau slash m^* = -mu$なので、$bold(v) = -mu (bold(E) + bold(v) times bold(B))$です。$E_y = 0$として成分で書くと
  $ v_x = -mu (E_x + v_y B), quad v_y = -mu (-v_x B) = mu B v_x $
  です。2~つめを1~つめに入れると$v_x (1 + mu^2 B^2) = -mu E_x$なので
  $ v_x = -(mu E_x) / (1 + mu^2 B^2), quad v_y = -(mu^2 B E_x) / (1 + mu^2 B^2) $
  です。$bold(J) = -n e bold(v)$、$sigma_0 = n e mu$から
  $ J_x = (sigma_0 E_x) / (1 + (mu B)^2), quad J_y = (sigma_0 mu B E_x) / (1 + (mu B)^2) $
  です。横の電場がないと電流は横に曲がり、$x$の向きの電流は減ります。板の端があると、横の電場が曲がりを打ち消して$J_x = sigma_0 E_x$に戻ります（ステップ1）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n = 4 slash a^3 = 5.07 times 10^28 space "m"^(-3)$なので、$R_"H" = -1 slash (n e) approx -1.23 times 10^(-10) space "m"^3"/C"$で、#study-ref("read-12")[解説例「ナトリウムと半導体のホール係数」]の半分です。測った値は#study-ref("read-12")[解説例「ナトリウムと半導体のホール係数」]の$-2.46 times 10^(-10) space "m"^3"/C"$に近いので、電流を運ぶのは原子1~つに電子1~つ（いちばん外側の3sの電子）で、ほかの電子は原子に結びついていることがわかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　移動度は
  $ mu = sigma / (n e) = (5.96 times 10^7) / (8.5 times 10^28 times 1.602 times 10^(-19)) space "m"^2"/(V·s)" med approx 4.4 times 10^(-3) space "m"^2"/(V·s)" $
  で、1~Tでは$omega_c tau = mu B approx 4.4 times 10^(-3)$です。サイクロトロン運動の円を1~回りするあいだに、約1400~回（$2 pi slash 0.0044$）散乱されます。
  ]
]

#answer("s10.2", [10.2], aim: [ホール電圧からホール係数と数密度を、抵抗率とあわせて移動度を求め、2~種類の運び手で符号が移動度で決まることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$V_"H" = R_"H" I B slash t$から
  $ R_"H" = (V_"H" t) / (I B) = (-0.62 times 10^(-3) times 0.50 times 10^(-3)) / (1.0 times 10^(-3) times 0.50) space "m"^3"/C" med = -6.2 times 10^(-4) space "m"^3"/C" $
  です。負なので運び手は電子で、数密度は
  $ n = 1 / (e |R_"H"|) = 1 / (1.602 times 10^(-19) times 6.2 times 10^(-4)) space "m"^(-3) med approx 1.0 times 10^22 space "m"^(-3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電気伝導度は$sigma = 1 slash (4.6 times 10^(-3))$~#box[S/m]、つまり約217~#box[S/m]なので
  $ mu = |R_"H"| sigma = 6.2 times 10^(-4) times 217 space "m"^2"/(V·s)" med approx 0.135 space "m"^2"/(V·s)" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$n = p = n_i$を定理に入れると
  $ R_"H" = (mu_h^2 - mu_e^2) / (e n_i (mu_e + mu_h)^2) = (mu_h - mu_e) / (e n_i (mu_e + mu_h)) $
  なので
  $ R_"H" = (0.048 - 0.135) / (1.602 times 10^(-19) times 9 times 10^15 times 0.183) space "m"^3"/C" med approx -3.3 times 10^2 space "m"^3"/C" $
  です。電子と正孔の数は同じです。移動度の大きい電子の方が強く横電流を生むので、ホール係数は負になります。
  ]
]

#answer("s10.3", [10.3], aim: [2~種類の運び手のホール係数から符号の変わる条件を求め、ホール電場ができないときに磁場で抵抗が増えることと、2~次元のホール抵抗の大きさを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　低温では、正孔（電荷$+e$、正の質量$m_h$）だけが電流の向きに動き、#h(1.2pt)$-y$の側に押されて正の電荷がたまるので、$E_y > 0$で$R_"H" = 1 slash (e N_a) > 0$です。$R_"H" = 0$は$p mu_h^2 = n mu_e^2$、つまり$p = b^2 n$（$b = mu_e slash mu_h$）です。$n p = n_i^2$から$p = b n_i$、$n = n_i slash b$で、$p - n = N_a$に入れると
  $ n_i = (b N_a) / (b^2 - 1) = (2.81 times 1.0 times 10^21) / (2.81^2 - 1) space "m"^(-3) med approx 4.1 times 10^20 space "m"^(-3) $
  です。図10.2では、約550~Kにあたります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　確認問題10.1(1)と同じ計算を正孔（$q tau slash m^* = +mu$）ですると、$E_y = 0$のとき$J_y = -sigma_h mu B E_x slash (1 + (mu B)^2)$で、電子の$J_y$と符号が逆です。数も移動度も同じなら$sigma_e = sigma_h$で、横の電流は打ち消しあい、$E_y = 0$のままで$J_y = 0$です（ホール電場はできません）。$x$の向きは$J_x = (sigma_e + sigma_h) E_x slash (1 + (mu B)^2) = sigma_0 E_x slash (1 + mu^2 B^2)$なので、抵抗率は
  $ rho_(x x) = E_x / J_x = (1 + mu^2 B^2) / sigma_0 $
  で、磁場とともに増えます（磁気抵抗）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$h slash e^2 = 6.626 times 10^(-34) slash (1.602 times 10^(-19))^2$~Ω $approx 2.58 times 10^4$~Ω（約25.8 kΩ）です。$B slash (n_s e) = h slash (nu e^2)$から
  $ n_s = (nu e B) / h = (2 times 1.602 times 10^(-19) times 10) / (6.626 times 10^(-34)) space "m"^(-2) med approx 4.8 times 10^15 space "m"^(-2) $
  です。
  ]
]
