#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節の例題・確認問題は、慣性テンソルを質量の配置から計算し、角運動量と運動エネルギーに使う。第3節 ステップ5・確認問題3.2 は、回る輪と回る棒のビーズ。ここは、慣性テンソルが、引力の中で物体の向きを決めるポテンシャルエネルギーに現れることを示し、月の向きが保たれる条件を見積もる。

// 図1：公転軌道の面を、上（公転が反時計回りに見える側）から見た図。月の形と α は大きくかいた
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 4.3
  let ps = 20deg
  let G = (R * calc.cos(ps), R * calc.sin(ps))
  let al = 28deg
  let st = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  // 軌道の一部
  arc((0, 0), start: -14deg, stop: 52deg, radius: R, anchor: "origin", stroke: (paint: c.line, thickness: 0.9pt))
  arc((0, 0), start: 41deg, stop: 52deg, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((R * calc.cos(47deg) + 0.12, R * calc.sin(47deg) + 0.05), anchor: "west", lab(size: 8.5pt, fill: c.green)[公転（角速度 $Omega$）])
  // 地球
  circle((0, 0), radius: 0.42, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content((0, 0), lab(size: 8.5pt, fill: c.blue)[$M$])
  content((0, -0.52), anchor: "north", lab(size: 8.5pt, fill: c.blue)[地球])
  // 地球と月を結ぶ線
  let ex = 1.36
  line((0.42 * calc.cos(ps), 0.42 * calc.sin(ps)), (R * ex * calc.cos(ps), R * ex * calc.sin(ps)), stroke: st)
  content((R * 0.42 * calc.cos(ps), R * 0.42 * calc.sin(ps) + 0.1), anchor: "south-east", lab(size: 8.5pt, fill: c.sub)[$bold(R)$])
  // 月：主軸1の向きは ps + al
  let d = ps + al
  let u = (calc.cos(d), calc.sin(d))
  let v = (-calc.sin(d), calc.cos(d))
  let at(a, b) = (G.at(0) + a * u.at(0) + b * v.at(0), G.at(1) + a * u.at(1) + b * v.at(1))
  curve(a => at(0.95 * calc.cos(a), 0.6 * calc.sin(a)), 0deg, 360deg, n: 80, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line((G.at(0), G.at(1)), (R * ex * calc.cos(ps), R * ex * calc.sin(ps)), stroke: st)
  line(at(-1.3, 0), at(1.55, 0), stroke: (paint: c.orange, thickness: 1pt))
  line(at(0, -0.95), at(0, 0.95), stroke: (paint: c.purple, thickness: 0.8pt))
  content(at(1.6, 0), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[主軸1])
  content(at(0, -1.0), anchor: "north-west", lab(size: 8.5pt, fill: c.purple)[主軸2])
  arc(G, start: ps, stop: d, radius: 1.28, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.35))
  let mid = ps + al / 2
  content((G.at(0) + 1.42 * calc.cos(mid), G.at(1) + 1.42 * calc.sin(mid)), anchor: "west", lab(size: 8.5pt, fill: c.red)[$alpha$])
  circle(G, radius: 0.055, fill: c.ink, stroke: none)
  content(at(-0.32, 0.2), anchor: "center", lab(size: 8.5pt)[月])
})

#problem([5], level: "hatten", title: [月の長い軸は、なぜ地球を向くのか], fuda: "13-3, 13-4, 13-7, 6-1", time: [75分], types: ([長い計算], [見積もり], [説明]))[
  月は、いつもほぼ同じ面を地球に向けています。月を、球からわずかにずれた形の剛体とみなし、その向きが引力だけで保たれるかを調べます。

  地球は質量 $M$ の球とし、その中心は動かないとします。月（質量 $m$）の重心は、地球の中心のまわりの半径 $R$ の円の上を、一定の角速度 $Omega$ で回ります。万有引力定数を $G$ とすると $Omega^2 = G M \/ R^3$ です。月の向きの変化が軌道におよぼす影響と、地球以外の天体の引力は考えません。

  月の重心のまわりの主慣性モーメントは $I_1 < I_2 < I_3$ です。主軸3は、いつも軌道の面に垂直です。主軸1が、地球と月の重心を結ぶ線となす角を、公転の向きに測って $alpha$ とします（図1）。

  #zu([1], fig1, [軌道の面を、公転が反時計回りに見える側から見た図。月の細長さと $alpha$ は大きく描いた。$bold(R)$ は地球の中心から月の重心へのベクトル。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　月の各部分の質量を $m_a$、月の重心から測った位置を $bold(r)_a$ とすると、月のポテンシャルエネルギーは $U = -sum_a G M m_a \/ abs(bold(R) + bold(r)_a)$ です。月の大きさは $R$ よりずっと小さいとして、$abs(bold(r)_a) \/ R$ の2次まで近似しなさい。$U$ のうち月の向きで変わる部分は、ある軸のまわりの慣性モーメントだけで決まります。どの軸のまわりの値かを答え、その部分を式で書きなさい。],
    [(2)　$alpha$ を一般化座標として、ラグランジュ方程式を作りなさい。$alpha$ が一定でいられる向きをすべて求め、安定かどうかを調べなさい。安定な向きのまわりの、小さな揺れの角振動数も求めなさい。また、安定な向きになる理由を、月の、地球に近い側と遠い側が受ける引力の違いから説明しなさい。],
    [(3)　$(I_2 - I_1) \/ I_3 = 2.3 times 10^(-4)$、公転の周期を 27.3 日とします。小さな揺れの周期は何日ですか。また、主軸1が地球と月を結ぶ線にそろった瞬間に、月の自転の角速度が、公転の角速度と何%より大きくずれていると、月は同じ面を地球に向け続けられなくなりますか。$sqrt(6.9) approx 2.63$ を使ってかまいません。],
  )
]
