#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 目次案からの変更：振り子を2つから3つにした（問題集 第9巻 発展3 が、台車につるした2つの振り子で同じ角振動数と振れの移り変わりを扱うため）。3つにすると縮退が現れ、振れが移りきらない。
// 本編との違い：第4節の例題と到達テスト3は、台車と振り子1つを行列式で解く。ここは自由度4を、入れかえても同じ系であることと、運動量の保存だけでほどき、振れがどこまで移るかを求める。

// 図1：レールの上の台車につるした、3つの同じ振り子
#let fig-cart = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // レール
  line((-0.6, 2.6), (8.6, 2.6), stroke: (paint: c.sub, thickness: 1.2pt))
  // 台車
  for xw in (2.0, 6.0) {
    circle((xw, 2.76), radius: 0.15, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  }
  rect((1.3, 2.14), (6.7, 2.46), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line((2.0, 2.46), (2.0, 2.76), stroke: (paint: c.ink, thickness: 0.8pt))
  line((6.0, 2.46), (6.0, 2.76), stroke: (paint: c.ink, thickness: 0.8pt))
  content((4.0, 2.3), anchor: "center", lab(size: 8pt)[台車 $m_0$])
  // 振り子
  let l = 1.85
  for (i, x0, a) in ((1, 2.0, 24deg), (2, 4.0, 15deg), (3, 6.0, 10deg)) {
    line((x0, 2.14), (x0, 2.14 - l - 0.2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    let p = (x0 + l * calc.sin(a), 2.14 - l * calc.cos(a))
    line((x0, 2.14), p, stroke: (paint: c.ink, thickness: 0.8pt))
    circle(p, radius: 0.16, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((p.at(0) + 0.22, p.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[$m$])
    // 角の弧（鉛直から右へ）
    line(..range(0, 13).map(k => { let q = a * k / 12; (x0 + 1.05 * calc.sin(q), 2.14 - 1.05 * calc.cos(q)) }), stroke: (paint: c.blue, thickness: 0.7pt))
    content((x0 - 0.08, 2.14 - 1.0), anchor: "east", lab(size: 8pt, fill: c.blue)[$theta_#i$])
  }
  content((2.0 + l * calc.sin(24deg) * 0.62 + 0.1, 2.14 - l * calc.cos(24deg) * 0.5), anchor: "west", lab(size: 8pt)[$ell$])
  // x の向き
  arr((7.0, 2.3), (7.9, 2.3), color: c.green, w: 0.9pt)
  content((7.98, 2.3), anchor: "west", lab(size: 8pt, fill: c.green)[$x$])
})

#problem([3], level: "hyojun", title: [台車につるした3つの振り子：つながっていないのに、振れが移る], fuda: "13-1, 13-2, 13-4, 9-7", time: [40分], types: ([説明],))[
  なめらかで水平なレールの上を動く台車（質量 $m_0$、位置 $x$）から、同じ振り子を3つつるします（図1）。どの振り子も、長さ $ell$ の軽い糸の先に、質量 $m$ のおもりをつけたものです。おもりはレールを含む鉛直な面の中で動き、たがいにぶつかりません。糸が鉛直となす角 $theta_1$、$theta_2$、$theta_3$ は、レールの正の向きに振れるときを正とし、いつも小さいとします。空気の抵抗は考えません。重力加速度を $g$ とします。

  #zu([1], fig-cart, [レールの上の台車（質量 $m_0$、位置 $x$）につるした、3つの同じ振り子。振り子どうしは、じかにはつながっていない。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　一般化座標を $bold(eta) = (x, theta_1, theta_2, theta_3)$ の順に並べ、小さな振動の質量行列 $M$ と、ポテンシャルエネルギーの2階の偏微分の行列 $K$ を書きなさい。],
    [(2)　$K bold(a)_0 = bold(0)$ となる形 $bold(a)_0$ を見つけなさい。また、どんな系の小さな振動でも、$K bold(a)_0 = bold(0)$ なら、$delta bold(eta) = epsilon bold(a)_0$ が対称性で、$bold(a)_0^upright(T) M bold(dot(eta))$ が保存されることを示しなさい。この系では、それは何を表しますか。],
    [(3)　3つの振り子のうち、どの2つを入れかえても、系は変わりません。このことを手がかりに、残りの基準振動の形と角振動数を、$det(K - omega^2 M)$ を展開せずに求めなさい。],
    [(4)　台車を止め、振り子1だけを小さな角 $theta_0$ 傾けて、全部を同時に静かにはなします。3つの角の動きを求めなさい。$m_0 = 50 m$ で、支点を止めたときの振り子の周期が 2.0 s のとき、振り子1の振れ幅が初めていちばん小さくなるのは、およそ何秒後ですか（$m \/ m_0$ の1次までの近似でよい）。そのとき、振り子1に残っている振動のエネルギーは、はじめの何倍ですか。何が振れを運んだのかも説明しなさい。],
  )
]
