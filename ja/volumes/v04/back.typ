#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])



#exercise("out1", [1], kind: [到達テスト])[
  点 $upright(P)(1, 0, 3)$ から点 $upright(Q)(3, -1, 5)$ へ向かうベクトルを $bold(A)$ とし、$bold(B) = (0, 3, 4)$ とします（長さの単位は m）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A)$ を成分で求め、基本ベクトルで書きなさい。$bold(A) + bold(B)$、$2 bold(A) - bold(B)$ と、$bold(A)$ と同じ向きの単位ベクトルを求めなさい。$|bold(A)|$ は、三平方の定理を2回使う考え方で求めなさい。],
    [(2)　内積 $bold(A) dot bold(B)$ と、$bold(A)$ と $bold(B)$ のなす角 $theta$ の $cos theta$ を求めなさい。また、$bold(B)$ を、$bold(A)$ に平行な部分と $bold(A)$ に垂直な部分に分けなさい。],
    [(3)　一般に、零ベクトルでない2つのベクトル $bold(A)$、$bold(B)$ のなす角を $theta$ とすると、内積が $|bold(A)| |bold(B)| cos theta$ に等しいことを、余弦定理を使って示しなさい。],
    [(4)　物体に2つの力 $bold(F)_1 = (3, 0, 4)$~N と $bold(F)_2 = (-1, 2, -2)$~N がはたらき、物体が $upright(P)$ から $upright(Q)$ までまっすぐ動きます。合力がする仕事を求めなさい。また、この2つの力とつり合う3つ目の力を求めなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  到達テスト1の $bold(A)$、$bold(B)$ と、$bold(C) = (1, 0, 1)$ を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) times bold(B)$ を成分で求め、$bold(A)$ とも $bold(B)$ とも直交することを確かめなさい。$bold(A) times bold(B)$ の向きを、右ねじの決まりで説明しなさい。],
    [(2)　$bold(A)$ と $bold(B)$ を2辺とする三角形の面積を求めなさい。],
    [(3)　$bold(A)$、$bold(B)$、$bold(C)$ を3辺とする平行六面体の体積を、スカラー三重積で求めなさい。また、$bold(A) times (bold(B) times bold(C)) = bold(B) (bold(A) dot bold(C)) - bold(C) (bold(A) dot bold(B))$ が成り立つことを、成分の計算で確かめなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　物体の位置ベクトルが $bold(r)(t) = (2 cos 3 t, 2 sin 3 t, 0)$（$bold(r)$ は m、$t$ は s）です。速度ベクトル $bold(v)$ と加速度ベクトル $bold(a)$ を求め、速さを答えなさい。$bold(v)$ が $bold(r)$ と直交し、$bold(a) = -9 bold(r)$ であることを確かめ、加速度の大きさが $v^2 \/ R$（$v$ は速さ、$R$ は円の半径）に等しいことを示しなさい。角速度はいくらですか。],
    [(2)　速さが一定のとき、速度と加速度の内積が0で、どちらも零ベクトルでないなら直交することを、内積の微分を使って示しなさい。],
    [(3)　別の物体が $bold(r)(t) = (t, t^2, 0)$ と動きます。$t = 1$ での速度ベクトルを求め、それが軌道 $y = x^2$ の点 $(1, 1)$ での接線の向きを向いていることを確かめなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  重力の加速度を $g = 9.8 space "m/s"^2$ とします。水平に $x$ 軸、鉛直上向きに $z$ 軸をとります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　水平な地面の原点から、質量 $m$ のボールを、速さ $v_0>0$ で、$x z$ 平面内で $x$ 軸の正の向きから上へ角 $alpha$（$0<alpha<90 degree$）をつけて投げます。空気の抵抗を無視して、運動方程式を成分で書き、$x(t)$ と $z(t)$ を求めなさい。また、軌道の式（$z$ を $x$ で表した式）を求めなさい。],
    [(2)　$v_0 = 14$~m/s、$alpha = 30 degree$ のとき、最高点の高さと、地面に落ちるまでに水平に進む距離を求めなさい。],
    [(3)　ボールが速さに比例する抵抗力 $-b bold(v)$ を受けるとき（$tau = m \/ b$）、速度の $x$ 成分が $v_0 cos alpha dot upright(e)^(-t \/ tau)$ になることを示しなさい。水平に進む距離が $v_0 tau cos alpha$ を超えないことを説明し、$tau -> infinity$ で (1) の $x(t)$ に戻ることを確かめなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  $f(x, y) = x^2 y + y^3$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial f \/ partial x$ と $partial f \/ partial y$ を求め、点 $(1, 2)$ での値を答えなさい。$partial f \/ partial x$ の値が、グラフのどんな傾きを表すかを説明しなさい。また、点 $(1, 2)$ を通る等高線の式を書きなさい。],
    [(2)　2回の偏微分をすべて求め、$partial^2 f \/ partial y partial x = partial^2 f \/ partial x partial y$ を確かめなさい。一般に、2回の偏微分の順序を入れかえてよいための条件を答えなさい。],
    [(3)　多変数の1次の近似で $f(1.02, 1.97)$ を見積もり、本当の値と比べなさい。],
    [(4)　振り子の周期 $T = 2 pi sqrt(ell \/ g)$ を計算するときに、$ell$ を 2% 長く、$g$ を 1% 大きく見積もってしまいました。全微分を使って、求めた $T$ がおよそ#box[#set text(cjk-latin-spacing: none);何%] ずれるかを答えなさい。また、$ell$ のずれと $g$ のずれが、全微分のそれぞれの項として周期 $T$ をどう変えるかを説明しなさい。],
    [(5)　点が $x = cos t$、$y = sin t$ と動くとき、$f(x(t), y(t))$ の $t$ についての導関数を、連鎖律で求めなさい。$f(cos t, sin t)$ を $t$ の式で書いて直接微分した結果とも比べなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  部屋の中の温度が $T(x, y, z) = 20 + x^2 - 2 y^2 + y z$（℃、位置の単位は m）で表されるとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla T$ を求め、点 $(1, 1, 2)$ での値と大きさを答えなさい。また、$nabla T$ を使って、この点から $(0.01, 0.02, 0.01)$~m だけ動いたときの温度の変化を見積もりなさい。],
    [(2)　点 $(1, 1, 2)$ で、ベクトル $(2, 1, 2)$ の向きの方向微分を求めなさい。],
    [(3)　点 $(1, 1, 2)$ で、温度がいちばん急に上がる向きの単位ベクトルと、その向きの方向微分を求めなさい。温度が変わらない向きを1つ答え、$nabla T$ が温度の等しい点を結んだ面に垂直である理由を説明しなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  力 $bold(F) = (2 x z + y, x, x^2)$（N、位置の単位は m）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点 $upright(O)$ から点 $upright(P)(1, 1, 1)$ への線分をパラメータ表示し、接線の向きのベクトルを求めなさい。この線分に沿って物体が動くあいだに $bold(F)$ がする仕事を、線積分で求めなさい。同じ線分を $bold(r)(s) = (s^2, s^2, s^2)$（$0 <= s <= 1$）と表して計算しても、同じ値になることを確かめなさい。],
    [(2)　$bold(F)$ が保存力であるための必要条件（3つの等式）を満たすことを確かめ、$upright(O)$ を基準（$U = 0$）にしたポテンシャルエネルギー $U$ を求めなさい。$-nabla U = bold(F)$ を確かめ、$upright(O)$ から $upright(P)$ への仕事を $U$ で求めて、(1) と比べなさい。],
    [(3)　力 $bold(G) = (x y, x^2, 0)$ について、$x y$ 平面の正方形の周を $(0, 0)$→$(2, 0)$→$(2, 2)$→$(0, 2)$→$(0, 0)$ と1周する線積分を求めなさい。逆向きに1周するとどうなりますか。$bold(G)$ が保存力でないことを、1周の仕事と偏微分の条件の2通りで説明しなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  重力の加速度を $g = 9.8 space "m/s"^2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動方程式 $m (dif bold(v) \/ upright(d) t) = bold(F)$ から、運動エネルギー $K = (1 \/ 2) m abs(bold(v))^2$ の変わる速さが $bold(F) dot bold(v)$ になることを示しなさい。これを時刻で積分すると、仕事と運動エネルギーのあいだにどんな関係が得られますか。また、$bold(F)$ が保存力 $-nabla U$ だけのとき、$K + U$ が時刻によらないことを示しなさい。],
    [(2)　高さ 20 m のがけの上から、速さ 15 m/s でボールを投げます。空気の抵抗を無視して、海面に着く直前の速さを求めなさい。投げる向きによらない理由も説明しなさい。],
    [(3)　長さ 0.40 m の糸に、質量 0.10 kg のおもりをつけた振り子を、支点を固定して糸が水平な位置から静かにはなします。糸は軽く伸びないとし、まず空気の抵抗は無視します。最下点での速さと、そこでの糸の張力の大きさを求めなさい。糸の張力が仕事をしない理由と、空気の抵抗があると最下点での速さが小さくなる理由も説明しなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([ベクトルの成分、基本ベクトル], [$bold(A) = (A_x, A_y, A_z) = A_x bold(e)_x + A_y bold(e)_y + A_z bold(e)_z$。$bold(e)_x$、$bold(e)_y$、$bold(e)_z$ は座標軸の向きの単位ベクトル], [第1節]),
  ([単位ベクトル $hat(bold(A))$], [大きさが1のベクトル。零ベクトルでない $bold(A)$ と同じ向きの単位ベクトルは $hat(bold(A)) = bold(A) \/ abs(bold(A))$], [第1節]),
  ([内積 $bold(A) dot bold(B)$], [$A_x B_x + A_y B_y + A_z B_z = |bold(A)| |bold(B)| cos theta$（$theta$ はなす角）。一定の力の仕事は $bold(F) dot Delta bold(r)$], [第2節]),
  ([直交], [零ベクトルでない2つのベクトルの内積が0であること（なす角が $pi \/ 2$）], [第2節]),
  ([右手系], [$x$ 軸から $y$ 軸へ回す向きに右ねじを回したとき、ねじの進む向きを $z$ 軸にとる座標軸], [第3節]),
  ([外積 $bold(A) times bold(B)$], [$\(A_y B_z - A_z B_y, A_z B_x - A_x B_z, A_x B_y - A_y B_x\)$。$bold(A)$、$bold(B)$ に垂直で、大きさが平行四辺形の面積、向きが $bold(A)$ から $bold(B)$ へ回す右ねじの進む向きのベクトル], [第3節]),
  ([スカラー三重積、ベクトル三重積], [$bold(A) dot (bold(B) times bold(C))$ は平行六面体の体積（符号つき）。$bold(A) times (bold(B) times bold(C)) = bold(B) (bold(A) dot bold(C)) - bold(C) (bold(A) dot bold(B))$], [第3節]),
  ([位置ベクトル、速度・加速度ベクトル], [$bold(r)(t)$、$bold(v) = upright(d) bold(r) \/ upright(d) t$、$bold(a) = upright(d) bold(v) \/ upright(d) t$。速度は軌道の接線の向きで、大きさが速さ], [第4節]),
  ([等速円運動、角速度 $omega$], [半径 $R$ の円の上を一定の速さで回る運動。$omega$ は1秒あたりに回る角で、加速度は中心向き、大きさ $v^2 \/ R = R omega^2$], [第4節]),
  ([3次元の運動方程式], [$m (dif^2 bold(r) \/ upright(d) t^2) = bold(F)$。成分ごとの3つの式になる], [第5節]),
  ([放物運動], [一様な重力だけを受けて飛ぶ運動。水平の成分は等速、鉛直の成分は加速度 $-g$。真上や真下に投げたとき以外は、軌道は放物線], [第5節]),
  ([多変数関数], [2つ以上の変数の組に、1つの数を決める関数], [第6節]),
  ([偏微分 $partial f \/ partial x$], [ほかの変数を止めて、$x$ だけで微分したもの。グラフの断面の傾き], [第6節]),
  ([偏微分の順序交換], [2回の偏微分がなめらかなら、$partial^2 f \/ partial y partial x = partial^2 f \/ partial x partial y$], [第6節]),
  ([多変数の1次の近似], [$f(a + h, b + k) approx f(a, b) + (partial f \/ partial x) h + (partial f \/ partial y) k$], [第7節]),
  ([全微分], [$dif f = (partial f \/ partial x) dif x + (partial f \/ partial y) dif y + (partial f \/ partial z) dif z$。変化の1次の部分], [第7節]),
  ([多変数の連鎖律], [$upright(d) \/ upright(d) t space f(x(t), y(t)) = (partial f \/ partial x) x' + (partial f \/ partial y) y'$], [第7節]),
  ([勾配 $nabla f$、ナブラ $nabla$], [$nabla f = (partial f \/ partial x, partial f \/ partial y, partial f \/ partial z)$（$op("grad") f$ とも書く）。$f$ がいちばん急に増える向きを指し、$f$ が一定の線や面に垂直], [第8節]),
  ([方向微分 $D_(hat(bold(u))) f$], [単位ベクトル $hat(bold(u))$ の向きに進んだ距離あたりの変化の割合。$D_(hat(bold(u))) f = nabla f dot hat(bold(u))$], [第8節]),
  ([パラメータ表示], [曲線の上の点を、1つの変数 $t$ の関数 $bold(r)(t)$ で表すこと。$dif bold(r) \/ upright(d) t$ は接線の向き], [第9節]),
  ([線積分], [$integral_C bold(F) dot dif bold(r) = integral_a^b bold(F)(bold(r)(t)) dot bold(r)'(t) dif t$。力なら仕事。1周するときは $integral.cont_C$], [第9節]),
  ([保存力], [仕事が道によらない力。どんな閉じた道でも1周の仕事が0], [第10節]),
  ([ポテンシャル（3次元）], [保存力 $bold(F)$ に対し $U(bold(r)) = -integral_(bold(r)_0)^(bold(r)) bold(F) dot dif bold(r)'$。$bold(F) = -nabla U$], [第10節]),
  ([力学的エネルギー保存則（3次元）], [保存力だけが仕事をするとき、$(1 \/ 2) m abs(bold(v))^2 + U(bold(r))$ は一定], [第11節]),
)
