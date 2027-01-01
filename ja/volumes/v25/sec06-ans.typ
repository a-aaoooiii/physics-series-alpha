#import "/template/physics.typ": *

#ans-chapter([第6節　複素積分])

#answer("s6.1", [6.1], aim: [パラメータ表示で複素積分を計算すること。原始関数がある $z^2$ では経路を変えても答えが同じになり、原始関数がない $overline(z)$ では経路によって答えが変わること。])[
  #strong[(1)]　$z = upright(i) t$ なら $z^2 = -t^2$、$z' = upright(i)$ なので
  $ integral_0^2 (-t^2) upright(i) dif t = -upright(i) [t^3/3]_0^2 = -(8 upright(i))/3 $
  です。

  #strong[(2)]　前半は $z = t$（$0 <= t <= 2$）、$z' = 1$ なので、$integral_0^2 t^2 dif t = 8 \/ 3$ です。後半は $z = 2 upright(e)^(upright(i) theta)$（$0 <= theta <= pi \/ 2$）、$z' = 2 upright(i) upright(e)^(upright(i) theta)$ なので
  $ integral_0^(pi \/ 2) 4 upright(e)^(2 upright(i) theta) dot 2 upright(i) upright(e)^(upright(i) theta) dif theta = 8 upright(i) [(upright(e)^(3 upright(i) theta))/(3 upright(i))]_0^(pi \/ 2) = 8/3 (upright(e)^(3 pi upright(i) \/ 2) - 1) = 8/3 (-upright(i) - 1) $
  です（$upright(e)^(3 pi upright(i) \/ 2) = cos(3 pi \/ 2) + upright(i) sin(3 pi \/ 2) = -upright(i)$）。合わせると
  $ 8/3 + 8/3 (-upright(i) - 1) = -(8 upright(i))/3 $
  で、(1) と同じです。

  #strong[(3)]　$(z^3 \/ 3)' = z^2$ なので、終点と始点の値の差は
  $ ((2 upright(i))^3)/3 - 0 = -(8 upright(i))/3 $
  です（$(2 upright(i))^3 = 8 upright(i)^3 = -8 upright(i)$）。3つの答えが一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　(1) の経路では、$z = upright(i) t$ なので $overline(z) = -upright(i) t$、$z' = upright(i)$ で、$overline(z) z' = (-upright(i) t) dot upright(i) = t$ です。積分は $integral_0^2 t dif t = 2$ です。(2) の経路では、前半は $overline(z) = t$、$z' = 1$ で、同じく $integral_0^2 t dif t = 2$ です。後半は $z = 2 upright(e)^(upright(i) theta)$ なので $overline(z) = 2 upright(e)^(-upright(i) theta)$ で
  $ overline(z) z' = 2 upright(e)^(-upright(i) theta) dot 2 upright(i) upright(e)^(upright(i) theta) = 4 upright(i) $
  です。積分は $integral_0^(pi \/ 2) 4 upright(i) dif theta = 2 pi upright(i)$ で、合わせて $2 + 2 pi upright(i)$ です。(1) の値2と違います。もし $overline(z)$ に平面全体で原始関数 $F$ があれば、2本の経路の積分は、どちらも $F(2 upright(i)) - F(0)$ で等しくなるはずです（定理「原始関数と積分」）。値が違うので、平面全体で原始関数はありません。
  ]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [円に沿った $z^n$ の積分の結果を使うこと。中心のずれた円と、逆向きの1周の扱い。積分の符号を、偏角の変化で読むこと。])[
  #strong[(1)]　積分は項ごとに分けられ、定数3は積分の外に出せます（本文の定義のあと）。$1 \/ z$ は $n = -1$ なので $2 pi upright(i)$、$3 z$ は $n = 1$、$1 \/ z^2$ は $n = -2$ なので、どちらも0です。答えは $2 pi upright(i)$ です。

  #strong[(2)]　中心を $z_0 = 1$ にずらした円で、$(z - 1)^(-1)$ の積分です。反時計回りなら $2 pi upright(i)$ ですが、時計回りなので符号が変わって $-2 pi upright(i)$ です。偏角で見ると、時計回りでは $z - 1 = 2 upright(e)^(-upright(i) theta)$（$0 <= theta <= 2 pi$）とでき、$dif z = -2 upright(i) upright(e)^(-upright(i) theta) dif theta$ なので、$dif z \/ (z - 1) = -upright(i) dif theta$ です。$z - 1$ の偏角は $-theta$ で、1周で $2 pi$ 減ります。積分は「偏角の変化量 $times$ $upright(i)$」なので、$upright(i) times (-2 pi) = -2 pi upright(i)$ です。半径が2であることは、答えに影響しません。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [上半分の平面で $upright(e)^(upright(i) z)$ が大きくならないこと。三角不等式で分母を下から押さえ、$M L$ の見積もりと組み合わせて、大きな半円の上の積分が0に近づくことを示すこと（第11節で使います）。])[
  #strong[(1)]　$upright(i) z = upright(i) x - y$ なので、$upright(e)^(upright(i) z) = upright(e)^(-y) upright(e)^(upright(i) x)$ です。$|upright(e)^(upright(i) x)| = 1$ なので $|upright(e)^(upright(i) z)| = upright(e)^(-y)$ で、$y >= 0$ なら $upright(e)^(-y) <= 1$ です。

  #strong[(2)]　弧の上では $y >= 0$ なので、(1) から分子の絶対値は1以下です。分母は、弧の上で $|z| = R$ なので $|z^2| = R^2$ です。$z^2$ を $(z^2 + 4)$ と $(-4)$ の和と見て三角不等式を使うと、$|z^2| <= |z^2 + 4| + 4$ です。4を左辺へ移すと $|z^2 + 4| >= R^2 - 4$ です（$R > 2$ なので、右辺は正です）。だから弧の上のすべての点で
  $ lr(|(upright(e)^(upright(i) z))/(z^2 + 4)|) <= 1/(R^2 - 4) $
  です。この $1 \/ (R^2 - 4)$ は弧の上での最大値とは限りませんが、すべての点で $|f| <= M$ となる数なので、$M$ に使えます（定理「積分の大きさの見積もり」）。弧の長さ $pi R$ をかけると、見積もり
  $ lr(|integral_(C_R) (upright(e)^(upright(i) z))/(z^2 + 4) dif z|) <= (pi R)/(R^2 - 4) $
  が出ます。$R -> infinity$ で右辺は $pi \/ R$ のように0に近づくので、積分も0に近づきます。
]
]
