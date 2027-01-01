#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [固有方程式と連立方程式から固有値と固有ベクトルを求め、その意味を線形変換で説明すること。固有ベクトルを並べた $P$ で対角化し、対角行列になる理由を説明して、行列の何乗を計算すること。トレースと行列式が固有値の和と積で、基底によらないことを示すこと。固有値が重なるとき、1次独立な固有ベクトルの数で対角化できるかどうかが決まることを説明すること。], back: [第1節（ステップ1〜4、固有値と固有ベクトルの定義、図1.1）、第2節（ステップ1〜6、対角化とトレースの定義、図2.2、#study-ref("read-2")[解説例「2行2列の行列を対角化する」]、よくある誤解）])[
  #strong[(1)]　固有方程式は
  $ det mat(1 - lambda, 1; -2, 4 - lambda) = (1 - lambda)(4 - lambda) + 2 = lambda^2 - 5 lambda + 6 = (lambda - 2)(lambda - 3) = 0 $
  で、固有値は2と3です。$lambda = 2$ では、$A - 2 I$ の1行目 $(-1, 1)$ から $v_2 = v_1$ で、固有ベクトルは $(1, 1)$ です。

  $lambda = 3$ では、$A - 3 I$ の1行目 $(-2, 1)$ から $v_2 = 2 v_1$ で、$(1, 2)$ です。$(1, 1)$ の向きのベクトルは、$A$ をかけても同じ直線の上にとどまって長さが2倍になり、$(1, 2)$ の向きのベクトルは3倍になります。

  #strong[(2)]　固有ベクトルを列に並べた $P$ は $det P = 2 - 1 = 1$ なので
  $ P = mat(1, 1; 1, 2), quad P^(-1) = mat(2, -1; -1, 1) $
  です。$A P$ の列は $A (1, 1) = (2, 2)$ と $A (1, 2) = (3, 6)$ なので
  $ P^(-1) A P = mat(2, -1; -1, 1) mat(2, 3; 2, 6) = mat(4 - 2, 6 - 6; -2 + 2, -3 + 6) = mat(2, 0; 0, 3) $
  で、対角行列になります。固有ベクトル $bold(v)_1$、$bold(v)_2$（固有値 $lambda_1 = 2$、$lambda_2 = 3$）を列に並べると、$A P$ の $i$ 列目は $A bold(v)_i = lambda_i bold(v)_i$ で、$P$ の $i$ 列目の $lambda_i$ 倍です。

  これは、対角に $lambda_1$、$lambda_2$ が並ぶ行列 $D$ を使った $P D$ の $i$ 列目と同じなので $A P = P D$ で、左から $P^(-1)$ をかけて $P^(-1) A P = D$ になります。

  #strong[(3)]　$A = P D P^(-1)$ なので
  $ A^n = P mat(2^n, 0; 0, 3^n) P^(-1) = mat(2^n, 3^n; 2^n, 2 dot 3^n) mat(2, -1; -1, 1) = mat(2^(n + 1) - 3^n, -2^n + 3^n; 2^(n + 1) - 2 dot 3^n, -2^n + 2 dot 3^n) $
  です。$n = 1$ では、1行目が $(4 - 3, space -2 + 3) = (1, 1)$、2行目が $(4 - 6, space -2 + 6) = (-2, 4)$ で、$A$ に戻ります。

  #strong[(4)]　トレースと行列式は
  $ op("tr") A = 1 + 4 = 5 = 2 + 3, quad det A = 4 - 1 times (-2) = 6 = 2 times 3 $
  で、固有値の和と積に等しくなっています。一般に、行列の積のトレースは、かける順番によりません。
  $ op("tr")(X Y) = sum_i sum_k x_(i k) y_(k i) = op("tr")(Y X) $
  なので
  $ op("tr")(Q^(-1) A Q) = op("tr")((A Q) Q^(-1)) = op("tr") A $
  です。行列式は、積の行列式が行列式の積になることと $det Q^(-1) det Q = det I = 1$ から
  $ det(Q^(-1) A Q) = det Q^(-1) det A det Q = det A $
  です。

  #strong[(5)]　$B$ の固有方程式は
  $ det mat(3 - lambda, 1; -1, 1 - lambda) = (3 - lambda)(1 - lambda) + 1 = lambda^2 - 4 lambda + 4 = (lambda - 2)^2 = 0 $
  で、固有値は2だけ（2つが重なる）です。$B - 2 I$ の行は $(1, 1)$、$(-1, -1)$ なので、式は $v_1 + v_2 = 0$ だけで、固有ベクトルは $(1, -1)$ の向きしかありません。

  1次独立な固有ベクトルが1つしかなく、2つそろわないので、$B$ は対角化できません。固有値が同じく2だけで対角化できる行列には、たとえば $2 I$ があります。

  $2 I$ では、どのベクトルも固有値2の固有ベクトルなので、1次独立な固有ベクトルが2つとれます（はじめから対角の形です）。

  固有値の重なりは同じでも、重なった固有値の固有ベクトルが、$B$ では1つ、$2 I$ では2つあることが違います。
]

