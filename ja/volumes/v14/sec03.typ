#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：単振動 H = p²/(2m) + (1/2)mω²q²（m = 1、ω = 1.25 の単位）の相空間の軌道。E = 0.5、1.5、3.0 の楕円で、
// 横の半径 √(2E)/ω、縦の半径 √(2E)。状態の点は時計回りに回る。外の楕円の上に、状態の点と速度 (q̇, ṗ) の矢印を描く（文字が線に重ならないように）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.85
  let om = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.25 * s, 0), (2.75 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.75 * s), (0, 2.85 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.8 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 2.9 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  for E in (0.5, 1.5, 3.0) {
    let b = calc.sqrt(2 * E)
    let a = b / om
    curve(u => (a * calc.sin(u) * s, b * calc.cos(u) * s), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1pt))
    arr((-0.12 * s, b * s), (0.14 * s, b * s), color: c.blue, w: 1pt, s: 0.5)
    arr((0.12 * s, -b * s), (-0.14 * s, -b * s), color: c.blue, w: 1pt, s: 0.5)
  }
  let b = calc.sqrt(6.0)
  let a = b / om
  let u0 = 0.9
  let P = (a * calc.sin(u0) * s, b * calc.cos(u0) * s)
  circle(P, radius: 0.07, fill: c.orange, stroke: none)
  arr(P, (P.at(0) + 0.42 * a * calc.cos(u0) * s, P.at(1) - 0.42 * b * calc.sin(u0) * s), color: c.orange, w: 1pt)
  content((P.at(0) + 0.1, P.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.orange)[状態 $(q, p)$])
  content((P.at(0) + 0.5, P.at(1) - 0.58), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$(dot(q), dot(p))$])
})

