#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト8(4) は管の全体を誘電体で満たしたときの遮断振動数だけ、確認問題8.2 は遮断より下での減り方だけを問う。ここは途中で中身が変わる管での反射を境界条件から求め、斜めに進む平面波のフレネルの式・全反射と同じものであることを示す。

// 図1：上から見た導波管（横が z、縦が x）。z > 0 の側にプラスチック。空の側の平面波（赤）は、z = 0 に入射角 θ1 で当たる
#let fig-plug = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.7
  let W = 4.3
  let wall = (paint: c.ink, thickness: 1.6pt)
  rect((0, 0), (W, a), fill: c.blue-l, stroke: none)
  line((-W, 0), (W, 0), stroke: wall)
  line((-W, a), (W, a), stroke: wall)
  line((0, 0), (0, a), stroke: (paint: c.blue, thickness: 1.0pt))
  content((-W + 0.1, a - 0.22), anchor: "west", lab(size: 8pt)[空])
  content((W - 0.1, a - 0.22), anchor: "east", lab(size: 8pt)[プラスチック（$epsilon_upright(r)$）])
  // 空の側の平面波：sinθ1 = 0.8
  let th = calc.asin(0.8)
  let L = 1.05
  let p = (0, 0.62)
  line((-1.5, p.at(1)), (1.3, p.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let q = (p.at(0) - 0.72 * calc.cos(th), p.at(1) - 0.72 * calc.sin(th))
  arr(q, p, color: c.red, w: 1.1pt, s: 0.45)
  let th2 = calc.asin(0.8 / 1.4422)
  arr(p, (p.at(0) + 1.3 * calc.cos(th2), p.at(1) + 1.3 * calc.sin(th2)), color: c.red, w: 1.1pt, s: 0.45)
  arc(p, start: 180deg, stop: 180deg + th, radius: 0.36, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((p.at(0) - 0.62, p.at(1) - 0.2), lab(size: 8.5pt)[$theta_1$])
  content((p.at(0) + 0.95, p.at(1) + 0.2), lab(size: 8.5pt)[$theta_2$])
  // 幅と座標
  line((-W - 0.2, 0.03), (-W - 0.2, a - 0.03), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-W - 0.28, a / 2), anchor: "east", lab(size: 8.5pt)[$a$])
  arr((-3.6, -0.3), (-2.8, -0.3), color: c.sub, w: 0.6pt, s: 0.38)
  content((-2.74, -0.3), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$z = 0$])
})

#problem([9], level: "hyojun", title: [導波管の中の栓：遮断と全反射は同じこと], display: [導波管の中の栓：\ 遮断と全反射は同じこと], fuda: "24-1, 24-2, 24-3, 24-8", time: [35分], types: ([説明],))[
  幅 $a$（$0 < x < a$）の長方形の導波管の、$z > 0$ の側に、比誘電率 $epsilon_upright(r) = 2.08$ のプラスチックをすき間なくつめます（図1）。$z < 0$ の側は空です。壁は完全導体で、プラスチックは電波を吸収せず、比透磁率は1とします。$k_0 = omega \/ c$ と書きます。

  管の中を $+z$ へ進む $"TE"_10$ 波の、電場と磁場の強さは、どちらの側でも
  $ E_y = E_0 sin((pi x) / a) ee^(ii (k_z z - omega t)), quad H_x = -k_z / (mu_0 omega) E_y $
  です。$-z$ へ進む波では、$k_z$ を $-k_z$ に替えます。空の側の $k_z$ を $k_1$、つめた側の $k_z$ を $k_2$ とすると
  $ k_1^2 = k_0^2 - (pi / a)^2, quad k_2^2 = epsilon_upright(r) k_0^2 - (pi / a)^2 $
  です。また、$"TE"_10$ 波は、波数ベクトルが $(plus.minus pi \/ a, thin 0, thin k_z)$ の2つの平面波の重ね合わせです。これらは使ってかまいません。

  #zu([1], fig-plug, [上から見た導波管。$z > 0$ にプラスチックがつめてある。赤い矢印は、$"TE"_10$ 波を作る平面波の1つ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　空の側から $"TE"_10$ 波が来ます。$z = 0$ で $E_y$ と $H_x$ がつながることから、電場の反射の振幅の比が $r = (k_1 - k_2) \/ (k_1 + k_2)$ であることを示しなさい。また、図1の平面波の入射角 $theta_1$ と屈折角 $theta_2$ を使って、断面の波数 $pi \/ a$ が両側で同じことがスネルの法則にあたることと、$r$ が、次の s 偏光のフレネルの式と同じであることを確かめなさい。
    $ r_upright(s) = (n_1 cos theta_1 - n_2 cos theta_2) / (n_1 cos theta_1 + n_2 cos theta_2) $],
    [(2)　$pi \/ a = 0.80 k_0$ のとき、$k_1$ と $k_2$ を $k_0$ で表し、$r$ と反射率 $R$ を求めなさい。また、広い空間で、同じプラスチックの平らな面に電波を垂直に当てたときの反射率（$sqrt(2.08) approx 1.44$）と比べ、違いが出る理由を答えなさい。],
    [(3)　こんどは、つめた側から、空の側へ向かって波が来ます。空の側で波が進めない条件 $k_0 < pi \/ a$ は、つめた側の平面波が $z = 0$ の面に、臨界角より大きい角で当たる条件と同じであることを示しなさい。また、$a = 2.0$~cm、振動数 6.0 GHz のとき（$c = 3.00 times 10^8$~m/s）、両側の遮断振動数、空の側での場の減り方の定数 $kappa$ と $1 \/ kappa$、$abs(r)$ を求めなさい。],
    [(4)　「管が細すぎて、電波が通れない」ことと、「斜めすぎて、外へ出られない（全反射）」ことは、同じことの2つの言い方です。その意味を、波数の、境目に垂直な成分に注目して説明しなさい。],
  )
]
