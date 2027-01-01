#import "/template/companion.typ": *

#solution([10], level: "kihon", title: [軸が水平のこま：近似がちょうど正しい傾き], aim: [傾きが一定の条件を特別な角で読み、有効ポテンシャルの2次の近似から章動の角振動数を求めること。], fuda: "13-9", back: [第9節の、傾きが一定の歳差運動の条件と、有効ポテンシャル])[
  #plan[(1) は、運動方程式に $theta = 90 degree$、$dot.double(theta) = 0$ を入れるだけです。$cos 90 degree = 0$ なので、$dot(phi)^2$ の項が消えます。もう1つの解の行方は、$90 degree$ の少し手前の式で調べます。

  (2) は、$sin theta = cos u$、$cos theta = -sin u$ を $u$ の2次まで近似して、$U_"eff"$ に入れます。$u$ の1次の項が消える条件が (1) と同じになり、2次の項の係数が「ばね定数」の役目をします。]
  #solve[
    #strong[(1)]　$theta = 90 degree$ では $sin theta = 1$、$cos theta = 0$ です。傾きが一定なので $dot.double(theta) = 0$ とおくと
    $ 0 = -I_3 omega_3 dot(phi) + M g d quad "より" quad dot(phi) = (M g d) / (I_3 omega_3) $
    です。途中で何も捨てていないので、速く回るこまの近似の式が、この傾きでは、こまの速さによらずちょうど成り立ちます。

    $theta_0 < 90 degree$ では、$sin theta_0$ で割ると $dot(phi)$ の2次方程式 $I_1 cos theta_0 dot(phi)^2 - I_3 omega_3 dot(phi) + M g d = 0$ になります。解の公式から、速いほうの値は
    $ dot(phi)_"速" = (I_3 omega_3 + sqrt(I_3^2 omega_3^2 - 4 I_1 M g d cos theta_0)) / (2 I_1 cos theta_0) $
    です。$theta_0$ が $90 degree$ に近づくと、分子は $2 I_3 omega_3$ に近づき、分母は0に近づくので、$dot(phi)_"速"$ は限りなく大きくなります。$90 degree$ では2次の項がなくなって1次方程式になり、解は1つだけ残ります。
    #kotae[$dot(phi) = M g d \/ (I_3 omega_3)$。近似の式が、ちょうど成り立つ。\ 速いほうの値は、$theta_0$ を $90 degree$ に近づけると限りなく大きくなり、$90 degree$ ではなくなる。]

    #strong[(2)]　$theta = 90 degree + u$ なので、$u$ の2次まで近似すると、次のようになります。
    $ cos theta = -sin u approx -u, quad sin^2 theta = cos^2 u approx (1 - u^2 / 2)^2 approx 1 - u^2 $
    $sin^2 theta$ の逆数は、同じ近似で $1 + u^2$ です。これらを $U_"eff"$ に入れると
    $ U_"eff" approx 1 / (2 I_1) (p_phi + p_psi u)^2 (1 + u^2) - M g d u $
    です。展開して、$u$ の3次以上の項を落とします。
    $ U_"eff" approx p_phi^2 / (2 I_1) + ((p_phi p_psi) / I_1 - M g d) u + (p_phi^2 + p_psi^2) / (2 I_1) u^2 $

    $theta = 90 degree$ では $p_phi = I_1 dot(phi)$ なので、(1) の運動では $p_phi p_psi \/ I_1 = dot(phi) I_3 omega_3 = M g d$ です。$u$ の1次の項はちょうど消えて、$u = 0$ は $U_"eff"$ の傾きが0の点になります。

    2次の項の係数は、$p_psi != 0$ なので必ず正です。$u = 0$ は谷の底で、傾きが少しずれても、$90 degree$ のまわりで揺れるだけです。$(1 \/ 2) I_1 dot(u)^2 + (1 \/ 2) [(p_phi^2 + p_psi^2) \/ I_1] u^2$ が一定の運動は、質量を $I_1$、ばね定数を $(p_phi^2 + p_psi^2) \/ I_1$ とした単振動と同じ形なので、章動の角振動数 $omega_upright(n)$ は次の式です。
    $ omega_upright(n) = sqrt((p_phi^2 + p_psi^2) / I_1^2) = sqrt(p_phi^2 + p_psi^2) / I_1 $
    #kotae[$u^2$ の係数 $(p_phi^2 + p_psi^2) \/ (2 I_1)$ が正なので、谷の底で安定。\ 章動の角振動数は $sqrt(p_phi^2 + p_psi^2) \/ I_1$。]

    #strong[(3)]　$M g d = 0.98$~N·m、$p_psi = I_3 omega_3 = 0.49$~kg·m²/s なので、$dot(phi) = 0.98 \/ 0.49 = 2.0$~rad/s です。

    $p_phi = I_1 dot(phi) = 0.025$~kg·m²/s は、$p_psi$ の20分の1ほどです。2乗すると400分の1ほどなので、$sqrt(p_phi^2 + p_psi^2)$ は $p_psi$ とほとんど同じ $0.49$ で
    $ omega_upright(n) approx 0.49 / (1.25 times 10^(-2)) approx 39 $
    より、およそ $39$~rad/s です。軸が1周する時間は $2 pi \/ dot(phi)$、章動1回の時間は $2 pi \/ omega_upright(n)$ なので、1周のあいだの回数は $omega_upright(n) \/ dot(phi) approx 39 \/ 2.0 approx 20$ 回です。軸がおよそ3秒で1周するあいだに、傾きが20回ほど細かく揺れます。
    #kotae[$dot(phi) = 2.0$~rad/s、章動の角振動数はおよそ $39$~rad/s。1周のあいだにおよそ20回。]
  ]
  #verify(
    limit: [重力がない（$g = 0$）とき、$dot(phi) = 0$、$p_phi = 0$ で、軸は止まったままです。軸を軽くたたくと、角振動数 $I_3 omega_3 \/ I_1$ の章動だけが起こります。重力がなくても残る、こま自身の首振りです。],
    other: [(1) を、角運動量のベクトルで確かめます。軸が水平で $dot(phi)$ が一定のとき、角運動量は、軸の向き（水平）の $I_3 omega_3$ と、鉛直な $I_1 dot(phi)$ の和です。鉛直な成分は変わらず、水平な成分は大きさを保って角速度 $dot(phi)$ で回るので、変わる割合は $I_3 omega_3 dot(phi)$ です。これが重力のトルク $M g d$ に等しいので、近似なしに (1) の式が出ます。傾いた軸では、$I_1 dot(phi)$ の分も水平な成分をもつので、余分な項が現れます。],
  )
  #pitfall[
    - (2) で、$dot(phi)$ を一定とみなして、運動方程式を $u$ の1次まで近似する→一定なのは $dot(phi)$ ではなく $p_phi$ で、傾きが変わると $dot(phi)$ も変わります。→この誤りでは角振動数が $dot(phi)$ と同じ $2.0$~rad/s になり、$g = 0$ で0になります。上の「極限」の、重力がなくても残る首振りと合いません。
    - (1) で、2次方程式の解の公式に $cos theta_0 = 0$ を入れて、分母が0だから「解がない」と答える→$cos theta_0 = 0$ では、もとの式が2次方程式ではありません。→運動方程式に戻って $theta = 90 degree$ を入れれば、1次方程式だとわかります。
  ]
  #further[$p_phi$ は角運動量の鉛直な成分、$p_psi$ は軸の向き（水平）の成分です。$sqrt(p_phi^2 + p_psi^2)$ は角運動量の大きさ $|bold(L)|$ にあたるので、章動の角振動数は $|bold(L)| \/ I_1$ と読めます。重力がないときの対称な物体の首振りの速さも、同じ $|bold(L)| \/ I_1$ です。章動は、その首振りが重力の中で見えているものと言えます。]
]
