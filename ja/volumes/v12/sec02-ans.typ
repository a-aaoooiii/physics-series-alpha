#import "/template/physics.typ": *

#ans-chapter([第2節　汎関数と変分])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [汎関数の値を、関数ごとに積分で計算すること。ずらした関数で汎関数を $epsilon$ の式にし、1次の項から変分を読むこと。])[
  #strong[(1)]　$y = x$ では $y' = 1$ なので、$K = integral_0^1 1 dif x = 1$ です。$y = x^2$ では $y' = 2 x$ なので
  $ K = integral_0^1 4 x^2 dif x = 4 / 3 $
  です。同じ2点を結んでも、関数が違うと $K$ の値は違います。

  #strong[(2)]　$y + epsilon eta = x^2 + epsilon x (1 - x)$ を微分すると、$2 x + epsilon (1 - 2 x)$ です。2乗すると
  $ (2 x + epsilon (1 - 2 x))^2 = 4 x^2 + 4 epsilon x (1 - 2 x) + epsilon^2 (1 - 2 x)^2 $
  です。項ごとに積分すると
  $ integral_0^1 4 x^2 dif x = 4 / 3, quad integral_0^1 4 x (1 - 2 x) dif x = 4 (1 / 2 - 2 / 3) = -2 / 3, quad integral_0^1 (1 - 2 x)^2 dif x = 1 / 3 $
  なので
  $ K[y + epsilon eta] = 4 / 3 - 2 / 3 epsilon + 1 / 3 epsilon^2 $
  です。$epsilon$ の1次の項から、変分は $delta K = -(2 \/ 3) epsilon$ で、0ではありません。したがって、$K$ は $y = x^2$ で停留しません。

  $epsilon > 0$ の向きにずらすと $K$ は小さくなります。実際、$epsilon = 1$ では $y + eta = x$ で、$K = 4 \/ 3 - 2 \/ 3 + 1 \/ 3 = 1$ となり、(1) の $y = x$ の値と一致します。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [線分で、どんなずらし方でも1次の変わり方が0になることを、微積分の基本定理で示すこと。2次の項の符号から、最小であることを説明すること。ふつうの関数の停留点と比べること。])[
  #strong[(1)]　$(x + epsilon eta)' = 1 + epsilon eta'$ なので
  $ K[x + epsilon eta] = integral_0^1 (1 + 2 epsilon eta' + epsilon^2 eta'^2) dif x = 1 + 2 epsilon integral_0^1 eta' dif x + epsilon^2 integral_0^1 eta'^2 dif x $
  です。真ん中の項の積分は、微積分の基本定理から $eta(1) - eta(0) = 0$ です。したがって
  $ K[x + epsilon eta] = 1 + epsilon^2 integral_0^1 eta'^2 dif x $
  です。

  #strong[(2)]　(1) の式には $epsilon$ の1次の項がないので、どんな $eta$ でも $delta K = 0$ で、$K$ は $y = x$ で停留します。さらに、$epsilon^2 integral_0^1 eta'^2 dif x$ は0以上なので、$K[x + epsilon eta] >= 1 = K[x]$ です。どうずらしても $K$ は小さくならないので、$y = x$ で $K$ は最小です（等号は、$eta' = 0$ がどこでも成り立ち、両端の条件から $eta = 0$、つまりずらさないときだけです）。

  ふつうの関数 $f(u) = 1 + u^2$ の $u = 0$ と同じ形で、1次の項がないので停留点、2次の項 $u^2$ が0以上なので最小です。

  停留点というだけなら、最大のことも（$f(u) = 1 - u^2$）、どちらでもないことも（$f(u) = u^3$）あります。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [図形の量を、小さな部分の和として汎関数に書くこと。知っている図形で値を確かめること。])[
  #strong[(1)]　長さ $Delta s$ の部分が作る帯の面積は $2 pi y Delta s$ で、ステップ1から $Delta s approx sqrt(1 + y'^2) Delta x$ です。足し合わせて $Delta x -> 0$ とすると
  $ A[y] = 2 pi integral_a^b y sqrt(1 + y'^2) dif x $
  です。

  #strong[(2)]　$y = c x$ では $y' = c$ なので
  $ A = 2 pi sqrt(1 + c^2) integral_0^h c x dif x = 2 pi sqrt(1 + c^2) (c h^2) / 2 = pi c h^2 sqrt(1 + c^2) $
  です。円錐の底面の半径は $r = c h$ で、母線の長さは $s = sqrt(h^2 + c^2 h^2) = h sqrt(1 + c^2)$ です。したがって
  $ pi r s = pi c h dot h sqrt(1 + c^2) = pi c h^2 sqrt(1 + c^2) $
  で、一致します。
]
]
