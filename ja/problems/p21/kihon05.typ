#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.2(1) は、与えられた場で、円の循環と磁束の変化が合うことを確かめる。ここは逆に、箱の外で測った流束と循環から、中の電荷と通りぬける電流を読む。6面の循環をすべて足すと0になることから、電荷の保存と、磁束の合計が変わらないことを図で導く。

// 図1：箱と、前の面の縁をたどる向き（前の面の外向きの法線は、紙面の裏から表）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.5
  let (dx, dy) = (1.15, 0.85)
  let st = (paint: c.ink, thickness: 1pt)
  let hid = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  rect((0, 0), (L, L), stroke: st, fill: c.gray-l)
  line((0, L), (dx, L + dy), (L + dx, L + dy), (L, L), stroke: st)
  line((L + dx, L + dy), (L + dx, dy), (L, 0), stroke: st)
  line((0, 0), (dx, dy), stroke: hid)
  line((dx, dy), (L + dx, dy), stroke: hid)
  line((dx, dy), (dx, L + dy), stroke: hid)
  let m = 0.2
  for (p, q) in (((m, m), (L - m, m)), ((L - m, m), (L - m, L - m)), ((L - m, L - m), (m, L - m)), ((m, L - m), (m, m))) {
    arr(p, q, color: c.blue, w: 1.1pt, s: 0.5)
  }
  circle((L / 2, L / 2 - 0.35), radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  circle((L / 2, L / 2 - 0.35), radius: 0.04, fill: c.red, stroke: none)
  line((L / 2 - 0.15, L / 2 - 0.4), (-0.12, 0.45), stroke: (paint: c.red, thickness: 0.4pt))
  content((-0.18, 0.42), anchor: "east", lab(fill: c.red)[外向きの法線])
  content((-0.18, L * 0.7), anchor: "east", lab(fill: c.blue)[縁をたどる向き])
  content((L + dx + 0.15, L / 2 + dy), anchor: "west", lab[中の見えない箱])
})

#problem([5], level: "kihon", title: [箱の外の計器から、中の電荷と電流を言い当てる], fuda: "21-3", time: [20分], types: ([作図], [説明]))[
  中の見えない立方体の箱があります。箱は動きません。6つの面には、それぞれの面を通る電場の流束と磁束を、外向きを正として測る計器がついています。12本の辺には、辺にそった電場と磁場の線積分を測る計器がついているので、面の縁の4本の辺の値を足せば、縁を1周する循環がわかります。どの面でも、縁をたどる向きは、外向きの法線と右手の関係にとります（図1）。

  #zu([1], fig-k05, [箱と、前の面の縁をたどる向き。前の面の外向きの法線は、紙面の裏から表への向き。])

  $epsilon_0 = 8.85 times 10^(-12) space "C"^2 "/(N·m"^2")"$、$mu_0 = 1.26 times 10^(-6) space "N/A"^2$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ある時刻に、6つの面を通る電場の流束の合計が、毎秒 $2.26 times 10^8$~V·m の割合で減っていました。箱の中の電荷は、毎秒どれだけ変わっていますか。また、箱から外へ、合わせてどれだけの電流が流れ出していますか。],
    [(2)　同じ時刻に、前の面では、縁にそった磁場の循環が $1.26 times 10^(-9)$~T·m で、面を通る電場の流束は、毎秒 $6.0 times 10^7$~V·m の割合で減っていました。前の面を外向きに通る、電流と変位電流の和、変位電流、電流を、それぞれ求めなさい。],
    [(3)　磁場の循環を6つの面のすべてについて足すと、箱の中で何が起こっていても、0になります。となり合う面の縁をたどる向きを図に描いて、その理由を示しなさい。電場の循環でも同じです。この2つのことから、箱の中の電荷が保存することと、箱を通る磁束の合計が時間とともに変わらないことを、それぞれ導きなさい。],
  )
]
