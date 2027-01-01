#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [直方体の箱のエネルギーを数え、対称性による縮退と、偶然の縮退を見分けられること。状態の数が箱の形によらず体積に比例することを、楕円体の体積で確かめられること。], back: [第1節（3~次元の箱、縮退、状態の数）])[
  #strong[(1)]　3~次元の箱のエネルギーで$a = b = L$、$c = L slash 2$とおくと
  $ E = (pi^2 ℏ^2) / (2 m) (n_x^2 / L^2 + n_y^2 / L^2 + (4 n_z^2) / L^2) = E_0 (n_x^2 + n_y^2 + 4 n_z^2) $
  です。$n_z = 1$では$n_x^2 + n_y^2 + 4$で$6, 9, 12, 14, 17, dots$、$n_z = 2$では$18$以上です。低いほうから$6 E_0$（1~個）、$9 E_0$（$(2, 1, 1)$と$(1, 2, 1)$の2~個）、$12 E_0$（1~個）、$14 E_0$（$(3, 1, 1)$と$(1, 3, 1)$の2~個）です。

  #strong[(2)]　$21 E_0$は、$n_z = 1$で$n_x^2 + n_y^2 = 17$の$(4, 1, 1)$、$(1, 4, 1)$と、$n_z = 2$で$n_x^2 + n_y^2 = 5$の$(2, 1, 2)$、$(1, 2, 2)$の4~個です（$n_z >= 3$は$4 n_z^2 >= 36$で入りません）。$(4, 1, 1)$と$(1, 4, 1)$、$(2, 1, 2)$と$(1, 2, 2)$は、$x$と$y$を入れかえると移り合います。箱の$x$と$y$の辺が同じ長さなので、この縮退は対称性で説明できます。2~つの組どうしは入れかえで移り合わず、$17 + 4 = 5 + 16$という数の偶然で同じエネルギーになっています。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R = sqrt(E slash E_0)$とおくと、$E$以下の状態は、$n_x^2 + n_y^2 + (2 n_z)^2 <= R^2$を満たす正の整数の組です。$E$が大きいときは、半径が$R$、$R$、$R slash 2$の楕円体の$1 slash 8$の体積で数えられ
  $ N approx 1 / 8 times (4 pi) / 3 R times R times R / 2 = pi / 12 (E / E_0)^(3 slash 2) = ((2 m E)^(3 slash 2) L^3) / (12 pi^2 ℏ^3) = (V (2 m E)^(3 slash 2)) / (6 pi^2 ℏ^3) $
  です（$V = L^3 slash 2$）。第1節の立方体の箱で数えた式と同じ形で、箱の体積に比例します。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [交換関係だけから、昇降演算子のはしごの両端を使って角運動量の固有値を導けること。$l = 1$の状態で、成分の期待値・広がり・測って出る値の確率を計算できること。], back: [第2節（角運動量の交換関係）、第3節（昇降演算子、はしごの両端、#study-ref("read-3")[解説例「$l = 1$の角運動量の行列」]、確認問題3.2）])[
  #strong[(1)]　交換関係$[hat(L)_z, hat(L)_x] = ii ℏ hat(L)_y$、$[hat(L)_z, hat(L)_y] = -ii ℏ hat(L)_x$から
  $ [hat(L)_z, hat(L)_plus.minus] = ii ℏ hat(L)_y plus.minus ii (-ii ℏ hat(L)_x) = plus.minus ℏ (hat(L)_x plus.minus ii hat(L)_y) = plus.minus ℏ hat(L)_plus.minus $
  です。次に、$hat(L)^2$の固有値が$lambda ℏ^2$、$hat(L)_z$の固有値が$mu ℏ$の同時固有状態を$|lambda, mu chevron.r$と書きます。いま示した式から$hat(L)_z hat(L)_plus.minus = hat(L)_plus.minus (hat(L)_z plus.minus ℏ)$なので、$hat(L)_plus.minus |lambda, mu chevron.r != 0$なら、$hat(L)_plus.minus |lambda, mu chevron.r$の$z$成分は$(mu plus.minus 1) ℏ$です。

  $hat(L)^2$は$hat(L)_plus.minus$と交換するので、$lambda$は変わりません。この同時固有状態を規格化して$psi$と書きます。各成分はエルミートなので、
  $ ℏ^2 (lambda-mu^2)=norm(hat(L)_x psi)^2+norm(hat(L)_y psi)^2 >= 0 $
  です。右辺は2つのノルムの2乗の和です。

  同じ$lambda$に対して$abs(mu)<=sqrt(lambda)$です。1ずつ動かせる回数には限りがあります。したがって、いちばん上の$mu_"上"$で$hat(L)_+ |lambda, mu_"上" chevron.r = 0$、いちばん下の$mu_"下"$で$hat(L)_- |lambda, mu_"下" chevron.r = 0$です。交換関係から
  $ hat(L)_minus.plus hat(L)_plus.minus = hat(L)_x^2 + hat(L)_y^2 plus.minus ii [hat(L)_x, hat(L)_y] = hat(L)^2 - hat(L)_z^2 minus.plus ℏ hat(L)_z $
  なので、これをそれぞれの端の状態にかけると
  $ lambda = mu_"上" (mu_"上" + 1) = mu_"下" (mu_"下" - 1), quad (mu_"上" + mu_"下")(mu_"上" - mu_"下" + 1) = 0 $
  です。$mu_"上" >= mu_"下"$なので、$mu_"下" = -mu_"上"$です。$mu_"上" = l$と書くと$lambda = l (l + 1)$です。下の端から上の端へ1ずつ上がるので、$2 l$は0以上の整数で、$l = 0, 1 slash 2, 1, dots$、$m = mu = -l, dots, l$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[到達テスト2　解答の続き]

  #strong[(2)]　上端$m=1$から上げると0です。下げるときの係数は$ℏ sqrt((1+1)(1-1+1))=sqrt(2) ℏ$です。よって
  $ hat(L)_x |1, 1 chevron.r = 1 / 2 (hat(L)_+ + hat(L)_-) |1, 1 chevron.r = ℏ / sqrt(2) |1, 0 chevron.r $
  です。$|1, 0 chevron.r$と$|1, 1 chevron.r$は直交するので$chevron.l L_x chevron.r = 0$で、$chevron.l L_x^2 chevron.r$は$hat(L)_x |1, 1 chevron.r$の大きさの2~乗$ℏ^2 slash 2$です。したがって$sigma_(L_x) = ℏ slash sqrt(2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m=1,0,-1$の順で基底を並べます。(2)と同様に各基底に作用させ、得た成分を列に並べると
  $ L_x=frac(ℏ,sqrt(2)) mat(0,1,0;1,0,1;0,1,0) $
  です。固有値$ℏ,0,-ℏ$の順に、規格化した固有ベクトルの成分を並べると
  $ frac(1,2)(1,sqrt(2),1), quad frac(1,sqrt(2))(1,0,-1), quad frac(1,2)(1,-sqrt(2),1) $
  です。各ベクトルに行列をかけると、固有値と符号を確かめられます。元の状態は$(1,0,0)$なので、重なりはそれぞれの第1成分です。絶対値を2乗すると、確率は順に$1 slash 4,1 slash 2,1 slash 4$です。

  確率の和は1です。正と負の項が打ち消し合い、期待値は0です。2乗の期待値は$ℏ^2 (1 slash 4+1 slash 4)=ℏ^2 slash 2$で、(2)と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [昇降演算子と$hat(L)^2$の微分の形を球面調和関数にほどこし、角度の関数を$Y_(l m)$に分けて、$L^2$を測ったときの確率を求められること。], back: [第4節（昇降演算子の微分の形、$hat(L)^2$の角度の形、図4.1）、第40巻第2節（測定の公理）])[
  #strong[(1)]　$cos theta$は$phi$によらないので
  $ hat(L)_+ cos theta = ℏ ee^(ii phi) (partial cos theta) / (partial theta) = -ℏ sin theta thin ee^(ii phi) $
  で、$Y_(1 1) prop sin theta thin ee^(ii phi)$に比例します。

  #strong[(2)]　$hat(L)^2 = -ℏ^2 ((1 slash sin theta) partial_theta (sin theta thin partial_theta) + (1 slash sin^2 theta) partial_phi^2)$です。$f = sin^2 theta thin ee^(2 ii phi)$では
  $ 1 / (sin theta) partial / (partial theta) (2 sin^2 theta cos theta) = 4 cos^2 theta - 2 sin^2 theta, quad 1 / (sin^2 theta) (partial^2 f) / (partial phi^2) = -4 ee^(2 ii phi) $
  なので、かっこの中は$(4 cos^2 theta - 2 sin^2 theta - 4) ee^(2 ii phi) = -6 sin^2 theta thin ee^(2 ii phi)$です。$hat(L)^2 f = 6 ℏ^2 f$で、固有値は$6 ℏ^2 = 2 (2 + 1) ℏ^2$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$P_2 (cos theta) = (3 cos^2 theta - 1) slash 2$から
  $ cos^2 theta = 1 / 3 + 2 / 3 P_2 (cos theta) $
  です。$Y_(0 0) = 1 slash sqrt(4 pi)$、$Y_(2 0) = sqrt(5 slash (4 pi)) P_2$なので
  $ cos^2 theta = sqrt(4 pi) / 3 Y_(0 0) + 2 / 3 sqrt((4 pi) / 5) Y_(2 0) $
  です。係数の2~乗は$4 pi slash 9$と$16 pi slash 45$で、和は$4 pi slash 5$です。確率は、$0$が$(4 pi slash 9) slash (4 pi slash 5) = 5 slash 9$、$6 ℏ^2$が$(16 pi slash 45) slash (4 pi slash 5) = 4 slash 9$です。$phi$によらないので、$L_z$はかならず0です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [$l = 0$の動径方程式を、原点と遠くの条件を使って解き、つながりの条件から束縛状態ができる条件を導けること。原子核の大きさの井戸で数値を見積もれること。], back: [第5節（動径方程式、$u = r R$、原点の近くのふるまい、球の井戸）、第39巻第3節（有限井戸のつなぎ方）])[
  #strong[(1)]　$l = 0$では遠心力ポテンシャルがないので、$-(ℏ^2 slash (2 mu)) u'' + V u = E u$です。$r < a$では$u'' = -k^2 u$（$k = sqrt(2 mu (E + V_0)) slash ℏ$）、$r > a$では$u'' = kappa^2 u$（$kappa = sqrt(-2 mu E) slash ℏ$）です。$R = u slash r$が原点で有限なので$u(0) = 0$で、$cos k r$は入らず$u = A sin k r$です。遠くで規格化できるように、$ee^(kappa r)$は入らず$u = C ee^(-kappa r)$です。

  #strong[(2)]　$V$は有限なので、$u$と$u'$が$r = a$でつながります。
  $ A sin k a = C ee^(-kappa a), quad A k cos k a = -kappa C ee^(-kappa a) $
  で、2~つめを1~つめで割ると$k cot k a = -kappa$です。

  #strong[(3)]　$kappa > 0$なので$cot k a < 0$で、$k a > pi slash 2$が必要です。一方、$E < 0$なので$k < sqrt(2 mu V_0) slash ℏ$です。したがって$sqrt(2 mu V_0) a slash ℏ > pi slash 2$、つまり$V_0 a^2 > pi^2 ℏ^2 slash (8 mu)$が必要です。浅い井戸では、1~次元の井戸とちがって束縛状態ができません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$c^2$をかけて$ℏ c$と$mu c^2$で書くと
  $ V_0 > (pi^2 (ℏ c)^2) / (8 mu c^2 a^2) = (9.87 times 197^2) / (8 times 469 times 2.0^2) "MeV" approx 26 "MeV" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [級数が途中で終わる条件から、水素原子のエネルギー準位を導けること。出る光の波長と縮退の数を求め、ボーア半径とエネルギーの単位が質量でどう変わるかを、ミュー粒子の原子に当てはめられること。], back: [第6節（級数で解く、エネルギー準位、#study-ref("read-6")[解説例「水素の光の波長」]、確認問題6.1〜6.3）])[
  #strong[(1)]　級数が終わらないとすると、$k$が大きいところで、漸化式の比は$c_(k + 1) slash c_k approx 2 kappa slash k$です。これは$ee^(2 kappa rho) = sum (2 kappa)^k rho^k slash k!$の係数の比と同じなので、$rho$が大きいところで$f$は$ee^(2 kappa rho)$のように増え、$u$は$ee^(kappa rho)$のように増えて規格化できません。したがって、ある$k = n_r$（$n_r = 0, 1, 2, dots$）で分子が0になり、級数が終わる必要があります。
  $ kappa (n_r + l + 1) = 1 $
  $n = n_r + l + 1$（正の整数）とおくと$kappa = 1 slash n$で、$E_n = -kappa^2 E_"R" = -E_"R" slash n^2$です。

  #strong[(2)]　いちばん長い波長は、エネルギーの差がいちばん小さい$n = 4 -> 3$で
  $ Delta E = 13.6 (1 / 9 - 1 / 16) "eV" approx 0.661 "eV", quad lambda = 1240 / 0.661 "nm" approx 1.88 times 10^3 "nm" $
  です。短い側の端は$n -> infinity$で、$Delta E = 13.6 slash 9$~eV $approx 1.51$~eV、$lambda approx 821$~nmです。どちらも赤外線で、目には見えません。

  #strong[(3)]　換算質量は$mu = 207 times 1836 slash (207 + 1836) m_e approx 186 m_e$です。$E_"R"$は質量に比例し、$a_0$は質量に反比例するので、いちばん低いエネルギーは$-13.6 times 186$~eV $approx -2.53 times 10^3$~eV、長さは$5.29 times 10^(-11) slash 186$~m $approx 2.84 times 10^(-13)$~mです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$n = 3$では$l = 0, 1, 2$で、$m$はそれぞれ$1$、$3$、$5$~個なので、合わせて$9 = 3^2$~個です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [動径関数から、節と、確率が山になる距離、距離の期待値、$1 slash r$の期待値を求め、ポテンシャルエネルギーとエネルギーの関係と、遠くに見つかる確率を計算できること。], back: [第7節（動径関数と節、動径の確率密度、$chevron.l r chevron.r$、$chevron.l 1 slash r chevron.r$、#study-ref("read-7")[解説例「1sの電子が$a_0$より内側にいる確率」]、確認問題7.1〜7.3）])[
  #strong[(1)]　$rho = r slash a_0$とすると、$r^2 |R|^2 prop rho^4 (1 - rho slash 6)^2 ee^(-2 rho slash 3)$です。$rho = 6$で0になり、$r = 6 a_0$が動径方向の節です。微分すると
  $ dif / (dif rho) (rho^4 (1 - rho / 6)^2 ee^(-2 rho slash 3)) = rho^3 (1 - rho / 6) ee^(-2 rho slash 3) (rho^2 - 15 rho + 36) / 9 $
  です。$rho^2 - 15 rho + 36 = (rho - 3)(rho - 12)$なので、山は$r = 3 a_0$と$r = 12 a_0$です。山の高さ（左辺のかっこの中の値）をくらべると、$rho = 3$では約2.7、$rho = 12$では約7.0で、外側の$12 a_0$の山が高いです。

  #strong[(2)]　$r^2 |R|^2 prop r^6 ee^(-2 r slash (3 a_0))$です。$alpha = 2 slash (3 a_0)$として$integral_0^infinity r^n ee^(-alpha r) dif r = n! slash alpha^(n + 1)$を使うと
  $ chevron.l r chevron.r = (integral r^7 ee^(-alpha r) dif r) / (integral r^6 ee^(-alpha r) dif r) = (7! slash alpha^8) / (6! slash alpha^7) = 7 / alpha = 21 / 2 a_0 $
  です。

  #strong[(3)]　同じように
  $ chevron.l 1 / r chevron.r = (5! slash alpha^6) / (6! slash alpha^7) = alpha / 6 = 1 / (9 a_0) $
  です。$a_0$の定義から$e^2 slash (4 pi epsilon_0 a_0) = ℏ^2 slash (m_e a_0^2) = 2 E_"R"$なので
  $ chevron.l V chevron.r = -(e^2) / (4 pi epsilon_0) chevron.l 1 / r chevron.r = -(2 E_"R") / 9 = 2 E_3 $
  です（$E_3 = -E_"R" slash 9$）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　1sの動径の確率密度は$4 r^2 ee^(-2 r slash a_0) slash a_0^3$です。$s = r slash a_0$として部分積分すると
  $ integral_10^infinity 4 s^2 ee^(-2 s) dif s = [-(2 s^2 + 2 s + 1) ee^(-2 s)]_10^infinity = 221 ee^(-20) approx 4.6 times 10^(-7) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [向きによって強さのちがう振動子で、縮退と保存される角運動量の成分を調べ、回転演算子をほどこせること。回転対称性があるときとないときの縮退のちがいを説明できること。], back: [第8節（3~次元調和振動子、#study-ref("read-8")[解説例「$N = 1$の3~つの状態」]）、第10節（回転演算子の定義、ステップ3、回転対称性と角運動量）、第2節（交換子の計算）])[
  #strong[(1)]　3~つの向きの振動子のエネルギーの和なので
  $ E = (n_x + 1 / 2) ℏ omega + (n_y + 1 / 2) ℏ omega + (n_z + 1 / 2) 2 ℏ omega = (n_x + n_y + 2 n_z + 2) ℏ omega $
  です。$2 ℏ omega$は$(0, 0, 0)$の1~個、$3 ℏ omega$は$(1, 0, 0)$、$(0, 1, 0)$の2~個、$4 ℏ omega$は$(2, 0, 0)$、$(1, 1, 0)$、$(0, 2, 0)$、$(0, 0, 1)$の4~個です。

  #strong[(2)]　$[V, hat(p)_x] = ii ℏ partial V slash partial x$などと、$V$が$x$、$y$、$z$と交換することから
  $ [V, hat(L)_z] = x [V, hat(p)_y] - y [V, hat(p)_x] = ii ℏ (x m omega^2 y - y m omega^2 x) = 0 $
  $ [V, hat(L)_x] = y [V, hat(p)_z] - z [V, hat(p)_y] = ii ℏ (y times 4 m omega^2 z - z m omega^2 y) = 3 ii ℏ m omega^2 y z $
  です。保存されるのは$L_z$で、$L_x$、$L_y$は保存されません。

  #strong[(3)]　2~つの状態は、共通の因子$g = ee^(-(x^2 + y^2) slash (2 ell^2)) ee^(-z^2 slash ell^2)$（$ell = sqrt(ℏ slash (m omega))$）に$x$と$y$をかけたものです。$g$は$z$軸のまわりの角によらないので、$(x plus.minus ii y) g$を作ると、$x plus.minus ii y = r sin theta thin ee^(plus.minus ii phi)$から$L_z = plus.minus ℏ$の状態です。$z$軸のまわりに角$alpha$だけ回す回転演算子は$hat(R)_z (alpha) = ee^(-ii alpha hat(L)_z slash ℏ)$で、$L_z = plus.minus ℏ$の状態には$ee^(minus.plus ii alpha)$がかかるだけです。実際、回した状態は$phi$を$phi - alpha$にかえたもので、$g$は$phi$によらず、$r sin theta thin ee^(plus.minus ii (phi - alpha)) = ee^(minus.plus ii alpha) (x plus.minus ii y)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　等方的にすると、$(1, 0, 0)$、$(0, 1, 0)$、$(0, 0, 1)$が同じ準位$5 ℏ omega slash 2$に入り、縮退の数は3です。回転対称性があると、$hat(H)$は角運動量のどの成分とも交換し、$l = 1$の$2 l + 1 = 3$~個の状態は同じエネルギーです。$x$軸のまわりに回すと、$L_z = plus.minus ℏ$の状態は$z$に比例する$m = 0$の状態とも混ざります。向きによって強さがちがうと、$z$軸のまわりの回転しか残らず、$m = 0$の状態は別のエネルギーになります。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [対称なゲージで磁場中のハミルトニアンを書き、2~次元の振動子と$hat(L)_z$の和に分けて、ランダウ準位とその縮退を別の見方で導けること。ゲージ変換の位相と、準位の大きさを求められること。], back: [第9節（最小結合、ゲージ変換と位相、ランダウ準位、確認問題9.1）、第10節（$hat(L)_z$と$z$軸のまわりの回転）])[
  #strong[(1)]　$(hat(bold(p)) - q bold(A))_x = hat(p)_x + q B y slash 2$、$(hat(bold(p)) - q bold(A))_y = hat(p)_y - q B x slash 2$です。$y$と$hat(p)_x$、$x$と$hat(p)_y$は交換するので
  $ (hat(p)_x + (q B y) / 2)^2 + (hat(p)_y - (q B x) / 2)^2 = hat(p)_x^2 + hat(p)_y^2 - q B (x hat(p)_y - y hat(p)_x) + (q^2 B^2) / 4 (x^2 + y^2) $
  です。$x hat(p)_y - y hat(p)_x = hat(L)_z$で、$2 m$で割り、$q^2 B^2 slash (8 m) = m omega_"c"^2 slash 8$、$q B slash (2 m) = omega_"c" slash 2$を使うと、問題の式です。

  #strong[(2)]　初めの2項は、$m omega^2 slash 2 = m omega_"c"^2 slash 8$から$omega = omega_"c" slash 2$の振動子です。この振動子は$hat(L)_z$と交換するので、$L_z = k ℏ$の固有状態をとると
  $ E = (2 n_r + |k| + 1) (ℏ omega_"c") / 2 - k (ℏ omega_"c") / 2 $
  です。$k >= 0$では$E = (n_r + 1 slash 2) ℏ omega_"c"$、$k < 0$では$E = (n_r + |k| + 1 slash 2) ℏ omega_"c"$で、どちらもランダウ準位です。たとえば$k=-1$なら、同じ$n_r$の$k=0$の状態より$ℏ omega_"c"$だけ高くなります。$n_r$を決めると、$k = 0, 1, 2, dots$のすべてが同じ準位$n = n_r$に入ります。

  #strong[(3)]　ゲージ変換の向きを$bold(A)' -> bold(A)$と決めます。各成分の差をとると
  $ bold(A) - bold(A)' = (-B y slash 2, -B x slash 2, 0) $
  です。これは$chi = -B x y slash 2$の勾配です。したがって$bold(A) = bold(A)' + nabla chi$です。位相を$ee^(ii q chi slash ℏ)$とすると、微分で生じる$q nabla chi$がベクトルポテンシャルの変化を打ち消します。$chi$は時刻によらないのでエネルギーは同じで、固有関数は$psi = ee^(-ii q B x y slash (2 ℏ)) psi'$の関係にあります。逆向きに$bold(A)' = bold(A) + nabla chi$と書けば、$chi = B x y slash 2$、$psi' = ee^(ii q B x y slash (2 ℏ)) psi$で、同じ関係です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[到達テスト8　解答の続き]

  #strong[(4)]　準位の間隔は
  $ ℏ omega_"c" = (1.055 times 10^(-34) times 1.60 times 10^(-19) times 2.0) / (9.11 times 10^(-31)) "J" approx 3.7 times 10^(-23) "J" approx 2.3 times 10^(-4) "eV" $
  です。$|psi|^2 prop ee^(-r^2 slash (2 ell_B^2))$で、平面の中では$s = r^2 slash (2 ell_B^2)$とおくと、$r^2 = 2 ell_B^2 s$、$r dif r = ell_B^2 dif s$なので
  $ chevron.l r^2 chevron.r = (integral_0^infinity r^2 ee^(-r^2 slash (2 ell_B^2)) r dif r) / (integral_0^infinity ee^(-r^2 slash (2 ell_B^2)) r dif r) = 2 ell_B^2 (integral_0^infinity s ee^(-s) dif s) / (integral_0^infinity ee^(-s) dif s) = 2 ell_B^2 $
  です。
  $ ell_B = sqrt((1.055 times 10^(-34)) / (1.60 times 10^(-19) times 2.0)) "m" approx 1.8 times 10^(-8) "m" $
  なので、$sqrt(chevron.l r^2 chevron.r) = sqrt(2) ell_B approx 2.6 times 10^(-8)$~mです。
  ]
]
