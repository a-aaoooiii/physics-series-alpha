#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.1 は、重力の中の容器1つの分配関数。到達テスト1 は、エネルギーの高い側の微視状態が3つ。ここは、状態の数の代わりに場所の広さを使い、同じ深さのくぼみでも、部屋の大きさと温度で答えがひっくり返ることを見る。場所ごとの自由エネルギーを、ボルツマン因子の肩にのせる。

// 図1：横は場所、縦はポテンシャルエネルギー。部屋は0、くぼみは −ε（横の幅は模式的）
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (8.4, 0.9), fill: c.blue-l, stroke: none)
  rect((5.6, -1.7), (6.1, 0), fill: c.orange-l, stroke: none)
  line((0, 1.3), (0, 0), (5.6, 0), (5.6, -1.7), (6.1, -1.7), (6.1, 0), (8.4, 0), (8.4, 1.3), stroke: 1.2pt + c.ink)
  circle((3.3, 0.5), radius: 0.09, fill: c.ink, stroke: none)
  arr((3.45, 0.55), (4.3, 0.78), color: c.sub, w: 0.7pt, s: 0.4)
  content((0.3, 0.5), anchor: "west", lab(fill: c.blue)[部屋（体積 $V$）])
  content((5.45, -1.35), anchor: "east", lab(fill: c.orange)[くぼみ（体積 $v$）])
  line((8.4, 0), (9.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((6.1, -1.7), (9.0, -1.7), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((8.8, -0.85), (8.8, -0.03), color: c.sub, w: 0.6pt, s: 0.4)
  arr((8.8, -0.85), (8.8, -1.67), color: c.sub, w: 0.6pt, s: 0.4)
  content((8.95, -0.85), anchor: "west", lab[$epsilon$])
  content((9.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[0])
  content((9.1, -1.7), anchor: "west", lab(size: 8pt, fill: c.sub)[$-epsilon$])
})

#problem([2], level: "kihon", title: [深いくぼみと、広い部屋], fuda: "36-1, 36-2", time: [20分], types: ([説明],))[
  体積 $V$ の部屋に、体積 $v = 1.0 times 10^(-30) space "m"^3$ の小さなくぼみが1つあります。粒子のポテンシャルエネルギーは、部屋の中ではどこでも $0$、くぼみの中ではどこでも $-epsilon$ で、$epsilon = 0.50$~eV です（図1）。$V$ には、くぼみの体積を入れません。質量 $m$ の粒子1個が、温度 $T$ の熱浴に触れて、部屋とくぼみを行き来しています。粒子は古典的に扱います。

  #zu([1], fig-k02, [粒子のポテンシャルエネルギー。横は場所、縦はエネルギー（横の幅は、体積の比のとおりではない）。])

  $k_upright(B) = 1.381 times 10^(-23)$~J/K、$1 "eV" = 1.602 times 10^(-19)$~J です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　粒子1個の分配関数が、くぼみの分 $z_"くぼみ"$ と部屋の分 $z_"部屋"$ の和になることを示しなさい。粒子がくぼみにいる確率は、部屋にいる確率の何倍ですか。$v$、$V$、$epsilon$、$T$ で表しなさい。],
    [(2)　300 K で、2つの確率が等しくなる部屋の体積を求めなさい。部屋が1辺 1.0 μm の立方体のとき、粒子がくぼみにいる確率はいくらですか。77 K で2つの確率が等しくなる部屋の体積も求めなさい。],
    [(3)　場所ごとの自由エネルギーを $F_"くぼみ" = -k_upright(B) T ln z_"くぼみ"$、$F_"部屋" = -k_upright(B) T ln z_"部屋"$ とします。(1) の比を、2つの自由エネルギーの差で書きなさい。部屋が1辺 1.0 μm の立方体のとき、$F_"くぼみ" - F_"部屋"$ は、300 K と 77 K でそれぞれ何 eV ですか。],
    [(4)　「300 K では $ee^(epsilon \/ (k_upright(B) T)) approx 2.5 times 10^8$ なので、粒子はほとんどいつもくぼみの中にいる」という説明は、どこが足りませんか。また、くぼみをどんなに深くしても、部屋を広げていけば粒子がほとんど部屋にいるようになるのは、なぜですか。],
  )
]
