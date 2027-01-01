#import "/template/physics.typ": *

#ans-chapter([第8節　オイラーの運動方程式])

#answer("s8.1", [8.1], aim: [主軸のまわりの回転を少しずらして、オイラーの運動方程式を1次の近似で解き、安定か不安定かを判定すること。])[
  #strong[(1)]　ステップ5の式に $I_1 = I_0$、$I_2 = 2 I_0$、$I_3 = 3 I_0$ を入れると
  $ dot.double(epsilon)_1 = ((I_2 - I_3)(I_3 - I_1)) / (I_1 I_2) Omega^2 epsilon_1 = ((-1) dot 2) / (1 dot 2) Omega^2 epsilon_1 = -Omega^2 epsilon_1 $
  で、係数が負なので $epsilon_1$ は単振動し、角振動数は $Omega$ です。

  #strong[(2)]　$omega_1 = Omega + epsilon_1$、$omega_2 = epsilon_2$、$omega_3 = epsilon_3$ とし、小さな量どうしの積を落とすと、2つめと3つめの式は
  $ I_2 dot(epsilon)_2 = (I_3 - I_1) Omega epsilon_3, quad I_3 dot(epsilon)_3 = (I_1 - I_2) Omega epsilon_2 $
  です。1つめを微分して2つめを入れると
  $ dot.double(epsilon)_2 = ((I_3 - I_1)(I_1 - I_2)) / (I_2 I_3) Omega^2 epsilon_2 = (2 dot (-1)) / (2 dot 3) Omega^2 epsilon_2 = -Omega^2 / 3 epsilon_2 $
  で、ずれは角振動数 $Omega \/ sqrt(3)$ で単振動します（安定）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega_2 = Omega + epsilon_2$ のまわりでは、同じように
  $ I_1 dot(epsilon)_1 = (I_2 - I_3) Omega epsilon_3, quad I_3 dot(epsilon)_3 = (I_1 - I_2) Omega epsilon_1 $
  から
  $ dot.double(epsilon)_1 = ((I_2 - I_3)(I_1 - I_2)) / (I_1 I_3) Omega^2 epsilon_1 = ((-1)(-1)) / (1 dot 3) Omega^2 epsilon_1 = Omega^2 / 3 epsilon_1 $
  です。係数が正なので、増える解と減る解があり、増える解は $upright(e)^(lambda t)$ に比例します。$lambda = Omega \/ sqrt(3) approx 0.58 Omega$ です（不安定）。
  ]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [対称な物体の自由な回転の式 $Omega_upright(b)$ を使い、角速度が物体に対して首を振る速さを見積もること。剛体の模型と観測のずれを、模型の仮定から説明すること。])[
  #strong[(1)]　ステップ7から $Omega_upright(b) = ((I_3 - I_1) \/ I_1) omega_3 = ((2 I_1 - I_1) \/ I_1) omega_3 = omega_3$ です。1回まわる時間は $2 pi \/ Omega_upright(b) = 2 pi \/ omega_3$ で、1倍（同じ時間）です。

  #strong[(2)]　$omega_3 = 2 pi \/ (1 med "日")$ なので、周期は $2 pi \/ Omega_upright(b) = (I_1 \/ (I_3 - I_1)) times (1 med "日")$ です。これが 433 日になるのは $(I_3 - I_1) \/ I_1 = 1 \/ 433$ のときで、$1 \/ 305$ より小さい値です。#study-ref("read-8")[解説例「地球の自転軸の揺れ」]のように、実際の地球は自転軸が揺れると変形し、赤道のふくらみが自転軸に少しついていきます。自転軸についていった部分は自転軸のまわりに対称なので、首振りを起こしません。首振りにはたらく $I_3 - I_1$ が剛体の場合より実質的に小さくなり、$Omega_upright(b)$ が小さく、周期が長くなります。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [主軸でない軸のまわりに一定の角速度で回すときの、軸受けのトルクを求めること。物体に固定した座標系では、トルクが角速度と角運動量の外積になることを使う。])[
  #strong[(1)]　物体に固定した座標系では、$bold(L)$ の成分も $bold(omega)$ も一定なので $(upright(d) bold(L) \/ upright(d) t)_upright(S') = bold(0)$ で、この節のステップ2の式から
  $ bold(N) = bold(omega) times bold(L) = omega bold(e)_z times 2 m omega (-a b, 0, a^2) = 2 m omega^2 (0, -a b, 0) $
  です。トルクの大きさは $2 m a b omega^2$ で、向きは棒と軸を含む面に垂直です。物体といっしょに回るので、慣性系から見ると向きが変わり続けます。

  #strong[(2)]　$|bold(N)| = 2 times 0.10 times 0.20 times 0.050 times 50^2 "N" dot "m" = 5.0 "N" dot "m"$ です。
]
]
