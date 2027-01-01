#import "/template/physics.typ": *

#ans-chapter([第5節　ニュートン極限])

#answer("s5.1", [5.1], aim: [ニュートン極限の式で地表の落下を確かめ、測地線方程式の時間の成分から、ニュートン力学のエネルギー保存が出ることを示せること。], back: [#study-ref("qs4.2")[確認問題4.2]の保存量と規格化、#study-ref("qin1")[入口テスト1]の展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Phi = g z$なので$nabla Phi = (0, 0, g)$で、$upright(d)^2 z slash upright(d) t^2 = -g$です。落ちる加速度は$g$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g^(0 0) = -1 slash (1 + 2 Phi)$です。計量は時間によらず$g_(0 i) = 0$なので、上の添字が$0$のクリストッフェル記号で0でないのは
  $ Gamma^0_(0 i) = Gamma^0_(i 0) = 1 / 2 g^(0 0) partial_i g_(0 0) = (partial_i Phi) / (1 + 2 Phi) $
  だけです。$t$#sym.wj;成分の測地線方程式は、この2~つの項をまとめて
  $ dot.double(t) + (2 (partial_i Phi) dot(x)^i dot(t)) / (1 + 2 Phi) = 0 $
  です。$Phi$は時間によらないので$upright(d) Phi slash upright(d) tau = (partial_i Phi) dot(x)^i$で、
  $ dif / (dif tau) ((1 + 2 Phi) dot(t)) = 2 (partial_i Phi) dot(x)^i dot(t) + (1 + 2 Phi) dot.double(t) = 0 $
  です（2~つめの等号は、上の式に$1 + 2 Phi$をかけたもの）。$E = (1 + 2 Phi) dot(t)$は一定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　規格化の式から$dot(t)^2 = (1 + dot(bold(x))^2) slash (1 + 2 Phi)$なので
  $ E = (1 + 2 Phi) dot(t) = sqrt((1 + 2 Phi)(1 + dot(bold(x))^2)) approx 1 + Phi + 1 / 2 dot(bold(x))^2 $
  です（$Phi$と$dot(bold(x))^2$の1~次まで）。この範囲では$dot(bold(x)) approx upright(d) bold(x) slash upright(d) t = bold(v)$なので、$E - 1 approx Phi + v^2 slash 2$です。これは1~kgあたりの重力のポテンシャルエネルギーと運動エネルギーの和で、$E$の保存は、ニュートン力学の力学的エネルギーの保存です。
  ]
]

#answer("s5.2", [5.2], aim: [脱出速度や時計の遅れを使って、重力の強さ$|Phi|$を見積もれること。], back: [#study-ref("qin2")[入口テスト2]の脱出速度、#box[第3節]ステップ3の時計])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$c = 1$の単位で$v_"esc" = 5.95 times 10^4 slash (3.0 times 10^8) approx 1.98 times 10^(-4)$なので
  $ |Phi| = v_"esc"^2 / 2 = (1.98 times 10^(-4))^2 / 2 approx 2.0 times 10^(-8) $
  で、地球（$7.0 times 10^(-10)$）と太陽（$2.1 times 10^(-6)$）のあいだです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　遅れる割合は$1 - sqrt(-g_(0 0)) approx |Phi|$なので、$2.1 times 10^(-6) times 3.16 times 10^7 approx 66$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v_"esc"^2 = 2 |Phi| = 1$なので、$v_"esc" = 1$、つまり光速と同じです。脱出速度が光速に届くほど重力が強く、ニュートン極限はまったく使えません。
  ]
]

#answer("s5.3", [5.3], aim: [点の質量のまわりの潮汐の行列を計算し、間隔の方程式を解いて、地表での大きさを見積もれること。], back: [#box[第2巻]#sym.wj;#box[第7節]の双曲線関数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = sqrt(x^2 + y^2 + z^2)$なので$partial_i Phi = G M x_i slash r^3$、もう1回微分して
  $ partial_i partial_j Phi = G M (delta_(i j) / r^3 - (3 x_i x_j) / r^5) $
  です。点$(0, 0, r)$では、#h(1.2pt)$partial_x^2 Phi = partial_y^2 Phi = G M slash r^3$、#h(1.2pt)$partial_z^2 Phi = G M (1 - 3) slash r^3 = -2 G M slash r^3$、ほかは0です。対角成分の和は$(1 + 1 - 2) G M slash r^3 = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　縦の成分は$upright(d)^2 xi^z slash upright(d) t^2 = -partial_z^2 Phi thin xi^z = omega^2 xi^z$で、$r$を一定とみるので$omega^2 = 2 G M slash r^3$は定数です。はじめの間隔が$xi_0$、はじめの速さの差が0なので、解は$xi^z = xi_0 cosh(omega t)$で、間隔は広がっていきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega^2 = 2 times 1.54 times 10^(-6) = 3.08 times 10^(-6) space "s"^(-2)$、$omega t$は小さいので$cosh(omega t) approx 1 + omega^2 t^2 slash 2$です。余分に離れる距離は
  $ xi_0 (omega^2 t^2) / 2 = 1 times (3.08 times 10^(-6) times 3^2) / 2 approx 1.4 times 10^(-5) "m" $
  で、約14~μmです。
  ]
]
