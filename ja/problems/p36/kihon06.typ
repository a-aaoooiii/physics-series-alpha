#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.1 は、1種類の原子の金属。確認問題6.3 は、間隔 ε を与えて熱容量を求める。図6.1 の表も1種類の原子だけ。ここは、化合物の原子を数えて予言し、1つの温度の値から逆に ε を読み、別の温度の値を言い当てる。

// 図1：C/k_B = x²e^(−x)/(1 − e^(−x))²、x = ε/(k_BT)。横は k_BT/ε（1 が 3.6 cm）、縦は 1 が 3.1 cm。目盛りの線は 0.1 ごと。下の表は同じ式の値
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.6
  let sy = 3.1
  let st = (paint: c.sub, thickness: 0.5pt)
  for k in range(1, 22) {
    line((k * 0.1 * sx, 0), (k * 0.1 * sx, 1.05 * sy), stroke: (paint: c.line, thickness: if calc.rem(k, 5) == 0 { 0.6pt } else { 0.25pt }))
  }
  for k in range(1, 11) {
    line((0, k * 0.1 * sy), (2.15 * sx, k * 0.1 * sy), stroke: (paint: c.line, thickness: if calc.rem(k, 5) == 0 { 0.6pt } else { 0.25pt }))
  }
  line((0, 0), (2.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.14 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.27 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_upright(B) T \/ epsilon$])
  content((0, 1.15 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$C \/ k_upright(B)$])
  for (xv, t) in ((0.5, [0.5]), (1, [1.0]), (1.5, [1.5]), (2, [2.0])) {
    content((xv * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (yv, t) in ((0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8]), (1, [1.0])) {
    content((-0.1, yv * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  line((0, sy), (2.15 * sx, sy), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  fplot(t => {
    let x = 1 / t
    x * x * calc.exp(-x) / calc.pow(1 - calc.exp(-x), 2)
  }, 0.04, 2.15, sx: sx, sy: sy, n: 200, stroke: 1.4pt + c.blue)
})

#let fig-k06 = stack(dir: ttb, spacing: 7pt, fig-k06a, table(columns: (auto,) + (1.22cm,) * 9, align: center, inset: (x: 3pt, y: 4pt), stroke: 0.5pt + c.sub,
  [$k_upright(B) T \/ epsilon$], [0.2], [0.3], [0.4], [0.5], [0.6], [0.8], [1.0], [1.5], [2.0],
  [$C \/ k_upright(B)$], [0.171], [0.426], [0.609], [0.724], [0.797], [0.879], [0.921], [0.964], [0.979],
))

#problem([6], level: "kihon", title: [食塩 1 mol の熱容量は、$3 R$ か $6 R$ か], fuda: "36-6", time: [20分], types: ([説明],))[
  298 K での、4つの固体の定圧モル熱容量 $c_P$ が、次の表の値だとします（塩化ナトリウムは食塩のことです）。どれも、陽イオンと陰イオンが規則正しく並んだ結晶です。イオンの電荷が大きいほど、となりどうしの結合は強くなります。

  #align(center, table(columns: (auto, auto, auto, auto), align: (left, center, center, left), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
    [固体], [$c_P$], [イオンの電荷], [原子 1 mol の質量],
    [塩化ナトリウム NaCl], [50.5], [$+e$ と $-e$], [Na 23.0 g、Cl 35.5 g],
    [塩化カリウム KCl], [51.3], [$+e$ と $-e$], [K 39.1 g、Cl 35.5 g],
    [酸化マグネシウム MgO], [37.2], [$+2 e$ と $-2 e$], [Mg 24.3 g、O 16.0 g],
    [酸化アルミニウム Al#sub[2]O#sub[3]], [79.0], [$+3 e$ と $-2 e$], [Al 27.0 g、O 16.0 g],
  ))

  $c_P$ の単位は J/(mol·K) です。固体なので、定積モル熱容量との差は小さいとして、区別しません。気体定数は $R = 8.314$~J/(mol·K) です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　等分配則から、4つの固体のモル熱容量を、$R$ を単位として予言しなさい。「1 mol は NaCl が 1 mol のことだから、予言は $3 R$ である」という考えは、なぜ誤りですか。],
    [(2)　表の値が、予言の何倍かを求めなさい。予言よりはっきり小さい固体について、小さくなる理由を説明しなさい。],
    [(3)　酸化マグネシウムのどの振動も、同じ間隔 $epsilon$ のとびとびのエネルギーだけをとる、いちばん簡単な模型を考えます（$epsilon$ は温度によりません）。この模型では、振動1つの熱容量 $C$ は図1の曲線になります。表の値から $epsilon \/ (k_upright(B) T)$ と $epsilon \/ k_upright(B)$ を読みとり、1000 K でのモル熱容量を予想しなさい。],
  )

  #zu([1], fig-k06, [間隔 $epsilon$ のとびとびのエネルギーをとる振動1つの熱容量（青）と、その値の表。破線は等分配則の値。])
]