#answer("out2", [2], kind: [到達テスト], aim: [実対称行列の固有ベクトルの直交を、内積の性質から示すこと。縮退した固有値の固有ベクトルを、グラム-シュミットの直交化で直交するように選び、直交行列で対角化すること。], back: [第3節（ステップ1〜6、定理「実対称行列の対角化」、固有値の縮退の定義、よくある誤解）])[
  #strong[(1)]　$A bold(v)_1 = lambda_1 bold(v)_1$、$A bold(v)_2 = lambda_2 bold(v)_2$、$lambda_1 != lambda_2$ とします。$A^upright(T) = A$ なので
  $ (A bold(v)_1) dot bold(v)_2 = bold(v)_1^upright(T) A^upright(T) bold(v)_2 = bold(v)_1^upright(T) A bold(v)_2 = bold(v)_1 dot (A bold(v)_2) $
  です。左辺は $lambda_1 bold(v)_1 dot bold(v)_2$、右辺は $lambda_2 bold(v)_1 dot bold(v)_2$ なので、$(lambda_1 - lambda_2) bold(v)_1 dot bold(v)_2 = 0$ で、$lambda_1 != lambda_2$ から $bold(v)_1 dot bold(v)_2 = 0$ です。

  #strong[(2)]　固有方程式をサラスの方法で計算すると $det(J - lambda I) = -lambda^3 + 6 lambda^2 = -lambda^2 (lambda - 6)$ で、固有値は6と、2重に縮退した0です（$op("tr") J = 6 = 6 + 0 + 0$ とも合います）。$J$ の1行目と2行目は $(1, 1, 2)$、3行目は $(2, 2, 4)$ なので、どの $bold(v)$ でも $J bold(v) = (v_1 + v_2 + 2 v_3)(1, 1, 2)$ です。$J (1, 1, 2) = 6 (1, 1, 2)$ なので、固有値6の固有ベクトルは $(1, 1, 2)$ です。$v_1 + v_2 + 2 v_3 = 0$ を満たすベクトルでは $J bold(v) = bold(0)$ なので、固有値0の固有ベクトルは、この平面いっぱいにあります。この平面から、まず $(1, -1, 0)$ を選び、平面の別のベクトル $(2, 0, -1)$ から $(1, -1, 0)$ の向きの部分を引くと
  $ (2, 0, -1) - 2 / 2 (1, -1, 0) = (1, 1, -1) $
  です。$(1, 1, 2)$、$(1, -1, 0)$、$(1, 1, -1)$ は、どの2つの内積も0です。

  #strong[(3)]　長さは $sqrt(6)$、$sqrt(2)$、$sqrt(3)$ なので
  $ Q = mat(1 \/ sqrt(6), 1 \/ sqrt(2), 1 \/ sqrt(3); 1 \/ sqrt(6), -1 \/ sqrt(2), 1 \/ sqrt(3); 2 \/ sqrt(6), 0, -1 \/ sqrt(3)) $
  で、$Q^upright(T) J Q$ は、対角に6、0、0が並ぶ対角行列です。
]

