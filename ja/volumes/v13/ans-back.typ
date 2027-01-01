#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [重心と相対位置に座標を取りかえて、循環座標から保存量を見つけること。回転と、時刻とともにずらす変換で、ネーターの定理から保存量を作り、その意味を読むこと。], back: [第1節（ステップ1〜3・7、確認問題1.2・1.3）、第2節（ステップ1〜6、2つの定理、確認問題2.3）])[
  #strong[(1)]　$bold(r)_1 = bold(R) + (m_2 \/ M) bold(r)$、$bold(r)_2 = bold(R) - (m_1 \/ M) bold(r)$ です。速さの2乗は
  $ |dot(bold(r))_1|^2 = |dot(bold(R))|^2 + (2 m_2) / M dot(bold(R)) dot dot(bold(r)) + m_2^2 / M^2 |dot(bold(r))|^2, quad |dot(bold(r))_2|^2 = |dot(bold(R))|^2 - (2 m_1) / M dot(bold(R)) dot dot(bold(r)) + m_1^2 / M^2 |dot(bold(r))|^2 $
  です。それぞれに $m_1 \/ 2$、$m_2 \/ 2$ をかけて足すと、$dot(bold(R)) dot dot(bold(r))$ の項は $m_1 m_2 \/ M - m_2 m_1 \/ M = 0$ で消え、$|dot(bold(r))|^2$ の係数は $(m_1 m_2^2 + m_2 m_1^2) \/ (2 M^2) = m_1 m_2 \/ (2 M)$ です。重力のポテンシャルエネルギーは $m_1 g z_1 + m_2 g z_2 = M g Z$ なので、換算質量 $mu = m_1 m_2 \/ M$ を使って
  $ L = 1 / 2 M (dot(X)^2 + dot(Y)^2 + dot(Z)^2) + 1 / 2 mu |dot(bold(r))|^2 - M g Z - U(|bold(r)|) $
  です。$X$ と $Y$ は $L$ に含まれないので循環座標で、$p_X = M dot(X) = m_1 dot(x)_1 + m_2 dot(x)_2$ と $p_Y = M dot(Y)$、つまり全運動量の $x$ 成分と $y$ 成分が一定です。

  $Z$ は $- M g Z$ に含まれるので、循環座標ではありません。

  #strong[(2)]　回す変換は
  $ delta bold(r)_i = epsilon bold(e)_z times bold(r)_i, quad delta dot(bold(r))_i = epsilon bold(e)_z times dot(bold(r))_i $
  です。$bold(e)_z times dot(bold(r))_i$ は $dot(bold(r))_i$ に垂直なので、$delta(|dot(bold(r))_i|^2) = 2 dot(bold(r))_i dot (epsilon bold(e)_z times dot(bold(r))_i) = 0$ です。同じように、位置の差 $bold(d) = bold(r)_1 - bold(r)_2$ の長さも変わりません。$bold(e)_z times bold(r)_i$ の $z$ 成分は0なので、高さ $z_i$ も変わりません。

  したがって $delta L = 0$ で、ネーターの定理から
  $ Q = sum_(i = 1)^2 m_i dot(bold(r))_i dot (bold(e)_z times bold(r)_i) = bold(e)_z dot sum_(i = 1)^2 bold(r)_i times m_i dot(bold(r))_i $
  が一定です。原点のまわりの全角運動量の $z$ 成分です。

  $x$ 軸のまわりに回すと $delta bold(r)_i = epsilon (0, -z_i, y_i)$ で、高さが $epsilon y_i$ だけ変わるので
  $ delta L = -epsilon g (m_1 y_1 + m_2 y_2) = -epsilon M g Y $
  です。0ではなく、座標と時刻の関数の時間微分にもならないので、定理は使えません。水平な軸のまわりに回すと高さが変わり、重力がその対称性をこわすからです。

  実際、重力のトルクの $x$ 成分は $-M g Y$ で、全角運動量の $x$ 成分は変わっていきます。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #strong[(3)]　$delta z_i = epsilon t$、$delta dot(z)_i = epsilon$ です。$epsilon$ の1次まで、運動エネルギーは $m_i dot(z)_i epsilon$、重力のポテンシャルエネルギーは $m_i g epsilon t$ だけ増えます。$z_1 - z_2$ は変わらないので、$U$ は変わりません。したがって
  $ delta L = epsilon (m_1 dot(z)_1 + m_2 dot(z)_2 - M g t) = epsilon (M dot(Z) - M g t) = epsilon upright(d) / (upright(d) t) (M Z - 1 / 2 M g t^2) $
  で、$Lambda = M Z - (1 \/ 2) M g t^2$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$z_1$、$z_2$ の向きの $xi$ はどちらも $t$、一般化運動量は $m_i dot(z)_i$ なので
  $ Q = t (m_1 dot(z)_1 + m_2 dot(z)_2) - Lambda = M dot(Z) t - M Z + 1 / 2 M g t^2 $
  です。時刻で微分すると
  $ (upright(d) Q) / (upright(d) t) = M dot.double(Z) t + M dot(Z) - M dot(Z) + M g t = t (M dot.double(Z) + M g) $
  です。2つの物体の $z$ の運動方程式 $m_1 dot.double(z)_1 = -m_1 g - partial U \/ partial z_1$、$m_2 dot.double(z)_2 = -m_2 g - partial U \/ partial z_2$ を足すと、$U$ が $z_1 - z_2$ を通して $z$ によるので $partial U \/ partial z_1 = -partial U \/ partial z_2$ で、$M dot.double(Z) = -M g$ です。

  したがって $upright(d) Q \/ upright(d) t = 0$ です。重心の高さは $Z = Z_0 + V_0 t - (1 \/ 2) g t^2$ の形なので、入れると
  $ Q = M (V_0 - g t) t - M (Z_0 + V_0 t - 1 / 2 g t^2) + 1 / 2 M g t^2 = -M Z_0 $
  です。$Q$ は、時刻0の重心の高さ（に $-M$ をかけたもの）を表します。$Q$ が一定であることは、物体どうしがどう引き合っても、重心は加速度 $g$ で落ちる運動をすることを表しています。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [時刻とともに動く拘束のある問題で、エネルギー関数を求め、それが一定でも力学的エネルギーは変わることを、棒のする仕事で説明すること。つり合いの安定性を調べること。], back: [第3節（ステップ1〜6、エネルギー関数の定義、定理、確認問題3.2）、第12巻第9節（ステップ4・5）])[
  #strong[(1)]　ビーズの位置は $(r sin alpha cos Omega t, r sin alpha sin Omega t, r cos alpha)$ です。時刻で微分して2乗して足すと、$dot(x)^2 + dot(y)^2 = dot(r)^2 sin^2 alpha + Omega^2 r^2 sin^2 alpha$、$dot(z)^2 = dot(r)^2 cos^2 alpha$ なので
  $ T = 1 / 2 m (dot(r)^2 + Omega^2 r^2 sin^2 alpha), quad U = m g r cos alpha $
  で、$L = T - U$ です。$partial L \/ partial dot(r) = m dot(r)$ なので
  $ h = dot(r) (partial L) / (partial dot(r)) - L = 1 / 2 m dot(r)^2 - 1 / 2 m Omega^2 r^2 sin^2 alpha + m g r cos alpha $
  です。ビーズの位置は時刻にもよりますが、$r$ で書いた $L$ は時刻 $t$ をじかに含まないので、$upright(d) h \/ upright(d) t = -partial L \/ partial t = 0$ で、$h$ は一定です。

  #strong[(2)]　$E = (1 \/ 2) m dot(r)^2 + (1 \/ 2) m Omega^2 r^2 sin^2 alpha + m g r cos alpha$ から (1) の $h$ を引くと
  $ E - h = m Omega^2 r^2 sin^2 alpha $
  です。$h$ が一定なので、$r$ が変わると $E$ も変わります。棒がした仕事率は $upright(d) E \/ upright(d)t=2 m Omega^2 r dot(r) sin^2 alpha$ です。ビーズが外へ動くときは棒が回る向きに押して正の仕事をし、内へ動くときは逆向きに押して負の仕事をします。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #strong[(3)]　$r$ のラグランジュ方程式は、$partial L \/ partial r = m Omega^2 r sin^2 alpha - m g cos alpha$ から
  $ m dot.double(r) = m Omega^2 r sin^2 alpha - m g cos alpha $
  です。$dot.double(r) = 0$ となるのは
  $ r_0 = (g cos alpha) / (Omega^2 sin^2 alpha) $
  です。$r = r_0 + xi$ とおくと $dot.double(xi) = Omega^2 sin^2 alpha thin xi$ で、解は $xi = A upright(e)^(Omega t sin alpha) + B upright(e)^(-Omega t sin alpha)$ です。わずかなずれでも $A$ は一般に0でないので、ずれは大きくなり、このつり合いは不安定です。

  外にずれると、外向きの項 $m Omega^2 r sin^2 alpha$ が増えて、重力の棒に沿った成分 $m g cos alpha$ に勝つからです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$h$ が一定なので、(2) の式から、$E$ の変わった量は
  $ E_2 - E_1 = m Omega^2 sin^2 alpha (r_2^2 - r_1^2) $
  です。重力の仕事は $U$ として $E$ に入っているので、これが棒がビーズにした仕事です。棒の押す力のうち、棒に垂直で鉛直な面の中の成分は、ビーズの速度に垂直で仕事をしません。仕事をするのは、回る向きの成分だけです。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [座標が混ざった運動エネルギーと、ポテンシャルエネルギーを2次まで近似し、質量行列と $K$ を書いて、$det(K - omega^2 M) = 0$ から基準振動を求めること。形が $M$ を使った内積で直交することを確かめ、それを使ってはじめの条件から運動を求めること。], back: [第4節（ステップ1〜7、2つの定義と定理、#study-ref("read-3")[解説例「台車と振り子の基準振動」]、確認問題4.1・4.2）])[
  #strong[(1)]　おもりの位置は $(x + u, -sqrt(ell^2 - u^2))$ です。高さの変わる速さ $u dot(u) \/ sqrt(ell^2 - u^2)$ は小さな量2つの積で、その2乗は4次なので落とせます。したがって、2次まで
  $ T = 1 / 2 m dot(x)^2 + 1 / 2 m (dot(x) + dot(u))^2 = m dot(x)^2 + m dot(x) dot(u) + 1 / 2 m dot(u)^2 $
  です。ばねと重力のポテンシャルエネルギーは、$sqrt(ell^2 - u^2) approx ell - u^2 \/ (2 ell)$ を使って
  $ U = 1 / 2 k (x + u)^2 - m g sqrt(ell^2 - u^2) approx -m g ell + 1 / 2 k (x + u)^2 + (m g) / (2 ell) u^2 $
  です。2階の偏微分を並べ、$k = 3 m g \/ (2 ell)$ を入れると
  $ M = m mat(2, 1; 1, 1), quad K = mat(k, k; k, k + m g \/ ell) = (m g) / (2 ell) mat(3, 3; 3, 5) $
  です。$T$ の $dot(x) dot(u)$ の項のため、$M$ は対角行列になりません。

  #strong[(2)]　$omega^2 = s g \/ ell$ とおくと
  $ det(K - omega^2 M) = ((m g) / ell)^2 ((3 / 2 - 2 s)(5 / 2 - s) - (3 / 2 - s)^2) = ((m g) / ell)^2 (s - 1 / 2)(s - 3) = 0 $
  です。したがって
  $ omega_1^2 = g / (2 ell), quad omega_2^2 = (3 g) / ell $
  です。正の平方根をとると $omega_1=sqrt(g \/ (2 ell))$、$omega_2=sqrt(3 g \/ ell)$ です。$omega_1$ では $K - omega_1^2 M$ の1行目が $(m g \/ ell)(1 \/ 2, 1)$ なので、形は $bold(a)_1 = (2, -1)$ で、おもりは台車と同じ向きに半分だけ動きます（$x + u = 1$）。

  $omega_2$ では1行目が $(m g \/ ell)(-9 \/ 2, -3 \/ 2)$ なので $bold(a)_2 = (1, -3)$ で、おもりは台車と逆向きに2倍動きます（$x + u = -2$）。

  #colbreak()
  #strong[到達テスト 3　解答の続き]

  #strong[(3)]　$M bold(a)_2 = m (-1, -2)$ なので、$bold(a)_1^upright(T) M bold(a)_2 = m (2 dot (-1) + (-1) dot (-2)) = 0$ で、直交します。ふつうの内積は $2 dot 1 + (-1) dot (-3) = 5$ で、0になりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　はじめの速度は0なので、$bold(eta) = (x, u)$ は $bold(eta)(t) = c_1 bold(a)_1 cos omega_1 t + c_2 bold(a)_2 cos omega_2 t$ と書けます。はじめの位置 $(0, b)$ に左から $bold(a)_i^upright(T) M$ をかけ、(3) の直交と $bold(a)_i^upright(T) M bold(a)_i = 5 m$（$i = 1, 2$）を使うと
  $ c_1 = (2 m b - m b) / (5 m) = b / 5, quad c_2 = (m b - 3 m b) / (5 m) = -(2 b) / 5 $
  です。したがって
  $ x(t) = (2 b) / 5 (cos omega_1 t - cos omega_2 t) $
  です。$t = 0$ で0になり、$u = -(b \/ 5) cos omega_1 t + (6 b \/ 5) cos omega_2 t$ も $t = 0$ で $b$ になります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [直線の3原子分子の伸び縮みの基準振動を求め、角振動数0の動き方を見分けること。曲がる振動の縮退を分子の形の対称性から説明し、基準振動の数を数えること。], back: [第5節（ステップ1〜8、図5.1・5.2、分子の基準振動の定義、よくある誤解、確認問題5.1〜5.3）、第4節（定理）])[
  #strong[(1)]　運動エネルギーとポテンシャルエネルギーは
  $ T = 1 / 2 m_1 dot(x)_1^2 + 1 / 2 m_2 dot(x)_2^2 + 1 / 2 m_1 dot(x)_3^2, quad U = 1 / 2 k (x_2 - x_1)^2 + 1 / 2 k (x_3 - x_2)^2 $
  です。2階の偏微分を並べて
  $ M = mat(m_1, 0, 0; 0, m_2, 0; 0, 0, m_1), quad K = k mat(1, -1, 0; -1, 2, -1; 0, -1, 1) $
  です。

  #strong[(2)]　$det(K - omega^2 M)$ を1行目で展開すると
  $ & (k - m_1 omega^2) ((2 k - m_2 omega^2)(k - m_1 omega^2) - k^2) + k (-k (k - m_1 omega^2)) \
  & = (k - m_1 omega^2) ((2 k - m_2 omega^2)(k - m_1 omega^2) - 2 k^2) $
  です。大きいかっこの中を展開すると、$2 k^2$ が打ち消し合い、$omega^2 (m_1 m_2 omega^2 - k (2 m_1 + m_2))$ です。したがって
  $ omega^2 = 0, quad k / m_1, quad k / m_1 (1 + (2 m_1) / m_2) $
  です。角振動数は順に
  $ 0, quad sqrt(k/m_1), quad sqrt(k/m_1 (1+(2m_1)/m_2)) $
  です。対応する形を求めます。
  - $omega = 0$：$(1, 1, 1)$。分子全体の平行移動で、振動ではありません。
  - $omega^2 = k \/ m_1$：1行目から $x_2 = 0$、2行目から $x_3 = -x_1$ で、$(1, 0, -1)$。炭素は止まり、硫黄が逆向きに動く対称な伸び縮みです。
  - $omega^2 = (k \/ m_1)(1 + 2 m_1 \/ m_2)$：1行目から $x_2 = -(2 m_1 \/ m_2) x_1$、3行目から $x_3 = x_1$ で、$(1, -2 m_1 \/ m_2, 1)$。硫黄が同じ向きに、炭素が逆向きに動く反対称な伸び縮みです。重心は動きません。

  #colbreak()
  #strong[到達テスト 4　解答の続き]

  #strong[(3)]　角振動数の比は
  $ sqrt(1 + (2 m_1) / m_2) = sqrt(1 + 16 / 3) = sqrt(19 / 3) approx 2.52 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　分子は軸のまわりに回しても同じ形なので、$y$ の向きの曲がりを軸のまわりに $90 degree$ 回したものが $z$ の向きの曲がりで、2つのずれで $T$ と $U$ は同じ形の式になります。そのため角振動数 $omega_upright(b)$ が等しく、縮退します。2つの形はどちらも $(K - omega_upright(b)^2 M) bold(a) = bold(0)$ を満たすので、定数をかけて足した形も、零ベクトルでなければ同じ式を満たします。時間の変化をそろえて重ねれば、1つの基準振動になります。同じ大きさで4分の1周期ずらして重ねると、原子は円を描きます。この動きは1つの基準振動ではありません。基準振動の数は、直線の $"CS"_2$ が $3 times 3 - 5 = 4$（伸び縮み2つと曲がり2つ）、曲がった $"SO"_2$ が $3 times 3 - 6 = 3$ です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [回転行列の条件から、向きを決める量の数を数えること。オイラー角から回転行列を作り、物体の軸の向きを計算すること。角速度の成分を求め、角の変化率がそのまま角速度の成分にならない理由を説明すること。], back: [第6節（ステップ1〜7、回転行列とオイラー角の定義、定理、確認問題6.1・6.2）])[
  #strong[(1)]　$R_z (0)$ は単位行列なので、$R = R_x (60 degree) R_z (90 degree)$ です。$cos 60 degree = 1 \/ 2$、$sin 60 degree = sqrt(3) \/ 2$、$cos 90 degree = 0$、$sin 90 degree = 1$ を入れて
  $ R = mat(1, 0, 0; 0, 1 \/ 2, -sqrt(3) \/ 2; 0, sqrt(3) \/ 2, 1 \/ 2) mat(0, -1, 0; 1, 0, 0; 0, 0, 1) = mat(0, -1, 0; 1 \/ 2, 0, -sqrt(3) \/ 2; sqrt(3) \/ 2, 0, 1 \/ 2) $
  です。物体の軸は $R$ の列なので
  $ bold(e)_1 = (0, 1 / 2, sqrt(3) / 2), quad bold(e)_2 = (-1, 0, 0), quad bold(e)_3 = (0, -sqrt(3) / 2, 1 / 2) $
  です。列は大きさ1でたがいに垂直です（たとえば $bold(e)_1 dot bold(e)_3 = 0$）。$R^upright(T) R$ が単位行列という条件は、この6つの式なので、自由に選べるのは $9 - 6 = 3$ つです。

  #strong[(2)]　角速度の成分の式に、$dot(phi) = Omega$、$dot(theta) = dot(psi) = 0$、$theta = 60 degree$、$psi = 90 degree$ を入れると
  $ omega_1 = Omega sin 60 degree sin 90 degree = sqrt(3) / 2 Omega, quad omega_2 = Omega sin 60 degree cos 90 degree = 0, quad omega_3 = Omega cos 60 degree = Omega / 2 $
  です。$|bold(omega)|^2 = 3 Omega^2 \/ 4 + Omega^2 \/ 4 = Omega^2$ で、$|bold(omega)| = Omega$ です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　$bold(omega) = omega_1 bold(e)_1 + omega_2 bold(e)_2 + omega_3 bold(e)_3$ に (1) を入れると
  $ bold(omega) = sqrt(3) / 2 Omega (0, 1 / 2, sqrt(3) / 2) + Omega / 2 (0, -sqrt(3) / 2, 1 / 2) = (0, 0, Omega) $
  で、$z$ 軸の向きです。$phi$ だけが $dif phi$ 変わると、$R_z (phi + dif phi) R_x (theta) R_z (psi) = R_z (dif phi) R$ なので、物体全体が空間の $z$ 軸のまわりに回るからです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$omega_1 = sqrt(3) Omega \/ 2$、$omega_2 = 0$ は (2) と同じで、$omega_3 = Omega \/ 2 + Omega = 3 Omega \/ 2$ です。
  $ |bold(omega)|^2 = 3 / 4 Omega^2 + 9 / 4 Omega^2 = 3 Omega^2 $
  で、$dot(phi)^2 + dot(theta)^2 + dot(psi)^2 = 2 Omega^2$ とは違います。角速度は
  $ bold(omega) = dot(phi) bold(e)_z + dot(theta) bold(e)_upright(N) + dot(psi) bold(e)_3 $
  で、$bold(e)_z$ と $bold(e)_3$ はたがいに垂直でなく、角 $60 degree$ をなすからです。実際
  $ |Omega bold(e)_z + Omega bold(e)_3|^2 = Omega^2 + Omega^2 + 2 Omega^2 cos 60 degree = 3 Omega^2 $
  です。3つの角の変化率は、たがいに垂直でない3つの向きのまわりの回転の速さなので、そのまま角速度の成分にはなりません。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [慣性テンソルの成分を積分で求め、角運動量が角速度と平行でないことを確かめること。運動エネルギーを求め、座標軸を回したときの成分の変わり方 $I' = R I R^upright(T)$ を導き、2階のテンソルの意味を言い、主軸を読むこと。], back: [第7節（ステップ1〜7、3つの定義、確認問題7.1〜7.3）])[
  #strong[(1)]　面密度は $sigma = M \/ a^2$ で、板の上では $z = 0$ です。$integral_(-a \/ 2)^(a \/ 2) y^2 dif y = a^3 \/ 12$ なので
  $ I_(x x) = integral sigma (y^2 + z^2) dif A = sigma times a times a^3 / 12 = (M a^2) / 12 $
  です。同じように $I_(y y) = M a^2 \/ 12$、$I_(z z) = integral sigma (x^2 + y^2) dif A = M a^2 \/ 6$ です。$I_(x y) = -integral sigma x y dif A$ は、$x$ の積分が $integral_(-a \/ 2)^(a \/ 2) x dif x = 0$ なので0で、$I_(x z)$ と $I_(y z)$ は $z = 0$ なので0です。

  したがって、慣性テンソルは対角成分が $M a^2 \/ 12$、$M a^2 \/ 12$、$M a^2 \/ 6$ の対角行列です。

  #strong[(2)]　$bold(L) = I bold(omega)$ は、成分ごとにかけて
  $ bold(L) = (M a^2) / 12 omega / sqrt(2) (1, 0, 2) $
  です。$bold(L) dot bold(omega) = (M a^2 omega^2 \/ 24)(1 + 2) = M a^2 omega^2 \/ 8$、$|bold(omega)| = omega$、$|bold(L)| = (M a^2 omega \/ (12 sqrt(2))) sqrt(5)$ なので
  $ cos gamma = (M a^2 omega^2 \/ 8) / (omega times M a^2 omega sqrt(5) \/ (12 sqrt(2))) = (12 sqrt(2)) / (8 sqrt(5)) = 3 / sqrt(10) approx 0.949 $
  です。$cos gamma$ が1より小さいので、$bold(L)$ は $bold(omega)$ と平行ではありません。$bold(omega)$ が主軸の向きでないからです。

  #colbreak()
  #strong[到達テスト 6　解答の続き]

  #strong[(3)]　$T = (1 \/ 2) bold(omega) dot bold(L) = M a^2 omega^2 \/ 16$ です。座標軸は主軸なので、$(1 \/ 2) sum_i I_i omega_i^2$ で確かめると
  $ 1 / 2 (M a^2) / 12 omega^2 / 2 + 1 / 2 (M a^2) / 6 omega^2 / 2 = (M a^2 omega^2) / 48 + (M a^2 omega^2) / 24 = (M a^2 omega^2) / 16 $
  で、同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$R^upright(T) R$ は単位行列なので $bold(omega) = R^upright(T) bold(omega)'$ で、$bold(L)' = R bold(L) = R I R^upright(T) bold(omega)'$ です。したがって $I' = R I R^upright(T)$ で、成分が $R$ を2回受けて変わるので、2階のテンソルと呼びます。新しい座標軸を列に並べると $P=R_z (beta)$ です。同じベクトルを新しい軸で表すので、成分を変換する行列は $R=P^upright(T)=R_z (-beta)$ です。(1) の $I$ を右からかけると、$R$ の3列目だけが2~倍になるので
  $ R I R^upright(T) = (M a^2) / 12 mat(cos beta, sin beta, 0; -sin beta, cos beta, 0; 0, 0, 2) mat(cos beta, -sin beta, 0; sin beta, cos beta, 0; 0, 0, 1) = (M a^2) / 12 mat(1, 0, 0; 0, 1, 0; 0, 0, 2) $
  です。1行1列は $cos^2 beta + sin^2 beta = 1$、1行2列は $-cos beta sin beta + sin beta cos beta = 0$ です。どんな $beta$ でも成分は変わらず、回した軸 $x'$、$y'$ でも対角行列のままなので、$x'$ と $y'$ は主軸です。

  $beta$ を選べば、板の面の中の、中心を通るどの軸も $x'$ にできるので、どの軸も主軸で、慣性モーメントは $M a^2 \/ 12$ です。

  固有値 $M a^2 \/ 12$ が縮退しているためです。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [主慣性モーメントを求めること。オイラーの運動方程式を導き、主軸のまわりの回転の小さなずれが振動するか大きくなるかを調べること。対称な物体の自由な回転で、角速度の回る周期を求めること。], back: [第8節（ステップ1〜7、2つの定義、図8.2、#study-ref("read-8")[解説例「地球の自転軸の揺れ」]、確認問題8.1）、第7節（#study-ref("read-6")[解説例「一様な直方体」]）])[
  #strong[(1)]　短い辺を $b$、長い辺を $2 b$、質量を $M$ とします。軸1から板の点までの距離は、軸2の向きの座標（$-b \/ 2$ から $b \/ 2$）なので、$I_1 = M b^2 \/ 12$ です。同じように、軸2のまわりでは長い辺の向きの座標なので $I_2 = M (2 b)^2 \/ 12 = 4 M b^2 \/ 12$ です。軸3のまわりの距離の2乗は、2つの座標の2乗の和なので $I_3 = I_1 + I_2 = 5 M b^2 \/ 12$ です。比は $1 : 4 : 5$ です。

  #strong[(2)]　主軸に固定した座標系 S′ は角速度 $bold(omega)$ で回るので、トルクは S′ から見た $bold(L)$ の変わり方に $bold(omega) times bold(L)$ を足したものです（第7巻第7節）。S′ では $bold(L) = (I_1 omega_1, I_2 omega_2, I_3 omega_3)$ の $I_i$ が一定で、その変わり方は $(I_1 dot(omega)_1, I_2 dot(omega)_2, I_3 dot(omega)_3)$ です。$bold(omega) times bold(L)$ の1つめの成分は $(I_3 - I_2) omega_2 omega_3$ で、ほかも同じなので、トルクがないときは
  $ I_1 dot(omega)_1 + (I_3 - I_2) omega_2 omega_3 = 0, quad I_2 dot(omega)_2 + (I_1 - I_3) omega_3 omega_1 = 0, quad I_3 dot(omega)_3 + (I_2 - I_1) omega_1 omega_2 = 0 $
  です。$omega_1$、$omega_2$ が小さいと、3つめの式の第2項は小さい量の積なので、$omega_3 = Omega$ のままです。1つめの式を時刻で微分し、2つめの式で $dot(omega)_2$ を消すと
  $ dot.double(omega)_1 = -((I_3 - I_2)(I_3 - I_1)) / (I_1 I_2) Omega^2 omega_1 = -((5 - 4)(5 - 1)) / (1 times 4) Omega^2 omega_1 = -Omega^2 omega_1 $
  です。ずれは角振動数 $Omega$ で振動し、大きくなりません。

  #colbreak()
  #strong[到達テスト 7　解答の続き]

  #strong[(3)]　$omega_2 = Omega$ で、$omega_1$、$omega_3$ が小さいときは、1つめと3つめの式から同じように
  $ dot.double(omega)_1 = ((I_3 - I_2)(I_2 - I_1)) / (I_1 I_3) Omega^2 omega_1 = ((5 - 4)(4 - 1)) / (1 times 5) Omega^2 omega_1 = 3 / 5 Omega^2 omega_1 $
  です。解は $upright(e)^(lambda t)$ と $upright(e)^(-lambda t)$ の組み合わせで、$lambda = Omega sqrt(3 \/ 5) approx 0.77 Omega$ です。増える成分があれば、やがてずれが大きくなり、1次の近似は使えなくなります。例えば、板の表と裏が繰り返し入れ替わる運動が見られます（第8節図8.2）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$I_1 = I_2$ なので、3つめの式から $omega_3$ は一定で、1つめと2つめの式から、$(omega_1, omega_2)$ は物体の軸3のまわりを、角速度
  $ Omega_upright(b) = (I_3 - I_1) / I_1 omega_3 = 0.2 times 10 = 2.0 "rad/s" $
  で回ります。1周する時間は $2 pi \/ 2.0 approx 3.1$~s です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [こまのラグランジアンと保存量を書き、一定の傾きの歳差運動の角速度を求めて第7巻の近似と比べること。立ったまま回る条件と、章動と軸の先の道筋を、有効ポテンシャルで調べること。], back: [第9節（ステップ1〜7、確認問題9.1〜9.3）、第3節（定理）、第7巻第4節])[
  #strong[(1)]　第6節の角速度の成分を、主慣性モーメントで書いた運動エネルギーに入れると
  $ L = 1 / 2 I_1 (dot(theta)^2 + dot(phi)^2 sin^2 theta) + 1 / 2 I_3 (dot(psi) + dot(phi) cos theta)^2 - M g d cos theta $
  です。$phi$ と $psi$ は循環座標なので、次の2つが一定です（$omega_3 = dot(psi) + dot(phi) cos theta$）。
  $ p_psi = I_3 omega_3, quad p_phi = I_1 dot(phi) sin^2 theta + I_3 omega_3 cos theta $
  位置は角だけで決まり、$U$ は速度を含まないので、エネルギー関数は $T + U$ に等しく（第3節）、$L$ は時刻を含まないので一定です。

  #strong[(2)]　$theta$ のラグランジュ方程式で $dot.double(theta) = 0$ とおき、$sin theta_0$ で割ると（第9節ステップ6）
  $ I_1 cos theta_0 dot(phi)^2 - I_3 omega_3 dot(phi) + M g d = 0 $
  です。$I_1 cos theta_0 = 1.25 times 10^(-3)$、$I_3 omega_3 = 0.10$、$M g d = 0.50 times 9.8 times 0.050 = 0.245$ を入れると
  $ dot(phi) = (0.10 plus.minus sqrt(0.010 - 4 times 1.25 times 10^(-3) times 0.245)) / (2 times 1.25 times 10^(-3)) approx (0.10 plus.minus 0.093675) / (2.5 times 10^(-3)) $
  です。遅いほうは $dot(phi) approx 2.53$~rad/s、速いほうは $dot(phi) approx 77.5$~rad/s です。

  遅いほうを、第7巻の歳差運動の角速度 $M g d \/ (I_3 omega_3) = 0.245 \/ 0.10 = 2.45$~rad/s と比べると、違いは約3%です。$x = 4 I_1 M g d cos theta_0 \/ (I_3 omega_3)^2 = 0.1225$ が1より十分小さく、根号を $sqrt(1 - x) approx 1 - x \/ 2$ と近似したときの誤差が小さいからです。

  こまが十分速く回っているほど、違いは小さくなります。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #strong[(3)]　鉛直に立って回るときは $p_phi = p_psi$ なので
  $ U_"eff" (theta) = p_psi^2 (1 - cos theta)^2 / (2 I_1 sin^2 theta) + M g d cos theta $
  です。2倍角の公式 $1 - cos theta = 2 sin^2 (theta \/ 2)$、$sin theta = 2 sin(theta \/ 2) cos(theta \/ 2)$ を使うと
  $ (1 - cos theta)^2 / (sin^2 theta) = (4 sin^4 (theta \/ 2)) / (4 sin^2 (theta \/ 2) cos^2 (theta \/ 2)) = tan^2 (theta \/ 2) approx theta^2 / 4 $
  です。$cos theta approx 1 - theta^2 \/ 2$ と合わせて
  $ U_"eff" approx M g d + 1 / 2 (p_psi^2 / (4 I_1) - M g d) theta^2 $
  です。$theta^2$ の係数が正なら、谷の底だと判断できます。$p_psi = I_3 omega_3$ から
  $ omega_3 > (2 sqrt(I_1 M g d)) / I_3 = (2 sqrt(2.5 times 10^(-3) times 0.245)) / (1.0 times 10^(-3)) approx 49.5 "rad/s" $
  です。等号の場合は2次まででは判定できません（確認問題9.3）。$omega_3 = 100$~rad/s は境目より大きいので、安定です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　はなした傾きを $theta_upright(s)$ とします。はじめ $dot(phi) = 0$ なので $p_phi = p_psi cos theta_upright(s)$ で
  $ dot(phi) = (p_psi (cos theta_upright(s) - cos theta)) / (I_1 sin^2 theta) $
  です。手を放した瞬間は $dot(phi)=0$。第9節ステップ6の傾きの式に入れると
  $ I_1 dot.double(theta) = M g d sin theta_upright(s) > 0. $
  $dot(theta)=0$ から傾きが増すので、ここが傾きの小さいほうの折り返し点です。

  $theta>theta_upright(s)$ では $cos theta_upright(s)-cos theta>0$。軸の先は同じ向きに進み、最も高い点に戻るたびに $dot(theta)=dot(phi)=0$ で一瞬止まります。軌跡はそこでとがります（図9.3(c)）。
  ]
]
