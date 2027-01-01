#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [全微分を書くこと。偏微分の順序交換から出る条件で、全微分になっているかどうかを判定し、なっていれば元の関数を作ること。], back: [第4巻第7節（全微分）、第4巻第10節（偏微分の順序交換から出る条件、ポテンシャルエネルギーの作り方）。この巻では第1節（ルジャンドル変換）、第2節（ハミルトニアンの偏微分）、第5節（母関数）で使います。])[
  #strong[(1)]　$partial f \/ partial x = 2 x y$、$partial f \/ partial y = x^2 + 3 y^2$ なので
  $ dif f = 2 x y dif x + (x^2 + 3 y^2) dif y $
  です。

  #strong[(2)]　$P dif x + Q dif y$ が全微分 $dif F$ なら、$P = partial F \/ partial x$、$Q = partial F \/ partial y$ で、偏微分の順序を入れかえても同じなので、$partial P \/ partial y = partial Q \/ partial x$ が必要です。

  (a) では $partial (2 x + y) \/ partial y = 1$、$partial (x + 4 y) \/ partial x = 1$ で、等しくなります。$partial F \/ partial x = 2 x + y$ を $x$ で積分して $F = x^2 + x y + g(y)$ とおき、$partial F \/ partial y = x + g'(y) = x + 4 y$ から $g = 2 y^2$ とすると
  $ F = x^2 + x y + 2 y^2 $
  です（定数を足してもかまいません）。

  (b) では $partial y \/ partial y = 1$、$partial (-x) \/ partial x = -1$ で、等しくありません。したがって (b) は、どんな関数の全微分にもなっていません。全微分になっているのは (a) です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [ラグランジアンから一般化運動量を計算して循環座標を見つけ、エネルギー関数を計算すること。一定の運動量を使って、有効ポテンシャルを作ること。], back: [第12巻第7節（一般化運動量と循環座標、よくある誤解）、第13巻第3節（エネルギー関数）、第6巻第5節（有効ポテンシャル）。この巻では第1節（なぜこれが必要？）、第2節（ハミルトニアン）で使います。])[
  #strong[(1)]　$p_r = partial L \/ partial dot(r) = m dot(r)$、$p_phi = partial L \/ partial dot(phi) = m r^2 dot(phi)$ です。$L$ は $phi$ を含まないので $phi$ は循環座標で、$p_phi$ が一定です。

  #strong[(2)]　(1) を入れると
  $ h = m dot(r)^2 + m r^2 dot(phi)^2 - (1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) - U(r)) = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) + U(r) $
  で、運動エネルギーとポテンシャルエネルギーの和になります。

  #strong[(3)]　$dot(phi) = p_phi \/ (m r^2)$ を (2) に入れると、$h = (1 \/ 2) m dot(r)^2 + p_phi^2 \/ (2 m r^2) + U(r)$ です。$p_phi$ は一定なので、$r$ の運動は、有効ポテンシャル $U_"eff" (r) = U(r) + p_phi^2 \/ (2 m r^2)$ の中の1次元の運動と同じです。$dot(phi)$ を先にラグランジアンに入れてから $r$ の方程式を作ると、この項の符号が逆になってしまいます。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [座標変換のヤコビアンを計算すること。行列式とトレースを計算し、$det(I + epsilon A)$ の1次の係数がトレースになることを確かめること。], back: [第5巻第7節（ヤコビアン）、第8巻第5節（行列式）、第9巻第2節（トレース）。この巻では第5節（正準変換の判定）、第6節（リウヴィルの定理）で使います。])[
  #strong[(1)]　$partial x \/ partial r = cos phi$、$partial x \/ partial phi = -r sin phi$、$partial y \/ partial r = sin phi$、$partial y \/ partial phi = r cos phi$ なので
  $ (partial (x, y)) / (partial (r, phi)) = cos phi dot r cos phi - (-r sin phi) dot sin phi = r $
  です。

  #strong[(2)]　$det A = 1 dot 4 - 2 dot 3 = -2$、$"tr" A = 1 + 4 = 5$ です。

  #strong[(3)]　$I + epsilon A$ は、1行目が $(1 + epsilon, 2 epsilon)$、2行目が $(3 epsilon, 1 + 4 epsilon)$ の行列なので
  $ det(I + epsilon A) = (1 + epsilon)(1 + 4 epsilon) - 6 epsilon^2 = 1 + 5 epsilon - 2 epsilon^2 $
  です。$epsilon$ の1次の係数は $5 = "tr" A$ です（2次の係数 $-2$ は $det A$ です）。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ポテンシャルエネルギーの傾きが0の点を平衡点として求め、2階微分の符号で安定性を判定し、小さな振動の角振動数を求めること。], back: [第3巻第11節（平衡点のまわりの小さな振動）。この巻では第3節（相空間のつり合いの点）で使います。])[
  #strong[(1)]　$U'(q) = 3 q^2 - 3 = 0$ から、平衡点は $q = 1$ と $q = -1$ です。$U''(q) = 6 q$ なので、$q = 1$ では $U'' = 6 > 0$（$U$ の谷）で安定、$q = -1$ では $U'' = -6 < 0$（$U$ の山）で不安定です。

  #strong[(2)]　$q = 1 + x$ とおき、$x$ が小さいとしてテイラー展開すると、$U approx U(1) + (1 \/ 2) dot 6 x^2$ です。運動方程式は $m dot.double(x) = -6 x$ になるので、角振動数は
  $ omega = sqrt(6 / m) $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [逆三角関数を微分すること。積分記号下の微分を、条件を確かめて使うこと。], back: [第2巻第3節（逆三角関数）、第10巻第6節（積分記号下の微分）。この巻では第7節（単振動のハミルトン-ヤコビ方程式）、第8節（作用変数の微分）で使います。])[
  #strong[(1)]　合成関数の微分と $(arcsin u)' = 1 \/ sqrt(1 - u^2)$ から
  $ (dif) / (dif q) arcsin q / a = 1 / sqrt(1 - q^2 \/ a^2) dot 1 / a = 1 / sqrt(a^2 - q^2) $
  です（$-a < q < a$）。

  #strong[(2)]　$partial \/ partial a sin(a x) = x cos(a x)$ の大きさは、$0 <= x <= 1$ で $a$ によらず1以下なので、積分記号下の微分が使えて
  $ F'(a) = integral_0^1 x cos(a x) dif x, quad F'(0) = integral_0^1 x dif x = 1 / 2 $
  です。$F(a) = (1 - cos a) \/ a approx a \/ 2$（$a$ が小さいとき）からも、$F'(0) = 1 \/ 2$ と確かめられます。
]
]