#answer("out3", [3], kind: [到達テスト], aim: [エルミート行列を見分け、$chevron.l bold(z), A bold(z) chevron.r$ と固有値が実数であることを示すこと。固有ベクトルの直交を確かめ、ユニタリ行列で対角化すること。回転行列が円運動の基底で対角になることと、その固有値の意味を説明すること。], back: [第3節（ステップ2）、第4節（ステップ1〜6、エルミート行列の定義、#study-ref("read-5")[解説例「確かめの行列を、ユニタリ行列で対角化する」]、図4.1、手が止まりやすいところ）])[
  #strong[(1)]　$H$ を転置すると、1行目が $(1, -ii)$、2行目が $(ii, 1)$ で、共役をとると $H$ に戻るので、エルミート行列です。一般に、エルミート行列 $A$ では $A^dagger = A$ なので、エルミート共役の性質と、入れかえると共役になることから
  $ chevron.l bold(z), A bold(z) chevron.r = chevron.l A^dagger bold(z), bold(z) chevron.r = chevron.l A bold(z), bold(z) chevron.r = overline(chevron.l bold(z)\, A bold(z) chevron.r) $
  で、$chevron.l bold(z), A bold(z) chevron.r$ は実数です。$A bold(v) = lambda bold(v)$（$bold(v) != bold(0)$）なら、右のベクトルの数倍はそのまま外に出るので $chevron.l bold(v), A bold(v) chevron.r = lambda chevron.l bold(v), bold(v) chevron.r$ で、$chevron.l bold(v), bold(v) chevron.r$ は正の実数です。

  したがって、$lambda = chevron.l bold(v), A bold(v) chevron.r \/ chevron.l bold(v), bold(v) chevron.r$ は実数です。成分がすべて実数のエルミート行列は実対称行列なので、実対称行列の固有値も実数です。

  #strong[(2)]　固有方程式は
  $ (1 - lambda)^2 - ii (-ii) = (1 - lambda)^2 - 1 = 0 $
  で、固有値は0と2です。$H (1, ii) = (1 + ii^2, space -ii + ii) = (0, 0)$ なので、$(1, ii)$ は固有値0の固有ベクトルです。$lambda = 2$ では、$H - 2 I$ の1行目 $(-1, ii)$ から $v_1 = ii v_2$ で、$(ii, 1)$ に $-ii$ をかけた $(1, -ii)$ が固有ベクトルです。2つのエルミート内積は
  $ chevron.l (1, ii), (1, -ii) chevron.r = overline(1) dot 1 + overline(ii) dot (-ii) = 1 + (-ii)(-ii) = 0 $
  で、直交しています。どちらも長さ $sqrt(2)$ なので
  $ U = 1 / sqrt(2) mat(1, 1; ii, -ii), quad U^dagger = 1 / sqrt(2) mat(1, -ii; 1, ii), quad U^dagger H U = mat(0, 0; 0, 2) $
  です（$H U$ の列は $bold(0)$ と $2 (1, -ii) \/ sqrt(2)$ です）。

  #strong[(3)]　回転行列をかけると
  $ R(theta)(1, ii) = (cos theta - ii sin theta, space sin theta + ii cos theta) = upright(e)^(-ii theta) (1, ii) $
  です（2つ目の成分が $ii (cos theta - ii sin theta)$ に等しいからです）。

  同じように
  $ R(theta)(1, -ii) = (cos theta + ii sin theta, space sin theta - ii cos theta) = upright(e)^(ii theta) (1, -ii) $
  です。$U$ の2つの列は $R(theta)$ の固有ベクトル（固有値 $upright(e)^(-ii theta)$ と $upright(e)^(ii theta)$）なので、(2) の $U^dagger H U$ と同じように
  $ U^dagger R(theta) U = mat(upright(e)^(-ii theta), 0; 0, upright(e)^(ii theta)) $
  で、円運動の基底では、回転は対角になります。

  複素振幅 $(1, ii)$ の動きは $op("Re")[(1, ii) upright(e)^(-ii omega t)] = (cos omega t, sin omega t)$ で、反時計回りの円運動です。この運動を角 $theta$ だけ回すと、同じ円の上を同じ向きに回る動きのままで、出発点が $theta$ だけ先へ進みます。

  これは時間を $theta \/ omega$ だけ進めたことと同じで、複素振幅は $upright(e)^(-ii omega (theta \/ omega)) = upright(e)^(-ii theta)$ 倍になります。そのため、$(1, ii)$ は $R(theta)$ の固有ベクトルで、固有値は $upright(e)^(-ii theta)$ です。
]

