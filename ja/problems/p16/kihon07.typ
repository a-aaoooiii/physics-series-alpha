#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.1(3)・5.3(3) は、z や s² sin 2φ の勾配を式で求めて直交座標と比べる。ここは実際の大きさの球の上で勾配を見積もり、「角 1° あたりの変化」と「1 km あたりの変化」の違いを、スケール因子で説明する。
// 目次案からの変更：(4) は、(1) の模型では経度によらないので、「模型とは別に、ある日の測定」と断った。(3) で使う sin 2° の値を問題文で与えた。

// 図1：地球の断面。北緯 45° の点での単位ベクトル r̂・θ̂ と、緯線の円の半径 R sin θ
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  let th = 45deg
  let k = 0.26
  let P = (R * calc.sin(th), R * calc.cos(th))
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.9pt))
  // 赤道と緯線（奥は破線）
  let ell(rr, zz, u) = (rr * calc.cos(u), zz + k * rr * calc.sin(u))
  line(..range(37).map(i => ell(R, 0, 180deg + i * 5deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  line(..range(37).map(i => ell(R, 0, i * 5deg)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let r1 = P.at(0)
  line(..range(37).map(i => ell(r1, P.at(1), 180deg + i * 5deg)), stroke: (paint: c.green, thickness: 1pt))
  line(..range(37).map(i => ell(r1, P.at(1), i * 5deg)), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  // 軸と半径
  line((0, -R - 0.3), (0, R + 0.75), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, R + 0.62), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$ 軸（北）])
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.6, 0.42), anchor: "north-west", lab(size: 8pt)[$R$])
  line((0, P.at(1)), P, stroke: (paint: c.green, thickness: 0.9pt))
  content((0.62, P.at(1) + 0.03), anchor: "south", box(fill: c.blue-l, inset: 0.6pt, lab(size: 8pt, fill: c.green)[$R sin theta$]))
  arc((0, 0), start: 90deg, stop: 45deg, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.13, 0.6), anchor: "south-west", lab(size: 8pt)[$theta$])
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  arr(P, (P.at(0) + 0.8 * calc.sin(th), P.at(1) + 0.8 * calc.cos(th)), color: c.red, w: 1.3pt)
  arr(P, (P.at(0) + 0.8 * calc.cos(th), P.at(1) - 0.8 * calc.sin(th)), color: c.orange, w: 1.3pt)
  content((P.at(0) + 0.62, P.at(1) + 0.62), anchor: "west", lab(fill: c.red)[$hat(bold(r))$（上向き）])
  content((P.at(0) + 0.66, P.at(1) - 0.55), anchor: "west", lab(fill: c.orange)[$hat(bold(theta))$（南向き）])
  content((-R - 0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[赤道])
  content((-r1 - 0.12, P.at(1) + 0.1), anchor: "east", lab(size: 8pt, fill: c.green)[緯線])
})

#problem([7], level: "kihon", title: [地球の上を歩くと、気温はどう変わるか], fuda: "16-5", time: [20分], types: ([見積もり], [説明]))[
  地球を半径 $R = 6.4 times 10^3$~km の球とし、地球の中心を原点、北極の向きを $z$ 軸の正の向きとする球座標 $(r, theta, phi)$ を使います（図1）。$theta$ は北極から測った角で、北緯 $lambda$ では $theta = 90 degree - lambda$ です。地面の近くの1年の平均の気温を、次の式で表す模型を考えます（$r >= R$）。
  $ T = T_0 - b cos^2 theta - beta (r - R) $
  $ T_0 = 27 "℃", quad b = 45 "℃", quad beta = 6.5 "℃/km" $
  地表の気温は、赤道で 27 ℃、北極で $-18$~℃ です。
  #zu([1], fig-k07, [球座標の角 $theta$ と、北緯 45° の地表での単位ベクトル $hat(bold(r))$、$hat(bold(theta))$。同じ緯度を結ぶ緯線は、半径 $R sin theta$ の円（緑）。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$nabla T$ の $hat(bold(r))$、$hat(bold(theta))$、$hat(bold(phi))$ の成分を求めなさい。],
    [(2)　北緯 45° の地表で、水平の向きの気温の勾配（1 km あたりの変化）を求めなさい。南へ 1000 km 行くと、およそ何℃変わりますか。上下の向きの勾配の大きさは、水平の向きの何倍ですか。],
    [(3)　北緯 44° と北緯 46° の、経度が同じ2つの町（どちらも海面と同じ高さ）の気温の差を、「勾配 $times$ 距離」で見積もりなさい。次に、$T$ の式から直接求めて比べなさい。$sin 2 degree = 0.0349$ と $cos^2 theta = (1 + cos 2 theta) \/ 2$ は使ってかまいません。],
    [(4)　実際の気温は、経度によっても変わります。模型とは別に、ある日の気温をはかると、北緯 60° で経度が 10° だけ違う2つの町（どちらも海面と同じ高さ）で、東の町のほうが 5.0 ℃ 高くなっていました。東西の向きの気温の勾配を見積もりなさい。「経度 1° あたり 0.50 ℃」を、そのまま勾配と呼べない理由を、スケール因子を使って説明しなさい。],
  )
]
