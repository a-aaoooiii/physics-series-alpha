#import "/template/physics.typ": *

#ans-chapter([第2節　超微細構造])

#answer("s2.1", [2.1], aim: [核磁子と陽子の磁気モーメントの大きさをつかみ、向きについての平均が$1 slash 3$になることを積分で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ mu_"N" = (e ℏ) / (2 m_p) = (1.602 times 10^(-19) times 1.055 times 10^(-34)) / (2 times 1.673 times 10^(-27)) "J/T" med approx 5.05 times 10^(-27) "J/T" $
  で、$mu_"B" slash mu_"N" = m_p slash m_e approx 1836$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(g_p slash 2) mu_"N" = 2.793 times 5.05 times 10^(-27)$~J/Tで、約$1.41 times 10^(-26)$~J/Tです。$mu_"B"$をこれで割ると約660なので、約660分の1です。磁気回転比は
  $ (g_p mu_"N") / ℏ = (5.586 times 5.05 times 10^(-27)) / (1.055 times 10^(-34)) "rad/(s·T)" med approx 2.67 times 10^8 "rad/(s·T)" $
  で、#box[第42巻]の$2.675 times 10^8$~#box[rad/(s·T)]と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　球面の面積の要素は$sin theta dif theta dif phi$、全体は$4 pi$なので
  $ chevron.l hat(r)_x^2 chevron.r = 1 / (4 pi) integral_0^(2 pi) cos^2 phi dif phi integral_0^pi sin^3 theta dif theta = 1 / (4 pi) times pi times 4 / 3 = 1 / 3 $
  です（#h(1.2pt)$integral_0^pi sin^3 theta dif theta = integral_(-1)^1 (1 - u^2) dif u = 4 slash 3$、$u = cos theta$）。
  ]
]

#set text(size:11pt)
#set par(leading:1.26em)
#answer("s2.2", [2.2], aim: [接触相互作用が原子核の位置の確率密度で決まることと、原子核のスピンが違うときの準位の分かれ方を、間隔の規則で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = 0$では$psi_(2 0 0) = 1 slash sqrt(8 pi a_0^3)$なので、#h(1.2pt)$abs(psi(bold(0)))^2 = 1 slash (8 pi a_0^3)$で、1sの$1 slash 8$です。間隔は$abs(psi(bold(0)))^2$に比例するので、1sの$1 slash 8$~倍（約178~MHz）です。比例するのは、原子核の中の磁場（磁化$bold(mu)_I slash (4 pi R^3 slash 3)$の$(2 slash 3) mu_0$~倍）と、電子がその中にいる確率$abs(psi(bold(0)))^2 times 4 pi R^3 slash 3$をかけると$R^3$が消え、平均の磁場が$(2 mu_0 slash 3) abs(psi(bold(0)))^2 bold(mu)_I$になるからです（外の磁場は向きの平均で0）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$I = 1$と$J = 1 slash 2$を合成すると、$F$は$1 slash 2$と$3 slash 2$です。$F$が1つ増えると、$F(F+1)$と$(F-1)F$の差は$2F$です。エネルギーのうち$I$と$J$だけで決まる項は差を取ると消えます。したがって間隔の規則
  $ E(F) - E(F - 1) = A_d ℏ^2 F $
  で$F = 3 slash 2$とおくと、間隔は$A_d ℏ^2 times 3 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$A_d$は$A$の$g_d slash g_p$~倍なので、間隔は水素の
  $ 3 / 2 times 0.857 / 5.586 approx 0.230 $
  倍で、ステップ7の$1.42 times 10^9$~Hzから約327~MHzです（測った値は327.4~MHz）。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s2.3", [2.3], aim: [昇降演算子で超微細構造と磁場の項の行列を作り、弱い磁場と強い磁場での準位のずれ方を確かめられること。], back: [#box[第9巻第1節]の固有値と固有ベクトル])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(I)_z hat(S)_z$は、#h(1.2pt)$lr(|arrow.t arrow.b chevron.r)$でも$lr(|arrow.b arrow.t chevron.r)$でも$-ℏ^2 slash 4$を与えます。$(hat(I)_+ hat(S)_- + hat(I)_- hat(S)_+) slash 2$は、#h(1.2pt)$lr(|arrow.t arrow.b chevron.r)$（電子が上、陽子が下）を$(ℏ^2 slash 2) lr(|arrow.b arrow.t chevron.r)$に、#h(1.2pt)$lr(|arrow.b arrow.t chevron.r)$を$(ℏ^2 slash 2) lr(|arrow.t arrow.b chevron.r)$に移します（$hat(S)_- lr(|arrow.t chevron.r) = ℏ lr(|arrow.b chevron.r)$など）。磁場の項は電子が上なら$+g_e mu_"B" B slash 2$、下なら$-g_e mu_"B" B slash 2$です。よって、$b = g_e mu_"B" B slash 2$、$a = A ℏ^2$として、行列は
  $ mat(-a slash 4 + b, a slash 2; a slash 2, -a slash 4 - b) $
  です。固有値は$(-a slash 4 - E)^2 - b^2 - a^2 slash 4 = 0$から
  $ E = -a / 4 plus.minus sqrt(a^2 / 4 + b^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$b << a$では$sqrt(a^2 slash 4 + b^2) approx a slash 2 + b^2 slash a$なので、$m_F = 0$の2~つの準位は、$F = 1$から続く$a slash 4 + b^2 slash a$と、$F = 0$から続く$-3 a slash 4 - b^2 slash a$です。$m_F = plus.minus 1$の準位は$a slash 4 plus.minus b$です。$F = 1$の3~つの準位のずれは、$m_F = 1, 0, -1$の順に$b$、$0$、#h(1.2pt)$-b$（磁場の1#sym.wj;次まで）で、$m_F g_e mu_"B" B slash 2$と書けます。$m_F = 0$の2~つは、磁場の2#sym.wj;乗に比例してずれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$B = 0.10$~Tでは$b slash a = 19.7 times 0.10 slash 2 approx 0.985$です。
  $ m_F = plus.minus 1 : 1 / 4 plus.minus 0.985 = 1.235, -0.735, quad m_F = 0 : -1 / 4 plus.minus sqrt(1 / 4 + 0.985^2) approx 0.855, -1.355 $
  です（単位は$A ℏ^2$）。
  ]
]