#answer("out4", [4], kind: [到達テスト], aim: [まざった項を半分ずつ分けて2次形式を実対称行列で書き、主軸変換で2乗の和に直して、主軸が直交することを確かめること。固有値の符号で正定値を判定すること。ポテンシャルエネルギーから力を求め、行列が対称になる理由と、つり合いの安定の条件を説明すること。], back: [第5節（ステップ1〜5、2次形式・主軸変換・正定値の定義、図5.1・5.2、よくある誤解、手が止まりやすいところ）])[
  #strong[(1)]　$x y$ の係数4を半分ずつ分けて
  $ A = mat(2, 2; 2, -1) $
  です。固有方程式は $lambda^2 - lambda - 6 = (lambda - 3)(lambda + 2) = 0$ で、固有値は3と $-2$ です。$lambda = 3$ では $A - 3 I$ の1行目 $(-1, 2)$ から $(2, 1)$、$lambda = -2$ では $A + 2 I$ の1行目 $(4, 2)$ から $(-1, 2)$ です。

  主軸は $(2, 1)$ と $(-1, 2)$ の向きで、内積が $-2 + 2 = 0$ なので直交しています。新しい座標は
  $ x' = (2 x + y) / sqrt(5), quad y' = (-x + 2 y) / sqrt(5), quad q = 3 x'^2 - 2 y'^2 $
  です。確かめると
  $ 3 / 5 (2 x + y)^2 - 2 / 5 (-x + 2 y)^2 = (10 x^2 + 20 x y - 5 y^2) / 5 = 2 x^2 + 4 x y - y^2 $
  です。

  #strong[(2)]　固有値 $-2$ が負なので、正定値ではありません（$det A = -2 - 4 = -6 < 0$ からもわかります）。たとえば $(x, y) = (0, 1)$ で $q = -1 < 0$ です。

  #strong[(3)]　$partial U \/ partial x_1 = 3 x_1 - x_2$、$partial U \/ partial x_2 = -x_1 + s x_2$ なので
  $ bold(F) = -mat(3, -1; -1, s) bold(x) $
  です。$A$ の1行2列は $partial^2 U \/ (partial x_2 partial x_1)$、2行1列は $partial^2 U \/ (partial x_1 partial x_2)$ で、偏微分の順序は入れかえられるので等しくなります。

  つまり、力がポテンシャルエネルギーから導かれる保存力なので、$partial F_1 \/ partial x_2 = partial F_2 \/ partial x_1$ となり、$A$ は対称です。つり合いが安定なのは $A$ が正定値のときで、$3 > 0$ と $det A = 3 s - 1 > 0$ から、$s > 1 \/ 3$ です。
]

