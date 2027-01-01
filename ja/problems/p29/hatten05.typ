#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「流れる水の中の光」は、水の屈折率を1つの数とし、速度の合成の式に入れて c/n + v(1 − 1/n²) を出す。ここは屈折率が振動数で変わる物質で、波の角振動数と波数の変換を自分で導く。本編の式に項が1つ加わることと、位相速度と群速度がそれぞれ何に従うかを区別する。

// 図1：場面。実験室（S）の中を、物質（S′ に止まっている）が右へ V で流れ、光（波）が同じ向きに進む
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 7.2
  rect((0, -0.62), (W, 0.62), fill: c.blue-l, stroke: none)
  line((0, 0.62), (W, 0.62), stroke: (paint: c.sub, thickness: 0.8pt))
  line((0, -0.62), (W, -0.62), stroke: (paint: c.sub, thickness: 0.8pt))
  curve(x => (x, 0.18 + 0.2 * calc.sin(x * 2 * calc.pi / 0.62 * 1rad)), 0.1, 4.0, n: 220, stroke: (paint: c.orange, thickness: 1.1pt))
  arr((4.05, 0.18), (4.85, 0.18), color: c.orange, w: 1.1pt)
  content((4.95, 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[光（S で $omega$、$k$）])
  arr((0.4, -0.32), (1.3, -0.32), color: c.blue, w: 1.1pt)
  content((1.4, -0.32), anchor: "west", lab(size: 8pt, fill: c.blue)[物質の流れ $V$（S′ は物質と一緒に動く）])
  line((-0.4, -1.0), (W + 0.5, -1.0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.56, -1.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（実験室 S）])
})

#problem([5], level: "hatten", title: [流れる物質の中の光：色で変わる屈折率まで入れる], display: [流れる物質の中の光：\ 色で変わる屈折率まで入れる], fuda: "29-3, 29-7, 23-7", time: [75分], types: ([長い計算], [説明]))[
  透明な物質が、慣性系 S（実験室）に対して、$+x$ の向きに一定の速さ $V$ で流れています（図1）。物質と一緒に動く慣性系を S′ とします。S と S′ の原点は、時刻0に重なります。

  この物質の屈折率は、光の角振動数によって変わります。S′ で測った角振動数が $omega'$ の光に対する屈折率を $n(omega')$ とすると、S′ で測った波数は $k' = n(omega') omega' \/ c$ です（$c$ は真空中の光の速さ）。

  光は、流れと同じ $+x$ の向きに進む平面波とし、S で測った角振動数を $omega$、波数を $k$ とします。波の山が進む速さ（位相速度）は $omega \/ k$、短いパルスの包絡線が進む速さ（群速度）は $upright(d) omega \/ upright(d) k$ です。S′ でも、同じ式で決まります。

  #zu([1], fig1, [流れる物質の中を、流れと同じ向きに進む光。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　波の山の数は、どの慣性系で数えても同じです。そのため、同じできごとで計算した $k x - omega t$ と $k' x' - omega' t'$ の値は等しくなります。このことから、$omega$ と $k$ を、$omega'$、$k'$、$V$、$c$ で表しなさい。物質がないとき（$n = 1$）、$omega$ と $omega'$ の関係は、どんな現象の式になりますか。],
    [(2)　実験室で測った角振動数が $omega$ の光の位相速度を、$V$ の1次まで求めなさい。答えは、$omega$ での $n$ と $upright(d) n \/ upright(d) omega$ を使って表しなさい。真空中の波長を $lambda$ として、水では $n = 1.333$、$lambda (upright(d) n \/ upright(d) lambda) = -0.020$ とします。水が流れると、位相速度は $V$ の何倍だけ速くなりますか。$n$ が振動数によらないとしたときの値と比べなさい。],
    [(3)　S で測った群速度を、S′ で測った群速度 $v'_upright(g) = upright(d) omega' \/ upright(d) k'$ と $V$ で、近似をせずに表しなさい。位相速度についても、S と S′ の値を結ぶ式を求めなさい。この結果をもとに、(2) の答えに $upright(d) n \/ upright(d) omega$ の項が現れたわけを説明しなさい。],
  )
]
