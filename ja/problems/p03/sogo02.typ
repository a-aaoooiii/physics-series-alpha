#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第11節の例題「水に浮かぶ板の上下の揺れ」と確認問題11.2 は、太さが一定の板の周期だけ。第10節と確認問題10.2、到達テスト8 は、押す力の仕事率の山と幅だけ。ここは波で押されるブイから仕事を取り出し、取り出す力の強さを選ぶ問題にして、平衡点の安定性 → 減衰 → 強制振動 → 仕事率の配分 → 幅との引きかえ → 式の前提の限りまでを通す。

// 図1：ブイ。水面のあたりは太さが一定で、下がふくらんでいる。海底の発電機と棒でつながる
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sea = -2.72
  // 水
  rect((-4.2, sea), (4.2, 0.28), fill: c.blue-l, stroke: none)
  line((-4.2, 0), (4.2, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  curve(x => (x, 0.28), -4.2, 4.2, stroke: (paint: c.blue, thickness: 1.1pt))
  // 海底
  line((-4.2, sea), (4.2, sea), stroke: (paint: c.ink, thickness: 1.0pt))
  content((-4.1, sea - 0.08), anchor: "north-west", lab(size: 8pt)[海底])
  // ブイ（ずれ x = 0.5 だけ上）
  let dx = 0.5
  let w = 0.42
  line((-w, 0.85 + dx), (w, 0.85 + dx), (w, -0.85 + dx), (1.05, -1.2 + dx), (1.05, -1.78 + dx), (0.6, -2.05 + dx), (-0.6, -2.05 + dx), (-1.05, -1.78 + dx), (-1.05, -1.2 + dx), (-w, -0.85 + dx), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
  // つり合いのときに水面にくる印
  line((-w, dx), (w, dx), stroke: (paint: c.orange, thickness: 1.0pt))
  line((w, dx), (1.75, dx), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((1.6, 0), (1.6, dx), stroke: (paint: c.orange, thickness: 1.0pt), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content((1.72, 0.5), anchor: "south-west", lab(size: 8pt, fill: c.orange)[ブイの変位 $x$])
  // 水面の高さ
  line((3.1, 0), (3.1, 0.28), stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content((4.25, 0.28), anchor: "west", lab(size: 8pt, fill: c.blue)[水面 $h cos omega t$])
  content((4.25, -0.05), anchor: "west", lab(size: 8pt, fill: c.sub)[静かな水面])
  // 太さが一定の部分
  line((-0.75, -0.85 + dx), (-0.75, 0.85 + dx), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.85, 0.36), anchor: "south-east", lab(size: 8pt, al: right)[太さが一定\ （断面積 $S$）\ 印の上下に 1.5 m ずつ])
  content((0, -1.5 + dx), anchor: "center", lab(size: 8pt)[ブイ（質量 $m$）])
  // 棒と発電機
  line((0, -2.05 + dx), (0, sea + 0.62), stroke: (paint: c.ink, thickness: 1.0pt))
  rect((-0.45, sea), (0.45, sea + 0.72), fill: c.green-l, stroke: (paint: c.green, thickness: 1.0pt))
  content((0.58, sea + 0.36), anchor: "west", lab(size: 8pt, fill: c.green)[発電機（ブイに力 $-beta x'$）])
})

#problem([2], level: "sogo", title: [波で揺れるブイから、電力を取り出す], fuda: "3", secs: "3-1, 3-5, 3-7, 3-8, 3-9, 3-10, 3-11", time: [110分], types: ([作図], [説明]))[
  質量 $m = 4.0 times 10^3$~kg のブイが、波で上下に揺れ、海底の発電機を動かします（図1）。静かな水面で浮いているとき、水面の上下 1.5 m ずつは太さが一定（断面積 $S = 1.0 space "m"^2$）で、その下はふくらんでいます。ブイは上下だけに動き、このつり合いの位置からの変位を $x$（上向きを正）とします。

  波の長さはブイよりずっと長く、ブイのまわりの水面はどこも同じ高さだとします。ブイといっしょに動く水と、ブイの動きがつくる波は考えません。水の 1 m³ あたりの質量を $rho = 1.0 times 10^3 space "kg/m"^3$、$g = 9.8 space "m/s"^2$ とします。必要なら $sqrt(2.45) = 1.565$、$sqrt(2.46) = 1.568$、$ln 2 = 0.693$ を使いなさい。

  #zu([1], fig1, [ブイと発電機。つり合いのとき水面にくるところに、印（橙の横線）がある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　静かな水面で、水の抵抗を無視します。ブイが $x$ だけずれたときの合力が $-rho S g x$ であることを示し、$U(x)$ を書いて、$x = 0$ が安定な平衡点であることを確かめなさい。小さな揺れの角振動数 $omega_0$ と周期を求め、水の中のふくらんだ部分の形が $omega_0$ の式に出てこない理由を説明しなさい。],
    [(2)　静かな水面で、発電機をつながずにブイを押し下げて離すと、振れ幅が 13.9 s ごとに半分になりました。水の抵抗力を $-b x'$ として、$gamma = b \/ m$、$b$、Q値を求めなさい。],
    [(3)　水面の高さが、波で $h cos omega t$（$h > 0$）と変わります。ブイは発電機から力 $-beta x'$（$beta$ は正の定数で、強さを選べる）を受けます。運動方程式を書きなさい。また、強制振動を $x = op("Re") [A upright(e)^(-ii omega t)]$ と表すと、複素振幅が $A = omega_0^2 h \/ (omega_0^2 - omega^2 - ii Gamma omega)$、$Gamma = (b + beta) \/ m$ であることを示しなさい。],
    [(4)　発電機が1秒あたりにブイから受け取るエネルギーの平均 $P$ は、$beta chevron.l x'^2 chevron.r$ です（$chevron.l thin chevron.r$ は1周期の平均）。$F_0 = rho S g h$ とおくと、$omega = omega_0$ のとき $P = beta F_0^2 \/ (2 (b + beta)^2)$ であることを示しなさい。また、$P$ が最大になる $beta$ を求め、$h = 0.10$~m のときの最大の $P$ と、そのときのブイの振れ幅を求めなさい（$b$ は (2) の値を使う）。],
    [(5)　どの $omega$ でも、波の力がブイにする仕事のうち、発電機が受け取る割合は、平均すると $beta \/ (b + beta)$ であることを示しなさい。],
    [(6)　$omega = omega_0$ のとき、水面の高さ、ブイの変位、ブイの速度の複素振幅を、3本の矢印で描きなさい。水面がいちばん高い瞬間に、ブイはどこにいて、どちら向きに動いていますか。それが、エネルギーを受け取るのに都合がよい理由も説明しなさい。],
    [(7)　波の周期が変わっても、$h$ は同じだとします。$beta = b$ のとき、$P$ が最大の半分以上になる波の周期の範囲を求めなさい。$beta = 3 b$ にすると、最大の $P$ と、半分以上になる角振動数の幅は、それぞれ何倍になりますか。波の周期が日によってばらつく海では、どちらを選ぶのがよいかを説明しなさい。],
    [(8)　荒れた日に $h = 0.30$~m、$omega = omega_0$ の波が来ました。$beta = b$ のままだと、(3) の式は使えなくなることを説明しなさい。ブイの振れ幅を 1.0 m に抑えるには $beta$ をいくらにすればよいですか。そのときの $P$ も求めなさい。],
  )
]