#answer("out5", [5], kind: [到達テスト], aim: [連立線形微分方程式を、固有ベクトルの向きに分けて解き、初期条件に合わせること。級数で定めた行列の指数関数を対角化から求め、$upright(e)^(A t) bold(x)(0)$ が解になることを確かめること。2階の方程式を1階の連立方程式に直し、複素数の固有値から、減衰しながら振動するふるまいを読み取ること。], back: [第6節（ステップ1〜5、連立線形微分方程式と行列の指数関数の定義、#study-ref("read-7")[解説例「2つの温度は、平均に近づく」]、よくある誤解）])[
  #strong[(1)]　行列 $A$ は1行目が $(-1, 2)$、2行目が $(2, -1)$ で、固有方程式は $(-1 - lambda)^2 - 4 = 0$ で、固有値は1と $-3$ です。$lambda = 1$ では $A - I$ の1行目 $(-2, 2)$ から $(1, 1)$、$lambda = -3$ では $A + 3 I$ の1行目 $(2, 2)$ から $(1, -1)$ です。$bold(x) = c_1 upright(e)^t (1, 1) + c_2 upright(e)^(-3 t) (1, -1)$ で、$t = 0$ で $c_1 + c_2 = 2$、$c_1 - c_2 = 0$ から $c_1 = c_2 = 1$ なので
  $ x_1 = upright(e)^t + upright(e)^(-3 t), quad x_2 = upright(e)^t - upright(e)^(-3 t) $
  です。

  #strong[(2)]　固有ベクトルを列に並べた $P$（1行目が $(1, 1)$、2行目が $(1, -1)$）を使うと、$P^(-1) = P \/ 2$ なので
  $ upright(e)^(A t) = P mat(upright(e)^t, 0; 0, upright(e)^(-3 t)) P^(-1) = 1 / 2 mat(upright(e)^t + upright(e)^(-3 t), upright(e)^t - upright(e)^(-3 t); upright(e)^t - upright(e)^(-3 t), upright(e)^t + upright(e)^(-3 t)) $
  です。級数の各項で $(A t)^k = P (D t)^k P^(-1)$（$D$ は対角に $1$、$-3$ が並ぶ行列）となるので、級数の和も $P upright(e)^(D t) P^(-1)$ になり、$upright(e)^(D t)$ は対角に $upright(e)^t$、$upright(e)^(-3 t)$ が並ぶ行列です。

  これを $bold(x)(0) = (2, 0)$ にかけると、1行目は $upright(e)^t + upright(e)^(-3 t)$、2行目は $upright(e)^t - upright(e)^(-3 t)$ で、(1) の答えに一致します。

  #strong[(3)]　$x' = v$、$v' = -5 x - 2 v$ なので、行列は1行目が $(0, 1)$、2行目が $(-5, -2)$ です。固有方程式は
  $ lambda^2 + 2 lambda + 5 = 0, quad lambda = -1 plus.minus 2 ii $
  です。それぞれの固有ベクトルの向きの成分には、時刻$t$に応じて次の数をかけます。
  $ upright(e)^(lambda t) = upright(e)^(-t) (cos 2 t plus.minus ii sin 2 t) $
  固有値の実部が$-1$なので振れ幅は$upright(e)^(-t)$に比例して小さくなり、虚部が$plus.minus 2$なので角振動数2で振動します。$x(t)$は$upright(e)^(-t) (a cos 2 t + b sin 2 t)$の形の減衰振動です。
]

