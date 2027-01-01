#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.4 は、2つのおもり（1.0 kg と 2.0 kg）の2つの基底で運動エネルギーを a、b の式にする。ここは3つの物体で、重心の速度が成分として出ることを一般の質量で示し、くっつく衝突で失う運動エネルギーを、消えた成分の2乗として読む。

// 図1：レールの上の3つの物体（(3) の値）
#let fig-carts = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.6, 0), (9.6, 0), stroke: (paint: c.sub, thickness: 0.9pt))
  let cart(x, w, n, m) = {
    rect((x - w / 2, 0.02), (x + w / 2, 0.72), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    content((x, 0.37), lab[#n])
    content((x, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#m])
  }
  cart(1.0, 0.8, [1], [1.0 kg])
  cart(4.4, 1.1, [2], [2.0 kg])
  cart(7.6, 1.4, [3], [3.0 kg])
  arr((0.6, 1.02), (2.6, 1.02), color: c.orange, w: 1.2pt)
  content((1.6, 1.1), anchor: "south", lab(size: 8pt, fill: c.orange)[7 m/s])
  arr((4.15, 1.02), (4.65, 1.02), color: c.orange, w: 1.2pt)
  content((4.4, 1.1), anchor: "south", lab(size: 8pt, fill: c.orange)[1 m/s])
  arr((7.85, 1.02), (7.35, 1.02), color: c.orange, w: 1.2pt)
  content((7.6, 1.1), anchor: "south", lab(size: 8pt, fill: c.orange)[1 m/s])
  arr((8.7, 0.37), (9.5, 0.37), color: c.sub, w: 0.8pt)
  content((9.1, 0.53), anchor: "south", lab(size: 8pt, fill: c.sub)[正の向き])
})

#problem([7], level: "hyojun", title: [重心の運動と、三平方の定理], fuda: "8-7, 5-10", time: [35分], types: ([説明],))[
  まっすぐで水平な、なめらかなレールの上に、物体1、2、3 が左からこの順に並んで動いています。質量を $m_1$、$m_2$、$m_3$、右向きを正とした速度を $v_1$、$v_2$、$v_3$ とします。速度の組 $bold(v) = (v_1, v_2, v_3)$ を1つのベクトルと見て、2つの組 $bold(u)$、$bold(w)$ に、質量をかけた内積
  $ chevron.l bold(u), bold(w) chevron.r_m = m_1 u_1 w_1 + m_2 u_2 w_2 + m_3 u_3 w_3 $
  を入れます。この問題では、大きさ $abs(bold(u)) = sqrt(chevron.l bold(u)\, bold(u) chevron.r_m)$ も、直交するかどうかも、この内積で決めます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(w)_1 = (1, 1, 1)$ とします。$bold(v)$ を、$bold(w)_1$ の向きの部分 $V bold(w)_1$ と、$bold(w)_1$ に直交する残り $bold(v)'$ に分けます。$V$ と $bold(v)'$ の成分は、それぞれ何を表しますか。また、「$bold(w)_1$ に直交する」とは、$bold(v)'$ のどんな性質ですか。],
    [(2)　運動エネルギーの和 $K$ を、内積を使って表しなさい。また、3つの質量の和を $M$、重心から見た運動の運動エネルギーを $K'$ として、次の式を三平方の定理から示しなさい。
      $ K = 1 / 2 M V^2 + K' $],
    [(3)　$m_1 = 1.0$~kg、$m_2 = 2.0$~kg、$m_3 = 3.0$~kg とします。$bold(w)_2 = (2, -1, 0)$、$bold(w)_3 = (1, 1, -1)$ とすると、$bold(w)_1$、$bold(w)_2$、$bold(w)_3$ がたがいに直交することを確かめなさい。$bold(v) = (7, 1, -1)$（m/s。図1）を、この3つの線形結合で表し、その係数を使って $K$ を求めなさい。],
    [(4)　このあと、まず物体1が2に追いつき、くっついて1つになります。次に、それが物体3とぶつかり、3つともくっつきます。2回の衝突で失われる運動エネルギーを、それぞれ (3) の係数を使って求めなさい。また、1回目の衝突で変わるのが $bold(w)_2$ の係数だけである理由を、物体1と2がおよぼし合う力積を使って説明しなさい。],
  )

  #zu([1], fig-carts, [(3) のはじめの速度。矢印の長さは速さに比例しない。])
]
