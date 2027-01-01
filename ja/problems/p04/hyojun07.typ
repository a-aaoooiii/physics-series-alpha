#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題9.3・10.4・到達テスト7は、位置だけで決まる力の1周の仕事を求める。確認問題9.4は動摩擦力と道の長さ。ここは速度と風の両方が入った力で、風の種類と抵抗の形によって、風の分が1周で消えるか残るかを見分ける。

// 図1：真上から見た長方形の道（400 m × 100 m）と、奥ほど強い風（矢印の長さは風の速さに比例）
#let fig-loop = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (6.0, 1.9)
  // 風
  for (k, y) in ((0.25, 0.25), (0.5, 0.5), (0.75, 0.75)) {
    for x in (0.55, 2.35, 4.15) {
      arr((x, y * h), (x + 1.25 * k, y * h), color: c.sub, w: 0.8pt, s: 0.45)
    }
  }
  for x in (0.55, 2.35, 4.15) { arr((x, h + 0.2), (x + 1.25, h + 0.2), color: c.sub, w: 0.8pt, s: 0.45) }
  content((5.55, h + 0.2), anchor: "west", lab(size: 8pt, fill: c.sub)[$y = 100$~m では 4.0 m/s の風])
  // 道
  rect((0, 0), (w, h), stroke: (paint: c.blue, thickness: 1.8pt))
  arr((2.7, 0), (3.4, 0), color: c.orange, w: 2.0pt, s: 0.7)
  arr((w, 0.75), (w, 1.25), color: c.orange, w: 2.0pt, s: 0.7)
  arr((3.4, h), (2.7, h), color: c.orange, w: 2.0pt, s: 0.7)
  arr((0, 1.25), (0, 0.75), color: c.orange, w: 2.0pt, s: 0.7)
  // 軸
  let st = (paint: c.sub, thickness: 0.5pt)
  line((w, 0), (w + 0.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, h), (0, h + 0.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((w + 0.82, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, h + 0.7), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8pt)[O])
  content((w / 2, -0.14), anchor: "north", lab[400 m（手前の辺）])
  content((w + 0.14, 0.95), anchor: "west", lab[100 m])
})

#problem([7], level: "hyojun", title: [風の中を1周する：風は打ち消し合うか], fuda: "4-4, 4-9, 4-10", time: [35分], types: ([説明],))[
  水平な地面の上の道を、自転車が、地面に対して一定の速さ $v$ で走ります。自転車の速度を $bold(v)$、その場所の風の速度を $bold(w)$ とします（どちらも、地面に対する速度です）。自転車から見ると、空気は速度 $bold(w) - bold(v)$ で動いているので、空気から受ける力は $bold(v) - bold(w)$ で決まると考えます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　空気から受ける力が $-b (bold(v) - bold(w))$（$b$ は正の定数）で、$bold(w)$ が場所にも時刻にもよらないとします。長さ $L$ の閉じた道を1周するあいだに空気の力がする仕事は、道がどんな形でも $-b v L$ で、風によらないことを、線積分を使って示しなさい。$b = 2.5$~kg/s、$v = 10$~m/s、$L = 1000$~m では、いくらですか。],
    [(2)　空気から受ける力が $-c abs(bold(v) - bold(w)) (bold(v) - bold(w))$（$c$ は正の定数）のとき、長さ $D$ のまっすぐな道を往復します。風は道に平行に、一定の速さ $w$（$w < v$）で吹いています。往復のあいだに空気の力がする仕事を求めなさい。$c = 0.25$~kg/m、$v = 10$~m/s、$D = 500$~m として、風がないときと、$w = 4.0$~m/s のときを比べなさい。],
    [(3)　力をふたたび $-b (bold(v) - bold(w))$ とします。風は奥ほど強く、$bold(w) = (kappa y, 0)$、$kappa = 0.040$~/s です。図1の長方形の道を、反時計回りに1周するときと、時計回りに1周するときの、空気の力がする仕事を求めなさい（$b$ と $v$ は (1) と同じ）。また、$x$ の向きに $p$、$y$ の向きに $q$ の長さの長方形で、手前の辺が $y = 0$ にあるとき、2つの仕事の差の大きさが $2 b kappa times$（長方形の面積）であることを示しなさい。],
    [(4)　(1) では風の分が消え、(3) では消えない理由を、$b bold(w)$ を「位置だけで決まる力」とみて、保存力の考え方で説明しなさい。],
  )

  #zu([1], fig-loop, [真上から見た、(3) の長方形の道（青）と、奥ほど強い風（灰色の矢印。長さは風の速さに比例）。橙の矢印は、反時計回りに進む向き。])
]
