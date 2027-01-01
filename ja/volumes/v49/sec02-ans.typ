#import "/template/physics.typ": *

#ans-chapter([第2節　アインシュタイン方程式])

#answer("s2.1", [2.1], aim: [アインシュタイン方程式のトレースをとって、リッチテンソルが物質から直接決まる形に直し、ニュートン極限から比例定数を決め、光の気体や静止した流体にあてはめられること。], back: [#box[第1節]ステップ3・4の静止系の圧力とトレース])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　両辺に$g^(mu nu)$をかけて足します。$g^(mu nu) R_(mu nu) = R$、$g^(mu nu) g_(mu nu) = 4$、$g^(mu nu) T_(mu nu) = T$なので
  $ R - 1 / 2 times 4 R = -R = kappa T, quad R = -kappa T $
  です。もとの式を$R_(mu nu) = kappa T_(mu nu) + (1 slash 2) g_(mu nu) R$と書き、$R$を入れると
  $ R_(mu nu) = kappa T_(mu nu) - 1 / 2 g_(mu nu) times kappa T = kappa (T_(mu nu) - 1 / 2 g_(mu nu) T) $
  です。ニュートン極限では、いちばん大きいのは$T_(0 0) approx rho$で、$g_(0 0) approx -1$からトレースは$T approx -rho$です。$(0 0)$#sym.wj;成分は
  $ R_(0 0) = kappa (rho - 1 / 2 (-1)(-rho)) = kappa / 2 rho $
  で、左辺は$R_(0 0) = nabla^2 Phi$です。ニュートンの$nabla^2 Phi = 4 pi G rho$と一致するのは、$kappa = 8 pi G$のときです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T = -rho + 3 p = -rho + rho = 0$なので、$R = -8 pi G T = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　止まっている流体では$T^(i j) = p delta^(i j)$で、$g_(i j) approx delta_(i j)$で添字を下げても$T_(i j) approx p delta_(i j)$です。$T = -rho + 3 p$なので
  $ R_(i j) = 8 pi G (p delta_(i j) - 1 / 2 delta_(i j) (-rho + 3 p)) = 8 pi G (rho / 2 - p / 2) delta_(i j) = 4 pi G (rho - p) delta_(i j) $
  です。
  ]
]

#answer("s2.2", [2.2], aim: [保存の式から曲率の組み合わせが決まる計算を確かめ、2~次元の時空や成分の数を通して、方程式の中身を理解すること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla g = 0$なので、$g^(mu nu)$は共変微分の外に出せて、$g^(mu nu) nabla_mu R = nabla^nu R$です。したがって
  $ nabla_mu (a R^(mu nu)+b g^(mu nu) R)=a nabla_mu R^(mu nu)+b nabla^nu R $
  です。右辺の第1~項を縮約したビアンキの恒等式で書き換えます。共通の因子をくくると
  $ frac(a,2) nabla^nu R + b nabla^nu R = (frac(a,2)+b) nabla^nu R $
  となります。曲率が場所によって変わっても発散が0になる条件は$b=-a slash 2$
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~次元では、どんな計量でも
  $ G_(mu nu) = K g_(mu nu) - 1 / 2 g_(mu nu) times 2 K = 0 $
  です。したがって宇宙項を含まないアインシュタイン方程式は
  $ 0=8 pi G T_(mu nu) $
  となります。右辺にエネルギーや運動量をもつ物質を置けません。一方、真空ではこの等式はどんな計量でも成り立ち、計量を決める条件が何も残りません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　対角成分は4~個です。対角線の上にある成分を上の行から数えると、順に3~個、2~個、1~個です。下側は対称性から決まります。独立な成分の数は
  $ 4 + (3+2+1)=4+frac(4 times 3,2)=10 $
  です。
  ]
]

#answer("s2.3", [2.3], aim: [アインシュタイン方程式の比例定数と、物質の中の曲率半径の大きさを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　SIで分子を計算すると$8 pi G=8 pi times 6.67 times 10^(-11) approx 1.68 times 10^(-9)$です。分母は$c^4=(3.0 times 10^8)^4=8.1 times 10^33$なので
  $ (8 pi G) / c^4 approx (1.68 times 10^(-9)) / (8.1 times 10^33) approx 2.07 times 10^(-43) "m/J" $
  です（単位は$"N" dot "m"^2 dot "kg"^(-2) dot "s"^4 dot "m"^(-4) = "s"^2 slash ("kg" dot "m")$で、$"m/J" = "m" slash ("kg" dot "m"^2 dot "s"^(-2))$と同じです）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$4 pi G rho = 4 pi times 6.67 times 10^(-11) times 5.5 times 10^3 approx 4.61 times 10^(-6) space "s"^(-2)$なので
  $ r_"c" = (3.0 times 10^8) / sqrt(4.61 times 10^(-6)) approx (3.0 times 10^8) / (2.15 times 10^(-3)) approx 1.4 times 10^11 "m" $
  です。地球と太陽の距離と同じくらいで、地球の半径（$6.4 times 10^6$~m）よりずっと大きいので、地球の重力は弱い重力です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$c slash sqrt(4 pi G rho) = 1$~mを$rho$について解くと
  $ rho = c^2 / (4 pi G times (1 "m")^2) = (9.0 times 10^16) / (4 pi times 6.67 times 10^(-11)) approx 1.1 times 10^26 space "kg/m"^3 $
  です。中性子星の密度の約3#sym.wj;億倍です。
  ]
]
