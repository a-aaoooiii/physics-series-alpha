#import "/template/physics.typ": *

#ans-chapter([第3節　離散的な対称性])

#answer("s3.1", [3.1], aim: [パリティの固有値が$plus.minus 1$で、ハミルトニアンと交換すれば保存することを示し、球面調和関数のパリティ$(-1)^l$と、角運動量の合成・同種粒子の対称性を組み合わせて、粒子のパリティと、許される軌道角運動量を決められること。], back: [#box[第42巻第5節]の角運動量の合成と#box[第44巻第4節]の同種粒子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$cos(pi - theta) = -cos theta$なので$Y_(1 0)$は$-1$~倍です。$sin(pi - theta) = sin theta$、$ee^(ii (phi + pi)) = -ee^(ii phi)$なので、$Y_(1 1)$も$-1$~倍です。$hat(P) psi = u psi$とすると、$hat(P)^2 psi = u^2 psi = psi$なので$u = plus.minus 1$です。$[hat(P), hat(H)] = 0$なら、$hat(P)$は$hat(H)$のべきの和$ee^(-ii hat(H) t)$とも交換するので、$hat(P) psi(0) = psi(0)$のとき$hat(P) psi(t) = ee^(-ii hat(H) t) hat(P) psi(0) = psi(t)$で、パリティは$+1$のままです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　π中間子のスピンは0なので、全角運動量は軌道角運動量だけで、$J = 1$から$l = 1$です。強い力はパリティを保存するので、$rho^0$のパリティは$eta_pi^2 (-1)^1 = -1$です。$pi^0 pi^0$は同じボース粒子なので、入れかえについて対称でなければなりません。2~つの位置を入れかえると、相対的な位置が逆になり、波動関数は$(-1)^l = -1$~倍になって反対称です。よって$rho^0 -> pi^0 pi^0$は起こりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　陽子と中性子の固有のパリティは$+1$なので、状態のパリティは$(-1)^l$で、これが$+1$なので$l$は偶数です。$S = 0$なら$J = l$で、$J = 1$には$l = 1$（奇数）が必要なので不可です。$S = 1$なら、$l = 0$で$J = 1$、$l = 2$で$J = 1, 2, 3$なので、$J = 1$をつくれます。よって$l = 0$と$l = 2$で（$S = 1$）、#box[第56巻第4節]の、$l = 2$が少し混ざることと合います。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("s3.2", [3.2], aim: [光子のCパリティ$(-1)^n$と、フェルミ粒子と反粒子の組の$(-1)^(l + S)$を使って、崩れ方の選択則を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　光子1個のCパリティは$-1$です。光子の数を$n$とすると、全体のCパリティは$(-1)^n$です。電磁相互作用はCパリティを保存するので、光子2個への崩壊から
  $ C(eta)=(-1)^2=+1 $
  と決まります。光子3個の状態は$(-1)^3=-1$です。親のη中間子と符号が逆なので、電磁相互作用で光子3個に崩れることはありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　状態を表す記号$""^(2 S+1) upright(S)_J$で、中央の文字Sは軌道角運動量$l=0$を表します。左上の数字から全スピン$S$を読み取ります。パリティは$-(-1)^l$、Cパリティは$(-1)^(l+S)$です。

  $""^1 upright(S)_0$では$S=0$、$J=0$です。$P=-1$、$C=+1$なので$J^(P C)=0^(-+)$です。

  $""^3 upright(S)_1$では$S=1$、$J=1$です。$P=-1$、$C=-1$なので$J^(P C)=1^(--)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　J/ψのCパリティは$(-1)^(0+1)=-1$で、光子1個の値と一致します。したがって、仮想光子1個を経て電子と陽電子の対に崩れる経路は許されます。光子2個では$C=+1$なので、電磁相互作用で光子2個には崩れません。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s3.3", [3.3], aim: [複素共役が運動量の向きを逆にすることを示し、パリティの掛け算からK中間子の崩壊でパリティが破れることを読み、足し算と掛け算のちがいを演算子の形で説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$psi^*$での期待値は$integral psi (-ii partial_x psi^*) dif x$です。この積分の複素共役は
  $ integral psi^* (ii partial_x psi) dif x = -integral psi^* (-ii partial_x psi) dif x = -chevron.l hat(p) chevron.r $
  です。運動量の期待値は実数なので、複素共役をとっても同じ値で、$psi^*$での期待値は$-chevron.l hat(p) chevron.r$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$pi^+ pi^0$は、全角運動量0なので$l = 0$で、パリティは$eta_pi^2 = +1$です。$pi^+ pi^+ pi^-$は、軌道角運動量がすべて0なら$eta_pi^3 = -1$です。同じ$K^+$が、パリティ$+1$と$-1$の両方の状態に崩れるので、この崩壊ではパリティが保存していません。これが、弱い力がパリティを破ることの、最初の手がかりの1~つでした（#box[第10節]）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電荷に対応する変換は、波動関数の位相を$ee^(-ii epsilon hat(Q))$で変えるもので、全体には
  $ ee^(-ii epsilon hat(Q)_A) ee^(-ii epsilon hat(Q)_B) = ee^(-ii epsilon (hat(Q)_A + hat(Q)_B)) $
  と作用するので、全体の電荷は和です。一方、パリティは空間反転そのものの固有値です。全体の演算子は$hat(P)_A hat(P)_B$なので、固有値は積になります。
  ]
]
