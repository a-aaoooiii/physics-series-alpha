#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.4 は、すでに解けている運動（水平投射）で dL/dt = N が成り立つことを確かめる。ここは dL/dt = N から振り子の運動の式を導き、円に沿った運動方程式の道と、張力の消え方を比べる。基準の点を取りかえると楽にならない理由も問う。

// 図1：長さ ℓ の振り子（3.4 cm）。O が支点、A が円の最下点。θ は反時計回りを正
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 3.4
  let th = 35deg
  let P = (l * calc.sin(th), -l * calc.cos(th))
  // 支え
  line((-0.7, 0), (0.7, 0), stroke: (paint: c.ink, thickness: 1.2pt))
  for k in range(7) { line((-0.6 + 0.2 * k, 0), (-0.48 + 0.2 * k, 0.16), stroke: (paint: c.sub, thickness: 0.5pt)) }
  // 円の一部と、鉛直な線
  curve(t => (l * calc.sin(t * 1deg), -l * calc.cos(t * 1deg)), -30, 52, n: 60, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), (0, -l), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // 糸とおもり
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1pt))
  circle(P, radius: 0.17, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  circle((0, -l), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.12, -0.08), anchor: "north-east", lab[O])
  content((0, -l - 0.12), anchor: "north", lab[A])
  content((P.at(0) + 0.25, P.at(1) - 0.05), anchor: "west", lab(fill: c.blue)[$m$])
  content((l * 0.55 * calc.sin(th) + 0.12, -l * 0.55 * calc.cos(th) + 0.05), anchor: "south-west", lab[$ell$])
  // 角
  arc((0, -0.95), start: -90deg, stop: -90deg + th, radius: 0.95, stroke: (paint: c.orange, thickness: 0.9pt))
  content((0.33, -1.2), lab(fill: c.orange)[$theta$])
  // 正の向き
  let r2 = l + 0.45
  curve(t => (r2 * calc.sin(t * 1deg), -r2 * calc.cos(t * 1deg)), 10, 23, n: 20, stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((r2 * calc.sin(17deg) + 0.05, -r2 * calc.cos(17deg) - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[正の向き])
})

#problem([4], level: "kihon", title: [振り子の式を、トルクから導き直す], fuda: "5-4", time: [20分], types: ([説明],))[
  長さ $ell$ の軽い（質量を無視できる）糸の先に、質量 $m$ のおもり（質点）をつけ、支点 O からつるします（図1）。おもりは、糸がたるまないまま、1つの鉛直面の中で揺れます。円の最下点を A とし、鉛直な線 OA から測った糸の角を $theta (t)$ とします。$theta$ は、図の反時計回りを正とします。支点 O は動かず、空気の抵抗は無視します。重力の加速度を $g$ とします。

  #zu([1], fig-k04, [長さ $ell$ の糸でつるした質量 $m$ のおもり。角 $theta$ は、鉛直な線 OA（破線）から反時計回りに測る。])

  角運動量とトルクは、反時計回りに回る（回そうとする）向きを正とした、符号つきの数で書きます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　O のまわりの、おもりの角運動量 $L$ と、おもりにはたらく重力のトルク、糸の張力のトルクを、それぞれ求めなさい。],
    [(2)　$dif L \/ upright(d) t$ がトルクの和に等しいことから、$theta$ がしたがう式を導きなさい。また、揺れが小さく $sin theta approx theta$ としてよいとき、$ell = 0.80$~m の振り子の周期を求めなさい（$g = 9.8 space "m/s"^2$、$sqrt(0.80 \/ 9.8) = 2 \/ 7$ です。$omega$ を正の定数として、$dif^2 theta \/ upright(d) t^2 = -omega^2 theta$ にしたがう運動の周期が $2 pi \/ omega$ であることは、使ってかまいません）。],
    [(3)　円に沿った向きの運動方程式からも、(2) と同じ式を導きなさい。(2) の道と (3) の道で、糸の張力はそれぞれどういう理由で式から消えましたか。比べて説明しなさい。],
    [(4)　O のかわりに、円の最下点 A のまわりで考えます。糸の張力の大きさを $T$ とするとき、A のまわりの張力のトルクを求めなさい。その結果から、A のまわりで考えると (2) のように楽にならない理由を説明しなさい。],
  )
]