#answer("out6", [6], kind: [到達テスト], aim: [連成振動の基準振動の形と角振動数を固有値から求めること。基準座標で運動方程式とエネルギーがばらばらになることを示すこと。うなりで、エネルギーが移るのはおもりどうしの間で、基準座標どうしの間ではないことを説明すること。質量が違うときの基準振動を $det(K - omega^2 M) = 0$ から求め、質量をかけた内積で直交することと、その内積で取り出した基準座標が重心になることを確かめること。], back: [第7節（ステップ1〜4、基準振動・うなりの定義、図7.2）、第8節（ステップ1〜4、基準座標の定義、#study-ref("read-8")[解説例「うなりのとき、エネルギーはどこを流れるか」]、#study-ref("read-9")[解説例「ばねでつながれた2つの原子」]、図8.1・#study-ref("fig-8.2")[図8.2]、よくある誤解）])[
  #strong[(1)]　おもり1は、壁のばねから $-k x_1$、真ん中のばねから $-k_"c" (x_1 - x_2)$ の力を受けるので、$m x''_1 = -(k + k_"c") x_1 + k_"c" x_2$ です。おもり2も同じように $m x''_2 = k_"c" x_1 - (k + k_"c") x_2$ なので、$bold(x)'' = -B bold(x)$ の $B$ は
  $ B = 1 / m mat(k + k_"c", -k_"c"; -k_"c", k + k_"c") $
  です。$B$ を $(1, 1)$ と $(1, -1)$ にかけると
  $ B vec(1, 1) = k / m vec(1, 1), quad B vec(1, -1) = (k + 2 k_"c") / m vec(1, -1) $
  なので、固有値は $k \/ m$ と $(k + 2 k_"c") \/ m$ です。基準振動は、$(1, 1)$（同じ向きにずれ、真ん中のばねは伸びない）が角振動数 $omega_1 = sqrt(k \/ m)$、$(1, -1)$（逆向きにずれる）が $omega_2 = sqrt((k + 2 k_"c") \/ m)$ です。

  #strong[(2)]　基準座標は
  $ q_1 = (x_1 + x_2) / sqrt(2), quad q_2 = (x_1 - x_2) / sqrt(2) $
  です。運動方程式を足したり引いたりすると
  $ m (x_1 + x_2)'' = -k (x_1 + x_2), quad m (x_1 - x_2)'' = -(k + 2 k_"c")(x_1 - x_2) $
  なので、$q''_1 = -omega_1^2 q_1$、$q''_2 = -omega_2^2 q_2$ です。また、$x_1^2 + x_2^2 = q_1^2 + q_2^2$、$(x_1 - x_2)^2 = 2 q_2^2$ です。運動エネルギーを $T$ と書く（$K$ はばねの行列に使うため）と
  $ T = m / 2 (x'^2_1 + x'^2_2) = m / 2 (q'^2_1 + q'^2_2) $
  $ U = 1 / 2 (k x_1^2 + k_"c" (x_1 - x_2)^2 + k x_2^2) = m / 2 (omega_1^2 q_1^2 + omega_2^2 q_2^2) $
  で、全体のエネルギーは、基準座標ごとの単振動のエネルギーの和です。
  $ E = m / 2 (q'^2_1 + omega_1^2 q_1^2) + m / 2 (q'^2_2 + omega_2^2 q_2^2) $

  #strong[(3)]　はじめは $bold(x)(0) = (a, 0)$、$bold(x)'(0) = bold(0)$ なので、$q_1(0) = q_2(0) = a \/ sqrt(2)$、$q'_1(0) = q'_2(0) = 0$ で
  $ q_1 = a / sqrt(2) cos omega_1 t, quad q_2 = a / sqrt(2) cos omega_2 t $
  です。$x_1 = (q_1 + q_2) \/ sqrt(2)$ に入れ、加法定理で和を積に直すと
  $ x_1 = a / 2 (cos omega_1 t + cos omega_2 t) = a cos((omega_2 - omega_1) / 2 t) cos((omega_1 + omega_2) / 2 t) $
  です。$k_"c"$ が小さいので $omega_2 - omega_1$ は $omega_1$ よりずっと小さく、おもり1は速く振動しながら、振れ幅 $a abs(cos((omega_2 - omega_1) t \/ 2))$ がゆっくり変わります。

  振れ幅がはじめて0になるのは、$(omega_2 - omega_1) t \/ 2 = pi \/ 2$ の
  $ t = pi / (omega_2 - omega_1) = pi / (0.5 "rad/s") approx 6.3 "s" $
  のときです。そのとき、おもり1のエネルギーはおもり2へ移っています。一方、$q_1$、$q_2$ の振れ幅は変わらないので、2つの基準座標のエネルギーは、どちらもはじめと同じです。

  #strong[(4)]　$m x''_1 = k (x_2 - x_1)$、$3 m x''_2 = -k (x_2 - x_1)$ なので
  $ M = mat(m, 0; 0, 3 m), quad K = k mat(1, -1; -1, 1) $
  です。$det(K - omega^2 M) = (k - m omega^2)(k - 3 m omega^2) - k^2 = m omega^2 (3 m omega^2 - 4 k)$ なので、角振動数は $omega = 0$ と
  $ omega = sqrt((4 k) / (3 m)) $
  です。これは、換算質量 $mu = m dot 3 m \/ (m + 3 m) = 3 m \/ 4$ を使った $sqrt(k \/ mu)$ と同じです。

  #strong[(5)]　$omega = 0$ では $(1, 1)$ です。$omega^2 = 4 k \/ (3 m)$ では、$(K - omega^2 M) bold(v) = bold(0)$ の1行目が
  $ (k - (4 k) / 3) v_1 - k v_2 = 0 $
  なので $v_2 = -v_1 \/ 3$ で、形は $(3, -1)$ です。質量をかけた内積は
  $ chevron.l (1, 1), (3, -1) chevron.r_m = m dot 1 dot 3 + 3 m dot 1 dot (-1) = 0 $
  で、直交しています。$(1, 1)$ の基準座標は
  $ q_1 = (chevron.l (1, 1), bold(x) chevron.r_m) / (chevron.l (1, 1), (1, 1) chevron.r_m) = (m x_1 + 3 m x_2) / (m + 3 m) $
  で、重心の位置そのものです。
]

