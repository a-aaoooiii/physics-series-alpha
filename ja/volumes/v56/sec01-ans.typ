#import "/template/physics.typ": *

#ans-chapter([第1節　原子核の大きさと構成])

#answer("s1.1", [1.1], aim: [ボルン近似で断面積が点電荷の$abs(F)^2$~倍になることと、一様な球の形状因子を導き、小さな$q$の展開から電荷の広がりの2#sym.wj;乗平均が読めることを確かめられること。], back: [#box[第2巻第4節]のテイラー展開と#box[第5巻第6節]の重積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　密度は$rho = 3 Z e slash (4 pi R^3)$（$r < R$）です。$bold(q)$の向きを$z$#sym.wj;軸にとると、角度の積分は$2 pi integral_0^pi ee^(-ii q r cos theta) sin theta dif theta = 4 pi sin(q r) slash (q r)$なので
  $ F(q) = 3 / (4 pi R^3) integral_0^R (4 pi sin q r) / (q r) r^2 dif r = 3 / (q R^3) integral_0^R r sin q r dif r $
  です。部分積分で
  $ integral_0^R r sin q r dif r = [-(r cos q r) / q]_0^R + integral_0^R (cos q r) / q dif r = (sin q R - q R cos q R) / q^2 $
  なので、$F(q) = 3 (sin x - x cos x) slash x^3$（$x = q R$）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2#sym.wj;次まで展開すると$ee^(-ii bold(q) dot bold(r)) approx 1 - ii bold(q) dot bold(r) - (bold(q) dot bold(r))^2 slash 2$です。球対称なので1#sym.wj;次の項の平均は0で、$(bold(q) dot bold(r))^2 = q^2 r^2 cos^2 theta$の平均は$q^2 r^2 slash 3$です。よって$F approx 1 - q^2 chevron.l r^2 chevron.r slash 6$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l r^2 chevron.r = (3 slash R^3) integral_0^R r^4 dif r = 3 R^2 slash 5$です。一方、$sin x - x cos x = x^3 slash 3 - x^5 slash 30 + dots$なので、$F = 1 - x^2 slash 10 + dots$です。$q^2 chevron.l r^2 chevron.r slash 6 = q^2 (3 R^2 slash 5) slash 6 = x^2 slash 10$で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ポアソン方程式の変換$-q^2 tilde(phi) = -tilde(rho) slash epsilon_0$から$tilde(V) = -e tilde(rho) slash (epsilon_0 q^2)$で、ボルン近似では$f = -m tilde(V) slash (2 pi ℏ^2) = m e tilde(rho) slash (2 pi epsilon_0 ℏ^2 q^2)$です。$tilde(rho) = Z e$なら$f_"点"$なので、$f = f_"点" F(bold(q))$です。
  ]
]

#answer("s1.2", [1.2], aim: [半径の式から原子核の大きさを数で求め、原子核の密度が身のまわりの物質とけたちがいであることと、原子の大きさとの比を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　半径の式#box[$R = 1.2 A^(1 slash 3)$~fm]から、$""^4"He"$は約1.9~fm、$""^56"Fe"$は約4.6~fm、$""^238"U"$は約7.4~fmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$0.14 space "fm"^(-3) med = 1.4 times 10^(44) space "m"^(-3)$に核子の質量をかけて、約$2.3 times 10^(17)$~kg/m#super[3]です。水（$1.0 times 10^3$~kg/m#super[3]）の$2 times 10^(14)$~倍ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$0.18 times 10^(-9) slash (7.1 times 10^(-15)) approx 2.5 times 10^4$で、約2#sym.wj;万5000#sym.wj;分の1です。
  ]
]

#answer("s1.3", [1.3], aim: [回折の極小の角と、α粒子が近づける距離を見積もり、2#sym.wj;乗平均の半径と一様な球の半径を行き来できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　半径と波数は
  $ R = 1.2 times 40^(1 slash 3) "fm" med approx 4.10 "fm", quad k = 300 / 197.3 space "fm"^(-1) med approx 1.52 space "fm"^(-1) $
  です。最初の極小は$q R = 4.49$のところなので
  $ q = 4.49 / 4.10 space "fm"^(-1) med approx 1.095 space "fm"^(-1), quad sin theta / 2 = 1.095 / (2 times 1.52) approx 0.360 $
  で、$theta approx 42 degree$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　運動エネルギーとクーロン力のポテンシャルエネルギーが等しくなる距離は
  $ d = (2 times 79 times 1.440 "MeV·fm") / (30 "MeV") approx 7.6 "fm" $
  です。金の原子核の半径$1.2 times 197^(1 slash 3) "fm" med approx 7.0$~fmとほとんど同じで、核力を無視できなくなるので、ラザフォードの式からずれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(5 slash 3) times 3.48 "fm" med approx 4.49$~fmです。$1.2 times 40^(1 slash 3) "fm" med approx 4.10$~fmより1#sym.wj;割ほど大きく、図1.2のとおり、軽い原子核では$r_0$が大きめになります。
  ]
]
