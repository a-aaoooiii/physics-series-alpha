#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.3 は、大きさの決まった円板から円板を切り抜く（引く道だけ）。ここは正方形どうしで、足す道と引く道を照らし合わせ、切り取る大きさを文字 k にして、重心が板の外に出る条件（k の2次不等式）まで求める。

// 図1：1辺 L（3.2 cm）の正方形から、右上の1辺 c = kL の正方形を切り取った L 字の板（k = 0.5 で描く）
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.2
  let k = 0.5
  let a = (1 - k) * L
  line((0, 0), (L, 0), (L, a), (a, a), (a, L), (0, L), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  line((a, L), (L, L), (L, a), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25, 0), (L + 0.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, L + 0.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 0.78, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, L + 0.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[O])
  // 寸法
  let dst = (paint: c.sub, thickness: 0.6pt)
  line((0, -0.42), (L, -0.42), stroke: dst, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((L / 2, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
  line((a, L + 0.22), (L, L + 0.22), stroke: dst, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content(((a + L) / 2, L + 0.28), anchor: "south", lab(size: 8pt, fill: c.sub)[$c = k L$])
  line((L + 0.22, a), (L + 0.22, L), stroke: dst, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 0.3, (a + L) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$c = k L$])
  content(((a + L) / 2, (a + L) / 2), lab(size: 8pt, fill: c.sub)[切り取る])
  circle((a, a), radius: 0.06, fill: c.ink, stroke: none)
  content((a - 0.08, a - 0.06), anchor: "north-east", lab[内側の角])
})

#problem([8], level: "kihon", title: [L字の板の重心は、いつ板の外に出るか], fuda: "5-8", time: [20分], types: ([作図], [説明]))[
  1辺 $L$ の一様な正方形の薄い板があります。その右上から、1辺 $c = k L$（$0 < k < 1$）の正方形を切り取って、L 字の形の板を作ります（図1）。もとの正方形の左下の角を原点 O とし、辺に沿って $x$ 軸と $y$ 軸をとります。

  #zu([1], fig-k08, [右上から1辺 $c = k L$ の正方形を切り取った、L 字の板（青）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$k = 1 \/ 2$ のとき、板の重心の座標 $(X, Y)$ を、足す方法（L 字の板を、2つの長方形に分ける）と、引く方法（大きい正方形から、小さい正方形を取り去ったと考える）の両方で求め、一致することを確かめなさい。],
    [(2)　$k$ の値を決めずに $X$ を求め、$X = (1 + k - k^2) L \/ (2 (1 + k))$ となることを示しなさい。$k$ を0に近づけたときと、1に近づけたときに、$X$ がどうなるかを調べ、その意味を説明しなさい。],
    [(3)　重心が板の外（切り取ったところ）に出るのは、$k$ がどんな範囲のときですか（$sqrt(5) approx 2.24$ とします）。$k = 0.50$ と $k = 0.80$ の板を描き、重心の位置を図の中に示しなさい。],
  )
]
