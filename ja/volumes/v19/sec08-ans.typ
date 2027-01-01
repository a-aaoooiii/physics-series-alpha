#import "/template/physics.typ": *

#ans-chapter([第8節　アンペールの法則の使い方])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [一様でない電流密度でも、対称性から磁場の形を決め、囲まれた電流を積分で求めて、アンペールの法則を使うこと。])[
  #strong[(1)]　半径 $s$ と $s + dif s$ のあいだの細い輪（面積 $2 pi s dif s$）を流れる電流は $J_0 (s \/ a) 2 pi s dif s$ なので
  $ I = integral_0^a J_0 s / a 2 pi s dif s = (2 pi J_0) / a times a^3 / 3 = (2 pi J_0 a^2) / 3 $
  です。

  #strong[(2)]　分布は $z$ のずらしと $z$ 軸のまわりの回転で変わらないので、磁場の円筒座標の成分は $s$ だけで決まります（ステップ1）。また、点を通り $z$ 軸を含む平面について鏡に映しても変わらないので、その点の磁場は平面に垂直、つまり $bold(e)_phi$ の向きです（ステップ2）。したがって、ステップ3と同じく $bold(B) = B_phi (s) bold(e)_phi$ です。

  #strong[(3)]　半径 $s$ の円で、$s <= a$ なら囲む電流は (1) の積分の上限を $s$ にして $2 pi J_0 s^3 \/ (3 a)$ なので
  $ 2 pi s B_phi = mu_0 (2 pi J_0 s^3) / (3 a), quad B_phi = (mu_0 J_0 s^2) / (3 a) $
  です。$s >= a$ では囲む電流は $I$ なので
  $ B_phi = (mu_0 I) / (2 pi s) = (mu_0 J_0 a^2) / (3 s) $
  です。$s = a$ では、どちらも $mu_0 J_0 a \/ 3$ で、つながっています。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [面電流の磁場の向きを $(mu_0 \/ 2) bold(K) times hat(bold(n))$ で決め、2枚の磁場を重ね合わせること。])[
  #strong[(1)]　それぞれの面の磁場は、$(mu_0 \/ 2) bold(K) times hat(bold(n))$ から次のとおりです。
  - 下の面（$K bold(e)_x$）：上側で $(mu_0 K \/ 2) bold(e)_x times bold(e)_z = -(mu_0 K \/ 2) bold(e)_y$、下側で $+(mu_0 K \/ 2) bold(e)_y$
  - 上の面（$-K bold(e)_x$）：上側で $+(mu_0 K \/ 2) bold(e)_y$、下側で $-(mu_0 K \/ 2) bold(e)_y$

  重ね合わせると
  - 2枚のあいだ（下の面の上側、上の面の下側）：$-(mu_0 K \/ 2) bold(e)_y - (mu_0 K \/ 2) bold(e)_y = -mu_0 K bold(e)_y$
  - 上の面より上：$-(mu_0 K \/ 2) bold(e)_y + (mu_0 K \/ 2) bold(e)_y = bold(0)$
  - 下の面より下：$(mu_0 K \/ 2) bold(e)_y - (mu_0 K \/ 2) bold(e)_y = bold(0)$

  磁場は2枚のあいだにだけあり、大きさ $mu_0 K$ です（ソレノイドを平たくつぶした形です）。

  #strong[(2)]　上の面も $K bold(e)_x$ なので、その磁場は上側で $-(mu_0 K \/ 2) bold(e)_y$、下側で $+(mu_0 K \/ 2) bold(e)_y$ です。2枚のあいだでは $-(mu_0 K \/ 2) bold(e)_y + (mu_0 K \/ 2) bold(e)_y = bold(0)$、上の面より上では $-mu_0 K bold(e)_y$、下の面より下では $+mu_0 K bold(e)_y$ です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [トロイダルコイルの磁場の式に数値を入れ、芯の中で磁場が一様でないことを確かめること。])[
  #strong[(1)]　$B = mu_0 N I \/ (2 pi s) = 2.0 times 10^(-7) times 500 times 2.0 \/ s = 2.0 times 10^(-4) \/ s$（T、$s$ は m）なので
  $ s = 0.10 "m" : B = 2.0 times 10^(-3) "T", quad s = 0.12 "m" : B approx 1.7 times 10^(-3) "T" $
  です。内側のふちのほうが2割ほど強く、芯の中で一様ではありません。

  #strong[(2)]　芯の外なので、0 です。
]
]
