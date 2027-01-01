#import "/template/physics.typ": *

#ans-chapter([第7節　アンペールの法則])

#answer("s7.1", [7.1], aim: [線積分で循環を計算し、導線を囲む道では $mu_0 I$、囲まない道では0になることを確かめ、回転が0でも循環が残る理由を説明すること。])[
  #strong[(1)]　$x = a$ の辺（$y$ が $-a$ から $a$ へ）では、$dif bold(r) = (0, dif y, 0)$ なので、$bold(B) dot dif bold(r) = B_y dif y$ で
  $ integral_(-a)^a (mu_0 I) / (2 pi) a / (a^2 + y^2) dif y = (mu_0 I) / (2 pi) [arctan(y / a)]_(-a)^a = (mu_0 I) / (2 pi) (pi / 4 + pi / 4) = (mu_0 I) / 4 $
  です。正方形を $90 degree$ ずつ回すと辺どうしが重なり、磁場も同じように回るので、4つの辺はどれも同じ $mu_0 I \/ 4$ を与えます。

  循環は $mu_0 I$ で、アンペールの法則のとおりです。

  #strong[(2)]　この円は $z$ 軸を囲まないので、円の上では、角 $alpha$ を連続な1つの値に決められます（$alpha$ は $-pi \/ 6$ から $pi \/ 6$ のあいだを動くだけです）。$bold(B) = (mu_0 I \/ (2 pi)) nabla alpha$ なので、循環は
  $ integral.cont bold(B) dot dif bold(r) = (mu_0 I) / (2 pi) integral.cont nabla alpha dot dif bold(r) = (mu_0 I) / (2 pi) ("1周したあとの" alpha - "はじめの" alpha) = 0 $
  です。円を縁とする円板は導線と交わらず、通る電流が0であることと合っています。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　(1) の正方形は $z$ 軸を囲むので、1周すると角 $alpha$ が $2 pi$ だけ増えます。したがって、循環は $(mu_0 I \/ (2 pi)) times 2 pi = mu_0 I$ です。$alpha$ は位置だけで1つに決まる関数ではなく、導線（$z$ 軸）を除いた領域は単連結でないので、$op("rot") bold(B) = bold(0)$ でも循環は0とは限りません（#box[ステップ5]）。$z$ 軸を囲まない (2) の円の上では $alpha$ を1つに決められ、循環は0です。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [与えられた磁場の回転を成分で計算して、アンペールの法則の微分の形と積分の形の両方を確かめること。])[
  #strong[(1)]　$B_x = -mu_0 J y \/ 2$、$B_y = mu_0 J x \/ 2$、$B_z = 0$ なので
  $ (op("rot") bold(B))_x = (partial B_z) / (partial y) - (partial B_y) / (partial z) = 0, quad (op("rot") bold(B))_y = (partial B_x) / (partial z) - (partial B_z) / (partial x) = 0 $
  $ (op("rot") bold(B))_z = (partial B_y) / (partial x) - (partial B_x) / (partial y) = (mu_0 J) / 2 + (mu_0 J) / 2 = mu_0 J $
  で、$op("rot") bold(B) = mu_0 J bold(e)_z = mu_0 bold(J)$ です。

  #strong[(2)]　半径 $s$ の円の上では、$(-y, x, 0) = s bold(e)_phi$ なので、$bold(B) = (mu_0 J s \/ 2) bold(e)_phi$ で、道の向きを向き、大きさは一定です。循環は
  $ (mu_0 J s) / 2 times 2 pi s = mu_0 J pi s^2 $
  です。円を縁とする円板を通る電流は $J pi s^2$ なので、$mu_0 I$ と一致します。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [アンペールの法則の積分の形で、面の選び方によらないことが、定常電流の条件から来ていることを確かめること。])[
  #strong[(1)]　$S_1$ は導線が通り抜けるので、通る電流は $I$ です。$S_2$ は極板のあいだを通り、そこには導線がなく電荷も流れていないので、通る電流は0です。

  #strong[(2)]　アンペールの法則では、同じ円 $C$ の循環が、$S_1$ で数えると $mu_0 I$、$S_2$ で数えると0になり、1つに決まりません。この節では、面の選び方によらないことを、「閉じた面から出ていく電流は0」（定常電流、$op("div") bold(J) = 0$）から示しました（ステップ4）。充電中は、$S_1$ と $S_2$ を合わせた閉じた面の中の極板に電荷がたまっていくので、入る電流 $I$ と出る電流0が等しくなく、$op("div") bold(J) = -partial rho \/ partial t != 0$ です。ステップ2でも $op("div") bold(J) = 0$ を使ったので、導き方そのものが成り立ちません。
]
]
