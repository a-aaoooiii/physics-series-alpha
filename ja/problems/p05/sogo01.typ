#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編では、密度の変わる球の質量（確認問題7.2・到達テスト6(2)）、くっつく衝突で失われるエネルギー（確認問題10.4）、最も近い点と遠い点の速さ（到達テスト4(4)(5)）を、別々の場面で計算する。ここは1つの場面で、質量と慣性モーメント → 衝突 → かけらの反動 → 回転 → 軌道の変化と続け、段階ごとに、どの物体の集まりのどの保存則が使えるかを選ばせる。最も近い点の距離は、与えられずに、角運動量とエネルギーから求める。

// 図1：左 S のまわりを回る A と、探査機の来る向き。右 A の拡大（中心から b それる場合）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左
  let r = 1.75
  circle((0, 0), radius: r, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 0.36, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0, 0), lab[S])
  circle((0, r), radius: 0.13, fill: c.blue, stroke: none)
  content((0.1, r + 0.16), anchor: "south-west", lab(fill: c.blue)[A])
  line((-0.18, r), (-1.0, r), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((-0.55, r + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[$v_0$])
  line((-2.6, r), (-1.5, r), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((-2.05, r + 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[探査機])
  line((0, 0.4), (0, r - 0.15), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, 1.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r_0$])
  // 右
  let ox = 6.7
  let R = 1.25
  let b = 0.625
  circle((ox, 0.2), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((ox, 0.2), radius: 0.045, fill: c.ink, stroke: none)
  line((ox - 3.5, 0.2), (ox + R + 0.3, 0.2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((ox - 3.4, 0.2 + b), (ox - R * calc.sqrt(3) / 2 - 0.05, 0.2 + b), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((ox - 3.4, 0.2 + b + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[探査機（速さ $u$）])
  line((ox - 1.75, 0.2), (ox - 1.75, 0.2 + b), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((ox - 1.83, 0.2 + b / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[それ $b$])
  line((ox, 0.2), (ox + R * calc.cos(-50deg), 0.2 + R * calc.sin(-50deg)), stroke: st)
  content((ox + 0.5, -0.22), anchor: "west", lab(size: 8pt, fill: c.sub)[$R$])
  content((ox + 0.12, 0.72), lab(size: 8pt, fill: c.blue)[A])
  content((ox - 0.4, -1.4), anchor: "north", lab(size: 8pt, fill: c.sub)[A の拡大（(5) の場合）])
  content((0, -r - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[真上から見た全体])
})

#problem([1], level: "sogo", title: [小惑星に探査機をぶつけて、軌道をずらす], fuda: "5", secs: "5-1, 5-2, 5-3, 5-4, 5-5, 5-7, 5-8, 5-9, 5-10, 4-10", time: [120分], types: ([長い計算], [説明]))[
  大きな小惑星 S のまわりを、小さな小惑星 A が、半径 $r_0 = 1.2 times 10^3$~m の円をえがいて、速さ $v_0 = 0.16$~m/s で回っています（図1）。A は半径 $R = 80$~m の球で、自転していません。密度は、中心からの距離 $r$ とともに $rho = rho_0 (1 - r^2 \/ (2 R^2))$、$rho_0 = 3.0 times 10^3 space "kg/m"^3$ と変わります。

  この A に、探査機（質量 $m = 600$~kg）をぶつけます。向きは A の進む向きと正反対で、A に対する速さは $u = 6.0 times 10^3$~m/s です。ぶつかるのは一瞬で、そのあいだに S の引力がおよぼす力積は無視します。S は動かないとします。数値は、このような実験を考えて作った、架空のものです。

  #zu([1], fig1, [左：S のまわりを回る A に、進む向きの正面から探査機をぶつける。右：探査機の進む直線が、A の中心から $b$ だけそれている場合。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　A の質量が $M = (14 pi \/ 15) rho_0 R^3 approx 4.5 times 10^9$~kg であることを示しなさい。],
    [(2)　A の中心を通る軸のまわりの慣性モーメントが $I = (18 \/ 49) M R^2$ であることを示しなさい。また、一様な球の $(2 \/ 5) M R^2$ より小さい理由を述べなさい。],
    [(3)　探査機が A の中心に向かってぶつかり、くっつくだけだとします。A の速さの変化が $8.0 times 10^(-4)$~m/s しかないこと、失われる運動エネルギーが約 $1.1 times 10^10$~J で、これが、ぶつかる前の相対運動の運動エネルギーのすべてであることを示しなさい。],
    [(4)　実際には、ぶつかった面から、岩のかけらが、探査機の来た側へはね飛びました。ぶつかる前の A から見た、かけらの運動量の和は、探査機の進む向きと正反対の向きで、大きさ $7.2 times 10^6 "kg" dot "m/s"$ でした。A の速さが $Delta V = 2.4 times 10^(-3)$~m/s だけ小さくなったことを示しなさい。かけらの質量の和は、A の質量にくらべて無視します。また、運動エネルギーはほとんど失われたのに、押す効果が (3) の3倍に大きくなった理由を説明しなさい。],
    [(5)　(3) と同じようにくっつくだけの場合に、探査機の進む直線が、A の中心から $b = 40$~m それていたとします。A が角速度約 $1.4 times 10^(-5)$~rad/s で回り始め、1回転に約 5.3 日かかることを示しなさい。くっついた探査機による、重心の位置と慣性モーメントの変化は無視します。],
    [(6)　(4) のあとの A の運動を、A を質点とみなして考えます。A がぶつかる前と同じ平面の上を動くこと、S のまわりの面積速度が 96~m²/s から約 94.6~m²/s に変わり、そのあとは一定であることを示しなさい。],
    [(7)　S が A を引く力は、S の中心からの距離の2乗に反比例します。(4) のあとの A が S にいちばん近づく距離が、$delta = Delta V \/ v_0$ として
    $ (1 - delta)^2 / (2 - (1 - delta)^2) r_0 $
    であることを、角運動量と力学的エネルギーの保存から示しなさい。また、$delta$ について1次の近似で $(1 - 4 delta) r_0$ になること、A が $r_0$ より約 70 m 近くまで S に近づくことを示しなさい。],
    [(8)　(3)〜(7) の段階ごとに、どの物体の集まりについて、どの保存則が、なぜ使えたのかを表にまとめなさい。使えなかった保存則も、理由とともに書きなさい。],
  )
]
