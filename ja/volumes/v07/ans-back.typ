#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [剛体の角運動量の軸の成分を慣性モーメントで書き、固定軸の回転の運動方程式を導くこと。回転とおもりの運動を組み合わせ、エネルギーの保存と比べること。剛体のつり合いの2つの条件を述べ、都合のよい点のまわりのトルクから力を求めること。], back: [第1節（ステップ1〜6、定理「固定軸の回転の運動方程式」、剛体のつり合いの定義、#study-ref("read-1")[解説例「滑車でおもりを下ろす」]、#study-ref("read-3")[解説例「壁に立てかけたはしご」]）、第5巻第4節（角運動量とトルク）、第5巻第9節（慣性モーメント）])[
  #strong[(1)]　剛体を小さな部分に分けます。質量 $m_i$ の部分が軸から距離 $s_i$ にあるとき、その部分は半径 $s_i$ の円を速さ $s_i omega$ で回ります。位置を $(s_i cos phi_i, s_i sin phi_i, z_i)$ とすると、速度は $omega (-s_i sin phi_i, s_i cos phi_i, 0)$ なので、角運動量の $z$ 成分は
  $ m_i (x_i v_(i y) - y_i v_(i x)) = m_i omega (s_i^2 cos^2 phi_i + s_i^2 sin^2 phi_i) = m_i s_i^2 omega $
  です。すべての部分を足すと $L_z = (sum m_i s_i^2) omega = I omega$ です。剛体の角運動量の変わり方は、外力のトルクの和に等しい（内力のトルクは打ち消し合う）ので、$z$ 成分を比べて
  $ (dif L_z) / (dif t) = I (dif omega) / (dif t) = N_z $
  です（$I$ は一定）。軸を支える力は、軸の上の点 $(0, 0, z)$ にはたらくので、トルクの $z$ 成分 $x F_y - y F_x$ は $x = y = 0$ から0で、$N_z$ に入りません。

  #strong[(2)]　おもりの加速度を $a$（下向きを正）、糸の張力を $T$ とします。おもりの運動方程式は $0.50 a = 0.50 times 9.8 - T$ です。滑車（$I = (1 \/ 2) M R^2$）の回る式は $(1 \/ 2) M R^2 (a \/ R) = T R$ で、$T = (1 \/ 2) M a = 1.5 a$ です。足し合わせると
  $ (0.50 + 1.5) a = 4.9 quad "より" quad a approx 2.45 space "m/s"^2, quad T = 1.5 a approx 3.7 "N" $
  です。エネルギーの保存では、おもりが $h = 1.0$~m 下がるとき、重力のした仕事 $m g h$ が、おもりと滑車の運動エネルギーになります。$omega = v \/ R$ なので
  $ m g h = 1 / 2 m v^2 + 1 / 2 (1 / 2 M R^2) (v / R)^2 = 1 / 2 (m + M / 2) v^2 $
  です。数を入れると
  $ v^2 = (2 times 0.50 times 9.8 times 1.0) / 2.0 = 4.9, quad v approx 2.2 "m/s" $
  です。加速度から求めても $v^2 = 2 a h = 2 times 2.45 times 1.0 = 4.9$ で、一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　剛体のつり合いの条件は、外力の和が $bold(0)$ で、ある点のまわりの外力のトルクの和も $bold(0)$ であることです。このとき、トルクの和はどの点のまわりで計算しても $bold(0)$ です。ちょうつがいのまわりのトルクを考えると、ちょうつがいの力は入りません。糸の張力を $T$ とすると、張力のトルクは $T sin 30 degree times L$、重力のトルクは $M g times L \/ 2$ で、つり合うので
  $ T sin 30 degree times L = M g L / 2 quad "より" quad T = M g = 2.0 times 9.8 approx 20 "N" $
  です。ちょうつがいの力を、壁から離れる向きの成分 $H_x$ と上向きの成分 $H_y$ に分けると、力のつり合いから
  $ H_x = T cos 30 degree approx 17 "N", quad H_y = M g - T sin 30 degree = 9.8 "N" $
  です。$H_x = 19.6 cos 30 degree$、$H_y = 19.6 sin 30 degree$ なので、大きさは
  $ sqrt(H_x^2 + H_y^2) = 19.6 sqrt(cos^2 30 degree + sin^2 30 degree) = 19.6 approx 20 "N" $
  で、向きは水平から $30 degree$ 上向き、壁から離れる向きです。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [すべらない条件を説明し、重心の運動と重心のまわりの回転の式から、転がる物体の加速度を求めること。エネルギーの保存で速さを求めること。すべりながら転がる物体が、すべらない転がりに移るまでを調べること。], back: [第2節（ステップ1〜5、転がり運動の定義、#study-ref("read-5")[解説例「坂の上からの競走」]、#study-ref("read-7")[解説例「ボウリングの球」]）])[
  #strong[(1)]　物体が転がる向きに重心が速さ $V$ で動き、重心のまわりに角速度 $omega$ で回ると、面に触れている点の速度は、重心の速度 $V$ と、回転による逆向きの速さ $R omega$ の差 $V - R omega$ です。すべらないとき、この点は面に対して止まっているので、$V = R omega$ です。斜面に沿って下向きを正とし、静止摩擦力を $f$（上向き）とすると、重心の運動と、重心のまわりの回転は
  $ M A = M g sin theta - f, quad I_upright(G) (dif omega) / (dif t) = f R $
  です。$V = R omega$ を微分すると $A = R (upright(d) omega \/ upright(d) t)$ なので、$f = I_upright(G) A \/ R^2$ です。1つ目の式に入れて
  $ A = (g sin theta) / (1 + I_upright(G) \/ (M R^2)) $
  です。

  #strong[(2)]　すべらずに転がるとき、$omega = V \/ R$ なので、運動エネルギーは
  $ 1 / 2 M V^2 + 1 / 2 I_upright(G) omega^2 = 1 / 2 M V^2 (1 + I_upright(G) / (M R^2)) $
  です。静止摩擦力は、触れている点が動かないので仕事をせず、重力の仕事 $M g h$ がこれに等しくなります。
  $ V = sqrt((2 g h) / (1 + I_upright(G) \/ (M R^2))) $
  なので、球は $sqrt(2 times 9.8 times 2.0 \/ 1.4) approx 5.3$~m/s、円柱は $sqrt(2 times 9.8 times 2.0 \/ 1.5) approx 5.1$~m/s です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　すべっているあいだ、動摩擦力 $mu' M g$ が、進む向きと反対にはたらきます。重心の速さと、角速度（進む向きに転がる向きを正）は
  $ M (dif V) / (dif t) = -mu' M g, quad 1 / 2 M R^2 (dif omega) / (dif t) = mu' M g R $
  から、$V = v_0 - mu' g t$、$R omega = 2 mu' g t$ です。すべらなくなるのは $V = R omega$ のときで
  $ v_0 - mu' g t = 2 mu' g t quad "より" quad t = v_0 / (3 mu' g) $
  です。そのときの速さは $V = v_0 - v_0 \/ 3 = (2 \/ 3) v_0$ です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [角速度ベクトルで点の速度と、物体に固定されたベクトルの変わり方を表すこと。角速度ベクトルを足し合わせること。実体振り子の運動方程式を書き、平行軸の定理で周期を求めること。こまの歳差運動の角速度を導き、トルクと角運動量の向きで説明すること。], back: [第3節（ステップ1〜4、角速度ベクトルの定義、#study-ref("read-10")[解説例「カーブを曲がる車輪」]）、第4節（ステップ1〜4、実体振り子と歳差運動の定義、#study-ref("read-11")[解説例「端で支えた棒の振り子」]、#study-ref("read-12")[解説例「おもちゃのこま」]、よくある誤解）])[
  #strong[(1)]　軸の向きの単位ベクトルを $bold(e)$ とし、点の位置を、軸に平行な部分 $z bold(e)$ と、軸に垂直な部分 $s bold(n)$（$bold(n)$ は単位ベクトル、$s$ は軸からの距離）に分けます。点は半径 $s$ の円を、角速度 $omega$ で回るので、速さは $s omega$ で、向きは円の接線の向き、つまり $bold(e)$ にも $bold(n)$ にも垂直な $bold(e) times bold(n)$ の向き（回る向きと右ねじの決まりで決まる）です。一方
  $ bold(omega) times bold(r) = omega bold(e) times (z bold(e) + s bold(n)) = omega s space bold(e) times bold(n) $
  で（$bold(e) times bold(e) = bold(0)$）、大きさは $omega s$、向きも同じです。したがって $bold(v) = bold(omega) times bold(r)$ で、大きさは軸からの距離と $omega$ の積です。

  物体の2点 P、Q を結ぶ矢印 $bold(A) = bold(r)_upright(P) - bold(r)_upright(Q)$ を時刻で微分すると、$bold(v)_upright(P) - bold(v)_upright(Q) = bold(omega) times bold(r)_upright(P) - bold(omega) times bold(r)_upright(Q) = bold(omega) times bold(A)$ です。

  #strong[(2)]　鉛直上向きを $z$ 軸、この瞬間の円板の軸の向きを $x$ 軸にとります。台の角速度は $(0, 0, 1.5)$~rad/s、台に対する円板の角速度は $(8.0, 0, 0)$~rad/s で、足し合わせると
  $ bold(omega) = (8.0, 0, 1.5) "rad/s", quad abs(bold(omega)) = sqrt(8.0^2 + 1.5^2) approx 8.1 "rad/s" $
  です。

  #strong[(3)]　円板の中心（重心）を通る垂直な軸のまわりの慣性モーメントは $(1 \/ 2) M R^2$ です。縁の軸は重心から $d = R$ なので、平行軸の定理から $I_upright(O) = (1 \/ 2) M R^2 + M R^2 = (3 \/ 2) M R^2$ です。重心が軸の真下から角 $theta$ だけずれると、重力のトルクは $-M g R sin theta$ なので、運動方程式は $(3 \/ 2) M R^2 theta'' = -M g R sin theta approx -M g R theta$ です。周期は
  $ T = 2 pi sqrt(I_upright(O) / (M g d)) = 2 pi sqrt((3 R) / (2 g)) = 2 pi sqrt((3 times 0.10) / (2 times 9.8)) approx 0.78 "s" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　鉛直上向きの単位ベクトルを $bold(e)_z$、支点から重心までの距離を $d$ とします。支点のまわりの重力のトルクは $bold(N) = d bold(e) times (-M g bold(e)_z) = M g d space bold(e)_z times bold(e)$ です。$upright(d) bold(L) \/ upright(d) t = bold(N)$ に $bold(L) = I_3 omega_s bold(e)$ を入れると、トルクは $bold(e)$ に垂直なので $omega_s$ は変わらず
  $ (dif bold(e)) / (dif t) = bold(Omega) times bold(e), quad bold(Omega) = (M g d) / (I_3 omega_s) bold(e)_z $
  です。軸は、鉛直な軸のまわりに角速度 $Omega$ で回ります。数を入れると
  $ Omega = (0.20 times 9.8 times 0.050) / (2.0 times 10^(-4) times 150) approx 3.3 "rad/s" $
  です（$omega_s$ の約 $1 \/ 46$ で、速く回るという近似が成り立っています）。重力のトルクは水平で、角運動量に垂直なので、角運動量は大きさを変えずに、向きだけを水平に変えます。

  軸の向きを表す角運動量が水平に回るので、こまは下へ倒れずに、横へ首を振ります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [慣性系とニュートン力学の相対性原理を述べ、ガリレイ変換で加速度と運動方程式が変わらないことを示すこと。加速する座標系で慣性力を導き、反作用がない理由を説明すること。慣性力を見かけの重力として使い、振り子の周期を求めること。], back: [第5節（ステップ1〜5、慣性系とガリレイ変換の定義、定理「ニュートン力学の相対性原理」、#study-ref("read-15")[解説例「衝突の前後の運動量」]）、第6節（ステップ1〜3、慣性力の定義、#study-ref("read-17")[解説例「エレベーターの中の体重計」]）、第3巻第5節（振り子の周期）])[
  #strong[(1)]　慣性系は、力を受けない物体が、静止し続けるか一定の速度で直線上を動き続けて見える座標系（慣性の法則が成り立つ座標系）です。ガリレイ変換は $bold(r)' = bold(r) - bold(V) t$、$t' = t$ です。時刻で微分すると、$bold(V)$ は一定なので $bold(v)' = bold(v) - bold(V)$、$bold(a)' = bold(a)$ です。S で力を受けない物体は $bold(a) = bold(0)$ なので、S′ でも $bold(a)' = bold(0)$ で、S′ でも慣性の法則が成り立ちます。

  S で $m bold(a) = bold(F)$ が成り立つとします。質量は立場によらず、加速度は $bold(a)' = bold(a)$ です。力は物体どうしの位置の差や速度の差で決まり、それらは
  $ bold(r)'_1 - bold(r)'_2 = bold(r)_1 - bold(r)_2, quad bold(v)'_1 - bold(v)'_2 = bold(v)_1 - bold(v)_2 $
  と S と S′ で同じなので、力も同じ $bold(F)$ です。したがって、S′ でも $m bold(a)' = bold(F)$ が同じ形で成り立ちます。

  慣性系に対して、軸の向きを変えずに一定の速度で動く座標系も慣性系で、運動方程式はどの慣性系でも同じ形で成り立つ、というのがニュートン力学の相対性原理です。

  #strong[(2)]　S′ の原点の位置を $bold(R)(t)$ とすると、$bold(r) = bold(R) + bold(r)'$ で、2回微分すると $bold(a) = bold(A) + bold(a)'$ です。慣性系の運動方程式 $m bold(a) = bold(F)$ に入れて
  $ m bold(a)' = bold(F) - m bold(A) $
  です（$bold(F)$ は物体どうしの位置の差や速度の差で決まるので、S と S′ で同じです）。慣性力 $-m bold(A)$ は、座標系が加速していることを運動方程式の中で埋め合わせるために加えた項で、それをおよぼしている物体がありません。

  作用反作用の法則は、力をおよぼし合う2つの物体の間の関係なので、相手のない慣性力には反作用もありません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　鉛直上向きを正とすると、エレベーターの加速度は $A = -2.5 space "m/s"^2$ です。おもりの質量を $m$ とすると、慣性力 $-m A$ は上向きで、大きさは $2.5 m$ です。重力と慣性力を合わせると、下向きに $m (9.8 - 2.5) = 7.3 m$ で、エレベーターの中では、重力の加速度が $g' = 7.3 space "m/s"^2$ になったのと同じです。周期は
  $ T = 2 pi sqrt(ell / g') = 2 pi sqrt(0.80 / 7.3) approx 2.1 "s" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [回る座標系から見たベクトルの変わり方を導き、回転座標系の運動方程式を作ること。ベクトル三重積で遠心力の向きと大きさを読むこと。遠心力とコリオリ力の大きさと向きを数で求めること。], back: [第7節（ステップ1〜6、回転座標系、遠心力とコリオリ力の定義、#study-ref("read-19")[解説例「回る円板の上のコイン」]）、第3節（ステップ3）、第4巻第3節（ベクトル三重積）])[
  #strong[(1)]　$bold(B) = B'_x bold(e)'_x + B'_y bold(e)'_y + B'_z bold(e)'_z$ と、S′ の単位ベクトルで書きます。S′ から見た変わり方は、単位ベクトルを止まっているとみなして、成分だけを微分した
  $ ((dif bold(B)) / (dif t))_upright(S') = (dif B'_x) / (dif t) bold(e)'_x + (dif B'_y) / (dif t) bold(e)'_y + (dif B'_z) / (dif t) bold(e)'_z $
  です。S から見ると、単位ベクトルは S′ に固定されたベクトルとして $upright(d) bold(e)'_x \/ upright(d) t = bold(omega) times bold(e)'_x$ などと変わるので、積の微分から
  $ ((dif bold(B)) / (dif t))_upright(S) = ((dif bold(B)) / (dif t))_upright(S') + bold(omega) times (B'_x bold(e)'_x + B'_y bold(e)'_y + B'_z bold(e)'_z) = ((dif bold(B)) / (dif t))_upright(S') + bold(omega) times bold(B) $
  です。

  #strong[(2)]　$bold(B) = bold(r)$ とすると、$bold(v) = bold(v)' + bold(omega) times bold(r)$ です。$bold(B) = bold(v)$ とすると
  $ bold(a) = ((dif bold(v)) / (dif t))_upright(S') + bold(omega) times bold(v) $
  です。$bold(omega)$ は S′ から見ても一定なので、右辺の第1項は $bold(v) = bold(v)' + bold(omega) times bold(r)$ を S′ から見て微分した $bold(a)' + bold(omega) times bold(v)'$ で、第2項は $bold(omega) times bold(v)' + bold(omega) times (bold(omega) times bold(r))$ です。

  $m bold(a) = bold(F)$ に入れると
  $ m bold(a)' = bold(F) - 2 m bold(omega) times bold(v)' - m bold(omega) times (bold(omega) times bold(r)) $
  で、遠心力は $-m bold(omega) times (bold(omega) times bold(r))$、コリオリ力は $-2 m bold(omega) times bold(v)'$ です。

  #strong[(3)]　ベクトル三重積の公式から $bold(omega) times (bold(omega) times bold(r)) = bold(omega) (bold(omega) dot bold(r)) - omega^2 bold(r)$ です。$bold(r)$ を $bold(omega)$ に平行な部分と垂直な部分 $bold(r)_perp$ に分けると、$bold(omega) (bold(omega) dot bold(r))$ は平行な部分の $omega^2$ 倍なので、右辺は $-omega^2 bold(r)_perp$ です。遠心力は $m omega^2 bold(r)_perp$ で、軸から垂直に遠ざかる向き、大きさは $m omega^2 s$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　遠心力は $m omega^2 s = 60 times 0.40^2 times 5.0 = 48$~N です。歩く速度は $bold(omega)$ に垂直なので、コリオリ力の大きさは $2 m omega v' = 2 times 60 times 0.40 times 1.5 = 72$~N です。台は反時計回りなので、コリオリ力は、上から見て、歩く向きの右向きです（$bold(omega) = (0, 0, omega)$、$bold(v)' = (-v', 0, 0)$ なら、$-2 m bold(omega) times bold(v)' = (0, 2 m omega v', 0)$ で、$-x$ の向きに歩く人の右は $+y$ の向き）。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [地表での角速度ベクトルの成分から、コリオリ力の水平な成分を求めること。遠心力の成分から、見かけの重力のずれを計算すること。複素数でフーコーの振り子の式を解き、振動面の回り方を求めること。], back: [第8節（ステップ1〜5、図8.1、フーコーの振り子の定義、#study-ref("read-21")[解説例「赤道での見かけの重力」]、#study-ref("read-23")[解説例「北緯35度のフーコーの振り子」]）、第2巻第6・7節（複素数のかけ算と回転）])[
  #strong[(1)]　地軸は北向きと上向きでつくる面の中にあり、上向きと角 $90 degree - lambda$ をなすので、$bold(omega) = (0, omega cos lambda, omega sin lambda)$ です。水平な速度 $bold(v)' = (v_x, v_y, 0)$ では
  $ -2 m bold(omega) times bold(v)' = 2 m omega (sin lambda space v_y, space -sin lambda space v_x, space cos lambda space v_x) $
  で、水平な成分は $2 m omega sin lambda space (v_y, -v_x)$ です。$(v_y, -v_x)$ は $(v_x, v_y)$ を上から見て時計回りに $90 degree$ 回したベクトルなので、$sin lambda > 0$ の北半球では、動く向きの右向きです。

  #strong[(2)]　$omega^2 R = (7.29 times 10^(-5))^2 times 6.37 times 10^6 approx 0.0339 space "m/s"^2$ です。北緯 $60 degree$ で、遠心力による加速度の上向きと南向きの成分は
  $ omega^2 R cos^2 60 degree approx 0.0085 space "m/s"^2, quad omega^2 R cos 60 degree sin 60 degree approx 0.01466 space "m/s"^2 $
  です。見かけの重力の加速度の、下向きの成分は $9.83 - 0.0085 approx 9.82 space "m/s"^2$ で、南向きの成分は $0.01466 space "m/s"^2$ です。地球の中心の向きからのずれの角 $delta$ は
  $ tan delta = 0.01466 / 9.82 approx 1.49 times 10^(-3) $
  で、$delta approx 1.5 times 10^(-3)$~rad、約 $0.086 degree$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2つ目の式に $ii$ をかけて1つ目に足すと、$2 Omega (y' - ii x') = -2 ii Omega (x' + ii y')$ なので、$zeta'' = -omega_0^2 zeta - 2 ii Omega zeta'$ です。$zeta = upright(e)^(-ii Omega t) eta$ を微分すると
  $ zeta' = upright(e)^(-ii Omega t) (eta' - ii Omega eta), quad zeta'' = upright(e)^(-ii Omega t) (eta'' - 2 ii Omega eta' - Omega^2 eta) $
  で、方程式に入れて $upright(e)^(-ii Omega t)$ で割ると、$eta'' - 2 ii Omega eta' - Omega^2 eta = -omega_0^2 eta - 2 ii Omega eta' - 2 Omega^2 eta$、つまり
  $ eta'' = -(omega_0^2 + Omega^2) eta $
  です。係数が実数なので、$eta$ は向きの変わらない直線（または細い楕円）の上を往復します。地面から見た $zeta$ は、それに $upright(e)^(-ii Omega t)$ をかけたもので、往復する線が、上から見て時計回りに角速度 $Omega = omega sin lambda$ で回ります。北緯 $60 degree$ では、1回転の時間は
  $ (23.93 med "時間") / (sin 60 degree) approx 27.6 med "時間" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [衝突径数と散乱角を説明し、剛体球ではね返る粒子の関係を導くこと。散乱断面積を定義し、角の範囲を決めて数えること。2つの粒子の散乱を、換算質量と角運動量保存則で、止まった中心による散乱に直すこと。], back: [第9節（ステップ1〜6、衝突径数と散乱角の定義、散乱断面積の定義、図9.1・9.2、#study-ref("read-25")[解説例「剛体球での散乱角」]）、第6巻第3節（換算質量）、第5巻第5節（角運動量保存則）])[
  #strong[(1)]　粒子が遠くから進んでくる直線と、それに平行で中心を通る直線の距離が衝突径数 $b$ です。粒子が遠くへ去るときの速度の向きが、進んできたときの速度の向きとなす角が散乱角 $theta$ です。剛体球では、なめらかな面の力は面に垂直なので、速度の面に沿う成分は変わらず、弾性衝突なので面に垂直な成分は向きだけが逆になります。当たる点の法線と、入ってきた向きの逆がなす角を $beta$ とすると、はね返った向きも法線と角 $beta$ をなすので、$theta = pi - 2 beta$ です。当たる点の高さから $b = a sin beta$ で、$beta = (pi - theta) \/ 2$ を入れると
  $ b = a sin (pi - theta) / 2 = a cos theta / 2 $
  です。

  #strong[(2)]　単位時間に散乱される粒子の数 $N$ を、入ってくる粒子の流れ $J$（流れに垂直な面を単位時間・単位面積あたりに通る数）で割った面積 $sigma = N \/ J$ が散乱断面積です。剛体球では、流れに垂直な面の上で、半径 $a$ の円の中を通る粒子だけが球に当たるので、$N = J pi a^2$ で、$sigma = pi a^2$ です。散乱角が $120 degree$ より大きくなるのは $b < a cos 60 degree = a \/ 2$ のときなので、その断面積は $pi (a \/ 2)^2 = pi a^2 \/ 4$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2つの粒子の相対位置 $bold(r) = bold(r)_1 - bold(r)_2$ は、換算質量 $mu = m_1 m_2 \/ (m_1 + m_2)$ を使って $mu bold(r)'' = bold(F)(bold(r))$ にしたがいます。これは、質量 $mu$ の1つの粒子が、止まった中心から力を受ける運動と同じです（$m_2 >> m_1$ なら $mu approx m_1$ で、的はほとんど動きません）。遠くでは、粒子は中心に向かう直線から $b$ だけずれた直線の上を速さ $v_0$ で進むので、中心のまわりの角運動量の大きさは $L = mu v_0 b$ です。中心力のトルクは0なので、$L$ は散乱の間ずっと保たれます。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [反発するクーロン力の軌道の式を解き、衝突径数と散乱角の関係を導くこと。立体角と微分断面積を定義し、ラザフォードの散乱公式を導くこと。全体の断面積が無限大になる理由を説明すること。], back: [第10節（ステップ1〜7、図10.1・10.2、立体角と微分断面積の定義、定理「ラザフォードの散乱公式」、#study-ref("read-28")[解説例「剛体球の微分断面積」]）、第9節（ステップ3）、第6巻第6節（距離の逆数 $u = 1 \/ r$ の式）])[
  #strong[(1)]　$A = m kappa \/ L^2$ とおくと、$w = u + A$ は $upright(d)^2 w \/ upright(d) phi^2 = -w$ を満たすので、最も近い点の向きから $phi$ を測って $1 \/ r = C cos phi - A$ です。$cos phi_infinity = A \/ C$ となる $phi = plus.minus phi_infinity$ で $r -> infinity$ になり、粒子は $-phi_infinity$ の向きから入って $phi_infinity$ の向きへ去ります。入ってくるときは $r' -> -v_0$ です。$r' = -(L \/ m)(upright(d) u \/ upright(d) phi)$ と、$phi = -phi_infinity$ での $upright(d) u \/ upright(d) phi = C sin phi_infinity$、$L = m v_0 b$ から
  $ v_0 = L / m C sin phi_infinity, quad C sin phi_infinity = (m v_0) / L = 1 / b $
  で、$C cos phi_infinity = A$ と合わせて $tan phi_infinity = 1 \/ (A b)$ です。軌道は、最も近い点と中心を結ぶ直線について対称なので、$theta = pi - 2 phi_infinity$ で
  $ tan theta / 2 = 1 / (tan phi_infinity) = A b = (m kappa) / (m^2 v_0^2 b^2) b = kappa / (m v_0^2 b) = kappa / (2 E b) $
  です。したがって $b = (kappa \/ (2 E)) cot(theta \/ 2)$ です。

  #strong[(2)]　向きの範囲が、中心を中心とする半径 $R$ の球面から切り取る面積を $R^2$ で割った量が立体角です。散乱角 $theta$ から $theta + upright(d) theta$ の帯の面積は、幅 $R upright(d) theta$、長さ $2 pi R sin theta$ なので、立体角は $upright(d) Omega = 2 pi sin theta space upright(d) theta$ です。立体角 $upright(d) Omega$ に単位時間に散乱される数 $upright(d) N$ を $J upright(d) Omega$ で割った量が微分断面積です。この帯に散乱されるのは、衝突径数が $b$ から $b + upright(d) b$ の輪（面積 $2 pi b abs(upright(d) b)$）を通る粒子なので、$upright(d) N = J dot 2 pi b abs(upright(d) b)$ で
  $ (dif sigma) / (dif Omega) = (2 pi b abs(dif b)) / (2 pi sin theta dif theta) = b / (sin theta) abs((dif b) / (dif theta)) $
  です。$cot x = cos x \/ sin x$ の導関数は、商の微分から $-1 \/ sin^2 x$ です。合成関数の微分と、$sin theta = 2 sin(theta \/ 2) cos(theta \/ 2)$ を使うと
  $ abs((dif b) / (dif theta)) = kappa / (4 E sin^2(theta \/ 2)), quad b / (sin theta) = kappa / (4 E sin^2(theta \/ 2)) $
  なので
  $ (dif sigma) / (dif Omega) = (kappa / (4 E))^2 1 / (sin^4(theta \/ 2)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　散乱角が $theta_0$ より大きくなるのは、衝突径数が $b(theta_0)$ より小さい粒子です。その断面積は、円の面積 $pi b(theta_0)^2 = pi (kappa \/ (2 E))^2 cot^2(theta_0 \/ 2)$ です。$theta_0 -> 0$ では $b(theta_0) -> infinity$ で、これは限りなく大きくなります。クーロン力はどれだけ離れてもはたらくので、どんなに大きな衝突径数で通る粒子も、わずかに曲げられて散乱角が0にならず、散乱されたと数えられるからです。
  ]
]