// 図3.2：振り子 H = p²/2 − cos θ（mℓ² = 1、g/ℓ = 1 の単位）の相空間の軌道。往復（E = −0.6、−0.1、0.5。青）、
// セパラトリクス（E = 1。p = ±2cos(θ/2)。赤）、回転（E = 1.6、3.0。緑）。θ は −1.25π から 1.25π まで。
// 黒い点は安定なつり合い (0, 0)、白い丸は不安定なつり合い (±π, 0)。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.72
  let th1 = 1.25 * calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-th1 * sx - 0.2, 0), (th1 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.3 * sy), (0, 3.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((th1 * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 3.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  // 往復
  for E in (-0.6, -0.1, 0.5) {
    let tm = calc.acos(-E) / 1rad
    // 端（θ = ±tm）で縦の接線になるよう、θ = tm sin u で点を端に寄せて描く
    curve(u => (tm * calc.sin(u) * sx, calc.sqrt(calc.max(0, 2 * (E + calc.cos(tm * calc.sin(u))))) * sy), -calc.pi / 2, calc.pi / 2, n: 80, stroke: (paint: c.blue, thickness: 1pt))
    curve(u => (tm * calc.sin(u) * sx, -calc.sqrt(calc.max(0, 2 * (E + calc.cos(tm * calc.sin(u))))) * sy), -calc.pi / 2, calc.pi / 2, n: 80, stroke: (paint: c.blue, thickness: 1pt))
  }
  arr((-0.1, calc.sqrt(3) * sy), (0.14, calc.sqrt(3) * sy), color: c.blue, w: 1pt, s: 0.5)
  arr((0.1, -calc.sqrt(3) * sy), (-0.14, -calc.sqrt(3) * sy), color: c.blue, w: 1pt, s: 0.5)
  // セパラトリクス
  curve(u => (u * sx, 2 * calc.abs(calc.cos(u / 2)) * sy), -th1, th1, n: 160, stroke: (paint: c.red, thickness: 1.8pt))
  curve(u => (u * sx, -2 * calc.abs(calc.cos(u / 2)) * sy), -th1, th1, n: 160, stroke: (paint: c.red, thickness: 1.8pt))
  // 回転
  for E in (1.6, 3.0) {
    curve(u => (u * sx, calc.sqrt(2 * (E + calc.cos(u))) * sy), -th1, th1, n: 120, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
    curve(u => (u * sx, -calc.sqrt(2 * (E + calc.cos(u))) * sy), -th1, th1, n: 120, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  }
  arr((2.0 * sx, calc.sqrt(2 * (3.0 + calc.cos(2.0))) * sy), (2.35 * sx, calc.sqrt(2 * (3.0 + calc.cos(2.35))) * sy), color: c.green, w: 1pt, s: 0.5)
  arr((-2.0 * sx, -calc.sqrt(2 * (3.0 + calc.cos(2.0))) * sy), (-2.35 * sx, -calc.sqrt(2 * (3.0 + calc.cos(2.35))) * sy), color: c.green, w: 1pt, s: 0.5)
  // つり合いの点
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  for k in (-1, 1) {
    circle((k * calc.pi * sx, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  }
  // 凡例
  let ly = -3.75 * sy
  for (lx, col, w, ds, tx) in ((-2.6, c.blue, 1pt, "solid", [往復]), (-1.25, c.red, 1.8pt, "solid", [セパラトリクス]), (1.55, c.green, 1pt, "dashed", [回転])) {
    line((lx, ly), (lx + 0.45, ly), stroke: (paint: col, thickness: w, dash: ds))
    content((lx + 0.52, ly), anchor: "west", lab(size: 8pt, fill: col, tx))
  }
})

#opener(no: 3, title: [相空間], subtitle: [座標と運動量の組を、1つの点として描く])

#goals(time: [70〜90分],
  [座標と運動量の組がつくる#strong[相空間]で、状態を点として、運動を#strong[相空間の軌道]として描ける],
  [1自由度の保存系では、軌道がハミルトニアンの等高線になることを使って、単振動と振り子の軌道を描ける],
  [相空間のつり合いの点を見つけ、そのまわりの軌道の形から、安定か不安定かを判定できる],
)

#prereq[第2節（正準方程式）、第3巻第1・11節（初期条件と解のただ1つ、平衡点の安定性）、第2巻第4節（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3巻では、ばねにつながれた物体の位置を、時刻の関数としてグラフに描きました。この描き方では、運動を1つ選ぶごとに1本のグラフが要ります。

はじめの位置や速度を変えると、別のグラフを描き直すことになります。

正準方程式では、座標 $q$ と運動量 $p$ の組を決めると、その後の運動が決まります。そこで、$q$ と $p$ を座標軸にとった平面を考えると、ありうるすべての状態が平面の点になり、運動は点の動きになります。

いろいろなはじめの状態から出発した運動を1枚の図に重ねられるので、振り子が往復するのか、ぐるぐる回るのか、その境目はどこか、といった運動の全体像が一目でわかります。

この平面（自由度が多ければ高い次元の空間）を、#strong[相空間]と呼びます。統計力学でも、たくさんの粒子の状態を、相空間の点として数えます。

#recall(src: [第2節、第3巻第1・11節、第2巻第4節])[
  - 正準方程式（第2節）：$dot(q)_j = partial H \/ partial p_j$、$dot(p)_j = -partial H \/ partial q_j$ です。$H$ が時刻を含まなければ、$H$ は一定です。
  - 初期条件と解（第3巻第1節）：力が位置や速度でなめらかに決まるなら、はじめの位置と速度で、運動がただ1つに決まります。
  - 平衡点の安定性（第3巻第11節）：$m dot.double(x) = -U'(x)$ の平衡点 $x_0$（$U'(x_0) = 0$）は、$U''(x_0) > 0$ なら安定で、角振動数 $sqrt(U''(x_0) \/ m)$ で振動します。$U''(x_0) < 0$ なら不安定で、ずれは指数関数で大きくなります。
  - テイラー展開（第2巻第4節）：$U(x_0 + xi) approx U(x_0) + U'(x_0) xi + (1 \/ 2) U''(x_0) xi^2$ です。
]

#part[状態を点で表す]

#step(1, [座標と運動量の組が、状態を決める])[
  自由度 $n$ の系では、ある時刻の $q_1, dots, q_n$ と $p_1, dots, p_n$ の $2 n$ 個の数を決めると、正準方程式から、その後の運動がただ1つに決まります（$p_j$ は速度と1対1に対応するので、第3巻の「はじめの位置と速度」と同じことです）。

  この $2 n$ 個の数を、系の#strong[状態]と呼びます。

  正準方程式は、状態 $(q, p)$ ごとに、その変わる速さ $(dot(q), dot(p)) = (partial H \/ partial p, -partial H \/ partial q)$ を決めます。状態を表す点は、この速さで動いていき、1本の曲線を描きます。
]

#definition(title: [定義　相空間と相空間の軌道])[
  一般化座標と一般化運動量の組 $(q_1, dots, q_n, p_1, dots, p_n)$ を座標とする $2 n$ 次元の空間を、#strong[相空間]（phase space）と呼びます。

  系の状態は相空間の1点で表され、運動とともにその点が描く曲線を、#strong[相空間の軌道]（phase-space trajectory）と呼びます。
]

#step(2, [軌道は交わらない])[
  ここでは正準方程式の右辺がなめらかで、初期状態から運動が1つに決まるとします。$H$ が時刻を含まないとき、2本の軌道が、ある点で交わったとします。その点の状態から出発する運動は、いつその点にいても同じ1つなので、2本の軌道はその点からまったく同じ動きをし、さかのぼっても同じです。

  つまり、2本は同じ軌道です。#strong[違う軌道は交わりません]。$H$ が時刻を含むと、同じ点でも、通る時刻によってその後の動きが変わるので、軌道が交わることがあります。

  これは、座標だけの図とは違う点です。たとえば単振動では、物体は同じ位置 $q$ を、右向きと左向きの2回通ります。

  位置だけを見ると道筋が重なりますが、相空間では $p$ の符号が違う別の点なので、重なりません。
]

#step(3, [1自由度の保存系では、軌道は等高線])[
  自由度1で、$H(q, p)$ が時刻を含まないとします。$H$ は運動のあいだ一定なので、はじめの値を $E$ とすると、軌道はずっと $H(q, p) = E$ の曲線の上にあります。

  軌道は、$H$ の#strong[等高線]です。どちら向きに進むかは、$dot(q) = partial H \/ partial p$ の符号でわかります。$H = p^2 \/ (2 m) + U(q)$ なら $dot(q) = p \/ m$ なので、$p > 0$ の上半分では右向き（$q$ が増える向き）、$p < 0$ の下半分では左向きに進みます。
]

