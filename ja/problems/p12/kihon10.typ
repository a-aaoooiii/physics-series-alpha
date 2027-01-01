#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本文と確認問題10.3(1) は、近似しない方程式を出してから1次の近似をする。ここは順序を逆にして、ラグランジアンを先に2次まで近似してから微分し、同じ式が出ることと、T と U で残す次数の数え方が違う理由を問う。

// 図1：2重振り子
#let fig-k10 = cetz.canvas(length: 0.98cm, {
  import cetz.draw: *
  let l1 = 1.7
  let l2 = 1.45
  let t1 = 26deg
  let t2 = 50deg
  let p1 = (l1 * calc.sin(t1), -l1 * calc.cos(t1))
  let p2 = (p1.at(0) + l2 * calc.sin(t2), p1.at(1) - l2 * calc.cos(t2))
  let rod = (paint: c.sub.darken(30%), thickness: 1pt)
  let dl = (paint: c.sub, thickness: 0.4pt, dash: "dashed")
  line((-0.9, 0), (0.9, 0), stroke: (paint: c.sub, thickness: 1.4pt))
  line((0, 0), (0, -l1 - 0.2), stroke: dl)
  line(p1, (p1.at(0), p1.at(1) - 1.25), stroke: dl)
  line((0, 0), p1, stroke: rod)
  line(p1, p2, stroke: rod)
  arc((0, 0), start: -90deg, stop: -90deg + t1, radius: 0.8, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  arc(p1, start: -90deg, stop: -90deg + t2, radius: 0.55, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.2, -0.86), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$theta_1$])
  content((p1.at(0) + 0.3, p1.at(1) - 0.58), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$theta_2$])
  circle(p1, radius: 0.13, fill: c.blue, stroke: none)
  circle(p2, radius: 0.13, fill: c.blue, stroke: none)
  content((p1.at(0) + 0.22, p1.at(1) + 0.08), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m_1$])
  content((p2.at(0) + 0.22, p2.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m_2$])
  content((p1.at(0) * 0.5 + 0.12, p1.at(1) * 0.5 + 0.08), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$ell_1$])
  content(((p1.at(0) + p2.at(0)) * 0.5 + 0.1, (p1.at(1) + p2.at(1)) * 0.5 + 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[$ell_2$])
})

#problem([10], level: "kihon", title: [先に近似してから微分する], fuda: "12-10, 2-4", time: [20分], types: ([説明],))[
  長さ $ell_1$、$ell_2$ の軽い棒と、質量 $m_1$、$m_2$ のおもりをつないだ2重振り子が、1つの鉛直な平面の中で振れます（図1）。

  #zu([1], fig-k10, [2本の棒が鉛直下向き（破線）となす角を $theta_1$、$theta_2$ とする。])

  運動エネルギーとポテンシャルエネルギーは
  $ T &= 1 / 2 (m_1 + m_2) ell_1^2 dot(theta)_1^2 + 1 / 2 m_2 ell_2^2 dot(theta)_2^2 + m_2 ell_1 ell_2 dot(theta)_1 dot(theta)_2 cos(theta_1 - theta_2) \
    U &= -(m_1 + m_2) g ell_1 cos theta_1 - m_2 g ell_2 cos theta_2 $
  で、近似しないラグランジュ方程式は、次の2本です（どちらも使ってかまいません）。
  $ (m_1 + m_2) ell_1 dot.double(theta)_1 + m_2 ell_2 dot.double(theta)_2 cos(theta_1 - theta_2) + m_2 ell_2 dot(theta)_2^2 sin(theta_1 - theta_2) + (m_1 + m_2) g sin theta_1 = 0 $
  $ ell_2 dot.double(theta)_2 + ell_1 dot.double(theta)_1 cos(theta_1 - theta_2) - ell_1 dot(theta)_1^2 sin(theta_1 - theta_2) + g sin theta_2 = 0 $
  振れは小さく、$theta_1$、$theta_2$ と、その時間微分 $dot(theta)_1$、$dot(theta)_2$、$dot.double(theta)_1$、$dot.double(theta)_2$ を、どれも同じ程度に小さい量とみなします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$T$ と $U$ を、これらの小さい量について2次まで残した近似の式で書きなさい。],
    [(2)　(1) の近似したラグランジアンから、$theta_1$ と $theta_2$ のラグランジュ方程式を出しなさい。それが、上の2本の方程式を、小さい量について1次まで残したものと一致することを確かめなさい。],
    [(3)　$T$ では $cos(theta_1 - theta_2) approx 1$ としてよいのに、$U$ で $cos theta approx 1$ とすると誤りになるのはなぜですか。$U$ で $cos theta approx 1$ としたときに出る方程式も示して、説明しなさい。],
    [(4)　$m_1 = m_2$、$ell_1 = ell_2 = ell$ とします。「2本の棒が、いつもまっすぐ1本に並んだまま（$theta_1 = theta_2$）小さく振れる」動きは、止まったままの場合のほかには起こらないことを示しなさい。],
  )
]