#answer("out7", [7], kind: [到達テスト], aim: [おもりの列の基準振動が正弦関数の形になることを、加法定理と端の条件から導くこと。運動方程式から分散関係を導いて角振動数を計算し、最も角振動数の大きい形と、波長が長いときのふるまいを読み取ること。輪の列の基準振動の直交を、等比級数で示すこと。], back: [第9節（ステップ1〜6、格子振動の基準振動・分散関係の定義、図9.1・9.2、よくある誤解）])[
  #strong[(1)]　加法定理から $sin(n theta + theta) + sin(n theta - theta) = 2 sin n theta cos theta$ なので
  $ x_(n + 1) - 2 x_n + x_(n - 1) = -2 (1 - cos theta) sin n theta = -4 sin^2 theta / 2 dot x_n $
  です。左の壁の条件 $x_0 = 0$ は、$sin 0 = 0$ なのでいつも成り立ちます。右の壁の条件 $x_(N + 1) = 0$ から $sin (N + 1) theta = 0$ で
  $ theta = (j pi) / (N + 1) quad (j = 1, 2, dots, N) $
  です。運動方程式 $m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1))$ に $x_n = sin n theta cos omega t$ を入れると、左辺は $-m omega^2 x_n$、右辺は $-4 k sin^2 (theta \/ 2) x_n$ なので
  $ omega^2 = (4 k) / m sin^2 theta / 2, quad omega = 2 sqrt(k / m) sin theta / 2 $
  です（分散関係）。

  #strong[(2)]　$theta_j = j pi \/ 6$ なので、$omega_j \/ sqrt(k \/ m) = 2 sin(theta_j \/ 2)$ は
  $ 2 sin 15 degree = 0.518, quad 2 sin 30 degree = 1, quad 2 sin 45 degree = 1.414 $
  $ 2 sin 60 degree = 1.732, quad 2 sin 75 degree = 1.932 $
  です。最も大きい $j = 5$（$theta = 150 degree$）の形は、$sin(150 degree n)$ から $(0.5, -0.866, 1, -0.866, 0.5)$ で、隣どうしのおもりが逆向きに動きます。また、$theta$ が小さいときは $sin(theta \/ 2) approx theta \/ 2$ なので、$omega approx sqrt(k \/ m) theta$ です。

  角振動数は $theta$ に比例し、波長 $lambda = 2 pi a \/ theta$（$a$ はおもりの間隔）に反比例します。

  #strong[(3)]　$j != l$ のとき、$r = upright(e)^(ii (theta_l - theta_j))$ とおくと
  $ chevron.l bold(e)_j, bold(e)_l chevron.r = sum_(n = 1)^N upright(e)^(-ii n theta_j) upright(e)^(ii n theta_l) = sum_(n = 1)^N r^n = r (1 - r^N) / (1 - r) $
  です。$r^N = upright(e)^(2 pi ii (l - j)) = 1$ で、$j$、$l$ は $0$ から $N - 1$ までの違う整数なので、$l - j$ は $N$ の倍数ではなく、$r != 1$ です。したがって、内積は0です。
]

