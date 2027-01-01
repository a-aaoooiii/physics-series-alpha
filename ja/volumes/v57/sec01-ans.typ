#import "/template/physics.typ": *

#ans-chapter([第1節　素粒子と相互作用])

#answer("s1.1", [1.1], aim: [世代の表のクォークの電荷とバリオン数を足し算して、ハドロンの電荷とバリオン数を求め、単独で出てくる粒子の電荷が整数になる理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電荷はuとcが$2 slash 3$、dとsが$-1 slash 3$、反クォークは符号が逆です。
  $ Delta^(++) &: 3 times 2 / 3 = 2, quad Omega^- : 3 times (-1 / 3) = -1, quad Lambda : 2 / 3 - 1 / 3 - 1 / 3 = 0 \
  K^- &: -1 / 3 - 2 / 3 = -1, quad D^+ : 2 / 3 + 1 / 3 = 1 $
  です。バリオン数は、クォーク3~つの$Delta^(++)$、$Omega^-$、$Lambda$が$3 times 1 slash 3 = 1$、$K^-$と$D^+$は$1 slash 3 - 1 slash 3 = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　陽子$u u d$の反粒子なので$overline(u) overline(u) overline(d)$で、電荷は$-2 slash 3 - 2 slash 3 + 1 slash 3 = -1$、バリオン数は$3 times (-1 slash 3) = -1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　クォーク3~つのうち、電荷$2 slash 3$のものが$k$~個（$k = 0, 1, 2, 3$）なら、電荷は
  $ 2 / 3 k - 1 / 3 (3 - k) = k - 1 $
  で、#h(1.2pt)$-1$、0、1、2の整数です。クォークと反クォークの組では、クォークの電荷$2 slash 3$か$-1 slash 3$に、反クォークの電荷$-2 slash 3$か$+1 slash 3$を足すので、$0$、$1$、#h(1.2pt)$-1$、$0$のどれかで、#h(1.2pt)$-1$から$1$の整数です。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("s1.2", [1.2], aim: [$ℏ c$と$ℏ$の値で、自然単位系の長さと時間をSIに戻し、力の到達距離と重力の弱さを数値で求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　自然単位系での1に対応する量は、長さの換算では#box[$ℏ c=197.3 "MeV·fm"$]、時間の換算では#box[$ℏ=6.582 times 10^(-22) "MeV·s"$]です。したがって
  $ 1 "fm" med = 1 / 197.3 space "MeV"^(-1) med approx 5.07 times 10^(-3) space "MeV"^(-1), quad 1 space "MeV"^(-1) med = 6.582 times 10^(-22) "s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　力を伝えるZボソンの質量を、$ℏ c$のエネルギーの単位に合わせます。#box[91.19~GeV]は#box[91190~MeV]です。到達距離は質量に反比例するので
  $ a=(ℏ c)/M_"Z"=(197.3 "MeV·fm")/(91190 "MeV") approx 2.16 times 10^(-3) "fm" $
  です。分子と分母でMeVが消え、長さの単位だけが残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　重力もクーロン力も距離の2乗に反比例するので、比をとると距離が消えます。電子の質量をGeVに直し、プランク質量と単位をそろえると
  $ (G m_e^2) / alpha = (m_e / M_"P")^2 times 137.0 = ((0.511 times 10^(-3)) / (1.221 times 10^(19)))^2 times 137.0 approx 2.4 times 10^(-43) $
  で、陽子どうしの場合よりさらに$(m_e slash m_p)^2$だけ小さくなります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s1.3", [1.3], aim: [電荷・バリオン数・レプトン数・角運動量の保存と、エネルギーと運動量の保存から、反応が起こりうるかを判定し、2~つに崩れるときの運動量を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　（a）起こりえません。電荷は$1 = 1$ですが、バリオン数が$1 -> 0$、電子のレプトン数が$0 -> -1$と変わります。（b）この節のように種類ごとのレプトン数を保存する近似では起こりません。$L_mu$が$1 -> 0$、$L_e$が$0 -> 1$と変わります。（c）起こりえます。電荷は$1 = 1 + 0$、$L_mu$は$0 = -1 + 1$で、質量も$139.57 > 105.66$~MeVです。（d）起こり得ます。電荷は$0 + 1 = 0 + 1$、バリオン数は$1 = 1$、$L_e$は$-1 = 0 - 1$です（ニュートリノのエネルギーが、質量の差をまかなえる場合に起こります）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　はじめの中性子の角運動量は$1 slash 2$です。あとの陽子と電子のスピン$1 slash 2$どうしを合わせると0か1で、軌道角運動量$l$も整数なので、全角運動量は整数です。半整数の$1 slash 2$と等しくなれないので、角運動量が保存しません。反ニュートリノ（スピン$1 slash 2$）が加われば、全体は半整数になれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　はじめの運動量は0なので、運動量の保存から$bold(p)_pi + bold(p)_nu = bold(0)$で、大きさが等しく向きが逆です。その大きさを$p$とすると、エネルギーの保存から
  $ sqrt(p^2 + m_pi^2) + p = m_tau, quad p^2 + m_pi^2 = (m_tau - p)^2 = m_tau^2 - 2 m_tau p + p^2 $
  なので
  $ p = (m_tau^2 - m_pi^2) / (2 m_tau) = (1776.9^2 - 139.57^2) / (2 times 1776.9) "MeV" med approx 883 "MeV" $
  です。
  ]
]
