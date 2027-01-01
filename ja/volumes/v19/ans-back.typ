#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [定常電流では、どの断面にも同じ電流が流れることを、$op("div") bold(J) = 0$ から説明すること。オームの法則の局所形から電場を求め、積分して抵抗と発熱を計算すること。], back: [第1節（ステップ3〜7、確認問題1.2・1.3）])[
  #strong[(1)]　定常電流では $op("div") bold(J) = 0$ で、閉じた面から出ていく電流は0です。2つの断面と、そのあいだの棒の側面でできた閉じた面を考えると、側面からは電流が出入りしないので、一方の断面から入る電流と、もう一方の断面から出る電流は等しくなります。

  #strong[(2)]　まず $a != b$ とします。端から $z$ の断面の半径は $r(z) = a + k z$（$k = (b - a) \/ L$）です。電流密度は $J = I \/ (pi r^2)$ で、オームの法則の局所形から電場は
  $ E(z) = J / sigma = I / (sigma pi r(z)^2) $
  です。両端のポテンシャルの差は、電場を棒にそって積分して
  $ V = I / (sigma pi) integral_0^L (dif z) / (a + k z)^2 = I / (sigma pi) [-1 / (k (a + k z))]_0^L = I / (sigma pi) times 1 / k (1 / a - 1 / b) = (I L) / (sigma pi a b) $
  です。最後の等号では
  $ 1 / k = L / (b - a), quad 1 / a - 1 / b = (b - a) / (a b) $
  を使いました。$R = V \/ I = L \/ (sigma pi a b)$ です。$a=b$ なら $k=0$ なので、$k$ で割れません。半径は一定で、直接積分すると $R=L\/(sigma pi a^2)$。上の結果に $b=a$ と入れた値と一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(J) dot bold(E) = J^2 \/ sigma$ で、厚さ $dif z$ の薄い円板の体積は $pi r^2 dif z$ なので
  $ integral bold(J) dot bold(E) dif V = integral_0^L 1 / sigma (I / (pi r^2))^2 pi r^2 dif z = I^2 / (sigma pi) integral_0^L (dif z) / r^2 = I^2 R $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [サイクロトロン運動の周期が速さによらないことから、電場の切りかえの振動数を決めること。磁場が仕事をしないことを説明し、半径から運動エネルギーを、粒子の流れから仕事率を求めること。], back: [第2節（ステップ2・4、式を読む、確認問題2.1・2.2）、第1節（電流）])[
  #strong[(1)]　半径は $r = m v \/ (e B)$ なので、半円の長さ $pi r$ を速さ $v$ で進む時間は $pi r \/ v = pi m \/ (e B)$ で、$v$ によりません。電場は半円ごとに向きを切りかえるので、振動数は
  $ f = (e B) / (2 pi m) = (1.6 times 10^(-19) times 1.5) / (2 pi times 1.67 times 10^(-27)) approx 2.3 times 10^7 "Hz" $
  です。

  #strong[(2)]　半径 $R = 0.50$~m では $v = e B R \/ m$ なので、運動エネルギーは
  $ 1 / 2 m v^2 = (e B R)^2 / (2 m) = (1.6 times 10^(-19) times 1.5 times 0.50)^2 / (2 times 1.67 times 10^(-27)) approx 4.3 times 10^(-12) "J" $
  で、$1 "MeV" = 1.6 times 10^(-13)$~J なので、約 27 MeV です。

  #strong[(3)]　磁場からの力 $e bold(v) times bold(B)$ は速度に垂直で、仕事率 $(e bold(v) times bold(B)) dot bold(v)$ が0なので、運動エネルギーは変わりません。増えるのは、すき間で電場が仕事をするときだけです。1周ですき間を2回通るので、1周あたり 0.10 MeV 増えます。$27 \/ 0.10 approx 270$ 周です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　1秒あたりの陽子の数は $10 times 10^(-6) \/ (1.6 times 10^(-19)) = 6.25 times 10^13$ 個です。仕事率は、その数と1個の運動エネルギーの積で、$6.25 times 10^13 times 4.3 times 10^(-12) approx 2.7 times 10^2$~W です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [場所によって違う磁場の中で、閉じた導線にはたらく力が0にならないことを、辺ごとの力から確かめること。小さな導線では、その力が磁気モーメントと磁場の変わり方で書けることを確かめ、向きをエネルギーで説明すること。], back: [第3節（ステップ1〜3）、第4節（ステップ4、#study-ref("read-8")[解説例「平行な2本の導線が及ぼし合う力」]）、第10節（ステップ3・4、深追い注意）])[
  #strong[(1)]　直線電流がつくる磁場は、$x > 0$ の $x y$ 平面の上では $bold(e)_y times bold(e)_x = -bold(e)_z$ の向きで、大きさ $B(x) = mu_0 I_1 \/ (2 pi x)$ です。
  - $x = d$ の辺（$+y$ の向き）：$I_2 a bold(e)_y times (-B(d) bold(e)_z) = -I_2 a B(d) bold(e)_x$。直線電流へ向かう向きで、大きさ $mu_0 I_1 I_2 a \/ (2 pi d)$
  - $x = d + a$ の辺（$-y$ の向き）：$+I_2 a B(d + a) bold(e)_x$。直線電流から遠ざかる向きで、大きさ $mu_0 I_1 I_2 a \/ (2 pi (d + a))$
  - $x$ 軸に平行な2辺：同じ $x$ の点で同じ磁場を受け、電流の向きが逆なので、大きさ $(mu_0 I_1 I_2 \/ (2 pi)) ln ((d + a) \/ d)$ の逆向きの力が打ち消し合います。

  合わせると、直線電流へ向かう向きに
  $ F = (mu_0 I_1 I_2 a) / (2 pi) (1 / d - 1 / (d + a)) = (mu_0 I_1 I_2 a^2) / (2 pi d (d + a)) $
  です。

  #strong[(2)]　$a$ が $d$ よりずっと小さいと、$d (d + a) approx d^2$ なので、$F approx mu_0 I_1 I_2 a^2 \/ (2 pi d^2)$ です。一方、$abs(upright(d) B \/ upright(d) x) = mu_0 I_1 \/ (2 pi x^2)$ なので、$m abs(upright(d) B \/ upright(d) x) = I_2 a^2 mu_0 I_1 \/ (2 pi d^2)$ で、同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　正方形の電流は、左の辺（$x = d$）で上へ、右の辺で下へ流れるので、$z$ 軸の正の側から見て時計回りで、磁気モーメントは $-bold(e)_z$ の向きです。正方形の位置の磁場も $-bold(e)_z$ の向きなので、$bold(m)$ と $bold(B)$ は同じ向きです。エネルギー $-bold(m) dot bold(B) = -m B(x)$ は、磁場の強いところ（直線電流に近いところ）ほど低いので、正方形は直線電流へ引き寄せられます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [導線を、半直線と円弧に分けて、ビオ-サバールの法則の結果を組み合わせること。各部分の磁場の向きを、外積で確かめること。], back: [第4節（ステップ2〜4、確認問題4.2）、第5節（ステップ3、確認問題5.2）])[
  #strong[(1)]　$y = R$ の半直線では、原点から引いた垂線の足は点 $(0, R, 0)$ で、ちょうど半直線の端です。第4節の結果（端の横の点）から、大きさは $mu_0 I \/ (4 pi R)$ です。向きは
  $ dif bold(l)' times (bold(r) - bold(r)') = (dif x', 0, 0) times (-x', -R, 0) = (0, 0, -R dif x') $
  から $-z$ です。$y = -R$ の半直線（$-x$ の向き）も、$(-upright(d) x', 0, 0) times (-x', R, 0) = (0, 0, -R dif x')$ なので、同じ大きさ $mu_0 I \/ (4 pi R)$ で $-z$ の向きです。

  #strong[(2)]　半円は、$z$ 軸の正の側から見て、$(0, R)$ から $(R, 0)$ を通って $(0, -R)$ へ、時計回りにたどります。どの部分も原点から距離 $R$ にあり、電流の向きは半径に垂直なので、中心角 $dif phi$ の部分の磁場の大きさは $mu_0 I dif phi \/ (4 pi R)$ で、向きはどこでも $-z$ です。半円全体（中心角 $pi$）で $mu_0 I \/ (4 R)$ です。合わせて
  $ B = (mu_0 I) / (4 R) + 2 times (mu_0 I) / (4 pi R) = (mu_0 I) / (4 R) (1 + 2 / pi) $
  で、向きは $-z$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　円電流の中心の磁場は $mu_0 I \/ (2 R)$ なので、比は $(1 + 2 \/ pi) \/ 2 approx 0.82$ 倍です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [同じソレノイドの磁場を、ビオ-サバールの法則の積分と、対称性とアンペールの法則の2つの方法で求め、一致することを確かめること。どこで一方の結果が他方に必要になるかを見ること。中と外の差を、面電流の磁場で説明すること。], back: [第5節（ステップ4〜6）、第8節（ステップ1・2・4〜6、式を読む、手が止まりやすいところ）、第4節（ステップ3の積分）])[
  #strong[(1)]　$z'$ と $z' + dif z'$ のあいだの巻き線は、電流 $n I dif z'$ の円電流です。軸の上の点 $z$ につくる磁場は、円電流の式から
  $ dif B_z = (mu_0 n I R^2 dif z') / (2 (R^2 + (z' - z)^2)^(3\/2)) $
  です。$u = z' - z$ として、$u \/ (R^2 sqrt(R^2 + u^2))$ の微分が $1 \/ (R^2 + u^2)^(3\/2)$ なので
  $ B_z = (mu_0 n I R^2) / 2 integral_(-infinity)^infinity (dif u) / (R^2 + u^2)^(3\/2) = (mu_0 n I R^2) / 2 times 2 / R^2 = mu_0 n I $
  です。

  #strong[(2)]　巻き線の分布は、軸にそってずらしても、軸のまわりに回しても変わらないので、磁場の成分は軸からの距離 $s$ だけで決まります。調べる点を通り軸に垂直な平面について、巻き線の分布は鏡に映しても変わらない（円にそう電流の向きは、その面に平行）ので、磁場は面に垂直、つまり $bold(B) = B_z (s) bold(e)_z$ です。

  軸を含む平面の上に、軸に平行な長さ $ell$ の辺を、軸から $s_1 < s_2$ の位置にもつ長方形をとり、内の辺を上へ、外の辺を下へたどると、循環は $ell (B_z (s_1) - B_z (s_2))$ です。

  2つの辺が両方とも中か、両方とも外なら、長方形を通る電流は0なので、中の磁場も外の磁場も一様です。

  内の辺が中、外の辺が外なら、$n ell$ 本の巻き線が通るので、$B_"中" - B_"外" = mu_0 n I$ です。(1) から、軸の上（中）の値は $mu_0 n I$ なので、中は $mu_0 n I$、外は0です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　トロイダルコイルの芯の中の磁場は $mu_0 N I \/ (2 pi s)$ です。芯が細いので、芯の中では $s approx overline(r)$ で、$B approx mu_0 N I \/ (2 pi overline(r))$ です。長さあたりの巻き数は $n = N \/ (2 pi overline(r))$ なので、$B approx mu_0 n I$ で、(2) の中の磁場と同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　無限に広い面電流の磁場は、面の両側で大きさ $mu_0 K \/ 2$、向きが逆なので、面を横切ると $mu_0 K$ だけ変わります。ソレノイドの壁も、すぐ近くから見れば無限に広い面電流です。壁のほかの部分の電流がつくる磁場は、壁のすぐ内と外で同じなので、中と外の差は $mu_0 K = mu_0 n I$ です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [閉じた面の磁場の流束が0であることから、軸の近くの磁場の横向きの成分を求めること。円運動する電荷が受ける力を外積で計算し、磁気モーメントのエネルギーと結びつけること。], back: [第6節（ステップ3、#study-ref("read-11")[解説例「円電流の軸の近くの磁場」]、確認問題6.3）、第2節（ステップ4、確認問題2.3）、第10節（ステップ3〜5）])[
  #strong[(1)]　第6節の#study-ref("read-11")[解説例「円電流の軸の近くの磁場」]と同じく、軸を軸とする半径 $s$、高さ $Delta z$ の小さな円筒の流束が0であることから、$s$ について1次の近似で $B_s approx -(s \/ 2) upright(d) B_z \/ upright(d) z = -B_0 s z \/ L^2$ です。

  #strong[(2)]　磁場はおよそ $B_0 bold(e)_z$ なので、正の電荷は、$z$ 軸の正の側から見ると時計回りに回ります（第2節）。速度は $-v_perp bold(e)_phi$ です。$B_s$ から受ける力は
  $ q (-v_perp bold(e)_phi) times (B_s bold(e)_s) = -q v_perp B_s (bold(e)_phi times bold(e)_s) = q v_perp B_s bold(e)_z $
  です（$bold(e)_phi times bold(e)_s = -bold(e)_z$）。$s = M v_perp \/ (q B_0)$ を入れると
  $ F_z = q v_perp times (-(B_0 z) / L^2 times (M v_perp) / (q B_0)) = -(M v_perp^2 z) / L^2 $
  です。$z > 0$ では負、$z < 0$ では正で、どちらでも $z = 0$ の側へ押し戻されます。（$B_z$ から受ける力は軸を向き、円運動の向心力になります。）

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　粒子は1周 $2 pi s \/ v_perp$ ごとに円の上の1点を通るので、電流は $q v_perp \/ (2 pi s)$ で、磁気モーメントの大きさは
  $ m = (q v_perp) / (2 pi s) times pi s^2 = (q v_perp s) / 2 = (M v_perp^2) / (2 B_0) $
  です。粒子は時計回りに回るので、磁気モーメントの向きは $-bold(e)_z$ で、磁場と逆向きです。エネルギーは $-bold(m) dot bold(B) = m B_z (z) = m B_0 (1 + z^2 \/ L^2)$ で、磁場の弱い $z = 0$ でいちばん低くなります。

  力は $F_z = -upright(d) (m B_z) \/ upright(d) z = -2 m B_0 z \/ L^2 = -M v_perp^2 z \/ L^2$ で、(2) と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ベクトルポテンシャルの各成分が満たすポアソン方程式を、対称性を使って解き、境界でつなぐこと。回転で磁場に戻り、アンペールの法則の結果と一致することを確かめること。磁束を $bold(A)$ の循環で求めること。], back: [第9節（ステップ3・4、定理、確認問題9.1）、第8節（ステップ3）、第7節（ステップ5）])[
  #strong[(1)]　電流密度は $J = I \/ (pi a^2)$ です。方程式に $s$ をかけた $upright(d) (s thin upright(d) A_z \/ upright(d) s) \/ upright(d) s = -mu_0 J s$ を積分して
  $ s (dif A_z) / (dif s) = -(mu_0 J s^2) / 2 + C_1, quad (dif A_z) / (dif s) = -(mu_0 J s) / 2 + C_1 / s $
  です。$C_1 \/ s$ を積分すると $C_1 ln s$ で、軸の上（$s -> 0$）で限りなく大きくなるので、$C_1 = 0$ です。もう1回積分して
  $ A_z = -(mu_0 J s^2) / 4 + C_2 $
  です。

  #strong[(2)]　外の解の $upright(d) A_z \/ upright(d) s$ は、$s = a$ で $-mu_0 I \/ (2 pi a)$ です。中の値 $-mu_0 J a \/ 2 = -mu_0 I \/ (2 pi a)$ と、はじめから一致しています。値は、外の解が $s = a$ で0なので、$-mu_0 J a^2 \/ 4 + C_2 = 0$ から $C_2 = mu_0 J a^2 \/ 4 = mu_0 I \/ (4 pi)$ です。中の解は $A_z = (mu_0 I \/ (4 pi))(1 - s^2 \/ a^2)$ です。

  #colbreak()
  #strong[到達テスト 7　解答の続き]

  #strong[(3)]　$bold(A) = A_z (s) bold(e)_z$ の回転は、回転の公式で
  $ op("rot") bold(A) = nabla A_z times bold(e)_z = (dif A_z) / (dif s) bold(e)_s times bold(e)_z = -(dif A_z) / (dif s) bold(e)_phi $
  です。中では $-upright(d) A_z \/ upright(d) s = mu_0 I s \/ (2 pi a^2)$、外では $mu_0 I \/ (2 pi s)$ で、第8節の太い導線の磁場と一致します。

  導線を除いた領域は単連結ではないので、導線を囲む道は、その領域の中では縮められません。ストークスの定理で循環を回転の面積分に直すには、道を縁とする面が要り、その面は必ず導線を通ります。

  導線の中では $op("rot") bold(B) = mu_0 bold(J) != bold(0)$ で、面を通る電流 $I$ のぶんだけ、循環が $mu_0 I$ になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　長方形の法線を $bold(e)_phi$ の向きにとると、縁をたどる向きは右手の関係で決まり、軸から $a$ の辺では $+z$ の向き、$2 a$ の辺では $-z$ の向きです。$bold(A)$ は $z$ の向きなので、軸に垂直な2辺では $bold(A) dot dif bold(r) = 0$ で、磁束は $ell (A_z (a) - A_z (2 a)) = (mu_0 I ell \/ (2 pi)) ln 2$ です。$bold(B)$ の面積分 $integral_a^(2 a) mu_0 I ell \/ (2 pi s) dif s$ も同じ値です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [回る電荷を球殻に分けて磁気モーメントを足し合わせ、角運動量との比を確かめること。一様な磁場の中の磁気双極子のトルクから振動の周期を求め、つり合いの安定と不安定をエネルギーで判断すること。], back: [第10節（ステップ3・5、確認問題10.1）、第7巻第1節（固定軸のまわりの回転の運動方程式）、第2巻第8節（小角近似）、第3巻第5節（単振動）])[
  #strong[(1)]　半径 $r$ から $r + dif r$ の球殻の電荷は、体積の割合から
  $ dif Q = Q times (4 pi r^2 dif r) / ((4 \/ 3) pi R^3) = (3 Q r^2 dif r) / R^3 $
  です。その磁気モーメントは $omega r^2 dif Q \/ 3 = Q omega r^4 dif r \/ R^3$ で、どの球殻でも $+z$ の向きなので、足し合わせて
  $ m = (Q omega) / R^3 integral_0^R r^4 dif r = (Q omega R^2) / 5 $
  です。角運動量は $L = (2 \/ 5) M R^2 omega$ なので、$(Q \/ 2 M) L = Q omega R^2 \/ 5 = m$ で、向きも同じです。

  #strong[(2)]　針が磁場から角 $alpha$ だけ傾くと、$alpha$ を小さくする向きに、大きさ $m B sin alpha$ のトルクがはたらきます。慣性モーメントを $I_0$ とすると、回転の運動方程式は $I_0 upright(d)^2 alpha \/ upright(d) t^2 = -m B sin alpha$ で、$alpha$ が小さいときは $sin alpha approx alpha$ なので、角振動数 $sqrt(m B \/ I_0)$ の単振動です。
  $ sqrt((m B) / I_0) = sqrt((0.20 times 3.0 times 10^(-5)) / (2.0 times 10^(-7))) = sqrt(30) approx 5.5 "rad/s" $
  なので、周期は $2 pi \/ 5.5 approx 1.1$~s です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　磁場と逆向き（$alpha = 180 degree$）では、トルクは0ですが、エネルギー $-m B cos alpha = m B$ はいちばん高い値です。少しでもずれると、エネルギーが下がる向き、つまりずれが大きくなる向きにトルクがはたらくので、針は回りだし、磁場の向きのまわりで振れるようになります（不安定なつり合い）。
  ]
]
