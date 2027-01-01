#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第1節の例題・確認問題1.2(2) は、重力の中での高さによる組成の変わり方。確認問題7.2(2) は、小さな穴の流束の比を1回だけ求める。ここは遠心力の場で、質量の差で決まる方法と、質量の比で決まる方法の効き目をくらべ、回しすぎの限度まで見る。

// 図1：円筒を軸の向きに見た図。分子（点）は、数密度が外へ行くほど大きくなるように置いた（模式図）
#let fig-drum = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  circle((0, 0), radius: R, fill: c.blue-l, stroke: 1.6pt + c.ink)
  // 点：累積の割合 u に対し s² = R² ln(1 + u(e^B − 1))/B（B は見やすいように 2.6）
  let B = 2.6
  let n = 110
  for i in range(n) {
    let u = (i + 0.5) / n
    let s = 0.95 * R * calc.sqrt(calc.ln(1 + u * (calc.exp(B) - 1)) / B)
    let a = i * 137.508deg
    let p = (s * calc.cos(a), s * calc.sin(a))
    // 矢印と文字のまわりはあける
    if not (p.at(0) > -0.12 and p.at(0) < 1.72 and p.at(1) > -0.32 and p.at(1) < 0.36) {
      circle(p, radius: 0.028, fill: c.blue, stroke: none)
    }
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  line((0, 0), (0.95, 0), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  content((0.48, 0.06), anchor: "south", lab(size: 8pt)[$s$])
  circle((0.95, 0), radius: 0.07, fill: c.orange, stroke: none)
  arr((1.02, 0), (2.45, 0), color: c.red, w: 1.1pt)
  content((2.52, 0), anchor: "west", lab(fill: c.red)[遠心力 $m omega^2 s$])
  content((-0.08, -0.06), anchor: "north-east", box(fill: c.blue-l, inset: 1pt, lab(size: 8pt)[軸]))
  // 回る向き
  arc((0, 0), start: 115deg, stop: 160deg, radius: R + 0.25, anchor: "origin", stroke: 1pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((-1.72, 1.62), anchor: "south-east", lab(fill: c.green)[角速度 $omega$])
  content((1.45, 1.45), anchor: "south-west", lab(size: 8pt)[円筒の壁])
})

#problem([1], level: "hyojun", title: [回る円筒で、重い分子を分ける], fuda: "36-1, 36-7, 7-7", time: [30分], types: ([見積もり], [説明]))[
  気体を閉じこめた円筒を、その軸のまわりに一定の角速度 $omega$ で回し続けます（図1）。やがて気体も円筒と一緒に回るようになり、どこも同じ温度 $T$ の平衡になりました。軸からの距離を $s$ とし、重力は無視します。

  円筒と一緒に回る座標系で見ると、質量 $m$ の分子には、軸から外向きに、大きさ $m omega^2 s$ の遠心力がはたらきます。コリオリ力は、速度に垂直で仕事をしないので、平衡の分布を変えません。

  #zu([1], fig-drum, [軸の向きから見た円筒（模式図）。回る座標系では、気体は全体としては止まって見え、分子には外向きの遠心力がはたらく。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　遠心力のポテンシャルエネルギーを求め、カノニカル分布から、軸からの距離 $s$ での分子の数密度 $n(s)$ を、軸の上の値 $n(0)$ を使って表しなさい。また、厚さ $dif s$ のうすい気体の層にはたらく力のつり合いと、状態方程式 $P = n k_upright(B) T$ から、同じ式が出ることを確かめなさい。],
    [(2)　中の気体は六フッ化硫黄で、質量 146 u の分子に、148 u の分子が少しまざっています。円筒の内側の壁が動く速さは 400 m/s、温度は 300 K です（$k_upright(B) T = 4.14 times 10^(-21)$~J、$1 "u" = 1.661 times 10^(-27)$~kg）。軽い分子の数に対する重い分子の数の比は、壁のところでは、軸の上の何倍ですか。

      小さな穴を通して、通りやすい軽い分子を増やす方法もあります。1回通すごとに、この比が同じ倍率だけ変わるとします。円筒の軸と壁の違いは、穴を通す操作の何回分ですか。],
    [(3)　質量の差は 2 u のまま、分子そのものを2倍重くして、292 u と 294 u の組にします。壁の速さと温度は変えません。円筒の倍率と、穴の1回の倍率は、それぞれどうなりますか。2つの方法の違いを、倍率が質量の何で決まるかに注目して説明しなさい。],
    [(4)　(2) の気体に戻り、壁のところの圧力を $1.0 times 10^5$~Pa に保ちます。壁の速さが 400 m/s のときと 800 m/s のときの、軸の上の圧力を見積もりなさい（ほとんどの分子は 146 u です）。軽い分子を多くふくむ気体は、軸の近くから取り出します。速く回すほどよいとは言えないわけを説明しなさい。],
  )
]
