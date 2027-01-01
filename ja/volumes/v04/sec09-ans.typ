#import "/template/physics.typ": *

#ans-chapter([第9節　線積分と仕事])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [線分と円をパラメータ表示し、成分ごとに微分して接線の向きのベクトルを求めること。])[
  #strong[(1)]　$bold(A) = (1, 0, 2)$、$bold(B) = (3, 4, 0)$ とすると、$bold(B) - bold(A) = (2, 4, -2)$ なので
  $ bold(r)(t) = (1 + 2 t, 4 t, 2 - 2 t) quad (0 <= t <= 1) $
  です。成分ごとに微分すると $dif bold(r) \/ upright(d) t = (2, 4, -2)$ で、$t$ によらず $bold(B) - bold(A)$ に等しくなります。

  #strong[(2)]　$bold(r)(t) = (3 cos t, 3 sin t, 0)$（$0 <= t <= 2 pi$）です。$dif bold(r) \/ upright(d) t = (-3 sin t, 3 cos t, 0)$ で、位置ベクトルとの内積は $-9 cos t sin t + 9 sin t cos t = 0$ なので、直交しています。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [パラメータ表示を使って線積分を計算すること。2つの道で同じ値になる力があることに気づくこと。同じ道をパラメータを取りかえて表しても、値が変わらないことを確かめること。])[
  #strong[(1)]　$bold(F)(bold(r)(t)) = (2 t^2, t^2, 0)$、$dif bold(r) \/ upright(d) t = (1, 1, 0)$ なので
  $ W = integral_0^1 (2 t^2 + t^2) dif t = integral_0^1 3 t^2 dif t = 1 $
  です。

  #strong[(2)]　$bold(F)(bold(r)(t)) = (2 t^3, t^2, 0)$、$dif bold(r) \/ upright(d) t = (1, 2 t, 0)$ なので
  $ W = integral_0^1 (2 t^3 + 2 t^3) dif t = integral_0^1 4 t^3 dif t = 1 $
  です。2つの道で、同じ値になりました。どちらの道でも、$bold(F) dot (dif bold(r) \/ upright(d) t)$ は、$x^2 y$ を道に沿って $t$ で微分したものに等しく（$nabla (x^2 y) = (2 x y, x^2, 0) = bold(F)$ と、第8節の連鎖律）、仕事は終点と始点での $x^2 y$ の差 $1 - 0 = 1$ になるからです。

  #strong[(3)]　$bold(r)(s) = (s^2, s^2, 0)$ なので、$bold(F)(bold(r)(s)) = (2 s^4, s^4, 0)$、$dif bold(r) \/ upright(d) s = (2 s, 2 s, 0)$ です。
  $ W = integral_0^1 (4 s^5 + 2 s^5) dif s = integral_0^1 6 s^5 dif s = 1 $
  で、(1) と同じ値です。被積分関数は $3 t^2$ から $6 s^5$ に変わりましたが、$t = s^2$ とおく置換積分で (1) の積分に戻ります（ステップ3）。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [閉じた曲線に沿った線積分を計算し、力が進む向きを向くか、直交するかで値が決まることを読むこと。向きを逆にすると符号が変わることを使うこと。])[
  #strong[(1)]　$bold(r)(t) = (2 cos t, 2 sin t, 0)$（$0 <= t <= 2 pi$）とすると、$bold(F)(bold(r)(t)) = (-2 sin t, 2 cos t, 0)$、$dif bold(r) \/ upright(d) t = (-2 sin t, 2 cos t, 0)$ なので
  $ integral.cont_C bold(F) dot dif bold(r) = integral_0^(2 pi) (4 sin^2 t + 4 cos^2 t) dif t = integral_0^(2 pi) 4 dif t = 8 pi $
  です。

  #strong[(2)]　$bold(G)(bold(r)(t)) = (2 cos t, 2 sin t, 0)$ なので、$bold(G) dot (dif bold(r) \/ upright(d) t) = -4 cos t sin t + 4 sin t cos t = 0$ で、線積分は0です。$bold(G)$ は原点から外向きで、円の上を進む向き（接線の向き）といつも直交するので、どの部分でも仕事をしません。いっぽう $bold(F)$ はいつも進む向きを向いているので、どの部分でも正の仕事をし、1周で $8 pi$ になります。

  #strong[(3)]　逆向きにたどると符号が変わるので、$-8 pi$ です。
]
]

#block(breakable:false)[
#answer("s9.4", [9.4], aim: [いつも動く向きと逆向きの力の仕事が、道の長さに比例することを、線積分から導くこと。仕事が道によって変わる例を、数値で確かめること。])[
  #strong[(1)]　$dif bold(r) \/ upright(d) t$ は進む向きを向くので、それを大きさで割ったものは、進む向きの単位ベクトルです。摩擦力はその逆向きで大きさ 10 N なので、$-10 (dif bold(r) \/ upright(d) t) \/ abs(upright(d) bold(r) \/ upright(d) t)$ と書けます。これと $dif bold(r) \/ upright(d) t$ の内積は
  $ -10 (abs(upright(d) bold(r) \/ upright(d) t)^2) / abs(upright(d) bold(r) \/ upright(d) t) = -10 abs((dif bold(r)) / (dif t)) $
  なので、仕事は $-10 integral_a^b thin abs(upright(d) bold(r) \/ upright(d) t) dif t$ です。$abs(upright(d) bold(r) \/ upright(d) t) Delta t$ は小さな部分の長さ $|Delta bold(r)|$ に近いので、この積分は道の長さです。

  #strong[(2)]　線分 AB の長さは $sqrt(4.0^2 + 3.0^2) = 5.0$~m なので、仕事は $-10 times 5.0 = -50$~J です。2本の線分の道の長さは $4.0 + 3.0 = 7.0$~m なので、仕事は $-70$~J です。同じ始点と終点でも、道によって仕事が違います。
]
]
