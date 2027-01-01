#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [小さな角での三角関数の1次の近似を使って、小さな回転を書くこと。ベクトル三重積を成分で計算し、公式を確かめること。], back: [第2巻第8節（小角近似）、第8巻第2節（回転行列）、第4巻第3節（外積、ベクトル三重積）。この巻では第1節（回す対称性）、第2節（微小変換）、第6節（回転行列と小さな回転）、第7節（慣性テンソル）で使います。])[
  #strong[(1)]　$cos epsilon approx 1$、$sin epsilon approx epsilon$ です。回転行列で回すと $(x cos epsilon - y sin epsilon, x sin epsilon + y cos epsilon)$ なので、1次まででは
  $ (x - epsilon y, y + epsilon x) $
  です。

  #strong[(2)]　$bold(b) times bold(c) = (1 dot 1 - 1 dot 0, 1 dot 1 - 0 dot 1, 0 dot 0 - 1 dot 1) = (1, 1, -1)$ なので
  $ bold(a) times (bold(b) times bold(c)) = (2 dot (-1) - 0 dot 1, 0 dot 1 - 1 dot (-1), 1 dot 1 - 2 dot 1) = (-2, 1, -1) $
  です。一方、$bold(a) dot bold(c) = 1$、$bold(a) dot bold(b) = 2$ なので
  $ bold(b)(bold(a) dot bold(c)) - bold(c)(bold(a) dot bold(b)) = (0, 1, 1) - 2 (1, 0, 1) = (-2, 1, -1) $
  で、等しくなります。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [2階の偏微分を計算し、順序を入れかえても同じになることを確かめること。多変数の連鎖律を使うこと。], back: [第4巻第6節（偏微分、偏微分の順序交換）、第4巻第7節（多変数の連鎖律）。この巻では第3節（エネルギー関数）、第4節（多変数のテイラー展開）で使います。])[
  #strong[(1)]　1階の偏微分は $partial f \/ partial x = 3 x^2 y^2$、$partial f \/ partial y = 2 x^3 y$ です。$3 x^2 y^2$ を $y$ で微分しても、$2 x^3 y$ を $x$ で微分しても
  $ (partial^2 f) / (partial y partial x) = (partial^2 f) / (partial x partial y) = 6 x^2 y $
  で、同じです。

  #strong[(2)]　$upright(d) x \/ upright(d) t = 1$、$upright(d) y \/ upright(d) t = 2 t$ なので
  $ (dif f) / (dif t) = 3 x^2 y^2 dot 1 + 2 x^3 y dot 2 t = 3 t^6 + 4 t^6 = 7 t^6 $
  です。先に入れた $f = t^7$ を微分しても $7 t^6$ で、一致します。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [一般化運動量を計算して循環座標を見つけ、ラグランジュ方程式を書くこと。一定の一般化運動量を使って、有効ポテンシャルを作ること。], back: [第12巻第6・7節（ラグランジュ方程式、一般化運動量と循環座標、中心力の問題を1次元に直す）、第6巻第5節（有効ポテンシャル）。この巻では第1〜3節（対称性と保存量）、第9節（こまの循環座標と有効ポテンシャル）で使います。])[
  #strong[(1)]　$p_r = partial L \/ partial dot(r) = m dot(r)$、$p_phi = partial L \/ partial dot(phi) = m r^2 dot(phi)$ です。$L$ は $phi$ を含まないので、$phi$ が循環座標で、$p_phi = m r^2 dot(phi)$（原点のまわりの角運動量）が一定です。

  #strong[(2)]　$partial L \/ partial r = m r dot(phi)^2 - upright(d) U \/ upright(d) r$ なので、$r$ のラグランジュ方程式は
  $ m dot.double(r) = m r dot(phi)^2 - (dif U) / (dif r) $
  です。

  #strong[(3)]　エネルギー $E = (1 \/ 2) m (dot(r)^2 + r^2 dot(phi)^2) + U(r)$ に、$dot(phi) = p_phi \/ (m r^2)$ を入れると
  $ E = 1 / 2 m dot(r)^2 + p_phi^2 / (2 m r^2) + U(r) $
  です。$r$ の運動は、有効ポテンシャル $U_"eff" (r) = p_phi^2 \/ (2 m r^2) + U(r)$ の中の1次元の運動と同じです。$p_phi$ をラグランジアンに入れてから $r$ の方程式を作ってはいけません。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [実対称行列を固有ベクトルで対角化し、2次形式が正定値かどうかを固有値の符号で判定すること。], back: [第9巻第1・3節（固有値、実対称行列の対角化）、第9巻第5節（2次形式と正定値）。この巻では第4節（微小振動）、第7節（主軸）で使います。])[
  #strong[(1)]　固有方程式は $(2 - lambda)^2 - 1 = 0$ で、これを解くと固有値は $lambda = 1$ と $lambda = 3$ です。固有ベクトルを $(x, y)$ とすると、$lambda = 1$ では $x + y = 0$ から $(1, -1) \/ sqrt(2)$、$lambda = 3$ では $-x + y = 0$ から $(1, 1) \/ sqrt(2)$ です。

  #strong[(2)]　$Q$ は、1列目が $(1, -1) \/ sqrt(2)$、2列目が $(1, 1) \/ sqrt(2)$ の直交行列です。$A Q$ の列は#box[固有ベクトル]に固有値をかけたものなので
  $ Q^upright(T) A Q = mat(1, 0; 0, 3) $
  です。列の順を入れかえると、対角に並ぶ1と3の順も入れかわります。固有ベクトルの向きを逆にしても、結果は同じです。

  #strong[(3)]　固有値が1と3で、どちらも正なので、正定値です。実際、$bold(x) = (x, y)$ とすると、2次形式は
  $ bold(x)^upright(T) A bold(x) = 2 x^2 + 2 x y + 2 y^2 = x^2 + y^2 + (x + y)^2 $
  で、$(x, y) != (0, 0)$ なら正です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [回る物体の点の速度と角運動量を外積で計算すること。慣性モーメントを積分で求めること。回る座標系で止まって見えるベクトルの変わり方を答えること。], back: [第7巻第3節（角速度ベクトル）、第5巻第4節（角運動量）、第5巻第9節（慣性モーメント）、第7巻第7節（回転座標系）。この巻では第6〜9節で使います。])[
  #strong[(1)]　$bold(v) = omega bold(e)_z times (a, 0, b) = (0, a omega, 0)$ です。角運動量は
  $ bold(r) times m bold(v) = m (a, 0, b) times (0, a omega, 0) = m (-a b omega, 0, a^2 omega) $
  で、$z$ 軸の向きの成分だけでなく、$x$ の向きの成分もあります。

  #strong[(2)]　中点から $x$ の位置の長さ $dif x$ の部分の質量は $(M \/ ell) dif x$ なので
  $ I = integral_(-ell \/ 2)^(ell \/ 2) M / ell x^2 dif x = M / ell dot ell^3 / 12 = (M ell^2) / 12 $
  です。

  #strong[(3)]　慣性系から見ると、$bold(B)$ は座標系といっしょに回るので、$upright(d) bold(B) \/ upright(d) t = bold(omega) times bold(B)$ の割合で変わります。
]
]
