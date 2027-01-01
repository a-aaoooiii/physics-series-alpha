#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「水分子の双極子がつくる電場」・確認問題10.1(1)・10.3・到達テスト8(4) は、双極子モーメントを与えて電場・トルク・仕事を求めるか、電荷の並びから双極子モーメントを求める。ここは逆に、双極子モーメントと分子の形から中の電荷のかたよりを求め、双極子モーメントが0かどうかから分子の形を読み、イオンのそばで向きがそろうかを、ばらばらな動きのエネルギーと比べる。

// 図1：水分子の模型。O に −2δ、2つの H に +δ。腕の長さ b、腕のあいだの角 104.5°
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.65
  let t = 52.25deg
  let H1 = (b * calc.cos(t), b * calc.sin(t))
  let H2 = (b * calc.cos(t), -b * calc.sin(t))
  line((-0.5, 0), (2.1, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), H1, stroke: (paint: c.ink, thickness: 1.4pt))
  line((0, 0), H2, stroke: (paint: c.ink, thickness: 1.4pt))
  circle((0, 0), radius: 0.36, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((0, 0), lab(fill: c.blue)[$-2 delta$])
  content((-0.42, 0.12), anchor: "south-east", lab[酸素])
  for p in (H1, H2) {
    circle(p, radius: 0.25, fill: c.red-l, stroke: (paint: c.red, thickness: 1pt))
    content(p, lab(fill: c.red)[$delta$])
    content((p.at(0) + 0.34, p.at(1)), anchor: "west", lab[水素])
  }
  arc((0, 0), start: -t, stop: t, radius: 0.72, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.8, 0.1), anchor: "south-west", lab(size: 8pt)[$104.5 degree$])
  content((0.38, 0.8), anchor: "south-east", lab[$b$])
})

#problem([10], level: "kihon", title: [水分子の2本の腕], fuda: "17-10", time: [15分], types: ([見積もり], [説明]))[
  水分子を、3つの点電荷で表す簡単な模型を考えます（図1）。酸素の位置に $-2 delta$、2つの水素の位置に $delta$ ずつの電荷があるとします（$delta > 0$）。酸素から水素までの距離は $b = 0.096$~nm、酸素から見た2つの水素の向きのあいだの角は $104.5 degree$ とします。水分子の双極子モーメントの大きさは、$p = 6.2 times 10^(-30)$~C·m です。

  #zu([1], fig-k10, [水分子の模型。破線は、2つの水素のまん中を通る対称の軸。])

  $e = 1.60 times 10^(-19)$~C、$1 \/ (4 pi epsilon_0) = 8.99 times 10^9 "N" dot "m"^2"/C"^2$、$cos 52.25 degree = 0.612$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$delta$ を求めなさい。それは $e$ の何倍ですか。双極子モーメントの向きも答えなさい。],
    [(2)　二酸化炭素の分子では、炭素が正、2つの酸素が同じ大きさの負の電荷をもち、合計は0です。炭素から2つの酸素までの距離は等しく、双極子モーメントは0です。3つの原子は、どのように並んでいますか。また、双極子モーメントが0でないことから、水分子の形について何が言えますか。理由も説明しなさい。],
    [(3)　電荷 $+e$ の正のイオンから 0.30 nm のところに、水分子があります。水分子を、イオンの電場の中の双極子とみなします。エネルギーがいちばん低いのは、酸素と水素のどちらがイオンの側を向くときですか。そのときのエネルギーと、逆向きのときとの差を、eV で見積もりなさい。部屋の温度での、分子のばらばらな動きのエネルギーの目安を 0.03 eV とすると、向きはそろったままになると言えますか。],
  )
]
