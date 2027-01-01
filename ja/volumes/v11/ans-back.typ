#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [2階差分を正確に計算し、差分近似の誤差を見積もること。連続極限で保つ量の意味を説明し、波動方程式と波の速さを導くこと。数値で、おもりの列と波動方程式を比べること。], back: [第1節（差分近似、連続極限、波動方程式、連続とみなせる波長）])[
  #strong[(1)]　$q = 2 pi \/ lambda$ とおくと、$cos q(x + a) + cos q(x - a) = 2 cos q x cos q a$ なので
  $ (u(x + a) - 2 u(x) + u(x - a)) / a^2 = (2 cos q a - 2) / a^2 cos q x = -4 / a^2 sin^2 (q a) / 2 cos q x $
  です。$partial^2 u \/ partial x^2 = -q^2 cos q x$ で割ると、比は
  $ ((sin(q a \/ 2)) / (q a \/ 2))^2 = ((sin(pi a \/ lambda)) / (pi a \/ lambda))^2 approx 1 - 1 / 3 ((pi a) / lambda)^2 $
  です（$sin y approx y - y^3 \/ 6$）。1との違いは、およそ $(2 pi a \/ lambda)^2 \/ 12$ です。

  #strong[(2)]　同じ物体を細かく分けるので、長さ1あたりの質量 $m \/ a$ は変わりません。長さ $ell$ の部分には $ell \/ a$ 本のばねが直列に並び、その硬さは $k a \/ ell$ なので、物体の硬さを変えないには $k a$ を一定にします。運動方程式 $m u''_n = k (u_(n + 1) - 2 u_n + u_(n - 1))$ を $a$ で割り、$a -> 0$ で2階差分が $partial^2 u \/ partial x^2$ になるので、$(m \/ a) partial^2 u \/ partial t^2 = k a partial^2 u \/ partial x^2$、つまり波動方程式で、$v = sqrt(k a \/ (m \/ a)) = a sqrt(k \/ m)$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　線密度は $rho = 0.020 \/ 0.040 = 0.50$~kg/m です。$sqrt(k \/ m) = sqrt(200 \/ 0.020) = 100$~rad/s なので、波の速さは $v = 0.040 times 100 = 4.0$~m/s です。$lambda = 0.20$~m では
  $ omega_"列" = 2 times 100 sin (pi times 0.040) / 0.20 "rad/s" approx 118 "rad/s", quad omega_"波" = (2 pi times 4.0) / 0.20 "rad/s" approx 126 "rad/s" $
  で、おもりの列のほうが 6.5% ほど小さくなります（(1) の見積もり $(2 pi a \/ lambda)^2 \/ 24 approx 0.066$ とおよそ合います。角振動数の比は、(1) の比の平方根だからです）。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [弦の小さな部分の力を、張力の向きと小角近似で求め、弦の運動方程式を導くこと。重力を無視してよいことを数で確かめること。弦の波の速さと仕事率を数値で求めること。進行波で、エネルギーが速さ $v$ で運ばれ、保存の式を満たすことを示すこと。], back: [第2節（弦の運動方程式、近似を確かめる）、第7節（エネルギー密度と流れ、保存の式、正弦波の仕事率）])[
  #strong[(1)]　両端は、となりの部分から接線の向きに大きさ $S$ の力で引かれます。接線の角を $alpha$ とすると、右端の縦の成分は $S sin alpha(x + Delta x)$、左端は $-S sin alpha(x)$ です。傾きが小さいので $sin alpha approx tan alpha = partial u \/ partial x$ で、合計は $S$ と両端での $partial u \/ partial x$ の差の積で、その差は傾き $partial^2 u \/ partial x^2$ と $Delta x$ の積なので、$S (partial^2 u \/ partial x^2) Delta x$ です。横の成分の差は $S (cos alpha(x + Delta x) - cos alpha(x))$ で、$cos alpha approx 1 - alpha^2 \/ 2$ なので、$alpha$ の2乗の小ささしか残らず、無視できます。

  この部分の質量は $rho Delta x$ なので、運動方程式を $Delta x$ で割ると、弦の運動方程式
  $ rho (partial^2 u) / (partial t^2) = S (partial^2 u) / (partial x^2) $
  が得られます。

  #strong[(2)]　$v = sqrt(600 \/ (6.0 times 10^(-3)))$~m/s $= sqrt(1.0 times 10^5)$~m/s $approx 3.2 times 10^2$~m/s です。重力だけでたるんだ弦は $S dif^2 u \/ upright(d) x^2 = rho g$ を満たす放物線で（第2節確認問題2.3）、まん中のたるみは $rho g L^2 \/ (8 S) = 0.0588 \/ 4800$~m $approx 1.2 times 10^(-5)$~m です。振動の振幅（(3) では 0.50~mm）の40分の1ほどなので、重力は無視できます。

  #strong[(3)]　$sqrt(rho S) = sqrt(6.0 times 10^(-3) times 600) approx 1.90$~kg/s、$omega = 2 pi times 220 approx 1.38 times 10^3$~rad/s なので
  $ chevron.l P chevron.r = 1 / 2 sqrt(rho S) omega^2 a^2 approx 1 / 2 times 1.90 times (1.38 times 10^3)^2 times (0.50 times 10^(-3))^2 "W" approx 0.45 "W" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$partial u \/ partial t = -v f'$、$partial u \/ partial x = f'$ なので、運動エネルギーの密度は $(1 \/ 2) rho v^2 f'^2 = (1 \/ 2) S f'^2$ で、ポテンシャルエネルギーの密度 $(1 \/ 2) S f'^2$ と等しくなります（$rho v^2 = S$）。$e = S f'^2$ で、$P = -S f' (-v f') = v S f'^2 = v e$ です。

  また、$partial e \/ partial t = -2 v S f' f'' = -partial P \/ partial x$ なので、$partial e \/ partial t + partial P \/ partial x = 0$ が成り立ちます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [変数を変えてダランベールの解を導き、進行波が形を変えずに速さ $v$ で進むことを説明すること。はじめの速度だけが与えられた場合に、解の式を区間の重なりとして使い、乱れが速さ $v$ より速く伝わらないことを確かめること。], back: [第3節（進行波、ダランベールの解、はじめの条件、乱れの届く範囲）])[
  #strong[(1)]　$partial xi \/ partial x = partial eta \/ partial x = 1$、$partial xi \/ partial t = -v$、$partial eta \/ partial t = v$ なので、連鎖律から
  $ (partial^2 u) / (partial x^2) &= (partial^2 U) / (partial xi^2) + 2 (partial^2 U) / (partial xi partial eta) + (partial^2 U) / (partial eta^2) \
  (partial^2 u) / (partial t^2) &= v^2 ((partial^2 U) / (partial xi^2) - 2 (partial^2 U) / (partial xi partial eta) + (partial^2 U) / (partial eta^2)) $
  です（偏微分の順序は交換できます）。波動方程式に入れると $-4 v^2 partial^2 U \/ partial xi partial eta = 0$ です。$partial U \/ partial xi$ は $eta$ によらないので $F(xi)$ と書け、$f' = F$ として $U - f(xi)$ は $xi$ によらない $g(eta)$ です。

  こうして $u = f(x - v t) + g(x + v t)$ です。$f(x - v t)$ は時刻0の形 $f(x)$ を右へ $v t$ だけずらしたもので、形を変えずに速さ $v$ で右へ進みます。

  #strong[(2)]　$u_0 = 0$ なので、$u(x, t) = (1 \/ (2 v)) integral_(x - v t)^(x + v t) w_0(s) dif s$ で（$w_0(s)$ ははじめの速度）、区間 $[x - v t, x + v t]$ と $[-b, b]$ の重なりの長さに $W \/ (2 v)$ をかけたものです。$x = 3 b$、$t = 4 b \/ v$ では区間は $[-b, 7 b]$ で、重なりは $2 b$ なので、$u = W b \/ v$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　区間 $[3 b - v t, 3 b + v t]$ が $[-b, b]$ と重なるのは、$3 b - v t < b$、つまり $t > 2 b \/ v$ のときです。はじめに乱れがあったいちばん近い点 $x = b$ から、距離 $2 b$ を速さ $v$ で伝わる時間です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [両端固定の弦の基準振動を数値で求め、定在波を進行波に分けること。自由端の境界条件と、おもりの列の極限を確かめること。], back: [第4節（正弦波）、第5節（定在波、境界条件、弦の基準振動、おもりの列の極限）])[
  #strong[(1)]　$v = sqrt(160 \/ (1.0 times 10^(-3)))$~m/s $= 400$~m/s で、$f_n = n v \/ (2 L) = n times 250$~Hz なので、250~Hz、500~Hz、750~Hz です。

  #strong[(2)]　節は $sin(3 pi x \/ L) = 0$ の点で、$x = 0$、$L \/ 3 approx 0.27$~m、$2 L \/ 3 approx 0.53$~m、$L = 0.80$~m です。$k = 3 pi \/ L$ として、$sin A cos B = (1 \/ 2)[sin(A - B) + sin(A + B)]$ から
  $ u = a / 2 sin(k x - omega_3 t) + a / 2 sin(k x + omega_3 t) $
  で、右へ進む波と左へ進む波の和です。

  #strong[(3)]　軽い輪にはたらく縦の力 $-S partial u \/ partial x$ が0でなければならないので、$(partial u \/ partial x)(L, t) = 0$ です。左端の固定から形は $sin k x$ で、右端の条件は $cos k L = 0$ なので、いちばん長い波長は $4 L$（$k L = pi \/ 2$）です。いちばん低い振動数は $v \/ (4 L) = 400 \/ 3.2 = 125$~Hz です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$Omega = sqrt(k \/ m)$ と書くと、$v = a Omega$ です。$j = 1$ では $theta_1 = pi \/ (N + 1) = pi \/ 4$ なので
  $ omega_"列" = 2 Omega sin pi / 8, quad omega_"弦" = (v pi) / L = (a Omega pi) / (4 a) = (Omega pi) / 4 $
  です。比は $sin(pi \/ 8) \/ (pi \/ 8) approx 0.383 \/ 0.393 approx 0.97$ です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [変数分離法で弦の基準振動を導き、はじめの形をモード展開して、モードのエネルギーを求めること。モード展開の係数が基準座標の弦版であることと、はじいた弦とたたいた弦の違いを説明すること。], back: [第6節（変数分離法、モード展開、はじいた弦とたたいた弦、基準座標との対応）、第7節（モードごとのエネルギー）、第10巻第2節（$sin$ だけのフーリエ級数）])[
  #strong[(1)]　$X q != 0$ のところで $X q'' = v^2 X'' q$ を $v^2 X q$ で割ると、$q'' \/ (v^2 q) = X'' \/ X$ です。左辺は時刻だけ、右辺は場所だけで決まるので、どちらも同じ定数です。第6節のように割る前の式に戻れば、$X$ や $q$ が0の点でも方程式が成り立ちます。

  定数が0なら $X$ は直線、正なら増える指数関数と減る指数関数の和です。どちらも $X(0)=X(L)=0$ を課すと $X$ はどこでも0になります。

  負の定数 $-k^2$（$k>0$）なら $X''=-k^2 X$。$X(0)=0$ から余弦の項が消え、$X(L)=0$ から $sin(k L)=0$ です。定数倍を $q$ に含めると
  $ X = sin (n pi x) / L, quad q'' = -omega_n^2 q, quad omega_n = (n pi v) / L quad (n=1,2,dots.c). $

  #strong[(2)]　$sin^3 alpha = (3 sin alpha - sin 3 alpha) \/ 4$ から、$A_1 = 3 h \/ 4$、$A_3 = -h \/ 4$、ほかの $A_n$ は0です。初めの速度が0なので、時間の正弦の係数 $B_n$ はすべて0です。残る2つの項を足すと
  $ u(x, t) = (3 h) / 4 sin (pi x) / L cos omega_1 t - h / 4 sin (3 pi x) / L cos omega_3 t $
  です。

  #strong[(3)]　おもりの列の基準座標は、長さ1にそろえた基準振動の形 $bold(u)_i$ と変位 $bold(x)$ の内積 $q_i = bold(u)_i dot bold(x)$ で、$q''_i = -omega_i^2 q_i$ とばらばらに単振動しました。弦では内積が積の積分に変わります。正弦の2乗の積分は $L \/ 2$ なので、その分を割ると
  $ q_n (t) = 2 / L integral_0^L u(x,t) sin (n pi x) / L dif x. $
  これが弦の基準座標で、$q''_n = -omega_n^2 q_n$ です。

  #colbreak()
  #strong[到達テスト 5　(3) の続き　弦の鳴らし方を比べる]

  はじく場合もたたく場合も、中央の左右で対称なので偶数番は出ません。奇数番を比べます。

  三角形では傾きが中央で変わり、第6節で求めた振幅は、中央の高さを $H$ として $8 H \/ (n^2 pi^2)$ です。

  たたいた幅 $d$ が $L \/ n$ よりずっと小さいと、たたいた範囲では正弦がほぼ $+1$ か $-1$ です。初速度を $W$ とすると $|omega_n B_n| approx 2 |W| d \/ L$。これを $n$ に比例する $omega_n$ で割るので、$|B_n|$ は $1 \/ n$ にほぼ比例します。

  $d$ を固定して $n$ を大きくすると、たたいた範囲で正弦の正負が打ち消し合います。確認問題6.4の積分に戻ると、奇数番では
  $ |B_n| = (4 |W| L) / (pi^2 v n^2) abs(sin (n pi d) / (2 L)) <= (4 |W| L) / (pi^2 v n^2) $
  です。正弦の絶対値は1以下です。大きい $n$ にまで $1 \/ n$ の近似は使えません。三角形のほうは同じ式のままです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$E_n = (rho L \/ 4) omega_n^2 A_n^2$ です。$omega_3 = 3 omega_1$ なので
  $ E_1 = (rho L) / 4 omega_1^2 (9 h^2) / 16, quad E_3 = (rho L) / 4 (9 omega_1^2) h^2 / 16 $
  で、2つは等しくなります。振幅は3分の1でも、角振動数が3倍なので、エネルギーは同じです。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [つなぎ目の条件の理由を説明し、インピーダンスから反射と透過を求めること。山の形の変わり方と、固定端の極限を確かめること。], back: [第8節（つなぎ目の条件、波のインピーダンス、反射率と透過率、固定端と自由端）])[
  #strong[(1)]　弦は切れないので、ずれが続きます（$u(0^-, t) = u(0^+, t)$）。結び目の質量は無視できるので、結び目にはたらく縦の力 $S partial u \/ partial x (0^+) - S partial u \/ partial x (0^-)$ は0で、傾きも続きます。

  #strong[(2)]　$Z = sqrt(rho S)$ なので、$Z_2 = Z_1 \/ 2$ です。
  $ B / A = (Z_1 - Z_2) / (Z_1 + Z_2) = 1 / 3, quad C / A = (2 Z_1) / (Z_1 + Z_2) = 4 / 3, quad R = 1 / 9, quad T = (4 Z_1 Z_2) / (Z_1 + Z_2)^2 = 8 / 9 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　反射の山は、上向きのまま高さ $h \/ 3$、幅 $b$ です。透過の山は、上向きで高さ $4 h \/ 3$ です。弦2の速さは $v_2 = sqrt(S \/ rho_2) = 2 v_1$ なので、山は横に2倍にのび、幅はおよそ $2 b$ です。弦2を限りなく重くすると（$Z_2 -> infinity$）、$B \/ A -> -1$、$C \/ A -> 0$ です。波はすべて反射し（$R = 1$）、山は逆さになって戻ります。固定端と同じです。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [分散関係から位相速度と群速度を求め、分散のない波と比べること。2つの波の重ね合わせと比べること。波束が群速度で進むことを導くこと。正弦波が進めない角振動数を読むこと。], back: [第4節（位相速度）、第9節（分散、群速度、波束）])[
  #strong[(1)]　角振動数は $omega = sqrt(400 times 4.0 + 900) = 50$~rad/s、位相速度は $v_"p" = omega \/ k = 25$~m/s です。分散関係の両辺を2乗して $k$ で微分すると $omega v_"g" = v^2 k$ なので、群速度は
  $ v_"g" = (v^2 k) / omega = (400 times 2.0) / 50 "m/s" = 16 "m/s" $
  です。
  ばねの床をはずすと $omega = v k$（波動方程式）で、どの波数でも $v_"p" = v_"g" = v = 20$~m/s です。

  #strong[(2)]　$k = 2.1$~rad/m では $omega = sqrt(1764 + 900) approx 51.6$~rad/s なので、かたまりの速さは $Delta omega \/ Delta k approx (51.6 - 50) \/ 0.1 approx 16$~m/s で、群速度とほぼ等しくなります。

  #strong[(3)]　$k_0$ のまわりにだけ大きい関数 $A(k)$ で、波束を次のように書きます。
  $ u = integral A(k) upright(e)^(ii (k x - omega(k) t)) (dif k) / (2 pi) $
  $omega(k) approx omega_0 + v_"g" (k - k_0)$ とすると、$k x - omega t = k_0 x - omega_0 t + (k - k_0)(x - v_"g" t)$ なので
  $ u approx upright(e)^(ii (k_0 x - omega_0 t)) integral A(k) upright(e)^(ii (k - k_0)(x - v_"g" t)) (dif k) / (2 pi) $
  です。積分は $x - v_"g" t$ だけの関数なので、包絡線は形を保って速さ $v_"g"$ で進みます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　分散関係から $k^2 = (omega^2 - omega_"c"^2) \/ v^2$ で、$omega = 20$~rad/s では $(400 - 900) \/ 400 < 0$ です。実数の波数がないので、波は正弦波として進めず、ずれは端から離れると指数関数で小さくなるだけです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [膜から波動方程式を導くこと。平面波の量と、交わる平面波の縞の間隔を求めること。球面波を連鎖律で導き、振れ幅の理由を説明すること。干渉の向きと強さを求め、振動数がずれると干渉が平均で消えることを説明すること。], back: [第10節（膜と3次元の波動方程式、平面波、球面波）、第11節（重なった波の強さ、2つの点波源、振動数の違う波）])[
  #strong[(1)]　辺の長さが $Delta x$、$Delta y$ の長方形を考えます。$y$ の向きの2辺は大きさ $S Delta y$ の力で、$x$ の向きの2辺は大きさ $S Delta x$ の力で引かれます。弦と同じく考えると、縦の成分の合計は $S Delta y (partial^2 u \/ partial x^2) Delta x + S Delta x (partial^2 u \/ partial y^2) Delta y$ です。これを質量 $rho Delta x Delta y$ で割ると、2次元の波動方程式
  $ (partial^2 u) / (partial t^2) = v^2 ((partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2)), quad v = sqrt(S / rho) $
  が得られます。3次元では、かっこの中に $partial^2 u \/ partial z^2$ を足します。

  #strong[(2)]　$|bold(k)_1| = sqrt(8.0^2 + 6.0^2) = 10$~rad/m なので
  $ lambda = (2 pi) / 10 "m" approx 0.63 "m", quad omega = 340 times 10 "rad/s" = 3.4 times 10^3 "rad/s", quad f = omega / (2 pi) approx 541 "Hz" $
  です。進む向きは $(0.80, 0, -0.60)$ で、$x z$ 平面の中を、$x$ 軸から $z$ の負の側へ $37 degree$ の向きです。2つの波の位相の差は $(bold(k)_1 - bold(k)_2) dot bold(r) = -12 z$ なので、強め合う場所は $z$ が一定の平面の並びで、間隔は $2 pi \/ 12 approx 0.52$~m です。

  #strong[(3)]　$partial r \/ partial x = x \/ r$ と連鎖律から $partial u \/ partial x = (partial u \/ partial r)(x \/ r)$ です。これをもう1回 $x$ で偏微分すると、積の微分から $partial^2 u \/ partial x^2 = (partial^2 u \/ partial r^2)(x^2 \/ r^2) + (partial u \/ partial r)(1 \/ r - x^2 \/ r^3)$ です。$y$、$z$ も同じ形なので、3つを足すと、$x^2 + y^2 + z^2 = r^2$ から
  $ (partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2) + (partial^2 u) / (partial z^2) = (partial^2 u) / (partial r^2) + 2 / r (partial u) / (partial r) = 1 / r (partial^2 (r u)) / (partial r^2) $
  です。$r u$ は1次元の波動方程式を満たし、ダランベールの解から、外へ広がる波は $u = f(r - v t) \/ r$ です。波が運ぶエネルギーは振幅の2乗に比例し、半径 $r$ の球面の面積は $4 pi r^2$ なので、振れ幅が $1 \/ r$ のとき、球面全体を1秒に通るエネルギーは $r$ によらず一定です。

  エネルギーが保存されたまま、広い球面に薄まるのです。

  #strong[(4)]　遠くの点までの道のりの差は $d sin theta$ です。強め合う向きは $d sin theta = m lambda$、つまり $sin theta = m \/ 3$ で、$sin theta = 0$、$1 \/ 3$、$2 \/ 3$ です（$m = 3$ は $90 degree$ で、範囲の外です）。弱め合う向きは $sin theta = (m + 1 \/ 2) \/ 3$ で、$sin theta = 1 \/ 6$、$1 \/ 2$、$5 \/ 6$ です。強め合う向きでは2つの複素振幅がどちらも $A$ なので、強さは $(1 \/ 2)|A + A|^2 = 4 times (1 \/ 2)|A|^2$ で、1つだけのときの4倍です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　2つの波の位相の差が時間とともに変わるので、強め合う向きと弱め合う向きが動き続けます。1つの点では、音がうなりのように大きくなったり小さくなったりし、長い時間で平均すると、干渉の項は0になって、強さは2つの強さの和になります。
  ]
]
