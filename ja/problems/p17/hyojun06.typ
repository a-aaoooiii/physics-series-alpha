#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「加速された電子の速さ」は、まっすぐ加速するときの速さだけを求める。ここは、電場に垂直な速度の成分が変わらないことから道すじの曲がりを求め、曲がった網で電子を1点に集める。
// 問題集 第14巻 標準7（段差で曲がる粒子）と (1) の式が同じ形になるが、そこでは循環座標から、ここでは電場が網に垂直なことから出し、集めることが主題。

// 図1：曲がった2枚の網と、軸に平行に来る電子
#let fig-mesh = cetz.canvas(length: 1.12cm, {
  import cetz.draw: *
  let R = 3.0
  let g = 0.13
  let mesh(rad, a) = curve(t => (R - rad * calc.cos(t * 1deg), rad * calc.sin(t * 1deg)), -a, a, stroke: (paint: c.ink, thickness: 1.1pt, dash: (2.2pt, 1.4pt)))
  mesh(R, 33)
  mesh(R - g, 34.6)
  // 軸
  line((-2.6, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((4.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  circle((R, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((R, -0.14), anchor: "north", lab[C（網の中心）])
  // 電子の道すじ
  let h = 1.05
  let a1 = calc.asin(h / R)
  let P = (R - R * calc.cos(a1), h)
  arr((-2.5, h), (P.at(0) - 0.02, h), color: c.blue, w: 1.2pt)
  circle((-2.5, h), radius: 0.07, fill: c.blue, stroke: none)
  content((-2.62, h), anchor: "east", lab(fill: c.blue)[電子])
  // 半径（法線）
  line((R, 0), P, stroke: (paint: c.sub, thickness: 0.5pt))
  line(P, (P.at(0) - 1.5 * calc.cos(a1), P.at(1) + 1.5 * calc.sin(a1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((1.72, 0.52), anchor: "south-west", lab[$R$])
  content((P.at(0) - 1.5 * calc.cos(a1) - 0.05, P.at(1) + 1.5 * calc.sin(a1)), anchor: "east", lab(size: 8pt, fill: c.sub)[網の法線])
  arc(P, start: 180deg - a1, stop: 180deg, radius: 0.8, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((P.at(0) - 0.88, h + 0.155), anchor: "east", lab(size: 8pt)[$alpha_1$])
  // h
  line((-1.0, 0.02), (-1.0, h - 0.03), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((-1.08, h / 2), anchor: "east", lab[$h$])
  // 領域の名前
  content((-1.7, -1.05), lab(size: 9pt)[ポテンシャル $V_1$])
  content((1.9, -1.05), lab(size: 9pt)[ポテンシャル $V_2$])
})

#problem([6], level: "hyojun", title: [電子を集める、曲がった網], fuda: "17-7, 2-1", time: [35分], types: ([作図], [説明]))[
  真空の中に、すき間のごく狭い2枚の細かい網があります。網は、どちらも点 C を中心とする球面の一部で、半径は $R$ とみなせます（図1）。左の網はポテンシャル $V_1$、右の網は $V_2$ に保たれています（$V_2 > V_1 > 0$）。左の網より左側の電子が通る範囲は、どこでもポテンシャルが $V_1$、右の網より右側は、どこでも $V_2$ です。電場があるのは2枚の網のすき間だけで、どこでも網の面に垂直です。

  電子は、ポテンシャルが0の場所で静かに放され、左側の範囲に入ってきます。網の糸には当たらず、すき間を通るあいだに横へずれる距離は無視します。重力も考えません。電子の質量を $m$、電荷を $-e$ とします。

  #zu([1], fig-mesh, [2枚の網の断面。電子は左から来る。点 C は、電子が進む側の軸の上にある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電子が網をこえる前と後の、網の法線と電子の速度がつくる角を $alpha_1$、$alpha_2$ とします。網の面にそう速度の成分が変わらない理由を述べ、$sqrt(V_1) sin alpha_1 = sqrt(V_2) sin alpha_2$ を示しなさい。],
    [(2)　軸に平行に、軸から距離 $h$ のところを進んできた電子を考えます。$h$ が $R$ よりずっと小さいとき、電子は網をこえたあと、$h$ によらず、軸の上の決まった1点を通ります。網からこの点までの距離 $f$ を、$V_1$、$V_2$、$R$ で表しなさい。],
    [(3)　$V_1 = 100$~V のとき、$V_2 = 400$~V と $225$~V のそれぞれについて、$f$ は $R$ の何倍ですか。$V_2 = 400$~V の場合に、軸に平行に来た3つの電子（1つは軸の上）の道すじを、点 C の位置も入れて描きなさい。],
    [(4)　網をそのままにして、左側を 400 V、右側を 100 V に変えます。$alpha_1$ がある角より大きい電子は、網をこえられません。その角を求め、こえられない理由を、網に垂直な向きの運動エネルギーで説明しなさい。],
    [(5)　(2) の $f$ の式には、電子の質量も電荷も入っていません。質量も電荷も電子とちがう負のイオンを、同じようにポテンシャル0の場所で静かに放すと、どこに集まりますか。理由も述べなさい。],
  )
]
