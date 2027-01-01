#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [光電効果の測定から$h$と仕事関数を求め、光子の考え方と古典物理の破れを説明し、電子のド・ブロイ波長を見積もれること。], back: [第1節（ステップ1・3〜5、「光電効果」の定義・「ド・ブロイ波長」の定義、#box[#study-ref("read-1")[解説例「54~eVの電子の回折」]]）])[
  #strong[(1)]　2~つの波長で$e V_0 = h c slash lambda - W$を書いて引きます。$1 slash 250 - 1 slash 350 = 1 slash 875$なので
  $ e (2.46 - 1.04) "V" = (h c) / (875 "nm"), quad h c = 1.42 "eV" times 875 "nm" = 1242.5 "eV·nm" $
  で、1~eV·nm $= 1.60 times 10^(-28)$~J·mから$h = 1242.5 times 1.60 times 10^(-28) slash (3.00 times 10^8)$~J·s $approx 6.63 times 10^(-34)$~J·s、仕事関数は$W = 1242.5 slash 250 - 2.46 approx 2.51$~eVです（350~nmでも同じ）。

  #strong[(2)]　$K_"max" = 2.46$~eV $= 3.94 times 10^(-19)$~Jで、電子の速さは光の速さよりずっと小さいので
  $ p = sqrt(2 m K) = sqrt(2 times 9.11 times 10^(-31) times 3.94 times 10^(-19)) "kg·m/s" approx 8.47 times 10^(-25) "kg·m/s" $
  です。$lambda = h slash p approx 7.8 times 10^(-10)$~m $= 0.78$~nmです。

  #strong[(3)]　600~nmの光子のエネルギーは$1240 slash 600 approx 2.07$~eVで、$W = 2.51$~eVより小さいので、光子1~個では電子を外に出せません。光を強くすると光子の数がふえるだけで、1~個のエネルギーは変わらないので、やはり電子は出ません。光を波と考えると、強くすればどの振動数でも電子が出るはずで、飛び出す電子の運動エネルギーも光の強さで大きくなるはずです。実際には、運動エネルギーの最大値は振動数だけで決まります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　円運動する電子は加速度をもつので、電磁波を出してエネルギーを失い、約$10^(-11)$~sで原子核に落ちるはずです。出る光の振動数も連続に変わるはずです。実際の原子は約0.1~nmの大きさを保ち、とびとびの波長の光だけを出します。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [波動関数を規格化してある範囲に見つかる確率を求め、確率ではなく振幅を足すことを説明し、規格化が保たれることを示せること。], back: [第2節（ステップ2〜4、2~つの定義、#study-ref("read-2")[解説例「指数関数の形の波動関数」]）、第5節（ステップ3）])[
  #strong[(1)]　$|psi|^2 = A^2 (a^2 - x^2)^2 = A^2 (a^4 - 2 a^2 x^2 + x^4)$は偶関数なので
  $ integral_(-a)^a |psi|^2 dif x = 2 A^2 (a^5 - (2 a^5) / 3 + a^5 / 5) = (16 a^5) / 15 A^2 $
  です。この積分を1とおくと、$A = sqrt(15 slash (16 a^5))$です。

  #strong[(2)]　同じように、$x = a slash 2$までの積分は
  $ 2 A^2 (a^4 dot a / 2 - (2 a^2) / 3 (a / 2)^3 + 1 / 5 (a / 2)^5) = 2 A^2 a^5 (1 / 2 - 1 / 12 + 1 / 160) = (203 a^5) / 240 A^2 $
  で、確率は$(203 slash 240) times (15 slash 16) = 203 slash 256 approx 0.79$です。

  #strong[(3)]　2~つとも開けると振幅は$psi_1 + psi_2$です。位相の差$delta$は場所で変わり、$|psi_1| = 2 |psi_2|$なので
  $ |psi_1 + psi_2|^2 = |psi_1|^2 + |psi_2|^2 + 2 |psi_1| |psi_2| cos delta = (5 + 4 cos delta) |psi_2|^2 $
  です。最大は9~倍（$delta = 0$）、最小は1~倍（$delta = pi$）です。1~つずつ開けたときの和は5~倍で、位相の差で決まる$4 cos delta$の項（干渉の項）がありません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　確率の連続の式を全体で積分すると$upright(d) slash upright(d) t integral |psi|^2 dif x = j(-infinity) - j(infinity)$で、遠くでは$j = 0$なので、全体の確率は1のままです。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ド・ブロイの関係で波数・角振動数・位相速度・群速度を求め、一定の#box[ポテンシャル]の中の波長としみ出しを計算し、平面波の微分からシュレディンガー方程式を導いて、その形の意味を説明できること。], back: [第3節（ステップ1〜5、「ド・ブロイの関係」の定義・「物質波の群速度」の定義）、第4節（ステップ1〜3・5・6、#study-ref("read-4")[解説例「電子の波長としみ出し」]）])[
  #strong[(1)]　$K = 10$~eV $= 1.60 times 10^(-18)$~Jなので、$p = sqrt(2 m K) approx 1.707 times 10^(-24)$~kg·m/sです。
  $ k = p / ℏ approx 1.62 times 10^10 space "m"^(-1), quad omega = E / ℏ = (1.60 times 10^(-18)) / (1.055 times 10^(-34)) "rad/s" approx 1.52 times 10^16 "rad/s" $
  で、位相速度は$omega slash k approx 9.37 times 10^5$~m/s、群速度は$upright(d) omega slash upright(d) k = ℏ k slash m approx 1.87 times 10^6$~m/sです。群速度は粒子の速さ$p slash m$に等しく、位相速度はその半分です。

  #strong[(2)]　6.0~eVの場所では、運動エネルギーが4.0~eVです。
  $ p' = sqrt(2 m times 4.0 "eV") approx 1.080 times 10^(-24) "kg·m/s", quad lambda = (2 pi ℏ) / p' approx 6.1 times 10^(-10) "m" $
  で、波長は0.61~nmです（10~eVのときの$sqrt(10 slash 4)$~倍）。

  14~eVの場所ではポテンシャルエネルギーが4.0~eV大きく、$psi$は$ee^(-kappa x)$と減ります。
  $ kappa = sqrt(2 m (V - E)) / ℏ approx 1.02 times 10^10 space "m"^(-1) $
  で、確率密度は$ee^(-2 kappa x)$なので、$1 slash ee$になる距離は$1 slash (2 kappa) approx 0.049$~nmです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平面波$psi = ee^(ii (k x - omega t))$では$ii ℏ partial psi slash partial t = ℏ omega psi = E psi$、$-ℏ^2 partial^2 psi slash partial x^2 = ℏ^2 k^2 psi = p^2 psi$です。自由な粒子の$E = p^2 slash (2 m)$にあてはめると、$ii ℏ partial psi slash partial t = -(ℏ^2 slash (2 m)) partial^2 psi slash partial x^2$になります。時刻について1~階なので、ある時刻の$psi$だけで、その後の$psi$がすべて決まります。拡散方程式では、$ee^(ii k x)$の成分が$ee^(-D k^2 t)$のように減って、形がならされます。#box[シュレディンガー]方程式は$D$を虚数$ii ℏ slash (2 m)$にした形で、$ee^(ii k x)$の成分は$ee^(-ii ℏ k^2 t slash (2 m))$と位相が回るだけになり、減りません。$ii$のおかげで、波は減らずに進み、全体の確率が保たれます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [2~つの向きの波の確率流を計算し、確率の連続の式から、定常状態で確率流が場所によらないことを説明できること。], back: [第5節（ステップ4、「確率流と確率の連続の式」の定義、#box[#study-ref("read-5")[解説例「右向きと左向きの波を重ねた波」]]）、第6節（ステップ4）])[
  #strong[(1)]　$r = -1 slash 2$、$t = 1 slash 2$です。$x < 0$では$psi' = ii k (ee^(ii k x) - r ee^(-ii k x))$なので
  $ psi^* psi' = ii k (1 - |r|^2) + ii k (z - z^*), quad z = r^* ee^(2 ii k x) $
  です。$z - z^*$は純虚数なので、$ii k (z - z^*)$は実数で、虚部には入りません。したがって
  $ j = ℏ / m op("Im")(psi^* psi') = (ℏ k) / m (1 - |r|^2) = 3 / 4 dot (ℏ k) / m $
  です。$x > 0$では$j = (ℏ k' slash m) |t|^2 = (3 ℏ k slash m)(1 slash 4) = (3 slash 4)(ℏ k slash m)$で、等しくなります。

  #strong[(2)]　来る波の確率流は$ℏ k slash m$です。はね返る割合は$|r|^2 = 1 slash 4$、通り抜ける割合は$(k' slash k) |t|^2 = 3 slash 4$で、和は1です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x < 0$の確率密度は$1 + |r|^2 + 2 op("Re")(r^* ee^(2 ii k x))$で、来る波とはね返る波の干渉で波打ちます。しかし、これは定常状態なので確率密度は時刻によらず、確率の連続の式から$partial j slash partial x = 0$です。したがって、確率流はどこでも同じです。式の上では、逆向きに進む2~つの波の干渉の項が、確率流では打ち消し合っています。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [無限井戸のエネルギー固有値と光の波長を求め、ある範囲に見つかる確率を計算し、エネルギーがとびとびで0にならない理由を境界条件から説明できること。], back: [第7節（ステップ1〜4、「無限井戸」の定義、#box[#study-ref("read-7")[解説例「原子の大きさと原子核の大きさの井戸」]]）])[
  #strong[(1)]　$E_1 = pi^2 ℏ^2 slash (2 m L^2)$に数を入れると
  $ E_1 = (9.87 times (1.055 times 10^(-34))^2) / (2 times 9.11 times 10^(-31) times (0.50 times 10^(-9))^2) "J" approx 2.41 times 10^(-19) "J" approx 1.51 "eV" $
  で、$E_2 = 4 E_1 approx 6.03$~eV、$E_3 = 9 E_1 approx 13.6$~eVです。

  #strong[(2)]　$E_2 - E_1 = 3 E_1 approx 4.52$~eVなので、$lambda = 1240 slash 4.52$~nm $approx 274$~nm（紫外線）です。

  #strong[(3)]　$sin^2 theta = (1 - cos 2 theta) slash 2$を使うと
  $ P_n = 2 / L integral_(L slash 3)^(2 L slash 3) sin^2(n pi x slash L) dif x = 1 / 3 - 1 / (2 n pi) [sin(2 n pi x slash L)]_(L slash 3)^(2 L slash 3) $
  です。かっこの中は、$n = 1$と$n = 2$で
  $ sin(4 pi slash 3) - sin(2 pi slash 3) = -sqrt(3), quad sin(8 pi slash 3) - sin(4 pi slash 3) = sqrt(3) $
  なので
  $ P_1 = 1 / 3 + sqrt(3) / (2 pi) approx 0.61, quad P_2 = 1 / 3 - sqrt(3) / (4 pi) approx 0.20 $
  です。$n = 2$は真ん中に節があるので、小さくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　壁の中には入れないので$phi(0) = phi(L) = 0$です。井戸の中の解$sin k x$がこれを満たすには$sin k L = 0$、つまり$k = n pi slash L$でなければならず、エネルギー$ℏ^2 k^2 slash (2 m)$もとびとびになります。$k = 0$では$phi$がどこでも0で、粒子がいないことになるので、いちばん低いのは$n = 1$で、$E_1 > 0$です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [時間に依存しない方程式に関数を入れてエネルギー固有値を確かめ、2~つの定常状態の重ね合わせの振動を求め、とびとびのエネルギーを解の形から説明できること。], back: [第6節（ステップ1〜6、「定常状態とエネルギー固有値」の定義）、第8節（ステップ3）])[
  #strong[(1)]　$phi'_1 = (1 - 2 alpha x^2) ee^(-alpha x^2)$、$phi''_1 = (-6 alpha x + 4 alpha^2 x^3) ee^(-alpha x^2)$で、$4 alpha^2 ℏ^2 slash (2 m) = m omega^2 slash 2$から
  $ -ℏ^2 / (2 m) phi''_1 + (m omega^2 x^2) / 2 phi_1 = ((3 alpha ℏ^2) / m x - (m omega^2) / 2 x^3 + (m omega^2) / 2 x^3) ee^(-alpha x^2) = (3 ℏ omega) / 2 phi_1 $
  で、$x^3$の項が消えて、$E = 3 ℏ omega slash 2$です（$3 alpha ℏ^2 slash m = 3 ℏ omega slash 2$）。

  #strong[(2)]　規格化した$phi_0$、$phi_1$は実数で、$psi = (phi_0 ee^(-ii omega t slash 2) + phi_1 ee^(-3 ii omega t slash 2)) slash sqrt(2)$です。
  $ |psi|^2 = 1 / 2 (phi_0^2 + phi_1^2 + 2 phi_0 phi_1 cos omega t) $
  です。したがって確率密度は角振動数$(E_1 - E_0) slash ℏ = omega$で振動します。$phi_0 phi_1$は奇関数なので、確率の山が左右に往復します。

  古典的なばねの角振動数も、ふれ幅によらず$omega$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　遠くでは$phi'' approx (m omega x slash ℏ)^2 phi$で、解は$ee^(-alpha x^2)$のように減るものと、$ee^(alpha x^2)$のようにふえるものがあります。一方の側で減る解を選んでも、ふつうの$E$では、反対の側でふえる解が混ざります。両側で減るのは、とびとびの特別な$E$（$ℏ omega slash 2$や$3 ℏ omega slash 2$など）だけで、そのあいだの$ℏ omega$では、$|phi|^2$の積分が発散して規格化できません。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [初めの波動関数を固有関数で展開して規格化し、エネルギーの期待値を求め、時間発展から位置と運動量の期待値の動きを計算できること。], back: [第8節（ステップ2・3、定義）、第9節（ステップ1・2・5・6、確認問題9.2）])[
  #strong[(1)]　$2 sin(pi x slash L) cos(pi x slash L) = sin(2 pi x slash L)$から$psi = A sqrt(L slash 2) (sqrt(3) phi_1 + phi_2)$です。直交性から$integral_0^L |psi|^2 dif x = A^2 (L slash 2)(3 + 1) = 1$で、$A = 1 slash sqrt(2 L)$、$psi = (sqrt(3) phi_1 + phi_2) slash 2$です。$E_2 = 4 E_1$なので
  $ chevron.l E chevron.r = 3 / 4 E_1 + 1 / 4 (4 E_1) = 7 / 4 E_1 $
  です。

  #strong[(2)]　$psi(x, t) = (sqrt(3) phi_1 ee^(-ii E_1 t slash ℏ) + phi_2 ee^(-ii E_2 t slash ℏ)) slash 2$です。$omega = (E_2 - E_1) slash ℏ = 3 E_1 slash ℏ$として
  $ |psi|^2 = 1 / 4 (3 phi_1^2 + phi_2^2 + 2 sqrt(3) phi_1 phi_2 cos omega t) $
  で、$integral_0^L phi_n^2 x dif x = L slash 2$（左右対称）を使うと
  $ chevron.l x chevron.r = L / 2 + sqrt(3) / 2 (-(16 L) / (9 pi^2)) cos omega t = L / 2 - (8 sqrt(3) L) / (9 pi^2) cos omega t approx L / 2 - 0.156 L cos omega t $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エーレンフェストの定理の$chevron.l p chevron.r = m upright(d) chevron.l x chevron.r slash upright(d) t$を使うと
  $ chevron.l p chevron.r = m (8 sqrt(3) L) / (9 pi^2) omega sin omega t, quad omega = (3 pi^2 ℏ) / (2 m L^2) $
  です。したがって最大値は$(8 sqrt(3) L slash (9 pi^2)) times 3 pi^2 ℏ slash (2 L^2) = 4 sqrt(3) ℏ slash (3 L) approx 2.31 ℏ slash L$です。演算子で$integral_0^L phi_1 (-ii ℏ phi'_2) dif x = 8 ii ℏ slash (3 L)$を計算しても、同じ結果になります。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [ガウス型の波束の運動量表示から運動量の期待値と広がりを求め、波束の広がる時間を見積もり、期待値が古典的な運動からずれる大きさを見積もれること。], back: [第10節（ステップ1〜6、2~つの定義、定理、#study-ref("read-10")[解説例「電子とちりの波束」]）])[
  #strong[(1)]　$psi = (2 pi sigma^2)^(-1 slash 4) ee^(-x^2 slash (4 sigma^2)) ee^(ii k_0 x)$の変換は、ガウス関数の変換を$k - k_0$だけずらして
  $ tilde(psi)(k) = (8 pi sigma^2)^(1 slash 4) ee^(-sigma^2 (k - k_0)^2), quad (|tilde(psi)|^2) / (2 pi) = sqrt((2 sigma^2) / pi) ee^(-2 sigma^2 (k - k_0)^2) $
  です。これは$k_0$を中心とし、標準偏差$1 slash (2 sigma)$の正規分布なので、運動量の期待値は$ℏ k_0$、標準偏差は$ℏ slash (2 sigma)$です。数で書くと
  $ ℏ k_0 = sqrt(2 m times 100 "eV") approx 5.40 times 10^(-24) "kg·m/s", quad ℏ / (2 sigma) approx 1.1 times 10^(-25) "kg·m/s" $
  で、広がりは期待値の約2%です。

  #strong[(2)]　$sigma_t = 2 sigma$になるのは$sqrt(1 + (t slash t_0)^2) = 2$、つまり$t = sqrt(3) t_0$のときです。
  $ t_0 = (2 m sigma^2) / ℏ = (2 times 9.11 times 10^(-31) times (0.50 times 10^(-9))^2) / (1.055 times 10^(-34)) "s" approx 4.32 times 10^(-15) "s" $
  なので$t approx 7.5 times 10^(-15)$~sです。中心は群速度$ℏ k_0 slash m approx 5.93 times 10^6$~m/sで進むので、そのあいだに約$4.4 times 10^(-8)$~m（44~nm）進みます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = X + u$とおくと、ガウス型では$chevron.l u chevron.r = 0$、$chevron.l u^2 chevron.r = s^2$、$chevron.l u^3 chevron.r = 0$なので
  $ chevron.l x^3 chevron.r = X^3 + 3 X s^2, quad chevron.l -(dif V) / (dif x) chevron.r = -4 lambda (X^3 + 3 X s^2) $
  です。$X$での力$-4 lambda X^3$との差の割合は$3 s^2 slash X^2 = 3 times (0.050 slash 1.0)^2 = 0.0075$、つまり0.75%で、幅のせまい波束の中心はほぼ古典的に動きます。

  波束が広がると、差は$s^2$に比例して大きくなり、$chevron.l x chevron.r$は古典的な運動からずれていきます。
  ]
]
