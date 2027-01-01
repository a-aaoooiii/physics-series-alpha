#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2・8.4・10.3・到達テスト7(2) は、γ や b から減り方を計算する（10.3 は回数から Q値だけを読む）。ここは、山が cos = 1 の時刻からずれることを確かめたうえで、山の高さと間隔の記録から γ・b・k をすべて読み戻し、どちらの量から何が決まるかを、間隔は秒、高さは割合で比べる（8.4(1) の「ω0 と ω1 は何%違うか」はくり返さない）。

// 図1：減衰振動の記録。山は 10.0・8.0・6.4 cm、間隔 0.50 s。曲線は式から描く（1つ目の山の時刻を 0.1 s に置く）
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (7.2, 0.13)
  let g = 4 * calc.ln(1.25)
  let w = 4 * calc.pi
  let th = calc.atan(-g / (2 * w)).rad()      // 山での角 ω1 t − φ
  let t1 = 0.1
  let amp = 10 / calc.cos(th * 1rad)
  let f = t => amp * calc.exp(-g * (t - t1) / 2) * calc.cos((w * (t - t1) + th) * 1rad)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (1.27 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -10 * sy), (0, 12.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.27 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 12.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(f, 0, 1.24, sx: sx, sy: sy, n: 220, stroke: (paint: c.blue, thickness: 1.4pt))
  for (k, tt) in ([10.0 cm], [8.0 cm], [6.4 cm]).enumerate() {
    let t = t1 + 0.5 * k
    line((t * sx, 0), (t * sx, f(t) * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    circle((t * sx, f(t) * sy), radius: 0.06, fill: c.red, stroke: none)
    content((t * sx, f(t) * sy + 0.08), anchor: "south", lab(fill: c.red, tt))
    line((t * sx, -10.2 * sy), (t * sx, -11.6 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  for k in (0, 1) {
    let (a, b) = ((t1 + 0.5 * k) * sx, (t1 + 0.5 * k + 0.5) * sx)
    line((a + 0.03, -10.9 * sy), (b - 0.03, -10.9 * sy), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
    content(((a + b) / 2, -11.4 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[0.50 s])
  }
})
#problem([8], level: "kihon", title: [山の高さと間隔から、ばねと抵抗を読む], fuda: "3-8", time: [20分], types: ([説明],))[
  ばね定数 $k$ のばねにつながれた質量 $m$ の物体が、抵抗力 $-b x'$ も受けて動くと、弱い抵抗のもとでは
  $ x = a upright(e)^(-gamma t \/ 2) cos (omega_1 t - phi), quad gamma = b / m, quad omega_1 = sqrt(omega_0^2 - gamma^2 / 4), quad omega_0 = sqrt(k / m) $
  の減衰振動をします（$a > 0$）。$x$ が極大になるところを、グラフの「山」と呼びます。図1は、(2) で使う記録です。

  #zu([1], fig-k08, [ある物体の、位置 $x$ の記録。赤い点が山で、山と山の間隔は 0.50 s。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　山では $tan (omega_1 t - phi) = -gamma \/ (2 omega_1)$ であり、山は $cos (omega_1 t - phi) = 1$ となる時刻より少し前に来ることを示しなさい。それでも、隣どうしの山の間隔はちょうど $T_1 = 2 pi \/ omega_1$ で、次の山の高さは前の山の $upright(e)^(-gamma T_1 \/ 2)$ 倍であることを示しなさい。],
    [(2)　質量 $m = 0.20$~kg の物体の位置を記録したところ、続けて現れた3つの山の高さは、10.0 cm、8.0 cm、6.4 cm で、間隔はどちらも 0.50 s でした。$gamma$、$b$、$k$ を求めなさい。$ln 1.25 = 0.223$、$pi^2 = 9.87$ とします。],
    [(3)　(2) の物体で、もし抵抗がなかったら、山の間隔は 0.50 s より何秒短くなりますか。また、1つの山から次の山までに、力学的エネルギーは何%失われますか。抵抗の強さを知るには、山の間隔と高さのどちらを測るのがよいか、理由とともに答えなさい。$u$ が小さいとき $sqrt(1 + u) approx 1 + u \/ 2$ です。],
  )
]
