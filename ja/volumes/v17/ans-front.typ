#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [位置ベクトルの差とその大きさ、単位ベクトルを成分で求めること。$1 \/ r$ の勾配を、合成関数の微分で成分ごとに計算すること。], back: [第4巻第1節（ベクトルの成分、単位ベクトル）、第4巻第8節（勾配）、第1巻第3節（合成関数の微分）、第15巻第1節（$1 \/ r$ の勾配）。この巻では第1節（クーロンの法則を成分で書く）、第7節（点電荷のポテンシャル）、第10節（双極子）で使います。])[
  #strong[(1)]　$upright(B) - upright(A) = (4 - 1, 6 - 2, 2 - 2) = (3, 4, 0)$ です。大きさは $sqrt(9 + 16 + 0) = 5$ で、単位ベクトルは $(3 \/ 5, 4 \/ 5, 0)$ です。

  #strong[(2)]　$1 \/ r = (x^2 + y^2 + z^2)^(-1\/2)$ を $x$ で偏微分すると、合成関数の微分で
  $ partial / (partial x) (x^2 + y^2 + z^2)^(-1\/2) = -1 / 2 (x^2 + y^2 + z^2)^(-3\/2) times 2 x = -x / r^3 $
  です。$y$、$z$ も同じなので、$nabla (1 \/ r) = -(x, y, z) \/ r^3 = -bold(r) \/ r^3$ です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [球座標と円筒座標の体積要素で体積積分を計算すること。三角関数の置換で積分を計算すること。], back: [第5巻第6・7節（体積積分、円筒座標と球座標の体積要素）、第1巻第6節（置換積分）。この巻では第2節（全電荷）、第3節（線電荷の電場の積分）、第5節（ガウスの法則の使い方）で使います。])[
  #strong[(1)]　$r^2$ は $r$ だけで決まるので、角度の積分をすませて $dif V = 4 pi r^2 dif r$ とし
  $ integral_0^R r^2 times 4 pi r^2 dif r = (4 pi R^5) / 5 $
  です。

  #strong[(2)]　円筒座標の体積要素 $s dif s dif phi dif z$ を使うと
  $ integral_0^L integral_0^(2 pi) integral_0^a s times s dif s dif phi dif z = 2 pi L times a^3 / 3 = (2 pi a^3 L) / 3 $
  です。

  #strong[(3)]　$x = tan alpha$ とおくと、$1 + x^2 = 1 \/ cos^2 alpha$ で、$x$ を $alpha$ で微分すると $1 \/ cos^2 alpha$ です。したがって
  $ (1 + x^2)^(-3\/2) dif x = cos^3 alpha times (dif alpha) / (cos^2 alpha) = cos alpha dif alpha $
  です。$x$ が0から1まで動くとき、$alpha$ は0から $pi \/ 4$ まで動くので
  $ integral_0^1 (1 + x^2)^(-3\/2) dif x = integral_0^(pi\/4) cos alpha dif alpha = sin pi / 4 = 1 / sqrt(2) $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [閉じた面の流束を、面ごとの計算とガウスの定理の両方で求めること。球対称な場の発散を計算すること。逆2乗の場では、原点で場がなめらかでないため、ガウスの定理がそのままは使えないことを説明すること。], back: [第15巻第2・4節（流束、ガウスの定理）、第15巻第6節（球対称な場の発散）、第15巻第7節（逆2乗の場の流束、3次元のデルタ関数）。この巻では第4節（ガウスの法則を導く）、第6節（微分形と点電荷）で使います。])[
  #strong[(1)]　側面（$s = a$）では、外向きの単位法線は $hat(bold(n)) = (x, y, 0) \/ a$ なので
  $ bold(E) dot hat(bold(n)) = (x^2 + y^2) / a = a $
  です。これに側面の面積 $2 pi a h$ をかけると、流束は $2 pi a^2 h$ です。上下の面の法線は $plus.minus bold(e)_z$ ですが、$E_z = 0$ なので流束は0です。

  合わせて $2 pi a^2 h$ です。ガウスの定理では、$op("div") bold(E) = 1 + 1 + 0 = 2$ なので、$2 times pi a^2 h = 2 pi a^2 h$ で、一致します。

  #strong[(2)]　$bold(A) = f(r) hat(bold(r))$ で $f = 1 \/ r^2$ です。球対称な場の発散の式 $(1 \/ r^2) dif (r^2 f) \/ upright(d) r$ で、$r^2 f = 1$ は一定なので、原点の外では $op("div") bold(A) = 0$ です。半径 $R$ の球面の上では $bold(A) dot hat(bold(n)) = 1 \/ R^2$ なので、流束は $4 pi$ です。ガウスの定理は、場が領域の中でなめらかなときに使えます。$bold(A)$ は原点で限りなく大きくなるので、球の中でなめらかではありません。湧き出しが原点の1点に集まっていて、$op("div") bold(A) = 4 pi delta^3 (bold(r))$ と書けます。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [回転を成分で計算し、渦なしの場のポテンシャルを作って、仕事をポテンシャルの差で求めること。球対称なラプラシアンの式を使うこと。], back: [第16巻第2・4節（回転、渦なしの場とポテンシャル）、第4巻第10節（保存力とポテンシャル）、第15巻第8節（ラプラシアン）、第16巻第6節（球座標のラプラシアン、確認問題6.2）。この巻では第7節（静電ポテンシャル）、第9節（ポアソン方程式）で使います。])[
  #strong[(1)]　回転の成分は
  $ (partial (x y)) / (partial y) - (partial (x z)) / (partial z) = x - x = 0, quad (partial (y z)) / (partial z) - (partial (x y)) / (partial x) = y - y = 0, quad (partial (x z)) / (partial x) - (partial (y z)) / (partial y) = z - z = 0 $
  で、$op("rot") bold(F) = bold(0)$ です。

  #strong[(2)]　$U = -x y z$ とすると、$-partial U \/ partial x = y z$、$-partial U \/ partial y = x z$、$-partial U \/ partial z = x y$ で、$bold(F) = -nabla U$ です。仕事は $U(0, 0, 0) - U(1, 1, 1) = 0 - (-1) = 1$ です。

  #strong[(3)]　$dif (1 \/ r) \/ upright(d) r = -1 \/ r^2$ なので、$r^2 dif (1 \/ r) \/ upright(d) r = -1$ は定数です。微分すると0なので、$nabla^2 (1 \/ r) = (1 \/ r^2) times 0 = 0$ です（$r != 0$）。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [1次の近似で数値を見積もること。外積でトルクを求めること。万有引力の球殻の定理を思い出すこと。], back: [第2巻第1節（1次の近似）、第5巻第4節（トルク）、第6巻第1節（万有引力の法則と球殻の定理）。この巻では第3節（遠くの近似）、第5節（球殻の電場）、第10節（双極子のトルク）で使います。])[
  #strong[(1)]　$(1 + x)^n approx 1 + n x$ で $x = 0.02$、$n = -1 \/ 2$ とおくと、$1 - 0.01 = 0.99$ です（正しい値は $0.9901 dots$）。

  #strong[(2)]　$bold(N) = bold(r) times bold(F) = (0 times 0 - 0 times 2, thin 0 times 0 - 1 times 0, thin 1 times 2 - 0 times 0) = (0, 0, 2)$~N·m です。

  #strong[(3)]　$r > a$ では、全質量が中心に集まった質点と同じで、大きさ $G M m \/ r^2$ の力で中心の向きに引かれます。$r < a$ では、力は0です。
]
]
