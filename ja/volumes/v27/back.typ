#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])



#exercise("out1", [1], kind: [到達テスト])[
  (1)では $x=cos theta$、$P_l^m=(1-x^2)^(m \/ 2) upright(d)^m P_l \/ upright(d) x^m$ とします。(2)(3)では $x$ は直交座標、$theta$ は天頂角、$phi$ は方位角です。大きさ1の球面調和関数には $m>=0$ で $(-1)^m$ を含め、$Y_(2,plus.minus 1)=minus.plus sqrt(15 \/ (8 pi))sin theta cos theta dot ee^(plus.minus ii phi)$ とします。真空中で球の外のポテンシャルの各項は $q_(l m) Y_(l m) \/ ((2l+1)epsilon_0 r^(l+1))$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ルジャンドル陪関数 $P_3^1$ と $P_3^2$ を、$P_3 (x) = (5 x^3 - 3 x) \/ 2$ から求めなさい。それぞれ $-1 < x < 1$ に零点がいくつあるかも答えなさい。],
    [(2)　半径 $R$ の球面の上の静電ポテンシャルが $V_0 sin theta cos theta cos phi$ に保たれ、球の中と外には電荷がありません。中心で有限、無限遠で0になる中と外のポテンシャルを求め、直交座標で書きなさい。],
    [(3)　(2) の外のポテンシャルから、0でない多重極モーメント $q_(l m)$ を求めなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  関数とその導関数が両端で有限な場合に限ります。$p(0)=1$ とし、内積は $chevron.l f,g chevron.r_w=integral_(-1)^1 overline(f) g w dif x$ です。
  区間 $-1 < x < 1$ の方程式 $(1 - x^2) y'' - 3 x y' + lambda y = 0$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この式を $(p y')' + lambda w y = 0$ の形に直し、$p$ と重み $w$ を求めなさい。],
    [(2)　$y = 1$ と $y = 4 x^2 - 1$ が解になる $lambda$ をそれぞれ求め、2つが重み $w$ をつけた内積で直交することを確かめなさい。],
    [(3)　この問題では、$x = plus.minus 1$ でほかに条件を課さなくても、固有値は実数で、違う固有値の固有関数は直交します。その理由を、端の項の形から説明しなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  ベッセル関数の級数は $J_nu (x)=sum_(j=0)^infinity (-1)^j (x \/ 2)^(2j+nu) \/ (j! Gamma(j+nu+1))$ です。膜では $x=k r$ とし、中心で有限なモード $J_m (k r)$ がふちで0になります。角振動数は波の速さと波数 $k$ の積です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ベッセル関数の級数から、$J_2 (x)$ を $x^4$ の項まで書きなさい。],
    [(2)　半径 $0.20$~m の円い膜（波の速さ 50~m/s）のふちを止めます。波の速さは一定です。いちばん低い振動数と2番目に低い振動数を、$J_0$、$J_1$ の最初の正の零点 $2.405$、$3.832$ から求めなさい。],
    [(3)　半径 $a$ の球の中の、方位角にも天頂角にもよらない（$l = 0$ の）音の定在波 $j_0 (k r)=sin(k r) \/ (k r)$ で、球面で圧力の変化が0になるとします。振動数の比を求め、(2) の膜の $m = 0$ のモードの比（$2.405 : 5.520 : 8.654$）と比べなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  $n$ は0以上の整数です。$H_n$ の最高次の係数は $2^n$ で、実数全体で重み $ee^(-x^2)$ に対して直交し、大きさの2乗は $2^n n! sqrt(pi)$ です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$y'' - 2 x y' + lambda y = 0$ の0でない級数解で、$lambda$ が $2 n$ の形でないと $psi = y ee^(-x^2 \/ 2)$ が両側の無限遠でともに0に近づくことはない理由を、係数の漸化式から説明しなさい。],
    [(2)　$psi_1 = 2 x ee^(-x^2 \/ 2)$ が $-psi'' + x^2 psi = 3 psi$ を満たすことを、直接計算して示しなさい。],
    [(3)　$x H_n = H_(n + 1) \/ 2 + n H_(n - 1)$ と直交性を使って、$integral_(-infinity)^infinity x H_1 H_2 ee^(-x^2) dif x$ を求めなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  上向きを正とし、単位長さあたりの力 $f$ に対し $-T u''=f$、$-T G''=delta(x-x')$ とします。
  長さ $L$、張力 $T$ の弦の両端を止めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点 $x'$ に上向きの力1を加えたときの形 $G(x, x')$ を、つなぎの条件を書いて求めなさい。],
    [(2)　弦には、重さによる下向きの力が、長さあたり $f_0$ で一様にかかっています。真ん中に上向きの力 $F$ を加えて、真ん中のずれを0にします。$F$ を求めなさい。],
    [(3)　(2) のとき、$0 <= x <= L \/ 2$ の弦の形を求め、いちばん下がる点とその深さを答えなさい。],
    [(4)　(1) の $G$ で $G(x, x') = G(x', x)$ を確かめなさい。また、時間の問題のインパルス応答は力を加える前の時刻で0なのに、(1) の $G$ は力を加えた点の両側で0でない理由を、条件の与え方から説明しなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  $z>0$ の領域で、遠くでも絶対値に上限がある解を考えます。$s^2=(x-x')^2+(y-y')^2+z^2$ として、平面全体での積分 $phi=(z \/ (2 pi)) integral phi(x',y',0) s^(-3) dif x' dif y'$ を使えます。
  平面 $z = 0$ の上で、帯 $-b < x < b$（$y$ は何でもよい）だけをポテンシャル $V_0$ にし、ほかの部分は0にします。

  $z > 0$ には電荷がなく、ポテンシャルは遠くでも有限です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z > 0$ のポテンシャルを、平面の上の値の積分で書き、$y'$ について積分しなさい。],
    [(2)　$phi(x, z) = (V_0 \/ pi) (arctan((b - x) \/ z) + arctan((b + x) \/ z))$ を示しなさい。],
    [(3)　$z -> +0$ での極限を帯の両端も含めて求めなさい。また、$z$ が $b$ より十分大きいときの $x = 0$ の値を求めなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  境界のない空間で、遠くから波が入らない遅延グリーン関数を使います。空間の変換には $ee^(-ii bold(k) dot bold(r))$、時間の逆変換には $ee^(-ii omega t) \/ (2 pi)$ を使い、$k=abs(bold(k))$ とします。
  源のある波動方程式 $nabla^2 psi - (1 \/ c^2) partial^2 psi \/ partial t^2 = -f$ を考えます。原点で時刻0に一瞬だけ光る源 $f = delta^3 (bold(r)) delta(t)$ への応答を $G(bold(r), t)$ とし、$theta(t)$ は階段関数とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　空間についてフーリエ変換した $tilde(G)(bold(k), t)$ が満たす式を書き、$t > 0$ で $tilde(G) = c sin(c k t) \/ k$、$t < 0$ で0になる理由を、極の位置と留数定理から説明しなさい。],
    [(2)　以下では $G=delta(t-r \/ c) \/ (4 pi r)$ を使います。原点にある源が $f = q delta^3 (bold(r)) sin omega t$ と振動し続けています。$psi(bold(r), t)$ を求め、振れ幅と位相が距離 $r$ でどう変わるかを説明しなさい。],
    [(3)　原点の点の源 $f = q delta^3 (bold(r)) theta(t)$ が、時刻0に入り、そのまま続きます。$psi(bold(r), t)$ を求め、十分に時間がたったときの形を、静止した源の $G_0=1 \/ (4 pi r)$ と比べなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  重みは1で、固有関数 $phi_n$ の正弦の係数を1とし、$N_n=integral_0^L phi_n^2 dif x$ とします。$cal(L)$ は微分の演算子で、$cal(L) G=delta(x-x')$ です。
  長さ $L$、張力 $T$ の弦の、$x = 0$ を止め、$x = L$ は上下に自由に動ける（$u'(L) = 0$）とします。$cal(L) = -T upright(d)^2 \/ upright(d) x^2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この端の条件の $cal(L)$ の固有関数と固有値を求め、$N_n$ を答えなさい。],
    [(2)　グリーン関数を固有関数の和で書き、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots = pi^2 \/ 8$ を使って $G(L, L)$ を求めなさい。],
    [(3)　(2) の値を、つなぎの条件で求めたグリーン関数 $G(x, x') = min(x, x') \/ T$ の値と比べなさい。],
    [(4)　ここだけは両端を止め、線密度を一定の $rho$ とします。$omega_n=(n pi \/ L)sqrt(T \/ rho)$ とし、弦の真ん中 $x' = L \/ 2$ を、力 $F_0 cos omega t$ で揺すります。共鳴しない $omega_n$ はどれですか。理由も答えなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#set text(size: 9.65pt)
#glossary(
  ([ルジャンドル陪方程式], [$((1 - x^2) y')' + (l(l + 1) - m^2 \/ (1 - x^2)) y = 0$。球座標の $theta$ の式を $x = cos theta$ で書いたもの], [第1節]),
  ([ルジャンドル陪関数 $P_l^m$], [$(1 - x^2)^(m \/ 2) upright(d)^m P_l \/ upright(d) x^m$（$0 <= m <= l$）。$P_1^1 = sin theta$、$P_2^2 = 3 sin^2 theta$], [第1節]),
  ([球面調和関数 $Y_(l m)$], [$(-1)^m sqrt((2 l + 1) (l - m)! \/ (4 pi (l + m)!)) P_l^m (cos theta) dot ee^(ii m phi)$（$m >= 0$）、$Y_(l, -m) = (-1)^m overline(Y_(l m))$], [第1節]),
  ([球面調和関数の直交性], [$integral overline(Y_(l m)) Y_(l' m') dif Omega$ は、$l = l'$ かつ $m = m'$ で1、ほかは0（$dif Omega = sin theta dif theta dif phi$）], [第1節]),
  ([球面調和関数の加法定理], [2つの向き $(theta, phi)$、$(theta', phi')$ のなす角 $gamma$ について $P_l (cos gamma) = (4 pi \/ (2 l + 1)) sum_m overline(Y_(l m) (theta', phi')) Y_(l m) (theta, phi)$], [第1節]),
  ([多重極モーメント $q_(l m)$], [$integral r'^l overline(Y_(l m)) rho dif V'$。電荷を囲む球の外のポテンシャルは $(1 \/ epsilon_0) sum q_(l m) Y_(l m) \/ ((2 l + 1) r^(l + 1))$], [第1節]),
  ([$cal(L)$], [微分の演算子（関数を関数に変える規則）。区間の長さ $L$ と区別して筆記体で書く], [第2節]),
  ([エルミート演算子], [端の条件を満たすどんな $f$、$g$ でも $chevron.l f, cal(L) g chevron.r = chevron.l cal(L) f, g chevron.r$ となる演算子], [第2節]),
  ([スツルム-リウヴィル問題], [$(p y')' + q y + lambda w y = 0$ を端の条件とともに解く問題。$w$ を重みと呼ぶ], [第2節]),
  ([$chevron.l f, g chevron.r_w$], [重みつきの内積 $integral overline(f) g w dif x$], [第2節]),
  ([固有関数の直交性], [エルミート演算子の固有値は実数で、違う固有値の固有関数は重み $w$ つきの内積で直交する], [第2節]),
  ([ベッセルの方程式], [$x^2 y'' + x y' + (x^2 - nu^2) y = 0$。円の中の $nabla^2 u + k^2 u = 0$ の $r$ の式（$x = k r$）], [第3節]),
  ([ベッセル関数 $J_nu$], [$sum (-1)^k (x \/ 2)^(2 k + nu) \/ (k! Gamma(k + nu + 1))$。$J_0 = 1 - x^2 \/ 4 + dots$], [第3節]),
  ([ノイマン関数 $N_nu$], [ベッセルの方程式のもう1つの解（第2種のベッセル関数）で、$x = 0$ で発散する], [第3節]),
  ([$alpha_(m n)$], [$J_m$ の $n$ 番目の正の零点。$alpha_(0 1) = 2.405$、$alpha_(1 1) = 3.832$。円い膜の角振動数は $v alpha_(m n) \/ a$], [第3節]),
  ([球ベッセル関数 $j_l$], [$sqrt(pi \/ (2 x)) J_(l + 1 \/ 2) (x)$。$j_0 = sin x \/ x$。遠くで $sin(x - l pi \/ 2) \/ x$], [第3節]),
  ([エルミート多項式 $H_n$], [$y'' - 2 x y' + 2 n y = 0$ の多項式の解で、$x^n$ の係数は $2^n$。母関数は $ee^(2 x t - t^2)$], [第4節]),
  ([エルミート多項式の直交性], [$integral H_m H_n ee^(-x^2) dif x$ は $m != n$ で0、$m = n$ で $2^n n! sqrt(pi)$], [第4節]),
  ([$psi_n$], [$H_n ee^(-x^2 \/ 2)$。$-psi'' + x^2 psi = (2 n + 1) psi$ を満たす], [第4節]),
  ([グリーン関数], [決まった境界の条件のもとで、源を1点に集めた $delta(x - x')$ にしたときの解 $G(x, x')$。一般の源への応答は $integral G f dif x'$], [第5節]),
  ([ポアソン方程式のグリーン関数], [$nabla^2 G = -delta^3 (bold(r) - bold(r)')$ の解。境界がなければ $G_0 = 1 \/ (4 pi abs(bold(r) - bold(r)'))$、表面で0のものが $G_"D"$], [第6節]),
  ([グリーンの第2の恒等式], [$integral_V (u nabla^2 v - v nabla^2 u) dif V = integral.surf_S (u partial v \/ partial n - v partial u \/ partial n) dif S$], [第6節]),
  ([3次元のフーリエ変換], [$tilde(f)(bold(k)) = integral f ee^(-ii bold(k) dot bold(r)) dif V$、$f = integral tilde(f) ee^(ii bold(k) dot bold(r)) dif^3 k \/ (2 pi)^3$。$nabla^2$ は $-k^2$ 倍になる], [第7節]),
  ([波動方程式の遅延グリーン関数], [$nabla^2 G - (1 \/ c^2) partial^2 G \/ partial t^2 = -delta^3 (bold(r)) delta(t)$ の、$t < 0$ で0の解 $delta(t - r \/ c) \/ (4 pi r)$。一瞬の点の源の影響は、半径 $c t$ の球面の上にだけある], [第7節]),
  ([遅れた時刻], [点 $bold(r)'$ の源が点 $bold(r)$ に影響する時刻から、伝わる時間を引いた $t - abs(bold(r) - bold(r)') \/ c$], [第7節]),
  ([$N_n$], [固有関数の大きさの2乗 $chevron.l phi_n, phi_n chevron.r_w$], [第8節]),
  ([固有関数の完全性], [固有関数の部分和との差の、重みつきの2乗の積分が0に近づくこと。$sum phi_n (x) phi_n (x') \/ N_n = delta(x - x') \/ w$], [第8節]),
  ([固有関数展開], [完全な固有関数の組で $f = sum c_n phi_n$、$c_n = chevron.l phi_n, f chevron.r_w \/ N_n$ と書くこと], [第8節]),
)
