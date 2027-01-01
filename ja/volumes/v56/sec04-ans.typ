#import "/template/physics.typ": *

#ans-chapter([第4節　重陽子])

#answer("s4.1", [4.1], aim: [井戸型のポテンシャルのつなぎの条件から、重陽子の結合の条件・井戸の深さ・外へはみ出す確率を、数で求められること。], back: [#box[第2巻第7節]の三角関数の2#sym.wj;乗を倍角で表す方法])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = a$で$u$と$u'$がそれぞれ連続になる条件は
  $ A sin K a = C ee^(-kappa a), quad A K cos K a = -kappa C ee^(-kappa a) $
  です。右の式を左の式で割ると$K cot K a = -kappa$です。右辺が負なので、いちばん低い状態では$pi slash 2 < K a$です。また、$K a < sqrt(2 mu V_0) a slash ℏ$なので、結合するには$sqrt(2 mu V_0) a slash ℏ > pi slash 2$が必要です。よって
  $ V_0 > (pi^2 (ℏ c)^2) / (8 mu c^2 a^2) = (pi^2 times 197.3^2) / (8 times 469.5 times 2.0^2) "MeV" med approx 25.6 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$kappa approx 0.2316$~fm#super[−1]なので$kappa a approx 0.463$です。$K = 1.820 slash 2.0 space "fm"^(-1) med = 0.910$~fm#super[−1]で、$K cot K a = 0.910 times cot 1.820 space "fm"^(-1) med approx -0.2316$~fm#super[−1]となり、#h(1.2pt)$-kappa$と一致します。井戸の深さは
  $ V_0 = (ℏ c K)^2 / (2 mu c^2) + B = (197.3 times 0.910)^2 / (2 times 469.5) "MeV" + 2.224 "MeV" med approx 36.6 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　中では$integral_0^a A^2 sin^2 K r dif r = A^2 [a slash 2 - sin(2 K a) slash (4 K)] approx 1.131 A^2$~fmです。外では$C ee^(-kappa a) = A sin K a$なので
  $ integral_a^infinity A^2 sin^2 K a ee^(-2 kappa (r - a)) dif r = A^2 (sin^2 K a) / (2 kappa) approx 2.027 A^2 "fm" $
  です。外にいる確率は$2.027 slash (1.131 + 2.027) approx 0.64$です。
  ]
]

#set text(size:11.3pt)
#set par(leading:1.27em)
#answer("s4.2", [4.2], aim: [パウリの排他原理でスピンを決め、運動量の保存で反跳を見積もり、4~重極モーメントから重陽子の形のずれの大きさを読めること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~つの粒子を入れかえると相対位置は$bold(r) -> -bold(r)$で、$l = 1$の空間の波動関数は符号が変わります（反対称）。全体が反対称であるためには、スピンは対称な$S = 1$でなければなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　はじめの運動量はほぼ0なので、重陽子は$E_gamma slash c$の運動量で反跳し、運動エネルギー$E_gamma^2 slash (2 m_d c^2)$をもちます。エネルギーの保存から
  $ B = E_gamma + E_gamma^2 slash (2 m_d c^2) $
  です。反跳のエネルギーは小さいので、右辺の第2項だけで$E_gamma$を$B$に置き換えると
  $ E_gamma approx B - B^2 / (2 m_d c^2) = 2.224 "MeV" - 0.0013 "MeV" med approx 2.223 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l 3 z^2 - r^2 chevron.r = 4 Q slash e = 4 times 0.286 space "fm"^2 med approx 1.14$~fm#super[2]、$chevron.l r^2 chevron.r = 3.95^2 space "fm"^2 med approx 15.6$~fm#super[2]なので、比は約0.073です。重陽子は、球からわずか7%ほどずれただけの形です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s4.3", [4.3], aim: [射影定理で$""^3 upright(D)_1$の磁気モーメントを求め、測った値から$l = 2$の割合を見積もり、テンソル力が混ぜる状態を、角運動量の合成とパリティから決められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(bold(J)) = hat(bold(L)) + hat(bold(S))$を2#sym.wj;乗して、$J = 1$、$L = 2$、$S = 1$を入れると
  $ hat(bold(L)) dot hat(bold(J)) &= [J(J + 1) + L(L + 1) - S(S + 1)] ℏ^2 slash 2 = 3 ℏ^2 \
  hat(bold(S)) dot hat(bold(J)) &= [J(J + 1) + S(S + 1) - L(L + 1)] ℏ^2 slash 2 = -ℏ^2 $
  です。よって
  $ chevron.l hat(bold(mu)) dot hat(bold(J)) chevron.r = mu_"N" / ℏ (1 / 2 times 3 ℏ^2 - (mu_p + mu_n) ℏ^2) = mu_"N" ℏ (3 / 2 - (mu_p + mu_n)) $
  で、射影定理から、$m = j = 1$の状態では$chevron.l hat(mu)_z chevron.r = chevron.l hat(bold(mu)) dot hat(bold(J)) chevron.r slash (2 ℏ) = [3 slash 4 - (mu_p + mu_n) slash 2] mu_"N"$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(1 - P_D) times 0.880 + P_D times 0.310 = 0.857$から
  $ P_D = (0.880 - 0.857) / (0.880 - 0.310) approx 0.04 $
  で、約4%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$S = 1$と軌道の$l$を合わせて$J = 1$になるのは、#h(1.2pt)$abs(l - 1) <= 1 <= l + 1$から$l = 0$、1、2です。パリティ$(-1)^l$が正なのは$l = 0$と2なので、混ざりうるのは$l = 2$、$S = 1$、$J = 1$の状態だけです。$""^3 upright(P)_1$（$l = 1$）はパリティが負で、$""^1 upright(P)_1$は$S = 0$でパリティも負なので、混ざりません。
  ]
]
