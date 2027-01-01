#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [商の微分と合成関数の微分で、三角関数の比を微分すること。定積分を計算すること。定数の項がある単振動の式を、定数をなくす変数に直して解くこと。], back: [第1巻第3節（商の微分、合成関数の微分）、第2巻第3節（三角関数の微分）、第1巻第5節（定積分）、第6巻第6節（ステップ4、軌道の式を単振動の式に直す）、第3巻第5節（単振動）。この巻では第10節で使います])[
  #strong[(1)]　$x = theta \/ 2$ とおくと $f = cos x \/ sin x$ です。商の微分から
  $ (dif f) / (dif x) = ((-sin x) sin x - cos x cos x) / (sin^2 x) = -(sin^2 x + cos^2 x) / (sin^2 x) = -1 / (sin^2 x) $
  です。$upright(d) x \/ upright(d) theta = 1 \/ 2$ なので、合成関数の微分から
  $ f'(theta) = -1 / (2 sin^2(theta \/ 2)) $
  です。

  #strong[(2)]　$(-cos theta)' = sin theta$ なので
  $ integral_0^(pi \/ 3) 2 pi sin theta dif theta = 2 pi [-cos theta]_0^(pi \/ 3) = 2 pi (1 - 1 / 2) = pi $
  です。

  #strong[(3)]　右辺の定数をなくすために $w = u - 2$ とおくと、$w'' = u''$ なので
  $ w'' = -w $
  です。これは単振動の式なので、一般解は $w = A cos phi + B sin phi$ です。初めの条件から $w(0) = u(0) - 2 = 1 = A$、$w'(0) = u'(0) = 0 = B$ なので、$u = 2 + cos phi$ です。
]
]

