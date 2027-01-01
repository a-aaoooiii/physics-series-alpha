#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [運動量の変化と力積を、向きの符号に注意して計算すること。時刻とともに変わる力の力積を積分で求めること。運動量保存則を導くこと。], back: [第1節（ステップ1〜3、運動量と力積の定義、定理「運動量の変化と力積」、#study-ref("read-1")[解説例「バットでボールを打ち返す」]、2つの物体の運動量保存則、#study-ref("read-2")[解説例「氷の上で押し合う2人」]、確認問題1.1〜1.4）])[
  #strong[(1)]　はね返る向きを正とすると、当たる前の速度は $-30$~m/s、あとは $+20$~m/s です。運動量の変化は
  $ Delta p = 0.15 times 20 - 0.15 times (-30) = 3.0 + 4.5 = 7.5 "kg" dot "m/s" $
  です。壁から受けた力積も、はね返る向きに 7.5 N·s です。平均の力の大きさは
  $ 7.5 / 0.010 = 7.5 times 10^2 "N" $
  です。

  #strong[(2)]　力積は
  $ integral_0^tau F_0 sin (pi t) / tau dif t = F_0 tau / pi [-cos (pi t) / tau]_0^tau = (2 F_0 tau) / pi $
  です。これが 7.5 N·s なので
  $ F_0 = (pi times 7.5) / (2 times 0.010) approx 1.2 times 10^3 "N" $
  です。平均の力の $pi \/ 2$ 倍です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　物体 1 が 2 から受ける力を $bold(F)_(12)$、物体 2 が 1 から受ける力を $bold(F)_(21)$ とすると、運動方程式は $dif bold(p)_1 \/ upright(d) t = bold(F)_(12)$、$dif bold(p)_2 \/ upright(d) t = bold(F)_(21)$ です。足すと
  $ upright(d) / (upright(d) t) (bold(p)_1 + bold(p)_2) = bold(F)_(12) + bold(F)_(21) $
  で、作用反作用の法則 $bold(F)_(12) = -bold(F)_(21)$ から右辺は $bold(0)$ です。運動量の和は時刻によりません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [運動量保存則と反発係数の式から、衝突のあとの速度を求めること。失われる運動エネルギーを求め、相対運動の運動エネルギーから反発係数の範囲を説明すること。平面の上の衝突を、運動量の保存と運動エネルギーの保存で調べること。], back: [第2節（ステップ1〜4、反発係数の定義、弾性衝突と非弾性衝突の定義、#study-ref("read-4")[解説例「弾丸の速さをはかる振り子」]、図2.2、確認問題2.1〜2.4）、第10節（ステップ5、#study-ref("read-31")[解説例「衝突で失われる運動エネルギー」]）])[
  #strong[(1)]　衝突のあとの速度を $v_upright(A)$、$v_upright(B)$ とします。運動量保存則と反発係数の式は
  $ 1.0 times 4.0 = 1.0 v_upright(A) + 3.0 v_upright(B), quad v_upright(B) - v_upright(A) = 0.50 times (4.0 - 0) $
  です。2つ目の式から $v_upright(B) = v_upright(A) + 2.0$ です。これを1つ目の式に入れると
  $ 4.0 = v_upright(A) + 3.0 (v_upright(A) + 2.0) = 4 v_upright(A) + 6.0 $
  なので、$v_upright(A) = -0.50$~m/s、$v_upright(B) = 1.5$~m/s です。A は、はね返されて逆向きに動きます。

  #strong[(2)]　衝突の前の運動エネルギーは $(1 \/ 2) times 1.0 times 4.0^2 = 8.0$~J、あとは
  $ 1 / 2 times 1.0 times 0.50^2 + 1 / 2 times 3.0 times 1.5^2 = 0.125 + 3.375 = 3.5 "J" $
  なので、4.5 J 失われました。

  #strong[(3)]　外力の力積が無視でき、全運動量が保存されるので、重心の速度は衝突の前後で変わらず、重心の運動の運動エネルギー $(1 \/ 2) M V^2$ も変わりません。相対速度は $-e$ 倍になるので、ぶつかる前の相対運動の運動エネルギーを $K'$ とすると、あとは $e^2 K'$ になります。外部からも内部に蓄えたものからもエネルギーが加わらないため、運動エネルギーの和は増えません。従って $e^2 K' <= K'$ です。衝突前は近づいていて $K'>0$ なので、$e <= 1$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　球の質量を $m$、はじめの速度を $bold(v)$、衝突のあとの速度を $bold(v)'_1$（当てた球）、$bold(v)'_2$（当てられた球）とします。運動量の保存から $m bold(v) = m bold(v)'_1 + m bold(v)'_2$ で、$m$ で割ると $bold(v) = bold(v)'_1 + bold(v)'_2$ です。この式の両辺を、それぞれ自分自身と内積をとると
  $ abs(bold(v))^2 = abs(bold(v)'_1)^2 + abs(bold(v)'_2)^2 + 2 bold(v)'_1 dot bold(v)'_2 $
  です。弾性衝突なので運動エネルギーも保存され、$(1 \/ 2) m$ で割ると $abs(bold(v))^2 = abs(bold(v)'_1)^2 + abs(bold(v)'_2)^2$ です。2つの式を比べると $bold(v)'_1 dot bold(v)'_2 = 0$ なので、衝突のあとの2つの速度は直交します。当てられた球の速さは
  $ abs(bold(v)'_2) = sqrt(5.0^2 - 3.0^2) = 4.0 "m/s" $
  です。3つのベクトルは、$bold(v)'_1$ と $bold(v)'_2$ を直角をはさむ2辺、$bold(v)$ を斜辺とする直角三角形をつくり、辺の長さは 3.0、4.0、5.0 です。

  当てた球は、はじめの進む向きと $cos alpha_1 = 3.0 \/ 5.0$ となる角 $alpha_1 approx 53 degree$ をなし、当てられた球は反対側に $cos alpha_2 = 4.0 \/ 5.0$ となる角 $alpha_2 approx 37 degree$ をなします（$alpha_1 + alpha_2 = 90 degree$）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [重心の運動方程式を導き、分裂の問題に使うこと。いくつかの部分からなる物体の重心を、部分ごとの重心から求めること。], back: [第3節（ステップ1〜3、重心の定義、定理「重心の運動方程式」、#study-ref("read-7")[解説例「空中で分かれる花火の玉」]、確認問題3.1〜3.4）、第8節（ステップ4）])[
  #strong[(1)]　質点 $i$ の運動方程式は、内力の和と外力 $bold(F)_i^"外"$ を使って $m_i dif^2 bold(r)_i \/ upright(d) t^2 = sum_(j != i) bold(F)_(i j) + bold(F)_i^"外"$ です。$i$ について足すと、左辺は $M dif^2 bold(R) \/ upright(d) t^2$ です（$M bold(R) = sum_i m_i bold(r)_i$ を2回微分）。内力の和では、$bold(F)_(i j)$ と $bold(F)_(j i)$ が必ず組で現れ、作用反作用の法則から打ち消し合います。残るのは外力の和 $bold(F)^"外"$ です。

  #strong[(2)]　分かれる瞬間の力は内力なので、水平の運動量は保存されます。玉の質量を $M$、もう一方のかけらの水平の速さを $v$ とすると、$M times 20 = (M \/ 2) times 0 + (M \/ 2) v$ から $v = 40$~m/s です。分かれた直後の速度の鉛直の成分は、どちらも0です。高さ 45 m の点から地面まで落ちるのにかかる時間は
  $ t = sqrt((2 times 45) / 9.8) approx 3.03 "s" $
  なので、もう一方は分かれた点の真下から $40 times 3.03 approx 1.2 times 10^2$~m のところに落ちます。2つのかけらは同時に地面に着き、そのときの重心は2つのまん中の、約 61 m のところにあります。

  分かれなかった玉が落ちる点 $20 times 3.03 approx 61$~m と同じで、重心が外力（重力）だけで決まる運動をしていることと合っています。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　おもりのない側の端を原点とし、棒に沿って $x$ をとります。棒の重心は $L \/ 2$、おもりは $L$ にあるので、部分ごとの重心の式から
  $ X = (m times L \/ 2 + m times L) / (2 m) = 3 / 4 L $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [角運動量とトルクを外積で計算すること。$dif bold(L) \/ upright(d) t = bold(N)$ を導くこと。止まった物体でトルクの和が0になることを使うこと。中心力のもとで角運動量保存則を使い、平面の運動と面積速度を導くこと。], back: [第4節（ステップ1〜3、角運動量とトルクの定義、定理「角運動量とトルク」「質点系の角運動量」、#study-ref("read-8")[解説例「ドアを押す」]、確認問題4.1〜4.3）、第5節（ステップ1〜3、中心力と角運動量保存則の定義、定理「面積速度一定」、#study-ref("read-11")[解説例「太陽に最も近い点と最も遠い点」]、確認問題5.3）])[
  #strong[(1)]　$bold(r)$ も $bold(v)$ も $bold(F)$ も $z$ 成分が0なので、外積は $z$ 成分だけです。
  $ bold(L) = 0.50 times (2.0 times 4.0 - 1.0 times 0) bold(e)_z = (0, 0, 4.0) "kg" dot "m"^2"/s" $
  $ bold(N) = (2.0 times 0 - 1.0 times (-3.0)) bold(e)_z = (0, 0, 3.0) "N" dot "m" $
  です（$bold(e)_z$ は $z$ 軸の向きの基本ベクトル）。

  #strong[(2)]　点 O は止まっているとし、O からの位置を $bold(r)$ とします。外積の各成分は積の差なので、積の微分から $upright(d) (bold(r) times bold(p)) \/ upright(d) t = bold(v) times bold(p) + bold(r) times (dif bold(p) \/ upright(d) t)$ です（O が止まっているので $upright(d) bold(r) \/ upright(d) t = bold(v)$）。1つ目は $bold(v) times m bold(v) = bold(0)$、2つ目は運動方程式 $dif bold(p) \/ upright(d) t = bold(F)$ から $bold(r) times bold(F) = bold(N)$ です。

  #strong[(3)]　止まっている棒では角運動量が変わらないので、支える点のまわりのトルクの和は0です。支える力のトルクは、支える点のまわりでは0です。支える点を左端から $d$ とすると、重力のトルクがつり合って
  $ 20 times 9.8 times d = 40 times 9.8 times (3.0 - d) $
  から $60 d = 120$、$d = 2.0$~m です。

  #strong[(4)]　引力はいつも地球の中心を向く中心力なので、中心のまわりのトルク $bold(r) times bold(F)$ は、平行なベクトルの外積で $bold(0)$ です。したがって角運動量は保存されます。最も近い点と最も遠い点では、距離が最小・最大になるので速度は位置ベクトルに垂直で、角運動量の大きさは $m r v$ です。
  $ v_2 = (7.0 times 10^6 times 8.7 times 10^3) / (1.4 times 10^7) approx 4.4 times 10^3 "m/s" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　$bold(L) = m bold(r) times bold(v)$ は $bold(r)$ に垂直で、一定のベクトルです。$bold(r)$ はいつも決まったベクトル $bold(L)$ に垂直なので、地球の中心を通り $bold(L)$ に垂直な平面の上にあります。短い時間 $Delta t$ に位置ベクトルが掃く面積は、細い三角形の面積 $(1 \/ 2) abs(bold(r) times bold(v)) Delta t$ なので、面積速度は $abs(bold(L)) \/ (2 m)$ で一定です。値は、最も近い点で
  $ 1 / 2 times 7.0 times 10^6 times 8.7 times 10^3 approx 3.0 times 10^10 space "m"^2"/s" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [長方形でない領域で、累次積分の範囲を2通りに決めること。極座標の面積要素を導き、回転対称な立体の体積を求めること。], back: [第6節（ステップ2・3・5・6、定理「重積分と累次積分」「極座標による重積分」、#study-ref("read-14")[解説例「三角形の上の重積分」]、#study-ref("read-16")[解説例「半球の体積」]、よくある誤解、確認問題6.2・6.4）])[
  #strong[(1)]　$x$ を外側にすると、$x$ を決めたとき $y$ は 0 から $2 x$ まで動くので
  $ integral_0^1 (integral_0^(2 x) x y dif y) dif x = integral_0^1 x (2 x)^2 / 2 dif x = integral_0^1 2 x^3 dif x = 1 / 2 $
  です。$y$ を外側にすると、$y$ は 0 から 2 まで動き、$y$ を決めたとき $x$ は $y \/ 2$ から 1 まで動くので
  $ integral_0^2 (integral_(y \/ 2)^1 x y dif x) dif y = integral_0^2 y / 2 (1 - y^2 / 4) dif y = 1 / 2 [y^2 / 2 - y^4 / 16]_0^2 = 1 / 2 $
  で、一致します。

  #strong[(2)]　半径 $r$ と $r + Delta r$ の円、角 $phi$ と $phi + Delta phi$ の半直線で囲まれた小片の面積は、2つの扇形の面積の差で
  $ 1 / 2 (r + Delta r)^2 Delta phi - 1 / 2 r^2 Delta phi = r Delta r Delta phi + 1 / 2 (Delta r)^2 Delta phi $
  です。原点の近くでは、2つ目の項は1つ目と比べて小さいとは限りません。半径 $R$ の円を半径方向に等間隔で分け、まず1周分を足すと、2つ目の項の和は $pi (Delta r)^2$ です。これを $R \/ Delta r$ 層分足しても $pi R Delta r$ で、$Delta r -> 0$ の極限で 0 になります。従って、面積要素は $r dif r dif phi$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$z >= 0$ となるのは $x^2 + y^2 <= 4$、つまり $r <= 2$ の円の上です。極座標では $z = 4 - r^2$ で、体積は
  $ integral_0^(2 pi) (integral_0^2 (4 - r^2) r dif r) dif phi = 2 pi [2 r^2 - r^4 / 4]_0^2 = 2 pi (8 - 4) = 8 pi $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [球座標の体積要素を、図から導き、ヤコビアンからも導くこと。密度が変わる物体の質量を体積積分で求めること。], back: [第7節（ステップ3・4・6、球座標の定義、空間のヤコビアンと体積要素の定義、#study-ref("read-19")[解説例「球の体積」]、#study-ref("read-20")[解説例「球座標のヤコビアン」]、確認問題7.2・7.3）、第8節（密度の定義、定理「連続体の質量」）])[
  #strong[(1)]　$r$ を $Delta r$ 変えると、点は O からの向きに $Delta r$ 進みます。$theta$ を $Delta theta$ 変えると、半径 $r$ の円（北極と南極を通る円）に沿って $r Delta theta$ 進みます。$phi$ を $Delta phi$ 変えると、$z$ 軸からの距離 $r sin theta$ を半径とする水平な円に沿って $r sin theta Delta phi$ 進みます。3つの向きは互いに垂直なので、小さな部分はこの3辺のほぼ直方体で、体積は $r^2 sin theta Delta r Delta theta Delta phi$ です。

  #strong[(2)]　質量は
  $ integral_0^(2 pi) dif phi integral_0^pi sin theta dif theta integral_0^R rho_0 r / R r^2 dif r = 2 pi times 2 times (rho_0 R^3) / 4 = pi rho_0 R^3 $
  です。体積 $(4 \/ 3) pi R^3$ で割ると、平均の密度は $(3 \/ 4) rho_0$ で、表面での密度 $rho_0$ の $3 \/ 4$ 倍です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$ です。位置ベクトル $bold(r) = (x, y, z)$ の各成分を偏微分すると
  $ (partial bold(r)) / (partial r) &= (sin theta cos phi, sin theta sin phi, cos theta) \
  (partial bold(r)) / (partial theta) &= (r cos theta cos phi, r cos theta sin phi, -r sin theta) \
  (partial bold(r)) / (partial phi) &= (-r sin theta sin phi, r sin theta cos phi, 0) $
  です。外積を成分で計算すると
  $ (partial bold(r)) / (partial theta) times (partial bold(r)) / (partial phi) = (r^2 sin^2 theta cos phi, r^2 sin^2 theta sin phi, r^2 sin theta cos theta) $
  で、これと $partial bold(r) \/ partial r$ の内積がヤコビアンで
  $ J = r^2 sin^3 theta (cos^2 phi + sin^2 phi) + r^2 sin theta cos^2 theta = r^2 sin theta (sin^2 theta + cos^2 theta) = r^2 sin theta $
  です。$0 <= theta <= pi$ では $J >= 0$ なので、体積要素は $abs(J) dif r dif theta dif phi = r^2 sin theta dif r dif theta dif phi$ で、(1) で3辺の長さから求めたものと一致します。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [対称性と極座標で板の重心を求めること。円筒座標で体積積分を立てること。平行軸の定理を導くこと。慣性モーメントを積分と平行軸の定理で求め、極限で知っている値に戻るかを確かめること。一様な球の慣性モーメント $(2 \/ 5) M R^2$ を球座標の体積積分で計算すること。質量の分布と回転の運動エネルギーを結びつけること。], back: [第8節（ステップ2・3、#study-ref("read-23")[解説例「一様な半円板の重心」]）、第9節（ステップ1・2、#study-ref("read-27")[解説例「一様な円板」]、#study-ref("read-28")[解説例「一様な球」]、定理「平行軸の定理」、確認問題9.2）、第7節（ステップ1・2、円筒座標の定義、#study-ref("read-18")[解説例「円柱の体積」]）])[
  #strong[(1)]　直線 $y = x$ について対称なので、$X = Y$ です。面積は $pi R^2 \/ 4$ なので、極座標で
  $ X = 4 / (pi R^2) integral_0^(pi \/ 2) (integral_0^R r cos phi times r dif r) dif phi = 4 / (pi R^2) times R^3 / 3 times [sin phi]_0^(pi \/ 2) = (4 R) / (3 pi) $
  です。重心は $(4 R \/ (3 pi), 4 R \/ (3 pi))$ です。

  #strong[(2)]　中心軸を $z$ 軸にとると、軸からの距離は円筒座標の $s$ で、体積要素は $s dif s dif phi dif z$ です。密度は
  $ rho = M / (pi (R_2^2 - R_1^2) h) $
  なので
  $ I = integral_0^h integral_0^(2 pi) integral_(R_1)^(R_2) rho s^2 times s dif s dif phi dif z = (pi rho h (R_2^4 - R_1^4)) / 2 $
  です。$R_2^4 - R_1^4 = (R_2^2 - R_1^2)(R_2^2 + R_1^2)$ を使うと、$I = (1 \/ 2) M (R_1^2 + R_2^2)$ です。$R_1 -> 0$ では中身の詰まった円柱の $(1 \/ 2) M R_2^2$、$R_1 -> R_2$ では薄い円筒の $M R_2^2$ になります。

  #strong[(3)]　重心 G を原点にとり、軸の向きを $z$ 軸の向きにとります。平行な軸が点 $(a, b)$ を通るとすると、$d^2 = a^2 + b^2$ で、点 $(x, y, z)$ のその軸からの距離の2乗は $(x - a)^2 + (y - b)^2$ です。展開すると
  $ I = integral.triple rho (x^2 + y^2) dif V - 2 a integral.triple rho x dif V - 2 b integral.triple rho y dif V + (a^2 + b^2) integral.triple rho dif V $
  です。1つ目の項は $I_upright(G)$ で、重心が原点なので、$integral.triple rho x dif V = M X = 0$、$integral.triple rho y dif V = M Y = 0$ で、2つ目と3つ目の項は0です。最後の項は $M d^2$ なので、$I = I_upright(G) + M d^2$ です。

  円板では、中心を通る軸のまわりで $I_upright(G) = (1 \/ 2) M R^2$ で、縁の点を通る軸はそこから $d = R$ 離れているので
  $ I = 1 / 2 M R^2 + M R^2 = 3 / 2 M R^2 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　軸を $z$ 軸にとると、軸からの距離は $s = r sin theta$ です。密度は $rho = M \/ ((4 \/ 3) pi R^3)$ なので、球座標の体積要素を使って
  $ I = integral_0^(2 pi) dif phi integral_0^pi sin^3 theta dif theta integral_0^R rho r^4 dif r = 2 pi times 4 / 3 times (rho R^5) / 5 $
  です。$theta$ の積分は、$u = cos theta$ とおくと
  $ integral_0^pi sin^3 theta dif theta = integral_(-1)^1 (1 - u^2) dif u = 4 / 3 $
  です。$rho$ を入れると
  $ I = (8 pi) / 15 times (3 M) / (4 pi R^3) times R^5 = 2 / 5 M R^2 $
  です。同じ角速度なら、回転の運動エネルギー $(1 \/ 2) I omega^2$ は慣性モーメントに比例するので、比は $(2 \/ 5) : (2 \/ 3) = 3 : 5$ で、球殻のほうが大きくなります。

  球殻では、質量がすべて中心から $R$ の距離にあり、平均して軸から遠いからです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [運動エネルギーと角運動量を、重心の運動と相対運動に分けること。回転しながら飛ぶ物体で、重心のまわりの角運動量が変わらないことを、運動方程式から示すこと。], back: [第10節（ステップ1〜4、定理「重心運動と相対運動の分離」「重心のまわりの角運動量」、確認問題10.1〜10.3）、第4節（ステップ3）、第9節（#study-ref("read-26")[解説例「一様な細い棒」]）])[
  #strong[(1)]　質点 $i$ の位置と速度を、$bold(r)_i = bold(R) + bold(r)'_i$、$bold(v)_i = bold(V) + bold(v)'_i$ と分けます（$bold(r)'_i$、$bold(v)'_i$ は重心から見た位置と速度）。$sum_i m_i bold(r)'_i = sum_i m_i (bold(r)_i - bold(R)) = M bold(R) - M bold(R) = bold(0)$ で、これを時刻で微分すると $sum_i m_i bold(v)'_i = bold(0)$ です。運動エネルギーは
  $ sum_i 1 / 2 m_i abs(bold(v)_i)^2 = 1 / 2 M V^2 + bold(V) dot sum_i m_i bold(v)'_i + sum_i 1 / 2 m_i v'^2_i $
  で、まん中の項は0なので、残るのは $(1 \/ 2) M V^2 + K'$ です。点 O のまわりの角運動量は
  $ sum_i (bold(R) + bold(r)'_i) times m_i (bold(V) + bold(v)'_i) &= bold(R) times M bold(V) + bold(R) times sum_i m_i bold(v)'_i \
  &quad + (sum_i m_i bold(r)'_i) times bold(V) + sum_i bold(r)'_i times m_i bold(v)'_i $
  で、まん中の2つの項は0なので、残るのは $bold(R) times M bold(V) + bold(L)'$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　重心の運動の部分は
  $ 1 / 2 times 0.50 times 4.0^2 = 4.0 "J" $
  です。重心を通る軸のまわりの慣性モーメントは
  $ I_upright(G) = 1 / 12 times 0.50 times 1.2^2 = 0.060 "kg" dot "m"^2 $
  で、回る部分は $(1 \/ 2) times 0.060 times 5.0^2 = 0.75$~J です。合わせて約 4.8 J です。空気の抵抗を無視すると、棒の小さな部分 $i$（質量 $m_i$、加速度 $bold(a)_i$）の運動方程式は、重力とほかの部分からの内力で $m_i bold(a)_i = m_i bold(g) + sum_(j != i) bold(F)_(i j)$ です。

  外力の和は $M bold(g)$ なので、重心の加速度は $bold(g)$ です。$bold(L)' = sum_i bold(r)'_i times m_i bold(v)'_i$ を時刻で微分すると、$bold(v)'_i times m_i bold(v)'_i = bold(0)$ なので
  $ (dif bold(L)') / (dif t) = sum_i bold(r)'_i times m_i (bold(a)_i - bold(g)) = sum_i sum_(j != i) bold(r)'_i times bold(F)_(i j) $
  です。右辺は内力のトルクの和です。内力は2つの部分を結ぶ直線に沿うので、部分 $i$ と $j$ の組ごとにまとめると
  $ bold(r)'_i times bold(F)_(i j) + bold(r)'_j times bold(F)_(j i) = (bold(r)'_i - bold(r)'_j) times bold(F)_(i j) = bold(0) $
  で、右辺は $bold(0)$ です。したがって $bold(L)'$ は変わりません。重心を通る軸のまわりの角運動量は $I_upright(G) omega$ なので、角速度も変わりません。
  ]
]
