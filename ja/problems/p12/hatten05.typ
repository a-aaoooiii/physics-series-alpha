#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第10節 ステップ5・確認問題10.2・10.3・到達テスト8 は、質量比が1や3の決まった値で、基準振動を求めて終わる。ここは質量比を文字のまま解き、下のおもりが軽い極限で、2つの角振動数が近づいてうなりになり、動きが乗り移ることを、時間・振れ幅・エネルギーで読む。

// 図1：上のおもりが重く、下のおもりが軽い2重振り子
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 1.6
  let a = 24deg
  let b = 40deg
  let P = (l * calc.sin(a), -l * calc.cos(a))
  let Q = (P.at(0) + l * calc.sin(b), P.at(1) - l * calc.cos(b))
  let dash = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  line((-0.7, 0), (0.7, 0), stroke: (paint: c.sub.darken(30%), thickness: 1pt))
  for i in range(7) { line((-0.6 + 0.2 * i, 0), (-0.48 + 0.2 * i, 0.12), stroke: (paint: c.sub, thickness: 0.5pt)) }
  line((0, 0), (0, -1.35), stroke: dash)
  line(P, (P.at(0), P.at(1) - 1.3), stroke: dash)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.3pt))
  line(P, Q, stroke: (paint: c.ink, thickness: 1.3pt))
  arc((0, 0), start: -90deg, stop: -90deg + a, radius: 0.85, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  arc(P, start: -90deg, stop: -90deg + b, radius: 0.6, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.22, -1.05), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$theta_1$])
  content((P.at(0) + 0.3, P.at(1) - 0.8), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$theta_2$])
  circle(P, radius: 0.2, fill: c.blue, stroke: none)
  circle(Q, radius: 0.09, fill: c.blue, stroke: none)
  content((P.at(0) + 0.28, P.at(1) + 0.05), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m_1$])
  content((Q.at(0) + 0.17, Q.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m_2$])
  content((P.at(0) / 2 + 0.08, P.at(1) / 2 + 0.05), anchor: "south-west", lab(size: 8.5pt)[$ell$])
  content(((P.at(0) + Q.at(0)) / 2 + 0.1, (P.at(1) + Q.at(1)) / 2 + 0.02), anchor: "south-west", lab(size: 8.5pt)[$ell$])
})

#problem([5], level: "hatten", title: [軽いおもりに、動きが乗り移る], fuda: "12-6, 12-10, 9-7", time: [65分], types: ([長い計算],))[
  長さ $ell$ の軽い棒2本と、2つのおもりで、2重振り子を作ります。上のおもりの質量は $m_1$、下のおもりの質量は $m_2$ です。2本の棒が鉛直下向きとなす角を、上から $theta_1$、$theta_2$ とします（図1）。振り子は1つの鉛直な平面の中で小さく振れ、支点とつなぎ目はなめらかで、空気の抵抗は無視します。重力の加速度の大きさを $g$ とし、次の2つの記号を使います。
  $ mu = m_2 / (m_1 + m_2), quad omega_0 = sqrt(g / ell) $

  #zu([1], fig1, [上のおもりが重く、下のおもりが軽い2重振り子。])

  #colbreak()
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　小さな振れの基準振動の角振動数を、$mu$ と $omega_0$ で表しなさい。また、それぞれの基準振動で、下の角の振れ幅は、上の角の振れ幅の何倍ですか。向きも答えなさい。],
    [(2)　下の棒は鉛直のまま、上の棒だけを小さな角 $theta_"s"$ だけ傾けて、静かにはなします。はなしてから時間 $t$ がたったときの $theta_1$ と $theta_2$ を求めなさい。また、$mu$ が1よりずっと小さいとき、上のおもりの振れ幅が、はじめてほとんど0になるまでの時間と、そのころの $theta_2$ の振れ幅を、$mu$、$omega_0$、$theta_"s"$ で表しなさい。],
    [(3)　$m_1 = 0.99$~kg、$m_2 = 0.010$~kg、$ell = 1.0$~m、$g = 9.8 space "m/s"^2$ のとき、(2) の時間は何 s で、$theta_2$ の振れ幅は $theta_"s"$ の何倍ですか（$sqrt(9.8) approx 3.13$）。この倍率を、エネルギーだけを使って説明しなさい。また、小さな振れとして計算してよいのは、$theta_"s"$ がどのくらいのときですか。],
  )
]
