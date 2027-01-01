#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の例題・確認問題4.2・到達テスト3(2) は、V と E から波長と減り方を求める。ここは逆向きで、波の形から E と V を読む。κ を |φ|² の減り方から出し、そのあと同じ V でエネルギーだけを上げたときの波を予想する。

// 図1：E = 6.0 eV の φ(x)。A（x < 0）は波長 0.50 nm、B（0 < x < 1.0 nm）は 1.0 nm、C（x > 1.0 nm）は e^(−κ(x − 1))、κ = 1/(2 × 0.098) = 5.10 nm⁻¹。
// φ(0) = φ(1) = 1、φ′(0) = φ′(1) = −κ で、x = 0 と 1.0 nm で φ と φ′ がつながる（B の幅は、ちょうど1波長）
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.5
  let sy = 0.72
  let ka = 1 / (2 * 0.098)
  let kA = 2 * calc.pi / 0.5
  let kB = 2 * calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, -1.75 * sy), (1.0 * sx, 2.1 * sy), fill: c.gray-l, stroke: none)
  line((-1.15 * sx, 0), (1.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.77 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（nm）])
  for v in (-1.0, -0.5, 0, 0.5, 1.0, 1.5) {
    line((v * sx, -1.75 * sy), (v * sx, -1.75 * sy - 0.08), stroke: st)
    content((v * sx, -1.75 * sy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#if v == 0 [0] else if v < 0 [$-#str(calc.abs(v))#if calc.abs(v) == 1 [.0]$] else [$#str(v)#if v == 1 [.0]$]])
  }
  line((-1.15 * sx, -1.75 * sy), (1.7 * sx, -1.75 * sy), stroke: st)
  for v in (0, 1.0) { line((v * sx, -1.75 * sy), (v * sx, 2.1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  curve(x => (x * sx, (calc.cos(kA * x) - ka / kA * calc.sin(kA * x)) * sy), -1.12, 0, n: 160, stroke: 1.4pt + c.blue)
  curve(x => (x * sx, (calc.cos(kB * x) - ka / kB * calc.sin(kB * x)) * sy), 0, 1.0, n: 120, stroke: 1.4pt + c.blue)
  curve(x => (x * sx, calc.exp(-ka * (x - 1)) * sy), 1.0, 1.65, n: 60, stroke: 1.4pt + c.blue)
  // 波長の印：A では山から山まで
  let pA = -calc.atan(ka / kA).rad() / kA   // A の山の位置
  let dim(x0, x1, y, t) = {
    line((x0 * sx, y - 0.1), (x0 * sx, y + 0.1), stroke: 0.5pt + c.orange)
    line((x1 * sx, y - 0.1), (x1 * sx, y + 0.1), stroke: 0.5pt + c.orange)
    line((x0 * sx, y), (x1 * sx, y), stroke: 0.6pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
    content(((x0 + x1) / 2 * sx, y + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange, t))
  }
  dim(pA - 0.5, pA, 1.25 * sy, [0.50 nm])
  // B では、節からとなりの節まで（半波長）
  let zB = calc.atan(kB / ka).rad() / kB
  dim(zB, zB + 0.5, 0.3 * sy, [])
  content(((zB + 0.25) * sx, 0.3 * sy + 0.08), anchor: "south", box(fill: c.gray-l, inset: 1pt, lab(size: 8pt, fill: c.orange)[半波長 0.50 nm]))
  for (x, t) in ((-0.57, [A]), (0.5, [B]), (1.35, [C])) { content((x * sx, 2.15 * sy), anchor: "south", lab(size: 9pt, t)) }
  content((-1.17 * sx, 0.9 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$phi(x)$])
})

#problem([4], level: "kihon", title: [波の形から、ポテンシャルを読む], fuda: "38-4, 38-6", time: [15分], types: ([作図],))[
  図1は、ある定常状態にある電子の $phi(x)$ です。A（$x < 0$）、B（$0 < x < 1.0$~nm）、C（$x > 1.0$~nm）のそれぞれの中で、ポテンシャルエネルギー $V$ は一定で、A では $V = 0$ です。波長は、A で 0.50 nm、B で 1.0 nm です。C では振動せず、$abs(phi)^2$ が 0.098 nm ごとに $1 \/ ee$ になります。

  #zu([1], fig-k04, [ある定常状態の $phi(x)$（青）。])

  電子の質量を $m$ として、$h^2 \/ (2 m) = 1.50$~eV·nm²、$ℏ^2 \/ (2 m) = 0.0381$~eV·nm² です。$sqrt(1.5) approx 1.22$、$sqrt(3) approx 1.73$ を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この電子のエネルギー $E$ と、B でのポテンシャルエネルギー $V_"B"$ を求めなさい。],
    [(2)　C でのポテンシャルエネルギー $V_"C"$ を求めなさい。],
    [(3)　$V(x)$ のグラフを描き、$E$ の線を描き入れなさい。同じ $V(x)$ の中で、エネルギーが 8.0 eV の電子なら、A、B、C での波長はそれぞれいくらですか。C のようすは、図1とどう変わりますか。],
  )
]
