#import "/template/physics.typ": *

#ans-chapter([第12節　暗黒物質と暗黒エネルギー])

#answer("s12.1", [12.1], aim: [回転曲線から銀河の質量と密度を見積もり、光る物質と比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　質量がすべて内側にあれば、$v = sqrt(G M slash r)$は$r^(-1 slash 2)$に比例するので
  $ v(50 "kpc") = 230 "km/s" med times sqrt(8.2 / 50) approx 93 "km/s" $
  です。実際の速さがこれよりずっと大きければ、8.2~kpcの外にも大きな質量があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$v$が同じなら、$M$は$r$に比例するので、#study-ref("read-12")[解説例「銀河系の質量」]の値から
  $ M(50 "kpc") = 2.0 times 10^41 times 50 / 8.2 "kg" med approx 1.2 times 10^42 "kg" $
  で、約$6.1 times 10^11 M_dot.o$です。星の質量$6 times 10^10 M_dot.o$の約10~倍で、質量のほとんどは見えない物質です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v^2 = 5.29 times 10^10$ (#box[m/s])²、$r^2 = (8.2 times 3.086 times 10^19)^2$~m² $= 6.40 times 10^40$~m²なので
  $ rho = (5.29 times 10^10) / (4 pi times 6.674 times 10^(-11) times 6.40 times 10^40) space "kg/m"^3 med approx 9.9 times 10^(-22) space "kg/m"^3 $
  です。陽子の質量#box[$1.673 times 10^(-27)$~kg]で割ると$5.9 times 10^5$~個/m³、1~cm³あたり約0.59~個です。

  太陽の近くの暗黒物質の密度の見積もり（1~cm³あたり陽子0.3〜0.4~個分ほど）と桁が合います（光る物質の重力の分も入れたので、少し大きめです）。
  ]
]

#answer("s12.2", [12.2], aim: [ビリアル定理で銀河団の質量を見積もり、暗黒物質がふつうの物質の約5~倍で、ふつうの物質ではないと考えられる理由を説明できること。], back: [#box[第3節]ステップ1・2のビリアル定理と一様な球の重力のエネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　運動エネルギーの平均は$K = (1 slash 2) M times 3 sigma^2$、重力のエネルギーは$Omega = -(3 slash 5) G M^2 slash R$です。$2 K + Omega = 0$に入れると
  $ 3 M sigma^2 = 3 / 5 (G M^2) / R quad arrow.r.double quad M = (5 sigma^2 R) / G $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sigma = 1.0 times 10^6$~#box[m/s]、#box[$R = 2 times 3.086 times 10^22$~m] #box[$= 6.17 times 10^22$~m]なので
  $ M = (5 times (1.0 times 10^6)^2 times 6.17 times 10^22) / (6.674 times 10^(-11)) "kg" med approx 4.6 times 10^45 "kg" med approx 2.3 times 10^15 M_dot.o $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M slash L = 2.3 times 10^15 M_dot.o slash (1 times 10^13 L_dot.o) approx 230 thin M_dot.o slash L_dot.o$で、太陽の約230~倍です。星の集まりの$M slash L$は太陽の数倍ほどなので、質量の大部分は光る星ではありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　#box[$(0.31 - 0.049) slash 0.049 approx 5$~倍]です。理由は次のうちの2~つです。①ふつうの物質は元素合成と宇宙背景放射から約5%と決まっている。②ふつうの物質なら光を出したり吸ったりする。③光と結びついていたふつうの物質だけでは、今の銀河まで育たない。
  ]
]

#answer("s12.3", [12.3], aim: [加速に必要な負の圧力を導き、暗黒エネルギーがあると年齢が長くなることと、加速が始まった時期を確かめられること。], back: [#box[第9節]ステップ5の物質だけの宇宙の年齢、#box[第2巻第4節]のテイラー展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~つめの式に$p = w rho c^2$を入れると
  $ dot.double(a) / a = -(4 pi G) / 3 rho (1 + 3 w) $
  で、$rho > 0$なので、$dot.double(a) > 0$は$w < -1 slash 3$（$p < -rho c^2 slash 3$）のときです。密度が一定なら、密度の変わり方の式$3 (dot(a) slash a) rho (1 + w) = 0$から$w = -1$（$p = -rho c^2$）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$epsilon = Omega_Lambda$が小さいと$op("arsinh") u approx u$なので
  $ H_0 t_0 approx 2 / (3 sqrt(epsilon)) sqrt(epsilon / (1 - epsilon)) = 2 / (3 sqrt(1 - epsilon)) -> 2 / 3 $
  です。同じ$H_0$なら、昔の膨張は物質だけの宇宙より遅いので、年齢が長くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　等しいのは$Omega_"m" (1 + z)^3 = Omega_Lambda$から$(1 + z)^3 approx 2.23$、$z approx 0.31$、加速が始まるのは$Omega_"m" (1 + z)^3 = 2 Omega_Lambda$から$(1 + z)^3 approx 4.45$、$z approx 0.65$です。

  このとき$x^3 = Omega_"m" slash (2 Omega_Lambda)$なので、ステップ5の式は
  $ sinh(3 / 2 sqrt(Omega_Lambda) H_0 t) = x^(3 slash 2) sqrt(Omega_Lambda / Omega_"m") = sqrt(Omega_"m" / (2 Omega_Lambda)) sqrt(Omega_Lambda / Omega_"m") = 1 / sqrt(2) $
  です。$op("arsinh")(1 slash sqrt(2)) = ln (1 slash sqrt(2) + sqrt(3 slash 2)) approx ln 1.932 approx 0.658$なので
  $ H_0 t = 2 / (3 sqrt(0.69)) times 0.658 approx 0.528, quad t approx 0.528 times 1.44 times 10^10 med "年" med approx 7.6 times 10^9 med "年" $
  です。今の$H_0 t_0 approx 0.955$との差は#box[$0.427 slash H_0 approx 6.1 times 10^9$~年]で、加速は今から60#sym.wj;億年ほど前に始まりました。
  ]
]
