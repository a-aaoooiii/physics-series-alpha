#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [回転を成分で計算し、回転の回転の公式を確かめること。外積を成分で計算し、$bold(e)_z times (bold(e)_z times bold(b)) = -bold(b)$ を示すこと。], back: [第16巻第2・7節（回転、回転の回転の公式）、第4巻第3節（外積、ベクトル三重積）。この巻では第1節（波動方程式の導き方）、第2節（$bold(B) = hat(bold(k)) times bold(E) \/ c$）、第4節（$bold(S) = c u hat(bold(k))$）で使います。])[
  #strong[(1)]　$F_z = sin k x$ だけが0でないので
  $ op("rot") bold(F) = (0, thin -k cos k x, thin 0), quad op("rot") (op("rot") bold(F)) = (0, thin 0, thin k^2 sin k x) $
  です。一方、$op("div") bold(F) = partial F_z \/ partial z = 0$ で、$nabla^2 bold(F) = (0, 0, -k^2 sin k x)$ なので
  $ nabla (op("div") bold(F)) - nabla^2 bold(F) = (0, thin 0, thin k^2 sin k x) $
  で、一致します。

  #strong[(2)]　$bold(e)_z times bold(e)_x = bold(e)_y$、$bold(e)_z times bold(e)_y = -bold(e)_x$ なので、$bold(e)_z times bold(b) = (-b_y, b_x, 0)$ です。もう1回かけると、$bold(e)_z times (-b_y, b_x, 0) = (-b_x, -b_y, 0) = -bold(b)$ です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [進行波が波動方程式を満たすことを示し、平面波の波数ベクトルから波長・角振動数・向きを読むこと。分散関係から位相速度と群速度を求めること。], back: [第11巻第3・4・9・10節（ダランベールの解、正弦波と位相速度、群速度、平面波と波数ベクトル）。この巻では第1・2節（電磁波の波動方程式、平面電磁波）、第7節（光の群速度）で使います。])[
  #strong[(1)]　$f'$ を $f$ をその変数で微分したものとすると、合成関数の微分から、$partial u \/ partial t = -v f'$、$partial^2 u \/ partial t^2 = v^2 f''$、$partial^2 u \/ partial x^2 = f''$ なので、$partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ です。

  #strong[(2)]　$abs(bold(k)) = sqrt(6.0^2 + 8.0^2) = 10$~rad/m なので、波長は $2 pi \/ 10 approx 0.63$~m です。角振動数は $omega = v abs(bold(k)) = 3.0 times 10^9$~rad/s、進む向きは $bold(k) \/ abs(bold(k)) = (0, 0.60, 0.80)$ です。

  #strong[(3)]　位相速度は $v_"p" = omega \/ k = sqrt(Omega^2 + v^2 k^2) \/ k$、群速度は
  $ v_"g" = (upright(d) omega) / (upright(d) k) = (v^2 k) / sqrt(Omega^2 + v^2 k^2) = (v^2 k) / omega $
  です。積は $v_"p" v_"g" = (omega \/ k)(v^2 k \/ omega) = v^2$ です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [強制振動の複素振幅を求め、共鳴での振幅と位相の遅れを読むこと。2つの振動の積の時間平均を求めること。], back: [第3巻第7・9・10節（複素表示、強制振動と共鳴、複素表示の時間平均）。この巻では第4節（強度の時間平均）、第6節（ローレンツ模型）で使います。])[
  #strong[(1)]　$x = op("Re")[A ee^(-ii omega t)]$ を入れると、微分は $-ii omega$ をかけることなので
  $ (-omega^2 - ii gamma omega + omega_0^2) A = f_0, quad A = f_0 / (omega_0^2 - omega^2 - ii gamma omega) $
  です。$omega = omega_0$ では $A = f_0 \/ (-ii gamma omega_0) = ii f_0 \/ (gamma omega_0)$ なので、振幅は $f_0 \/ (gamma omega_0)$、位相の遅れは $arg A = pi \/ 2$ です。

  #strong[(2)]　複素振幅は $a$ と $b ee^(ii phi)$ なので、$chevron.l x y chevron.r = (1 \/ 2) op("Re")[a overline(b ee^(ii phi))] = (1 \/ 2) a b cos phi$ です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [真空のマクスウェル方程式を書き、場のエネルギー密度・ポインティングベクトル・運動量の密度を計算すること。], back: [第21巻第3〜5節（マクスウェル方程式、ポインティングの定理、電磁場の運動量）。この巻では第1節（波動方程式）、第4節（強度と放射圧）で使います。])[
  #strong[(1)]
  $ op("div") bold(E) = 0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = mu_0 epsilon_0 (partial bold(E)) / (partial t) $
  です。

  #strong[(2)]　エネルギー密度は $u = epsilon_0 E_0^2 \/ 2 + B_0^2 \/ (2 mu_0)$ です。$bold(e)_x times bold(e)_y = bold(e)_z$ なので、ポインティングベクトルは $bold(S) = (E_0 B_0 \/ mu_0) bold(e)_z$、運動量の密度は $epsilon_0 bold(E) times bold(B) = epsilon_0 E_0 B_0 bold(e)_z$ で、$bold(S) \/ c^2$ に等しくなります。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [線形な誘電体で電束密度と分極を求めること。自由な電荷も電流もない一様な線形の物質のマクスウェル方程式を書くこと。], back: [第22巻第3・7・8節（電束密度と比誘電率、透磁率、物質中のマクスウェル方程式）。この巻では第5節（物質中の電磁波）で使います。])[
  #strong[(1)]　電束密度は $D = epsilon_"r" epsilon_0 E = 4 times 8.85 times 10^(-12) times 1.0 times 10^2 approx 3.5 times 10^(-9)$~C/m²、分極は $P = D - epsilon_0 E = 3 epsilon_0 E approx 2.7 times 10^(-9)$~C/m² です。

  #strong[(2)]　$bold(D) = epsilon bold(E)$、$bold(H) = bold(B) \/ mu$ を入れ、$epsilon$、$mu$ が場所によらないことを使うと
  $ op("div") bold(E) = 0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = epsilon mu (partial bold(E)) / (partial t) $
  です。
]
]
