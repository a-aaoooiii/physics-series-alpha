#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「一様に帯電した球」と到達テスト3(1) は、球の中の電場を求めるまで。ここはその電場を使って、球の一部分がほかの部分から受ける力を求める。自分の部分がつくる電場まで含めて計算してよい理由を問い、原子核の大きさで力を見積もる。

// 図1：球を、中心から高さ h の平面で切る
#let fig-cut = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let h = 0.7
  let a = calc.asin(h / R)
  // 下の部分
  merge-path(close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt), {
    arc((0, 0), start: 180deg - a, stop: 360deg + a, radius: R, anchor: "origin")
  })
  // 上の部分
  merge-path(close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.1pt), {
    arc((0, 0), start: a, stop: 180deg - a, radius: R, anchor: "origin")
  })
  line((0, 0), (0, R + 0.6), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.02, R + 0.64), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((-0.08, -0.05), anchor: "north-east", lab[O])
  line((0, 0), (R * calc.cos(-35deg), R * calc.sin(-35deg)), stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.62, -0.62), anchor: "north-east", lab[$R$])
  line((-0.45, 0.02), (-0.45, h - 0.02), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  line((-0.6, 0), (0, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.53, h / 2), anchor: "east", lab[$h$])
  content((R + 0.15, 1.15), anchor: "west", lab(fill: c.orange)[上の部分])
  content((R + 0.15, -0.5), anchor: "west", lab(fill: c.sub)[下の部分])
  line((R * calc.cos(a) + 0.08, h), (R + 0.45, h), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((R + 0.5, h), anchor: "west", lab(size: 8pt, fill: c.sub)[切り口の平面 $z = h$])
})

#problem([4], level: "hyojun", title: [帯電した球を、輪切りにすると], fuda: "17-1, 17-5, 5-6", time: [35分], types: ([見積もり], [説明]))[
  半径 $R$ の球の中に、電荷密度 $rho$（$rho > 0$）の電荷が一様に固定されています。球の中心 O を原点とし、球を、平面 $z = h$（$0 <= h < R$）で、頭の中で「上の部分」と「下の部分」に分けます（図1）。分けて考えるだけで、電荷の位置は変わりません。

  球全体の電荷がつくる電場は、球の中の位置 $bold(r)$ で $bold(E) = rho bold(r) \/ (3 epsilon_0)$ です。このことは使ってかまいません。

  #zu([1], fig-cut, [一様に帯電した球を、中心から高さ $h$ の平面で2つの部分に分ける。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　上の部分が#strong[下の部分から]受ける力を求めたいとします。ところが、上の式の $bold(E)$ には、上の部分の電荷がつくる電場も含まれています。それでも、上の部分のすべての電荷について「電荷×$bold(E)$」を足し合わせれば、求めたい力になります。その理由を説明しなさい。],
    [(2)　上の部分が下の部分から受ける力の向きと大きさを、$rho$、$R$、$h$ で表しなさい。また、$h = 0$（ちょうど半分）のときの大きさを、全電荷 $Q$ で表しなさい。],
    [(3)　球がばらばらにならないためには、切り口をまたいで、2つの部分を引きとめる力が要ります。必要な力を切り口の面積で割った値を求めなさい。この値がいちばん大きいのは、どこで切ったときですか。],
    [(4)　ウランの原子核を、全電荷 $92 e$（$e$ は電気素量）が、半径 $7.4 times 10^(-15)$~m の球に一様に広がったものとみなします。半分に切ったとき（$h = 0$）の力を求めなさい。この力は、地上で何 kg の物体にはたらく重力と同じ大きさですか。また、原子核がばらばらになっていないことから、何が言えますか。次の値を使ってかまいません。
      $ e^2 / (4 pi epsilon_0) = 1.44 "MeV" dot "fm", quad 1 "MeV" = 1.60 times 10^(-13) "J", quad g = 9.8 space "m/s"^2 $
      1 fm は $10^(-15)$~m です。],
  )
]