#answer("in2", [2], kind: [入口テスト], aim: [外積を成分で計算すること。ベクトル三重積の公式を使うこと。円を回る点の速度と加速度を、位置ベクトルの微分で求めること。], back: [第4巻第3節（外積、ベクトル三重積）、第4巻第4節（位置・速度・加速度のベクトル、等速円運動）。この巻では第1・3〜8節で使います])[
  #strong[(1)]　外積の成分の式から
  $ bold(A) times bold(B) = (2 times 3 - 0 times 1, quad 0 times 0 - 1 times 3, quad 1 times 1 - 2 times 0) = (6, -3, 1) $
  です。$bold(A)$ との内積は $6 - 6 + 0 = 0$、$bold(B)$ との内積は $0 - 3 + 3 = 0$ なので、どちらにも垂直です。

  #strong[(2)]　ベクトル三重積の公式 $bold(A) times (bold(B) times bold(C)) = bold(B) (bold(A) dot bold(C)) - bold(C) (bold(A) dot bold(B))$ で、$bold(B)$ を $bold(A)$ に、$bold(C)$ を $bold(B)$ に置きかえると
  $ bold(A) times (bold(A) times bold(B)) = bold(A) (bold(A) dot bold(B)) - bold(B) (bold(A) dot bold(A)) $
  です。$bold(A) dot bold(B) = 0 + 2 + 0 = 2$、$bold(A) dot bold(A) = 1 + 4 + 0 = 5$ なので
  $ bold(A) times (bold(A) times bold(B)) = 2 (1, 2, 0) - 5 (0, 1, 3) = (2, -1, -15) $
  です。(1) の $(6, -3, 1)$ と $bold(A)$ の外積を直接計算しても、同じになります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R$ と $omega$ は定数なので、成分ごとに微分すると
  $ bold(v) = (-R omega sin omega t, R omega cos omega t, 0), quad bold(a) = (-R omega^2 cos omega t, -R omega^2 sin omega t, 0) $
  です。$bold(a) = -omega^2 (R cos omega t, R sin omega t, 0) = -omega^2 bold(r)$ で、加速度は中心を向き、大きさは $R omega^2$ です。
  ]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [平行軸の定理で慣性モーメントを求めること。トルクを外積で求めること。中心力では角運動量が保存されることを説明すること。], back: [第5巻第9節（慣性モーメント、平行軸の定理）、第5巻第4節（トルク）、第5巻第5節（中心力、角運動量保存則）。この巻では第1・2・4・9・10節で使います])[
  #strong[(1)]　重心から一端の軸までの距離は $L \/ 2$ なので
  $ I = (M L^2) / 12 + M (L / 2)^2 = (M L^2) / 12 + (M L^2) / 4 = (M L^2) / 3 $
  です。

  #strong[(2)]　位置を $bold(r) = (0.50, 0, 0)$~m、力を $bold(F) = (0, 2.0, 0)$~N とすると、トルクは
  $ bold(N) = bold(r) times bold(F) = (0 times 0 - 0 times 2.0, quad 0 times 0 - 0.50 times 0, quad 0.50 times 2.0 - 0 times 0) = (0, 0, 1.0) "N" dot "m" $
  です。$z$ 軸のまわりに、上から見て反時計回りのトルクです。

  #strong[(3)]　力の中心を O とすると、O のまわりの角運動量の変わり方は、O のまわりのトルク $bold(r) times bold(F)$ に等しくなります。中心力は、O から質点への位置ベクトル $bold(r)$ と平行なので、$bold(r) times bold(F) = bold(0)$ です。トルクが0なので、角運動量は変わりません。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [慣性の法則を述べること。換算質量を計算すること。運動量保存則で衝突の後の速さを求め、運動エネルギーの変化を計算すること。], back: [第1巻第7節（慣性の法則）、第6巻第3節（換算質量）、第5巻第1・2節（運動量保存則、非弾性衝突）、第1巻第9節（運動エネルギー）。この巻では第5・9節で使います])[
  #strong[(1)]　合力が0の物体は、静止し続けるか、一定の速度で直線上を動き続けます。

  #strong[(2)]　$mu = (m times 3 m) \/ (m + 3 m) = 3 m^2 \/ (4 m) = (3 \/ 4) m$ です。

  #strong[(3)]　運動量保存則から $3.0 times 2.0 = (3.0 + 1.0) u$ で、$u = 1.5$~m/s です。運動エネルギーは、ぶつかる前が $(1 \/ 2) times 3.0 times 2.0^2 = 6.0$~J、後が $(1 \/ 2) times 4.0 times 1.5^2 = 4.5$~J なので、$1.5$~J 失われました。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [振り子の周期を求めること。複素数のかけ算が回転であることを使うこと。単振動の式を初めの条件で解くこと。], back: [第3巻第5節（振り子の周期）、第2巻第6・7節（複素数のかけ算と回転、オイラーの公式）、第3巻第1節（ばねの運動方程式の一般解）。この巻では第4・6・8〜10節で使います])[
  #strong[(1)]　$T = 2 pi sqrt(ell \/ g) = 2 pi sqrt(0.40 \/ 9.8) approx 1.27$~s です。

  #strong[(2)]　オイラーの公式から $upright(e)^(ii pi \/ 2) = cos(pi \/ 2) + ii sin(pi \/ 2) = ii$ なので
  $ (1 + ii) upright(e)^(ii pi \/ 2) = ii (1 + ii) = ii + ii^2 = -1 + ii $
  です。大きさ1の $upright(e)^(ii pi \/ 2)$ をかけることは、原点のまわりに $pi \/ 2$（$90 degree$）だけ反時計回りに回すことです。

  $1 + ii$ を表す点 $(1, 1)$ が、$(-1, 1)$ に移ります。

  #strong[(3)]　$x'' = -4 x$ の一般解は $x = A cos 2 t + B sin 2 t$ です。初めの条件から $x(0) = A = 1$、$x'(0) = 2 B = 0$ なので、$x(t) = cos 2 t$ です。
]
]
