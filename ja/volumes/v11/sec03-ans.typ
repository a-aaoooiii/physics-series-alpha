#import "/template/physics.typ": *

#ans-chapter([第3節　ダランベールの解])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [式を $x - v t$ や $x + v t$ だけの関数に書き直して、進行波を見分けること。積を和に直すと、2つの進行波の和になることを見ること。])[
  #strong[(1)]　$f(s) = upright(e)^(-s^2)$ とすると $u = f(x - 3 t)$ なので、右へ速さ3で進む進行波です（速さの単位は、$x$ と $t$ の単位による）。

  #strong[(2)]　$2 x + 6 t = 2 (x + 3 t)$ なので、$g(s) = 1 \/ (1 + 4 s^2)$ とすると $u = g(x + 3 t)$ です。左へ速さ3で進む進行波です。

  #strong[(3)]　$sin A cos B = (1 \/ 2)[sin(A + B) + sin(A - B)]$ から
  $ sin x cos 5 t = 1 / 2 sin(x + 5 t) + 1 / 2 sin(x - 5 t) $
  です。左へ進む進行波と右へ進む進行波（どちらも速さ5）の和です。どちらも $v = 5$ の波動方程式を満たします。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [ダランベールの解を、はじめの形だけが与えられた場合に使うこと。])[
  #strong[(1)]　$w_0 = 0$ なので、ステップ4の式の積分の項は0で
  $ u(x, t) = h / 2 (upright(e)^(-(x - v t)^2 \/ b^2) + upright(e)^(-(x + v t)^2 \/ b^2)) $
  です。高さ $h \/ 2$ の2つの山が、左右へ速さ $v$ で進みます。

  #strong[(2)]　$x = 0$ では、2つの項が等しく、$u(0, t) = h upright(e)^(-v^2 t^2 \/ b^2)$ です。これが $h \/ upright(e)$ になるのは、$v^2 t^2 \/ b^2 = 1$、つまり $t = b \/ v$ のときです。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [はじめの速度だけが与えられた場合に、ダランベールの解の積分の項を、区間の重なりとして計算すること。乱れの届く範囲 $|x| <= b + v t$ を、数値で使うこと。])[
  #strong[(1)]　$u_0 = 0$ なので
  $ u(0, t) = 1 / (2 v) integral_(-v t)^(v t) w_0(s) dif s $
  です。$w_0$ は $|s| < b$ でだけ $W$ なので、積分は、区間 $[-v t, v t]$ と $[-b, b]$ が重なる長さに $W$ をかけたものです。

  $v t <= b$ では重なりは $2 v t$ で、$u(0, t) = W t$ です。$v t >= b$ では重なりは $2 b$ で、$u(0, t) = W b \/ v$ です。

  #strong[(2)]　場所 $x$ を止めて $t$ を大きくすると、やがて区間 $[x - v t, x + v t]$ が $[-b, b]$ をすっかり含むので、$u(x, t) = W b \/ v$ になります。長い時間のあと、弦は、まん中のまわりの広い範囲で $W b \/ v$ だけ持ち上がった形になり、その範囲の両端は、速さ $v$ で外へ広がっていきます。$v t > b$ なら、平らに持ち上がった部分は $|x| <= v t - b$、まだ動き始めていない部分は $|x| >= v t + b$ です。その間で弦が動き、たたいて与えた上向きの運動量は左右に分かれて運ばれます。

  #strong[(3)]　はじめに乱れがあった範囲のうち、$x = 10$~m にいちばん近いのは $x = 0.10$~m です。乱れは速さ $v$ より速く伝わらないので、届くまでに少なくとも
  $ (10 - 0.10) / 200 "s" approx 0.050 "s" $
  かかります。時刻 0.0495~s より前には、$x = 10$~m の点は動きません。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [変数を $x - v t$ と $x + v t$ に変える連鎖律と、「ある変数で偏微分して0なら、残りの変数だけの関数」という考え方を、波動方程式とは別の式で使うこと。])[
  ステップ2と同じく $u(x, t) = U(xi, eta)$ とすると、連鎖律から
  $ (partial u) / (partial t) + v (partial u) / (partial x) = (-v (partial U) / (partial xi) + v (partial U) / (partial eta)) + v ((partial U) / (partial xi) + (partial U) / (partial eta)) = 2 v (partial U) / (partial eta) $
  です。これが0なので $partial U \/ partial eta = 0$ です。$xi$ を止めると、$U$ は導関数がどこでも0の $eta$ の関数なので、$eta$ によりません。

  止めておいた $xi$ ごとに値が違ってよいので、$U$ は $xi$ だけの関数 $f(xi)$ で、$u = f(x - v t)$ です。逆に $u = f(x - v t)$ なら、$partial u \/ partial t = -v f'(x - v t)$、$partial u \/ partial x = f'(x - v t)$ なので、式を満たします。ステップ3の1回目の積分と同じ考え方です。
]
]
