#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第39巻 第1節の「式を読む」は、急な段の R ≈ (V0/4E)² まで。深追い注意が言葉だけで述べた「ゆっくり変わるなら反射は小さい」を、小さな段からのはね返りの干渉として自分で導き、境目が波長であることを見る。

// 図1：0 < x < w で直線で上がる坂（青）と、それを細かい段に分けたもの（橙の破線）
#let fig-ramp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (w, h, n) = (3.6, 1.3, 5)
  line((-2.0, 0), (6.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$V$])
  let pts = ((0, 0),)
  for i in range(n) {
    let x0 = w * (i + 0.5) / n
    pts.push((x0, h * i / n))
    pts.push((x0, h * (i + 1) / n))
  }
  pts.push((w, h))
  line(..pts, stroke: (paint: c.orange, thickness: 0.9pt, dash: "densely-dashed"))
  line((-1.9, 0), (0, 0), (w, h), (5.7, h), stroke: (paint: c.blue, thickness: 1.4pt))
  line((w, 0), (w, h), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  content((w, -0.12), anchor: "north", lab(size: 8pt)[$w$])
  content((5.75, h), anchor: "west", lab(size: 8pt, fill: c.blue)[$V_0$])
  arr((-1.7, 0.45), (-0.8, 0.45), color: c.ink, w: 0.9pt)
  content((-1.25, 0.53), anchor: "south", lab(size: 8pt)[来る粒子])
})

#problem([2], level: "hyojun", title: [急な段と、ゆるやかな坂：古典にもどるのはいつか], fuda: "39-1, 24-4", time: [30分], types: ([見積もり], [説明]))[
  $x < 0$ で $V = 0$、$x > w$ で $V = V_0$（$> 0$）で、そのあいだの $0 < x < w$ では、$V$ が0から $V_0$ まで直線で上がる坂があります（図1）。左から、エネルギー $E$ が $V_0$ よりずっと大きい粒子（波数 $k = sqrt(2 m E) \/ ℏ$）が来ます。坂のはね返りを、坂をたくさんの低い段に分けて求めます。

  $V$ が急に変わる段では、手前の波数が $k$、先の波数が $k'$ のとき、来る波に対するはね返る波の振幅の比が $(k - k') \/ (k + k')$ になります。これは使ってかまいません。どの段でも、はね返る波はとても小さいので、2回以上はね返る波は考えません。また、$V_0$ は $E$ よりずっと小さいので、坂の上でも、波が進むときの位相は、波数 $k$ のままで計算してかまいません。
  #zu([1], fig-ramp, [幅 $w$ の坂（青の実線）を、低い段の集まり（橙の破線）とみなす。高さ $V_0$ は大きく描いた。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　高さ $Delta V$（$E$ よりずっと小さい）の段1つでは、はね返る波の振幅の比が、およそ $Delta V \/ (4 E)$ になることを示しなさい。また、位置 $x$ にある段ではね返った波が $x = 0$ に戻ると、$x = 0$ の段ですぐにはね返った波とくらべて、位相はどれだけ違いますか。],
    [(2)　すべての段からのはね返りを足し合わせて、坂の反射率 $R$ を、$V_0 \/ (4 E)$ と $k w$ で表しなさい。],
    [(3)　$k w$ が1よりずっと小さいときと、ずっと大きいときに、$R$ はどうなりますか。また、$k w = pi$ のときの $R$ を求め、その値になる理由を、坂の前半と後半からのはね返りで説明しなさい。],
    [(4)　$E = 100$~eV の電子が、$V_0 = 4.0$~eV のところへ来ます。急な段（$w = 0$）なら $R$ はいくらですか。金属の表面を想定して、$w = 0.30$~nm の坂で上がるとするなら、$R$ はいくら以下ですか（$ℏ^2 \/ (2 m) = 0.0381 space "eV·nm"^2$）。古典的な粒子は、越えられる坂ではね返りません。その理由は、「坂が低いから」と「坂がゆるやかだから」のどちらですか。],
  )
]
