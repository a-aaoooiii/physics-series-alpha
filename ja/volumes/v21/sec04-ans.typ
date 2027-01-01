#import "/template/physics.typ": *

#ans-chapter([第4節　ポインティングの定理])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [導線の表面の電場と磁場を求め、ポインティングベクトルが側面から導線へ向かうこと、流れ込む仕事率が $I^2 R$ に等しいことを数値で確かめること。])[
  #strong[(1)]　両端の電位差は $V = I R = 2.8$~V なので、電場の導線にそった成分は（ステップ3）
  $ E = V / ell = 2.8 / 1.0 = 2.8 "V/m" $
  です。表面のすぐ外の磁場は、導線を囲む向きに
  $ B = (mu_0 I) / (2 pi a) = (2.0 times 10^(-7) times 2.0) / (5.0 times 10^(-4)) = 8.0 times 10^(-4) "T" $
  です。

  #strong[(2)]　ポインティングベクトルの表面に垂直な成分は、導線の軸へ向かう向きで、大きさは
  $ S = (E B) / mu_0 = (2.8 times 8.0 times 10^(-4)) / (1.257 times 10^(-6)) approx 1.8 times 10^3 space "W/m"^2 $
  です。側面の面積は $2 pi a ell = 2 pi times 5.0 times 10^(-4) times 1.0 approx 3.14 times 10^(-3)$~m² なので、流れ込む仕事率は約 5.6 W です。$I^2 R = 2.0^2 times 1.4 = 5.6$~W と等しくなります。
]
]

#pagebreak(weak:true)
#answer("s4.2", [4.2], aim: [ソレノイドの電流を増やすとき、エネルギーが巻き線の側から中へ流れ込むことを、ポインティングベクトルで示し、流れ込む割合が磁場のエネルギーの増える割合に等しいことを確かめること。定理を導く書きかえも自分でたどること。])[
  #strong[(1)]　軸からの距離の向きの単位ベクトルを $bold(e)_s$、軸を囲む向きを $bold(e)_phi$、軸の向きを $bold(e)_z$ とすると、$bold(e)_phi times bold(e)_z = bold(e)_s$ なので
  $ bold(S) = 1 / mu_0 E_phi bold(e)_phi times B bold(e)_z = (E_phi B) / mu_0 bold(e)_s = -a / (2 mu_0) B (upright(d) B) / (upright(d) t) bold(e)_s $
  です（$s = a$）。電流を増やしているので $upright(d) B \/ upright(d) t > 0$ で、$bold(S)$ は軸へ向かう向き、大きさは $(a \/ (2 mu_0)) B thin upright(d) B \/ upright(d) t$ です。

  #strong[(2)]　長さ $ell$ の部分の側面の面積は $2 pi a ell$ なので、流れ込む割合は
  $ a / (2 mu_0) B (upright(d) B) / (upright(d) t) times 2 pi a ell = (pi a^2 ell) / mu_0 B (upright(d) B) / (upright(d) t) = (upright(d)) / (upright(d) t) (B^2 / (2 mu_0) pi a^2 ell) $
  で、中の磁場のエネルギーの増える割合に等しくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　中では $bold(J) = bold(0)$、$partial bold(E) \/ partial t = bold(0)$ で、$bold(B)$ は一様なので $op("rot") bold(B) = bold(0)$ です。ステップ2の式から $bold(E) dot op("rot") bold(B) = 0$ で、公式とファラデーの法則を使うと
  $ 0 = bold(B) dot op("rot") bold(E) - op("div") (bold(E) times bold(B)) = -bold(B) dot (partial bold(B)) / (partial t) - mu_0 op("div") bold(S) $
  です。ここで、電場のエネルギー密度は時間によらないので、いちばん右の辺の第1項は $-mu_0 partial u \/ partial t$ に等しくなります。両辺を $-mu_0$ で割ると
  $ (partial u) / (partial t) + op("div") bold(S) = 0 $
  です。
  ]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [同軸ケーブルの電荷とポインティングベクトルを数値で求め、エネルギーの流れが内側の導体の近くほど強いことを確かめること。])[
  #strong[(1)]　$V = (lambda \/ (2 pi epsilon_0)) ln (b \/ a)$ と $ln 3.5 approx 1.25$ から
  $ lambda = (2 pi epsilon_0 V) / (ln (b \/ a)) = (2 pi times 8.85 times 10^(-12) times 1.0 times 10^2) / (ln 3.5) approx 4.4 times 10^(-9) "C/m" $
  です。

  #strong[(2)]　$lambda = 2 pi epsilon_0 V \/ ln (b \/ a)$ を代入すると、$S = V I \/ (2 pi s^2 ln (b \/ a))$ です。$s = 2.0 times 10^(-3)$~m では
  $ S = (1.0 times 10^2 times 2.0) / (2 pi times (2.0 times 10^(-3))^2 times ln 3.5) approx 6.4 times 10^6 space "W/m"^2 $
  です。

  #strong[(3)]　$S$ は $1 \/ s^2$ に比例するので、内側の導体の表面 $s = a$ で最も大きく
  $ S(a) = (1.0 times 10^2 times 2.0) / (2 pi times (1.0 times 10^(-3))^2 times ln 3.5) approx 2.5 times 10^7 space "W/m"^2 $
  です。導体のあいだの面積は $pi (b^2 - a^2) approx 3.53 times 10^(-5)$~m² なので、平均は
  $ (2.0 times 10^2) / (3.53 times 10^(-5)) approx 5.7 times 10^6 space "W/m"^2 $
  で、表面の値はその約 4.5 倍です。
]
]
