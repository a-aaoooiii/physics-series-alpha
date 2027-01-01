#import "/template/physics.typ": *

#ans-chapter([第4節　ベルヌーイの定理])

#answer("s4.1", [4.1], aim: [トリチェリの定理をエネルギーの保存として説明し、連続の式とあわせて、穴から出る水の速さと、容器の水がなくなるまでの時間を、ゆっくり変わる流れとして求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v = sqrt(2 g h) = sqrt(2 times 9.81 times 1.0)$~#box[m/s] $approx 4.4$~#box[m/s]です。水面から穴までの流管をステップ3のように見ると、時間$dif t$に水面から質量$dif m$の水がへり、穴から同じ$dif m$が出ていきます。あいだの水のようすは変わらず、水面と穴の圧力はどちらも$p_0$なので、まわりの空気がする仕事は$p_0 dif V - p_0 dif V = 0$です。したがって、水面の$dif m$の重力のポテンシャルエネルギー$dif m thin g h$が、穴から出る$dif m$の運動エネルギーになり、高さ$h$から落ちたのと同じ速さになります。穴の近くの水は、上の水に押されて入れかわっていくだけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　水は縮まないので、水面が下がって減る体積の割合$-A dif h slash upright(d) t$は、穴から出る流量$a v = a sqrt(2 g h)$に等しくなります。したがって$dif h slash upright(d) t = -(a slash A) sqrt(2 g h)$です。ベルヌーイの定理は定常な流れで導きましたが、水面の速さ$a v slash A$は穴から出る速さの$a slash A = 2 times 10^(-4)$~倍しかなく、流れはごくゆっくりとしか変わらないので、各時刻の流れを定常とみなして使えます（水面の速さも0とおけます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif h slash sqrt(h) = -(a slash A) sqrt(2 g) dif t$を、$h$が$h_0$から0まで、$t$が0から$T$まで積分すると$2 sqrt(h_0) = (a slash A) sqrt(2 g) T$なので
  $ T = A / a sqrt((2 h_0) / g) = (0.50) / (1.0 times 10^(-4)) times sqrt((2 times 1.0) / 9.81) "s" med approx 2.3 times 10^3 "s" $
  で、約38分です。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("s4.2", [4.2], aim: [よどみ点の圧力の上がりから速さを求め、縮まないとみなせる速さの目安を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　飛行機から見ると、空気は速さ$v$で向かってくる定常な流れです。前の口に向かう流線をとると、オイラー方程式の流線に沿った成分
  $ rho v (partial v) / (partial s) = -(partial p) / (partial s) $
  を、遠く（圧力$p$、速さ$v$）から口（よどみ点。速さ0、圧力$p_"s"$）まで積分すると、#h(1.2pt)$-rho v^2 slash 2 = -(p_"s" - p)$で、口の圧力は$p_"s" = p + rho v^2 slash 2$です。

  横の穴の圧力はまわりと同じ$p$なので、差は$Delta p = rho v^2 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$v = sqrt(2 Delta p slash rho) = sqrt(2 times 500 slash 1.2)$~#box[m/s] $approx 29$~#box[m/s]で、時速にすると約104~km/hです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v = 0.3 times 343$~#box[m/s] $approx 1.0 times 10^2$~#box[m/s]では、$Delta p = 1.2 times (1.0 times 10^2)^2 slash 2$~Pa $approx 6 times 10^3$~Paで、気圧の約6%です。圧力がこれだけ変わると、空気の密度も#box[#set text(cjk-latin-spacing: none);数%]変わるので、密度を一定とする近似の誤差が目立ち始めます。この近似を使う速さの目安は、音速の#box[3割]程度までです。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s4.3", [4.3], aim: [サイフォンの流れにベルヌーイの定理を使い、出る速さと管の中の圧力、圧力が0になる高さを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　水面（速さ0、圧力$p_0$）から出口（圧力$p_0$、水面より0.50~m下）までの流線で、$rho g times 0.50 "m" med = rho v^2 slash 2$なので、$v = sqrt(2 times 9.81 times 0.50)$~#box[m/s] $approx 3.1$~#box[m/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　管の太さは一定なので、どこでも速さは同じ$v$です。いちばん高いところ（水面より1.0~m上）の圧力は$p = p_0 - rho g times 1.0 "m" - rho v^2 slash 2$で
  $ p = (1.013 times 10^5 - 9.81 times 10^3 - 4.9 times 10^3) "Pa" med approx 8.7 times 10^4 "Pa" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　高さを$H$とすると、そこの圧力は$p_0 - rho g H - rho v^2 slash 2 = p_0 - rho g (H + 0.50 "m")$です。これが0になるのは
  $ H = p_0 / (rho g) - 0.50 "m" med = (1.013 times 10^5) / (1.00 times 10^3 times 9.81) "m" - 0.50 "m" med approx 9.8 "m" $
  のときです。実際には、圧力が水の飽和蒸気圧まで下がると水が沸騰して気泡ができ、流れが切れてしまうので、それより低い高さが限度です。
  ]
]
