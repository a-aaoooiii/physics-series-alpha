#import "/template/physics.typ": *

#ans-chapter([第3節　プラズマ中の電磁波])

#answer("s3.1", [3.1], aim: [イオンの運動も含めて誘電率と分散関係を導き、分極のうちイオンによる分が小さいことを確かめ、電磁波の位相速度と群速度を求められますか。], back: [#box[第3節]ステップ1〜3の誘電率と群速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電荷$q$、質量$m$の粒子は、#h(1.2pt)$-m omega^2 x = q E ee^(-ii omega t)$から$x = -(q slash (m omega^2)) E ee^(-ii omega t)$だけずれます。双極子モーメント$q x$は$q$の符号によらず電場と逆向きで、イオンの分は電子の分の$m_e slash m_p$~倍です。両方を分極に足して$c^2 k^2 = epsilon_"r" omega^2$を使うと
  $ epsilon_"r" = 1 - omega_"p"^2 / omega^2 (1 + m_e / m_p), quad omega^2 = omega_"p"^2 (1 + m_e / m_p) + c^2 k^2 $
  です。イオンによる分極は電子による分極の$m_e slash m_p approx 5.4 times 10^(-4)$~倍なので、ここでは無視できます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega = 2 omega_"p"$なら$omega_"p"^2 slash omega^2 = 1 slash 4$で、#h(1.2pt)$sqrt(1 - 1 slash 4) = sqrt(3) slash 2 approx 0.866$です。
  $ v_"p" = c / 0.866 approx 1.15 c, quad v_"g" approx 0.87 c $
  です。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.35em)
#answer("s3.2", [3.2], aim: [プラズマ振動数と電磁波の振動数をくらべて、電磁波が進めるかを判断し、場が弱まる距離と、通すための密度の上限を求められること。], back: [#box[第3節]ステップ4・5の反射の条件])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$f_"p" approx 8.98 sqrt(1.0 times 10^18)$~Hz $approx 9.0 times 10^9$~Hz（約9.0~GHz）です。マイクロ波の2.45~GHzはこれより低いので、プラズマの中を進めず、反射されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega = 2 pi f$なので
  $ delta = c / sqrt(omega_"p"^2 - omega^2) = (2.998 times 10^8) / (2 pi sqrt((8.98 times 10^9)^2 - (2.45 times 10^9)^2)) "m" med approx 5.5 times 10^(-3) "m" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ5の式で
  $ n_"c" approx 1.24 times 10^(-2) times (2.45 times 10^9)^2 space "m"^(-3) med approx 7.4 times 10^16 space "m"^(-3) $
  です。電子の数の密度をこれより小さくすれば、$f_"p" < 2.45$~GHzとなり、マイクロ波は進めます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s3.3", [3.3], aim: [パルサーの2~つの振動数の到着の差から、道のりに沿った電子の数と距離を見積もれること。], back: [#box[第3節]ステップ6の到着時刻の差])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ6から、到着の差は$Delta t = 1.34 times 10^(-7) (1 slash f_1^2 - 1 slash f_2^2) integral n_e dif l$です。
  $ 1 / f_1^2 - 1 / f_2^2 = 1 / (6.0 times 10^8)^2 - 1 / (1.2 times 10^9)^2 approx 2.08 times 10^(-18) space "Hz"^(-2) $
  なので
  $ integral n_e dif l = (0.50) / (1.34 times 10^(-7) times 2.08 times 10^(-18)) space "m"^(-2) med approx 1.8 times 10^24 space "m"^(-2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$L approx 1.8 times 10^24 slash (3.0 times 10^4)$~m $approx 6.0 times 10^19$~mで、光年（$9.46 times 10^15$~m）でわると約6300光年です。
  ]
]
