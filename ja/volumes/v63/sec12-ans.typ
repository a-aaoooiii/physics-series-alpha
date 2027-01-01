#import "/template/physics.typ": *

#ans-chapter([第12節　高速フーリエ変換])

#answer("s12.1", [12.1], aim: [偶数番目と奇数番目に分ける手順で小さな変換を手で行い、定義と一致することと、かけ算の回数を段の数から求めて、そのままの計算とくらべられること。], back: [#box[第12節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　偶数番目$(0, 0)$と奇数番目$(1, -1)$の変換は
  $ (E_0, E_1) = (0, 0), quad (O_0, O_1) = (1 - 1, 1 + 1) = (0, 2) $
  です。$w = -ii$なので
  $ U_0 = E_0 + O_0 = 0, quad U_1 = E_1 - ii O_1 = -2 ii, quad U_2 = E_0 - O_0 = 0, quad U_3 = E_1 + ii O_1 = 2 ii $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(-ii)^n$は$n = 0, 1, 2, 3$で$1, -ii, -1, ii$なので、$U_1 = 0 + 1 times (-ii) + 0 + (-1) times ii = -2 ii$で、一致します。$u_n = sin(pi n slash 2)$なので、$j = 1$と$3$にだけ成分があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　段の数は$log_2 1024 = 10$、1#sym.wj;段のかけ算は$N slash 2 = 512$~回なので、高速フーリエ変換では$512 times 10 = 5120$~回で、そのままの$1024^2 approx 1.05 times 10^6$~回の約200#sym.wj;分の1です。
  ]
]

#set text(size:12pt)
#set par(leading:1.65em)
#answer("s12.2", [12.2], aim: [読み取りの間隔と時間の長さから、測れる振動数の上限と細かさを求め、エイリアシングで見える振動数を答えられること。], back: [#box[第12節]ステップ4・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Delta t = 10^(-3)$~sなので、ナイキスト振動数は$1 slash (2 Delta t) = 500$~Hzです。900~Hzは、それより$1 slash Delta t = 1000$~Hz低い$-100$~Hzと同じ値になり、実数の信号では$-100$~Hzと100~Hzの成分は組なので、100~Hzとして見えます（ステップ5）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ナイキスト振動数が20~kHzを超えるには、$1 slash (2 Delta t) > 20$~kHzが必要です。両辺を2~倍すると、1~秒に40000~回より多く読み取る必要があるとわかります。CDでは1~秒に44100~回です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　記録の長さを$T$とすると、隣り合う振動数の差は$1 slash T = 1 slash (2 "s") = 0.5$~Hzです。記録の長さを変えずに読み取りの回数だけを増やしても、この間隔は変わりません。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s12.3", [12.3], aim: [輪の上の畳み込みを直接と変換の積の両方で求めて一致を確かめ、高速フーリエ変換を使うと計算が速くなることを見積もれること。], back: [#box[第12節]ステップ6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$a$は$a_0 = a_1 = 1$だけなので、$c_n = b_n + b_(n - 1)$です。$b_(-1) = b_3$に注意して
  $ c = (1 + 4, 2 + 1, 3 + 2, 4 + 3) = (5, 3, 5, 7) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$w = -ii$で計算すると、$A = (2, 1 - ii, 0, 1 + ii)$、$B = (10, -2 + 2 ii, -2, -2 - 2 ii)$です。積は
  $ C = (20, (1 - ii)(-2 + 2 ii), 0, (1 + ii)(-2 - 2 ii)) = (20, 4 ii, 0, -4 ii) $
  です。逆変換$c_n = (1 slash 4) sum_j C_j ii^(j n)$から
  $ c_0 & = (20 + 4 ii - 4 ii) / 4 = 5, quad c_1 = (20 + 4 ii times ii + (-4 ii)(-ii)) / 4 = (20 - 4 - 4) / 4 = 3 \
    c_2 & = (20 - 4 ii + 4 ii) / 4 = 5, quad c_3 = (20 + 4 ii (-ii) + (-4 ii) ii) / 4 = (20 + 4 + 4) / 4 = 7 $
  で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　直接では、$4096^2 approx 1.7 times 10^7$~回のかけ算です。高速フーリエ変換は、1~回で$2048 times 12 = 24576$~回なので、3~回の変換と積の4096~回を合わせて
  $ 3 times 24576 + 4096 = 77824 approx 7.8 times 10^4 $
  回となり、約200~倍速くなります。
  ]
]
