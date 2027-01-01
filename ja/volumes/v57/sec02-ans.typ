#import "/template/physics.typ": *

#ans-chapter([第2節　崩壊と寿命])

#answer("s2.1", [2.1], aim: [部分幅の和から寿命を、部分幅の比から分岐比を求め、崩れる速さが質量の5#sym.wj;乗に比例することから、ほかの粒子の寿命を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　崩壊幅は$Gamma = 3.0 + 1.0 = 4.0$~MeVなので、寿命は
  $ tau = ℏ / Gamma = (6.582 times 10^(-22) "MeV·s") / (4.0 "MeV") approx 1.6 times 10^(-22) "s" $
  です。分岐比は$3.0 slash 4.0 = 75%$と$1.0 slash 4.0 = 25%$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　崩壊幅は
  $ Gamma = ℏ / tau = (6.582 times 10^(-22)) / (1.0 times 10^(-10)) "MeV" med approx 6.6 times 10^(-12) "MeV" med = 6.6 times 10^(-6) "eV" $
  で、部分幅は$0.64 times 6.6 times 10^(-6) "eV" med approx 4.2 times 10^(-6)$~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ミュー粒子はほとんどすべて電子と2~つのニュートリノに崩れるので、その部分幅は$1 slash tau_mu$です。タウ粒子のこの行き先の部分幅は、その$(m_tau slash m_mu)^5$~倍なので
  $ Gamma(tau -> e nu overline(nu)) = 1 / tau_mu (m_tau / m_mu)^5 $
  です。この部分幅が全体の17.8%なので、タウ粒子の寿命は
  $ tau_tau &= B / Gamma(tau -> e nu overline(nu)) = 0.178 times tau_mu (m_mu / m_tau)^5 \
  &= 0.178 times 2.197 times 10^(-6) "s" med times (105.66 / 1776.9)^5 approx 2.9 times 10^(-13) "s" $
  です。実際の値$2.90 times 10^(-13)$~sとよく合い、ミュー粒子とタウ粒子が、同じ強さで弱い相互作用をすることがわかります。
  ]
]

#answer("s2.2", [2.2], aim: [崩れる状態の振幅をフーリエ変換してブライト-ウィグナーの形と幅を導き、幅から寿命と、その間に進む距離を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ3の$A(E)$の式に$psi(t)$を入れます。$t -> infinity$で$ee^(-Gamma t slash 2) -> 0$なので
  $ A(E) = integral_0^infinity ee^((ii (E - M) - Gamma slash 2) t) dif t = [ee^((ii (E - M) - Gamma slash 2) t) / (ii (E - M) - Gamma slash 2)]_0^infinity = 1 / (Gamma slash 2 - ii (E - M)) $
  です。$A(E)$とその複素共役をかけて
  $ abs(A(E))^2 = 1 / ((E - M)^2 + Gamma^2 slash 4) $
  です。山の高さは$E = M$での$4 slash Gamma^2$で、その半分の$2 slash Gamma^2$になるのは$(E - M)^2 = Gamma^2 slash 4$、つまり$E = M plus.minus Gamma slash 2$のときなので、半分の高さでの幅は$Gamma$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　寿命と、その間に光が進む距離は
  $ tau = ℏ / Gamma = (6.582 times 10^(-22)) / 149 "s" med approx 4.4 times 10^(-24) "s", quad c tau = (ℏ c) / Gamma = 197.3 / 149 "fm" med approx 1.3 "fm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ4と同じく$E - M = (Gamma slash 2) tan theta$とおくと$f dif E = upright(d) theta slash pi$で、$E = M plus.minus Gamma$は$tan theta = plus.minus 2$なので
  $ 1 / pi [theta]_(-arctan 2)^(arctan 2) = 2 / pi arctan 2 approx 0.70 $
  で、約70%です。
  ]
]

#answer("s2.3", [2.3], aim: [2~つに崩れるときの運動量の式を使い、質量の無視できる2~つの粒子の不変質量の式から角度を求め、4#sym.wj;元速度の$gamma$から崩れるまでに進む距離を計算できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M = 1115.68$、$m_1 + m_2 = 1077.84$、$m_1 - m_2 = 798.70$（単位はMeV）で
  $ M^2 - (m_1 + m_2)^2 approx 83003, quad M^2 - (m_1 - m_2)^2 approx 606820 $
  （単位はMeV#super[2]）なので、$p = sqrt(83003 times 606820) slash (2 times 1115.68) "MeV" med approx 101$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　光子の質量は0なので、$m_pi^2 = 2 E_1 E_2 (1 - cos theta)$です。
  $ 1 - cos theta = (0.13498 "GeV")^2 / (2 times (1.0 "GeV")^2) approx 0.00911, quad cos theta approx 0.9909, quad theta approx 7.7° $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$L = (p slash m) c tau = (10000 slash 139.57) times 7.80 "m" med approx 71.6 times 7.80 "m" med approx 560$~mです。
  ]
]
