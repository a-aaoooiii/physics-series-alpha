#import "/template/physics.typ": *

#ans-chapter([第7節　経路積分])

#answer("s7.1", [7.1], aim: [平方完成で短時間の振幅を求め、振幅をつないで時間が加算されることを示せること。], back: [#box[第10巻]#sym.wj;#box[第7節]のガウス積分])[
  #set par(leading:0.85em,spacing:0.8em)
  #show math.equation.where(block:true): set block(above:0.8em,below:0.8em)
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$-a x^2 + b x = -a (x - b slash (2 a))^2 + b^2 slash (4 a)$なので、$u = x - b slash (2 a)$とおくと
  $ integral_(-oo)^oo ee^(-a x^2 + b x) dif x = ee^(b^2 slash (4 a)) integral_(-oo)^oo ee^(-a u^2) dif u = sqrt(pi / a) ee^(b^2 slash (4 a)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x_(j + 1) - x_j = Delta$とおくと、(1)の式の2~つの部分は
  $ b^2 / (4 a) = (-Delta^2 slash ℏ^2) / (4 ii epsilon slash (2 m ℏ)) = (ii m Delta^2) / (2 ℏ epsilon), quad sqrt(pi / a) = sqrt((2 pi m ℏ) / (ii epsilon)) $
  です。したがって
  $ integral (dif p) / (2 pi ℏ) ee^(ii p Delta slash ℏ - ii p^2 epsilon slash (2 m ℏ)) = 1 / (2 pi ℏ) sqrt((2 pi m ℏ) / (ii epsilon)) ee^(ii m Delta^2 slash (2 ℏ epsilon)) = sqrt(m / (2 pi ii ℏ epsilon)) ee^(ii m Delta^2 slash (2 ℏ epsilon)) $
  です。各区間のポテンシャルの位相も含めて$N$~個を掛けると、係数は$(m slash (2 pi ii ℏ epsilon))^(N slash 2)$、指数は各区間の作用を足した$S$の$ii slash ℏ$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$alpha_1 = m slash (2 ℏ T_1)$、$alpha_2 = m slash (2 ℏ T_2)$とおくと、$x_1$についての指数は
  $ ii alpha_2 (x_2 - x_1)^2 + ii alpha_1 (x_1 - x_0)^2 = -a x_1^2 + b x_1 + ii (alpha_2 x_2^2 + alpha_1 x_0^2) $
  $ a = -ii (alpha_1 + alpha_2), quad b = -2 ii (alpha_2 x_2 + alpha_1 x_0) $
  です。(1)から、$x_1$の積分は$sqrt(pi slash a) ee^(b^2 slash (4 a))$で、指数をまとめると
  $ ii (alpha_2 x_2^2 + alpha_1 x_0^2) - ii (alpha_2 x_2 + alpha_1 x_0)^2 / (alpha_1 + alpha_2) = ii (alpha_1 alpha_2) / (alpha_1 + alpha_2) (x_2 - x_0)^2 = (ii m (x_2 - x_0)^2) / (2 ℏ (T_1 + T_2)) $
  です（$alpha_1 alpha_2 slash (alpha_1 + alpha_2) = m slash (2 ℏ (T_1 + T_2))$）。前の係数も
  $ sqrt(m / (2 pi ii ℏ T_2)) sqrt(m / (2 pi ii ℏ T_1)) sqrt(pi / (-ii (alpha_1 + alpha_2))) = sqrt(m / (2 pi ii ℏ (T_1 + T_2))) $
  となります。左辺の3つの平方根の位相は順に$-pi slash 4,-pi slash 4,pi slash 4$で、和は右辺と同じ$-pi slash 4$です。したがって振幅は$K(x_2,x_0;T_1+T_2)$です。
  ]
]

