#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「円の上を回る点」と確認問題7.3 は、z = Ae^(iωt) や e^(λt) の式が与えられていて、それを読む。ここは「隣を向いて進む」という規則だけから dz/dt を複素数で書き、r と θ の変わり方に分けて、らせんの式を自分で導く。

// 図1：はじめの配置。正方形の頂点の4匹と、はじめに進む向き。1匹の z と、実軸・虚軸
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-R - 0.3, 0), (R + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -R - 0.25), (0, R + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, R + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  let P = range(4).map(k => (R * calc.cos(k * 90deg), R * calc.sin(k * 90deg)))
  line(..P, close: true, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  for k in range(4) {
    let (x, y) = P.at(k)
    let (u, v) = P.at(calc.rem(k + 1, 4))
    line((x, y), (x + 0.42 * (u - x), y + 0.42 * (v - y)), stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
    circle((x, y), radius: 0.09, fill: if k == 0 { c.blue } else { c.ink }, stroke: none)
  }
  content((R + 0.06, -0.27), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$t = 0$ での $z$])
  content((-R / 2 - 0.12, -R / 2 - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$b$])
})
#problem([4], level: "hatten", title: [4匹の虫の追いかけっこ], fuda: "2-2, 2-6, 2-7, 2-8", time: [70分], types: ([作図], [見積もり]))[
  1辺の長さ $b$ の正方形の4つの頂点に、虫（点とみなします）が1匹ずついます。4匹は時刻 $t = 0$ に同時に動き始め、どの虫も一定の速さ $v$ で、いつも、反時計回りの隣にいる虫のほうへまっすぐ進みます。はじめの配置とこの規則から、そのあとの動きはただ1つに決まるとします。

  正方形の中心を原点とする複素平面で考え、1匹の虫の位置を $z = r ee^(ii theta)$ と書きます。$r > 0$ と $theta$ は時刻の関数です。実軸は、$t = 0$ でのその虫の位置を通るようにとり、$t = 0$ で $theta = 0$ とします（図1）。

  #zu([1], fig1, [はじめの配置と、4匹が進み始める向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　4匹がいつも、原点を中心とする正方形の頂点にいる理由を説明しなさい。次に、$r$ と $theta$ の、時刻についての変化の割合を求めなさい。また、4匹が中心で出会うまでの時間と、1匹が進む道のりを求めなさい。],
    [(2)　1匹の虫がたどる道を、$r$ を $theta$ の関数として表し、描きなさい。出会う時刻に近づくと、虫が中心のまわりを回る回数が限りなく増えることを示しなさい。また、$b = 1$~m のとき、中心からの距離が原子の大きさ（$10^(-10)$~m）になるまでに、虫は何周しますか（$ln 2 = 0.69$、$ln 10 = 2.30$）。],
    [(3)　今度は、中心から $r_0$ の距離にある正 $n$ 角形の頂点に、虫が1匹ずついて、同じ規則で動きます（$n = 2$ のときは、中心をはさんで向かい合う2点とします）。出会うまでの時間と、道の式を求めなさい。$n$ が大きいとき、出会うまでの時間と、1周するあいだに $r$ が縮む割合は、およそどうなりますか。$n = 2$ のときに何が起きるかも答えなさい。],
  )
]
