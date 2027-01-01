#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [動く電荷の4元電流を求め、連続の式を$partial_mu J^mu = 0$と書いて確かめ、電荷の総量が慣性系によらないことを説明できること。], back: [第1節（ステップ1〜3、定義、#study-ref("read-1")[解説例「電流が流れる導線を、電子と一緒に動く系で見る」]、確認問題1.2）])[
  #strong[(1)]　棒と一緒に動く系では$J^mu = (c rho_0, 0, 0, 0)$で、これは$rho_0 U^mu$です。棒の速さを$V = 0.80 c$とすると、実験室では$gamma = 1 \/ sqrt(1 - 0.64) = 5 \/ 3$で
  $ J^mu = rho_0 gamma (c, V, 0, 0) $
  です。電荷密度と電流密度は
  $ gamma rho_0 = 5 / 3 times 2.0 times 10^(-6) space "C/m"^3 approx 3.3 times 10^(-6) space "C/m"^3 $
  $ gamma rho_0 V = 5 / 3 times 2.0 times 10^(-6) times 2.4 times 10^8 space "A/m"^2 = 8.0 times 10^2 space "A/m"^2 $
  です。

  #strong[(2)]　4元電流で書くと、連続の式は$partial_mu J^mu = 0$です。棒は形を変えずに動くので、ある関数$f$で$rho = f(x - V t)$、$J_x = V f(x - V t)$と書けます。したがって
  $ partial_mu J^mu = 1 / c (partial (c f)) / (partial t) + (partial (V f)) / (partial x) = -V f' + V f' = 0 $
  です（$f'$は$f$をその変数で微分したもの）。電荷の保存は、実験室でも成り立ちます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　棒の断面積は運動に垂直なので変わらず、実験室では長さが$1 \/ gamma$倍に縮みます。電荷密度は$gamma$倍なので、密度$times$断面積$times$長さで数えた電荷の総量は、$gamma$と$1 \/ gamma$が打ち消しあって同じです。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [双対テンソルの成分を完全反対称記号から求め、共変形のマクスウェル方程式で平面電磁波を確かめ、不変量と振幅の変化を説明できること。], back: [第4節（定義、ステップ1〜4、法則、確認問題4.1・4.3）、第5節（法則、ステップ2、式を読む）])[
  #strong[(1)]　$F^(3 0) = -E_z \/ c$、$F^(3 1) = B_y$から
  $ partial_nu F^(3 nu) = 1 / c (partial) / (partial t) (-E_z / c) + (partial B_y) / (partial x) = -((E_0 omega) / c^2 + B_0 k) sin(k x - omega t) = 0 $
  で、$B_0 = -E_0 omega \/ (c^2 k)$です。$F_(1 3) = -B_y$、$F_(0 3) = -E_z \/ c$と、$epsilon^(0 2 1 3) = -1$（0123から入れかえ1回）、$epsilon^(1 2 0 3) = +1$（2回）から、$tilde(F)^(0 2) = epsilon^(0 2 1 3) F_(1 3) = B_y$、$tilde(F)^(1 2) = epsilon^(1 2 0 3) F_(0 3) = -E_z \/ c$です（$rho sigma$と$sigma rho$の2つの項は等しいので、$1 \/ 2$が消えます）。これから
  $ partial_mu tilde(F)^(mu 2) = 1 / c (partial B_y) / (partial t) - (partial) / (partial x) E_z / c = 1 / c (B_0 omega + E_0 k) sin(k x - omega t) = 0 $
  で、$B_0 = -E_0 k \/ omega$です。2つを合わせて$omega^2 = c^2 k^2$、$omega = c k$、$B_0 = -E_0 \/ c$です。$bold(E) times bold(B)$は$bold(e)_z times (-bold(e)_y) = bold(e)_x$の向きなので、$+x$の向きに進みます。

  #strong[(2)]　$bold(E)$は$z$、$bold(B)$は$y$の向きなので$bold(E) dot bold(B) = 0$です。また
  $ B^2 - E^2 / c^2 = (E_0^2 / c^2 - E_0^2 / c^2) cos^2(k x - omega t) = 0 $
  で、どちらの不変量も0です。$F_(mu nu) tilde(F)^(mu nu) = -(4 \/ c) bold(E) dot bold(B)$は、添字がすべて和でつぶれ、$epsilon^(mu nu rho sigma)$の値もどの慣性系でも同じ（$x$の向きのブーストで$epsilon'^(0 1 2 3) = gamma^2 - (gamma beta)^2 = 1$）なので、どの慣性系でも同じ値です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$gamma = 1.25$で、$B_y = -E_z \/ c$なので
  $ E'_z = gamma (E_z + V B_y) = gamma (1 - beta) E_0 cos(k x - omega t) $
  です。$gamma (1 - beta) = 1.25 times 0.40 = 0.50$なので、振幅は$0.50 E_0$です（$sqrt((1 - beta) \/ (1 + beta))$と同じで、光のドップラー効果の比です）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [不変量から消せる場を判定し、場が消える慣性系を求め、力の比を4元力で説明できること。], back: [第5節（法則、ステップ2・3、定義、式を読む）、第3節（ステップ3）])[
  #strong[(1)]　$bold(E) dot bold(B) = 0$です。
  $ B^2 - E^2 / c^2 = (5.0 times 10^(-6))^2 - ((3.0 times 10^3) / (3.0 times 10^8))^2 = -7.5 times 10^(-11) space "T"^2 $
  で負なので、どの慣性系でも$E > c B$で、電場は0にできません。$bold(E) dot bold(B) = 0$なので、磁場を0にできる系があります。

  #strong[(2)]　$x$の向きのブーストで$B'_z = gamma (B_z - V E_y \/ c^2) = 0$とすると
  $ V = (c^2 B_z) / E_y = (9.0 times 10^16 times 5.0 times 10^(-6)) / (3.0 times 10^3) "m/s" = 1.5 times 10^8 "m/s" $
  で、$x$の向きに$c \/ 2$です（$gamma = 2 \/ sqrt(3)$）。電場は
  $ E'_y = gamma (E_y - V B_z) = 2 / sqrt(3) times (3.0 times 10^3 - 7.5 times 10^2) "V/m" approx 2.6 times 10^3 "V/m" $
  で、$E'^2 = E^2 - c^2 B^2$と合います。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　Sでは$F_y = q (E_y - V B_z) = 1.6 times 10^(-19) times 2.25 times 10^3$~N $= 3.6 times 10^(-16)$~Nです。(2)の系では陽子は止まっていて$F'_y = q E'_y approx 4.2 times 10^(-16)$~Nで、比は$gamma approx 1.15$です。4元力の$y$成分は、Sでは$K^2 = gamma F_y$、止まって見える系では$K'^2 = F'_y$で、$x$の向きのブーストで$y$成分は変わらないので、$F'_y = gamma F_y$です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [遅れた時刻を求めてリエナール-ヴィーヒェルトポテンシャルを計算し、いまの位置から出る電場と比べ、ローレンツゲージの条件を確かめられること。], back: [第6節（ステップ1〜4、定義）、第2節（ステップ2・3、定義）、第28巻第9節（リエナール-ヴィーヒェルトポテンシャル）])[
  #strong[(1)]　光が届くのにかかる時間を$tau$とすると、陽子は時刻$-tau$に$(-V tau, 0, 0)$にあり、$c tau = sqrt((V tau)^2 + (3.0 "m")^2)$です。$c^2 (1 - beta^2) tau^2 = (3.0 "m")^2$から
  $ tau = (3.0 "m") / (c sqrt(1 - beta^2)) = (gamma times 3.0 "m") / c = (1.25 times 3.0) / (3.0 times 10^8) "s" = 1.25 times 10^(-8) "s" $
  です。遅れた時刻は$-1.25 times 10^(-8)$~s、位置は$x = -V tau = -2.25$~mです。

  #strong[(2)]　$bold(R) = (2.25, 3.0, 0)$~m、$R = c tau = 3.75$~m、$bold(R) dot bold(V) \/ c = 2.25 times 0.60$~m $= 1.35$~mなので、分母は$3.75 - 1.35 = 2.40$~mです。
  $ phi = (1.6 times 10^(-19) times 9.0 times 10^9) / 2.40 "V" = 6.0 times 10^(-10) "V" $
  です。第2節の式では、$x - V t = 0$なので$r' = 3.0$~mで
  $ (gamma q) / (4 pi epsilon_0 r') = (1.25 times 1.44 times 10^(-9)) / 3.0 "V" = 6.0 times 10^(-10) "V" $
  と同じです。第2節の$A^mu = (phi \/ c, V phi \/ c^2, 0, 0)$では、$phi$が$x - V t$と$y$、$z$だけで決まり、$partial_t phi = -V partial_x phi$なので、$partial_mu A^mu = (partial_t phi + V partial_x phi) \/ c^2 = 0$で、ローレンツゲージの条件を満たします。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　いまの位置（原点）から見てPは真横（$theta = 90 degree$）なので
  $ E = (gamma q) / (4 pi epsilon_0 (3.0 "m")^2) = 1.25 times (1.44 times 10^(-9)) / 3.0^2 "V/m" = 2.0 times 10^(-10) "V/m" $
  で、向きは$+y$、つまり、いまの位置からPへ向かう向きです。遅れた位置$(-2.25 "m", 0, 0)$からPへの向きではありません。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [荷電粒子のラグランジアンと循環座標から、直交する電場と磁場の中の運動を解き、平均の速さ$E \/ B$を導けること。], back: [第7節（ステップ1・2、定義、#study-ref("read-11")[解説例「一様な磁場の中の陽子」]）])[
  #strong[(1)]　$bold(v) dot bold(A) = -B y dot(x)$、$-q phi = q E y$なので
  $ L = 1 / 2 m (dot(x)^2 + dot(y)^2 + dot(z)^2) + q E y - q B y dot(x) $
  です。$L$は$x$を含まないので、$p_x = m dot(x) - q B y$が一定で、はじめ止まって原点にいたので$p_x = 0$です。$z$は$m dot.double(z) = 0$から0のままです（$op("rot") bold(A) = (0, 0, B)$、$-nabla phi = (0, E, 0)$です）。

  #strong[(2)]　$omega = q B \/ m$とおくと、$p_x = 0$から$dot(x) = omega y$です。これを、$y$のラグランジュ方程式$m dot.double(y) = q E - q B dot(x)$に入れると
  $ dot.double(y) = -omega^2 (y - y_0), quad y_0 = (q E) / (m omega^2) = E / (B omega) $
  です。はじめ$y = 0$、$dot(y) = 0$なので
  $ y = y_0 (1 - cos omega t), quad dot(x) = omega y_0 (1 - cos omega t) = E / B (1 - cos omega t) $
  です。$cos omega t$の1周期の平均は0なので、平均の速さは$E \/ B$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$E \/ B = 1.0 times 10^5$~m/s、$omega = q B \/ m approx 9.6 times 10^5$~rad/sで、$y$のいちばん大きい値は$2 y_0 = 2 E \/ (B omega) approx 0.21$~mです。速さはいちばん大きくても$2 E \/ B = 2.0 times 10^5$~m/sで、$v << c$は成り立っています。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [一様な磁場のエネルギー運動量テンソルから磁場の圧力を読みとり、電磁場のラグランジアン密度からアンペール-マクスウェルの法則を導けること。], back: [第9節（ステップ1〜5、定義、式を読む、定理、図9.1、確認問題9.3）、第3節（ステップ1）])[
  #strong[(1)]　電場はなく、磁場は$B_z = B$だけなので、$-sigma_(i j)$の磁場の部分から
  $ T^(0 0) = T^(1 1) = T^(2 2) = B^2 / (2 mu_0), quad T^(3 3) = -B^2 / (2 mu_0) $
  で、ほかの成分は0です。$B^2 \/ (2 mu_0) = 2.0^2 \/ (2 times 4 pi times 10^(-7))$~Pa $approx 1.6 times 10^6$~Paです。

  #strong[(2)]　$x$軸が巻き線と交わる点では、壁の法線は$x$の向きです。中の場から、外向き（$+x$）に壁を通る$x$の向きの運動量の流れは$T^(1 1) = B^2 \/ (2 mu_0) > 0$で、壁の外では場が0なので、これがすべて巻き線に移ります。巻き線は面積あたり$1.6 times 10^6$~N/m²の力で、外へ押されます。ほかの点でも同じで、横向きには磁場の圧力が、磁場の向きには張力（$T^(3 3) < 0$）がはたらきます。$1.6 times 10^6 \/ (1.0 times 10^5) approx 16$で、#box[大気圧のおよそ16倍です。]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$cal(L) = (epsilon_0 \/ 2) E^2 - B^2 \/ (2 mu_0) - rho phi + bold(J) dot bold(A)$のうち、$A_y$を含むのは$bold(J) dot bold(A)$と、$E_y$（$-partial_t A_y$の項）、$B_z = partial_x A_y - partial_y A_x$、$B_x = partial_y A_z - partial_z A_y$です。第9節ステップ3の$A_x$と同じように、$partial cal(L) \/ partial A_y = J_y$、$partial cal(L) \/ partial (partial_t A_y) = -epsilon_0 E_y$、$partial cal(L) \/ partial (partial_x A_y) = -B_z \/ mu_0$、$partial cal(L) \/ partial (partial_z A_y) = B_x \/ mu_0$なので、方程式は
  $ partial_t (-epsilon_0 E_y) + partial_x (-B_z \/ mu_0) + partial_z (B_x \/ mu_0) - J_y = 0 $
  です。時間によらない場では、$(op("rot") bold(B))_y = partial_z B_x - partial_x B_z = mu_0 J_y$です。ゲージ変換では、$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$が$partial_mu partial_nu chi - partial_nu partial_mu chi = 0$だけ変わるので、変わりません。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ラグランジアン密度から場の方程式・分散関係・エネルギー密度を導けること。], back: [第8節（ステップ2〜4、定義、#study-ref("read-13")[解説例「ばねの床に乗った弦」]、#box[確認問題8.2・8.3]）])[
  #strong[(1)]　$partial cal(L) \/ partial (partial_mu u) = -partial^mu u$、$partial cal(L) \/ partial u = -kappa^2 u$なので
  $ partial_mu (-partial^mu u) + kappa^2 u = 0, quad "つまり" quad square u - kappa^2 u = 0 $
  です。

  #strong[(2)]　$u = A cos(bold(k) dot bold(r) - omega t)$では$square u = (omega^2 \/ c^2 - k^2) u$なので
  $ omega^2 / c^2 = k^2 + kappa^2, quad omega = c sqrt(k^2 + kappa^2) $
  です。群速度は
  $ (upright(d) omega) / (upright(d) k) = (c k) / sqrt(k^2 + kappa^2) < c $
  です（位相速度$omega \/ k$は$c$より大きくなります）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$partial^0 u = -(1 \/ c) u_t$なので
  $ T^(0 0) = partial^0 u partial^0 u - cal(L) = 1 / (2 c^2) u_t^2 + 1 / 2 abs(nabla u)^2 + 1 / 2 kappa^2 u^2 $
  で、2乗の和なので負になりません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [動く電荷の電場と磁場から、並んで進む電荷の間の力を求め、相対論的な荷電粒子の作用が慣性系によらないわけを説明できること。], back: [第5節（法則、手が止まりやすいところ）、第6節（ステップ1、定義、式を読む）、第7節（ステップ4・5、定義、式を読む）])[
  #strong[(1)]　止まった2つの陽子のクーロン力で、$F_0 = e^2 \/ (4 pi epsilon_0 d^2)$の反発です。

  #strong[(2)]　運動に垂直な隔たり$d$はどちらの系でも同じです。もう一方の陽子の位置は、動く陽子から真横（$theta = 90 degree$）なので
  $ E_y = (gamma e) / (4 pi epsilon_0 d^2), quad B_z = V / c^2 E_y $
  です（$bold(B) = bold(V) times bold(E) \/ c^2$）。速度$V bold(e)_x$の陽子が受ける力の$y$成分は、$(bold(V) times bold(B))_y = -V B_z$から
  $ F_y = e (E_y - V B_z) = e E_y (1 - beta^2) = gamma (1 - beta^2) F_0 = F_0 / gamma $
  です。電場の力は止まっているときの$gamma$倍に強くなりますが、磁場の引力（電場の力の$beta^2$倍）を差し引くと、$F_0$より弱くなります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$beta = 0.99$では$1 \/ gamma = sqrt(1 - 0.9801) approx 0.14$で、力は$F_0$の約0.14倍です。一方の陽子（質量$m$）の作用は、もう一方が作る4元ポテンシャル$A_mu$で$integral (-m c^2 dif tau + e A_mu dif x^mu)$です。固有時$dif tau$も、4元ベクトルの内積$A_mu dif x^mu$も、どの慣性系でも同じ値なので、作用も、それを停留させる運動も、どの慣性系でも同じです。
  ]
]
