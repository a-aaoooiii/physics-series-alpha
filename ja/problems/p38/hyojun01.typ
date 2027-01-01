#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節 ステップ5・確認問題4.2・到達テスト3(2) は、ポテンシャルが変わったときの波長と減る長さを1次元で求める。ここは斜めに入る波で、境目にそった波数がつながることから曲がる向きを求め、光の屈折との見かけの食いちがいを位相速度と群速度で解き、内側から出られる向きの範囲を求める。

// 図1：真空と金属の境目に斜めに入る電子（左）と、法線の向きのポテンシャルエネルギー（右）
#let fig-setup = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：境目と入る電子
  rect((-3.2, -1.7), (2.2, 0), fill: c.gray-l, stroke: none)
  line((-3.2, 0), (2.2, 0), stroke: 1.1pt + c.ink)
  line((0, -1.6), (0, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.1, 1.62), anchor: "west", lab(size: 8pt, fill: c.sub)[法線])
  let L = 2.6
  arr((-L * calc.sin(60deg), L * calc.cos(60deg)), (0, 0), color: c.blue, w: 1.2pt)
  arc((0, 0), start: 90deg, stop: 150deg, radius: 0.6, anchor: "origin", stroke: 0.6pt + c.ink)
  content((-0.42, 0.78), anchor: "center", lab[$theta_1$])
  content((-2.35, 1.35), anchor: "south", lab(fill: c.blue)[電子の波])
  content((2.1, 0.3), anchor: "east", lab(size: 8pt)[真空　$V = 0$])
  content((2.1, -0.35), anchor: "east", lab(size: 8pt)[金属　$V = -U$])
  // 右：V のグラフ（横軸が V、縦が法線の向きの位置）
  let x0 = 5.6
  line((x0 - 1.7, 0), (x0 + 0.75, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((x0, -1.7), (x0, 1.75), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x0 + 0.1, 1.68), anchor: "west", lab(size: 8pt, fill: c.sub)[法線の向き])
  line((x0, 1.5), (x0, 0), (x0 - 1.2, 0), (x0 - 1.2, -1.6), stroke: 1.4pt + c.orange)
  content((x0 + 0.1, 0.75), anchor: "west", lab(size: 8pt, fill: c.orange)[$V = 0$])
  content((x0 - 1.1, -1.3), anchor: "west", lab(size: 8pt, fill: c.orange)[$V = -U$])
})

#problem([1], level: "hyojun", title: [速くなるのに、法線に近づく：電子の屈折], fuda: "38-1, 38-3, 38-4, 24-1", time: [45分], types: ([作図], [説明]))[
  電子のポテンシャルエネルギー $V$ は、金属の中では真空より低くなっています。真空で $V = 0$、金属の中で $V = -U$（$U = 15$~eV）とし、境目は平らな面で、$V$ はそこで急に変わるとします（図1）。どちらの側でも $V$ は一定なので、エネルギー $E$ の電子は、波数ベクトル $bold(k)$（大きさ $k$）の平面波で表せます。
  $ psi = A ee^(ii (bold(k) dot bold(r) - omega t)), quad E = ℏ omega = (ℏ^2 k^2) / (2 m) + V $
  境目ではね返る波もありますが、ここでは、通り抜けた波の向きだけを考えます。
  #zu([1], fig-setup, [真空から金属へ、入射角 $theta_1$ で入る電子の波。右は、法線の向きに見たポテンシャルエネルギー。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　真空から、$E = 30$~eV の電子の波が、入射角 $theta_1 = 60 degree$ で入ります。境目のどの点でも、2つの波の位相がいつもそろっていることから、金属の中の波の進む向きが法線となす角 $theta_2$ を求めなさい。両側の波の山の線（波面）も、図に描きなさい。また、電子を粒子とみて、「境目では、面に垂直な力だけを受ける」と考えても、同じ角になることを確かめなさい。],
    [(2)　真空からガラスに斜めに入る光は、ガラスの中で遅くなり、法線に近づきます。ところが (1) の電子は、金属の中で速くなるのに、やはり法線に近づきます。金属の中の位相速度と群速度は、それぞれ真空の中の何倍ですか。それをもとに、この見かけの食いちがいを説明しなさい（$sqrt(1.5) approx 1.22$）。],
    [(3)　こんどは、金属の中を運動エネルギー 20 eV で動く電子が、内側から表面に着きます。外へ出られるのは、進む向きと法線のなす角が何度より小さい電子ですか。電子が外向きのどの向きにも同じ割合で飛んでいるとすると、出られるのは、そのうちのどれだけですか。また、この角が $45 degree$ の電子では、外側の確率密度は、面から離れるとどう変わりますか。$1 \/ ee$ になる距離も求めなさい。法線となす角が $alpha$ より小さい向きの全体は、立体角 $2 pi (1 - cos alpha)$ をしめます。$sqrt(3) approx 1.73$、$ℏ^2 \/ (2 m) = 0.0381$~$"eV·nm"^2$ とします。],
    [(4)　(3) で外へ出た電子の運動エネルギーは、向きによってちがいますか。この金属の面と平行に板を置き、電子を押し返す電圧をかけて、少しずつ上げていきます。最後まで板に届くのは、どの向きに出た電子ですか。これをもとに、光電効果の阻止電圧から決まる運動エネルギーが、面からまっすぐ出てくる電子の値である理由を説明しなさい。],
  )
]