#step(4, [単振動の軌道は楕円])[
  単振動のハミルトニアン $H = p^2 \/ (2 m) + (1 \/ 2) m omega^2 q^2$ の等高線 $H = E$ を調べます。$E=0$ では原点の1点です。$E>0$ とし、両辺を $E$ で割ると
  $ q^2 / (2 E \/ (m omega^2)) + p^2 / (2 m E) = 1 $
  で、横の半径 $sqrt(2 E \/ (m omega^2))$、縦の半径 $sqrt(2 m E)$ の楕円です（図3.1）。上半分で右向きに進むので、点は時計回りに回り、1周する時間が周期 $2 pi \/ omega$ です。楕円の面積は、半径の積に $pi$ をかけて
  $ pi sqrt((2 E) / (m omega^2)) sqrt(2 m E) = (2 pi E) / omega $
  で、エネルギーに比例します。この面積は、第8節で大切な役目をします。
]

#zu("3.1", fig31, [単振動の相空間の軌道（$m = 1$、$omega = 1.25$ の単位で、$E = 0.5$、$1.5$、$3.0$）。軌道は楕円で、状態の点（橙）は時計回りに回る。橙の矢印は、その点での $(dot(q), dot(p))$。])

#part[振り子の相空間]

#step(5, [往復と回転と、その境目])[
  真上で静止する場合や回転も考えます。糸は途中でたるむことがあるので、おもりは軽い棒で支えます。

  振り子のハミルトニアンは、第2節の確認問題2.1で求めた次の式です。
  $ H = p^2 / (2 m ell^2) - m g ell cos theta $
  等高線 $H = E$ を、$p$ について解くと
  $ p = plus.minus sqrt(2 m ell^2 (E + m g ell cos theta)) $
  です。根号の中に注目しましょう。
  $E < -m g ell$ では、どの角度でも根号の中が負です。$E=-m g ell$ では、振り子は真下で静止します。

  - $-m g ell < E < m g ell$：$cos theta >= -E \/ (m g ell)$ の範囲だけで、軌道は $theta = 0$ を囲む閉じた曲線です。振り子は往復します。
  - $E > m g ell$：どの $theta$ でも根号の中は正で、$p$ は符号を変えません。振り子は同じ向きに回り続けます。
  - $E = m g ell$：根号の中は $2 m^2 g ell^3 (1 + cos theta) = 4 m^2 g ell^3 cos^2 (theta \/ 2)$ なので
  $ p = plus.minus 2 m ell sqrt(g ell) cos(theta / 2) $
  です。この境目の曲線を#strong[セパラトリクス]（separatrix）と呼びます。
]

