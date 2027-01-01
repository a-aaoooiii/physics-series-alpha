#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「赤道での見かけの重力」・確認問題8.1 は、止まっている物体の遠心力だけ。確認問題8.2 は、北向きの列車を横に押すコリオリ力。ここは赤道で東西に動く人を支える力を、慣性系と地面の座標系の2つの立場で求め、項ごとに見比べて、コリオリ力の「2」を円運動の式の2乗に見つける。

// 図1：北極の上から見た赤道。地球は反時計回りに回る。人は東（反時計回りの向き）へ速さ v で動く
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  line((0, 0), (R * calc.cos(-30deg), R * calc.sin(-30deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.62, -0.5), anchor: "north-east", lab[$R$])
  content((0.1, 0.08), anchor: "south-west", lab(size: 8pt)[北極])
  arc((0, 0), start: 200deg, stop: 285deg, radius: 0.85, anchor: "origin", stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((-0.62, -0.72), anchor: "north-east", lab(fill: c.green)[$omega$])
  // 人（上の点）
  rect((-0.09, R), (0.09, R + 0.32), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt), radius: 1.5pt)
  circle((0, R + 0.42), radius: 0.1, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  arr((-0.15, R + 0.2), (-1.35, R + 0.2), color: c.orange, w: 1.2pt)
  content((-1.4, R + 0.22), anchor: "east", lab(fill: c.orange)[地面に対する速さ $v$（東）])
  content((0.22, R + 0.25), anchor: "west", lab[質量 $m$ の人])
  content((R + 0.15, 0), anchor: "west", lab(fill: c.sub)[赤道])
})

#problem([8], level: "kihon", title: [東へ飛ぶ人、西へ飛ぶ人：コリオリ力の「2」を円運動から読む], display: [東へ飛ぶ人、西へ飛ぶ人：\ コリオリ力の「2」を円運動から読む], fuda: "7-7, 7-8", time: [20分], types: ([説明],))[
  赤道の上を、質量 $m$ の人が、地面に対して速さ $v$ で東へ水平に動いています（図1）。人は、乗り物の水平な床に立っていて、床が人を支える力の大きさを $N$ とします。地球は半径 $R$ の球で、角速度 $omega$ で自転しているとします。自転がないときの重力の加速度を $g_0$（地球の中心の向き）とし、人の高さは $R$ に比べて無視します。地球の公転の影響と、体にふれる空気の力は考えません。

  #zu([1], fig-k08, [北極の真上から見た地球と、赤道の上を東へ動く人。地球は反時計回りに自転している。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　慣性系から見ると、人は地球の中心のまわりに円を描きます。その速さを答え、運動方程式から $N$ を求めなさい。],
    [(2)　地面に固定した座標系で、人の円運動の運動方程式を書きなさい。角速度ベクトル $bold(omega)$ で回る座標系では、力に遠心力（軸から遠ざかる向きに、大きさ $m omega^2 R$）とコリオリ力 $-2 m bold(omega) times bold(v)'$（$bold(v)'$ は地面に対する速度）を加えます。そこから求めた $N$ が (1) と一致することを確かめ、コリオリ力の「2」が、(1) の式のどこから出てくるかを説明しなさい。],
    [(3)　$omega = 7.29 times 10^(-5)$~rad/s、$R = 6.37 times 10^6$~m とします。地面に対して 250 m/s で飛ぶ飛行機の中の、質量 60 kg の人を考えます。東へ飛ぶときと西へ飛ぶときの $N$ は、地面に止まっているときと比べて、それぞれ何 N 大きい、または小さいですか。また、$N = m g_0$ になるのは、どちら向きに、どれだけの速さで動くときですか。そのとき人は、慣性系から見るとどう動いていますか。],
  )
]
