#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.1・10.4・到達テスト7(3) は、式と道が与えられていて、条件の計算と1周の仕事をする。ここは、矢印の図だけを見て、1周の仕事が0にならない道を自分で選ぶ。さらに、「いつも平行な力」が保存力であるための一般の性質を導く。

// 図1：3つの力の図。矢印の根元が、その力を受ける点。f は (x, y) => (Fx, Fy)、長さは力の大きさに比例
#let k10-panel(f, name) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.6pt)
  line((0, 0), (4.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.75), (0, 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.02, 0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for x in (0.6, 1.35, 2.1, 2.85) {
    for y in (-1.5, -0.75, 0, 0.75, 1.5) {
      let (u, v) = f(x, y)
      arr((x, y), (x + 0.21 * u, y + 0.21 * v), color: c.orange, w: 1pt, s: 0.42)
    }
  }
  content((1.9, -2.0), anchor: "north", lab(name))
}
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  group({ k10-panel((x, y) => (0, x), [ア]) })
  group({ translate((5.0, 0)); k10-panel((x, y) => (x, y), [イ]) })
  group({ translate((10.0, 0)); k10-panel((x, y) => (x, 0), [ウ]) })
})

#problem([10], level: "kihon", title: [矢印の図だけで、保存力でないと見抜く], fuda: "4-10, 4-9", time: [15分], types: ([作図], [説明]))[
  $x y$ 平面の $x > 0$ の部分で、位置だけで決まる力 $bold(F)$ がはたらいています。図1の3つは、その力の例です。矢印の根元がその力を受ける点で、矢印の長さは力の大きさに比例します。

  #zu([1], fig-k10, [位置だけで決まる3つの力。ア：いつも $+y$ の向きで、右へ行くほど強い。イ：原点から遠ざかる向きで、遠いほど強い。ウ：いつも $+x$ の向きで、右へ行くほど強い。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　図アに、辺が座標軸に平行な長方形の道を1つ描き、反時計回りに1周するあいだに力がする仕事が0にならないことを、図だけを使って説明しなさい。このことから、アの力について何が言えますか。次に、アの力が $bold(F) = (0, c x, 0)$、$c = 20$~N/m のとき、$x = 0.10$~m から $0.30$~m、$y = 0$ から $0.50$~m の長方形を反時計回りに1周する仕事を求めなさい。],
    [(2)　$c$ を正の定数として、イの力は $bold(F) = (c x, c y, 0)$、ウの力は $bold(F) = (c x, 0, 0)$ です。どちらも保存力であることを、ポテンシャルエネルギー $U$ を1つずつ見つけて示しなさい。アとウは、どちらもいつも同じ向きを向いた力なのに、ウだけが保存力です。2つの図の違いを、言葉で説明しなさい。],
    [(3)　空間のどこでも $y$ 軸に平行な力 $bold(F) = (0, F_y (x, y, z), 0)$ があります（$F_y$ の偏微分はなめらかとします）。この力が保存力なら、$F_y$ は $x$ にも $z$ にもよらないことを示しなさい。],
  )
]
