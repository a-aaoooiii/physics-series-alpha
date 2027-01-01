#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節 ステップ5・確認問題2.4 と到達テスト2(3) は、一直線の上のすべりから転がりへの移り変わりだけ。第9節 ステップ4・確認問題9.1・9.2 の剛体球は、的が固定（9.2(1) で求めた割合 1/2 は、(4) の問題文で与える）。第5巻の確認問題2.4 は衝突の直後の向きと速さだけ。ここは、突く、転がる、動ける的に当たる、残った回転で曲がる、までを1つの場面で通し、平面の中のすべりを扱う。

// 図1：左 突く場面（横から）、右 衝突の瞬間（上から）。右は φ = 30°、b = 2R sin φ = R
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.85
  let sub = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  // 左
  line((-1.7, 0), (1.9, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, R), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, R), radius: 0.05, fill: c.ink, stroke: none)
  line((-1.6, R), (1.3, R), stroke: sub)
  let h = 0.4 * R
  let xh = -calc.sqrt(R * R - h * h)
  arr((-1.85, R + h), (xh, R + h), color: c.orange, w: 1.4pt)
  content((-1.75, R + h + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[突く])
  line((-1.25, R), (-1.25, R + h), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((-1.33, R + h / 2), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$h$])
  arr((1.45, R), (2.2, R), color: c.sub, w: 0.8pt)
  content((2.26, R), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  arr((1.45, R), (1.45, R + 0.75), color: c.sub, w: 0.8pt)
  content((1.45, R + 0.8), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$])
  content((0.1, -0.35), lab(size: 8pt)[横から見た図])
  // 右
  let O = (7.6, 0.62)
  let r = 0.68
  let ph = 30deg
  let C = (O.at(0) - 2 * r * calc.cos(ph), O.at(1) + 2 * r * calc.sin(ph))
  line((O.at(0) - 3.3, O.at(1)), (O.at(0) + 1.3, O.at(1)), stroke: sub)
  line((O.at(0) - 3.3, C.at(1)), (C.at(0) + 1.3, C.at(1)), stroke: sub)
  circle(O, radius: r, fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle(C, radius: r, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line(C, O, stroke: (paint: c.red, thickness: 0.9pt))
  circle(O, radius: 0.05, fill: c.ink, stroke: none)
  circle(C, radius: 0.05, fill: c.ink, stroke: none)
  arc(O, start: 180deg, stop: 180deg - ph, radius: 0.95, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((O.at(0) - 1.13, O.at(1) + 0.28), anchor: "center", lab(size: 8.5pt, fill: c.red)[$phi.alt$])
  arr((C.at(0) - 1.75, C.at(1)), (C.at(0) - 0.8, C.at(1)), color: c.blue, w: 1.2pt)
  content((C.at(0) - 1.3, C.at(1) + 0.07), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$V$])
  line((O.at(0) - 3.0, O.at(1) + 0.02), (O.at(0) - 3.0, C.at(1) - 0.02), stroke: (paint: c.orange, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.3))
  content((O.at(0) - 3.08, (O.at(1) + C.at(1)) / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$b$])
  content((C.at(0), C.at(1) + r + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[手球])
  content((O.at(0) + r + 0.05, O.at(1) + 0.3), anchor: "west", lab(size: 8pt, fill: c.orange)[的球])
  arr((O.at(0) + 1.65, O.at(1)), (O.at(0) + 2.25, O.at(1)), color: c.sub, w: 0.8pt)
  content((O.at(0) + 2.3, O.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  arr((O.at(0) + 1.65, O.at(1)), (O.at(0) + 1.65, O.at(1) + 0.6), color: c.sub, w: 0.8pt)
  content((O.at(0) + 1.65, O.at(1) + 0.65), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  content((O.at(0) - 0.6, -0.35), lab(size: 8pt)[衝突の瞬間（上から見た図）])
})

#problem([1], level: "sogo", title: [2つの球の衝突を、突くところから曲がり終わるまで], fuda: "7", secs: "7-2, 7-3, 7-5, 7-6, 7-8, 7-9, 7-10, 5-2", time: [120分], types: ([長い計算], [作図], [見積もり]))[
  水平な台の上で、ビリヤードの球を突きます。突く球を手球、手球が当たる相手の球を的球と呼びます。球はどれも一様で、質量 $M$、半径 $R$、中心を通る軸のまわりの慣性モーメントは $(2 \/ 5) M R^2$ です。球と台の動摩擦係数を $mu'$ とします。球どうしの表面はなめらかで、弾性衝突をします。突くときと衝突のときは短い時間なので、そのあいだの台の摩擦は無視します。はじめの進む向きを $x$、水平で左の向きを $y$、鉛直上向きを $z$ とします（図1）。重力の加速度の大きさを $g$ とします。

  #zu([1], fig1, [左：止まった手球を、中心より $h$ だけ高いところで突く。右：手球が的球に当たる瞬間。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　止まった手球を、中心からの高さ $h$ のところで、$x$ の向きに短い時間突きます。$h = (2 \/ 5) R$ なら、手球は突かれた直後からすべらずに転がることを示しなさい。],
    [(2)　手球が、速さ $V$ で $x$ の向きにすべらずに転がっています。角速度ベクトル $bold(omega)$ を成分で書きなさい。中心の速度を $bold(v)$ とすると、台に触れている点の速度が $bold(v) + bold(omega) times (-R bold(e)_z)$ であることを説明し、それが $bold(0)$ であることを確かめなさい。],
    [(3)　この手球が、止まっている的球に当たります。手球の中心は、的球の中心を通り $x$ 軸に平行な直線から、左へ $b = 2 R sin phi.alt$（$0 < phi.alt < pi \/ 2$）だけずれた直線の上を進みます。固定した半径 $a$ の剛体球による散乱では、衝突径数と散乱角 $Theta$ の関係は $b = a cos(Theta \/ 2)$ です。このことを使って、衝突の直後の手球の速度が $bold(v)_1 = V (sin^2 phi.alt, space sin phi.alt cos phi.alt, space 0)$ であることを示しなさい。],
    [(4)　重心とともに動く座標系での散乱角 $Theta$ が $90 degree$ をこえる衝突の割合を考えます。手球の通る直線のずれが、当たる範囲（$-2 R$ から $2 R$）に一様に散らばるとき、この割合を求めなさい。空間の中で、一様なビームを固定した剛体球に当てると、散乱角が $90 degree$ をこえる粒子の割合は $1 \/ 2$ です。2つが違う理由を説明しなさい。],
    [(5)　衝突の直後も、手球の角速度は (2) のままです。このあと手球は台の上をすべります。台に触れている点の速度の向きが、すべり終わるまで変わらないことを示し、手球の中心の道筋がどんな曲線になるかを答えなさい。],
    [(6)　すべり終わったあとの手球の速度が $(5 \/ 7) bold(v)_1 + (2 \/ 7) (V, 0, 0)$ であることを示し、すべっている時間を求めなさい。],
    [(7)　すべり終わったあとの手球の進む向きが、$x$ 軸となす角を $theta_f$ とします。$tan theta_f$ を $tan phi.alt$ で表し、$theta_f$ の最大とそのときの $phi.alt$ を求めて、$0 < phi.alt < 90 degree$ のグラフを描きなさい。$phi.alt$ が $15 degree$ から $45 degree$ までのとき、$theta_f$ はどんな範囲にありますか。$tan 15 degree = 0.268$、$sqrt(2 \/ 7) = 0.535$、$sqrt(14) = 3.74$ とします。また、$tan$ の値が 0.535、0.556、0.668 になる角は、それぞれ $28.1 degree$、$29.1 degree$、$33.7 degree$ です。],
    [(8)　手球を 2.0 m/s で 2.5 m 転がします。北緯 $45 degree$ での、コリオリ力による横へのずれを、台の摩擦を無視して見積もりなさい（地球の角速度は $7.29 times 10^(-5)$~rad/s）。次に、この台を船にのせ、船が $y$ の向きに $0.10 space "m/s"^2$ で加速しているとき、すべらずに転がる手球が台の上でどれだけ横にずれるかを求め、2つのどちらを気にすべきかを答えなさい。],
  )
]
