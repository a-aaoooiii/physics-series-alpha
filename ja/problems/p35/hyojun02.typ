#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第2節と到達テスト2(2) は1次元で、「遅いところほど長くいる」を確かめる。ここは2次元・3次元でそれがくずれることを、殻の体積と、段差を越えられる向きの割合の2通りで示す。

// 図1：左の部屋（U = 0）と右の部屋（U = U0）。粒子のエネルギー E = 4U0/3 を破線で示す
#let fig-step = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.2
  let e = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, 0), (3.4, e), fill: c.blue-l, stroke: none)
  rect((3.4, u), (6.8, e), fill: c.blue-l, stroke: none)
  rect((3.4, 0), (6.8, u), fill: c.gray-l, stroke: none)
  line((0, 0), (3.4, 0), (3.4, u), (6.8, u), stroke: 1.4pt + c.ink)
  line((0, 0), (0, 2.1), stroke: 1.4pt + c.ink)
  line((6.8, u), (6.8, 2.1), stroke: 1.4pt + c.ink)
  line((0, e), (6.8, e), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((6.95, e), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$E = 4 U_0 \/ 3$])
  content((6.95, u - 0.02), anchor: "west", lab(size: 8.5pt)[$U_0$])
  content((-0.12, 0), anchor: "east", lab(size: 8.5pt)[$0$])
  let dm = (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35)
  line((1.0, 0.03), (1.0, e - 0.03), stroke: (paint: c.blue, thickness: 0.6pt), mark: dm)
  content((1.12, 0.8), anchor: "west", lab(size: 8pt, fill: c.blue)[運動エネルギー])
  line((4.4, u + 0.03), (4.4, e - 0.03), stroke: (paint: c.blue, thickness: 0.6pt), mark: dm)
  content((4.52, (u + e) / 2), anchor: "west", lab(size: 8pt, fill: c.blue)[運動エネルギー])
  content((1.7, -0.12), anchor: "north", lab(size: 8.5pt)[左の部屋])
  content((5.1, -0.12), anchor: "north", lab(size: 8.5pt)[右の部屋])
})

#problem([2], level: "hyojun", title: [段差のある箱：どちら側に長くいるか], fuda: "35-2, 35-3, 35-6", time: [35分], types: ([説明],))[
  形も大きさも同じ2つの部屋が、段差でつながっています。質量 $m$ の粒子のポテンシャルエネルギーは、左で0、右で $U_0 > 0$ です（図1）。1つの粒子が、エネルギー $E = (4 \/ 3) U_0$ を保って動きます。力を受けるのは壁と段差だけで、段差では、段差の面に垂直な向きの力だけを受けます。壁はでこぼこで、長い時間のうちに、どちらの部屋でも粒子の向きは十分にまざるとします。

  #zu([1], fig-step, [2つの部屋のポテンシャルエネルギー（太線）と、粒子のエネルギー $E$（破線）。右の部屋では、運動エネルギーが小さい。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　右の部屋での速さは、左の部屋での速さの何倍ですか。部屋が1次元（どちらも長さ $L$ の線分）のとき、右にいる時間は左にいる時間の何倍かを、速さから求めなさい。],
    [(2)　部屋が $d$ 次元のとき、右にいる確率が左にいる確率の何倍かを、等重率の原理を使って $d$ の式で求め、$d = 1, 2, 3$ での値を書きなさい。半径 $r$ の $d$ 次元の球の体積は、$C_d r^d$（$C_d$ は定数）です。],
    [(3)　(2) を別の道で確かめます。左から段差に当たった粒子が右へ入れるのは、段差に垂直な向きから何度以内の向きで当たったときですか。当たる粒子のうち右へ入れるものの割合を、2次元と3次元で求め、部屋を行き来する回数のつり合いから (2) の値を出しなさい。段差に垂直な向きから角 $theta$ の向きで当たる回数は、2次元では $cos theta$ に、3次元では $cos theta sin theta$ に比例します（$sin theta$ は、角が $theta$ になる向きの多さの分です）。右からは、段差に当たればいつも左へ移れます。],
    [(4)　2次元の部屋に、同じ質量の粒子を11個入れ、ぶつかり合ってエネルギーをやりとりするとします（粒子の大きさは考えません）。段差を感じるのは目印をつけた1個だけで、ほかの10個のポテンシャルエネルギーは、どこでも0です。全体のエネルギーを $(4 \/ 3) U_0$ とすると、目印の粒子が右にいる確率は、左にいる確率の何倍ですか。1個だけのときと大きくちがう理由も説明しなさい。],
  )
]
