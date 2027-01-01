#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節の本文・確認問題1.2・1.4・到達テスト1 は、隣どうしだけがばねでつながった列。ここは1つ飛ばした隣の隣ともつながった列で、間隔 2a の2階差分を使い、「4倍」を、ばねの伸びと切り口を横切る本数で説明する。

// 図1：隣どうし（まっすぐなばね、k1）と、隣の隣どうし（弓なりに描いたばね、k2）がつながった列
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let N = 5
  // ばね（ジグザグ）。(x0, 0) から (x1, 0) まで
  let zig(x0, x1, y: 0) = {
    let n = 8
    let e = 0.22
    let pts = ((x0, y), (x0 + e, y))
    for i in range(n) { pts.push((x0 + e + (x1 - x0 - 2 * e) * (i + 0.5) / n, y + (if calc.even(i) { 0.09 } else { -0.09 }))) }
    pts.push((x1 - e, y)); pts.push((x1, y))
    line(..pts, stroke: (paint: c.sub, thickness: 0.7pt))
  }
  for i in range(-1, N) {
    let a = if i == -1 { -0.62 } else { i }
    let b = if i == N - 1 { N - 1 + 0.62 } else { i + 1 }
    if i == -1 or i == N - 1 { line((a * sx, 0), (b * sx, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed")) } else { zig(a * sx + 0.13, b * sx - 0.13) }
  }
  // 隣の隣（弓なり）。上と下に交互に描く
  for i in range(0, N - 2) {
    let sg = if calc.even(i) { 1 } else { -1 }
    let (xa, xb) = (i * sx, (i + 2) * sx)
    let P(s) = (xa + (xb - xa) * s, sg * (0.16 + 0.95 * calc.sin(s * 180deg)))
    curve(P, 0.0, 1.0, n: 60, stroke: (paint: c.orange, thickness: 1.0pt))
  }
  for i in range(N) { circle((i * sx, 0), radius: 0.15, fill: c.blue, stroke: none) }
  for (i, l) in ((0, [$n - 2$]), (1, [$n - 1$]), (2, [$n$]), (3, [$n + 1$]), (4, [$n + 2$])) {
    content((i * sx, -1.42), anchor: "north", lab(size: 8pt, fill: c.blue, l))
  }
  content((2.5 * sx, 0.14), anchor: "south", lab(size: 8pt, fill: c.sub)[$k_1$])
  content((1 * sx, 1.16), anchor: "south", lab(size: 8pt, fill: c.orange)[$k_2$])
  content((3 * sx, 1.16), anchor: "south", lab(size: 8pt, fill: c.orange)[$k_2$])
  content((2.45 * sx, -1.0), anchor: "north", lab(size: 8pt, fill: c.orange)[$k_2$])
  line((0, 1.62), (sx, 1.62), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((0.5 * sx, 1.68), anchor: "south", lab(size: 8pt, fill: c.sub)[$a$])
})

#problem([1], level: "kihon", title: [隣の隣ともつながった列], fuda: "11-1", time: [15分], types: ([説明],))[
  質量 $m$ のおもりが、間隔 $a$ で一直線に、どこまでも長く並んでいます。隣どうしは、ばね定数 $k_1$ のばねで、1つ飛ばした隣の隣どうしは、ばね定数 $k_2$ のばねでつながっています（図1）。つり合いの位置では、どのばねも自然の長さです。おもり $n$ のつり合いの位置からのずれを $u_n (t)$ とします。ずれは列の向きで、右を正とします。ばねの質量と、摩擦や重力は考えません。

  #zu([1], fig-k01, [隣どうしのばね $k_1$ と、隣の隣どうしのばね $k_2$（橙）でつながった列。$k_2$ のばねは、見やすいように弓なりに描いた。実際は、どのばねも列の向きにまっすぐのびている。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　おもり $n$ の運動方程式を書きなさい。次に、波長が $a$ よりずっと長いとき、ずれをなめらかな関数 $u(x, t)$ の $x = n a$ での値と見ると、$u$ が波動方程式に従うことを示し、波の速さ $v$ を求めなさい。],
    [(2)　(1) の $v$ では、$k_2$ に4がかかります。列全体を一様に伸ばした（隣どうしの間隔が、どこでも同じだけ広がった）場合の、ばねの伸びと、列の切り口を引き合う力を考えて、4がかかる理由を説明しなさい。],
    [(3)　$m = 0.010$~kg、$a = 0.020$~m、$k_1 = 80$~N/m、$k_2 = 5.0$~N/m のときの $v$ を求めなさい。また、$k_2$ のばねをすべてはずすと、$v$ はいくらになりますか。],
  )
]
