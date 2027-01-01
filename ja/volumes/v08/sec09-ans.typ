#import "/template/physics.typ": *

#ans-chapter([第9節　複素ベクトルとユニタリ行列])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [左のベクトルの成分の共役をとって、エルミート内積を計算すること。入れかえると共役になることを確かめること。])[
  $overline(1 + ii) = 1 - ii$、$overline(2) = 2$ なので
  $ chevron.l bold(z), bold(w) chevron.r = (1 - ii) dot ii + 2 (1 - ii) = ii - ii^2 + 2 - 2 ii = 3 - ii $
  です。入れかえると、$overline(ii) = -ii$、$overline(1 - ii) = 1 + ii$ なので
  $ chevron.l bold(w), bold(z) chevron.r = (-ii)(1 + ii) + (1 + ii) dot 2 = -ii - ii^2 + 2 + 2 ii = 3 + ii $
  で、$3 - ii$ の共役になっています。大きさの2乗は、成分の絶対値の2乗の和で
  $ |bold(z)|^2 = |1 + ii|^2 + |2|^2 = 2 + 4 = 6, quad |bold(w)|^2 = |ii|^2 + |1 - ii|^2 = 1 + 2 = 3 $
  です。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [転置してから成分の共役をとって、エルミート共役を求めること。エルミート内積の中で、行列を反対側へ移す式を、例で確かめること。])[
  転置すると
  $ A^upright(T) = mat(1, 2 - ii; ii, 3 ii) $
  で、成分の共役をとると
  $ A^dagger = mat(1, 2 + ii; -ii, -3 ii) $
  です。$A bold(w) = (1 + ii, (2 - ii) + 3 ii) = (1 + ii, 2 + 2 ii)$ なので
  $ chevron.l bold(z), A bold(w) chevron.r = overline(1) (1 + ii) + overline(ii) (2 + 2 ii) = 1 + ii - 2 ii - 2 ii^2 = 3 - ii $
  です。一方、$A^dagger bold(z) = (1 + (2 + ii) ii, -ii + (-3 ii) ii) = (2 ii, 3 - ii)$ なので
  $ chevron.l A^dagger bold(z), bold(w) chevron.r = overline(2 ii) dot 1 + overline(3 - ii) dot 1 = -2 ii + 3 + ii = 3 - ii $
  で、一致します。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [エルミート共役との積を計算して、ユニタリ行列であることを確かめること。ユニタリ行列では、強さ（絶対値の2乗の和）が変わらないことを確かめること。])[
  #strong[(1)]　転置して共役をとると
  $ U^dagger = 1 / sqrt(2) mat(1, -ii; -ii, 1) $
  です。積は
  $ U^dagger U = 1 / 2 mat(1 + (-ii) ii, ii + (-ii); -ii + ii, (-ii) ii + 1) = 1 / 2 mat(2, 0; 0, 2) = I $
  で、ユニタリ行列です（$(-ii) ii = -ii^2 = 1$）。

  #strong[(2)]　出てくる複素振幅は
  $ U vec(1, 0) = 1 / sqrt(2) vec(1, ii) $
  です。強さは、絶対値の2乗に比例するので、$|1 \/ sqrt(2)|^2 = 1 \/ 2$ と $|ii \/ sqrt(2)|^2 = 1 \/ 2$ で、比は $1 : 1$ です。和は $1 \/ 2 + 1 \/ 2 = 1$ で、入る前の $|1|^2 + |0|^2 = 1$ と変わりません。

  #strong[(3)]　2回通すと
  $ U U = 1 / 2 mat(1 + ii^2, ii + ii; ii + ii, ii^2 + 1) = mat(0, ii; ii, 0), quad U U vec(1, 0) = vec(0, ii) $
  です。光はすべて2つ目の道から出てきます。1回目で半分ずつに分かれた光が、2回目で重なるとき、1つ目の道では打ち消し合い、2つ目の道では強め合うからです。
]
]

#block(breakable:false)[
#answer("s9.4", [9.4], aim: [複素表示から実部をとって、2つの向きの振動を求めること。複素振幅の位相のずれから、回る向きを読むこと。大きさにエルミート内積を使う理由を確かめること。])[
  $upright(e)^(-ii omega t) = cos omega t - ii sin omega t$ なので
  $ x(t) = op("Re") [cos omega t - ii sin omega t] = cos omega t $
  $ y(t) = op("Re") [-ii (cos omega t - ii sin omega t)] = op("Re") [-ii cos omega t - sin omega t] = -sin omega t $
  です（単位は m）。$x^2 + y^2 = cos^2 omega t + sin^2 omega t = 1$ なので、質点は半径 1 m の円の上にあります。$t = 0$ で $(1, 0)$ にあり、少したつと $y < 0$ になるので、$x$ 軸の正の側から下へ、つまり時計回りに回ります。

  また、$A_x A_x + A_y A_y = 1 + (-ii)^2 = 0$ は、質点が動いているのに0になるので、大きさには使えません。$chevron.l bold(z), bold(z) chevron.r = 1 + 1 = 2$ は、いつも0以上で、0になるのは零ベクトルだけなので使えます。
]
]
