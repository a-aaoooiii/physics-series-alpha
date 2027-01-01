#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節 ステップ5・到達テスト4(3) は、正定値かどうかで安定を決めて終わる。確認問題5.2 は2次形式の判定だけ。ここは同じ鞍の形を回転座標系（第7巻）で調べ、正定値でないのに離れなくなる回し方を求め、「正定値なら安定」の逆が言えないことを保存量で説明する。

// 図1：鞍の形の面を上から見た等高線 x² − y² = 一定。青（実線）は真ん中より高い、橙（破線）は低い。Ω は反時計回り
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let hyp(h, up) = {
    // |x| ≥ √h の枝（up なら y 方向）を、円 r ≤ R の中だけ描く
    let tm = calc.sqrt((R * R - h) / 2)
    for sg in (1, -1) {
      let pts = range(41).map(i => {
        let q = -tm + 2 * tm * i / 40
        let p = sg * calc.sqrt(h + q * q)
        if up { (q, p) } else { (p, q) }
      })
      line(..pts, stroke: if up { (paint: c.orange, thickness: 0.9pt, dash: "dashed") } else { (paint: c.blue, thickness: 0.9pt) })
    }
  }
  circle((0, 0), radius: R, stroke: (paint: c.line, thickness: 0.8pt))
  for h in (0.25, 1.0, 1.9) { hyp(h, false); hyp(h, true) }
  let d = R / calc.sqrt(2)
  line((-d, -d), (d, d), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-d, d), (d, -d), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((-2.35, 0), (2.5, 0), color: c.sub, w: 0.5pt, s: 0.4)
  arr((0, -2.15), (0, 2.3), color: c.sub, w: 0.5pt, s: 0.4)
  content((2.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: 0.08, fill: c.red, stroke: none)
  content((3.0, -0.45), anchor: "west", lab(size: 8.5pt, fill: c.blue)[実線：真ん中より高い])
  content((3.0, -0.95), anchor: "west", lab(size: 8.5pt, fill: c.orange)[破線：真ん中より低い])
  content((3.0, -1.45), anchor: "west", lab(size: 8.5pt, fill: c.red)[点：玉の置かれる真ん中])
  arc((0, 0), start: 28deg, stop: 62deg, radius: 2.1, anchor: "origin", stroke: (paint: c.ink, thickness: 1pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((1.65, 1.62), anchor: "south-west", lab(size: 8.5pt)[$Omega$（(2)(3) で回す向き）])
})

#problem([2], level: "hatten", title: [回る鞍の上の玉は、なぜ落ちないか], fuda: "9-1, 9-5, 9-6, 7-7", time: [75分], types: ([長い計算], [説明]))[
  鞍の形をした、なめらかな面の上に、質量 $m$ の小さな玉があります。面の真ん中を原点とし、面に固定した水平な $x$ 軸と $y$ 軸をとると、面の高さは $h = (x^2 - y^2) \/ (2 R)$ です（$R$ は正の定数）。真ん中から見ると、$x$ の向きには両側が高く、$y$ の向きには両側が低くなっています（図1）。

  玉は面から浮かず、面の傾きも玉の速さも小さい範囲だけを考えます。このとき、玉の水平方向の運動は、次のポテンシャルエネルギーから導かれる力だけで決まるとしてかまいません。
  $ U = m g h = 1 / 2 m omega_0^2 (x^2 - y^2), quad omega_0 = sqrt(g / R) $

  #zu([1], fig1, [鞍の形の面を上から見た等高線。])

  (2) と (3) では、この面を、原点を通る鉛直な軸のまわりに、一定の角速度 $Omega > 0$ で、上から見て反時計回りに回します。面といっしょに回る座標系から見た玉の位置 $bold(r) = (x, y)$ は、上の $U$ から導かれる力を $bold(F)$ として、次の式に従います。この式は使ってかまいません。
  $ m bold(r)'' = bold(F) - 2 m bold(Omega) times bold(r)' - m bold(Omega) times (bold(Omega) times bold(r)) $
  $bold(Omega)$ は鉛直上向きで大きさ $Omega$ のベクトル、$'$ は、回る座標系から見た成分 $x$、$y$ の時刻での微分です。右辺の第2項はコリオリ力、第3項は遠心力です。

  どんな小さな動きから始めても、いつまでも、その動きの小ささに応じた小さな範囲にとどまるとき、「玉は離れない」と言うことにします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　面が回っていないとき、$U$ を2次形式と見て、真ん中のつり合いが安定でないことを示しなさい。真ん中の近くで玉を静かにはなすと、玉はどの向きへ、時間とともにどのように離れていきますか。],
    [(2)　面を回しているとき、玉が離れないための $Omega$ の条件を求めなさい。$R = 0.20$~m、$g = 9.8 space "m/s"^2$ なら、1秒に何回転より速く回せばよいですか。],
    [(3)　回る座標系から見た玉の位置と速度だけで書けて、時刻がたっても変わらない、エネルギーの形をした量を見つけなさい。(2) の条件が成り立つとき、その量のうち位置だけで決まる部分は、真ん中のまわりでどんな形をしていますか。それでも玉が離れない理由を、「ポテンシャルエネルギーが正定値なら、つり合いは安定」という判定と比べながら説明しなさい。],
  )
]
