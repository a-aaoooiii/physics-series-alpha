#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ルジャンドル多項式が方程式を満たすことを確かめ、直交性と大きさの積分を計算できること。], back: [第26巻第7・8節（ルジャンドル多項式、直交性）。この巻では第1・2節で使います。])[
  #strong[(1)]　$P'_2 = 3 x$、$P''_2 = 3$ なので、左辺は
  $ (1 - x^2) times 3 - 2 x times 3 x + lambda (3 x^2 - 1) / 2 = (-9 + (3 lambda) / 2) x^2 + 3 - lambda / 2 $
  です。どの $x$ でも0になるには、$x^2$ の係数と定数の項がどちらも0で、$lambda = 6$ です。$l(l + 1) = 2 times 3$ と合っています。

  #strong[(2)]　$P_1 P_2 = x (3 x^2 - 1) \/ 2$ は奇関数なので、$integral_(-1)^1 P_1 P_2 dif x = 0$ です。また
  $ integral_(-1)^1 P_2^2 dif x = 1 / 4 integral_(-1)^1 (9 x^4 - 6 x^2 + 1) dif x = 1 / 4 (18 / 5 - 4 + 2) = 2 / 5 $
  で、$2 \/ (2 l + 1)$ の $l = 2$ の値です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [エルミート行列の固有値が実数で、違う固有値の固有ベクトルが複素数の内積で直交することを、具体的な行列で確かめること。], back: [第9巻第4節（エルミート行列）。この巻では第2節で使います。])[
  #strong[(1)]　$H^dagger$ は、転置して共役をとったものです。$H^dagger$ の $(1, 2)$ 成分は、$H$ の $(2, 1)$ 成分 $-ii$ の共役で $ii$ です。$(2, 1)$ 成分も同じく $-ii$ なので、$H^dagger = H$ です。固有値は
  $ det(H - lambda I) = (2 - lambda)^2 - ii times (-ii) = (2 - lambda)^2 - 1 = 0 $
  から、$lambda = 1$ と $3$ で、どちらも実数です。

  #strong[(2)]　$lambda = 3$ では、$H - 3 I$ の1行目から $-u_1 + ii u_2 = 0$ なので、$bold(v)_3 = (ii, 1)$ です。$lambda = 1$ では、$u_1 + ii u_2 = 0$ なので、$bold(v)_1 = (-ii, 1)$ です。内積は
  $ chevron.l bold(v)_1, bold(v)_3 chevron.r = overline((-ii)) times ii + overline(1) times 1 = ii times ii + 1 = 0 $
  で、直交しています。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [ガンマ関数の基本の性質を部分積分で導き、半整数の値を計算できること。], back: [第10巻第7節（ガウス関数と幅、ガンマ関数）。この巻では第3節で使います。])[
  #strong[(1)]　$Gamma(s + 1) = integral_0^infinity x^s ee^(-x) dif x$ で、$x^s$ を微分、$ee^(-x)$ を積分する部分積分をすると
  $ Gamma(s + 1) = [-x^s ee^(-x)]_0^infinity + s integral_0^infinity x^(s - 1) ee^(-x) dif x = s Gamma(s) $
  です（$s > 0$ なので、端の値は $x = 0$ でも $x -> infinity$ でも0）。

  #strong[(2)]　(1) を2回使って、$Gamma(5 \/ 2) = (3 \/ 2) Gamma(3 \/ 2) = (3 \/ 2)(1 \/ 2) Gamma(1 \/ 2) = (3 \/ 4) sqrt(pi)$ です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [デルタ関数の積分と変数変換を使えることと、力積を受けた物体の速さの飛びを、インパルス応答として言えること。], back: [第10巻第8節（デルタ関数）、第10巻第11節（インパルス応答）。この巻では第5〜8節で使います。])[
  #strong[(1)]　1つ目は $cos(pi \/ 3) = 1 \/ 2$ です。2つ目は、$delta(2 x - 1) = delta(2 (x - 1 \/ 2)) = delta(x - 1 \/ 2) \/ 2$ なので、$ee^(1 \/ 2) \/ 2 = sqrt(ee) \/ 2$ です。

  #strong[(2)]　運動方程式 $m upright(d) v \/ upright(d) t = delta(t)$ を $t = 0$ をはさんで積分すると、$m$ と速さの変化量の積が1なので、速さは0から $1 \/ m$ になります。その後は力がないので、速さは $1 \/ m$ のまま、位置は $x = t \/ m$ です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [留数定理で実積分を求める手順と、$1 \/ r$ のラプラシアンと流束の計算を確かめること。], back: [第25巻第10・11節（留数定理、実積分への応用）、第15巻第7・8節（逆2乗の場の流束、ラプラシアン）。この巻では第6・7節で使います。])[
  #strong[(1)]　$1 \/ (z^2 + 1) = 1 \/ ((z - ii)(z + ii))$ は、上の半分では $z = ii$ だけに1位の極をもち、留数は $1 \/ (2 ii)$ です。実軸と上の半円（半径 $R$）でつくる曲線の積分は $2 pi ii times 1 \/ (2 ii) = pi$ です。半円の上では $abs(z^2 + 1) >= R^2 - 1$ なので、半円に沿う積分の絶対値は $pi R \/ (R^2 - 1)$ 以下で、$R -> infinity$ で0に近づきます。したがって、積分は $pi$ です。

  #strong[(2)]　$1 \/ r$ は $r$ だけの関数なので、$r != 0$ では
  $ nabla^2 1 / r = 1 / r^2 (dif) / (dif r) (r^2 (dif) / (dif r) 1 / r) = 1 / r^2 (dif) / (dif r) (-1) = 0 $
  です。$nabla (1 \/ r) = -hat(bold(r)) \/ r^2$ なので、半径 $R$ の球面を出る流束は $-(1 \/ R^2) times 4 pi R^2 = -4 pi$ です。
]
]
