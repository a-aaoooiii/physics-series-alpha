#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題1.4・6.4(2)（3つの支点で支えた棒）は、つり合いの式だけでは決まらないことを示すところまで。ここは4本脚の机で、力が負にならない条件から重心の範囲を出し、脚の縮みの条件を1つ足して力を決め、1本が浮く範囲まで求める。

// 図1：上から見た机。脚1〜4 は (±L, ±L)、重心は (x, y) の真上
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-s, -s), (s, s), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line((-s - 0.75, 0), (s + 0.95, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -s - 0.35), (0, s + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((s + 1.02, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, s + 0.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for (i, p) in ((1, 1), (-1, 1), (-1, -1), (1, -1)).enumerate() {
    circle((p.at(0) * s, p.at(1) * s), radius: 0.17, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    content((p.at(0) * s, p.at(1) * s), lab(size: 8pt, fill: c.blue)[#(i + 1)])
  }
  content((s + 0.25, s + 0.05), anchor: "west", lab(size: 8pt)[$(L, L)$])
  content((-s - 0.25, s + 0.05), anchor: "east", lab(size: 8pt)[$(-L, L)$])
  content((-s - 0.25, -s - 0.05), anchor: "east", lab(size: 8pt)[$(-L, -L)$])
  content((s + 0.25, -s - 0.05), anchor: "west", lab(size: 8pt)[$(L, -L)$])
  let g = (0.5 * s, 0.32 * s)
  circle(g, radius: 0.07, fill: c.red, stroke: none)
  content((g.at(0) - 0.02, g.at(1) + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[$(x, y)$])
})

#problem([1], level: "hatten", title: [4本脚の机は、いつ1本浮くか], fuda: "8-1, 8-6, 8-7, 7-1", time: [60分], types: ([作図], [説明]))[
  正方形の天板の四隅に、同じ長さの4本の脚がついた机が、平らで水平な床に立っています。天板の中心の真下を原点として、床の上に $x$ 軸と $y$ 軸をとると、脚1〜4の下の端は図1の位置にあります。机と荷物を合わせた重さを $W$ とし、その重心は点 $(x, y)$ の真上にあります。

  脚 $i$ が床から受ける力は鉛直上向きで、その大きさを $F_i$ とします。床は脚を押し上げるだけで、下へ引っぱることはできないので、$F_i >= 0$ です。

  #zu([1], fig1, [上から見た机。脚1〜4は、1辺 $2 L$ の正方形の頂点にある。赤い点は、重心の真下の点。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　つり合いの式を、$bold(F) = (F_1, F_2, F_3, F_4)$ についての連立1次方程式に書きなさい。係数行列の階数を求め、つり合いの式だけでは、$bold(F)$ のどんな部分が決まらないかを答えなさい。また、$F_i >= 0$ を満たす解があるのは、$(x, y)$ がどんな範囲にあるときかを求めなさい。],
    [(2)　天板は曲がらず、4本の脚は、押されると縮む同じばね（ばね定数 $k$）だとみなします。縮みは $L$ に比べてとても小さく、天板がわずかに傾いても、脚と重心の水平の位置は変わらないとします。4本とも床についているとき、$F_1$、$F_2$、$F_3$、$F_4$ を求めなさい。],
    [(3)　(2) の机で、4本とも床についていられる $(x, y)$ の範囲を図に描き、その面積が (1) の範囲の面積の何倍かを答えなさい。また、$(x, y) = (3 L \/ 4, L \/ 2)$ のときの4つの力を求め、浮いている脚の下の端が、床からどれだけ離れているかを求めなさい。],
  )
]
