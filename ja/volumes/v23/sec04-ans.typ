#import "/template/physics.typ": *

#ans-chapter([第4節　エネルギーと運動量の輸送])

#answer("s4.1", [4.1], aim: [出力と断面積から強度を求め、強度から電場と磁場の振幅を求めること。電場と磁場のエネルギーが等しく、エネルギー密度 $times$ 速さが強度になることを数で確かめること。吸収する面が受ける力を求めること。])[
  #strong[(1)]　強度は $I = (1.0 times 10^(-3)) \/ (1.0 times 10^(-6)) = 1.0 times 10^3$~$"W/m"^2$ です。電場と磁場の振幅は
  $ E_0 = sqrt((2 I) / (c epsilon_0)) = sqrt((2 times 1.0 times 10^3) / (3.00 times 10^8 times 8.85 times 10^(-12))) approx 8.7 times 10^2 "V/m", quad B_0 = E_0 / c approx 2.9 times 10^(-6) "T" $
  です。

  #strong[(2)]　$chevron.l cos^2 chevron.r = 1 \/ 2$ なので、電場のエネルギー密度の平均は
  $ epsilon_0 / 2 chevron.l E^2 chevron.r = (epsilon_0 E_0^2) / 4 approx (8.85 times 10^(-12) times (8.7 times 10^2)^2) / 4 approx 1.7 times 10^(-6) space "J/m"^3 $
  です。磁場のほうは、$mu_0 c^2 = 1 \/ epsilon_0$ を使って
  $ (chevron.l B^2 chevron.r) / (2 mu_0) = B_0^2 / (4 mu_0) = E_0^2 / (4 mu_0 c^2) = (epsilon_0 E_0^2) / 4 $
  で、同じ値です。合計に $c$ をかけると
  $ c chevron.l u chevron.r approx 3.00 times 10^8 times 3.4 times 10^(-6) approx 1.0 times 10^3 space "W/m"^2 $
  となり、(1) の強度に一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　圧力は $I \/ c$ なので、断面積 $1.0 times 10^(-6)$~$"m"^2$ の板が受ける力は
  $ F = I / c times A = P / c = (1.0 times 10^(-3)) / (3.00 times 10^8) approx 3.3 times 10^(-12) "N" $
  です（$P$ は出力）。
  ]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [斜めに当たる光で、面に当たるエネルギーが $cos theta$ 倍に減ることと、運動量の変化が面に垂直な成分だけであることから、圧力の $cos^2 theta$ を導くこと。])[
  #strong[(1)]　面積 $A$ の鏡の部分を、光の進む向きに垂直な面へ映すと、面積は $A cos theta$ です。強度は、進む向きに垂直な面を通るエネルギーの割合なので、1秒あたりに当たるエネルギーは $I A cos theta$ です。

  #strong[(2)]　1秒あたりに当たる光の運動量は、大きさ $I A cos theta \/ c$ で、進む向きです。そのうち、鏡に垂直な成分は $I A cos^2 theta \/ c$ で、反射すると、この成分だけが逆向きになり、鏡に平行な成分は変わりません。鏡が1秒あたりに受けとる運動量は、垂直な向きに $2 I A cos^2 theta \/ c$ なので、圧力は
  $ (2 I cos^2 theta) / c $
  です。$theta = 0$ で、垂直に当たるときの $2 I \/ c$ に戻ります。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [自然光が1枚目で半分になることと、マリュスの法則を2回使うことで、3枚の偏光板を通った強度を求めること。])[
  #strong[(1)]　1枚目を通ると、強度 $I_0 \/ 2$ の $x$ の向きの直線偏光です。2枚目とは角 $theta$ なので、強度は $(I_0 \/ 2) cos^2 theta$ で、向きは2枚目の軸です。3枚目（$y$ の向き）とは角 $90 degree - theta$ なので
  $ I = I_0 / 2 cos^2 theta sin^2 theta = I_0 / 8 sin^2 2 theta $
  です。

  #strong[(2)]　$sin^2 2 theta = 1$ となる $theta = 45 degree$ で最大の $I_0 \/ 8$ です。2枚目を抜くと、$x$ の向きの直線偏光が $y$ の向きの偏光板に当たるので、強度は0です。
]
]
