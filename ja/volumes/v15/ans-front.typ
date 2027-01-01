#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], back: [第4巻第6節（偏微分）、第4巻第8節（勾配）])[
  #strong[(1)]　ほかの変数を止めて微分します。
  $ (partial f)/(partial x) = 2 x y, quad (partial f)/(partial y) = x^2 + z^3, quad (partial f)/(partial z) = 3 y z^2 $
  #strong[(2)]　$(1, 1, 1)$ を入れて、$nabla f = (2, 2, 3)$ です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], back: [第4巻第2節（内積）、第4巻第3節（外積）])[
  内積は $bold(a) dot bold(b) = 1 dot 0 + 2 dot 1 + 0 dot 3 = 2$ です。外積は、成分ごとに
  $ bold(a) times bold(b) = (2 dot 3 - 0 dot 1, thin 0 dot 0 - 1 dot 3, thin 1 dot 1 - 2 dot 0) = (6, -3, 1) $
  です。平行四辺形の面積は外積の大きさで、$sqrt(36 + 9 + 1) = sqrt(46)$ です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], back: [第2巻第1節（1次の近似）])[
  $f(x) = sqrt(x)$ の導関数は $f'(x) = 1 \/ (2 sqrt(x))$ です。$x = 4$、$h = 0.1$ として
  $ sqrt(4.1) approx sqrt(4) + 1/(2 sqrt(4)) dot 0.1 = 2 + 0.025 = 2.025 $
  です（本当の値は $2.0248 dots$ で、よく合っています）。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], back: [第5巻第6節（重積分）、第5巻第7節（球座標と体積要素）])[
  #strong[(1)]　先に $y$ で積分すると $integral_0^2 x y dif y = x [y^2 \/ 2]_0^2 = 2 x$、次に $integral_0^1 2 x dif x = 1$ です。

  #strong[(2)]　3つの変数の積分に分けて
  $ integral_0^R r^2 dif r dot integral_0^pi sin theta dif theta dot integral_0^(2 pi) dif phi = R^3/3 dot 2 dot 2 pi = 4/3 pi R^3 $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], back: [第10巻第8節（デルタ関数）])[
  $delta(x)$ は $x = 0$ での値を取り出すので、1つ目は $cos 0 = 1$ です。$delta(x - 2)$ は $x = 2$ での値を取り出すので、2つ目は $2^2 = 4$ です。
]
]

#block(breakable:false)[
#answer("in6", [6], kind: [入口テスト], back: [第4巻第9節（線積分とパラメータ表示）])[
  #strong[(1)]　成分ごとに微分して、$dif bold(r) \/ upright(d) t = (-sin t, cos t, 1)$ です。

  #strong[(2)]　仕事は $integral bold(F) dot (dif bold(r) \/ upright(d) t) dif t$ です。$bold(F) dot (dif bold(r) \/ upright(d) t) = -m g dot 1 = -m g$ なので
  $ integral_0^(2 pi) (-m g) dif t = -2 pi m g $
  です。この曲線はらせんで、1周で高さが $2 pi$ 上がります。重力は高さの変化 $times$ $(-m g)$ の仕事をするので、結果と合っています。
]
]
