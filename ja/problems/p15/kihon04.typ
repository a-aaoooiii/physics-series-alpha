#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の例題（A = r と球）・確認問題4.1・4.2 は、両辺の一致を確かめるか、発散の側で流束を求める。ここは逆に、面の側だけを計算して体積の公式を導き、1/3 の「3」が発散から来ることを読む。

// 図1：頂点が原点の錐。底面は、平面 z = h の上の、角のない勝手な形
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.4
  let blob(t) = {
    let r = 1.35 + 0.22 * calc.cos(2 * t + 40deg) + 0.13 * calc.cos(3 * t)
    (0.35 + r * calc.cos(t), H + 0.3 * r * calc.sin(t))
  }
  let pts = range(73).map(i => blob(5deg * i))
  // 側面の左右の端（原点から見た偏角の最大・最小）
  let ang(p) = calc.atan2(p.at(0), p.at(1))
  let l = pts.sorted(key: p => ang(p)).last()
  let r = pts.sorted(key: p => ang(p)).first()
  line(..pts, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  line(l, (0, 0), r, stroke: (paint: c.ink, thickness: 1.1pt))
  // z 軸
  line((0, -0.35), (0, H + 1.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, H + 1.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((-0.12, -0.05), anchor: "north-east", lab[O])
  content((0.95, H), lab(fill: c.blue)[底面 $B$])
  line((-1.75, 0), (-0.15, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line((-1.75, H), (-1.25, H), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line((-1.6, 0.03), (-1.6, H - 0.03), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.7, H / 2), anchor: "east", lab(fill: c.sub)[$h$])
  content((1.35, H * 0.42), anchor: "west", lab[側面])
})

#problem([4], level: "kihon", title: [錐の体積に 1/3 がつくわけ], fuda: "15-4", time: [20分], types: ([説明],))[
  原点から点 $(x, y, z)$ へ向かう位置ベクトルを、そのままベクトル場 $bold(A) = bold(r) = (x, y, z)$ とみます。閉じた面 $S$ が囲む立体の体積を $V$、$S$ から外へ出ていく $bold(A)$ の正味の流束を $Phi_S$ とします（$hat(bold(n))$ は外向きの法線ベクトル）。はじめに $V$ と $Phi_S$ の関係を導き、それを図1の錐（すい）と、ほかの立体に使います。

  #zu([1], fig-k04, [(2) の錐。頂点を原点 O に置く。底面は、高さ $z = h$ の水平な平面の上にある。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ガウスの定理を使って、$V = Phi_S \/ 3$ であることを示しなさい。],
    [(2)　底面の縁と1つの頂点を、まっすぐな線分で結んでできる立体を、錐と呼びます。頂点を原点に置き、底面を平面 $z = h$（$h > 0$）に置きます（図1）。底面の面積は $B$ で、形はどんなものでもかまいません。側面と底面での $bold(A) dot hat(bold(n))$ を求めて、$V = B h \/ 3$ を導きなさい。],
    [(3)　平らな面だけで囲まれた、へこみのない立体があります。原点を中心とする半径 $rho$ の球が、すべての面に内側から接しています。この立体の体積を、$rho$ と表面積 $S_0$ で表しなさい。立方体で、式が正しいことを確かめなさい。],
    [(4)　三角形の面積の公式の $1 \/ 2$ も、同じ考えで導けます。底辺 $b$、高さ $h$ の三角形を $x y$ 平面に置き、底辺の向かいの頂点を原点に合わせます。この三角形を底面とする、厚さ $c$ の三角柱（$0 <= z <= c$）に、場 $(x, y, 0)$ とガウスの定理を使って、三角形の面積が $b h \/ 2$ になることを示しなさい。また、$1 \/ 3$ の3と、$1 \/ 2$ の2は、何の数ですか。],
  )
]