#answer("out8", [8], kind: [到達テスト], aim: [周期的な力を基準振動の形に分け、基準座標ごとの強制振動を重ね合わせること。押されたおもりが止まる角振動数を求め、力のつり合いで確かめること。力と基準振動の形の内積から、どの基準振動が共鳴するかを判定すること。], back: [第10節（ステップ1〜4、連成系の共鳴の定義、#study-ref("read-12")[解説例「おもり1だけを押す」]、図10.1、よくある誤解）])[
  #strong[(1)]　基準振動の形は $bold(u)_1 = (1, 1) \/ sqrt(2)$（$omega_1^2 = k \/ m$）と $bold(u)_2 = (1, -1) \/ sqrt(2)$（$omega_2^2 = (k + 2 k_"c") \/ m$）です（真ん中のばねが伸びない動きと、伸び縮みする動きです）。$bold(u)_1 dot bold(F) = bold(u)_2 dot bold(F) = F_0 \/ sqrt(2)$ なので
  $ q''_1 = -omega_1^2 q_1 + F_0 / (sqrt(2) m) cos omega t, quad q''_2 = -omega_2^2 q_2 + F_0 / (sqrt(2) m) cos omega t $
  です。ごく小さい抵抗で自由な振動が消えたあとは $q_i = F_0 \/ (sqrt(2) m (omega_i^2 - omega^2)) cos omega t$ で、$bold(x) = q_1 bold(u)_1 + q_2 bold(u)_2$ から、振幅は
  $ x_1 : F_0 / (2 m) (1 / (omega_1^2 - omega^2) + 1 / (omega_2^2 - omega^2)), quad x_2 : F_0 / (2 m) (1 / (omega_1^2 - omega^2) - 1 / (omega_2^2 - omega^2)) $
  です。

  #strong[(2)]　$x_1$ の振幅のかっこの中を通分すると、分子は $omega_1^2 + omega_2^2 - 2 omega^2$ になります。これが0になるのは、$omega^2 = (omega_1^2 + omega_2^2) \/ 2 = (k + k_"c") \/ m$ のときです。そのとき、$omega_1^2 - omega^2 = -k_"c" \/ m$、$omega_2^2 - omega^2 = k_"c" \/ m$ なので
  $ x_2 = F_0 / (2 m) (-m / k_"c" - m / k_"c") cos omega t = -F_0 / k_"c" cos omega t $
  です。このとき、おもり1にはたらく力は、左のばねからの $-k x_1 = 0$ と、真ん中のばねからの $k_"c" (x_2 - x_1) = -F_0 cos omega t$ と、外からの $F_0 cos omega t$ で、和は0です。力がつり合っているので、おもり1は動きません。

  #strong[(3)]　$bold(F) = (F_0, -F_0)$ では、$bold(u)_1 dot bold(F) = 0$、$bold(u)_2 dot bold(F) = sqrt(2) F_0$ です。$q_1$ はまったく押されないので、共鳴は $q_2$ の角振動数 $omega_2 = sqrt((k + 2 k_"c") \/ m)$ だけで起こります。2つが同じ向きに動く基準振動は、逆向きの力では仕事をされず、ゆさぶられません。
]
