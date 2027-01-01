#import "/template/physics.typ": *

#ans-chapter([第1節　物理の偏微分方程式])

#answer("s1.1", [1.1], aim: [2階の項の係数を読み取って $B^2 - A C$ の符号から型を決めること。双曲型では、形を運ぶ2つの向きを、比 $alpha \/ beta$ の2次方程式から求めること。])[
  順に双曲型、放物型、楕円型です。2階の項を $A u_(x x)+2B u_(x y)+C u_(y y)$ と書き、$u_(x y)$ の係数の半分を $B$ とします。

  #strong[(1)]　双曲型です。$B^2-A C=4-3=1>0$ です。

  #strong[(2)]　放物型です。$B^2-A C=1-1=0$ です。1階の項 $u_x$ は判別式に入りません。

  #strong[(3)]　楕円型です。$B^2-A C=1-2=-1<0$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$u = F(alpha x + beta y)$ を入れると、本文のステップ1と同じ計算で $(alpha^2 + 4 alpha beta + 3 beta^2) F'' = 0$ です。$beta=0$ なら $alpha=0$ となり、向きが定まりません。$beta != 0$ として $beta^2$ で割ると
  $ (alpha / beta)^2 + 4 alpha / beta + 3 = (alpha / beta + 1)(alpha / beta + 3) = 0 $
  なので、$alpha \/ beta = -1$ か $-3$ です。$beta = -1$ と選ぶと、向きは $(alpha, beta) = (1, -1)$ と $(3, -1)$ で、関数は $F(x - y)$ と $G(3 x - y)$ の形です。

  確かめます。$u = F(x - y)$ では $u_(x x) = F''$、$u_(x y) = -F''$、$u_(y y) = F''$ なので、$F'' (1 - 4 + 3) = 0$ です。$u = G(3 x - y)$ では $u_(x x) = 9 G''$、$u_(x y) = -3 G''$、$u_(y y) = G''$ なので、$G'' (9 - 12 + 3) = 0$ です。

  方程式は線形なので、和 $F(x - y) + G(3 x - y)$ も解です。
  ]
]

#pagebreak(weak:true)
#answer("s1.2", [1.2], aim: [端の物理の状況を、値を決める条件（ディリクレ条件）と傾きを決める条件（ノイマン条件）に書き分けること。熱の流れの向きと、フーリエの法則の符号を確かめること。初めに与える条件が、時刻について何階かで決まることを確かめること。])[
  #strong[(1)]　ディリクレ条件です。左端の温度を指定するので、$u(0,t)=0$ です。

  #strong[(2)]　ノイマン条件です。断熱すると、右端を通る熱の流れが0です。フーリエの法則 $j_x = -kappa partial u \/ partial x$ から
  $ (partial u)/(partial x)(L, t) = 0 $
  です。右端の外向きの法線は $bold(e)_x$ なので、これは $partial u \/ partial n = 0$ です。

  #strong[(3)]　熱は右端から棒の中へ、つまり $-x$ の向きに流れ込むので、右端で $j_x = -J_0$ です。フーリエの法則から $-kappa (partial u \/ partial x)(L, t) = -J_0$ なので、$(partial u \/ partial x)(L, t) = J_0 \/ kappa$ です（ノイマン条件）。熱は高い温度から低い温度へ流れるので、熱が入る右端に近いほど温度が高く、$partial u \/ partial x > 0$ になるのは筋が通っています。

  #strong[(4)]　時刻によらないので $partial u \/ partial t = 0$ で、拡散方程式から $partial^2 u \/ partial x^2 = 0$ です。2回積分して $u = a + b x$（$a$、$b$ は定数）です。$u(0) = 0$ から $a = 0$、(3) の条件から $b = J_0 \/ kappa$ なので
  $ u(x) = J_0 / kappa x $
  です。熱の流れは $j_x = -kappa b = -J_0$ で、棒のどこでも同じです。右端から入った熱が、そのまま左へ流れ、左端から氷水へ出ていきます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(5)]　初めの温度 $u(x, 0)$ だけです。時刻について1階なので、初めの $partial u \/ partial t$ は方程式で決まります。弦の波動方程式は2階なので、初めの形と速度の両方を与えます。
  ]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [ガウスの定理から、ノイマン条件の与え方に付く条件を導き、熱の出入りのつり合いとして読むこと。ノイマン条件だけでは、解が定数の分だけ決まらないことを確かめること。])[
  #strong[(1)]　ベクトル場 $bold(A) = nabla u$ にガウスの定理を使います。$op("div") bold(A) = nabla^2 u = 0$ なので
  $ integral.surf_S nabla u dot hat(bold(n)) dif S = integral_V nabla^2 u dif V = 0 $
  です。左辺の $nabla u dot hat(bold(n))$ は $partial u \/ partial n = g$ なので、$integral.surf_S g dif S = 0$ でなければなりません。

  #strong[(2)]　面 $S$ を通って外へ出ていく熱の流れは、フーリエの法則から
  $ integral.surf_S bold(j) dot hat(bold(n)) dif S = -kappa integral.surf_S (partial u)/(partial n) dif S = -kappa integral.surf_S g dif S $
  です。条件は、表面から入る熱と出ていく熱がちょうどつり合うことを意味します。つり合わなければ、中の熱がふえ続ける（または減り続ける）ので、温度は時刻によらない値になれません。

  #strong[(3)]　$c$ は定数なので、$nabla^2 (u + c) = nabla^2 u = 0$、$partial (u + c) \/ partial n = partial u \/ partial n = g$ です。$u + c$ も方程式と境界の条件を満たします。ノイマン条件だけでは、解は定数の差を除いてしか決まりません。第17巻第9節の一意性の定理と同じです。
]
]
