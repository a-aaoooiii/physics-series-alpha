#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [パラメータ表示で線積分を計算すること。偏微分の順序交換から出る条件で保存力かどうかを判定し、ポテンシャルエネルギーを作って、線積分をその差で確かめること。], back: [第4巻第9節（パラメータ表示、線積分）、第4巻第10節（保存力、偏微分の順序交換から出る条件、ポテンシャルエネルギー）。この巻では第1節（循環）、第4節（渦なしの場とポテンシャル）で使います。])[
  #strong[(1)]　線分の上では $bold(F) = (2 t, t, t)$、$bold(r)' = (1, 1, 1)$ なので、$bold(F) dot bold(r)' = 4 t$ です。
  $ integral_0^1 4 t dif t = 2 $
  です。

  #strong[(2)]　$partial F_x \/ partial y = 0 = partial F_y \/ partial x$、$partial F_y \/ partial z = 1 = partial F_z \/ partial y$、$partial F_z \/ partial x = 0 = partial F_x \/ partial z$ で、3つの条件がすべて成り立つので、保存力です。$-partial U \/ partial x = 2 x$ から $U = -x^2 + g(y, z)$ とおき、$-partial U \/ partial y = -partial g \/ partial y = z$ から $g = -y z + h(z)$、$-partial U \/ partial z = y - h'(z) = y$ から $h' = 0$ です。したがって
  $ U = -x^2 - y z $
  です。$U(0, 0, 0) - U(1, 1, 1) = 0 - (-2) = 2$ で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [外積を成分で計算すること。角速度ベクトルと位置の外積を作ること。], back: [第4巻第3節（外積）、第7巻第3節（角速度ベクトル）。この巻では第2節（剛体の回転の回転）、第7節（外積の発散）で使います。])[
  #strong[(1)]　$bold(a) times bold(b) = (2 dot 3 - 0 dot 1, thin 0 dot 0 - 1 dot 3, thin 1 dot 1 - 2 dot 0) = (6, -3, 1)$ です。

  #strong[(2)]　$bold(omega) times bold(r) = (0 dot z - omega y, thin omega x - 0 dot z, thin 0 dot y - 0 dot x) = (-omega y, omega x, 0)$ です。$z$ 軸のまわりの回転の速度です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [発散を計算すること。球面の流束を、面の上で直接計算する方法とガウスの定理の両方で求め、一致を確かめること。], back: [第15巻第3・4節（発散、ガウスの定理）、第15巻第2・5節（流束、面積分）。この巻では第3節（ストークスの定理の導き方）、第4節（回転の発散）、第5節（曲線座標の発散）で使います。])[
  #strong[(1)]　$op("div") bold(E) = partial (x y) \/ partial x + partial (y z) \/ partial y + partial (z x) \/ partial z = y + z + x$ です。

  #strong[(2)]　球面の上では、外向きの単位法線は $hat(bold(n)) = (x, y, z) \/ R$ なので
  $ bold(E) dot hat(bold(n)) = (x^2 + y^2 + z^2) / R = R $
  です。どこでも同じなので、流束は $R times 4 pi R^2 = 4 pi R^3$ です。ガウスの定理では、$op("div") bold(E) = 3$ なので、$3 times (4 \/ 3) pi R^3 = 4 pi R^3$ で、一致します。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [球座標から直交座標と円筒座標に直すこと。球面の上の面積分を、球座標の面積の要素で計算すること。], back: [第5巻第7節（円筒座標、球座標）、第15巻第5節（面積分）。この巻では第3節（半球の上の面積分）、第5・6節（円筒座標と球座標の勾配・発散・回転・ラプラシアン）で使います。])[
  #strong[(1)]　$cos phi = 0$、$sin phi = 1$ なので
  $ x = r sin theta cos phi = 0, quad y = r sin theta sin phi = 2 times sqrt(3) / 2 = sqrt(3), quad z = r cos theta = 2 times 1 / 2 = 1 $
  で、$(0, sqrt(3), 1)$ です。円筒座標では、$s = r sin theta = sqrt(3)$（$sqrt(x^2 + y^2)$ と同じ）、$phi = pi \/ 2$、$z = 1$ です。

  #strong[(2)]　面積の要素は $R^2 sin theta dif theta dif phi$ なので
  $ integral_0^(2 pi) integral_0^(pi \/ 2) cos theta thin R^2 sin theta dif theta dif phi = R^2 times 2 pi times 1 / 2 = pi R^2 $
  です（$integral_0^(pi \/ 2) cos theta sin theta dif theta = 1 \/ 2$）。上から見た円板の面積と同じです。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [2階の偏微分の順序を入れかえても同じになることを確かめること。1次元と3次元のデルタ関数で、関数の値を取り出すこと。$1 \/ r$ のラプラシアンがデルタ関数になることを、ガウスの定理と結びつけること。], back: [第4巻第6節（偏微分の順序交換）、第10巻第8節（デルタ関数）、第15巻第7節（3次元のデルタ関数）、第15巻第8節（ラプラシアン、$nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$）。この巻では第4節（勾配の回転が0）、第6節（曲線座標のラプラシアン）、第7節（ヘルムホルツの定理）で使います。])[
  #strong[(1)]　$partial phi \/ partial x = 2 x y z^3$ を $y$ で偏微分すると $2 x z^3$、$partial phi \/ partial y = x^2 z^3$ を $x$ で偏微分しても $2 x z^3$ で、等しくなります。

  #strong[(2)]　$x = 2$ での値を取り出して、$2^2 + 1 = 5$ です。

  #strong[(3)]　$bold(r)_0$ での値を取り出して、$1 + 2^2 + 3^3 = 32$ です。

  #strong[(4)]　原点も含めると $nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ なので、原点を含む球の中で体積積分すると $-4 pi$ です。ガウスの定理で確かめると、$nabla (1 \/ r) = -hat(bold(r)) \/ r^2$ の球面での外向きの成分はどこでも $-1 \/ R^2$ なので、流束は $-(1 \/ R^2) times 4 pi R^2 = -4 pi$ で、一致します。
]
]