#answer("s7.2", [7.2], aim: [古典力学の道の作用と、そこからずれた道の作用の増え分を計算できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　古典的な道$x_"cl" (t)=x_a+(x_b-x_a)t slash T$を微分すると、速度は一定です。
  $ dot(x)_"cl"=frac(x_b-x_a,T) $
  自由粒子のラグランジアンは運動エネルギーに等しいので、作用は
  $ S_"cl"=integral_0^T frac(m,2) dot(x)_"cl"^2 dif t=frac(m(x_b-x_a)^2,2T) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(m slash 2) (dot(x)_"cl" + dot(y))^2 = (m slash 2) dot(x)_"cl"^2 + m dot(x)_"cl" dot(y) + (m slash 2) dot(y)^2$です。交差する項は、部分積分で
  $ integral_0^T m dot(x)_"cl" dot(y) dif t = [m dot(x)_"cl" y]_0^T - integral_0^T m dot.double(x)_"cl" y dif t = 0 $
  です。始点と終点を固定したので$y(0)=y(T)=0$となり、境界項が消えます。残る積分も、等速運動では加速度$dot.double(x)_"cl"$が0なので消えます。したがって
  $ S[x_"cl"+y]=S_"cl"+frac(m,2) integral_0^T dot(y)^2 dif t $
  です。ずれの1次の項が消えることが、作用の停留条件です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ずれを時間で微分すると$dot(y)=Delta y (pi slash T) cos(pi t slash T)$です。2乗して積分するときは
  $ integral_0^T cos^2 (pi t slash T) dif t=integral_0^T frac(1+cos(2pi t slash T),2) dif t=frac(T,2) $
  を使います。余弦の項はちょうど1~周期で積分すると0です。よって作用の増分は
  $ m / 2 integral_0^T dot(y)^2 dif t = m / 2 (Delta y)^2 pi^2 / T^2 T / 2 = (pi^2 m (Delta y)^2) / (4 T) $
  です。
  ]
]

#answer("s7.3", [7.3], aim: [力を受けない粒子の振幅が、シュレディンガー方程式を満たし、時刻0で位置の決まった状態に戻ることを確かめ、重い分子の道の幅を見積もって分子の大きさとくらべられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$K = C T^(-1 slash 2) ee^(ii m x^2 slash (2 ℏ T))$（$x = x_b - x_a$、$C$は定数）とおきます。
  $ ii ℏ partial_T K = ii ℏ (-1 / (2 T) - (ii m x^2) / (2 ℏ T^2)) K = (-(ii ℏ) / (2 T) + (m x^2) / (2 T^2)) K $
  です。一方、#h(1.2pt)$partial_x K = (ii m x slash (ℏ T)) K$、#h(1.2pt)$partial_x^2 K = (ii m slash (ℏ T) - m^2 x^2 slash (ℏ^2 T^2)) K$なので
  $ -ℏ^2 / (2 m) partial_x^2 K = (-(ii ℏ) / (2 T) + (m x^2) / (2 T^2)) K $
  で、両辺は一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$abs(ee^(ii m x^2 slash (2 ℏ T)))= 1$なので、#h(1.2pt)$abs(K)^2 = m slash (2 pi ℏ T)$で、$x_b$によりません。$T -> 0$では、ステップ1の式で$K$は$chevron.l x_b|x_a chevron.r = delta(x_b - x_a)$に近づきます。$x_b != x_a$では、位相$m (x_b - x_a)^2 slash (2 ℏ T)$が$x_b$とともに激しく振動し、ほかの関数とかけて積分すると打ち消し合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#study-ref("read-7")[解説例「道の幅の見積もり」]の式に数値を入れると
  $ Delta y = sqrt((4 ℏ T) / (pi m)) = sqrt(4 times 1.055 times 10^(-34) times 0.010 slash (pi times 1.2 times 10^(-24))) "m" approx 1.1 times 10^(-6) "m" $
  です。分子の大きさ（1~nmほど）よりずっと大きい（1000~倍ほど）ので、$"C"_60$の分子でも、干渉のような量子力学の効果が見えうることがわかります。
  ]
]
