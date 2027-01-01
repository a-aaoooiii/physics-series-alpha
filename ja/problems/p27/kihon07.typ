#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3 は、点の源が時間 τ だけ続き、その長さのまま音が届く。ここの源は一瞬だけ鳴るが、細長い。音が続く長さは源の形で決まり、聞こえた時刻から源の高さを逆に求める。

// 図1：まっすぐな線の源（高さ h）と、足もとから s 離れた人
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (s, h, z) = (3.0, 4.0 * 0.68, 1.5)
  line((-0.6, 0), (s + 1.0, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  line((0, 0), (0, h), stroke: (paint: c.orange, thickness: 2.4pt))
  line((0, z), (s, 0), stroke: (paint: c.blue, thickness: 1pt))
  line((0, h), (s, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  circle((0, z), radius: 0.08, fill: c.blue, stroke: none)
  circle((s, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((s + 0.14, 0.1), anchor: "south-west", lab(size: 8pt)[聞く人])
  content((1.35, 0.42), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$R$])
  // 寸法
  line((-0.95, 0.03), (-0.95, h), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((-1.05, h / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  line((-0.4, 0.03), (-0.4, z), stroke: (paint: c.blue, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.3))
  line((-0.5, z), (-0.05, z), stroke: (paint: c.blue, thickness: 0.4pt, dash: "dotted"))
  content((-0.47, z / 2), anchor: "east", lab(size: 8pt, fill: c.blue)[$z$])
  line((0.03, -0.25), (s, -0.25), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((s / 2, -0.32), anchor: "north", lab(size: 8pt, fill: c.sub)[$s$])
  content((0.14, h + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[いなずまの通り道])
})

#problem([7], level: "kihon", title: [雷鳴はなぜ長く鳴るのか], fuda: "27-7", time: [15分], types: ([見積もり], [説明]))[
  いなずまが走ると、通り道の空気が急に熱くなってふくらみ、音が出ます。通り道を、地面から高さ $h$ までまっすぐ立つ細い線とみなし、線のすべての点が、時刻0に同時に、一瞬だけ音を出すとします。人は、線の足もとから水平に $s$ だけ離れた地面で聞きます（図1）。音の速さは $c = 0.34$~km/s とし、光は一瞬で届き、地面ではね返る音はないとします。

  #zu([1], fig-k07, [線の形の音の源と、聞く人。高さ $z$ の点から人までの距離が $R$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$s = 2.4$~km、$h = 3.2$~km のとき、音が聞こえ始める時刻と、聞こえ終わる時刻、音が続く時間を求めなさい。],
    [(2)　原点の点の源が、時刻0に一瞬だけ音を出したときの波は、$G = delta(t - r \/ c) \/ (4 pi r)$ です（$r$ は原点からの距離）。線の源の強さを、長さあたり1とします。$G$ を線にそって重ね合わせ、積分の変数を、高さ $z$ から距離 $R$ に変えて、人に届く波が次の式になることを示しなさい。
      $ psi = c / (4 pi z) quad (z = sqrt(c^2 t^2 - s^2), quad 0 < z < h) $
      右辺の $z$ は、時刻 $t$ に届く音が出た高さです。この式から、音がはじめに大きく、だんだん小さくなることがわかります。その理由を、高さと距離の関係から説明しなさい。],
    [(3)　光が見えてから 6.0 s 後に雷鳴が聞こえ始め、4.0 s 続いて終わりました。いなずまの足もとまでの距離と、通り道の高さを見積もりなさい。また、線の1点から届く音は一瞬だけなのに、雷鳴が長く続くのはなぜですか。],
  )
]
