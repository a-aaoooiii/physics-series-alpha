#import "/template/physics.typ": *

#ans-chapter([第3節　ファラデーの法則の微分形])

#answer("s3.1", [3.1], aim: [誘導電場の例で、微分形、積分の形の法則、$bold(E) = -partial bold(A) \/ partial t$、動く輪の起電力を確かめること。回転と発散だけでは誘導電場が1つに決まらないことに気づくこと。])[
  #strong[(1)]　$k = (1 \/ 2) upright(d) B \/ upright(d) t$ とおくと、$bold(E) = (k y, -k x, 0)$ です。$k$ は場所によらないので、回転の成分と、第19巻第9節の一様な磁場の $bold(A) = (B \/ 2)(-y, x, 0)$ の時間微分は
  $ (partial E_z) / (partial y) - (partial E_y) / (partial z) = 0, quad (partial E_x) / (partial z) - (partial E_z) / (partial x) = 0, quad (partial E_y) / (partial x) - (partial E_x) / (partial y) = -k - k = -(dif B) / (dif t), \
  -(partial bold(A)) / (partial t) = (k y, -k x, 0) = bold(E) $
  で、$op("rot") bold(E) = (0, 0, -upright(d) B \/ upright(d) t) = -partial bold(B) \/ partial t$ です。発散は $partial (k y) \/ partial x + partial (-k x) \/ partial y = 0$ です。

  #strong[(2)]　円を反時計回りにたどり、角 $alpha$ を使って次のように表します。
  $ bold(r) = (r cos alpha, r sin alpha, 0), quad dif bold(r) = (-r sin alpha, r cos alpha, 0) dif alpha, \
  bold(E) dot dif bold(r) = k (r sin alpha times (-r sin alpha) + (-r cos alpha) times r cos alpha) dif alpha = -k r^2 dif alpha $
  なので、循環は $-2 pi k r^2 = -pi r^2 thin upright(d) B \/ upright(d) t$ です。反時計回りにたどると $hat(bold(n)) = bold(e)_z$ で、円を通る磁束は $Phi = pi r^2 B$ なので、ファラデーの法則の右辺は $-upright(d) Phi \/ upright(d) t = -pi r^2 thin upright(d) B \/ upright(d) t$ で、一致します。

  #strong[(3)]　定数ベクトルの回転と発散は0なので、$bold(E) + bold(c)$ もどちらの式も満たします。どこまでも一様に変わる磁場は理想化で、実際の磁場はどこかで終わります。誘導電場を1つに決めるには、変わる磁場がどの範囲にあるか（遠くでは電場が0に近づくこと）がわかればよいです。たとえば、軸が $z$ 軸の長いソレノイドの中なら、対称性から (1) の $bold(E)$ になり、軸が点 $(x_0, y_0)$ を通るソレノイドの中なら、(1) の $x$、$y$ を $x - x_0$、$y - y_0$ に置きかえたもの（(1) に定数ベクトルを足したもの）になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　輪の上の点の速度は $(upright(d) r \/ upright(d) t) bold(e)_s$ で、$bold(v) times bold(B) = -(upright(d) r \/ upright(d) t) B bold(e)_phi$ です（$bold(e)_s times bold(e)_z = -bold(e)_phi$）。1周の線積分 $-2 pi r B thin upright(d) r \/ upright(d) t$ と (2) の循環を足すと、起電力は $-upright(d) (pi r^2 B) \/ upright(d) t = -upright(d) Phi \/ upright(d) t$ です。
  ]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [ソレノイドのまわりの誘導電場の式に数値を入れ、外の点の循環がソレノイドの中の磁束の変わる割合に等しいことを確かめること。])[
  #strong[(1)]　$omega = 2 pi times 60 approx 377$~rad/s です。$upright(d) I \/ upright(d) t$ の大きさの最大値は $omega I_0$ なので、$s = a$ の誘導電場の大きさの最大値は
  $ (mu_0 n a omega I_0) / 2 approx (1.26 times 10^(-6) times 2.0 times 10^3 times 0.030 times 377 times 2.0) / 2 approx 2.8 times 10^(-2) "V/m" $
  です。

  #strong[(2)]　$s = 6.0$~cm $= 2 a$ は外の点なので、大きさは $mu_0 n a^2 omega I_0 \/ (2 s)$ で、$s = a$ の値の $a \/ s = 1 \/ 2$ 倍の約 $1.4 times 10^(-2)$~V/m です。円の循環の大きさは
  $ 2 pi s times (mu_0 n a^2 omega I_0) / (2 s) = mu_0 n pi a^2 omega I_0 approx 5.4 times 10^(-3) "V" $
  で、$s$ によりません。ソレノイドの中の磁束 $mu_0 n I pi a^2$ の変わる割合の最大値も $mu_0 n pi a^2 omega I_0$ で、等しくなります。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [円の上の誘導電場を、積分の形の法則から求めること。電子の運動方程式と円運動の条件を合わせて、電子を同じ半径の円で加速し続ける条件を導くこと。])[
  #strong[(1)]　円を反時計回りにたどると $hat(bold(n)) = bold(e)_z$ です。対称性から $E_phi$ は円の上で一定なので、ファラデーの法則から
  $ 2 pi r_0 E_phi = -(dif Phi) / (dif t), quad E_phi = -1 / (2 pi r_0) (dif Phi) / (dif t) $
  です。磁場が増えているので $upright(d) Phi \/ upright(d) t > 0$ で、$E_phi < 0$ です。電子が受ける力は
  $ -e E_phi bold(e)_phi = e / (2 pi r_0) (dif Phi) / (dif t) bold(e)_phi $
  で、電子が回る向き（反時計回り）を向くので、電子は円の向きに加速されます。

  #strong[(2)]　円の向きの運動方程式は
  $ m (dif v) / (dif t) = e / (2 pi r_0) (dif Phi) / (dif t) $
  です。いっぽう、$m v = e r_0 B_z (r_0, t)$ を時間で微分すると $m thin upright(d) v \/ upright(d) t = e r_0 thin partial B_z (r_0, t) \/ partial t$ です。2つの式から
  $ (partial) / (partial t) (B_z (r_0, t) - Phi / (2 pi r_0^2)) = 0 $
  で、はじめ磁場は0なので、かっこの中はいつも0です。したがって
  $ B_z (r_0, t) = Phi / (2 pi r_0^2) = 1 / 2 times Phi / (pi r_0^2) $
  です。円の上の磁場は、円の内側の磁場の平均のちょうど半分でなければなりません。
]
]
