#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題3.2 は、ボートの上をまっすぐ歩く人（重心だけを使う）。例題「腕を縮めて速く回る」は、決まった軸のまわりの角運動量だけを使う。ここは、円板が進みながら回るので、重心と、重心のまわりの角運動量の両方を使う。円板の上では元の印に戻っても、円板の向きと位置は戻らない。

// 図1：真上から見た円板と人
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((0, -0.12), anchor: "north", lab(size: 8pt)[円板の中心])
  line((0, 0), (R, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.95, 0.07), anchor: "south", lab(size: 8pt, fill: c.sub)[$R$])
  // 印と人
  line((R - 0.12, 0), (R + 0.12, 0), stroke: (paint: c.red, thickness: 1.6pt))
  content((R + 0.2, -0.06), anchor: "north-west", lab(size: 8pt, fill: c.red)[印])
  circle((R, 0.0), radius: 0.1, fill: c.blue, stroke: none)
  content((R + 0.2, 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[人（質量 $m$）])
  // 歩く向き
  arc((0, 0), start: 12deg, stop: 62deg, radius: R + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content(((R + 0.35) * calc.cos(48deg), (R + 0.35) * calc.sin(48deg)), anchor: "west", lab(size: 8pt, fill: c.blue)[ふちに沿って歩く])
  content((0, 0.95), lab(size: 8pt)[円板（質量 $M$）])
})

#problem([5], level: "hatten", title: [氷の上の円板のふちを、人が1周する], fuda: "5-3, 5-5, 5-9, 5-10", time: [75分], types: ([作図], [説明]))[
  なめらかで水平な氷の上に、質量 $M$、半径 $R$ の一様な円板が、留めずに置いてあります。円板のふちにつけた印のところに、質量 $m$ の人が立っています（図1）。はじめ、円板も人も止まっています。人は質点とみなし、人自身の向きが変わることによる角運動量は考えません。

  人が、円板のふちに沿って、真上から見て反時計回りに歩き出します。円板から見て、人が歩いた分の角（円板の中心から見て、印から人までの角）を $beta$ とします。$beta$ が1周分の $360 degree$ になると、人は印のところに戻ります。人の足は、円板の上ですべりません。

  #zu([1], fig1, [真上から見た図。人は、円板のふちに沿って反時計回りに歩く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　人が、止まった状態から角 $beta$ だけ歩いたとき、円板は、氷から見てどちら向きにどれだけの角を回っていますか。$M$、$m$、$beta$ で表しなさい。],
    [(2)　$M = 3 m$ のとき、人がちょうど1周して印に戻りました。氷から見て、円板の向きはどれだけ変わっていますか。また、氷から見た、人と円板の中心の道すじを図に描き、円板の中心が元の位置からどれだけずれたかを求めなさい。このあと、人が来た道を逆向きに歩いて1周すると、円板の向きと位置はどうなりますか。],
    [(3)　今度は、円板の中心を、なめらかな軸で氷に留めておきます。円板は、この軸のまわりに自由に回れます。$M = 3 m$ のとき、人が1周すると、円板はどれだけ回りますか。(2) と違う大きさになる理由と、(1)(2) では保存されたのに、ここでは保存されない量を答えなさい。また、水に浮かぶボートの上をまっすぐ往復して元の場所に戻ると、ボートは元どおりになります。円板の上を1周する (2) の場合は、どこが違いますか。],
  )
]
