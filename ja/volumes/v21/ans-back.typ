#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [球対称に放電する系で、電流と変位電流が打ち消し合うことを示し、アンペールの法則の矛盾が変位電流で解けることを説明すること。磁場のない場でのポインティングの定理を、各点と全体で確かめること。], back: [第1節（#study-ref("read-1")[解説例「球対称に流れ出す電流」]、確認問題1.3）、第2節（#study-ref("read-3")[解説例「球対称に流れ出す電流と変位電流」]、確認問題2.2）、第4節（ポインティングの定理）、第18巻第3節（電場のエネルギー密度）。])[
  #strong[(1)]　ガウスの法則と球対称から、あいだの電場は外向きに $E = Q \/ (4 pi epsilon_0 r^2)$ で、電流密度は外向きに $J = sigma E$ です。半径 $r$ の球面を通る電流は $4 pi r^2 sigma E = sigma Q \/ epsilon_0$ で、内側の球面の電荷はこの割合で減るので
  $ (upright(d) Q) / (upright(d) t) = -sigma / epsilon_0 Q, quad Q(t) = Q_0 ee^(-sigma t \/ epsilon_0) $
  です。

  #strong[(2)]　外向きの成分で比べると
  $ epsilon_0 (partial E) / (partial t) = 1 / (4 pi r^2) (upright(d) Q) / (upright(d) t) = -(sigma Q) / (4 pi epsilon_0 r^2) = -J $
  なので、和は0です。

  #strong[(3)]　電流の分布は中心を通るどの軸のまわりに回しても変わらないので、磁場は外向きの成分だけで、$op("div") bold(B) = 0$ から0です。ところが、変位電流のないアンペールの法則では $op("rot") bold(B) = mu_0 bold(J) != bold(0)$ となり、$bold(B) = bold(0)$ と合いません。アンペール-マクスウェルの法則では右辺が $mu_0 (bold(J) + epsilon_0 partial bold(E) \/ partial t) = bold(0)$ なので、$bold(B) = bold(0)$ で矛盾はありません。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$bold(B) = bold(0)$ なので $bold(S) = bold(0)$ で、$u = epsilon_0 E^2 \/ 2$ です。(2) を使うと
  $ (partial u) / (partial t) = epsilon_0 E (partial E) / (partial t) = -J E = -bold(J) dot bold(E) $
  で、各点で定理が成り立ちます。熱の合計は、各点で $u$ がはじめの値から0まで減る分を足したものなので、はじめの静電エネルギー
  $ integral_a^b epsilon_0 / 2 (Q_0 / (4 pi epsilon_0 r^2))^2 4 pi r^2 dif r = Q_0^2 / (8 pi epsilon_0) (1 / a - 1 / b) $
  に等しくなります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [交流で充電するコンデンサーの極板のあいだの磁場を、変位電流から求めること。その磁場の変化がファラデーの法則で電場をゆがめる大きさを見積もり、比が $mu_0 epsilon_0 omega^2 a^2 \/ 4$ になることを導くこと。], back: [第2節（極板のあいだの磁場、ソレノイドの中の変位電流）、第3節（マクスウェル方程式）、第20巻第3節（ファラデーの法則）。])[
  #strong[(1)]　第2節と同じく、磁場は軸を囲む向きです。半径 $s$ の円の循環は
  $ B_phi times 2 pi s = mu_0 epsilon_0 (upright(d)) / (upright(d) t) (E_0 pi s^2) = mu_0 I s^2 / a^2 $
  なので
  $ B_phi = (mu_0 I s) / (2 pi a^2) = (mu_0 I_0 s) / (2 pi a^2) cos omega t $
  です。

  #strong[(2)]　軸と平行な長さ $h$ の辺を2本とり、一方を軸上、もう一方を距離 $s$ のところに置いて長方形を作ります。軸上を $+z$ 向きに進み、外側を戻ると、面の正の向きは $+phi$ です。半径方向の辺では電場と道のりが垂直です。ファラデーの法則から
  $ h(E_z (0)-E_z (s))=-h integral_0^s (partial B_phi)/(partial t) dif s'. $
  ここでは端の効果を無視し、軸に沿うどの位置でも $E_z (0)-E_z (s)$ は同じとしました。両辺を $-h$ で割り、(1) の磁場を入れると
  $ E_z (s) - E_z (0) = integral_0^s (mu_0 s') / (2 pi a^2) (upright(d) I) / (upright(d) t) dif s' = (mu_0 s^2) / (4 pi a^2) (upright(d) I) / (upright(d) t) $
  です。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$upright(d) I \/ upright(d) t = -omega I_0 sin omega t$ なので、$E_z (a) - E_z (0)$ の振幅は $mu_0 omega I_0 \/ (4 pi)$ です。$E_0$ の振幅は $I_0 \/ (omega epsilon_0 pi a^2)$ なので、比は
  $ (mu_0 omega I_0) / (4 pi) times (omega epsilon_0 pi a^2) / I_0 = (mu_0 epsilon_0 omega^2 a^2) / 4 $
  です。問題で与えた光速から $mu_0 epsilon_0 = 1 \/ c^2 approx 1.11 times 10^(-17)$~s²/m² とわかります。$omega = 2 pi times 1.0 times 10^6$~rad/s、$a = 0.050$~m では
  $ (1.11 times 10^(-17) times (6.28 times 10^6 times 0.050)^2) / 4 approx 2.7 times 10^(-7) $
  です。比が1になるのは $omega a = 2 \/ sqrt(mu_0 epsilon_0) = 2c approx 6.00 times 10^8$~m/s のときで、$omega approx 1.2 times 10^(10)$~rad/s、振動数で約 $2 times 10^9$~Hz です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [与えられた場から、マクスウェル方程式を使って電荷密度と電流密度を求め、電荷の保存とポインティングの定理を確かめること。変位電流がないと電荷の保存と矛盾することと、$bold(J) dot bold(E)$ が負になるときの意味を説明すること。], back: [第1節（ステップ3、定理）、第3節（マクスウェル方程式、電荷の保存が出てくること）、第4節（ポインティングの定理、式を読むの符号）。])[
  #strong[(1)]　$bold(E)$ の $x$ 成分は $x$ と $t$ だけによるので $op("rot") bold(E) = bold(0)$ で、$bold(B) = bold(0)$ なのでファラデーの法則と $op("div") bold(B) = 0$ は満たされます。ガウスの法則から $rho = epsilon_0 op("div") bold(E) = epsilon_0 k t$、アンペール-マクスウェルの法則から $bold(0) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ なので
  $ bold(J) = -epsilon_0 (partial bold(E)) / (partial t) = (-epsilon_0 k x, 0, 0) $
  です。

  #strong[(2)]　$partial rho \/ partial t = epsilon_0 k$、$op("div") bold(J) = -epsilon_0 k$ で、和は0です。変位電流がないと、$op("rot") bold(B) = mu_0 bold(J)$ の発散から $op("div") bold(J) = 0$ ですが、電荷が増える（$partial rho \/ partial t != 0$）ので、連続の式と矛盾します。

  #strong[(3)]　$u = epsilon_0 k^2 x^2 t^2 \/ 2$、$bold(S) = bold(0)$、$bold(J) dot bold(E) = -epsilon_0 k^2 x^2 t$ です。$partial u \/ partial t = epsilon_0 k^2 x^2 t = -bold(J) dot bold(E)$ で、定理が成り立ちます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$t > 0$ では $bold(J) dot bold(E) < 0$ で、$partial u \/ partial t > 0$ なので、場のエネルギーは増えます。電流は、電荷を電場の力に逆らう向き（平面 $x = 0$ へ向かう向き）に運んでいて、電場は電荷に負の仕事をしています。エネルギーを供給しているのは、電荷を電場に逆らって動かしている何か（電池の中の化学的な力のような、電磁気以外の力）で、それがした仕事の分だけ、場のエネルギーが増えます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [抵抗のある導体のまわりで、ポインティングベクトルが導体へ向かう成分と、ケーブルにそって運ぶ成分をもつことを示し、どちらもエネルギーの保存と合うことを確かめること。], back: [第4節（抵抗のある導線、同軸ケーブルが運ぶエネルギー、表面に平行な電場の成分は内と外で同じ）。])[
  #strong[(1)]　内側の導体の中では、オームの法則の局所形から電場は $z$ の向きに $J \/ sigma$ で、長さあたりの抵抗が $R_ell = 1 \/ (sigma pi a^2)$ なので、大きさは $I \/ (sigma pi a^2) = I R_ell$ です。場は時間によらないので、表面に平行な電場の成分は表面の内と外で同じで、$E_z (a) = I R_ell$ です（与えられた式でも $ln (b \/ a) \/ ln (b \/ a) = 1$）。外側の導体は抵抗がないので中の電場が0で、同じ理由で $E_z (b) = 0$ です。

  #strong[(2)]　$bold(e)_s times bold(e)_phi = bold(e)_z$、$bold(e)_z times bold(e)_phi = -bold(e)_s$、磁場は $mu_0 I \/ (2 pi s)$ で $bold(e)_phi$ の向きなので
  $ S_s = -(E_z B) / mu_0 = -(I^2 R_ell) / (2 pi s) (ln (b \/ s)) / (ln (b \/ a)), quad S_z = (E_s B) / mu_0 = (lambda I) / (4 pi^2 epsilon_0 s^2) $
  です。$S_s < 0$ なので、内側の導体へ向かって流れています。

  #strong[(3)]　$s = a$ で $-S_s = I^2 R_ell \/ (2 pi a)$ なので、長さあたり $2 pi a$ の面積から流れ込む量は $I^2 R_ell$ です。内側の導体で熱に変わる仕事率と同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ケーブルにそって運ばれる仕事率は、第4節の#study-ref("read-8")[解説例「同軸ケーブルが運ぶエネルギー」]と同じ計算で
  $ P = integral_a^b S_z 2 pi s dif s = (lambda I) / (2 pi epsilon_0) ln b / a = V I $
  で、$V = (lambda \/ (2 pi epsilon_0)) ln (b \/ a)$ は2つの導体のポテンシャルの差です。内側の導体の中の電場は $z$ の向きに $I R_ell$ なので、そのポテンシャルは長さあたり $I R_ell$ ずつ下がり、外側の導体のポテンシャルは変わりません。

  $V$ も長さあたり $I R_ell$ ずつ減り、$lambda$ も比例して減るので、$P = V I$ は長さあたり $I^2 R_ell$ ずつ減ります。(3) で内側の導体に流れ込む分と同じです。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [電荷が受ける力を、それを囲む面の上の場の積分で求める方法を、具体的な面で使うこと。同じ符号の電荷では反発、逆の符号では引力になることを、面の上の場の向きから確かめること。], back: [第5節（ステップ3〜5、力の密度を発散の形に書く）、第17巻第1節（クーロンの法則）。])[
  #strong[(1)]　2つの電荷の電場の $z$ 成分は打ち消し合い、平面の上の電場は、原点から外向き（$bold(e)_s$ の向き）で、大きさは
  $ E = 2 times q / (4 pi epsilon_0) times s / (s^2 + d^2)^(3 \/ 2) = (q s) / (2 pi epsilon_0 (s^2 + d^2)^(3 \/ 2)) $
  です。

  #strong[(2)]　$z > 0$ の領域の表面のうち、平面 $z = 0$ の外向きの法線は $-bold(e)_z$ です。平面の上では $E_z = 0$ なので、$bold(T)_z dot (-bold(e)_z) = epsilon_0 E^2 \/ 2$ です。力の $z$ 成分は
  $ integral_0^infinity epsilon_0 / 2 (q / (2 pi epsilon_0))^2 s^2 / (s^2 + d^2)^3 2 pi s dif s = q^2 / (4 pi epsilon_0) integral_0^infinity s^3 / (s^2 + d^2)^3 dif s $
  です。$w = s^2$ とおくと、積分は $(1 \/ 2) integral_0^infinity w \/ (w + d^2)^3 dif w = (1 \/ 2) times 1 \/ (2 d^2) = 1 \/ (4 d^2)$ なので、力は上向きに
  $ q^2 / (4 pi epsilon_0 (2 d)^2) $
  で、距離 $2 d$ のクーロン力（反発）に等しくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　下の電荷を $-q$ にすると、平面の上の電場は $z$ の向きの成分だけで
  $ E_z = -(q d) / (2 pi epsilon_0 (s^2 + d^2)^(3 \/ 2)) $
  です。$bold(T)_z dot (-bold(e)_z) = -epsilon_0 (E_z^2 - E_z^2 \/ 2) = -epsilon_0 E_z^2 \/ 2$ なので、力の $z$ 成分は
  $ -q^2 / (4 pi epsilon_0) d^2 integral_0^infinity s / (s^2 + d^2)^3 dif s = -q^2 / (4 pi epsilon_0) d^2 times 1 / (4 d^4) = -q^2 / (4 pi epsilon_0 (2 d)^2) $
  で、下向き（引力）です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [場の運動量を、磁場が傾いている場合に求め、放電の力積と一致すること、途中でも和が保存することを確かめること。], back: [第5節（定理、定義、#study-ref("read-10")[解説例「磁場の中で放電するコンデンサー」]）。])[
  #strong[(1)]　$bold(E) = (Q \/ (epsilon_0 A)) bold(e)_z$、$bold(B) = B (cos theta bold(e)_x + sin theta bold(e)_z)$ なので、$bold(e)_z times bold(e)_x = bold(e)_y$、$bold(e)_z times bold(e)_z = bold(0)$ から
  $ epsilon_0 bold(E) times bold(B) times A d = Q B d cos theta thin bold(e)_y $
  です。

  #strong[(2)]　電流 $I$ は導線を下から上へ流れるので、力は $I d thin bold(e)_z times bold(B) = I d B cos theta thin bold(e)_y$ です。$integral I dif t = Q$ から、力積は $Q B d cos theta thin bold(e)_y$ で、(1) と同じです。

  #strong[(3)]　電荷が $Q \/ 2$ のとき、場の運動量は $(Q \/ 2) B d cos theta thin bold(e)_y$、それまでの力積は $integral I dif t = Q \/ 2$ から $(Q \/ 2) B d cos theta thin bold(e)_y$ で、和ははじめの場の運動量 $Q B d cos theta thin bold(e)_y$ のままです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　極板に垂直な磁場成分 $B sin theta$ は電場と平行なので、電場との外積は0です。この成分は導線とも平行なので、導線に力を及ぼしません。したがって、場の運動量も力積も、磁場のうち極板に平行な成分 $B cos theta$ だけで決まります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [与えられたポテンシャルから場を求め直し、どのゲージの条件を満たすかを調べること。ゲージ変換でローレンツゲージや $phi = 0$ の表し方に移り、場が変わらないことを確かめること。], back: [第6節（時間変化する場のポテンシャル）、第7節（ゲージ変換、クーロンゲージ、ローレンツゲージ）、第3節（#study-ref("read-6")[解説例「一定の割合で充電されるコンデンサーの中の場」]）。])[
  #strong[(1)]　$-nabla phi = (0, 0, alpha t)$ で、$bold(A)$ は時間によらないので、$bold(E) = (0, 0, alpha t)$ です。$bold(A)$ は $z$ 成分 $A_z$ だけで、それは $x$、$y$ だけによるので
  $ op("rot") bold(A) = ((partial A_z) / (partial y), -(partial A_z) / (partial x), 0) = (mu_0 epsilon_0 alpha) / 2 (-y, x, 0) $
  で、磁場も一致します。

  #strong[(2)]　$A_z$ は $z$ によらないので $op("div") bold(A) = 0$ で、クーロンゲージの条件を満たします。いっぽう
  $ op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t) = -mu_0 epsilon_0 alpha z $
  は0でないので、ローレンツゲージの条件は満たしません。

  #strong[(3)]　条件 $nabla^2 chi - mu_0 epsilon_0 partial^2 chi \/ partial t^2 = -(op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t)$ は、$chi(z)$ では $upright(d)^2 chi \/ upright(d) z^2 = mu_0 epsilon_0 alpha z$ なので、$chi = mu_0 epsilon_0 alpha z^3 \/ 6$ とします。$chi$ は時間によらないので $phi$ はそのままで
  $ bold(A)' = bold(A) + nabla chi = (0, 0, -(mu_0 epsilon_0 alpha) / 4 (x^2 + y^2) + (mu_0 epsilon_0 alpha) / 2 z^2) $
  です。$op("div") bold(A)' + mu_0 epsilon_0 partial phi \/ partial t = mu_0 epsilon_0 alpha z - mu_0 epsilon_0 alpha z = 0$ です。電荷も電流もないので、方程式の右辺は0です。$phi$ は $t$ と $z$ の1次式の積なので $nabla^2 phi = 0$、$partial^2 phi \/ partial t^2 = 0$ です。

  $A'_z$ は時間によらず、$nabla^2 A'_z = -mu_0 epsilon_0 alpha + mu_0 epsilon_0 alpha = 0$ です。どちらの式も満たされます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$partial chi \/ partial t = phi = -alpha t z$ となる $chi = -alpha t^2 z \/ 2$ でゲージ変換すると
  $ phi'' = phi - (partial chi) / (partial t) = 0, quad bold(A)'' = bold(A) + nabla chi = (0, 0, -(mu_0 epsilon_0 alpha) / 4 (x^2 + y^2) - (alpha t^2) / 2) $
  です。$bold(E) = -partial bold(A)'' \/ partial t = (0, 0, alpha t)$ で、磁場も変わりません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [アンペール-マクスウェルの法則から、ゆっくり動く点電荷のまわりの磁場を導くこと。その磁場を使って、2つの動く電荷のあいだの磁場の力が作用反作用の法則を満たさない例を示すこと。], back: [第2節（アンペール-マクスウェルの法則、積分の形、極板のあいだの磁場の向き）、第1節（面のとり方）、第5節（作用反作用が成り立たない例）、第7巻第10節（立体角）。])[
  #strong[(1)]　円板の縁は、電荷から見て、半頂角 $beta$（$cos beta = h \/ sqrt(h^2 + s^2)$）の円すいの上にあり、その立体角は $2 pi (1 - cos beta)$ です。電荷から出る流束 $q \/ epsilon_0$ のうち、立体角の割合 $(1 - cos beta) \/ 2$ が円板を通るので
  $ Phi_E = q / (2 epsilon_0) (1 - h / sqrt(h^2 + s^2)) $
  です（法線は $bold(e)_z$）。

  #strong[(2)]　電荷から平面までの距離 $h$ は $upright(d) h \/ upright(d) t = -v$ で減っていくので
  $ (upright(d) Phi_E) / (upright(d) t) = -q / (2 epsilon_0) (upright(d)) / (upright(d) h) (h / sqrt(h^2 + s^2)) (-v) = (q v) / (2 epsilon_0) s^2 / (h^2 + s^2)^(3 \/ 2) $
  です。軸のまわりの回転と、軸を含む平面での鏡映の対称性から、磁場は縁にそった向きで、大きさは一定です。

  $B times 2 pi s = mu_0 epsilon_0 upright(d) Phi_E \/ upright(d) t$ から
  $ B = (mu_0 q v s) / (4 pi (h^2 + s^2)^(3 \/ 2)) $
  で、$q > 0$ なら、$z$ 軸の正の側から見て反時計回りです。電荷から点へのベクトルを $bold(r)$ とすると、$abs(bold(v) times hat(bold(r))) = v s \/ r$ なので、これは $(mu_0 \/ 4 pi) q bold(v) times hat(bold(r)) \/ r^2$ と書けます。

  #strong[(3)]　2つの面を合わせた閉じた面の中の電荷は、この瞬間には面を横切っていないので、変わりません。ガウスの法則から、2つの面を通る電場の流束の差は、中の電荷の $1 \/ epsilon_0$ 倍で一定です（電荷を囲まなければ0）。時間で微分すると、2つの面の変位電流は等しく、どちらの面も電流は通らないので、アンペール-マクスウェルの法則の右辺は同じです。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$q'$ は $q$ の運動の向きの直線（$z$ 軸）の上にあるので、$bold(v) times hat(bold(r)) = bold(0)$ で、$q$ の磁場は0です。$q'$ は磁場の力を受けません。いっぽう、$q'$ が原点につくる磁場は、$q'$ から原点への向き $-bold(e)_z$ を使って
  $ mu_0 / (4 pi) (q' u bold(e)_x times (-bold(e)_z)) / ell^2 = (mu_0 q' u) / (4 pi ell^2) bold(e)_y $
  です。$q$ が受ける力は
  $ q v bold(e)_z times (mu_0 q' u) / (4 pi ell^2) bold(e)_y = -(mu_0 q q' v u) / (4 pi ell^2) bold(e)_x $
  で、0ではありません。2つの電荷が受ける磁場の力は、大きさが等しく向きが逆、になっていません。
  ]
]
