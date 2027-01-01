#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [2点を結ぶベクトルを成分で求め、和・実数倍・大きさ・単位ベクトルを計算すること。内積でなす角と成分を求め、内積の式を余弦定理から導くこと。力の合成・つり合いと仕事を成分で扱うこと。], back: [第1節（ステップ1〜4、基本ベクトルの定義、#study-ref("read-2")[解説例「2つの力の合成と、つり合い」]）、第2節（ステップ1〜4、定理、直交の定義）])[
  #strong[(1)]　終点から始点を引いて、$bold(A) = (3 - 1, -1 - 0, 5 - 3) = (2, -1, 2) = 2 bold(e)_x - bold(e)_y + 2 bold(e)_z$ です。成分ごとに計算して
  $ bold(A) + bold(B) = (2, 2, 6), quad 2 bold(A) - bold(B) = (4 - 0, -2 - 3, 4 - 4) = (4, -5, 0) $
  です。大きさは、まず $x y$ 平面の上で $sqrt(2^2 + 1^2) = sqrt(5)$ の長さを求め、それと $z$ 成分 2 で、もう1回三平方の定理を使うと
  $ |bold(A)| = sqrt((sqrt(5))^2 + 2^2) = sqrt(9) = 3 "m" $
  です。$bold(A)$ と同じ向きの単位ベクトルは $bold(A) \/ 3 = (2 \/ 3, -1 \/ 3, 2 \/ 3)$ です。

  #strong[(2)]　$bold(A) dot bold(B) = 0 - 3 + 8 = 5$、$|bold(B)| = sqrt(0 + 9 + 16) = 5$ なので、$cos theta = 5 \/ (3 times 5) = 1 \/ 3$ です。$bold(A)$ に平行な部分は
  $ (bold(A) dot bold(B)) / (|bold(A)|^2) bold(A) = 5 / 9 (2, -1, 2) = (10 / 9, -5 / 9, 10 / 9) $
  で、垂直な部分は $bold(B)$ からこれを引いた $(-10 \/ 9, 32 \/ 9, 26 \/ 9)$ です。たしかに、$bold(A)$ との内積は $(-20 - 32 + 52) \/ 9 = 0$ です。

  #strong[(3)]　$bold(A)$ と $bold(B)$ の始点をそろえると、2つの終点を結ぶ辺は $bold(B) - bold(A)$ です。余弦定理から $|bold(B) - bold(A)|^2 = |bold(A)|^2 + |bold(B)|^2 - 2 |bold(A)| |bold(B)| cos theta$ です。同じ向きなら辺の長さは2つの長さの差の絶対値、逆向きなら和なので、三角形がつぶれる場合にもこの式が成り立ちます。いっぽう、成分で計算すると
  $ |bold(B) - bold(A)|^2 = (B_x - A_x)^2 + (B_y - A_y)^2 + (B_z - A_z)^2 = |bold(A)|^2 + |bold(B)|^2 - 2 bold(A) dot bold(B) $
  です。2つを比べて、$bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　合力は $bold(F)_1 + bold(F)_2 = (2, 2, 2)$~N で、変位は $bold(A)$ なので、仕事は
  $ (2, 2, 2) dot (2, -1, 2) = 4 - 2 + 4 = 6 "J" $
  です。つり合う3つ目の力は、合力と大きさが同じで逆向きの $(-2, -2, -2)$~N です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [外積を成分で計算し、直交・面積・向きを確かめること。スカラー三重積で体積を求め、ベクトル三重積の公式を計算で確かめること。], back: [第3節（ステップ1〜6、右手系・外積・三重積の定義、#study-ref("read-6")[解説例「空間の三角形の面積と、面に垂直な向き」]、#study-ref("read-7")[解説例「平行六面体の体積」]）])[
  #strong[(1)]　外積の成分の式から
  $ bold(A) times bold(B) = ((-1) times 4 - 2 times 3, quad 2 times 0 - 2 times 4, quad 2 times 3 - (-1) times 0) = (-10, -8, 6) $
  です。$bold(A)$ との内積は $-20 + 8 + 12 = 0$、$bold(B)$ との内積は $0 - 24 + 24 = 0$ で、どちらとも直交します。向きは、$bold(A)$ を $bold(B)$ のほうへ（なす角の小さいほうに）回す向きに右ねじを回したとき、ねじが進む向きです。

  #strong[(2)]　外積の大きさ $sqrt(100 + 64 + 36) = 10 sqrt(2)$ は、$bold(A)$ と $bold(B)$ を2辺とする平行四辺形の面積です。三角形はその半分なので、面積は $5 sqrt(2) approx 7.1$~m² です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　外積の成分の式から
  $ bold(B) times bold(C) = (3 times 1 - 4 times 0, quad 4 times 1 - 0 times 1, quad 0 times 0 - 3 times 1) = (3, 4, -3) $
  なので、$bold(A) dot (bold(B) times bold(C)) = 6 - 4 - 6 = -4$ で、体積は絶対値の 4 m³ です。次に
  $ bold(A) times (bold(B) times bold(C)) = ((-1)(-3) - 2 times 4, quad 2 times 3 - 2 times (-3), quad 2 times 4 - (-1) times 3) = (-5, 12, 11) $
  です。いっぽう、$bold(A) dot bold(C) = 2 + 0 + 2 = 4$、$bold(A) dot bold(B) = 5$ なので、右辺は
  $ 4 bold(B) - 5 bold(C) = (0, 12, 16) - (5, 0, 5) = (-5, 12, 11) $
  で、等しくなります。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [位置ベクトルを微分して速度・加速度を求め、等速円運動の加速度の向きと大きさを確かめること。速さが一定なら速度と加速度の内積が 0 で、どちらも零ベクトルでなければ直交することを、内積の微分で示すこと。速度が接線の向きを向くことを確かめること。], back: [第4節（ステップ1〜4、速度・加速度ベクトルと角速度の定義、定義のあとのベクトルの関数の微分の説明、図4.1・4.2）])[
  #strong[(1)]　成分ごとに微分して
  $ bold(v) = (-6 sin 3 t, 6 cos 3 t, 0), quad bold(a) = (-18 cos 3 t, -18 sin 3 t, 0) = -9 bold(r) $
  です。速さと、速度と位置の内積は
  $ |bold(v)| = sqrt(36 sin^2 3 t + 36 cos^2 3 t) = 6 "m/s", quad bold(v) dot bold(r) = -12 sin 3 t cos 3 t + 12 cos 3 t sin 3 t = 0 $
  で、$bold(v)$ と $bold(r)$ は直交します。加速度の大きさは $|bold(r)|$ の9倍で、$R = 2$~m なので $18 space "m/s"^2$ です。これは $v^2 \/ R = 36 \/ 2 = 18 space "m/s"^2$ と等しくなります。

  角速度は、1秒あたりに回る角の 3 rad/s です。

  #strong[(2)]　$bold(v) dot bold(v) = |bold(v)|^2$ は速さの2乗なので、一定です。時刻で微分すると、積の微分と同じ形で
  $ upright(d) / (upright(d) t) (bold(v) dot bold(v)) = 2 bold(v) dot (dif bold(v)) / (dif t) = 2 bold(v) dot bold(a) = 0 $
  となり、$bold(a)$ は $bold(v)$ と直交します（どちらも零ベクトルでないとき）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$bold(v) = (1, 2 t, 0)$ なので、$t = 1$ では $(1, 2, 0)$ です。軌道 $y = x^2$ の接線の傾きは $dif y \/ upright(d) x = 2 x$ です。点 $(1, 1)$ では $2$ となり、$x$ が1進むと $y$ が2進む向きです。速度の向き $(1, 2)$ と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [運動方程式を成分ごとの式に分けて、放物運動を解き、軌道を求めること。速さに比例する抵抗力を受ける運動の水平成分を解き、抵抗のない場合と比べること。], back: [第5節（ステップ1〜4、放物運動の定義、図5.1・5.2、#study-ref("read-11")[解説例「角 $30 degree$ で投げたボール」]）、第3巻第3節（抵抗のある運動）])[
  #strong[(1)]　力は重力 $(0, 0, -m g)$ だけなので、$m x'' = 0$、$m y'' = 0$、$m z'' = -m g$ です。初期条件 $x(0) = y(0) = z(0) = 0$、$x'(0) = v_0 cos alpha$、$y'(0) = 0$、$z'(0) = v_0 sin alpha$ のもとで2回積分すると、$y = 0$ と
  $ x = v_0 cos alpha dot t, quad z = v_0 sin alpha dot t - 1 / 2 g t^2 $
  です。$x$ の式から $t = x \/ (v_0 cos alpha)$ を $z$ の式に入れると、軌道の式
  $ z = x tan alpha - g / (2 v_0^2 cos^2 alpha) x^2 $
  が得られます（$x$ の2次式なので、放物線です）。

  #strong[(2)]　最高点では $z' = v_0 sin alpha - g t = 0$ なので、$t = v_0 sin alpha \/ g$ で、高さは
  $ H = (v_0^2 sin^2 alpha) / (2 g) = (14^2 times 0.25) / (2 times 9.8) = 2.5 "m" $
  です。地面に落ちるのは $z = 0$ の $t = 2 v_0 sin alpha \/ g$ で、水平に進む距離は
  $ R = (v_0^2 sin 2 alpha) / g = (196 times 0.866) / 9.8 approx 17 "m" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$x$ 成分の運動方程式は $m (dif v_x \/ upright(d) t) = -b v_x$ で、両辺を $m$ で割ると $dif v_x \/ upright(d) t=-v_x \/ tau$ です。第5節のステップ4と同じ形なので、$v_x (0) = v_0 cos alpha$ から $v_x = v_0 cos alpha dot upright(e)^(-t \/ tau)$ です。これを積分すると
  $ x = v_0 tau cos alpha (1 - upright(e)^(-t \/ tau)) $
  で、$1 - upright(e)^(-t \/ tau) < 1$ なので、$x$ は $v_0 tau cos alpha$ を超えません。$tau$ が大きいときは $upright(e)^(-t \/ tau) approx 1 - t \/ tau$ なので、$x approx v_0 tau cos alpha times t \/ tau = v_0 cos alpha dot t$ となり、(1) に戻ります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [偏微分を計算して断面の傾きとして読み、等高線を書くこと。順序交換を確かめ、その条件を言えること。多変数の1次の近似と全微分で値とずれを見積もり、全微分の各項の意味を言えること。連鎖律で、動く点の上での変わり方を求めること。], back: [第6節（ステップ1〜4、偏微分と順序交換の定義・定理、図6.1・6.2）、第7節（ステップ1〜5、定理「多変数の1次の近似」「多変数の連鎖律」、全微分の定義と式を読む、図7.2、#study-ref("read-14")[解説例「振り子で重力の加速度をはかる」]）])[
  #strong[(1)]　$partial f \/ partial x = 2 x y$ で、点 $(1, 2)$ では4です。$partial f \/ partial y = x^2 + 3 y^2$ で、点 $(1, 2)$ では13です。$partial f \/ partial x = 4$ は、グラフの曲面を $y = 2$ の平面で切った断面 $f(x, 2) = 2 x^2 + 8$ の、$x = 1$ での接線の傾きです。$f(1, 2) = 2 + 8 = 10$ なので、等高線は $x^2 y + y^3 = 10$ です。

  #strong[(2)]　$partial^2 f \/ partial x^2 = 2 y$、$partial^2 f \/ partial y^2 = 6 y$ です。順序を変えた2つは
  $ (partial^2 f) / (partial y partial x) = partial / (partial y) (2 x y) = 2 x, quad (partial^2 f) / (partial x partial y) = partial / (partial x) (x^2 + 3 y^2) = 2 x $
  で、等しくなります。一般には、1回と2回の偏微分がどれもなめらかに変わるなら、順序を入れかえてよいのでした。

  #strong[(3)]　点 $(1, 2)$ から $Delta x = 0.02$、$Delta y = -0.03$ 動かすので
  $ f(1.02, 1.97) approx 10 + 4 times 0.02 + 13 times (-0.03) = 10 + 0.08 - 0.39 = 9.69 $
  です。本当の値は $1.0404 times 1.97 + 1.97^3 approx 2.0496 + 7.6454 = 9.6950$ で、差は約 0.005 です。

  #strong[(4)]　$T = 2 pi ell^(1 \/ 2) g^(-1 \/ 2)$ なので、$partial T \/ partial ell = T \/ (2 ell)$、$partial T \/ partial g = -T \/ (2 g)$ です。全微分で小さなずれを見積もり、$T$ で割ると
  $ (Delta T) / T approx 1 / 2 (Delta ell) / ell - 1 / 2 (Delta g) / g = 1 / 2 times 0.02 - 1 / 2 times 0.01 = 0.005 $
  で、$T$ は約 0.5% 長く求まります。この近似の1つ目の項 $(partial T \/ partial ell) Delta ell$ は、$g$ を止めて $ell$ だけをずらしたときの $T$ の変化で、$T$ を 1% 長くします。

  2つ目の項 $(partial T \/ partial g) Delta g$ は、$ell$ を止めて $g$ だけをずらしたときの変化で、$T$ を 0.5% 短くします。

  ずれが小さいときは、変数ごとのこの2つの変化を足せばよく、向きが逆なので一部が打ち消し合います。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(5)]　連鎖律から
  $ (dif f) / (dif t) &= 2 x y (-sin t) + (x^2 + 3 y^2) cos t \
    &= -2 cos t sin^2 t + cos^3 t + 3 sin^2 t cos t = cos t (cos^2 t + sin^2 t) = cos t $
  です。直接書くと $f(cos t, sin t) = cos^2 t sin t + sin^3 t = sin t (cos^2 t + sin^2 t) = sin t$ で、微分は $cos t$ です。一致します。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [勾配を求め、全微分を勾配と変位の内積で計算すること。方向微分を単位ベクトルとの内積で求めること。勾配が、いちばん急に増える向きを指し、一定の面に垂直であることを使うこと。], back: [第8節（ステップ1〜4、勾配・ナブラ・方向微分の定義、定理「勾配の向きと大きさ」、図8.1・8.2）])[
  #strong[(1)]　$nabla T = (2 x, -4 y + z, y)$ で、点 $(1, 1, 2)$ では $(2, -2, 1)$、大きさは $sqrt(4 + 4 + 1) = 3 "℃/m"$ です。温度の変化は
  $ Delta T approx nabla T dot Delta bold(r) = 2 times 0.01 + (-2) times 0.02 + 1 times 0.01 = -0.01 "℃" $
  と見積もれます。

  #strong[(2)]　$(2, 1, 2)$ の大きさは3なので、単位ベクトルは $(2, 1, 2) \/ 3$ です。方向微分は
  $ nabla T dot hat(bold(u)) = (2 times 2 + (-2) times 1 + 1 times 2) / 3 = 4 / 3 approx 1.3 "℃/m" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　いちばん急に上がるのは $nabla T$ の向きで、単位ベクトルは $(2, -2, 1) \/ 3$、その向きの方向微分は $|nabla T| = 3$~℃/m です。温度が変わらないのは $nabla T$ と直交する向きで、たとえば $(1, 1, 0)$ です（$2 - 2 + 0 = 0$）。温度の等しい面の上のどんな曲線に沿って動いても、温度は変わらないので、連鎖律から $nabla T dot bold(v) = 0$ です。面の上のどの向きの速度とも直交するので、$nabla T$ は面に垂直です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [線分をパラメータ表示して線積分を計算し、パラメータの取り方によらないことを確かめること。保存力であるための必要条件を確かめてポテンシャルエネルギーを求め、仕事を $U$ の差で求めること。保存力でない力の1周の仕事と、向きによる符号の変化を確かめること。], back: [第9節（ステップ1〜3、パラメータ表示と線積分の定義、定理「線積分は、曲線と向きだけで決まる」）、第10節（ステップ1〜4、保存力とポテンシャルの定義、定理2つ、#study-ref("read-23")[解説例「ポテンシャルエネルギーを見つける」]）])[
  #strong[(1)]　線分は $bold(r)(t) = (t, t, t)$（$0 <= t <= 1$）と表せ、接線の向きのベクトルは $dif bold(r) \/ upright(d) t = (1, 1, 1)$ です。$bold(F)(bold(r)(t)) = (2 t^2 + t, t, t^2)$ なので
  $ W = integral_0^1 (2 t^2 + t + t + t^2) dif t = integral_0^1 (3 t^2 + 2 t) dif t = 1 + 1 = 2 "J" $
  です。$bold(r)(s) = (s^2, s^2, s^2)$ と表すと、$dif bold(r) \/ upright(d) s = (2 s, 2 s, 2 s)$、$bold(F)(bold(r)(s)) = (2 s^4 + s^2, s^2, s^4)$ なので
  $ W = integral_0^1 2 s (3 s^4 + 2 s^2) dif s = integral_0^1 (6 s^5 + 4 s^3) dif s = 1 + 1 = 2 "J" $
  で、同じ値になります。

  #strong[(2)]　$partial F_x \/ partial y = 1 = partial F_y \/ partial x$、$partial F_y \/ partial z = 0 = partial F_z \/ partial y$、$partial F_z \/ partial x = 2 x = partial F_x \/ partial z$ で、3つとも成り立ちます。$-partial U \/ partial x = 2 x z + y$ を $x$ で積分して $U = -x^2 z - x y + g(y, z)$ です。$y$ で偏微分して $F_y = x$ と比べると $partial g \/ partial y = 0$、$z$ で偏微分して $F_z = x^2$ と比べると $partial g \/ partial z = 0$ なので、$g$ は定数です。$upright(O)$ を基準（$U = 0$）にすると定数は0で、$U = -x^2 z - x y$ です。$-nabla U = (2 x z + y, x, x^2) = bold(F)$ と書けたので、$bold(F)$ は保存力です。仕事は
  $ U(upright(O)) - U(upright(P)) = 0 - (-1 - 1) = 2 "J" $
  で、(1) と一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　下の辺（$y = 0$）では $G_x = 0$ で0、右の辺（$x = 2$、$y$ が0から2）では $G_y = 4$ で $integral_0^2 4 dif y = 8$、上の辺（$y = 2$、$x$ が2から0）では $G_x = 2 x$ で $integral_2^0 2 x dif x = -4$、左の辺（$x = 0$）では $G_y = 0$ で0です。1周の線積分は4で、逆向きに1周すると $-4$ です。1周の仕事が0でないので、保存力ではありません。偏微分でも、$partial G_x \/ partial y = x$、$partial G_y \/ partial x = 2 x$ で、$x != 0$ では等しくないので、必要条件が成り立ちません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [運動方程式から運動エネルギーの変わる速さを導き、仕事と運動エネルギーの関係と、力学的エネルギー保存則を導くこと。力学的エネルギー保存で速さを求めること。仕事をしない力と、力学的エネルギーを減らす力を区別すること。], back: [第11節（ステップ1〜3、3次元の力学的エネルギー保存則の定理、#study-ref("read-25")[解説例「斜めに投げたボールの速さ」]、#study-ref("read-26")[解説例「振り子の最下点での速さ」]、図11.1）、第4節（等速円運動の加速度）])[
  #strong[(1)]　$K = (1 \/ 2) m (v_x^2 + v_y^2 + v_z^2)$ を時刻で微分すると
  $ (dif K) / (dif t) = m (v_x (dif v_x) / (dif t) + v_y (dif v_y) / (dif t) + v_z (dif v_z) / (dif t)) = bold(v) dot (m (dif bold(v)) / (dif t)) = bold(F) dot bold(v) $
  です。時刻 $t_1$ から $t_2$ まで積分すると、$dif bold(r) = bold(v) dif t$ なので
  $ K(t_2) - K(t_1) = integral_(t_1)^(t_2) bold(F) dot bold(v) dif t = integral_C bold(F) dot dif bold(r) $
  で、運動エネルギーの変化は、合力が道 $C$ に沿ってした仕事に等しくなります（$C$ は物体が実際に動いた道）。

  $bold(F)$ が保存力 $-nabla U$ だけなら、連鎖律から $bold(F) dot bold(v) = -nabla U dot bold(v) = -upright(d) U \/ upright(d) t$ なので、$upright(d) K \/ upright(d) t = -upright(d) U \/ upright(d) t$、つまり $upright(d) (K + U) \/ upright(d) t = 0$ で、$K + U$ は時刻によりません。

  #strong[(2)]　はたらく力は重力（保存力）だけなので、力学的エネルギーが保存されます。海面を高さ0とすると
  $ 1 / 2 m v^2 = 1 / 2 m times 15^2 + m times 9.8 times 20, quad v = sqrt(225 + 392) = sqrt(617) approx 25 "m/s" $
  です。速さは運動エネルギーから決まり、ポテンシャルエネルギーは高さだけで決まるので、投げる向きは答えに影響しません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　はなす点は最下点より 0.40 m 高いので
  $ 1 / 2 m v^2 = m g times 0.40, quad v = sqrt(2 times 9.8 times 0.40) = sqrt(7.84) = 2.8 "m/s" $
  です。最下点では、中心（支点）向きの加速度 $v^2 \/ ell$ を、張力 $T$ と重力の合力が生むので
  $ T - m g = m v^2 / ell = 2 m g, quad T = 3 m g = 3 times 0.10 times 9.8 approx 2.9 "N" $
  です。支点が止まっていれば、おもりは円の上を動き、速度は円の接線の向きです。張力は糸に沿って支点を向くので、いつも速度と垂直で、$bold(T) dot bold(v) = 0$ となり、仕事をしません。

  空気の抵抗力は速度と逆向きの成分をもつので、$upright(d) E \/ upright(d) t = bold(F)_"抵抗" dot bold(v) < 0$ で力学的エネルギーが減り、同じ高さの差でも、最下点での運動エネルギーが小さくなります。
  ]
]
