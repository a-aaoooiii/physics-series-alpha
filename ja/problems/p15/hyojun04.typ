#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第5節の例題と確認問題5.1・5.2 は、平面の円・円筒・球面の面要素。ここは、新しい曲面（ドーナツ）の面要素を自分で導き、発散が1の場を選んで、面積分だけから体積を出す。

// 図1：(a) 軸を含む断面（右半分）と角 θ、(b) 真上から見た図と角 φ
#let fig-torus = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a) 断面
  line((0, -1.45), (0, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((-0.3, 0), (4.6, 0), stroke: st)
  let (a, b) = (2.5, 1.05)
  circle((a, 0), radius: b, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.1pt))
  circle((a, 0), radius: 0.045, fill: c.ink, stroke: none)
  let th = 48deg
  let P = (a + b * calc.cos(th), b * calc.sin(th))
  line((a, 0), P, stroke: (paint: c.ink, thickness: 0.7pt))
  content((a + 0.2, 0.56), anchor: "south", lab(size: 8.5pt)[$b$])
  arc((a, 0), start: 0deg, stop: th, radius: 0.38, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.3))
  content((a + 0.46, 0.2), anchor: "west", lab(size: 8.5pt)[$theta$])
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  arr(P, (P.at(0) + 0.72 * calc.cos(th), P.at(1) + 0.72 * calc.sin(th)), color: c.green, w: 1.1pt)
  content((P.at(0) + 0.72 * calc.cos(th) + 0.08, P.at(1) + 0.72 * calc.sin(th)), anchor: "west", lab(size: 8.5pt, fill: c.green)[$hat(bold(n))$])
  line((0, -0.0), (a, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.75, -0.08), anchor: "north", lab(size: 8.5pt)[$a$])
  content((2.0, -1.6), anchor: "north", lab(size: 8pt)[(a) $z$ 軸を含む断面（右半分）])
  // (b) 真上から
  let ox = 8.0
  let k = 0.46
  circle((ox, 0), radius: (a + b) * k, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.1pt))
  circle((ox, 0), radius: (a - b) * k, fill: white, stroke: (paint: c.orange, thickness: 1.1pt))
  circle((ox, 0), radius: a * k, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((ox - 0.3, 0), (ox + 2.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((ox, -0.3), (ox, 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let ph = 52deg
  line((ox, 0), (ox + a * k * calc.cos(ph), a * k * calc.sin(ph)), stroke: (paint: c.ink, thickness: 0.7pt))
  circle((ox + a * k * calc.cos(ph), a * k * calc.sin(ph)), radius: 0.045, fill: c.ink, stroke: none)
  arc((ox, 0), start: 0deg, stop: ph, radius: 0.32, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.3))
  content((ox + 0.33, 0.24), anchor: "west", lab(size: 8.5pt)[$phi$])
  content((ox, -1.75), anchor: "north", lab(size: 8pt)[(b) 真上から見た図])
})

#problem([4], level: "hyojun", title: [ドーナツの表面積と体積を、皮だけから], fuda: "15-4, 15-5", time: [40分], types: ([長い計算],))[
  半径 $b$ の円を、その中心が $z$ 軸から距離 $a$（$a > b$）だけ離れたまま、$z$ 軸のまわりに1周させると、ドーナツの形の閉じた面ができます（図1）。この面を、2つの角 $theta$、$phi$ で次のように表します（どちらも0から $2 pi$ まで）。
  $ bold(r)(theta, phi) = ((a + b cos theta) cos phi, (a + b cos theta) sin phi, b sin theta) $
  ここでの $theta$ は、球座標の $theta$ ではなく、断面の円の中で、外側の水平な向きから測った角です。

  #zu([1], fig-torus, [ドーナツの面。(a) $theta$ は断面の円の中心から測った角。$hat(bold(n))$ は面の外向きの法線。(b) $phi$ は $x$ 軸から測った方位角。破線は、断面の円の中心がたどる円。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(r)_phi times bold(r)_theta$ を計算して、面要素 $dif S$ と外向きの法線 $hat(bold(n))$ を求めなさい。また、ドーナツの表面積を求めなさい。],
    [(2)　発散がどこでも1になる場を1つ選び、面積分だけを使って、ドーナツの体積を求めなさい。],
    [(3)　高さ $z$ の水平な平面でドーナツを切った切り口の面積を求め、それを $z$ について足し合わせて、(2) の体積を確かめなさい。],
    [(4)　表面のうち、外側の半分（$cos theta > 0$）と内側の半分（$cos theta < 0$）の面積を、それぞれ求めなさい。$a = 2 b$ のとき、外側は内側の何倍ですか。また、表面積の全体は、円周 $2 pi b$ の円を、まっすぐにどれだけの長さ動かしてできる筒の側面積と同じですか。外側が広く内側が狭いのに、そうなる理由を説明しなさい。],
  )
]
