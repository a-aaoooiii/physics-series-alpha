#import "/template/physics.typ": *

#ans-chapter([第7節　ゲージ変換])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [同じ一様な磁場を表す2つのベクトルポテンシャルを結ぶゲージ関数を見つけ、それがクーロンゲージの条件を保つ理由を、$nabla^2 chi = 0$ と結びつけること。])[
  #strong[(1)]　$op("rot") bold(A)_3$ の $x$、$y$ 成分は、$A_z = 0$ で $A_x$ が $z$ によらないので0です。$z$ 成分は
  $ (partial A_y) / (partial x) - (partial A_x) / (partial y) = 0 - (-B) = B $
  で、たしかに $bold(B) = (0, 0, B)$ です。

  #strong[(2)]　差は
  $ bold(A)_2 - bold(A)_3 = (B y, B x, 0) = nabla (B x y) $
  なので、$chi = B x y$ です（定数を足してもかまいません）。

  #strong[(3)]　$B x y$ は、$x$ で2回微分しても $y$ で2回微分しても0で、$z$ にはよらないので、$nabla^2 chi = 0$ です。ゲージ変換で発散は $op("div") bold(A)_2 = op("div") bold(A)_3 + nabla^2 chi$ と変わるので、$nabla^2 chi = 0$ なら発散は変わりません。$op("div") bold(A)_3 = 0$ なので、$op("div") bold(A)_2 = 0$ で、クーロンゲージの条件が保たれます。
]
]

#pagebreak(weak:true)
#answer("s7.2", [7.2], aim: [ローレンツゲージを満たさないポテンシャルを、与えられたゲージ関数で変換して条件を満たす形にし、電場と磁場が変わらないことと、ローレンツゲージのポテンシャルの方程式が成り立つことを確かめること。])[
  #strong[(1)]　$phi = 0$ なので
  $ bold(E) = -(partial bold(A)) / (partial t) = (-k x, 0, 0) $
  です。$bold(A)$ は $x$ 成分だけで、それは $x$ と $t$ だけによるので、$op("rot") bold(A) = bold(0)$、つまり $bold(B) = bold(0)$ です。ガウスの法則から $rho = epsilon_0 op("div") bold(E) = -epsilon_0 k$ で、一様な負の電荷密度です。

  #strong[(2)]　$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t = partial (k x t) \/ partial x + 0 = k t$ で、$t != 0$ では0になりません。

  #strong[(3)]　$nabla chi = (-k t x, 0, 0)$、$partial chi \/ partial t = -k x^2 \/ 2$ なので
  $ bold(A)' = bold(A) + nabla chi = bold(0), quad phi' = phi - (partial chi) / (partial t) = (k x^2) / 2 $
  です。$op("div") bold(A)' + mu_0 epsilon_0 partial phi' \/ partial t = 0 + 0 = 0$ で、ローレンツゲージの条件を満たします。電場は $-nabla phi' = (-k x, 0, 0)$、磁場は $op("rot") bold(A)' = bold(0)$ で、(1) と同じです。

  新しいポテンシャルは、一様な電荷密度 $-epsilon_0 k$ の静電ポテンシャルで、$nabla^2 phi' = k = -rho \/ epsilon_0$ を満たしています。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$phi'$ は時間によらないので、定理の1つめの式の左辺は $nabla^2 phi'$ で、(3) で見たとおり $-rho \/ epsilon_0$ に等しくなります。電場は時間によらず磁場は0なので、アンペール-マクスウェルの法則から $bold(J) = bold(0)$ で、$bold(A)' = bold(0)$ とともに2つめの式は $0 = 0$ です。
  ]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [同じ磁場を表すベクトルポテンシャルを取りかえるときは、電場を変えないように $phi$ も変えなければならないことを、具体的な場で確かめること。])[
  #strong[(1)]　$phi = 0$ なので
  $ bold(E)_2 = -(partial bold(A)_2) / (partial t) = (0,-k x,0) $
  です。ここで $B(t)=B_0+k t$ より $upright(d) B \/ upright(d) t=k$ としました。
  一方、$bold(A)_1$ なら
  $ bold(E)_1 = -k/2 (-y,x,0) = (k y/2,-k x/2,0) $
  で、2つの電場は一般に一致しません。差は $bold(E)_2 - bold(E)_1 = -k(y \/ 2,x \/ 2,0) = -nabla (k x y \/ 2)$ です。

  #strong[(2)]　$bold(A)_2 = bold(A)_1 + nabla chi$ で、$chi = B(t) x y \/ 2$ です。電場を変えないゲージ変換では、$phi$ も $phi - partial chi \/ partial t$ に変えなければなりませんが、(1) では $phi = 0$ のままにしたので、電場が $-nabla (partial chi \/ partial t)$ だけ変わりました。$bold(E)_1$ を表すには
  $ phi_2 = 0 - (partial chi) / (partial t) = -(k x y) / 2 $
  とします。これに時刻だけの関数を加えても、空間での勾配は変わりません。ここでは $B(t)$ の変わる割合が一定なので、$bold(E)_2$ も時間によらず、アンペール-マクスウェルの法則の両辺は0です。また、(1) の $bold(E)_2$ の回転は $-partial bold(B) \/ partial t$、発散は0で、マクスウェル方程式を満たす電場です。違いの $-nabla (k x y \/ 2)$ は、離れた場所の電荷がつくる電場にあたり、どちらが実際の場かは、まわりの条件（たとえばソレノイドの軸のまわりの対称性）で決まります。
]
]
