#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「ポテンシャルエネルギーの谷の近く」は、2次の項が0のときは「ばねの形にはならない」と断るだけで、周期の計算は例題「ばねにつながれた物体が進む時間」のばねの場合だけ。ここは、2次の項が消えて4次の項だけが残る谷の周期を、次元解析で形まで、積分の近似で数まで決める。

// 図1：上から見た図。溝（y 軸）の中の物体と、左右に a ずつ離れた点に固定した2本のばね
#let spring(p, q, n: 9, w: 0.11, lead: 0.28, color: c.ink) = {
  import cetz.draw: *
  let (x0, y0) = p
  let (x1, y1) = q
  let L = calc.sqrt(calc.pow(x1 - x0, 2) + calc.pow(y1 - y0, 2))
  let (ex, ey) = ((x1 - x0) / L, (y1 - y0) / L)
  let pt(s, h) = (x0 + ex * s - ey * h, y0 + ey * s + ex * h)
  let pts = (pt(0, 0), pt(lead, 0))
  let m = 2 * n
  for i in range(m) {
    pts.push(pt(lead + (L - 2 * lead) * (i + 0.5) / m, if calc.even(i) { w } else { -w }))
  }
  pts.push(pt(L - lead, 0))
  pts.push(pt(L, 0))
  line(..pts, stroke: (paint: color, thickness: 0.8pt))
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.9
  let y = 1.25
  let gray = (paint: c.sub, thickness: 0.5pt)
  // 溝
  rect((-0.17, -0.75), (0.17, 2.15), fill: c.gray-l, stroke: none)
  line((-0.17, -0.75), (-0.17, 2.15), stroke: gray)
  line((0.17, -0.75), (0.17, 2.15), stroke: gray)
  line((0, 2.15), (0, 2.6), stroke: gray, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.12, 2.55), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  // y = 0 の線と a
  line((-a, 0), (a, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.25, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$y = 0$])
  for sg in (-1, 1) {
    line((sg * 0.22, -0.55), (sg * a, -0.55), stroke: gray, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    content((sg * 0.55 * a, -0.62), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  }
  // ばね
  spring((-a, 0), (0, y))
  spring((a, 0), (0, y))
  circle((-a, 0), radius: 0.07, fill: c.ink, stroke: none)
  circle((a, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-a, -0.14), anchor: "north", lab(size: 8pt)[固定])
  content((a, -0.14), anchor: "north", lab(size: 8pt)[固定])
  circle((0, y), radius: 0.15, fill: c.blue, stroke: none)
  content((0.3, y + 0.22), anchor: "west", lab(size: 8pt, fill: c.blue)[物体（質量 $m$）])
  content((-1.75, 0.98), anchor: "south-east", lab(size: 8pt)[ばね定数 $k$、自然の長さ $ell_0$])
  content((-0.28, 2.05), anchor: "east", lab(size: 8pt, fill: c.sub)[溝])
})
#problem([2], level: "hatten", title: [どんなに小さく揺らしても、ばねにならない谷], fuda: "2-3, 2-4, 2-8, 1-10", time: [70分], types: ([長い計算], [作図]))[
  水平な机の上に、まっすぐでなめらかな溝があり、質量 $m$ の小さな物体が、この溝の中だけを動きます。溝を $y$ 軸とします。物体には、同じばね（ばね定数 $k$、自然の長さ $ell_0$）を2本つけます。それぞれのもう一方の端は、$y = 0$ の点から溝に垂直に、左右へ $a$ ずつ離れた机の上の点に固定します（図1）。

  ばねは、のびるときも縮むときも、まっすぐのままだとします。溝の壁は、物体を溝に垂直な向きにだけ押します。摩擦、空気の抵抗、ばねの質量、物体の大きさは無視します。2本のばねが、どちらも自然の長さのときのポテンシャルエネルギーを0とします。

  #zu([1], fig1, [机を上から見た図。物体は溝（$y$ 軸）の中だけを動く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　物体のポテンシャルエネルギー $U(y)$ を求め、$a > ell_0$、$a = ell_0$、$a < ell_0$ のそれぞれの場合について、エネルギー図を描きなさい。また、$y = 0$ の近くでの小さな揺れが、1本のばねにつながれた物体の揺れと同じになるのは、どの場合ですか。そのときの、ばね定数にあたる値も求めなさい。],
    [(2)　$a = ell_0$ とします。物体を $y = A$ の位置（$A$ は $a$ よりずっと小さい正の数）で静かに離すと、物体は往復します。その周期 $T$ を、$y = 0$ の近くでの $U$ の形と次元解析から
      $ T = C times (m"、"k"、"a"、"A "のべきの積") $
      の形で求めなさい（$C$ は次元をもたない数で、ここでは残してよい）。$A$ を半分にすると、周期は何倍になりますか。],
    [(3)　力学的エネルギー保存則を使って (2) の $C$ を定積分で表し、その値を有効数字2けたで求めなさい（$pi = 3.142$、$sqrt(3) = 1.732$）。端で被積分関数が限りなく大きくなるときは、端を少しずらした積分の極限を考えます。また、$m = 0.10$~kg、$k = 40$~N/m、$a = ell_0 = 0.20$~m、$A = 2.0$~cm のときの周期を求めなさい。],
  )
]
