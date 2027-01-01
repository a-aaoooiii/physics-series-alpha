#import "/template/physics.typ": *

#ans-chapter([第5節　数値計算の基本])

#answer("s5.1", [5.1], aim: [2進法の小数で表せる数と表せない数を見分け、倍精度の数の間隔と、整数をちょうど表せる範囲と、表せる大きさの上限を求められること。], back: [#box[第5節]ステップ1・2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$0.625 = 1 slash 2 + 1 slash 8 = 0.101_((2))$です。$0.1$は、2~倍していって整数の部分をとると$0, 0, 0, 1, 1, 0, 0, 1, 1, dots$と並びがくり返すので、$0.000110011 dots_((2))$と終わりません。倍精度でちょうど表せるのは0.625です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 = 1.0 times 2^0$のとなりは、仮数の最後のビットを1~つ上げた$(1 + 2^(-52)) times 2^0$なので、間隔は$2^(-52) approx 2.2 times 10^(-16)$です。$2^20$のとなりとの間隔は、同じ仮数の変化に$2^20$をかけた$2^(20 - 52) = 2^(-32) approx 2.3 times 10^(-10)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　仮数は、先頭の1と小数部分の52ビットで53ビットなので、$2^53 approx 9.0 times 10^15$までの整数は、どれもちょうど表せます。それより大きいと、間隔が2以上になり、表せない整数が出てきます。いちばん大きい数は、$m < 2$、$e <= 1023$なので$2 times 2^1023 = 2^1024$の少し手前です。$log_10 2^1024 = 1024 times 0.301 approx 308$なので、およそ$10^308$です（くわしく計算すると$1.8 times 10^308$）。
  ]
]

#answer("s5.2", [5.2], aim: [桁落ちで失われるけたを見積もり、有理化・テイラー展開・対数の性質で、近い数の引き算をなくせること。], back: [#box[第5節]ステップ4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　答えはおよそ$1 slash (2 sqrt(x)) = 5 times 10^(-7)$です。#h(1.2pt)$sqrt(x) = 10^6$には、相対的に$2.2 times 10^(-16)$ほど、つまり
  $ 10^6 times 2.2 times 10^(-16) approx 2 times 10^(-10) $
  ほどの丸め誤差があります。差の相対誤差は$2 times 10^(-10) slash (5 times 10^(-7)) approx 4 times 10^(-4)$で、正しいのは3~けたほど、失われるのは12〜13~けたです。

  分子と分母に$sqrt(x + 1) + sqrt(x)$をかけて
  $ sqrt(x + 1) - sqrt(x) = 1 / (sqrt(x + 1) + sqrt(x)) $
  と書けば、引き算がなくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ee^x$は$1 + 10^(-10)$に近く、$epsilon slash 2 approx 1.1 times 10^(-16)$ほどの丸め誤差があります。1を引いた$10^(-10)$の相対誤差は約$10^(-6)$なので、正しいのは6~けたほどです。テイラー展開から$ee^x - 1 = x + x^2 slash 2 + x^3 slash 6 + dots.c$と、引き算のない形で計算すれば、ほぼ16~けた正しく求められます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　対数の性質から
  $ ln (x + 1) - ln x = ln (1 + 1 / x) $
  です。ただし$1 + 1 slash x$を先に計算すると、1に足すところで$1 slash x$の下のけたが丸めで消えます。そこで$1 slash x$が小さいときは、テイラー展開$ln (1 + u) = u - u^2 slash 2 + dots.c$（$u = 1 slash x$）を使って、$1 slash x - 1 slash (2 x^2) + dots.c$と計算します。
  ]
]

#answer("s5.3", [5.3], aim: [丸め誤差のたまり方を見積もり、単精度の細かさで小さな数が消えることと、項の大きさから打ち消しの危険を判断し、打ち切り誤差と丸め誤差を区別できること。], back: [#box[第5節]ステップ3〜5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　同じ向きにそろうと、$10^8 times 1.1 times 10^(-16) approx 1 times 10^(-8)$が上限です。でたらめな向きなら、独立なずれの和は$sqrt(N)$~倍にしかならないので、およそ$10^4 times 1.1 times 10^(-16) approx 1 times 10^(-12)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$epsilon = 2^(-23) approx 1.2 times 10^(-7)$です。$10^(-8)$は$epsilon slash 2 approx 6 times 10^(-8)$より小さいので、$1 + 10^(-8)$はちょうど1に丸められ、$10^(-8)$は消えてしまいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　最大の項$2.8 times 10^3$の丸め誤差は、$2.8 times 10^3 times 1.1 times 10^(-16) approx 3 times 10^(-13)$と見積もれます。$ee^(-10) approx 4.5 times 10^(-5)$に対する相対誤差は$10^(-8)$程度で、約8けたの精度が見込めます。負の$x$の絶対値が増すと桁落ちはさらに激しくなります。十分多くの項を足せば打ち切り誤差は減りますが、大きな項を丸めたときの誤差は残ります。
  ]
]
