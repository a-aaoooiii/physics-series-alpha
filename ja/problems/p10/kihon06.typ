#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題は四角い山1つ、第6節 ステップ2は長さの限られた波の列（k の側に山が2つ）、確認問題8.3(1) は2つのデルタ関数の和の変換。ここは x の側に幅のある山を2つ並べ、2つの長さ（間隔 d と幅 w）が、変換の細かい縞と全体のふくらみに分かれて現れることを、グラフを描いて読み分ける。

// 図1：x = ±d/2 を中心とする、幅 w・高さ1の四角い山
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (1.35, 1.35)
  let d = 4.05
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.9, 0), (4.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, h + 0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.15, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, h + 0.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  line((-0.06, h), (0.06, h), stroke: st)
  content((0.12, h), anchor: "west", lab(size: 8pt, fill: c.sub)[$1$])
  for x in (-d / 2, d / 2) {
    rect((x - w / 2, 0), (x + w / 2, h), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.3pt))
    line((x, 0), (x, h), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
    line((x - w / 2, h + 0.2), (x + w / 2, h + 0.2), stroke: (paint: c.orange, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
    content((x, h + 0.27), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$w$])
  }
  content((-d / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-d \/ 2$])
  content((d / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$d \/ 2$])
  line((-d / 2, -0.72), (d / 2, -0.72), stroke: (paint: c.green, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.4))
  content((0, -0.79), anchor: "north", lab(size: 8.5pt, fill: c.green)[$d$])
})

#problem([6], level: "kihon", title: [2つ並んだ山の変換], fuda: "10-5, 10-6", time: [20分], types: ([作図], [説明]))[
  幅 $w$、高さ1の四角い山が、$x = d \/ 2$ と $x = -d \/ 2$ を中心に2つ並んだ関数 $f(x)$ があります（$d > w$。図1）。

  #zu([1], fig-k06, [幅 $w$ の四角い山が、間隔 $d$ で2つ並んだ関数 $f(x)$。山のほかでは0。])

  原点を中心とする幅 $w$、高さ1の四角い山のフーリエ変換が $2 sin(k w \/ 2) \/ k$ であることと、関数を右へ $x_0$ だけずらすと、変換に $upright(e)^(-ii k x_0)$ がかかることは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$f$ のフーリエ変換が次の式になることを示しなさい。また、$k -> 0$ での値を求めなさい。
      $ tilde(f)(k) = (4 sin (k w \/ 2)) / k cos (k d) / 2 $],
    [(2)　$d = 3 w$ のとき、$0 <= k w <= 2 pi$ の範囲で $tilde(f)(k)$ のグラフを描きなさい。0になる $k w$ をすべて求め、$k w = 2 pi \/ 3$ と $4 pi \/ 3$ での値も入れなさい（$3 sqrt(3) \/ pi approx 1.65$）。],
    [(3)　(2) から、$w$ はそのままで $d$ だけを2倍にすると、グラフはどう変わりますか。$d$ はそのままで $w$ だけを半分にすると、どう変わりますか。細かい縞の間隔と、全体のふくらみの幅が、それぞれ $d$ と $w$ のどちらで決まるかを説明しなさい。],
    [(4)　左の山だけを裏返して、高さを $-1$ にします。変換を求めなさい。$k = 0$ で0になる理由を、グラフの面積で説明しなさい。],
  )
]
