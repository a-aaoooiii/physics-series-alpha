#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.2 は回る電気双極子（円偏光になるのは $z$ 軸の上だけ）、確認問題7.1 は磁気双極子の場をベクトルで書く。ここは電気と磁気の双極子を重ね、位相がひとりでに $90^circle$ ずれることから、どの向きにも円偏光を出す源を設計する。

// 図1：1回巻きの線。少し上から見た絵。右ねじの向き（手前を右上がりに出て、うしろを回って上の端へ）
#let fig-helix = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.35
  let h = 0.85
  let tilt = 0.36
  let pos(q) = (b * calc.sin(q), h * (q / (2 * calc.pi) - 0.5) - tilt * b * calc.cos(q))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -1.2), (0, 1.25), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 1.2), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  curve(pos, 0, 2 * calc.pi, n: 120, stroke: (paint: c.orange, thickness: 1.8pt))
  // 電流の向き
  let (q1, q2) = (0.42 * calc.pi, 0.5 * calc.pi)
  arr(pos(0.2 * calc.pi), pos(0.27 * calc.pi), color: c.orange, w: 1.8pt, s: 0.8)
  arr(pos(1.68 * calc.pi), pos(1.76 * calc.pi), color: c.orange, w: 1.8pt, s: 0.8)
  content((1.42, -0.62), anchor: "west", lab(fill: c.orange)[$I_0 cos omega t$])
  let a = pos(0)
  let e = pos(2 * calc.pi)
  circle(a, radius: 0.12, fill: c.blue, stroke: none)
  circle(e, radius: 0.12, fill: c.blue, stroke: none)
  // d と b
  line((-1.95, a.at(1)), (-1.95, e.at(1)), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((-2.05, a.at(1)), (-0.15, a.at(1)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-2.05, e.at(1)), (-0.15, e.at(1)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-2.05, (a.at(1) + e.at(1)) / 2), anchor: "east", lab[$d$])
  // 半径：軸の上の同じ高さの点から、真横（q = π/2）の線まで
  line((0, pos(0.5 * calc.pi).at(1)), pos(0.5 * calc.pi), stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.68, pos(0.5 * calc.pi).at(1) + 0.04), anchor: "south", lab[$b$])
})

#problem([7], level: "hyojun", title: [どの向きにも円偏光を出す、小さな巻き線], fuda: "28-3, 28-7, 23-3", time: [30分], types: ([説明],))[
  導線を半径 $b$ で1回だけ巻き、巻き始めと巻き終わりを、軸（$z$ 軸）の向きに $d$ だけずらします（図1）。巻く向きは、進みながら回る右ねじと同じです。両端には、電荷をためる小さな金属の球がついています。導線には、下の端から上の端へ向かう向きを正として、どこでも同じ電流 $I_0 cos omega t$ が流れます。$b$ と $d$ は波長 $lambda$ よりずっと短いとします。

  この巻き線は、長さ $d$ の短いアンテナと、半径 $b$ の電流の輪が重なったものとみなせます。電気双極子モーメント $p$ は $dot(p) = I d$ を満たし、磁気モーメントは $m = I pi b^2$ です（どちらも $+z$ の向きが正）。$z$ 軸から角 $theta$ の遠くの点での電場は
  $ E_theta = (mu_0 dot.double(p) sin theta) / (4 pi r), quad E_phi = -(mu_0 dot.double(m) sin theta) / (4 pi r c) $
  です（$dot.double(p)$、$dot.double(m)$ は遅れた時刻 $t_upright(r) = t - r \/ c$ の値）。

  #zu([1], fig-helix, [軸の向きに $d$ だけずらして1回巻いた導線。少し上から見た絵で、$d$ は大きく描いてある。球は2つとも、軸から $b$ だけ手前にある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$E_theta$ と $E_phi$ を求めなさい。2つの位相がどれだけずれるか、また、それが $b$ や $d$ の大きさによらないわけを説明しなさい。],
    [(2)　$z$ 軸の上を除くどの向きにも円偏光が届くようにするには、$d$ をいくらにすればよいですか。$b$ と $lambda$ で表し、$lambda = 6.0$~m、$b = 0.10$~m のときの値も求めなさい。],
    [(3)　(2) のとき、受ける側から見て、電場は時計回りと反時計回りのどちらに回りますか。逆のねじの向きに巻くとどうなりますか。],
    [(4)　(2) のとき、放射電力の時間平均は、軸の向きのアンテナの分だけのときの何倍ですか。また、$x y$ 平面の中を回る電気双極子は、軸の向きには円偏光、軸に垂直な向きには直線偏光を出します。この巻き線の偏光が、向きによって変わらないわけを説明しなさい。],
  )
]
