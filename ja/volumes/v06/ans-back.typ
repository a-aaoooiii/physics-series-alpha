#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [万有引力の法則をベクトルで書き、地表の重力と結びつけて、上空での重力の加速度を求めること。球殻を輪に分けて積分し、球殻の定理（外の点）を導くこと。一様な球が中や外の点におよぼす力を求めること。], back: [第1節（法則「万有引力の法則」、ステップ1〜4、定理「球殻の定理」、#study-ref("read-2")[解説例「地球の質量をはかる」]、球の形をした物体の段落、図1.3、確認問題1.4）])[
  #strong[(1)]　質量 $m$ の質点は原点に向かって引かれるので、力は $-bold(r)$ の向きです。単位ベクトル $bold(r) \/ abs(bold(r))$ を使うと
  $ bold(F) = -(G M m) / abs(bold(r))^2 bold(r) / abs(bold(r)) = -(G M m) / abs(bold(r))^3 bold(r) $
  で、大きさは $G M m abs(bold(r)) \/ abs(bold(r))^3 = G M m \/ abs(bold(r))^2$ です。地表では、地球を中心に質量が集まった質点とみなせる（球殻の定理）ので、$m g = G M m \/ R^2$ から $G M = g R^2$ です。

  地表から高さ $h$ の点は、地球の中心から $R + h$ の距離にあるので、そこでの重力の加速度は
  $ (G M) / (R + h)^2 = g (R / (R + h))^2 = 9.8 times ((6.37 times 10^6) / (6.77 times 10^6))^2 approx 8.7 space "m/s"^2 $
  で、地表の値の約 0.89 倍です。

  #strong[(2)]　球殻の中心 O から点 P へ向かう向きを軸にとり、軸から測った角 $theta$ と $theta + dif theta$ のあいだの細い輪を考えます。輪の面積は $2 pi a sin theta times a dif theta$、球殻の面積は $4 pi a^2$ なので、輪の質量は
  $ dif M = M (2 pi a^2 sin theta dif theta) / (4 pi a^2) = M / 2 sin theta dif theta $
  です。輪の上の点から P までの距離を $ell$ とすると、余弦定理から $ell^2 = r^2 + a^2 - 2 a r cos theta$ です。輪の各部分が P を引く力のうち、軸に垂直な部分は、輪の反対側の部分と打ち消し合い、軸の向き（P から O へ）の部分だけが残ります。

  軸と、P から輪の点を見る向きのなす角を $alpha$ とすると、$cos alpha = (r - a cos theta) \/ ell$ なので
  $ dif F = (G m dif M) / ell^2 cos alpha = (G m dif M (r - a cos theta)) / ell^3 $
  です。積分の変数を $ell$ に取りかえます。$ell^2$ の式を微分すると $2 ell dif ell = 2 a r sin theta dif theta$ なので $sin theta dif theta = ell dif ell \/ (a r)$ です。また、$ell^2$ の式から $a cos theta = (r^2 + a^2 - ell^2) \/ (2 r)$ なので、$r - a cos theta = (r^2 - a^2 + ell^2) \/ (2 r)$ です。これらを入れると
  $ dif F &= (G m M) / 2 (ell dif ell) / (a r) (r^2 - a^2 + ell^2) / (2 r ell^3) \
  &= (G M m) / (4 a r^2) (1 + (r^2 - a^2) / ell^2) dif ell $
  です。$theta$ が0から $pi$ まで動くとき、$ell$ は $r - a$ から $r + a$ まで動くので
  $ F = (G M m) / (4 a r^2) [ell - (r^2 - a^2) / ell]_(r - a)^(r + a) $
  です。かっこの中の $ell$ の項は $(r + a) - (r - a) = 2 a$ です。2つ目の項は
  $ -(r^2 - a^2) (1 / (r + a) - 1 / (r - a)) = -(r^2 - a^2) (-2 a) / ((r + a)(r - a)) = 2 a $
  なので、かっこの中は $4 a$ で、$F = G M m \/ r^2$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　中心から $r$（$< R$）の点では、球殻の定理から、それより外側の殻は力をおよぼさず、半径 $r$ の内側の球だけが、中心に集まった質量として引きます。一様な球なので、内側の質量は $M (r \/ R)^3$ で
  $ F(r) = (G M (r \/ R)^3 m) / r^2 = (G M m) / R^2 r / R = m g r / R $
  です。内側の質量は $r^3$ に比例して減り、距離の2乗は $r^2$ に比例して減るので、力は $r$ に比例します。

  $r = R \/ 2$ では $0.5$ 倍です。外の $r = 2 R$ では、地球全体を中心の質点とみなせて $G M m \/ (2 R)^2 = m g \/ 4$ なので、$0.25$ 倍です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [万有引力のポテンシャルエネルギーを無限遠を基準にして求め、保存力であることを勾配で確かめること。エネルギー保存で、届く高さを求めること。脱出速度を求め、全エネルギーの符号で判断できる理由を説明すること。], back: [第2節（ステップ1〜3、重力ポテンシャルエネルギーの定義、#study-ref("read-5")[解説例「真上に打ち上げた物体の高さ」]、脱出速度の定義、#study-ref("read-6")[解説例「地球の脱出速度」]）、第4巻第10節（保存力とポテンシャル）])[
  #strong[(1)]　勾配の式 $nabla f(r) = f'(r) hat(bold(r))$ から、$-nabla U$ が万有引力 $-G M m hat(bold(r)) \/ r^2$ に等しくなるのは、$U'(r) = G M m \/ r^2$ のときです。これを満たす関数は $U(r) = -G M m \/ r + C$（$C$ は定数）で、無限遠で $U = 0$ になるように $C = 0$ にとると、$U(r) = -G M m \/ r$ です。成分でも確かめます。$r = sqrt(x^2 + y^2 + z^2)$ なので $partial r \/ partial x = x \/ r$ で、$partial U \/ partial x = G M m x \/ r^3$ です。$y$、$z$ も同じなので
  $ -nabla U = -(G M m) / r^3 (x, y, z) = -(G M m) / r^3 bold(r) $
  で、万有引力に等しくなります。力が $-nabla U$ と書けるので、A から B までの仕事は、どの道すじでも $U(upright(A)) - U(upright(B)) = G M m (1 \/ r_upright(B) - 1 \/ r_upright(A))$ です（第4巻第10節）。

  $U$ は中心からの距離だけで決まるので、仕事も A と B の距離だけで決まります。

  #strong[(2)]　最も高い点（中心から $r_"max"$）で速さは0なので、質量 1 kg あたりのエネルギー保存から
  $ v_0^2 / 2 - (G M) / R = -(G M) / r_"max" $
  です。$1 \/ r_"max" = 1 \/ R - v_0^2 \/ (2 G M)$ に数値を入れると
  $ 1 / r_"max" &= 1 / (6.37 times 10^6) - (6.0 times 10^3)^2 / (2 times 3.98 times 10^14) \
  &approx 1.570 times 10^(-7) - 0.452 times 10^(-7) = 1.118 times 10^(-7) space "m"^(-1) $
  で、$r_"max" approx 8.95 times 10^6$~m です。地表からの高さは、ここから地球の半径 $6.37 times 10^6$~m を引いた約 $2.6 times 10^6$~m（約 2600 km）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　脱出速度は
  $ v = sqrt((2 G M) / R) = sqrt((2 times 6.67 times 10^(-11) times 6.42 times 10^23) / (3.39 times 10^6)) approx 5.0 times 10^3 "m/s" $
  です。全エネルギー $E = (1 \/ 2) m v^2 - G M m \/ r$ は一定で、運動エネルギーは負になれないので、物体は $-G M m \/ r <= E$ の範囲だけを動けます。

  $E >= 0$ なら、どんなに遠くても（$-G M m \/ r$ は負なので）この条件を満たし、どこまでも遠ざかれます。$E < 0$ なら、$r <= G M m \/ abs(E)$ の範囲しか動けないので、いつかは戻ってきます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [2体問題を、重心の運動と、換算質量の相対運動に分けること。重心からの距離と周期を求めること。], back: [第3節（ステップ1・2、2体問題と換算質量の定義、定理「2体問題の分離」、#study-ref("read-8")[解説例「地球と月の重心」]、#study-ref("read-9")[解説例「同じ質量の2つの星」]）、第5巻第3節（重心）])[
  #strong[(1)]　作用反作用の法則から、$m_1 bold(r)''_1 = bold(F)$、$m_2 bold(r)''_2 = -bold(F)$ です。足すと $m_1 bold(r)''_1 + m_2 bold(r)''_2 = bold(0)$ で、重心 $bold(R) = (m_1 bold(r)_1 + m_2 bold(r)_2) \/ (m_1 + m_2)$ について $bold(R)'' = bold(0)$、つまり重心は等速度で動きます。また、それぞれを質量で割って引くと
  $ bold(r)'' = bold(r)''_1 - bold(r)''_2 = bold(F) / m_1 + bold(F) / m_2 = (m_1 + m_2) / (m_1 m_2) bold(F) $
  なので、$mu bold(r)'' = bold(F)(bold(r))$ です。

  #strong[(2)]　重心は2つの星を結ぶ線分を、質量の逆の比に分けます。重い星（$2.0 times 10^30$~kg）の重心からの距離は
  $ (1.0 times 10^30) / (3.0 times 10^30) times 1.5 times 10^11 "m" = 5.0 times 10^10 "m" $
  で、軽い星は $1.0 times 10^11$~m です。換算質量は $mu = (2.0 times 1.0) \/ 3.0 times 10^30 approx 6.7 times 10^29$~kg です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　相対運動は、換算質量 $mu$ の物体が、半径 $d = 1.5 times 10^11$~m の円を角速度 $omega$ で回る運動です。引力 $G m_1 m_2 \/ d^2$ が中心向きの加速度 $d omega^2$ を生むので、$mu d omega^2 = G m_1 m_2 \/ d^2$ から $omega^2 = G (m_1 + m_2) \/ d^3$ です。周期は
  $ T = 2 pi sqrt(d^3 / (G (m_1 + m_2))) = 2 pi sqrt((1.5 times 10^11)^3 / (6.67 times 10^(-11) times 3.0 times 10^30)) approx 2.6 times 10^7 "s" $
  です（約0.82年）。2つの星は同じ周期で、重心のまわりを回ります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [極座標の単位ベクトルを作り、その時間変化を求め、速度と加速度を導くこと。具体的な運動で加速度の成分を計算すること。], back: [第4節（ステップ1〜4、極座標の速度と加速度の定義、式を読む、よくある誤解、#study-ref("read-11")[解説例「まっすぐ進む物体」]、確認問題4.1・4.2）])[
  #strong[(1)]　$bold(e)_r$ は原点から点に向かう向き、$bold(e)_phi$ はそれを反時計回りに $90 degree$ 回した向きの単位ベクトルなので
  $ bold(e)_r = (cos phi, sin phi), quad bold(e)_phi = (-sin phi, cos phi) $
  です（どちらも大きさは1で、たがいに直交します）。$phi$ は時刻の関数なので、合成関数の微分から $(cos phi)' = -phi' sin phi$、$(sin phi)' = phi' cos phi$ なので
  $ (dif bold(e)_r) / (dif t) = phi' (-sin phi, cos phi) = phi' bold(e)_phi, quad (dif bold(e)_phi) / (dif t) = phi' (-cos phi, -sin phi) = -phi' bold(e)_r $
  です。

  #strong[(2)]　積の微分と (1) から、速度は
  $ bold(v) = (r bold(e)_r)' = r' bold(e)_r + r phi' bold(e)_phi $
  です。もう1回微分すると
  $ bold(a) = r'' bold(e)_r + r' phi' bold(e)_phi + (r' phi' + r phi'') bold(e)_phi + r phi' (-phi' bold(e)_r) = (r'' - r phi'^2) bold(e)_r + (2 r' phi' + r phi'') bold(e)_phi $
  です。$r$ が一定なら、$bold(e)_r$ 成分は $-r phi'^2$ で、中心向きに大きさ $r phi'^2 = v^2 \/ r$（$v = r phi'$ は速さ）の加速度、つまり円運動の中心向きの加速度を表します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r' = omega r$、$r'' = omega^2 r$、$phi' = omega$、$phi'' = 0$ なので
  $ r'' - r phi'^2 = omega^2 r - r omega^2 = 0, quad 2 r' phi' + r phi'' = 2 omega^2 r = 2 r_0 omega^2 upright(e)^(omega t) $
  です。なめらかな棒は、棒に垂直な向き（$bold(e)_phi$ の向き）にしか輪を押せないので、棒に沿った加速度が0であることと合っています。

  輪は、棒から $bold(e)_phi$ の向きに大きさ $2 m r_0 omega^2 upright(e)^(omega t)$（$m$ は輪の質量）の力を受けています。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [角運動量を使って、エネルギーを有効ポテンシャルで書くこと。有効ポテンシャルの傾きから、折り返し点が最も遠い点か最も近い点かを判断し、もう1つの折り返し点を求めること。], back: [第5節（ステップ1〜3、有効ポテンシャルの定義、図5.1、#study-ref("read-13")[解説例「人工衛星の最も遠い点」]、確認問題5.3）])[
  #strong[(1)]　速さの2乗は $r'^2 + r^2 phi'^2$ で、$phi' = L \/ (m r^2)$ より $(1 \/ 2) m r^2 phi'^2 = L^2 \/ (2 m r^2)$ です。したがって
  $ E = 1 / 2 m r'^2 + U(r) + L^2 / (2 m r^2) = 1 / 2 m r'^2 + U_"eff" (r), quad U_"eff" = U + L^2 / (2 m r^2) $
  です。万有引力では $U_"eff" = -G M m \/ r + L^2 \/ (2 m r^2)$ です。

  #strong[(2)]　半径 $r_1$ の円軌道の速さは $sqrt(G M \/ r_1) = sqrt(3.98 times 10^14 \/ (8.0 times 10^6)) approx 7.05 times 10^3$~m/s で、$v_1$ はこれより小さい値です。$r_1$ では $r' = 0$ なので $E = U_"eff" (r_1)$ で、ここは折り返し点です。$L = m r_1 v_1$ を使うと、$r_1$ での $U_"eff"$ の傾きは
  $ (G M m) / r_1^2 - L^2 / (m r_1^3) = m / r_1 ((G M) / r_1 - v_1^2) $
  で、$v_1^2 < G M \/ r_1$ なので正です。$U_"eff"$ が増えている点は、谷の右の壁にあたるので、$E$ の線は $r_1$ で右の壁と交わり、$r_1$ は最も遠い点です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　もう1つの折り返し点を $r_2$、そこでの速さを $v_2$ とします。2つの点では速度が中心向きと垂直なので、角運動量の保存 $r_2 v_2 = r_1 v_1$ と、質量 1 kg あたりのエネルギー保存
  $ v_1^2 / 2 - (G M) / r_1 = v_2^2 / 2 - (G M) / r_2 $
  が成り立ちます。$v_2 = r_1 v_1 \/ r_2$ を入れて $u = 1 \/ r_2$ の2次方程式にすると、$u = 1 \/ r_1$ が1つの解で、2つの解の和が $2 G M \/ (r_1^2 v_1^2)$ なので（第5節の#study-ref("read-13")[解説例「人工衛星の最も遠い点」]と同じ）
  $ 1 / r_2 = (2 G M) / (r_1^2 v_1^2) - 1 / r_1 = (2 times 3.98 times 10^14) / ((8.0 times 10^6 times 6.8 times 10^3)^2) - 1 / (8.0 times 10^6) approx 1.44 times 10^(-7) space "m"^(-1) $
  で、$r_2 approx 6.9 times 10^6$~m です。地球の半径 $6.37 times 10^6$~m より大きいので、衛星は地表にぶつかりません。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [時刻のかわりに角を使い、$u = 1 \/ r$ の式を導くこと。単振動の式として解いて軌道の方程式を導き、離心率を全エネルギーで表すこと。全エネルギーの符号で軌道が楕円・放物線・双曲線に分かれ、遠くへ去らない軌道が楕円になることを示すこと（5(1) の有効ポテンシャルも参照）。具体的な衛星の軌道の $p$ と $e$ を求めること。], back: [第6節（ステップ1〜7、定理「軌道の方程式」、式を読む、円錐曲線の定義、図6.1、#study-ref("read-14")[解説例「第5節の人工衛星の軌道」]）、第5節（有効ポテンシャルの定義）、第3巻第5節（単振動）])[
  #strong[(1)]　$phi' = L \/ (m r^2) = L u^2 \/ m$ と合成関数の微分から
  $ r' = (dif r) / (dif phi) phi' = -1 / u^2 (dif u) / (dif phi) times (L u^2) / m = -L / m (dif u) / (dif phi) $
  です。もう1回時刻で微分すると
  $ r'' = -L / m (dif^2 u) / (dif phi^2) phi' = -(L^2 u^2) / m^2 (dif^2 u) / (dif phi^2) $
  です。また $r phi'^2 = (1 \/ u)(L u^2 \/ m)^2 = L^2 u^3 \/ m^2$ です。これらと $f = -k u^2$ を運動方程式 $m (r'' - r phi'^2) = f(r)$ に入れると
  $ -(L^2 u^2) / m ((dif^2 u) / (dif phi^2) + u) = -k u^2 $
  で、両辺を $-L^2 u^2 \/ m$ で割ると $upright(d)^2 u \/ upright(d) phi^2 + u = m k \/ L^2$ です。

  #strong[(2)]　$w = u - m k \/ L^2$ とおくと $upright(d)^2 w \/ upright(d) phi^2 = -w$ で、単振動の式なので、定数 $C >= 0$ と $delta$ を使って $w = C cos (phi - delta)$ です。$phi$ を、$r$ が最も小さくなる向きから測ると $delta = 0$ で、$p = L^2 \/ (m k)$、$e = C p$ とおくと
  $ 1 / r = (m k) / L^2 + C cos phi = (1 + e cos phi) / p, quad r = p / (1 + e cos phi) $
  です。$phi = 0$ の点は中心に最も近い点 $r_"min" = p \/ (1 + e)$ で、そこでは $r' = 0$ なので、全エネルギーは有効ポテンシャルの値 $E = U_"eff" (r_"min")$ に等しくなります。

  $L^2 = m k p$ を使うと $U_"eff" = -k \/ r + k p \/ (2 r^2)$ なので、$1 \/ r_"min" = (1 + e) \/ p$ を入れて
  $ E = -k (1 + e) / p + (k p) / 2 ((1 + e) / p)^2 = k / (2 p) (e^2 - 1) $
  です。$p = L^2 \/ (m k)$ を戻すと $e^2 = 1 + 2 E L^2 \/ (m k^2)$ で、$e = C p$ は0以上なので、正の平方根をとって、次のようになります。
  $ e = sqrt(1 + (2 E L^2) / (m k^2)) $

  #strong[(3)]　$x = r cos phi$ を使うと $r = p - e x$ です。両辺を2乗して $r^2 = x^2 + y^2$ を使い、整理すると
  $ (1 - e^2) x^2 + 2 p e x + y^2 = p^2 $
  です。$0 < e < 1$ のとき、平方完成すると
  $ (1 - e^2) (x + (p e) / (1 - e^2))^2 + y^2 = p^2 / (1 - e^2) $
  です。両辺を $p^2 \/ (1 - e^2)$ で割ります。
  $ a = p / (1 - e^2), quad b = p / sqrt(1 - e^2) $
  とおくと、$p e \/ (1 - e^2) = a e$ なので
  $ (x + a e)^2 / a^2 + y^2 / b^2 = 1 $
  で、楕円です。長半径は $a = p \/ (1 - e^2)$ です。離心率と全エネルギーの関係（(2) の式）から、$E < 0$ なら $e < 1$ で、$x^2$ の係数 $1 - e^2$ が正なので楕円（$e = 0$ なら円）です。

  $E = 0$ なら $e = 1$ で、$x^2$ の項が消えて $x = (p^2 - y^2) \/ (2 p)$ の放物線です。$E > 0$ なら $e > 1$ で、$x^2$ の係数が負なので双曲線です。遠くへ去らない軌道（$E < 0$）は、楕円です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$k = G M m$、$L = m r_1 v_1$ なので
  $ p = L^2 / (m k) = (r_1 v_1)^2 / (G M) = (8.0 times 10^6 times 6.8 times 10^3)^2 / (3.98 times 10^14) approx 7.44 times 10^6 "m" $
  です。5(2) で見たように $r_1$ は最も遠い点なので、$r_1 = p \/ (1 - e)$ から
  $ e = 1 - p / r_1 = 1 - (r_1 v_1^2) / (G M) = 1 - (8.0 times 10^6 times (6.8 times 10^3)^2) / (3.98 times 10^14) approx 1 - 0.9294 approx 0.071 $
  です。最も近い点までの距離は
  $ p / (1 + e) approx (7.44 times 10^6) / 1.071 approx 6.95 times 10^6 "m" $
  で、5(3) の答え（$6.9 times 10^6$~m）と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ケプラーの3つの法則を述べ、第2法則は力が中心力であることだけから、第1法則は逆2乗の引力から出ることを説明すること。中心力のもとで $r^2 phi'$ が一定になることを、極座標の運動方程式から示すこと。楕円の面積と面積速度から、第3法則を導くこと。第3法則と第2法則で、周期と速さの比を求めること。衛星の運動から惑星の質量を求めること。], back: [第7節（定理「ケプラーの法則」、ステップ1〜4、図7.1・7.2、よくある誤解、#study-ref("read-16")[解説例「地球の公転から太陽の質量をはかる」]、確認問題7.1・7.3）、第4節（ステップ5、定理「中心力と極座標」、確認問題4.4）])[
  #strong[(1)]　第1法則：惑星は、太陽を1つの焦点とする楕円の上を動きます。第2法則：太陽と惑星を結ぶ線分が、同じ長さの時間に掃く面積は等しくなります。第3法則：公転の周期 $T$ の2乗は、軌道の長半径 $a$ の3乗に比例します。

  中心力 $f(r) bold(e)_r$ には $bold(e)_phi$ 成分がないので、運動方程式の $bold(e)_phi$ 成分は $m (2 r' phi' + r phi'') = 0$ です。$(r^2 phi')' = 2 r r' phi' + r^2 phi'' = r (2 r' phi' + r phi'')$ なので、$(r^2 phi')' = 0$ で、$r^2 phi'$ は一定です。

  面積速度は $(1 \/ 2) abs(bold(r) times bold(v)) = (1 \/ 2) r^2 abs(phi')$ なので、面積速度も一定で、これが第2法則です。この導き方では、力の大きさが距離でどう変わるかを使っていないので、第2法則はどんな中心力でも成り立ちます。

  第1法則には、力が距離の2乗に反比例する引力であること（軌道の方程式が円錐曲線になる）と、全エネルギーが負で、惑星が遠くへ去らないことが要ります。

  #strong[(2)]　楕円 $x^2 \/ a^2 + y^2 \/ b^2 = 1$ の、同じ $x$ での縦の幅は $2 (b \/ a) sqrt(a^2 - x^2)$ で、半径 $a$ の円の幅 $2 sqrt(a^2 - x^2)$ の $b \/ a$ 倍です。面積は細い縦の帯の面積の和の極限なので、楕円の面積は円の面積 $pi a^2$ の $b \/ a$ 倍の $pi a b$ です。面積速度 $L \/ (2 m)$ は一定で、1周で楕円の全体を掃くので
  $ pi a b = L / (2 m) T, quad T = (2 pi m a b) / L $
  です。軌道の方程式の $p = L^2 \/ (m k)$ と、$p = a (1 - e^2)$ から
  $ L = sqrt(m k p) = sqrt(m k a (1 - e^2)) $
  です。これと $b = a sqrt(1 - e^2)$ を $T$ の式に入れると
  $ T = (2 pi m a dot a sqrt(1 - e^2)) / sqrt(m k a (1 - e^2)) = 2 pi sqrt(m / k) a^(3 \/ 2) $
  です。$k = G M m$ なので、2乗すると $T^2 = 4 pi^2 a^3 \/ (G M)$ です。

  #strong[(3)]　長半径は $a = (8.0 times 10^6 + 6.95 times 10^6) \/ 2 approx 7.47 times 10^6$~m で
  $ T = 2 pi sqrt(a^3 / (G M)) = 2 pi sqrt((7.47 times 10^6)^3 / (3.98 times 10^14)) approx 6.4 times 10^3 "s" $
  です（約1.8時間）。近点と遠点では速度が中心からの向きと垂直なので、面積速度が等しいことから $r_"min" v_"近" = r_"max" v_"遠"$ で
  $ v_"近" / v_"遠" = r_"max" / r_"min" = (8.0 times 10^6) / (6.95 times 10^6) approx 1.15 $
  です。近点では、遠点の約1.15倍の速さで動きます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$T = 1.77 times 8.64 times 10^4 "s" approx 1.53 times 10^5 "s"$ です。第3法則を木星の質量 $M$ について解くと
  $ M = (4 pi^2 a^3) / (G T^2) = (4 pi^2 times (4.22 times 10^8)^3) / (6.67 times 10^(-11) times (1.53 times 10^5)^2) approx 1.9 times 10^27 "kg" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [円軌道を有効ポテンシャルの平衡点として、その安定性を判定すること。距離の振動と回る角速度を比べ、近点の向きが動く向きと大きさを求めること。逆2乗の引力で軌道が閉じる理由を説明すること。], back: [第8節（ステップ1〜5、円軌道の安定性の定義、図8.1・8.2、#study-ref("read-20")[解説例「逆2乗からわずかにずれた引力」]、確認問題8.1・8.3）、第3巻第11節（平衡点の安定性）])[
  #strong[(1)]　$U' = -f$ なので $U'_"eff" = -f(r) - L^2 \/ (m r^3)$ で、もう1回微分すると
  $ U''_"eff" (r) = -f'(r) + (3 L^2) / (m r^4) $
  です。円軌道は $U'_"eff" (r_0) = 0$ の平衡点なので
  $ L^2 / (m r_0^3) = -f(r_0) = c / r_0^n, quad (3 L^2) / (m r_0^4) = (3 c) / r_0^(n + 1) $
  です。$f'(r) = n c \/ r^(n + 1)$ なので
  $ U''_"eff" (r_0) = -(n c) / r_0^(n + 1) + (3 c) / r_0^(n + 1) = ((3 - n) c) / r_0^(n + 1) $
  です。安定なのは $U''_"eff" (r_0) > 0$、つまり $n < 3$ のときです。

  #strong[(2)]　距離が振動する角振動数 $omega_r$ と、円軌道を回る角速度 $omega_phi$ は
  $ omega_r^2 = (U''_"eff" (r_0)) / m = ((3 - n) c) / (m r_0^(n + 1)), quad omega_phi^2 = L^2 / (m^2 r_0^4) = c / (m r_0^(n + 1)) $
  なので、$omega_r \/ omega_phi = sqrt(3 - n)$ です。$n = 1.98$ では $omega_r \/ omega_phi = sqrt(1.02) approx 1.010$ で、$omega_r > omega_phi$ です。$r$ は1周しきる前に最も小さくなるので、近点の向きは、回る向きと逆向きに動きます。1周あたりの角は
  $ Delta = 2 pi (omega_phi / omega_r - 1) = 2 pi (1 / sqrt(1.02) - 1) approx -0.062 "rad" $
  で、回る向きと逆向きに約 $3.5 degree$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　万有引力は $n = 2$ で、$omega_r = omega_phi$ です。$r$ が最も小さくなってから、次に最も小さくなるまでのあいだに、物体はちょうど1周（$2 pi$）回るので、近点はいつも同じ向きにあります。そのため、軌道は1周でもとの点に戻る閉じた曲線（円に近い楕円）になります。
  ]
]
