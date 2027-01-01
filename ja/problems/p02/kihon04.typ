#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.3(2) は arctan 2x の微分の計算だけ、第1巻 第3節の例題「車が離れていく速さ」は距離の変わる速さ。ここは車を追うカメラの「向きの角」の変わる速さを arctan で書いて微分し、グラフに描き、式の中の2つの 1/L の意味を図で読む。

// 図1：真上から見た図。カメラから道までが a、車までが L、向きの角が φ
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, x) = (2.3, 3.1)
  // 道
  line((-3.4, a), (5.6, a), stroke: (paint: c.ink, thickness: 1.2pt))
  content((-3.4, a + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.sub)[まっすぐな道])
  // 垂線と、車への線
  line((0, 0), (0, a), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (x, a), stroke: (paint: c.blue, thickness: 1.2pt))
  // 直角の印
  line((0.16, a), (0.16, a - 0.16), (0, a - 0.16), stroke: (paint: c.sub, thickness: 0.6pt))
  // 角 φ
  let ph = calc.atan2(a, x)
  line(..range(21).map(i => { let q = ph * i / 20; (0.75 * calc.sin(q), 0.75 * calc.cos(q)) }), stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.42, 0.98), lab[$phi$])
  // カメラと車
  rect((-0.2, -0.26), (0.2, 0.02), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt), radius: 1.5pt)
  content((0.32, -0.14), anchor: "west", lab[カメラ])
  rect((x - 0.32, a - 0.15), (x + 0.32, a + 0.15), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt), radius: 2pt)
  content((x, a + 0.24), anchor: "south", lab[車])
  arr((x + 0.42, a + 0.22), (x + 1.7, a + 0.22), color: c.orange)
  content((x + 1.78, a + 0.26), anchor: "west", lab(fill: c.orange)[$v = 24$~m/s])
  // 長さ
  content((-0.1, a / 2), anchor: "east", lab[$a = 12$~m])
  content((x / 2 + 0.18, a / 2 - 0.1), anchor: "north-west", lab(fill: c.blue)[$L$])
  content((x / 2 - 0.05, a - 0.1), anchor: "north", lab(size: 8pt)[$v t$])
})

#problem([4], level: "kihon", title: [走る車を追うカメラの、向きの変わる速さ], fuda: "2-3, 1-3", time: [15分], types: ([作図], [説明]))[
  まっすぐな道を、車が一定の速さ $v = 24$~m/s で走っています。道から $a = 12$~m 離れたところにあるカメラが、向きを変えながら車を追います。車がカメラの真正面（カメラから道に下ろした垂線の足）を通る時刻を $t = 0$ とし、そのときの向きから測ったカメラの向きの角を $phi$ とします（図1）。車が真正面に来る前（$t < 0$）は $phi < 0$ です。車とカメラの大きさは考えません。角は弧度法で測ります。

  #zu([1], fig-k04, [真上から見た図。カメラは、いつも車のほうを向く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi$ を $t$ の式で表し、カメラの向きが変わる速さが $upright(d) phi \/ upright(d) t = v a \/ (a^2 + v^2 t^2)$ であることを示しなさい。],
    [(2)　$phi$ と $upright(d) phi \/ upright(d) t$ のグラフを、横軸の $t$ をそろえて上下に並べ、$-2 "s" <= t <= 2 "s"$ の範囲で描きなさい。$upright(d) phi \/ upright(d) t$ のいちばん大きな値と、その半分になる時刻、その時刻の $phi$ も求めなさい。],
    [(3)　カメラから車までの距離を $L$ とすると、$upright(d) phi \/ upright(d) t = v a \/ L^2 = (v dot a \/ L) dot (1 \/ L)$ と書けることを示しなさい。また、$v dot a \/ L$ と、そのあとの $1 \/ L$ が、それぞれ何を表すかを、図を使って説明しなさい。],
  )
]
