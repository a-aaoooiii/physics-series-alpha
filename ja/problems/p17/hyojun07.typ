#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題8.3 は、球を殻に分けて中心のポテンシャルを積分で求める。ここは積分の難しい立方体で、積分をせずに、大きさを変えたときの比と重ね合わせだけで、角と中心の値を比べ、球ではさんで見積もる。

// 図1：(a) 立方体の中心と角。(b) 角の小さな立方体を切り取ったもの。x 右、y 奥、z 上
#let P3(x, y, z) = (x + 0.45 * y, z + 0.32 * y)
#let face(pts, fill, col) = cetz.draw.line(..pts, close: true, fill: fill, stroke: (paint: col, thickness: 0.8pt))
#let fig-cube-a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.3
  let h = a / 2
  face((P3(0, 0, 0), P3(a, 0, 0), P3(a, 0, a), P3(0, 0, a)), c.red-l, c.ink)
  face((P3(a, 0, 0), P3(a, a, 0), P3(a, a, a), P3(a, 0, a)), c.red-l, c.ink)
  face((P3(0, 0, a), P3(a, 0, a), P3(a, a, a), P3(0, a, a)), c.red-l, c.ink)
  let st = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  for (p, q) in (
    (P3(0, 0, 0), P3(0, a, 0)), (P3(0, a, 0), P3(a, a, 0)), (P3(0, a, 0), P3(0, a, a)),
  ) { line(p, q, stroke: st) }
  circle(P3(h, h, h), radius: 0.075, fill: c.blue, stroke: none)
  content((P3(h, h, h).at(0), P3(h, h, h).at(1) - 0.12), anchor: "north", lab(fill: c.blue)[中心])
  circle(P3(a, 0, 0), radius: 0.075, fill: c.orange, stroke: none)
  content((a + 0.12, -0.06), anchor: "north-west", lab(fill: c.orange)[角])
  line((0, -0.22), (a, -0.22), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((h, -0.28), anchor: "north", lab[$a$])
})
#let fig-cube-b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.3
  let h = a / 2
  // 外側の3面（くぼみの形にぬく）
  face((P3(0, 0, 0), P3(a, 0, 0), P3(a, 0, h), P3(h, 0, h), P3(h, 0, a), P3(0, 0, a)), c.red-l, c.ink)
  face((P3(a, 0, 0), P3(a, a, 0), P3(a, a, a), P3(a, h, a), P3(a, h, h), P3(a, 0, h)), c.red-l, c.ink)
  face((P3(0, 0, a), P3(h, 0, a), P3(h, h, a), P3(a, h, a), P3(a, a, a), P3(0, a, a)), c.red-l, c.ink)
  // くぼみの3面
  face((P3(h, h, h), P3(a, h, h), P3(a, h, a), P3(h, h, a)), c.gray-l, c.ink)
  face((P3(h, 0, h), P3(h, h, h), P3(h, h, a), P3(h, 0, a)), c.gray-l, c.ink)
  face((P3(h, 0, h), P3(a, 0, h), P3(a, h, h), P3(h, h, h)), c.gray-l, c.ink)
  let q = P3(h, h, h)
  circle(q, radius: 0.085, fill: c.blue, stroke: none)
  line((q.at(0) + 0.1, q.at(1) + 0.03), (a + 1.35, 1.75), stroke: (paint: c.blue, thickness: 0.5pt))
  content((a + 1.4, 1.75), anchor: "west", lab(fill: c.blue)[へこんだ角])
  line((0, -0.22), (a, -0.22), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((h, -0.28), anchor: "north", lab[$a$])
})

#problem([7], level: "hyojun", title: [立方体の角と中心：積分しないで比べる], fuda: "17-8, 2-8", time: [30分], types: ([説明],))[
  1辺 $a$ の立方体の中に、電荷密度 $rho$（$rho > 0$）の電荷が一様に固定されています。まわりに、ほかの電荷はありません。無限遠を基準として、立方体の1つの角のポテンシャルを $phi_"角"$、中心のポテンシャルを $phi_"中"$ とします（図1(a)）。立方体のポテンシャルを積分で求めるのはたいへんなので、積分をせずに考えます。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
      fig-cube-a, fig-cube-b,
      [(a) 一様に帯電した立方体], [(b) 角の1つを切り取ったもの],
    )
  }, [(b) は、(3) で考える、角から1辺 $a \/ 2$ の小さな立方体を切り取った形。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi_"角" = C rho a^2 \/ epsilon_0$、$phi_"中" = C' rho a^2 \/ epsilon_0$ と書けることを説明しなさい。$C$ と $C'$ は、立方体の大きさによらない数です。],
    [(2)　立方体を8つの小さな立方体に分けて考え、$phi_"中"$ が $phi_"角"$ の何倍かを求めなさい。],
    [(3)　立方体の角の1つから、1辺 $a \/ 2$ の小さな立方体を、中の電荷ごと取り去ります。残りの電荷は動きません。もとの中心は、いまはへこんだ角になっています（図1(b)）。その点のポテンシャルは $phi_"角"$ の何倍ですか。],
    [(4)　厚さの無視できる、一様に帯電した正方形の板（面電荷密度 $sigma$）では、中心のポテンシャルは角の何倍ですか。また、太さの無視できる、一様に帯電したまっすぐな線では、まん中と端について同じ話ができません。その理由を説明しなさい。],
    [(5)　一様に帯電した半径 $R$ の球の中心のポテンシャルは $rho R^2 \/ (2 epsilon_0)$ です。立方体の中に収まるいちばん大きい球と、立方体を中に収めるいちばん小さい球を使って、$C'$ を上下からはさみなさい。また、立方体と同じ体積の球では、$C'$ にあたる数は 0.192 です。計算機で積分した $C'$ は 0.189 で、これより少し小さくなります。その理由を、電荷と中心の距離から説明しなさい。],
  )
]
