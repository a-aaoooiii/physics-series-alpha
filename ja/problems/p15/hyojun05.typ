#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 確認問題5.3 は、一様な場で、同じ縁をもつ半球と円板の流束が等しいことを見る。ここは、場所で変わる流れで放物面の面積分を直接計算し、さらに、発散が0でなくなると、器の体積の分だけ形によって違うことまで示す。

// 図1：床へ降りて横へ広がる流れの流線 s z = 一定 と、放物面の器（断面）
#let fig-bowl = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, h) = (1.7, 1.9)
  line((-3.6, 0), (3.6, 0), stroke: (paint: c.ink, thickness: 1.2pt))
  for i in range(0, 29) { line((-3.35 + 0.25 * i, 0), (-3.5 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // 流線 s = k/z
  for k in (0.45, 1.3, 2.5) {
    let zt = 2.95
    let zb = k / 3.5
    for sg in (1, -1) {
      line(..range(61).map(i => { let z = zt * calc.pow(zb / zt, i / 60); (sg * k / z, z) }), stroke: (paint: c.blue, thickness: 0.7pt))
      for f in (0.12, 0.8) {
        let z1 = zt * calc.pow(zb / zt, f)
        let z2 = zt * calc.pow(zb / zt, f + 0.03)
        arr((sg * k / z1, z1), (sg * k / z2, z2), color: c.blue, w: 0.7pt, s: 0.6)
      }
    }
  }
  // 器
  line(..range(61).map(i => { let s = -a + 2 * a * i / 60; (s, h * s * s / (a * a)) }), stroke: (paint: c.orange, thickness: 1.6pt))
  line((-a, h), (a, h), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  // 軸
  line((0, 0), (0, 3.25), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, h + 0.0), (a, h), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.5, h - 0.08), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8.5pt)[$a$]))
  line((a + 0.12, h), (2.95, h), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((2.85, 0), (2.85, h), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((2.95, 1.35), anchor: "west", lab(size: 8.5pt)[$h$])
  content((-2.35, 1.5), anchor: "east", lab(size: 8pt, fill: c.orange)[網の器])
  line((-2.3, 1.5), (-1.55, 1.5), stroke: (paint: c.orange, thickness: 0.5pt))
  content((-3.5, -0.2), anchor: "north-west", lab(size: 8pt)[床])
})

#problem([5], level: "hyojun", title: [器の形は関係ない、か？], fuda: "15-4, 15-5", time: [35分], types: ([説明],))[
  水平な床 $z = 0$ に向かって水が降りてきて、床の近くで横へ広がっています。床の上の1点を原点とし、鉛直上向きに $z$ 軸をとると、$z >= 0$ での水の速度は
  $ bold(v) = alpha (x z, y z, -z^2) $
  と表されます（$alpha$ は正の定数）。この流れの中に、網でできた器を置きます（図1）。器の口は $z = h$ にある半径 $a$ の円で、中心は $z$ 軸の上にあります。網は、流れを乱しません。

  #zu([1], fig-bowl, [降りてきて横へ広がる流れ（青の線は流線）と、網の器（橙）。破線は器の口。])

  $z$ 軸からの距離を $s$、方位角を $phi$ とします。網を通って出ていく水の体積は、外へ出る分から、中へ入ってくる分を引いた、正味の量で数えます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$op("div") bold(v)$ を求めなさい。また、器の口の円板を通って、1秒間に器へ入る水の体積を求めなさい。],
    [(2)　器が放物面 $z = h s^2 \/ a^2$（$0 <= s <= a$）の形のとき、網を通って1秒間に外へ出ていく水の体積を、面積分で直接求めなさい。結果が (1) と一致すること、また、口が同じなら器がどんな形でも同じ値になることを、ガウスの定理で説明しなさい。],
    [(3)　次に、水の中のどこでも、体積 1 m³ あたり1秒間に $c$（m³）の水が湧き出すようにすると、速度の場は $bold(v)' = alpha (x z, y z, -z^2) + (0, 0, c z)$ に変わりました（$c$ は正の定数で、$c < alpha h$）。口から入る水の体積と、放物面の器の網から出ていく水の体積、円錐 $z = h s \/ a$ の形の器の網から出ていく水の体積を、それぞれ求めなさい。2つの器で値が違う理由を、器の体積を使って説明しなさい。],
  )
]
