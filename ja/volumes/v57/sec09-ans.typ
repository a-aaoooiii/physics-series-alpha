#import "/template/physics.typ": *

#ans-chapter([第9節　強い相互作用])

#answer("s9.1", [9.1], aim: [完全反対称な色の状態が入れかえで符号を変えることと、色が3~つ必要なことを示し、グルーオンの数を表現の分解から説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~つめと2~つめのクォークを入れかえると、$sum epsilon_(i j k) q_j q_i q_k$になります。和の中の名前$i$と$j$をつけかえると$sum epsilon_(j i k) q_i q_j q_k = -sum epsilon_(i j k) q_i q_j q_k$で、符号が変わります。色が2~つしかなければ、3~つのクォークのうち少なくとも2~つは同じ色です。その2~つを入れかえても状態は同じなのに、反対称なら符号が変わるので、状態は0です。完全反対称な状態をつくるには、色が3~つ以上必要です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Omega^-$も、いちばん軽い状態で空間が対称、スピン$3 slash 2$でスピンが対称（たとえば3~つとも上向き）、種類もsばかりで対称です。3~つの同じフェルミ粒子の状態が対称になり、色がなければ排他原理と矛盾します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　グルーオンの場は、生成子$T^a$の1#sym.wj;次結合$A_mu^a T^a$で、生成子は8~つです。色と反対の色の組（$bold(3) times.o overline(bold(3))$）で数えると9~つですが、そのうち1~重項はSU（3）の変換で変わらず、対角和0の生成子には入らないので、8~つです。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("s9.2", [9.2], aim: [1#sym.wj;ループの式で強い力の結合定数を計算し、漸近的自由がなくなる条件を求め、比$R$の補正を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ln(Q^2 slash Lambda^2) = 2 ln(10^4) approx 18.4$なので
  $ alpha_"s" (1000 "GeV") = (12 pi) / (23 times 18.4) approx 0.089 $
  です。10~GeVでは$ln(Q^2 slash Lambda^2)=2 ln(10^2) approx 9.21$となり、結合定数は約0.18です。エネルギーを100倍にしても、分母の対数は2倍にしかなりません。結合定数は半分になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　分母の$33 - 2 n_"f"$が正なら、$Q$が大きいほど$alpha_"s"$は小さくなります。$33 - 2 n_"f" > 0$は$n_"f" < 16.5$なので、17~種類以上あると、漸近的自由はなくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$alpha_"s" (34 "GeV") = 12 pi slash (23 times 2 ln 340) approx 0.141$なので
  $ R = 11 / 3 (1 + 0.141 / pi) approx 3.667 times 1.045 approx 3.83 $
  です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s9.3", [9.3], aim: [閉じ込めのポテンシャルで、2~つの項の力がつり合う距離と、引き離すのに必要なエネルギーを求め、ジェットができるわけと、クーロン型との違いを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　力の大きさは、クーロン型の項が$a slash r^2$、比例の項が$kappa$です。等しくなるのは
  $ r = sqrt(a / kappa) = sqrt(0.079 / 0.9) "fm" med approx 0.30 "fm" $
  です。これより近くではクーロン型、遠くでは比例の項の力が主になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r$の単位をfmとして
  $ V(1.5) - V(0.5) = kappa times 1.0 + a (1 / 0.5 - 1 / 1.5) = 0.9 "GeV" + 0.079 times 1.33 "GeV" med approx 1.0 "GeV" $
  で、π中間子の約7~個分です。1~fmほど離れるだけで、π中間子を何個もつくれるエネルギーがたまるので、高いエネルギーで飛び出したクォークでは、色の管がのびるたびに真空から新しい対ができて切れることがくり返されます。

  できたハドロンは、もとのクォークの向きにそろって進むので、1~つのクォークではなく、ハドロンのかたまり（ジェット）として見つかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　クーロン型の力は$a slash r^2$なので、引き離す仕事は
  $ integral_(r_0)^infinity a / r^2 dif r = a / r_0 $
  で有限です。閉じ込めのポテンシャルでは、比例の項の仕事$kappa (r - r_0)$が$r$とともに限りなく大きくなるので、無限遠まで引き離すことはできません。
  ]
]
