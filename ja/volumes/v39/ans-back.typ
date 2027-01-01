#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [段での反射率と透過率、全反射の位相としみ出しを求め、透過率に速さの比がかかる理由を説明できること。], back: [第1節（ステップ1〜5、定義、#study-ref("read-1")[解説例「段を越える電子」]と#study-ref("read-2")[解説例「段の中にしみ出す電子」]、手が止まりやすいところ）])[
  #strong[(1)]　$k' slash k = sqrt((E - V_0) slash E) = sqrt(2.0 slash 8.0) = 1 slash 2$なので
  $ R = ((1 - 1 slash 2) / (1 + 1 slash 2))^2 = 1 / 9 approx 0.11, quad T = 1 - R = 8 / 9 approx 0.89 $
  です。

  #strong[(2)]　$E < V_0$なので、段の中は$ee^(-kappa x)$だけで、$r = (k - ii kappa) slash (k + ii kappa)$の絶対値は1です（すべてはね返る）。$kappa slash k = sqrt((V_0 - E) slash E) = sqrt(3.0 slash 3.0) = 1$なので、$delta = pi slash 4$（$45 degree$）です。
  $ kappa = sqrt(2 times 9.11 times 10^(-31) times 3.0 times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 8.86 times 10^9 space "m"^(-1) $
  で、確率密度は$ee^(-2 kappa x)$なので、深さは$1 slash (2 kappa) approx 0.056$~nmです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　割合は、粒子の流れ（確率流）で比べます。右向きの平面波の確率流は確率密度と速さの積で、段の上では速さが$k' slash k$~倍になります。$|t|^2$は密度の比なので、速さの比をかけた$(k' slash k) |t|^2$が、通り抜ける流れの割合です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [四角い壁の透過率を正確な式と厚い壁の式で求め、幅への敏感さと、壁より高い#box[エネルギー]で通り抜ける条件を説明できること。], back: [第2節（ステップ1〜5、定義、式を読む、#study-ref("read-3")[解説例「原子1~個ぶんのすき間」]）])[
  #strong[(1)]　$V_0 - E = 1.0$~eVなので、$kappa = sqrt(2 m times 1.0 "eV") slash ℏ approx 5.12 times 10^9 space "m"^(-1)$で、$kappa a approx 2.56$です。$V_0^2 slash (4 E (V_0 - E)) = 4 slash 4 = 1$なので
  $ T = 1 / (1 + sinh^2 2.56) = 1 / (cosh^2 2.56) approx 0.024 $
  です。厚い壁の式は$16 times 1.0 times 1.0 slash 2.0^2 times ee^(-5.12) approx 0.024$で、差は約1%です。

  #strong[(2)]　$T$はおよそ$ee^(-2 kappa a)$に比例するので、幅が0.50~nmふえると$ee^(-5.12) approx 0.006$~倍（約170分の1）になります（正確な式でも$T approx 1.4 times 10^(-4)$）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　壁の中の波数を$k'=sqrt(2 m(E-V_0)) slash ℏ$とします。$E>V_0$では、透過率の分母に加わる項は$sin^2(k' a)$に比例します。

  $k' a$が正で初めてこの項が消えるのは$k' a=pi$のときです。壁の幅が半波長に等しくなります。したがって
  $ E - V_0 = (pi^2 ℏ^2) / (2 m a^2) = (9.87 times (1.055 times 10^(-34))^2) / (2 times 9.11 times 10^(-31) times (0.50 times 10^(-9))^2) "J" approx 1.5 "eV" $
  なので、$E approx 3.5$~eVです。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [有限井戸の束縛条件を導いて無限井戸の極限を確かめ、束縛状態の数とエネルギーを求め、しみ出しで無限井戸より低くなることを説明できること。], back: [第3節（ステップ1〜5、定義、式を読む、#study-ref("read-4")[解説例「幅1~nmの井戸の電子」]、確認問題3.1・3.3）])[
  #strong[(1)]　$x = a$で$phi$と傾きがつながる条件は
  $ A cos k a = B ee^(-kappa a), quad -k A sin k a = -kappa B ee^(-kappa a) $
  です。2~つめの式を1~つめの式で割ると、$k tan k a = kappa$になります。両辺に$a$をかけると、$eta = xi tan xi$です。また、$k^2 = 2 m E slash ℏ^2$と$kappa^2 = 2 m (V_0 - E) slash ℏ^2$を足して$a^2$をかけると、$xi^2 + eta^2 = R^2$（$R = sqrt(2 m V_0) a slash ℏ$）です。

  $V_0 -> infinity$では$R -> infinity$なので、$xi$を決めておくと$eta = sqrt(R^2 - xi^2)$は限りなく大きくなります。$eta = xi tan xi$が限りなく大きくなるには$tan xi$が限りなく大きくなる必要があり、いちばん低い状態では$xi -> pi slash 2$、つまり$k -> pi slash (2 a)$です。

  $E = ℏ^2 k^2 slash (2 m) -> pi^2 ℏ^2 slash (2 m (2 a)^2)$で、幅$2 a$の無限井戸のいちばん低いエネルギーに戻ります。

  #strong[(2)]　$a = 0.30$~nmなので
  $ R = (sqrt(2 times 9.11 times 10^(-31) times 4.0 times 1.60 times 10^(-19)) times (0.30 times 10^(-9))) / (1.055 times 10^(-34)) approx 3.07 $
  です。$2 R slash pi approx 1.95$なので、束縛状態は2~つです。

  #strong[(3)]　$E_1 = (xi slash R)^2 V_0$なので
  $ E_1 = (1.18 / 3.07)^2 times 4.0 "eV" approx 0.59 "eV" $
  です。幅0.60~nmの無限井戸では$pi^2 ℏ^2 slash (2 m L^2) approx 1.05$~eVなので、約0.56~倍です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$eta = sqrt(R^2 - xi^2) = sqrt(3.07^2 - 1.18^2) approx 2.83$なので、$1 slash kappa = a slash eta approx 0.11$~nmです。波動関数が両側の壁に0.1~nmほどしみ出すので、粒子は幅0.6~nmより広い（約0.8~nmの）場所にいるのと同じになり、波長が長くなって、エネルギーが下がります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [節定理とパリティから状態を読み、縮退がないことを導き、節定理が対称性を使わないことを説明できること。], back: [第4節（ステップ1〜5、定義、定理、2~つの式を読む）])[
  #strong[(1)]　節が$n - 1 = 4$~個なので、下から5番目です。パリティは$(-1)^4 = +1$で、偶関数です。

  #strong[(2)]　どちらも$phi'' = (2 m slash ℏ^2)(V - E) phi$を満たすので
  $ W' = phi_1 phi''_2 - phi_2 phi''_1 = (2 m) / ℏ^2 (V - E)(phi_1 phi_2 - phi_2 phi_1) = 0 $
  で、$W$は定数です。束縛状態は遠くで$phi$も$phi'$も0に近づくので$W = 0$です。

  $phi_1 != 0$の区間で比を微分すると
  $ (frac(phi_2,phi_1))'=frac(W,phi_1^2)=0 $
  です。この区間では$phi_2=c phi_1$で、値だけでなく傾きも一致します。同じ方程式の解は1点での値と傾きで決まるので、節を越えても同じ$c$で比例します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　異なるエネルギーの2つの解では$W'=(2 m slash ℏ^2)(E_1-E_2) phi_1 phi_2$です。引き算で$V$が消えるので、節の間で符号を比べるのに左右対称性は要りません。

  この比較は上の状態ほど節が多いことを示します。正確な個数を与える節定理も対称性を仮定しません。対称性が必要なのは、節の数からパリティを決めるときです。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [分子の振動を量子調和振動子として見積もり、固有関数の形と広がりを答えられること。], back: [第5節（ステップ1〜4、2~つの定義、#study-ref("read-6")[解説例「窒素の分子の振動」]）])[
  #strong[(1)]　$ℏ omega = 1.055 times 10^(-34) times 5.4 times 10^14$~J $approx 5.7 times 10^(-20)$~J $approx 0.36$~eVで、零点エネルギーはその半分の約0.18~eVです。

  #strong[(2)]　長さの単位は
  $ ell = sqrt(ℏ / (mu omega)) = sqrt((1.055 times 10^(-34)) / (1.6 times 10^(-27) times 5.4 times 10^14)) "m" approx 1.1 times 10^(-11) "m" $
  です。いちばん低い状態では$chevron.l x^2 chevron.r = ell^2 slash 2$なので、標準偏差は$ell slash sqrt(2) approx 7.8 times 10^(-12)$~mです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y=x slash ell$とおくと、$H_1 (y)=2 y$です。この多項式に基底状態と同じガウス因子をかけると
  $ phi_1 (x) prop frac(x,ell) ee^(-x^2 slash (2 ell^2)) $
  です。ガウス因子は正なので節は$x=0$だけです。$x$の符号を反転すると波の符号も変わり、パリティは$-1$です。

  位置の2乗の平均は
  $ chevron.l x^2 chevron.r=(1+1 slash 2) ell^2=frac(3 ell^2,2) $
  で、基底状態の3~倍です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [デルタ関数の傾きのとびを導き、反射率の式と束縛状態の確率を使えること。], back: [第6節（ステップ1〜5、定義、確認問題6.1・6.3）])[
  #strong[(1)]　$-(ℏ^2 slash (2 m)) phi'' - alpha delta(x) phi = E phi$を$-epsilon$から$epsilon$まで積分すると
  $ -ℏ^2 / (2 m) (phi'(epsilon) - phi'(-epsilon)) - alpha phi(0) = E integral_(-epsilon)^epsilon phi dif x $
  で、右辺は$epsilon -> 0$で0です。したがって$phi'(0^+) - phi'(0^-) = -(2 m alpha slash ℏ^2) phi(0)$です。

  #strong[(2)]　束縛状態のエネルギーの絶対値は$E_alpha=m alpha^2 slash (2 ℏ^2)=0.50$~eVです。散乱する電子のエネルギー$E$は正です。
  $ R=frac(E_alpha,E+E_alpha)=frac(1,4) $
  分母は分子の4~倍なので$E=3 E_alpha=1.5$~eVです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$|phi|^2 = kappa ee^(-2 kappa abs(x))$なので
  $ 2 kappa integral_0^((ln 2) slash kappa) ee^(-2 kappa x) dif x=1-ee^(-2 ln 2)=1-frac(1,4)=frac(3,4) $
  です。境界で振幅が原点の半分になるので、密度の比は4分の1です。指数関数を積分しても同じ比が残り、領域の外に見つかる確率は左右合わせて4分の1
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [転送行列を作って行列式が1になることを確かめ、その固有値の性質から許容帯の条件を説明し、具体的な$k a$が帯のどちらにあるかを判断し、すき間の理由を説明できること。], back: [第7節（ステップ1〜5、2~つの定義、式を読む、確認問題7.1・7.2）])[
  #strong[(1)]　壁の左（区間$n - 1$の右の端）では$phi = A_(n - 1) ee^(ii k a) + B_(n - 1) ee^(-ii k a)$、右では$phi = A_n + B_n$です。$phi$がつながり、傾きが$(2 m lambda slash ℏ^2) phi$だけとぶ条件を$ii k$で割り、$g = m lambda slash (ℏ^2 k)$とおくと
  $ A_n + B_n = A_(n - 1) ee^(ii k a) + B_(n - 1) ee^(-ii k a), quad A_n - B_n = (1 - 2 ii g) A_(n - 1) ee^(ii k a) - (1 + 2 ii g) B_(n - 1) ee^(-ii k a) $
  です。足して2で割ると$A_n$が、引いて2で割ると$B_n$が決まり
  $ M = mat((1 - ii g) ee^(ii k a), -ii g ee^(-ii k a); ii g ee^(ii k a), (1 + ii g) ee^(-ii k a)), quad det M = (1 - ii g)(1 + ii g) - (-ii g)(ii g) = 1 $
  です。

  #strong[(2)]　固有値は$mu^2 - (op("tr") M) mu + det M = 0$の解で、2~つの解の積は$det M = 1$なので、$mu$と$1 slash mu$です。トレースは実数（この模型では$2 cos k a + 2 g sin k a$）なので、$|op("tr") M| <= 2$なら、係数が実数の2次方程式の判別式$(op("tr") M)^2 - 4$が0以下で、解は共役な複素数$mu$、$mu^*$です。積が1なので$|mu|^2 = mu mu^* = 1$です。

  #strong[(3)]　右辺$cos k a + 2 sin(k a) slash (k a)$は、$k a = 3 pi slash 4$で$-0.707 + 2 times 0.707 slash 2.356 approx -0.11$なので許容帯です。$k a = 5 pi slash 4$では$-0.707 - 2 times 0.707 slash 3.927 approx -1.07$で、$-1$より小さいので禁制帯です（$k a = pi$のすぐ上のすき間）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$k a = n pi$は$2 a = n (2 pi slash k)$で、となり合う壁ではね返る波の道のりの差$2 a$が波長$2 pi slash k$の整数倍になり、はね返る波がすべて同じ位相で重なります。はね返りが強め合って、波が結晶の中を伝われなくなるので、$k a = n pi$の近くに、とれないエネルギーの範囲ができます。$k a = n pi$ちょうどでは右辺が$plus.minus 1$で許容帯の端になり、$P > 0$ではそのすぐ上で右辺の絶対値が1を超えるので、すき間は$k a = n pi$のすぐ上の側に開きます。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [不確定性関係を導いて等号の条件を答え、不確定性関係からエネルギーの下限を導き、見積もりに使えること。], back: [第8節（ステップ1〜6、定理、式を読む、確認問題8.2・8.3）])[
  #strong[(1)]　広がりは、$psi$をずらしても$ee^(-ii p_0 x slash ℏ)$をかけても変わらないので、$chevron.l x chevron.r = chevron.l p chevron.r = 0$とします。実数$lambda$について
  $ 0 <= integral |x psi + lambda psi'|^2 dif x = sigma_x^2 - lambda + (lambda^2 sigma_p^2) / ℏ^2 $
  です。まんなかの項は、$psi^* psi' + psi psi^*' = (|psi|^2)'$の部分積分$integral x (|psi|^2)' dif x = -1$から、最後の項は$chevron.l p^2 chevron.r = ℏ^2 integral |psi'|^2 dif x$から出ます。どんな$lambda$でも負にならないので、判別式が$1 - 4 sigma_x^2 sigma_p^2 slash ℏ^2 <= 0$で、$sigma_x sigma_p >= ℏ slash 2$です。

  等号は$x psi + lambda psi' = 0$となる$lambda$があるときで、$psi prop ee^(-x^2 slash (2 lambda))$のガウス型（をずらし、$ee^(ii p_0 x slash ℏ)$をかけたもの）です。

  #strong[(2)]　$chevron.l x^2 chevron.r >= sigma_x^2$、$chevron.l p^2 chevron.r >= sigma_p^2$と$A + B >= 2 sqrt(A B)$から
  $ chevron.l E chevron.r = (chevron.l p^2 chevron.r) / (2 m) + (m omega^2 chevron.l x^2 chevron.r) / 2 >= sigma_p^2 / (2 m) + (m omega^2 sigma_x^2) / 2 >= omega sigma_x sigma_p >= (ℏ omega) / 2 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　幅$L$に閉じこめると$sigma_x <= L slash 2$なので$sigma_p >= ℏ slash L$で
  $ chevron.l K chevron.r >= ℏ^2 / (2 m L^2) = (1.055 times 10^(-34))^2 / (2 times 9.11 times 10^(-31) times (1.0 times 10^(-9))^2) "J" approx 6.1 times 10^(-21) "J" approx 0.038 "eV" $
  です。
  ]
]
