#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題8.1(3)・到達テスト8(3) は、振り子の式で小角近似のずれの割合を求める。ここは反射した光の道すじに展開を使い、次の次数の項が、鏡の像のぼけとして目に見える大きさになることを調べる。

// 図1：球面の鏡と、軸に平行な光（反射した光はかかない）
#let fig-mirror = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 4.6
  let th = 27deg
  let M(a) = (R * calc.cos(a), R * calc.sin(a))
  line((-0.6, 0), (R + 0.75, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  content((R + 0.8, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  line(..range(61).map(i => M(-33deg + 66deg * i / 60)), stroke: (paint: c.blue, thickness: 1.8pt))
  content((M(-24deg).at(0) + 0.15, M(-24deg).at(1)), anchor: "west", lab(fill: c.blue)[鏡])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0, -0.1), anchor: "north", lab[O])
  circle((R, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((R + 0.1, -0.08), anchor: "north-west", lab[M])
  let p = M(th)
  line((0, 0), p, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((2.0, 1.12), anchor: "south-east", lab[$R$])
  line(..range(21).map(i => (0.8 * calc.cos(th * i / 20), 0.8 * calc.sin(th * i / 20))), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.9, 0.2), anchor: "west", lab[$theta$])
  arr((-0.6, p.at(1)), (1.6, p.at(1)), color: c.orange, w: 1.2pt)
  line((1.5, p.at(1)), p, stroke: (paint: c.orange, thickness: 1.2pt))
  content((-0.6, p.at(1) + 0.08), anchor: "south-west", lab(fill: c.orange)[軸に平行な光])
  circle(p, radius: 0.05, fill: c.ink, stroke: none)
  content((p.at(0) + 0.1, p.at(1) + 0.05), anchor: "south-west", lab[P])
  line((3.1, 0.03), (3.1, p.at(1) - 0.03), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((3.18, 0.75), anchor: "west", lab[$y$])
})

#problem([4], level: "hyojun", title: [球面の鏡は、光を1点に集めない], fuda: "2-1, 2-4, 2-8", time: [35分], types: ([作図], [見積もり]))[
  半径 $R$ の球面の内側を鏡にしました。球の中心を O、鏡の中央を M とし、直線 OM を鏡の軸と呼びます。軸に平行な光が、軸から $y$ だけ離れたところを進んできて、鏡の点 P で反射します（図1）。$y$ は $R$ よりずっと小さいとします。反射の法則（高校の物理）から、P に入ってくる光と直線 OP のなす角は、反射した光と直線 OP のなす角に等しくなります。光の波の性質によるぼけは考えません。

  #zu([1], fig-mirror, [球面の鏡と、軸から $y$ だけ離れて入ってくる光。$theta$ は OP と軸のなす角（大きくかいてある）。反射したあとの光は、かいていない。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　反射した光の道すじを作図しなさい。その光が軸と交わる点を Q とすると、$"OQ" = R \/ (2 cos theta)$ であることを示しなさい。],
    [(2)　鏡の中央から Q までの距離 MQ を、$y$ について2次まで展開しなさい。軸のごく近くを進む光が集まる点（焦点）を F とすると、F は M からどれだけ離れていますか。Q は、F から見て、鏡に近い側と遠い側のどちらにありますか。],
    [(3)　F を通り軸に垂直な面をとります。反射した光がこの面を通るとき、軸から離れている距離 $w$ を、$y$ のいちばん低い次数の項で表しなさい。また、$R = 2.0$~m、$y = 0.10$~m のときの FQ と $w$ を求めなさい。],
    [(4)　軸から $a$ 以内のところに入ってくる光だけを鏡に当てると、F を通る面には半径 $w$ の円い光ができます（$w$ は $y = a$ のときの値）。$R = 2.0$~m で、$w$ を $8.0 times 10^(-6)$~m まで小さくするには、$a$ を何 cm にすればよいですか。また、$a$ を半分にすると、$w$ と、集まる光の量は、それぞれ何倍になりますか。この2つを比べて、$a$ を小さくすることの損と得を説明しなさい。],
  )
]