#zu("3.2", fig32, [振り子の相空間の軌道（$m ell^2 = 1$、$g \/ ell = 1$ の単位。横軸は $-1.25 pi$ から $1.25 pi$ まで）。青は往復、緑は回転、赤はその境目のセパラトリクス。原点の黒い点は安定なつり合い、$theta = plus.minus pi$ の白い丸は不安定なつり合い（振り子が真上で止まった状態）。])

#step(6, [角は $2 pi$ ごとに同じ状態])[
  振り子では、$theta$ と $theta + 2 pi$ は同じ向きなので、同じ状態です。図3.2は、横に $2 pi$ ずらすと同じ図がくり返されます。

  $theta = -pi$ と $theta = pi$ の縦の線を貼り合わせた筒の上に軌道を描くと、回転の軌道は筒をひと回りする閉じた曲線になります。
]

#part[つり合いの点]

#step(7, [つり合いの点では、点が動かない])[
  $dot(q) = partial H \/ partial p = 0$ と $dot(p) = -partial H \/ partial q = 0$ が同時に成り立つ点では、状態は変わりません。これが、相空間の#strong[つり合いの点]です。

  $H = p^2 \/ (2 m) + U(q)$ なら、$p = 0$ で、$U'(q_0) = 0$ を満たす点です。

  つり合いの点 $(q_0, 0)$ のまわりで、$q = q_0 + xi$ とし、$U$ を2次までテイラー展開すると
  $ H approx U(q_0) + p^2 / (2 m) + 1 / 2 U''(q_0) xi^2 $
  です。
  - $U''(q_0) > 0$：等高線は、つり合いの点を囲む小さな楕円で、点は離れていきません。安定で、角振動数はステップ4と同じく $sqrt(U''(q_0) \/ m)$ です。
  - $U''(q_0) < 0$：等高線は、$p^2 \/ (2 m) - (1 \/ 2) |U''(q_0)| xi^2$ が一定の双曲線です。ほとんどの点は近くを通りすぎて離れていき、不安定です。
]

#theorem(title: [1自由度のつり合いの点])[
  自由度1で、ハミルトニアンが次の形の系を考えます。
  $ H = p^2 / (2 m) + U(q) $
  相空間のつり合いの点は、$U'(q_0) = 0$ を満たす点 $(q_0, 0)$ です。
  - $U''(q_0) > 0$ なら、近くの軌道は点を囲むほぼ楕円で、つり合いは安定です。
  - $U''(q_0) < 0$ なら、近くの軌道はほぼ双曲線で、つり合いは不安定です。
]

#step(8, [振り子のつり合いの点])[
  振り子では $U = -m g ell cos theta$ で、$U' = m g ell sin theta$ が0になるのは、$theta = 0$ と $theta = plus.minus pi$ です（定理の形の $m$ の席には、$m ell^2$ が入ります）。

  2階微分 $U'' = m g ell cos theta$ は、真下（$theta = 0$）で正なので、真下は安定で、近くの軌道はほぼ楕円です。真上（$theta = plus.minus pi$）では負なので、真上は不安定です。

  セパラトリクスは、不安定なつり合いの点 $(plus.minus pi, 0)$ を結んでいます（図3.2）。セパラトリクスの上を進む点は、真上の状態に近づき続けますが、近づくほど遅くなり（ずれ $xi$ が指数関数で小さくなるので）、有限の時間ではたどり着きません。

  赤い線が $(plus.minus pi, 0)$ で交わって見えても、つり合いの点はそれだけで1つの軌道（動かない状態）なので、ステップ2と矛盾しません。
]

#readeq[
  - #strong[意味]：セパラトリクスの式（ステップ5）は、往復と回転の境目です。真下での $|p|$ は、真上に限りなく近づき、有限の時間では届かない境目の値です。
  - #strong[符号]：$p > 0$ の枝では $theta$ が増え、$p < 0$ の枝では $theta$ が減ります。
  - #strong[単位]：$m ell sqrt(g ell)$ の単位は kg·m²/s で、角運動量 $p$ と同じです。
  - #strong[確かめ]：真下では $p^2 \/ (2 m ell^2) = 2 m g ell$ で、高さ $2 ell$ を登るエネルギーです。
]

