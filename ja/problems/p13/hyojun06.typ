#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節 ステップ7と確認問題8.2(1) は、物体から見た角速度ベクトルの首振り。ここは空間から見た動きを、角運動量の向きを z 軸にとったオイラー角で求め、それを使って空中のひねりの回数を見積もる。

// 図1：正面から見た選手。角運動量 L は右向き（z 軸）。(a) 体の軸が L に垂直。(b) 腕を逆向きに動かして、体の軸を傾けたとき（傾きは大げさに 14°）
#let fig-diver = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let person(ox, tilt, arm) = group({
    translate((ox, 0))
    rotate(-tilt)
    // 脚・胴・頭
    line((-0.1, -1.55), (-0.1, -0.35), stroke: (paint: c.ink, thickness: 2.2pt, cap: "round"))
    line((0.1, -1.55), (0.1, -0.35), stroke: (paint: c.ink, thickness: 2.2pt, cap: "round"))
    rect((-0.2, -0.4), (0.2, 0.62), radius: 0.1, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
    circle((0, 0.85), radius: 0.18, fill: white, stroke: (paint: c.ink, thickness: 1.0pt))
    // 腕（肩から。arm は反時計回りに動かした角）
    let ra = 0.75
    line((0.2, 0.5), (0.2 + ra * calc.cos(arm), 0.5 + ra * calc.sin(arm)), stroke: (paint: c.ink, thickness: 1.8pt, cap: "round"))
    line((-0.2, 0.5), (-0.2 - ra * calc.cos(arm), 0.5 - ra * calc.sin(arm)), stroke: (paint: c.ink, thickness: 1.8pt, cap: "round"))
    // 体の軸 e3
    line((0, 1.03), (0, 1.65), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  })
  let el(ox) = {
    arr((ox + 0.32, 0), (ox + 2.1, 0), color: c.green, w: 1.4pt)
    content((ox + 2.18, 0), anchor: "west", lab(fill: c.green)[$bold(L)$（$z$ 軸）])
  }
  person(0, 0deg, 0deg)
  el(0)
  content((0.12, 1.62), anchor: "west", lab(fill: c.blue)[$bold(e)_3$])
  content((0.4, -1.95), anchor: "north", lab(size: 8.5pt)[(a) 体の軸が $bold(L)$ に垂直])
  // (b)
  let ox = 5.6
  line((ox, -1.75), (ox, 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  person(ox, 14deg, 55deg)
  el(ox)
  content((ox + 1.7 * calc.sin(14deg) + 0.1, 1.62), anchor: "west", lab(fill: c.blue)[$bold(e)_3$])
  line(..range(0, 9).map(i => { let q = 14deg * i / 8; (ox + 1.3 * calc.sin(q), 1.3 * calc.cos(q)) }), stroke: (paint: c.red, thickness: 0.8pt))
  content((ox - 0.08, 1.45), anchor: "east", lab(fill: c.red)[$delta$])
  content((ox + 0.4, -1.95), anchor: "north", lab(size: 8.5pt)[(b) 腕を逆向きに動かし、軸が傾く])
})

#problem([6], level: "hyojun", title: [空中のひねりは、どこから来るのか], fuda: "13-6, 13-7, 13-8", time: [40分], types: ([見積もり], [説明]))[
  軸のまわりに対称な剛体（主慣性モーメントが $I_1 = I_2$ と $I_3$）が、トルクを受けずに、重心のまわりで回っています。角運動量 $bold(L)$ は、慣性系では向きも大きさも一定です。その向きを $z$ 軸にとり（鉛直とは限りません）、大きさを $L_0$ とします。物体の軸 $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ の向きをオイラー角 $(phi, theta, psi)$ で表すと、角速度の成分は
  $ omega_1 = dot(phi) sin theta sin psi + dot(theta) cos psi, quad omega_2 = dot(phi) sin theta cos psi - dot(theta) sin psi, quad omega_3 = dot(phi) cos theta + dot(psi) $
  で、$z$ 軸の向きの単位ベクトル $bold(e)_z$ の成分は $(sin theta sin psi, sin theta cos psi, cos theta)$ です。これらは使ってかまいません。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(L)$ の、物体の軸での成分を2通りに書いて比べ、傾き $theta$ が一定であることを示しなさい。また、$dot(phi)$ と $dot(psi)$ を、$L_0$、$theta$、$I_1$、$I_3$ で表しなさい（$sin theta != 0$ とします）。],
    [(2)　薄い円板（$I_3 = 2 I_1$）を、軸が $bold(L)$ から少しだけ傾いた状態で、回しながら投げ上げました。軸のふらつきの速さ $dot(phi)$ は、$omega_3$ のおよそ何倍ですか。また、円板から見ると、角速度ベクトルは軸のまわりを角速度 $Omega_upright(b) = (I_3 - I_1) omega_3 \/ I_1$ で回ります。$dot(psi)$ と $Omega_upright(b)$ の関係を求め、なぜそうなるかを説明しなさい。],
    [(3)　飛び込みの選手が、体の軸を $bold(L)$ に垂直にして宙返りをしています（図1(a)）。空中で左右の腕を逆向きに動かすと、体の軸が $delta = 0.10$~rad だけ傾きました（図1(b)）。そのあと腕は動かしません。選手を $I_1 \/ I_3 = 16$ の対称な剛体とみなし、腕を動かしているあいだの細かな運動と、$I_1$、$I_3$ の小さな変化は考えないとします。宙返り1回（$phi$ が $2 pi$ 増える）ごとに、選手は何回ひねりますか（$psi$ が $2 pi$ 変わると1回）。],
    [(4)　外からトルクを受けず、$bold(L)$ も変わらないのに、(3) でひねりが生まれたのはなぜですか。また、ひねりを空中で止めるには、どうすればよいですか。],
  )

  #zu([1], fig-diver, [(3) の選手を正面から見た図。角運動量 $bold(L)$ は右向き。(a) 腕を横に広げて宙返りをしている。(b) 腕を反時計回りに動かすと、体は逆向きに傾く（傾きは大きめに描いてある）。])
]
