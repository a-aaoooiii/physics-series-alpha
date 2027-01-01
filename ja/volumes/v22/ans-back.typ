#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [一様な球の電子雲の模型で分極率を求め、気体の分極と電気感受率を見積もること。分極の定義と、誘電体と導体の違いを、言葉で説明すること。], back: [第1節（電子雲の模型、分極率、分極、誘電体と導体）、第3節（電気感受率）。])[
  #strong[(1)]　原子核が電子雲の中心から $bold(d)$ だけずれてつり合っているとします。電子雲の電荷密度は $-2 e \/ (4 pi a^3 \/ 3)$ なので、一様に帯電した球の中の電場から、原子核の位置の電子雲の電場は
  $ (-2 e) / (4 pi a^3 \/ 3) bold(d) / (3 epsilon_0) = -(2 e bold(d)) / (4 pi epsilon_0 a^3) $
  です。原子核にはたらく力 $2 e bold(E) - (2 e)^2 bold(d) \/ (4 pi epsilon_0 a^3)$ が0なので、$2 e bold(d) = 4 pi epsilon_0 a^3 bold(E)$ です。双極子モーメントは $bold(p) = 2 e bold(d) = 4 pi epsilon_0 a^3 bold(E)$ で、分極率は
  $ alpha = 4 pi epsilon_0 a^3 $
  です。電荷 $2 e$ は消え、模型の分極率は電子雲の大きさだけで決まります。これを測った値と等しいとおくと
  $ a^3 = 2.1 times 10^(-31) space "m"^3, quad a approx 5.9 times 10^(-11) "m" $
  です。

  #strong[(2)]　$4 pi epsilon_0 approx 1.11 times 10^(-10)$~F/m を使うと、1個の原子の双極子モーメントは
  $ p = alpha E approx 1.11 times 10^(-10) times 2.1 times 10^(-31) times 1.0 times 10^6 approx 2.33 times 10^(-35) "C·m" $
  です。分極は、これに 1 m³ あたりの数をかけて
  $ P = N p approx 2.7 times 10^25 times 2.33 times 10^(-35) approx 6.3 times 10^(-10) space "C/m"^2 $
  です。電気感受率は
  $ chi_upright(e) = P / (epsilon_0 E) approx (6.3 times 10^(-10)) / (8.85 times 10^(-12) times 1.0 times 10^6) approx 7.1 times 10^(-5) $
  です。$chi_upright(e) = 4 pi N times alpha \/ (4 pi epsilon_0) = 4 pi times 2.7 times 10^25 times 2.1 times 10^(-31) approx 7.1 times 10^(-5)$ と計算しても同じです。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　分極は、単位体積あたりの双極子モーメントで、単位は C/m² です。物質の中の点のまわりで、原子と原子の間隔よりずっと大きく、場が変わる長さよりずっと小さい体積をとり、その中の双極子モーメントの和を体積で割って平均します。

  導体の中には、物質の中を自由に動ける電子があり、内部の電場が0になるまで表面に電荷が集まります。

  誘電体の中の電荷は原子や分子に縛られていて、原子の大きさよりずっと小さくずれるだけです。ずれは、ずれを戻そうとする力と電場の力がつり合うところで止まるので、分極電荷は外からの電場を一部しか打ち消せず、内部の電場は弱まりますが、0にはなりません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [双極子のポテンシャルの重ね合わせから分極電荷を導くこと。一様でない分極をもつ板で、内部にも分極電荷が現れる理由を説明し、電場を求めること。], back: [第2節（分極電荷の導き方、一様に分極した板）、第3節（電束密度）。])[
  #strong[(1)]　点 $bold(r)'$ の小さな体積 $dif V'$ の双極子モーメントは $bold(P)(bold(r)') dif V'$ なので、双極子のポテンシャルを重ね合わせると
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral_V (bold(P)(bold(r)') dot (bold(r) - bold(r)')) / (|bold(r) - bold(r)'|^3) dif V' = 1 / (4 pi epsilon_0) integral_V bold(P) dot nabla' 1 / (|bold(r) - bold(r)'|) dif V' $
  です（$nabla'$ は $bold(r)'$ での微分）。公式 $op("div")' (f bold(P)) = f op("div")' bold(P) + bold(P) dot nabla' f$ を $f = 1 \/ abs(bold(r) - bold(r)')$ で使い、第1項にガウスの定理を使うと
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral.surf thin (bold(P) dot hat(bold(n))) / (|bold(r) - bold(r)'|) dif S' + 1 / (4 pi epsilon_0) integral_V (-op("div")' bold(P)) / (|bold(r) - bold(r)'|) dif V' $
  です。これは、表面の電荷密度 $bold(P) dot hat(bold(n))$ と、内部の電荷密度 $-op("div") bold(P)$ がつくるポテンシャルです。

  #strong[(2)]　内部は $rho_upright(b) = -op("div") bold(P) = -P_0 \/ d$ です。面 $x = d$ では $hat(bold(n)) = bold(e)_x$ なので $sigma_upright(b) = P_0$、面 $x = 0$ では $bold(P) = bold(0)$ なので $sigma_upright(b) = 0$ です。面積あたりの合計は $-P_0 \/ d times d + P_0 + 0 = 0$ です。

  分極をつくるとき、面 $x$ を正の向きに通って移る正の電荷は、面積あたり $P(x)$ です。薄い層 $x$〜$x + Delta x$ には、左の面から $P(x)$ が入り、右の面から $P(x + Delta x)$ が出ていきます。

  分極が一様なら、入る量と出る量が等しく、層の中に電荷は残りません。この板では $P$ が $x$ とともに増えるので、出ていく量のほうが多く、層の中には負の電荷 $-(upright(d) P \/ upright(d) x) Delta x$ が残ります。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　電荷は $y z$ 平面に平行な面にそって一様に広がっているので、電場は $x$ の向きで、$x$ だけで決まります。面電荷 $sigma$ の平面は、面の両側に、面から離れる向きに大きさ $sigma \/ (2 epsilon_0)$ の電場をつくります。板の左側（$x < 0$）では、すべての電荷が右にあるので、電場は、面積あたりの電荷の合計に $-1 \/ (2 epsilon_0)$ をかけたものです。合計は0なので、電場は0です。同じく右側（$x > d$）でも0です。

  左側（$x < 0$）から位置 $x$ までの、ふたが面に平行な箱でガウスの法則を使うと、箱の中の電荷は面積あたり $-P_0 x \/ d$ なので、板の中の電場は
  $ bold(E) = -(P_0 x) / (epsilon_0 d) bold(e)_x = -bold(P) / epsilon_0 $
  です。このとき $bold(D) = epsilon_0 bold(E) + bold(P) = bold(0)$ で、自由な電荷がないことと合います。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [誘電体を半分だけ入れたコンデンサーで、$bold(E)$ の接線成分がつながることと、極板での $bold(D)$ と自由な電荷の関係を使い、静電容量を求めること。], back: [第3節（電束密度、誘電体を満たしたコンデンサー）、第4節（電場の境界条件）。])[
  #strong[(1)]　どちらの部分でも、電場は極板に垂直です。左右の境目の面は極板に垂直なので、電場は境目の面にそっています。$bold(E)$ の接線成分はつながるので、左右の電場は等しくなります。極板のあいだのポテンシャルの差は $V$ なので、どちらも $E = V \/ d$ です。電束密度は
  $ D_"左" = epsilon_upright(r) epsilon_0 V / d, quad D_"右" = epsilon_0 V / d $
  です。

  #strong[(2)]　導体の中の $bold(D)$ は0なので、$bold(D)$ の法線成分の跳びから、自由な面電荷密度は $D$ に等しく、左が $epsilon_upright(r) epsilon_0 V \/ d$、右が $epsilon_0 V \/ d$ です。分極は正の極板から負の極板へ向かう向きに $P = (epsilon_upright(r) - 1) epsilon_0 V \/ d$ で、正の極板に接する誘電体の面の外向きの法線は極板の向きなので
  $ sigma_upright(b) = -(epsilon_upright(r) - 1) epsilon_0 V / d $
  です。この面では、自由な電荷と分極電荷の和が $epsilon_0 V \/ d$ になり、右の部分と同じ電場をつくります。

  #colbreak()
  #strong[到達テスト 3　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　正の極板の電荷は
  $ Q = epsilon_upright(r) epsilon_0 V / d A / 2 + epsilon_0 V / d A / 2 = (epsilon_upright(r) + 1) / 2 (epsilon_0 A) / d V $
  なので、$C = (epsilon_upright(r) + 1) epsilon_0 A \/ (2 d)$ です。2つのコンデンサーを並列につないだときの静電容量と同じです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [一様電場中の誘電体球のポテンシャルを、境界条件から求め、導体球の極限を確かめること。同じ方法で、誘電体の中の球形のすき間の電場を求めること。], back: [第4節（電場の境界条件、一様電場中の誘電体球）。])[
  #strong[(1)]　自由な電荷がなく、球の中の誘電体は一様なので、分極電荷は表面にしかなく、中と外のポテンシャルはどちらもラプラス方程式を満たします。$bold(E)_0$ の向きを $z$ 軸とし、遠くで $-E_0 r cos theta$ に近づき、中心で有限になる形
  $ phi_"中" = -A r cos theta, quad phi_"外" = -E_0 r cos theta + B (cos theta) / r^2 $
  を考えます。この形で境界条件をすべて満たせれば、解の一意性から、それが答えです。$r = R$ でポテンシャルがつながることから $-A R = -E_0 R + B \/ R^2$、つまり $B \/ R^3 = E_0 - A$ です。$bold(D)$ の法線成分がつながることから
  $ epsilon_upright(r) epsilon_0 A = epsilon_0 (E_0 + (2 B) / R^3) = epsilon_0 (3 E_0 - 2 A) $
  です。これを解くと
  $ A = (3 E_0) / (epsilon_upright(r) + 2), quad B = (epsilon_upright(r) - 1) / (epsilon_upright(r) + 2) E_0 R^3 $
  です。球の中の電場は一様で、$3 bold(E)_0 \/ (epsilon_upright(r) + 2)$ です。

  #strong[(2)]　$epsilon_upright(r) -> infinity$ では $A -> 0$、$B -> E_0 R^3$ なので
  $ phi_"中" -> 0, quad phi_"外" -> -E_0 (r - R^3 / r^2) cos theta $
  です。球の中の電場は0、球の表面でポテンシャルは一定の0で、一様電場の中の導体球の結果と一致します。

  #colbreak()
  #strong[到達テスト 4　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　(1) と同じ形を使います。ポテンシャルがつながる条件は同じで $B \/ R^3 = E_0 - A$ です。$bold(D)$ の法線成分の条件は、中が真空、外が誘電体なので
  $ epsilon_0 A = epsilon_upright(r) epsilon_0 (E_0 + (2 B) / R^3) = epsilon_upright(r) epsilon_0 (3 E_0 - 2 A) $
  です。これを解くと
  $ A = (3 epsilon_upright(r)) / (2 epsilon_upright(r) + 1) E_0 $
  で、すき間の中の電場は、$bold(E)_0$ の向きに一様で大きさ $3 epsilon_upright(r) E_0 \/ (2 epsilon_upright(r) + 1)$ です。$epsilon_upright(r) > 1$ では $E_0$ より大きく、$epsilon_upright(r) -> infinity$ で $3 E_0 \/ 2$ に近づきます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [自由な電荷を運ぶ仕事から誘電体のエネルギーの式を導き、それを使って、液体が入った同軸の円筒の静電容量と、液体を引き上げる力を、電荷一定とポテンシャルの差一定の2通りで求めること。], back: [第5節（誘電体中の静電エネルギー、誘電体を引きこむ力を扱うステップ4・5、確認問題5.3）、第3節（確認問題3.3）、第4節（電場の接線成分の連続）。])[
  #strong[(1)]　ポテンシャル $phi$（遠くで0）の場に、自由な電荷 $delta rho_upright(f)$ を遠くから運びこむ仕事は
  $ delta W = integral phi delta rho_upright(f) dif V = integral phi op("div") (delta bold(D)) dif V $
  です。公式 $phi op("div") (delta bold(D)) = op("div") (phi delta bold(D)) - delta bold(D) dot nabla phi$ と $bold(E) = -nabla phi$ を使い、第1項をガウスの定理で遠くの面の積分にすると、その面積分は面を遠ざけると0に近づくので
  $ delta W = integral bold(E) dot delta bold(D) dif V $
  です。線形な誘電体では $bold(D) = epsilon bold(E)$（$epsilon$ は場によらない）なので
  $ bold(E) dot delta bold(D) = epsilon bold(E) dot delta bold(E) = delta (epsilon E^2 / 2) = delta (bold(D) dot bold(E) / 2) $
  です。場が0の状態から足し合わせると、エネルギーは $(1 \/ 2) integral bold(D) dot bold(E) dif V$ です。

  #strong[(2)]　液体の部分と真空の部分の境目（液面）は円筒の軸に垂直で、電場は軸から外向きなので、電場は液面にそっています。$bold(E)$ の接線成分はつながるので、どちらの部分でも、軸からの距離 $s$ の点の電場は
  $ E = V / (s ln (b \/ a)) $
  です（$integral_a^b E dif s = V$）。(1) の式で、体積を半径 $s$、厚さ $dif s$ の筒に分けて積分すると
  $ U = 1 / 2 (epsilon_upright(r) epsilon_0 x + epsilon_0 (ell - x)) integral_a^b (V / (s ln (b \/ a)))^2 2 pi s dif s = 1 / 2 (2 pi epsilon_0 (ell + (epsilon_upright(r) - 1) x)) / (ln (b \/ a)) V^2 $
  です。これが $C V^2 \/ 2$ に等しいので、$C = 2 pi epsilon_0 (ell + (epsilon_upright(r) - 1) x) \/ ln (b \/ a)$ です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　電荷 $Q$ を一定に保つと、$U = Q^2 \/ (2 C)$ から
  $ F = -((partial U) / (partial x))_Q = Q^2 / (2 C^2) (upright(d) C) / (upright(d) x) = V^2 / 2 (upright(d) C) / (upright(d) x) = (pi epsilon_0 (epsilon_upright(r) - 1) V^2) / (ln (b \/ a)) $
  で、上向き（液体を引きこむ向き）です。ポテンシャルの差 $V$ を一定に保つときは、液面が $dif x$ 上がるあいだに電池が $V^2 dif C$ の仕事をし、$U = C V^2 \/ 2$ はその半分だけ増えるので
  $ F = +((partial U) / (partial x))_V = V^2 / 2 (upright(d) C) / (upright(d) x) $
  で、同じ値です。力は、その瞬間の電荷と場の配置だけで決まるからです。液面が外の液面より $h$ 高いとき、上がった液体の重さ $rho_upright(m) g pi (b^2 - a^2) h$ とつり合うので
  $ h = (epsilon_0 (epsilon_upright(r) - 1) V^2) / (rho_upright(m) g (b^2 - a^2) ln (b \/ a)) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [電子の運動が磁気双極子になることと、磁化の定義を説明すること。一様でない磁化の磁化電流を求め、その磁場を、ソレノイドの重ね合わせで求めること。], back: [第6節（電子の運動と磁気モーメント、磁化、磁化電流、一様に磁化した長い円柱）。])[
  #strong[(1)]　半径 $r$ の円の上を速さ $v$ で回る電子は、同じ点を1秒に $v \/ (2 pi r)$ 回通るので、平均すると、電子の運動と逆向きに回る大きさ $e v \/ (2 pi r)$ の円電流と同じです。小さな円電流は磁気双極子としてふるまい、その磁気モーメントの大きさは、電流と面積の積で $e v r \/ 2$ です（電子のスピンも磁気モーメントをもちます）。磁化は、物質の中の点のまわりの小さな体積（原子の間隔よりずっと大きく、場が変わる長さよりずっと小さい）の中の、原子の磁気モーメントの和を体積で割ったもので、単位は A/m です。

  #strong[(2)]　$bold(M) = M_z (s) bold(e)_z$ の回転は $-(upright(d) M_z \/ upright(d) s) bold(e)_phi$ なので、円柱の中の磁化電流の密度は
  $ bold(J)_upright(b) = -k bold(e)_phi $
  で、一様です（$+z$ の側から見て時計回り）。側面（$hat(bold(n)) = bold(e)_s$）の面電流密度は
  $ bold(K)_upright(b) = bold(M) times hat(bold(n)) = k a bold(e)_z times bold(e)_s = k a bold(e)_phi $
  です。$z$ 軸を縁とする半平面を、長さあたりに通る電流は $integral_0^a (-k) dif s + k a = 0$ です。

  #colbreak()
  #strong[到達テスト 6　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　磁化電流は、軸を同じくする薄い円筒の電流の重ね合わせです。$bold(e)_phi$ の向きに、長さあたり $dif K$ の電流が流れる半径 $s'$ の薄い円筒は、長いソレノイドと同じく、中（$s < s'$）に $mu_0 dif K bold(e)_z$ の磁場をつくり、外には磁場をつくりません。したがって、円柱の中の点 $s$ の磁場は、$s$ より外側の電流だけで決まり
  $ B_z (s) = mu_0 (k a + integral_s^a (-k) dif s') = mu_0 k s $
  です。円柱の中では $bold(B) = mu_0 bold(M)$、外では $bold(B) = bold(0)$ です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [自由な電流と磁化電流を分けて $bold(H)$ の渦を導くこと。一様に分極した球の場を導き、置きかえで一様に磁化した球の場を求めること。磁性体を満たした同軸ケーブルの場と磁化電流を求めること。磁性体の分類を説明すること。], back: [第7節（磁場の強さ H、一様に磁化した球、磁化率と透磁率、磁性体の分類、ヒステリシス）、第6節（磁化電流）、第2節（#study-ref("read-4")[解説例「一様に分極した球の電場」]）。])[
  #strong[(1)]　時間とともに変わらない場では、電流は自由な電流と磁化電流 $op("rot") bold(M)$ の和なので、アンペールの法則は $op("rot") bold(B) = mu_0 (bold(J)_upright(f) + op("rot") bold(M))$ です。$mu_0$ で割り、$op("rot") bold(M)$ を左辺へ移すと
  $ op("rot") (bold(B) / mu_0 - bold(M)) = op("rot") bold(H) = bold(J)_upright(f) $
  です。ストークスの定理から、$bold(H)$ の循環は、囲む自由な電流に等しくなります。

  #strong[(2)]　分極した球を、中心が $bold(d) \/ 2$ で密度 $rho_0$ の一様な球と、中心が $-bold(d) \/ 2$ で密度 $-rho_0$ の一様な球を重ねたもの（$rho_0 bold(d) = bold(P)$）とみます。両方の球の中の点 $bold(r)$ の電場は、一様に帯電した球の中の電場の和で
  $ (rho_0 (bold(r) - bold(d) \/ 2)) / (3 epsilon_0) - (rho_0 (bold(r) + bold(d) \/ 2)) / (3 epsilon_0) = -bold(P) / (3 epsilon_0) $
  で、一様です。外では、2つの球は中心の点電荷 $plus.minus rho_0 (4 pi a^3 \/ 3)$ と同じ電場をつくるので、双極子モーメント $(4 pi a^3 \/ 3) bold(P)$ の双極子の電場です。

  磁化した球では、自由な電流がないので $op("rot") bold(H) = bold(0)$、$op("div") bold(B) = 0$ から $op("div") bold(H) = -op("div") bold(M)$ です。これは、自由な電荷のない静電場の $op("rot") bold(E) = bold(0)$、$op("div") bold(E) = -op("div") bold(P) \/ epsilon_0$ と同じ形なので、分極した球の答えで、$bold(E)$ を $bold(H)$ に、$bold(P) \/ epsilon_0$ を $bold(M)$ に置きかえられます。したがって、中では
  $ bold(H) = -bold(M) / 3, quad bold(B) = mu_0 (bold(H) + bold(M)) = 2 / 3 mu_0 bold(M) $
  です。外では、$bold(m) = (4 pi a^3 \/ 3) bold(M)$ として
  $ bold(H) = 1 / (4 pi) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) / r^3, quad bold(B) = mu_0 bold(H) $
  で、磁気モーメント $bold(m)$ の磁気双極子の磁場です。

  #colbreak()
  #strong[到達テスト 7　解答の続き]

  #strong[(3)]　右ねじを $+z$ 向きに進めるとき、ねじを回す向きの単位ベクトルを $bold(e)_phi$、軸から外向きの単位ベクトルを $bold(e)_s$ とします。対称性から $bold(H)$ は軸を囲む向きで、半径 $s$ の円の循環は囲む自由な電流 $I$ なので
  $ bold(H) = I / (2 pi s) bold(e)_phi, quad bold(B) = mu_0 (1 + chi_upright(m)) I / (2 pi s) bold(e)_phi, quad bold(M) = chi_upright(m) I / (2 pi s) bold(e)_phi $
  です。$s M_phi$ は一定なので $op("rot") bold(M) = bold(0)$ で、物質の中に磁化電流はありません。内側の面（物質から外向きの法線は $-bold(e)_s$）では $bold(K)_upright(b) = bold(M) times (-bold(e)_s) = chi_upright(m) I \/ (2 pi a) bold(e)_z$ で、合計は $+z$ 向きを正にとって $chi_upright(m) I$ です。

  外側の面（法線は $bold(e)_s$）では $bold(K)_upright(b) = -chi_upright(m) I \/ (2 pi b) bold(e)_z$ で、同じ向きを正にとると合計は $-chi_upright(m) I$ です。反磁性体では $chi_upright(m)<0$ なので、内側で $-z$、外側で $+z$ 向きに流れます。あいだの点から見ると、内側の電流は $(1 + chi_upright(m)) I$ に見え、$bold(B)$ の式と合います。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　常磁性の物質は、磁化率が小さな正の値（$10^(-5)$〜$10^(-3)$ ほど）で、原子のもつ磁気モーメントが磁場の向きに少しそろい、磁化は $bold(H)$ と同じ向きです。反磁性の物質は、磁化率が小さな負の値（$-10^(-5)$ ほど）で、磁化は $bold(H)$ と逆向きです。強磁性の物質は、磁化がとても大きく（比透磁率が数百から数万）、磁化は磁場の強さに比例しません。$H$ を増やしてから減らすと、磁化は同じ道をもどらず（ヒステリシス）、$H = 0$ にしても磁化が残ります。そのため、強磁性の物質では、磁化率は1つの定数では表せません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [分極電流を導き、物質中のガウスの法則とアンペール-マクスウェルの法則を書き直すこと。すき間のある鉄の輪の磁場と、鉄の表面での磁場の折れ曲がりを、境界条件（磁場）から求めること。], back: [第3節（ステップ1、定義「電束密度」）、第8節（分極電流、物質中のマクスウェル方程式、磁場の境界条件、すき間のある鉄の輪、鉄の表面で折れる流線）、第7節（#study-ref("read-11")[解説例「鉄心を入れたトロイダルコイル」]）。])[
  #strong[(1)]　密度 $rho_0$ の正の電荷の分布が、負の電荷の分布に対して $bold(d)$ だけずれていると、分極は $bold(P) = rho_0 bold(d)$ です。ずれが時間とともに変わると、正の電荷は速度 $partial bold(d) \/ partial t$ で動くので、電流の密度は $rho_0 partial bold(d) \/ partial t = partial bold(P) \/ partial t$ です。分極電荷 $rho_upright(b) = -op("div") bold(P)$ を時間で微分すると $partial rho_upright(b) \/ partial t = -op("div") (partial bold(P) \/ partial t)$ なので、連続の式 $partial rho_upright(b) \/ partial t + op("div") (partial bold(P) \/ partial t) = 0$ が成り立ち、分極電荷の保存と合います。

  #strong[(2)]　電荷は $rho_upright(f) - op("div") bold(P)$ なので、ガウスの法則は $epsilon_0 op("div") bold(E) = rho_upright(f) - op("div") bold(P)$ です。$op("div") bold(P)$ を左辺へ移すと $op("div") bold(D) = rho_upright(f)$ です。電流は $bold(J) = bold(J)_upright(f) + partial bold(P) \/ partial t + op("rot") bold(M)$ です。$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ に入れて $mu_0$ で割り、$op("rot") bold(M)$ を左辺へ移すと
  $ op("rot") (bold(B) / mu_0 - bold(M)) = bold(J)_upright(f) + partial / (partial t) (epsilon_0 bold(E) + bold(P)) $
  で、$op("rot") bold(H) = bold(J)_upright(f) + partial bold(D) \/ partial t$ です。

  #strong[(3)]　$op("div") bold(B) = 0$ から、輪のどの断面を通る磁束も同じで、断面積が同じなので、鉄の中の $B$ はどこでも同じです。すき間の面では磁場が面に垂直で、$bold(B)$ の法線成分がつながるので、すき間の $B$ も鉄の中と同じです。$bold(H)$ の循環が自由な電流 $N I$ に等しいことから
  $ B = (mu_0 N I) / (g + (2 pi R - g) \/ mu_upright(r)) $
  です。$2 pi R approx 0.314$~m なので、分母は $5.0 times 10^(-4) + 3.1 times 10^(-4) approx 8.1 times 10^(-4)$~m です。$mu_0 N I = 4 pi times 10^(-7) times 400 approx 5.03 times 10^(-4)$~T·m なので
  $ B approx (5.03 times 10^(-4)) / (8.1 times 10^(-4)) approx 0.62 "T" $
  です。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$bold(H)$ の接線成分と $bold(B)$ の法線成分がつながるので、$tan theta_"外" \/ tan theta_"中" = mu_0 \/ mu = 1 \/ 1000$ です。$tan theta_"外" = tan 45 degree \/ 1000 = 1.0 times 10^(-3)$ から、$theta_"外" approx 0.057 degree$ です。比透磁率の大きな鉄の表面から出る磁場は、鉄の中で表面とほぼ平行でないかぎり、表面にほぼ垂直です。電磁石の磁極の面から出る磁場も、面にほぼ垂直に出ていきます。
  ]
]
