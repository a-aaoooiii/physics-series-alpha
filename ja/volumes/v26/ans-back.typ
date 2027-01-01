#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [2階の項の係数から型を決め、双曲型で形を運ぶ直線を求めること。端の物理の状況を条件の式に書くこと。型と、解を決める条件の与え方の結びつきを、言葉で説明すること。], back: [第1節（ステップ1〜4、定義、図1.1、#study-ref("read-3")[解説例「ラプラス方程式に初めの条件を与えると」]、よくある誤解）])[
  #strong[(1)]　順に双曲型、放物型、楕円型です。$u_(t t) = 4 u_(x x)$ は、$4 u_(x x) - u_(t t) = 0$ と書くと $A = 4$、$B = 0$、$C = -1$ で、$B^2 - A C = 4 > 0$ なので双曲型です。$u = F(alpha x + beta t)$ を入れると $4 alpha^2 - beta^2 = 0$ なので $beta = plus.minus 2 alpha$ で、形を運ぶ直線は $x + 2 t = thick "一定"$ と $x - 2 t = thick "一定"$ です（速さ2で左右に運ばれる）。

  $u_t = u_(x x) + u$ は、2階の項が $u_(x x)$ だけなので $A = 1$、$B = C = 0$ で、$B^2 - A C = 0$、放物型です。$u_(x x) + 2 u_(y y) = 0$ は $A = 1$、$B = 0$、$C = 2$ で、$B^2 - A C = -2 < 0$、楕円型です。

  #strong[(2)]　左端はディリクレ条件、右端はノイマン条件です。左端で温度を指定するので $u(0,t)=U_"A"$ です。右端では熱の流れが0なので $(partial u \/ partial x)(L,t)=0$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　波動方程式は時刻について2階で、初めの形と速さを決めると、その先が決まります（運動方程式と同じ）。双曲型なので、影響は形を運ぶ直線にそって有限の速さで伝わり、ある時刻の値は、それより前の条件だけで決まります。ラプラス方程式は楕円型で、時刻がなく、影響を運ぶ実数の向きがありません。領域のどの点の値も、境界の全体の値から決まります。境界の一部で値と傾きの両方を与えると、条件のわずかな違いで解が大きく変わってしまい、閉じた境界の全体で両方を与えると、一意性から、たいてい条件どうしが食い違います。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [断熱の端（ノイマン条件）と 0 ℃ の端（ディリクレ条件）がまざった棒で、変数分離の手順をたどり、形の直交性から係数を求めること。時定数が長さの2乗で決まることを、鏡に映す考えで説明すること。], back: [第2節（ステップ1〜6、#study-ref("read-5")[解説例「一様に熱した棒の両端を冷やす」]、確認問題2.2）])[
  #strong[(1)]　$u = X(x) g(t)$ とおくと、第2節と同じく $X'' = -k^2 X$ と $g' = -D k^2 g$ に分かれます。$X = A cos k x + B sin k x$ では、左端の条件 $X'(0) = B k = 0$ から $B = 0$ です。右端の条件 $X(L) = A cos k L = 0$ から、0でない解は
  $ k_n = ((2 n - 1) pi) / (2 L) quad (n = 1, 2, dots), quad X = cos k_n x $
  です。分離定数が正なら $X = A cosh mu x + B sinh mu x$ で、$X'(0) = 0$ から $B = 0$、$X(L) = 0$ から $A = 0$ です（$cosh mu L > 0$）。0なら $X = A + B x$ で、同じように $A = B = 0$ です。

  どちらも0でない解がありません。積の形の解は $cos(k_n x) dot ee^(-D k_n^2 t)$ の定数倍です。

  #let continuation = [

  #colbreak()
  #strong[到達テスト 2　解答の続き]
  ]
  #show block.where(sticky: true): it => { continuation; it }

  #strong[(2)]　$n != m$ では、積を和に直して
  $ integral_0^L cos k_n x cos k_m x dif x = 1 / 2 [(sin((k_n - k_m) x)) / (k_n - k_m) + (sin((k_n + k_m) x)) / (k_n + k_m)]_0^L = 0 $
  です（$(k_n - k_m) L = (n - m) pi$、$(k_n + k_m) L = (n + m - 1) pi$ で、どちらも $sin$ が0）。$n = m$ では $L \/ 2$ です。初めの温度を $U_0 = sum b_n cos k_n x$ と書きます。(3) のように左端で折り返すと、長さ $2 L$ で両端が0の棒の $sin$ の級数になるので、この形で書けます。$cos k_m x$ をかけて積分すると
  $ b_n = 2 / L integral_0^L U_0 cos k_n x dif x = (2 U_0) / (k_n L) sin k_n L = (4 U_0 (-1)^(n + 1)) / ((2 n - 1) pi) $
  です（$sin k_n L = sin((2 n - 1) pi \/ 2) = (-1)^(n + 1)$）。したがって
  $ u(x, t) = (4 U_0) / pi sum_(n = 1)^infinity (-1)^(n + 1) / (2 n - 1) cos ((2 n - 1) pi x) / (2 L) dot ee^(-(2 n - 1)^2 pi^2 D t \/ (4 L^2)) $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　いちばん長い時定数は $n = 1$ の $1 \/ (D k_1^2) = 4 L^2 \/ (pi^2 D) = 4 tau_1$ です。棒を、断熱した左端に置いた鏡に映して、$-L <= x <= L$ の長さ $2 L$ の棒を考えます。両端を 0 ℃ に保ち、初めの温度が左右対称なら、真ん中の $x = 0$ では温度の傾きが0で、断熱した端と同じです。長さ $2 L$ の棒の時定数は $(2 L)^2 \/ (pi^2 D)$ なので、4倍になります。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [熱核との畳み込みで解を書き、置換で積分の形を整えること。長い時間では、初めの温度の積分と熱核の積で近似できることを、$x$ の側と $k$ の側の両方から説明すること。], back: [第3節（ステップ1〜6、定義、式を読む、確認問題3.2）])[
  #strong[(1)]　熱核との畳み込みで
  $ u(x, t) = U_0 integral_(-b)^b G(x - x', t) dif x' $
  です。$w = (x - x') \/ sqrt(4 D t)$ とおくと、$dif x' = -sqrt(4 D t) dif w$ で、$x' = -b$ は $w = (x + b) \/ sqrt(4 D t)$、$x' = b$ は $w = (x - b) \/ sqrt(4 D t)$ です。向きを入れかえて
  $ u(x, t) = U_0 / sqrt(pi) integral_((x - b) \/ sqrt(4 D t))^((x + b) \/ sqrt(4 D t)) ee^(-w^2) dif w $
  です。

  #strong[(2)]　$x = 0$ では積分は $-beta$ から $beta$（$beta = b \/ sqrt(4 D t)$）までです。$t >> b^2 \/ D$ では $beta << 1$ で、その範囲では $ee^(-w^2) approx 1$ なので、$u(0, t) approx (U_0 \/ sqrt(pi)) times 2 beta = 2 b U_0 \/ sqrt(4 pi D t)$ です。$2 b U_0$ は初めの温度の積分で、熱の総量に比例する量なので、長い時間のあとは、熱が1点に集めてあったのと同じ $2 b U_0 G(x, t)$ になる、という意味です。中央の温度は $1 \/ sqrt(t)$ に比例して下がります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　初めの温度の変換は
  $ tilde(f)(k) = integral_(-b)^b U_0 ee^(-ii k x) dif x = (2 U_0 sin k b) / k $
  です。$k=0$ では積分から $2b U_0$ です。$tilde(u) = tilde(f) ee^(-D k^2 t)$ なので、$t$ が大きいと、波数の大きさが $1 \/ sqrt(D t)$ より十分大きい成分は無視できます。残る小さい $k$ では $sin(k b) \/ k approx b$ なので、$tilde(u) approx 2 U_0 b ee^(-D k^2 t)$ で、これは $2 U_0 b G(x, t)$ の変換です。

  初めの形の細かい特徴（大きい $k$）から先に消え、ガウス関数の形だけが残るのです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [値をもつ辺が下の辺のときに、0になる辺に合わせて $sinh$ の向きを選ぶこと。辺から離れると番号の大きい形ほど速く小さくなることを数で確かめ、重ね合わせで別の問題の解を足すこと。], back: [第4節（ステップ1〜6、#study-ref("read-9")[解説例「上の辺だけ $V_0$ の正方形」]、確認問題4.1・4.2）])[
  #strong[(1)]　左右の辺で0なので、$x$ の形は $sin(n pi x \/ a)$ です。上の辺 $y = a$ で0になる $y$ の形は $sinh(n pi (a - y) \/ a)$ で、下の辺 $y = 0$ では $sinh(n pi)$ です。下の辺の値は $n = 1$ と $n = 3$ の $sin$ だけなので
  $ u = U_0 sin (pi x) / a (sinh(pi (a - y) \/ a)) / (sinh pi) + U_0 / 3 sin (3 pi x) / a (sinh(3 pi (a - y) \/ a)) / (sinh 3 pi) $
  です。

  #strong[(2)]　中心では $sin(pi \/ 2) = 1$、$sin(3 pi \/ 2) = -1$ なので
  $ u = U_0 ((sinh(pi \/ 2)) / (sinh pi) - 1 / 3 (sinh(3 pi \/ 2)) / (sinh 3 pi)) approx U_0 (0.1993 - 0.0030) approx 0.196 U_0 $
  です。2つめの項の $sinh$ の比は約 $ee^(-3 pi \/ 2) approx 0.009$ で、1つめの約 $ee^(-pi \/ 2) approx 0.2$ よりずっと小さくなります。2つめの形は波長が $1 \/ 3$ なので、辺からの距離に対して3倍速く小さくなるからです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　上の辺だけが $U_0$ の問題の解を重ね合わせます。その中心の値は、正方形を $90 degree$ ずつ回した4つの問題の和が $u = U_0$ になる対称性から $U_0 \/ 4$ です（第4節の#study-ref("read-9")[解説例「上の辺だけ $V_0$ の正方形」]）。したがって、$0.196 U_0 + 0.250 U_0 approx 0.446 U_0$ です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [極座標の変数分離で、1周でもとに戻る条件から $m$ が整数になることと、$r$ の部分の解を導くこと。円の上の値をフーリエ級数の形に直して、各項に $(r \/ a)^m$ をかけること。中心の値が平均になることを確かめ、円の外では $r^(-m)$ を選ぶこと。], back: [第5節（ステップ1〜6、#study-ref("read-10")[解説例「縦に2つに割った円筒」]、確認問題5.1・5.2）])[
  #strong[(1)]　$u = R(r) Phi(phi)$ を入れて $r^2 \/ (R Phi)$ をかけると $(r \/ R)(r R')' = -Phi'' \/ Phi$ で、左辺は $r$ だけ、右辺は $phi$ だけの関数なので、両辺は同じ定数 $lambda$ です。$phi$ と $phi + 2 pi$ は同じ点なので、$Phi$ は周期 $2 pi$ です。$lambda < 0$ の $ee^(plus.minus mu phi)$ や $lambda = 0$ の $phi$ に比例する項は1周で戻らないので、$lambda = m^2$（$m = 0, 1, 2, dots$）、$Phi = cos m phi$、$sin m phi$ です。$r$ の部分は、$R = r^p$ を入れて $p = plus.minus m$ から $r^m$、$r^(-m)$（$m = 0$ では1と $ln r$）です。

  #strong[(2)]　$f = (3 U_0 \/ 4) sin phi - (U_0 \/ 4) sin 3 phi$ はフーリエ級数の形で、中心で有限な $r^m$ だけを使って
  $ u = (3 U_0) / 4 r / a sin phi - U_0 / 4 (r / a)^3 sin 3 phi $
  です。中心では、どちらの項も0で、$u(0) = 0$ です。縁の温度の平均は、$sin phi$ と $sin 3 phi$ の1周の積分がどちらも0なので0で、等しくなっています。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$cos 2 phi$ の形なので $m = 2$ の項だけを使います。外では、遠くで0になる $r^(-2)$ を選び、$r = a$ で $V_0 cos 2 phi$ になるように
  $ u = V_0 (a / r)^2 cos 2 phi $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [球座標の変数分離を自分でたどること。級数解法で $P_2$ を作り、終わらない級数を捨てる理由を言えること。接地した導体球の外の解を、$l = 2$ の2つの形の組み合わせで作ること。], back: [第6節（ステップ1〜4）、第7節（ステップ1〜6、定義「ルジャンドル多項式」）、第9節（ステップ2）])[
  #strong[(1)]　球座標のラプラシアンに $r^2$ をかけ、$R Theta$ で割ると
  $ 1 / R (dif) / (dif r) (r^2 (dif R) / (dif r)) + 1 / (Theta sin theta) (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) = 0 $
  で、第1項は $r$ だけ、第2項は $theta$ だけの関数なので、第1項を $l(l + 1)$ とおきます。$R$ の方程式は $(r^2 R')' = l(l + 1) R$ です。

  $x = cos theta$ では $dif \/ upright(d) theta = -sin theta thin dif \/ upright(d) x$ で、$sin^2 theta = 1 - x^2$ から
  $ (dif) / (dif x) ((1 - x^2) (dif Theta) / (dif x)) + l (l + 1) Theta = 0 $
  です。

  #strong[(2)]　$Theta = sum a_k x^k$ を入れると、$a_(k + 2) = (k(k + 1) - 6) a_k \/ ((k + 1)(k + 2))$ です。偶数のべきでは $a_2 = -3 a_0$、$a_4 = ((6 - 6) \/ 12) a_2 = 0$ で、$Theta = a_0 (1 - 3 x^2)$ で終わります。$x = 1$ で1になるように $a_0 = -1 \/ 2$ として、$P_2 = (3 x^2 - 1) \/ 2$ です。奇数のべきでは、$k$ が奇数なら $k(k + 1) - 6 != 0$ なので級数は終わらず（$a_3 = -(2 \/ 3) a_1$、$a_5 = -a_1 \/ 5$、…）、項が $1 \/ k$ のようにしか小さくならないので、$x = plus.minus 1$、つまり $z$ 軸の上で限りなく大きくなります。電荷のない $z$ 軸の上ではポテンシャルは有限なので、使えません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$l = 2$ の形は $r^2 P_2$ と $P_2 \/ r^3$ です。遠くで $A r^2 P_2$ になり、$r = a$ で0になる組み合わせは
  $ u = A (r^2 - a^5 / r^3) P_2 (cos theta) $
  です。表面の電荷密度は、外向きの電場の $r$ 成分に $epsilon_0$ をかけて
  $ sigma = -epsilon_0 (partial u) / (partial r) (a, theta) = -epsilon_0 A (2 a + 3 a) P_2 (cos theta) = -5 epsilon_0 A a P_2 (cos theta) $
  です。$P_2$ の球面の上の積分は0なので、全電荷は0です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ルジャンドル方程式から直交性を導き、球面の上の積分として読むこと。多項式を $P_l$ の有限の和で書くこと。母関数を微分して、$P_l$ についての量をまとめて求めること。], back: [第8節（ステップ1〜6、定理、式を読む、確認問題8.1・8.3）])[
  #strong[(1)]　$P_l$ の方程式 $((1 - x^2) P'_l)' + l(l + 1) P_l = 0$ に $P_n$ をかけて $-1$ から1まで積分し、第1項を部分積分すると、端の項は $x = plus.minus 1$ で $1 - x^2 = 0$ なので消えて
  $ -integral_(-1)^1 (1 - x^2) P'_n P'_l dif x + l(l + 1) integral_(-1)^1 P_n P_l dif x = 0 $
  です。$l$ と $n$ を入れかえた式を引くと、第1項が消えて $(l(l + 1) - n(n + 1)) integral P_l P_n dif x = 0$ で、$l != n$ なら $l(l + 1) != n(n + 1)$ なので、積分は0です。

  $x = cos theta$ に直すと $sin theta dif theta$ をかけて $theta$ で積分することになり、$sin theta dif theta dif phi$ は半径1の球面の面積要素なので、球面の上で $P_l P_n$ を積分すると0になる、ということです。

  #strong[(2)]　$x^3 = (2 P_3 + 3 P_1) \/ 5$、$x = P_1$ なので
  $ x^3 + x = 2 / 5 P_3 + 8 / 5 P_1 $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　母関数を $x$ で微分すると
  $ (partial) / (partial x) (1 - 2 x t + t^2)^(-1 \/ 2) = t (1 - 2 x t + t^2)^(-3 \/ 2) = sum_l P'_l (x) t^l $
  です。$x = 1$ では左辺が $t (1 - t)^(-3)$ です。等比級数 $1 \/ (1 - t) = sum t^n$ を2回微分すると $2 \/ (1 - t)^3 = sum n (n - 1) t^(n - 2)$ なので
  $ t (1 - t)^(-3) = sum_(n = 2)^infinity (n (n - 1)) / 2 t^(n - 1) = sum_(l = 1)^infinity (l (l + 1)) / 2 t^l $
  です（$l = n - 1$）。$t^l$ の係数を比べて、$P'_l (1) = l(l + 1) \/ 2$ です。$P'_2 = 3 x$ で $P'_2 (1) = 3$、$P'_3 = (15 x^2 - 3) \/ 2$ で $P'_3 (1) = 6$ で、どちらも合います。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [点電荷のポテンシャルを、電荷より内側の点の形で展開し、接地の条件で $l$ ごとに係数を決めること。結果を鏡像の電荷として読み直すこと。軸の上の積分から、軸の外のポテンシャルと双極子モーメントを読みとること。], back: [第9節（ステップ1〜3）、第10節（ステップ1・4・5、#study-ref("read-22")[解説例「一様に帯電した円輪」]、確認問題10.2）、第18巻第5節（鏡像法）])[
  #strong[(1)]　$R < r < b$ では $r < b$ なので、$q$ のポテンシャルは $(q \/ (4 pi epsilon_0)) sum r^l P_l (cos theta) \/ b^(l + 1)$ です（$z = b$ の電荷なので $cos gamma = cos theta$）。表面の電荷によるものを $sum B_l P_l \/ r^(l + 1)$ とすると、$r = R$ で和が0なので、$l$ ごとに
  $ q / (4 pi epsilon_0) R^l / b^(l + 1) + B_l / R^(l + 1) = 0, quad B_l = -q / (4 pi epsilon_0) R^(2 l + 1) / b^(l + 1) $
  です。

  #strong[(2)]　表面の電荷によるポテンシャルは
  $ sum B_l / r^(l + 1) P_l = 1 / (4 pi epsilon_0) (-(q R) / b) sum_l (R^2 \/ b)^l / r^(l + 1) P_l (cos theta) $
  です。これは、$z = R^2 \/ b$（$< R < r$）に置いた電荷 $-q R \/ b$ のポテンシャルを、第10節のステップ4の形で展開したものと同じです。

  表面の全電荷は、遠くでの $1 \/ r$ の項から $-q R \/ b$ です。第18巻第5節の鏡像法の結果と一致します。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #strong[(3)]　$theta'$ と $theta' + dif theta'$ のあいだの円輪の電荷は $sigma 2 pi a^2 sin theta' dif theta'$ で、軸の上の点までの距離は $sqrt(a^2 + z^2 - 2 a z cos theta')$ です。$u = cos theta'$ とおいて
  $ phi(z) &= (sigma a^2) / (2 epsilon_0) integral_0^1 (dif u) / sqrt(a^2 + z^2 - 2 a z u) \
           &= (sigma a^2) / (2 epsilon_0) [-sqrt(a^2 + z^2 - 2 a z u) / (a z)]_0^1 \
           &= (sigma a) / (2 epsilon_0 z) (sqrt(a^2 + z^2) - z + a) $
  です（$z > a$ なので $sqrt((z - a)^2) = z - a$）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$sqrt(a^2 + z^2) = z sqrt(1 + a^2 \/ z^2) approx z + a^2 \/ (2 z)$ なので、かっこの中は $a + a^2 \/ (2 z) + dots$ で
  $ phi(z) = (sigma a^2) / (2 epsilon_0) (1 / z + a / (2 z^2) + dots) $
  です。各項に $P_l (cos theta)$ をかけて、$r > a$ では
  $ phi = (sigma a^2) / (2 epsilon_0) (1 / r + a / (2 r^2) P_1 (cos theta) + dots) $
  です。最初の項は $Q \/ (4 pi epsilon_0 r)$（$Q = 2 pi a^2 sigma$）です。2つめの項を $p cos theta \/ (4 pi epsilon_0 r^2)$ と比べて、$p = pi sigma a^3 = Q a \/ 2$ です。電荷の重心が、高さ $a \/ 2$ にあるのと同じです。
  ]
]
