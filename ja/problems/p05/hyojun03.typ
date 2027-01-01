#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.2（ボートの上を歩く人）は、水平の変位を1回だけ求める。ここは曲がった溝の中をすべる運動で、道すじの形（楕円）、速さ、溝が押す力までを、重心・運動量・エネルギーをつないで求める。

// 図1：お椀（半円の溝をもつ台）と、左のふちに置いた小物体
#let fig-bowl = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  let W = 2.5
  let H = 2.35
  // 床
  line((-4.2, -H), (4.6, -H), stroke: (paint: c.sub, thickness: 0.8pt))
  for k in range(0, 18) {
    line((-4.0 + k * 0.5, -H), (-4.2 + k * 0.5, -H - 0.17), stroke: (paint: c.sub, thickness: 0.4pt))
  }
  // お椀（外の四角から半円の溝を引いた形）
  let pts = ((-W, 0), (-R, 0))
  for i in range(0, 61) {
    let a = 180deg + 180deg * i / 60
    pts.push((R * calc.cos(a), R * calc.sin(a)))
  }
  pts += ((W, 0), (W, -H), (-W, -H))
  line(..pts, close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  // 中心 C と半径
  line((-R, 0), (R, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((0, 0.1), anchor: "south", lab[C])
  let q = 300deg
  line((0, 0), (R * calc.cos(q), R * calc.sin(q)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.62, -0.75), anchor: "west", lab[$R$])
  // 小物体
  circle((-R + 0.09, 0.0), radius: 0.1, fill: c.orange, stroke: none)
  content((-R, 0.18), anchor: "south", lab(fill: c.orange)[小物体 $m$])
  content((-1.0, -2.08), anchor: "center", lab[お椀 $M$])
  content((4.55, -H + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.sub)[なめらかな床])
})

#problem([3], level: "hyojun", title: [動くお椀の中をすべる小物体], fuda: "5-3", time: [40分], types: ([作図],))[
  なめらかで水平な床の上に、半径 $R$ の半円の溝をもつ台（お椀と呼びます）が置いてあります（図1）。お椀の質量は $M$ で、左右対称なので、お椀だけの重心は、溝の円の中心 C の真下にあります。溝の左のふちに質量 $m$ の小物体（大きさは無視できる）を置き、静かにはなします。はじめ、お椀も止まっています。

  溝もなめらかで、小物体は溝から離れません。お椀は、傾いたり床から浮いたりせずに、床の上をすべるだけです。運動は図1の面の中だけで起こり、空気の抵抗は無視します。重力の加速度の大きさを $g$ とします。

  #zu([1], fig-bowl, [半円の溝（中心 C、半径 $R$）をもつお椀と、溝の左のふちに置いた小物体。床と溝はどちらもなめらか。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　床から見た小物体の道すじが、楕円の下半分になることを示し、横の半分の幅と縦の半分の幅を求めなさい。],
    [(2)　$M = 3 m$ のとき、小物体の道すじを描き、小物体が左のふち・最下点・右のふちにあるときの、お椀の位置をかき入れなさい。小物体が左のふちから右のふちまで行くあいだに、小物体とお椀は、床に対してどちらへどれだけ動きますか。],
    [(3)　小物体が溝の最下点を通るときの、床から見た小物体の速さとお椀の速さを求めなさい。],
    [(4)　小物体が最下点を通る瞬間に、溝が小物体を押す力の大きさを求めなさい。],
  )
]
