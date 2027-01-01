#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.4 は、円運動を円の面の中の別の点のまわりで見て、できた式を確かめる。ここは基準の点が円の面の外（支点）にあって、角運動量の向きが回る。トルクの式から、知らない角速度を求める。

// 図1：糸でつるしたおもりが、水平な円の上を回る（斜め上から見た図。θ = 40° の縮尺）
#let fig-cone = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P3(x, y, z) = (x + 0.34 * y, z + 0.3 * y)
  let l = 3.2
  let th = 40deg
  let r = l * calc.sin(th)
  let h = -l * calc.cos(th)
  // z 軸と x 軸
  line(P3(0, 0, h), P3(0, 0, 0.95), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((-0.12, 0.88), anchor: "east", lab(size: 8pt, fill: c.sub)[$z$（鉛直上向き）])
  line(P3(0, 0, 0), P3(2.9, 0, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((2.97, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line(P3(0, 0, 0), P3(0, 2.6, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content(P3(0.05, 2.75, 0.02), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$y$])
  // 円
  curve(a => P3(r * calc.cos(a), r * calc.sin(a), h), 0deg, 360deg, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  // 回る向きの矢印
  curve(a => P3(r * calc.cos(a), r * calc.sin(a), h), 285deg, 322deg, stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content(P3(r * calc.cos(300deg), r * calc.sin(300deg), h - 0.12), anchor: "north-west", lab(fill: c.green)[角速度 $omega$])
  // 半径と中心
  line(P3(0, 0, h), P3(r, 0, h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle(P3(0, 0, h), radius: 0.045, fill: c.ink, stroke: none)
  content(P3(-0.08, 0, h - 0.02), anchor: "east", lab[C])
  // 糸とおもり
  line((0, 0), P3(r, 0, h), stroke: (paint: c.blue, thickness: 1.2pt))
  content((r / 2 + 0.1, h / 2 + 0.05), anchor: "west", lab(fill: c.blue)[$ell$])
  circle(P3(r, 0, h), radius: 0.15, fill: c.orange, stroke: none)
  content(P3(r + 0.24, 0, h), anchor: "west", lab(fill: c.orange)[おもり $m$])
  // 角 θ
  curve(a => (0.75 * calc.sin(a), -0.75 * calc.cos(a)), 0deg, th, stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.95 * calc.sin(th / 2) + 0.0, -1.0 * calc.cos(th / 2)), anchor: "center", lab[$theta$])
  // 支点
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.12, 0.05), anchor: "south-east", lab[O])
})

#problem([4], level: "hyojun", title: [円をえがくおもり：角運動量の矢印は回る], fuda: "5-4, 5-5", time: [35分], types: ([作図], [説明]))[
  長さ $ell$ の軽い糸の一端を、動かない支点 O に留め、もう一端に質量 $m$ のおもり（質点とみなす）をつけます。おもりは、糸を鉛直から一定の角 $theta$（$0 < theta < 90 degree$）だけ傾けたまま、水平な円の上を、上から見て反時計回りに、一定の角速度 $omega$ で回っています（図1）。

  O を原点とし、鉛直上向きに $z$ 軸をとります。時刻0におもりは $x z$ 平面の $x > 0$ の側にあるとします。円の中心を C、重力の加速度の大きさを $g$ とし、空気の抵抗は無視します。

  #zu([1], fig-cone, [支点 O から糸でつるしたおもりが、C を中心とする水平な円（緑の破線）の上を回る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻 $t$ でのおもりの位置と速度を成分で書き、O のまわりの角運動量 $bold(L)$ を成分で求めなさい。],
    [(2)　$bold(L)$ がいつも糸に垂直で、大きさが一定であることを示しなさい。また、時刻0、1周の時間の $1 \/ 4$、$1 \/ 2$ の3つの時刻での $bold(L)$ を、O から引いた矢印で図に描き、矢印がどう動くかを言葉で説明しなさい。],
    [(3)　O のまわりのトルクを求め、角運動量とトルクの関係から、$omega$ を $g$、$ell$、$theta$ で表しなさい。糸の張力の大きさは使わないこと。$ell = 0.40$~m、$theta = 60 degree$、$g = 9.8 space "m/s"^2$ のときの $omega$ も求めなさい。],
    [(4)　こんどは、円の中心 C のまわりの角運動量を求めなさい。「等速で円をえがいているのだから、角運動量は変わらない」という主張は正しいですか。O のまわりと C のまわりのトルクをくらべて答えなさい。],
  )
]
