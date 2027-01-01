#import "/template/physics.typ": *

#ans-chapter([第6節　シュヴァルツシルト時空])

#answer("s6.1", [6.1], aim: [$G = c = 1$の単位で質量を長さに直し、SIの式と行き来して、遠くでニュートン極限に戻ることを確かめられること。], back: [#box[第3節]ステップ3の弱い重力と時計の進み方])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$G slash c^2$をかけます。月は
  $ 7.35 times 10^22 times 7.42 times 10^(-28) approx 5.5 times 10^(-5) "m" $
  で約0.05~mm、木星は$1.90 times 10^27 times 7.42 times 10^(-28) approx 1.41$~mです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　太陽の質量は$1.48$~kmなので、シリウスBは$M = 1.02 times 1.48 approx 1.51$~km、シュヴァルツシルト半径は$2 M approx 3.02$~kmです。半径との比は
  $ (2 M) / R = (3.02 times 10^3) / (5.6 times 10^6) approx 5.4 times 10^(-4) $
  です。表面では$|Phi| = M slash R$なので$2 M slash R = 2 |Phi|$で、#box[第5節]の値$2.7 times 10^(-4)$のちょうど2~倍になっています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M$を$G M slash c^2$に、時間$tau$、$t$を$c tau$、$c t$に置きかえると、$c dif tau = sqrt(1 - 2 G M slash (r c^2)) thin c dif t$です。両辺を$c$で割って
  $ upright(d) tau = sqrt(1 - (2 G M) / (r c^2)) dif t $
  です。$r$が大きいときは
  $ sqrt(1 - (2 G M) / (r c^2)) approx 1 - (G M) / (r c^2) = 1 + Phi / c^2 $
  で、#box[第5節]の$g_(0 0) approx -(1 + 2 Phi slash c^2)$（SIの形）から出る時計の進み方に戻ります。
  ]
]

#answer("s6.2", [6.2], aim: [止まった時計の式と赤方偏移の式を使い、強い重力で弱い重力の近似がどれだけずれるかを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　中性子星の表面で$2 M slash R=4.14 slash 12=0.345$です。表面の時計が刻む時間を遠方の時計が刻む時間で割ると
  $ sqrt(1 - (2 M) / R) = sqrt(0.655) approx 0.81 $
  です。遠方で100~sたつ間に、表面の時計は約81~s進みます。弱い重力の近似を使うと
  $ 1-frac(M,R)=1-frac(2.07,12) approx 0.828 $
  となり、正確な値より2%ほど大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　光を出す場所は$r_1=R$、受け取る場所は$r_2 -> infinity$です。振動数の比は$f_2 slash f_1=sqrt(1-2 M slash R) approx 0.809$です。光速は同じなので、波長の比はその逆数です。
  $ frac(lambda_2,lambda_1)=frac(f_1,f_2) approx frac(1,0.809) approx 1.24 $
  遠方で測る波長は表面で測る波長より約24%長くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　同じ座標時間の間にそれぞれの時計が刻む固有時を求めます。内側の値を外側の値で割ると
  $ sqrt((1 - 2 slash 4) / (1 - 2 slash 8)) = sqrt(0.5 / 0.75) = sqrt(2 / 3) approx 0.82 $
  です。内側の時計のほうが遅く、半径が小さいほど時計がゆっくり進むという予想と合います。
  ]
]

#answer("s6.3", [6.3], aim: [動径方向の距離を近似で求め、規格化の式と保存量から$r$の動きを導き、止まった観測者が測る速さに直せること。], back: [#box[第4節]ステップ2の規格化、#box[第3節]ステップ2の固有時])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = 2 M slash r$が小さいとき$(1 - x)^(-1 slash 2) approx 1 + x slash 2$なので、$upright(d) l approx (1 + M slash r) dif r$です。積分すると
  $ l approx integral_(r_1)^(r_2) (1 + M / r) dif r = r_2 - r_1 + M ln(r_2 / r_1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta = pi slash 2$では、規格化の式$g_(mu nu) u^mu u^nu = -1$は
  $ -(1 - (2 M) / r) dot(t)^2 + (dot(r)^2) / (1 - 2 M slash r) + r^2 dot(phi)^2 = -1 $
  です。$dot(t) = E slash (1 - 2 M slash r)$、$dot(phi) = L slash r^2$を入れると
  $ -(E^2) / (1 - 2 M slash r) + (dot(r)^2) / (1 - 2 M slash r) + L^2 / r^2 = -1 $
  で、両辺に$1 - 2 M slash r$をかけて整理すると、$dot(r)^2 = E^2 - (1 - 2 M slash r)(1 + L^2 slash r^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = 1$、$L = 0$なので、（2）から$dot(r)^2 = 1 - (1 - 2 M slash r) = 2 M slash r$、また$dot(t) = 1 slash (1 - 2 M slash r)$です。止まった観測者は、距離を$upright(d) l = upright(d) r slash sqrt(1 - 2 M slash r)$、時間を$upright(d) tau_0 = sqrt(1 - 2 M slash r) dif t$で測るので、速さは
  $ v = abs((dif l) / (dif tau_0)) = abs((dif r) / (dif t)) 1 / (1 - 2 M slash r) = abs(dot(r) / dot(t)) 1 / (1 - 2 M slash r) = abs(dot(r)) = sqrt((2 M) / r) $
  です。$r = 5.8 M$では$sqrt(2 slash 5.8) approx 0.59$で、光速の0.59~倍です。
  ]
]
