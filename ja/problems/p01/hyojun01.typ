#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「車が離れていく速さ」と確認問題3.3は、1つの量の変わる速さを合成関数の微分で求める。ここはレンズの式で結ばれた2つの量（物体と像の位置）の速さの比を求め、比が場所で変わることと、限りなく大きくなるところを読む。

// 図1：凸レンズと物体・像（1目盛り 10 cm。a = 30 cm、b = 15 cm の縮尺）
#let fig-lens = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.9, 0), (2.5, 0), stroke: st)
  content((2.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  // レンズ
  line((0, -0.95), (0, 0.95), stroke: (paint: c.blue, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
  content((0, 1.05), anchor: "south", lab(fill: c.blue)[凸レンズ])
  // 焦点
  for xf in (-1, 1) {
    circle((xf, 0), radius: 0.045, fill: c.sub, stroke: none)
    content((xf, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[焦点])
  }
  // 物体と、その動く向き
  arr((-3, 0), (-3, 0.75), color: c.orange, w: 1.3pt)
  content((-3.12, 0.4), anchor: "east", lab(fill: c.orange)[物体])
  arr((-2.9, 0.62), (-2.2, 0.62), color: c.red, w: 0.9pt)
  content((-2.55, 0.68), anchor: "south", lab(fill: c.red)[速さ $u$])
  // 像
  arr((1.5, 0), (1.5, -0.375), color: c.orange, w: 1.3pt)
  content((1.62, -0.25), anchor: "west", lab(fill: c.orange)[像])
  // 距離 a、b
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((-3, -0.75), (0, -0.75), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((-1.5, -0.8), anchor: "north", lab[$a$])
  line((0, -0.75), (1.5, -0.75), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((0.75, -0.8), anchor: "north", lab[$b$])
  line((-3, -0.08), (-3, -0.85), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((1.5, -0.45), (1.5, -0.85), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([1], level: "hyojun", title: [レンズに近づく物体と、像の速さ], fuda: "1-2, 1-3", time: [25分], types: ([説明],))[
  焦点距離 $f$ の凸レンズの前の、レンズから距離 $a$（$a > f$）のところに物体を置くと、レンズの後ろの、レンズから距離 $b$ のところに、上下が逆さの像ができます（図1）。$a$、$b$、$f$ のあいだには、高校の物理で学ぶレンズの式
  $ 1 / a + 1 / b = 1 / f $
  が成り立ちます。また、像の大きさは物体の大きさの $b \/ a$ 倍です（この比を倍率と呼びます）。

  焦点距離 $f = 10$~cm のレンズに向かって、物体をレンズの軸に沿って、一定の速さ $u = 2$~cm/s で近づけていきます。時刻 $t$（s）での物体とレンズの距離を $a(t)$（cm）とすると、$dif a \/ upright(d) t = -u = -2$ です。

  #zu([1], fig-lens, [凸レンズの前に物体、後ろに像ができる。物体はレンズに向かって速さ $u$ で動く。図は $f = 10$~cm、$a = 30$~cm、$b = 15$~cm の縮尺。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$b$ を $a$ の式で表し、$dif b \/ upright(d) a$ を求めなさい。],
    [(2)　像とレンズの距離が変わる割合 $dif b \/ upright(d) t$ を、$a$、$f$、$u$ で表しなさい。像はレンズから遠ざかりますか、近づきますか。また、$a = 30$~cm、20 cm、15 cm のときの像の速さを求めなさい。],
    [(3)　像の速さが物体の速さに等しくなる $a$ を求めなさい。また、$a$ を $f$ に近づけていくと、像の位置と速さがどうなるかを説明しなさい。],
    [(4)　レンズの式の両辺を $t$ で微分して $dif b \/ upright(d) t = -(b \/ a)^2 (dif a \/ upright(d) t)$ を導き、(2) の結果と一致することを確かめなさい。また、この式を使って、像の速さが物体の速さの何倍かを、倍率という言葉で説明しなさい。],
  )
]
