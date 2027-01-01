#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 解答3 (3) の図：U = q²/2 − q³/3（m = k = a = 1 の単位）の相空間の軌道。p = ±√(2(E − U))。
// 安定な点 (0, 0) を囲む閉じた軌道 E = 0.04、0.10（青）、セパラトリクス E = 1/6（赤）、
// それより大きい E = 0.30（緑）。E < 1/6 では、q > 1 の側に、遠くから来て引き返す軌道（青）もある。
// 回り点：E = 0.04 は −0.261、0.319、1.442、E = 0.10 は −0.398、0.567、1.331、E = 0.30 の左は −0.647（check_v14.py）。
#let fig-ans-t3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 1.9
  let st = (paint: c.sub, thickness: 0.5pt)
  let U(x) = x * x / 2 - x * x * x / 3
  let pp(E, x) = calc.sqrt(calc.max(0, 2 * (E - U(x))))
  line((-0.85 * sx, 0), (2.05 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.32 * sy), (0, 1.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.1 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 1.45 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  // 回り点のあいだを、回り点の近くで点が細かくなるように描く
  let branch(E, a, b, col, w: 0.9pt) = {
    for sgn in (1, -1) {
      curve(u => {
        let x = a + (b - a) * (1 - calc.cos(u)) / 2
        (x * sx, sgn * pp(E, x) * sy)
      }, 0, calc.pi, n: 90, stroke: (paint: col, thickness: w))
    }
  }
  // 右へ遠ざかる枝（回り点 a から q = 1.9 まで）
  let tail(E, a, col, w: 0.9pt) = {
    for sgn in (1, -1) {
      curve(u => {
        let x = a + (1.9 - a) * (1 - calc.cos(u / 2))
        (x * sx, sgn * pp(E, x) * sy)
      }, 0, calc.pi, n: 90, stroke: (paint: col, thickness: w))
    }
  }
  branch(0.04, -0.2610, 0.3187, c.blue)
  branch(0.10, -0.3976, 0.5671, c.blue)
  tail(0.04, 1.4423, c.blue)
  tail(0.10, 1.3305, c.blue)
  // セパラトリクス：−1/2 から 1 の輪と、1 から右への枝
  branch(1 / 6, -0.5, 1.0, c.red, w: 1.1pt)
  for sgn in (1, -1) {
    curve(x => (x * sx, sgn * pp(1 / 6, x) * sy), 1.0, 1.9, n: 60, stroke: (paint: c.red, thickness: 1.1pt))
  }
  // E = 0.30：左の回り点から右へ
  tail(0.30, -0.6474, c.green)
  // つり合いの点
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((1.0 * sx, 0), radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.6pt))
})

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [ルジャンドル変換を計算し、傾きが元の変数に戻ることと、2回の変換で元の関数に戻ることを確かめること。一部の変数だけを取りかえたとき、取りかえない変数の偏微分の符号が変わることを確かめること。], back: [第1節（ステップ1〜6、定義と定理、確認問題1.1・1.3）])[
  #strong[(1)]　$f'(v) = v (1 - v^2)^(-1 \/ 2)$ です。積の微分で
  $ f''(v) = (1 - v^2)^(-1 \/ 2) + v^2 (1 - v^2)^(-3 \/ 2) = (1 - v^2)^(-3 \/ 2) > 0 $
  です。$p = v \/ sqrt(1 - v^2)$ を2乗して $v$ について解くと、$v^2 = p^2 \/ (1 + p^2)$ で、$v$ と $p$ は同じ符号なので
  $ v = p / sqrt(1 + p^2), quad sqrt(1 - v^2) = 1 / sqrt(1 + p^2) $
  です。これを入れると
  $ g(p) = p v + sqrt(1 - v^2) = p^2 / sqrt(1 + p^2) + 1 / sqrt(1 + p^2) = sqrt(1 + p^2) $
  です。

  #strong[(2)]　$g'(p) = p \/ sqrt(1 + p^2) = v$ です。$g''(p) = (1 + p^2)^(-3 \/ 2) > 0$ なので、$g$ もルジャンドル変換できます。新しい変数は $g$ の傾き $g'(p) = v$ で、$p = v \/ sqrt(1 - v^2)$ と $sqrt(1 + p^2) = 1 \/ sqrt(1 - v^2)$ を入れると
  $ v p - g(p) = v^2 / sqrt(1 - v^2) - 1 / sqrt(1 - v^2) = -sqrt(1 - v^2) = f(v) $
  で、元に戻ります。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$p = partial F \/ partial x = x \/ y$ なので $x = p y$ です（$partial^2 F \/ partial x^2 = 1 \/ y > 0$）。
  $ G(p, y) = p dot p y - (p^2 y^2) / (2 y) - y = 1 / 2 p^2 y - y $
  です。$p$ を止めて $y$ で微分すると $partial G \/ partial y = p^2 \/ 2 - 1$ です。一方、$x$ を止めて $y$ で微分すると、$partial F \/ partial y = -x^2 \/ (2 y^2) + 1 = -p^2 \/ 2 + 1$ なので、$partial G \/ partial y = -partial F \/ partial y$ です。

  (1) の関数の $v$ を $v \/ c$ に置きかえて $m c^2$ をかけた $-m c^2 sqrt(1 - v^2 \/ c^2)$ を、同じようにルジャンドル変換すると $sqrt(p^2 c^2 + m^2 c^4)$ になります。これは、光の速さ $c$ に近い速さで動く物体の、エネルギーと運動量の関係です（第30巻第3節「静止エネルギー」）。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [ラグランジアンをルジャンドル変換してハミルトニアンを作り、正準方程式から保存量を読むこと。保存される運動量を定数として入れて自由度を減らし、有効ポテンシャルのつり合いと、そのまわりの小さな振動を調べること。], back: [第2節（ステップ1〜6、定義と定理、確認問題2.3）、第3節（ステップ7、定理「1自由度のつり合いの点」）、第12巻第7節（解説例「球面振り子の円錐振り子」）])[
  #strong[(1)]　速さの2乗は、おもりの位置 $(ell sin theta cos phi, ell sin theta sin phi, -ell cos theta)$ を時間で微分して、2乗の和をとったものです。高さは $-ell cos theta$ なので
  $ L = 1 / 2 m ell^2 (dot(theta)^2 + sin^2 theta thin dot(phi)^2) + m g ell cos theta $
  です。$p_theta = m ell^2 dot(theta)$、$p_phi = m ell^2 sin^2 theta thin dot(phi)$ で、$H = p_theta dot(theta) + p_phi dot(phi) - L$ を $p$ で書くと
  $ H = (p_theta^2) / (2 m ell^2) + (p_phi^2) / (2 m ell^2 sin^2 theta) - m g ell cos theta $
  です。

  #strong[(2)]　正準方程式は
  $ dot(theta) = (p_theta) / (m ell^2), quad dot(phi) = (p_phi) / (m ell^2 sin^2 theta), quad dot(p)_theta = (p_phi^2 cos theta) / (m ell^2 sin^3 theta) - m g ell sin theta, quad dot(p)_phi = 0 $
  です。$H$ は $phi$ を含まないので、$p_phi$（鉛直な軸のまわりの角運動量）が一定です。$H$ は時刻を含まないので、$upright(d) H \/ upright(d) t = partial H \/ partial t = 0$ で、$H$（力学的エネルギー）が一定です。

  #strong[(3)]　$p_phi$ を定数として入れると
  $ H = (p_theta^2) / (2 m ell^2) + U_"eff" (theta), quad U_"eff" (theta) = (p_phi^2) / (2 m ell^2 sin^2 theta) - m g ell cos theta $
  です。$theta = theta_0$ のままなら $dot(p)_theta = 0$ なので、$U'_"eff" (theta_0) = 0$ です。
  $ U'_"eff" (theta) = -(p_phi^2 cos theta) / (m ell^2 sin^3 theta) + m g ell sin theta $
  を0とおいて
  $ p_phi^2 = (m^2 g ell^3 sin^4 theta_0) / (cos theta_0) $
  です。正の向きに回るので $p_phi=m sin^2 theta_0 sqrt(g ell^3 \/ cos theta_0)$ です。$dot(phi) = p_phi \/ (m ell^2 sin^2 theta_0)$ に戻すと、$dot(phi)^2 = g \/ (ell cos theta_0)$、つまり
  $ dot(phi) = sqrt(g / (ell cos theta_0)) $
  です。数値では $ell cos theta_0 = 0.25$~m なので
  $ dot(phi) = sqrt(9.8 / 0.25) approx 6.26 "rad/s", quad (2 pi) / 6.26 approx 1.0 "s" $
  で、1回転の時間は約 1.0 s です。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$U'_"eff"$ をもう1回微分すると
  $ U''_"eff" (theta) = (p_phi^2 (sin^2 theta + 3 cos^2 theta)) / (m ell^2 sin^4 theta) + m g ell cos theta $
  です。$theta_0$ で (3) の $p_phi^2$ を入れると
  $ U''_"eff" (theta_0) = m g ell ((sin^2 theta_0 + 3 cos^2 theta_0) / (cos theta_0) + cos theta_0) = m g ell (1 + 3 cos^2 theta_0) / (cos theta_0) $
  で、正なので安定です。$theta$ の運動の「質量」にあたる係数は $m ell^2$ なので、振動の角振動数は
  $ omega_theta = sqrt((U''_"eff" (theta_0)) / (m ell^2)) = sqrt(g / ell dot (1 + 3 cos^2 theta_0) / (cos theta_0)) = sqrt(19.6 times 3.5) approx 8.3 "rad/s" $
  です。回転の角速度 $6.26$~rad/s の $sqrt(1 + 3 cos^2 theta_0) = sqrt(1.75) approx 1.32$ 倍で、傾きの揺れは、1回転より短い周期でくり返します。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [相空間のつり合いの点を見つけ、まわりの軌道の形から安定性を判定すること。セパラトリクスを求めて、相空間の軌道の全体を描き、運動の種類の境目を読むこと。], back: [第3節（ステップ3・5・7、定義と定理、確認問題3.3）])[
  #strong[(1)]　$H = p^2 \/ (2 m) + (1 \/ 2) k q^2 - k q^3 \/ (3 a)$ です。正準方程式 $dot(q) = p \/ m$、$dot(p) = -U'(q)$ がどちらも0になるのは、$p = 0$ で
  $ U'(q) = k q - (k q^2) / a = k q (1 - q / a) = 0 $
  の点なので、$(0, 0)$ と $(a, 0)$ です。

  #strong[(2)]　$U''(q) = k - 2 k q \/ a$ です。$(0, 0)$ では $U'' = k > 0$ で、$H approx p^2 \/ (2 m) + (1 \/ 2) k q^2$ なので、近くの軌道は原点を囲む楕円です。点は離れていかないので、安定です。

  $(a, 0)$ では $U(a) = k a^2 \/ 6$、$U'' = -k$ です。$xi = q - a$ とおくと
  $ H approx (k a^2) / 6 + p^2 / (2 m) - 1 / 2 k xi^2 $
  で、近くの軌道は、$p^2 \/ (2 m) - (1 \/ 2) k xi^2$ が一定の曲線（双曲線）です。点はつり合いの点から離れていくので、不安定です。

  #strong[(3)]　不安定な点 $(a, 0)$ では $H = U(a) = k a^2 \/ 6$ です。$p = 0$ となるのは $U(q) = k a^2 \/ 6$ の点で、$x = q \/ a$ とおいて両辺に $6 \/ (k a^2)$ をかけると
  $ 3 x^2 - 2 x^3 = 1, quad 2 x^3 - 3 x^2 + 1 = (x - 1)^2 (2 x + 1) = 0 $
  から、$q = a$（不安定な点そのもの）と $q = -a \/ 2$ です。セパラトリクスは、$q = -a \/ 2$ から $q = a$ までの輪と、$q = a$ から右へのびる2本の枝からなります。輪や枝の上から不安定な点へ向かっても、有限の時間では届きません。点そのものは静止した解です。

  #colbreak()
  #strong[到達テスト 3　解答の続き]

  #align(center, fig-ans-t3)

  図は $m = k = a = 1$ の単位で描いたもので、黒い点が安定な点、白い丸が不安定な点、赤がセパラトリクスです。

  点は、$p > 0$ の側では右へ、$p < 0$ の側では左へ動きます。輪の内側の軌道（青）は原点を囲んで往復します。

  輪の外で $H < k a^2 \/ 6$ の軌道は、右の遠くから来て、山を越えられずに引き返します（右の青）。$H > k a^2 \/ 6$ の軌道（緑）は、右の遠くから来て山を越え、左で引き返し、また山を越えて右の遠くへ去ります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$U(0) = 0$ なので $H = (1 \/ 2) m v_0^2$ です。山の高さ $k a^2 \/ 6$ を越えれば戻ってこないので
  $ 1 / 2 m v_0^2 > (k a^2) / 6, quad v_0 > a sqrt(k / (3 m)) $
  です。左向きに打ち出しても、$q < 0$ では左へ行くほど $U$ がどこまでも大きくなるので、必ず引き返し、同じ速さで原点を通って右へ進みます。

  したがって、条件は打ち出す向きによりません。$v_0 = a sqrt(k \/ (3 m))$ ちょうどなら、セパラトリクスの上で $q = a$ に近づき続け、たどり着きません。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [回転対称なラグランジアンから、ネーターの定理で角運動量の保存を導くこと。ハミルトン形式に書き直し、ポアソン括弧で保存を確かめ、生成子が回転を生み出すことと、ポアソンの定理を使うこと。], back: [第4節（ステップ1〜7、定義と2つの定理、確認問題4.3）、第9節（ステップ2・4〜7、定義と2つの定理、確認問題9.2）、第13巻第2節（ネーターの定理）])[
  #strong[(1)]　$L = (1 \/ 2) m (dot(x)^2 + dot(y)^2 + dot(z)^2) - (1 \/ 2) k (x^2 + y^2) - (1 \/ 2) k' z^2$ です。変換で $delta dot(x) = -epsilon dot(y)$、$delta dot(y) = epsilon dot(x)$ なので、$epsilon$ の1次では
  $ delta (dot(x)^2 + dot(y)^2) = 2 dot(x) (-epsilon dot(y)) + 2 dot(y) (epsilon dot(x)) = 0, quad delta (x^2 + y^2) = 2 x (-epsilon y) + 2 y (epsilon x) = 0 $
  で、$z$ も変わらないので、$L$ は変わりません。$delta q_j = epsilon xi_j$ と書くと $xi = (-y, x, 0)$ なので、ネーターの定理から
  $ Q = p_x (-y) + p_y x = m (x dot(y) - y dot(x)) = L_z $
  が保存されます。

  #strong[(2)]　ハミルトニアンは
  $ H = (p_x^2 + p_y^2 + p_z^2) / (2 m) + 1 / 2 k (x^2 + y^2) + 1 / 2 k' z^2 $
  です。$partial L_z \/ partial x = p_y$、$partial L_z \/ partial y = -p_x$、$partial L_z \/ partial p_x = -y$、$partial L_z \/ partial p_y = x$ で、$z$ と $p_z$ による微分は0なので
  $ {L_z, H} = p_y dot p_x / m + (-p_x) dot p_y / m - ((-y) dot k x + x dot k y) = 0 $
  です。$upright(d) L_z \/ upright(d) t = {L_z, H} = 0$ で、保存が確かめられました。

  #strong[(3)]　${x, G} = partial G \/ partial p_x$、${p_x, G} = -partial G \/ partial x$ なので、$G = L_z$ について
  $ {x, L_z} = -y, quad {y, L_z} = x, quad {p_x, L_z} = -p_y, quad {p_y, L_z} = p_x $
  です。積の規則を使うと
  $ {p_x^2 + p_y^2, L_z} = 2 p_x (-p_y) + 2 p_y p_x = 0 $
  $ {x p_x + y p_y, L_z} = (-y) p_x + x (-p_y) + x p_y + y p_x = 0 $
  で、どちらも $delta f = 0$ です。基本の括弧から、$L_z$ が生み出す変換は、位置と運動量を同じ角 $epsilon$ だけ $z$ 軸のまわりに回す回転です。

  $p_x^2 + p_y^2$ は運動量を $x y$ 平面に写したベクトルの長さの2乗、$x p_x + y p_y$ は位置と運動量を $x y$ 平面に写したベクトルどうしの内積で、どちらも回転で変わらない量なので、変化は0になります。

  #colbreak()
  #strong[到達テスト 4　解答の続き]

  #strong[(4)]　$partial L_x \/ partial y = p_z$、$partial L_x \/ partial z = -p_y$、$partial L_x \/ partial p_y = -z$、$partial L_x \/ partial p_z = y$ なので
  $ {L_x, H} = p_z dot p_y / m + (-p_y) dot p_z / m - ((-z) dot k y + y dot k' z) = (k - k') y z $
  です。$L_x$ が保存されるのは $k = k'$ のとき（ポテンシャルエネルギーが原点からの距離だけで決まるとき）です。

  $(k - k') y z$ は、力 $(-k x, -k y, -k' z)$ のトルクの $x$ 成分 $y F_z - z F_y$ と同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　同じ計算で ${L_y, H} = (k' - k) x z$ なので、$k = k'$ なら $L_x$ と $L_y$ がどちらも保存されます。${L_x, L_y}$ は、0にならない項だけを拾うと
  $ {L_x, L_y} = (partial L_x) / (partial z) (partial L_y) / (partial p_z) - (partial L_x) / (partial p_z) (partial L_y) / (partial z) = (-p_y)(-x) - y p_x = L_z $
  です。ヤコビの恒等式 ${L_x, {L_y, H}} + {L_y, {H, L_x}} + {H, {L_x, L_y}} = 0$ で、前の2つの項は0なので、${H, L_z} = 0$ です（ポアソンの定理）。2つの保存量 $L_x$、$L_y$ の括弧 $L_z$ も、保存量になります。

  (2) で計算した ${L_z, H} = 0$ と合っています。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [相空間の作用の停留から正準方程式を導くこと。時刻を含む母関数から正準変換を作り、${Q, P} = 1$ で確かめ、$K = H + partial F_2 \/ partial t$ で新しいハミルトニアンを求めて、運動を解くこと。], back: [第5節（ステップ1・3・5・6、定義と定理、確認問題5.1・5.3）、第4節（定理「量の時間変化」）])[
  #strong[(1)]　$delta q = epsilon eta(t)$（$eta(t_1) = eta(t_2) = 0$）、$delta p = epsilon zeta(t)$ とずらすと、$epsilon$ の1次の変化は
  $ epsilon integral_(t_1)^(t_2) (zeta dot(q) + p dot(eta) - (partial H) / (partial q) eta - (partial H) / (partial p) zeta) dif t $
  です。$p dot(eta)$ を部分積分すると、両端で $eta = 0$ なので $-dot(p) eta$ になり
  $ epsilon integral_(t_1)^(t_2) (zeta (dot(q) - (partial H) / (partial p)) - eta (dot(p) + (partial H) / (partial q))) dif t $
  です。これがどんな $eta$、$zeta$ でも0になるには、$dot(q) = partial H \/ partial p$、$dot(p) = -partial H \/ partial q$ でなければなりません。$p$ の時間微分は作用に入っていないので、$p$ のずれには両端の条件が要りません。

  #strong[(2)]　$p = partial F_2 \/ partial q = P$、$Q = partial F_2 \/ partial P = q - P t \/ m$ なので
  $ Q = q - (p t) / m, quad P = p $
  です。括弧を計算すると
  $ {Q, P} = (partial Q) / (partial q) (partial P) / (partial p) - (partial Q) / (partial p) (partial P) / (partial q) = 1 dot 1 - (-t / m) dot 0 = 1 $
  です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　$K = H + partial F_2 \/ partial t = P^2 \/ (2 m) - P^2 \/ (2 m) = 0$ です。正準方程式から $dot(Q) = dot(P) = 0$ で、$Q$ と $P$ は一定です。$P = p$ は運動量です。自由な物体は $q = q(0) + p t \/ m$ と動くので、$Q = q(0)$ は時刻0の位置です。また
  $ (upright(d) Q) / (upright(d) t) = {Q, H} + (partial Q) / (partial t) = (1 dot p / m - (-t / m) dot 0) - p / m = 0 $
  でも確かめられます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$q = Q + P t \/ m$、$p = P$ を入れ、$partial F_2 \/ partial t = -P^2 \/ (2 m)$ を足すと
  $ K = P^2 / (2 m) + m g (Q + (P t) / m) - P^2 / (2 m) = m g Q + g P t $
  です。正準方程式は $dot(Q) = partial K \/ partial P = g t$、$dot(P) = -partial K \/ partial Q = -m g$ です。時刻0で $Q = q_0$、$P = p_0$ なので、$P = p_0 - m g t$、$Q = q_0 + (1 \/ 2) g t^2$ です。したがって
  $ q = Q + (P t) / m = q_0 + (p_0) / m t - 1 / 2 g t^2 $
  で、放物運動の式です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [相空間の点の集まりが運ばれるようすを、写像で具体的に求め、面積が保たれることを確かめること。短い時間の写像のヤコビアンからリウヴィルの定理の要を示し、抵抗の有無で面積と密度の変化を比べること。], back: [第6節（ステップ1〜3・5〜7、定理、確認問題6.1〜6.3）])[
  #strong[(1)]　正準方程式 $dot(q) = p \/ m$、$dot(p) = -m omega^2 q$ の、時刻0に $(q_0, p_0)$ から出発する解は
  $ q = q_0 cos omega t + (p_0) / (m omega) sin omega t, quad p = -m omega q_0 sin omega t + p_0 cos omega t $
  です。$omega t = pi \/ 2$ では $q = p_0 \/ (m omega)$、$p = -m omega q_0$ なので、粒子は
  $ abs(q) <= b / (m omega), quad abs(p) <= m omega a $
  の長方形に散らばります。面積は $(2 b \/ (m omega)) (2 m omega a) = 4 a b$ で、時刻0の $2 a dot 2 b = 4 a b$ と同じです。

  #strong[(2)]　$b \/ (m omega) < a$、つまり $omega > b \/ (m a)$ にします。そのとき運動量の広がり $2 m omega a$ は、$2 b$ より大きくなります。面積 $4 a b$ が変わらないので、位置の広がりを小さくすると、運動量の広がりが大きくなります。

  #strong[(3)]　短い時間 $epsilon$ のあいだ、$q' = q + epsilon thin partial H \/ partial p$、$p' = p - epsilon thin partial H \/ partial q$ です（右辺の偏微分は、その時刻の $(q, p)$ での値）。ヤコビアンは
  $ (1 + epsilon (partial^2 H) / (partial q partial p))(1 - epsilon (partial^2 H) / (partial p partial q)) + epsilon^2 (partial^2 H) / (partial p^2) (partial^2 H) / (partial q^2) $
  で、偏微分の順序を入れかえても同じなので、$epsilon$ の1次の項は消え、$1 + epsilon^2 (dots.c)$ です。$t$ は偏微分では止めておく数なので、$H$ が時刻を含んでも同じです。

  抵抗があると $p' = p - epsilon (partial H \/ partial q + gamma p)$ なので、$partial p' \/ partial p = 1 - epsilon (partial^2 H \/ partial p partial q + gamma)$ になり、ヤコビアンは $1 - gamma epsilon + epsilon^2 (dots.c)$ です。面積は、短い時間 $epsilon$ ごとに $1 - gamma epsilon$ 倍になり、時間 $t$ では $epsilon = t \/ N$ として $(1 - gamma t \/ N)^N$ 倍で、$N$ を大きくした極限の $ee^(-gamma t)$ 倍に縮みます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　(1) の単振動では、どの部分の面積も変わらないので、粒子といっしょに動く小さな領域の中の粒子の数と面積は、どちらも変わりません。したがって、密度は軌道にそって変わりません。一方、(3) の抵抗のある運動では時間 $t$ で面積は $upright(e)^(-gamma t)$ 倍です。同じ粒子を追っているので、密度はその逆数の $upright(e)^(gamma t)$ 倍に増えます。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [循環座標を使ってハミルトン-ヤコビ方程式を1変数の式にし、$W$ を定数で微分して、軌道と運動を取り出すこと。主関数の時間変化がラグランジアンであることと、軌道が $W$ 一定の曲線に垂直であることを確かめること。], back: [第7節（ステップ2〜7、定義、図7.1、確認問題7.1・7.3）、第2節（ステップ5）])[
  #strong[(1)]　$H = p_r^2 \/ (2 m) + p_phi^2 \/ (2 m r^2)$ なので、$p_r = partial W \/ partial r$、$p_phi = partial W \/ partial phi$ を入れて
  $ 1 / (2 m) ((partial W) / (partial r))^2 + 1 / (2 m r^2) ((partial W) / (partial phi))^2 = E $
  です。$W = alpha phi + R(r)$ なら $partial W \/ partial phi = alpha$ なので、$R'^2 + alpha^2 \/ r^2 = 2 m E$ と、$r$ だけの式になります。
  $ R'(r) = sqrt(2 m E - alpha^2 / r^2) $
  です。$alpha = partial W \/ partial phi = p_phi$ は、原点のまわりの角運動量です。

  #strong[(2)]　$b = alpha \/ sqrt(2 m E)$ とおくと $R' = sqrt(2 m E) sqrt(1 - b^2 \/ r^2)$ です。積分記号下の微分で、先に $alpha$ で微分すると
  $ (partial R') / (partial alpha) = -(alpha \/ r^2) / sqrt(2 m E - alpha^2 \/ r^2) = -(b \/ r^2) / sqrt(1 - b^2 \/ r^2) = (dif) / (dif r) arcsin b / r $
  なので、$partial W \/ partial alpha = phi + arcsin(b \/ r) = beta$ です。$b \/ r = sin(beta - phi)$ から
  $ r sin(beta - phi) = b $
  です。$r cos phi = x$、$r sin phi = y$ で書くと $x sin beta - y cos beta = b$ で、原点からの距離が $b$ の直線です。$alpha = sqrt(2 m E) thin b$ は、運動量の大きさに、原点から直線までの距離をかけたものです。

  #colbreak()
  #strong[到達テスト 7　解答の続き]

  #strong[(3)]　同じように先に $E$ で微分すると
  $ (partial R') / (partial E) = m / sqrt(2 m E - alpha^2 \/ r^2) = (m r) / sqrt(2 m E r^2 - alpha^2) = (dif) / (dif r) sqrt(2 m E r^2 - alpha^2) / (2 E) $
  なので、$sqrt(2 m E r^2 - alpha^2) \/ (2 E) = t + beta'$ です。遠ざかる部分なので $t+beta'>0$ を保って2乗し、 $r^2$ について解くと、$v = sqrt(2 E \/ m)$ として
  $ r^2 = b^2 + v^2 (t + beta')^2 $
  です。直線の上を速さ $v$ で動く物体の原点からの距離は、直線の足（原点にいちばん近い点）からの道のり $v (t + beta')$ と $b$ による三平方の定理の形で、一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$S = W - E t$ を実際の運動にそって微分すると
  $ (upright(d) S) / (upright(d) t) = (partial S) / (partial t) + (partial S) / (partial r) dot(r) + (partial S) / (partial phi) dot(phi) = -E + p_r dot(r) + p_phi dot(phi) $
  です。$dot(r) = p_r \/ m$、$dot(phi) = p_phi \/ (m r^2)$ なので、$p_r dot(r) + p_phi dot(phi) = 2 E$ で、$upright(d) S \/ upright(d) t = E$ です。力がないので $E$ は運動エネルギーで、ラグランジアンに等しくなります。

  また、$r$ と $phi$ を少し動かしたときの $W$ の変化は
  $ dif W = R' dif r + alpha dif phi = m dot(r) dif r + m (r dot(phi)) (r dif phi) $
  です。$dot(r)$ と $r dot(phi)$ は、速度の、原点から遠ざかる向きと回る向きの成分で、$dif r$ と $r dif phi$ は、小さな移動の同じ向きの成分なので、$dif W$ は運動量と移動の内積です。

  $W$ 一定の曲線にそって動くと $dif W = 0$ なので、運動量、つまり軌道の向きは、その曲線に垂直です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [作用変数を相空間の軌道が囲む面積として計算し、$T = upright(d) J \/ upright(d) E$ で周期を求めること。断熱不変量を使って、パラメータをゆっくり変えたあとの運動を求め、リウヴィルの定理とのつながりを説明すること。], back: [第8節（ステップ1〜5、2つの定義と定理、確認問題8.1〜8.3）、第6節（定理「リウヴィルの定理」）])[
  #strong[(1)]　最高点の高さは $h = E \/ (m g)$ です。上がるときは $p = sqrt(2 m (E - m g q))$、下がるときはその $-1$ 倍で、床で $p$ の符号が入れかわります。軌道が囲む面積は
  $ J = 2 integral_0^h sqrt(2 m (E - m g q)) dif q $
  です。$u = E - m g q$ とおくと $dif q = -upright(d) u \/ (m g)$ なので
  $ J = 2 / (m g) integral_0^E sqrt(2 m u) dif u = 2 / (m g) dot sqrt(2 m) dot 2 / 3 E^(3 \/ 2) = (4 sqrt(2 m)) / (3 m g) E^(3 \/ 2) $
  です。

  #strong[(2)]　$T = upright(d) J \/ upright(d) E = 2 sqrt(2 m) E^(1 \/ 2) \/ (m g) = (2 \/ g) sqrt(2 E \/ m)$ です。最高点 $h$ から落ちる時間は、$h = (1 \/ 2) g t^2$ から $sqrt(2 h \/ g) = (1 \/ g) sqrt(2 E \/ m)$ で、上がる時間も同じなので、周期はその2倍の $(2 \/ g) sqrt(2 E \/ m)$ です。一致します。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #strong[(3)]　1回のはね返り（約 0.6 s）に比べて 10 秒はゆっくりなので、$J$ はほとんど変わりません。$J$ は $E^(3 \/ 2) \/ g$ に比例するので、$E$ は $g^(2 \/ 3)$ に比例し、高さ $h = E \/ (m g)$ は $g^(-1 \/ 3)$ に比例します。したがって、あとの高さは
  $ 0.40 times 2^(-1 \/ 3) approx 0.32 "m" $
  です。周期は $T = 2 sqrt(2 h \/ g)$ なので、前と後でそれぞれ
  $ 2 sqrt((2 times 0.40) / 9.8) approx 0.57 "s", quad 2 sqrt((2 times 0.317) / 19.6) approx 0.36 "s" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　はじめの軌道と、その内側の状態をすべて集めた領域を考えます。床ではね返るのを、急に立ち上がるポテンシャルエネルギーの極限と考えると、運動は正準方程式にしたがい、リウヴィルの定理は $H$ が時刻を含んでも成り立つので、この領域の面積は $J$ のまま変わりません。領域の境目は、はじめの軌道の上にあった状態が運ばれた先で、それがほぼ1つの新しい軌道の上に並びます。したがって、新しい軌道が囲む面積、つまり新しい $J$ は、はじめの $J$ にほぼ等しくなります。
  ]
]
