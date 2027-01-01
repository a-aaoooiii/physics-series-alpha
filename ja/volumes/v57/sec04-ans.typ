#import "/template/physics.typ": *

#ans-chapter([第4節　アイソスピンとフレーバー])

#answer("s4.1", [4.1], aim: [アイソスピンの昇降演算子を2~つの核子に使い、空間・スピン・アイソスピンの入れかえの対称性から、陽子どうしの結合した状態がないことを説明し、電荷の式を確かめられること。], back: [#box[第56巻第4節]の重陽子と結合しない状態])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(I)_+ (p n) = (hat(I)_+ p) n + p (hat(I)_+ n) = 0 + p p$、$hat(I)_+ (n p) = (hat(I)_+ n) p + n (hat(I)_+ p) = p p + 0$なので
  $ hat(I)_+ (p n + n p) / sqrt(2) = (2 p p) / sqrt(2) = sqrt(2) p p $
  で、$p p$に比例します。係数$sqrt(2)$は、昇降演算子の$sqrt((1 - 0)(1 + 0 + 1))$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$l = 0$の空間は入れかえで対称、$S = 0$のスピンは反対称なので、全体が反対称になるには、アイソスピンは対称の$I = 1$でなければなりません（重陽子は$S = 1$でスピンが対称なので、$I = 0$でした）。$I = 1$には$p p$と$n n$もふくまれ、核力は$I$が同じなら同じなので、陽子と中性子が$l = 0$、$S = 0$で結合しないなら、陽子どうし（クーロン力の反発もある）や中性子どうしも結合しません。$p p$と$n n$は$I_3 = plus.minus 1$で$I = 1$だけなので、$l = 0$ではスピンは$S = 0$に限られます。陽子2~つや中性子2~つの原子核がないのは、このためです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　π中間子は$B = 0$、$S = 0$なので$Y = 0$で、$Q = I_3$です。核子は$B = 1$、$S = 0$なので$Y = 1$で、$Q = I_3 + 1 slash 2$です。
  ]
]

#answer("s4.2", [4.2], aim: [合成の係数の直交性を確かめ、状態の分け方を逆に解いて、どちらかの$I$だけがはたらくときの断面積の比を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　内積は、#h(1.2pt)$|pi^- p chevron.r$の係数どうしの積$sqrt(1 slash 3) (-sqrt(2 slash 3))$と、#h(1.2pt)$|pi^0 n chevron.r$の係数どうしの積$sqrt(2 slash 3) sqrt(1 slash 3)$の和で0なので直交し、大きさの2#sym.wj;乗は$2 slash 3 + 1 slash 3 = 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つの状態の係数を並べた行列は、行と列を入れかえると逆行列になる（直交行列）ので
  $ |pi^0 n chevron.r = sqrt(2 / 3) |3 slash 2, -1 slash 2 chevron.r + sqrt(1 / 3) |1 slash 2, -1 slash 2 chevron.r $
  です。右辺に2~つの状態の式を入れると、#h(1.2pt)$|pi^- p chevron.r$の係数は$sqrt(2 slash 3) sqrt(1 slash 3) - sqrt(1 slash 3) sqrt(2 slash 3) = 0$、#h(1.2pt)$|pi^0 n chevron.r$の係数は$2 slash 3 + 1 slash 3 = 1$で、確かめられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$A_(3 slash 2) = 0$なら、振幅は$chevron.l pi^- p|hat(T)|pi^- p chevron.r = (2 slash 3) A_(1 slash 2)$、$chevron.l pi^0 n|hat(T)|pi^- p chevron.r = -(sqrt(2) slash 3) A_(1 slash 2)$なので、断面積の比は$4 slash 9 : 2 slash 9 = 2 : 1$です。Δ 共鳴のとき（$1 : 2$）と逆になります。
  ]
]

#answer("s4.3", [4.3], aim: [電荷の式$Q = I_3 + Y slash 2$を使い、ストレンジネスの保存で強い力の反応を判定し、アイソスピンとSU（3）の破れの大きさを数でくらべられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Y = B + S = 1 - 2 = -1$なので、$Q = I_3 - 1 slash 2$です。$I_3 = +1 slash 2$の$Xi^0$が0、$I_3 = -1 slash 2$の$Xi^-$が$-1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ストレンジネスの和をくらべます。（a） $0 + 0 -> (+1) + (-1) = 0$で、起こりえます。（b） $0 + 0 -> (-1) + (-1) = -2$で、強い力では起こりません。（c） $0 + 0 -> 0 + (-1) + (+1) = 0$で、電荷$2 = 1 + 0 + 1$、バリオン数$2 = 1 + 1 + 0$も保存し、起こりえます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Sigma^- - Sigma^+ = 1197.45 - 1189.37 = 8.08$~MeVで、平均1193~MeVの約0.7%です。$Sigma^0 - p = 1192.64 - 938.27 = 254.37$~MeVで、平均1065~MeVの約24%です。アイソスピンの破れは、SU（3）の破れの35#sym.wj;分の1ほどの大きさです。
  ]
]