#misread[
  「相空間の軌道は、物体が空間で描く道筋」は誤りです。単振動の物体は直線の上を往復するだけですが、相空間の軌道は楕円です。

  相空間の軌道は、位置と運動量の組の動きを描いたもので、物体の道筋ではありません。
]

#stuck[
  #qa(
    [セパラトリクスの上の振り子は、結局どうなるのですか。],
    [真上に向かって、どんどん遅くなりながら近づき続けます。ステップ7の近似では、真上の近くで $dot.double(xi) = (g \/ ell) xi$ なので、$xi$ は $ee^(-sqrt(g \/ ell) thin t)$ のように小さくなり、0にはなりません。現実には、わずかなずれで、往復か回転のどちらかになります。],
  )
]

#summary[状態は相空間の点、運動は軌道で、$H$ が時刻を含まなければ交わりません。\ 1自由度の保存系の軌道は $H$ の等高線で、形から安定性がわかります。]

#exercise("E3-0", [谷の底が平らなとき],kind:[例題])[
$H=p^2 \/ (2m)+k q^4$（$m,k>0$）とします。原点 $(q,p)=(0,0)$ ではポテンシャルエネルギーの2階微分も0です。エネルギーが小さい正の値 $E$ のとき、$|q|$ と $|p|$ の上限を求め、原点が安定か判断してください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  質量 $m = 0.50$~kg の物体が、ばね定数 $k = 2.0$~N/m のばねにつながれ、$E = 0.25$~J で振動しています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　相空間の軌道の、$q$ の向きの半径と $p$ の向きの半径を求めなさい。],
    [(2)　軌道が囲む面積を求め、$2 pi E \/ omega$ と一致することを確かめなさい。],
    [(3)　点が軌道を1周する向きと、かかる時間を答えなさい。],
  )
]

#exercise("s3.2", [3.2])[
  長さ $ell = 1.0$~m、おもりの質量 $m = 0.20$~kg の振り子を考えます（$g = 9.8$~m/s²）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　セパラトリクスの上で、最下点（$theta = 0$）での $p$ の大きさと、おもりの速さを求めなさい。],
    [(2)　状態 $(theta, p) = (0, 1.5 "kg" dot "m"^2"/s")$ から出発する運動は、往復ですか、回転ですか。],
  )
]

#exercise("s3.3", [3.3])[
  ポテンシャルエネルギー $U(q) = -(1 \/ 2) a q^2 + (1 \/ 4) b q^4$（$a$、$b$ は正の定数）のもとで動く、質量 $m$ の物体を考えます（$H = p^2 \/ (2 m) + U(q)$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　相空間のつり合いの点をすべて求め、安定か不安定かを答えなさい。],
    [(2)　不安定なつり合いの点での $H$ を求め、同じ $H$ の値をもつ点全体のうち $p = 0$ となる $q$ を求めなさい。],
    [(3)　安定なつり合いの点のまわりの、小さな振動の角振動数を求めなさい。],
  )
]

#deepdive[
  自由度2の系の相空間は4次元で、図に描けません。そこで、軌道がある面を横切るたびに点を打った「ポアンカレ断面」を見ると、規則正しい運動とカオス的な運動の違いが見えます（第61巻第8節「ハミルトン系のカオス」）。

  相空間の流れとして運動を見る見方は、一般の微分方程式にも広がります（第61巻第1節「力学系」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([状態を相空間の点、運動を軌道として描ける], [ステップ1・2、相空間の定義、よくある誤解、確認問題3.1(3)・3.2(2)]),
  ([軌道が $H$ の等高線になることを使って、単振動と振り子の軌道を描ける], [ステップ3〜6、図3.1・3.2、確認問題3.1・3.2]),
  ([つり合いの点を見つけ、安定か不安定かを判定できる], [ステップ7・8、定理「1自由度のつり合いの点」、手が止まりやすいところ、確認問題3.3]),
)

#nextsec([第4節　ポアソン括弧])[
  相空間の上の量（$q$ と $p$ の関数）は、運動とともに変わります。次の節では、どんな量でも、その変わり方を $H$ との「括弧」で書く方法（ポアソン括弧）を作り、保存量を見つける新しい道具にします。
]
]
