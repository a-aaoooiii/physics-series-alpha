#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題2.3 は1次元の棒の右端を急に熱する問題、4.1・到達テスト4 は時刻によらない板の温度だけ。ここは断熱の辺と温度を決めた辺がまじる板で、時刻によらない温度と、そこへ落ち着くまでの温度を1つの問題でつなぎ、平均と左右の差で落ち着く早さが違う理由を問う。

// 図1：正方形の板。左右は断熱、下は 0 ℃、上の辺の温度は U0 cos²(πx/2a)（上に小さなグラフ）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 3.0
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, 0), (S, S), fill: c.orange-l, stroke: none)
  // 断熱の辺（二重線）
  for x in (0, S) {
    let o = if x == 0 { -0.09 } else { 0.09 }
    line((x, 0), (x, S), stroke: (paint: c.ink, thickness: 1pt))
    line((x + o, 0), (x + o, S), stroke: (paint: c.ink, thickness: 1pt))
  }
  line((0, 0), (S, 0), stroke: (paint: c.blue, thickness: 2pt))
  line((0, S), (S, S), stroke: (paint: c.red, thickness: 2pt))
  content((-0.2, 0.75), anchor: "east", lab(size: 8pt)[断熱])
  content((S + 0.2, 0.75), anchor: "west", lab(size: 8pt)[断熱])
  content((S / 2, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[0 ℃])
  // 高さ a/2 の線
  line((0, S / 2), (S, S / 2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, S / 2), radius: 0.07, fill: c.ink, stroke: none)
  circle((S, S / 2), radius: 0.07, fill: c.ink, stroke: none)
  content((S / 2, S / 2 + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$y = a \/ 2$])
  // 軸
  line((0, -0.1), (0, -0.28), stroke: st)
  line((S, -0.1), (S, -0.28), stroke: st)
  content((0, -0.34), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 0$])
  content((S, -0.34), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = a$])
  // 上の辺の温度のグラフ
  let y0 = S + 0.3
  line((-0.1, y0), (S + 0.4, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  line((0, y0 - 0.08), (0, y0 + 1.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  curve(x => (x * S, y0 + 0.85 * calc.pow(calc.cos(calc.pi * x / 2), 2)), 0, 1, n: 60, stroke: (paint: c.red, thickness: 1.2pt))
  content((-0.1, y0 + 0.85), anchor: "east", lab(size: 8pt, fill: c.red)[$U_0$])
  content((1.75, y0 + 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[上の辺の温度])
  content((S + 0.46, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
})

#problem([1], level: "hatten", title: [急に熱した板が落ち着くまで], fuda: "26-1, 26-2, 26-4", time: [70分], types: ([長い計算], [説明]))[
  両面を断熱した、1辺の長さ $a$ の正方形の薄い板 $0 <= x <= a$、$0 <= y <= a$ があります。左右の辺（$x = 0$ と $x = a$）は断熱し、下の辺（$y = 0$）は 0 ℃ に保ちます。はじめ、板はどこも 0 ℃ です。時刻 $t = 0$ から、上の辺（$y = a$）の温度を、$U_0$ を正の定数として、次の分布に保ちます（図1）。
  $ U_0 cos^2 (pi x) / (2 a) $
  温度を ℃ で測って $u(x, y, t)$ と書きます。板の中では、熱は $x$ と $y$ の向きに流れ、$u$ は拡散方程式 $partial u \/ partial t = D (partial^2 u \/ partial x^2 + partial^2 u \/ partial y^2)$ を満たします（$D$ は熱拡散率）。

  #zu([1], fig1, [板と、4つの辺の条件。板の上のグラフは、上の辺の温度。(3) では、$y = a \/ 2$ の線の両端（黒い点）を比べる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　十分に時間がたったあとの、時刻によらない温度 $u_upright(s) (x, y)$ を求めなさい。],
    [(2)　時刻 $t > 0$ の温度 $u(x, y, t)$ を求めなさい。],
    [(3)　高さ $y = a \/ 2$ の線の、左の端と右の端の温度に注目します。2つの温度の平均と、左から右を引いた差が、それぞれ最後の値の 99% になる時刻を見積もりなさい。また、1辺 30 cm の鉄の板（$D = 2.0 times 10^(-5)$~m²/s）では、それぞれ何分ですか。どちらが先に落ち着くかを答え、その理由を説明しなさい。$pi^2 approx 9.87$、$ee^(pi \/ 2) approx 4.81$、$ln 127 approx 4.84$、$ln 160 approx 5.08$ を使ってよいとします。],
  )
]
