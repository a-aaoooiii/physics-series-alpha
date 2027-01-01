#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.3・到達テスト6(4) は、与えられた D から広がりや時間を求める。ここは逆に、ぼやけの入った位置の記録から D を決める。となりの差の積の平均でぼやけを分け、見積もりのばらつきとかたよりのつり合いから、いちばんよい間隔を選ぶ。

// 図1：本当の位置（灰色の線）と読み（点）。値は図のために選んだもの
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  let xs = (0.25, 0.6, 0.4, 0.95, 1.3, 1.0, 1.45, 1.2)
  let es = (0.18, -0.28, 0.32, -0.2, 0.3, 0.2, -0.32, 0.12)
  line((-0.3, 0), (7.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-0.3, -0.12), (-0.3, 1.85 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  content((-0.3, 1.85 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$ 座標])
  line(..xs.enumerate().map(((i, x)) => (i * sx, x * sy)), stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  for (i, x) in xs.enumerate() {
    let y = x + es.at(i)
    line((i * sx, x * sy), (i * sx, y * sy), stroke: (paint: c.red, thickness: 0.7pt))
    circle((i * sx, x * sy), radius: 0.05, fill: white, stroke: 0.7pt + c.sub)
    circle((i * sx, y * sy), radius: 0.065, fill: c.blue, stroke: none)
    line((i * sx, -0.06), (i * sx, 0.06), stroke: st)
  }
  // 差 d_i の印（4番目と5番目の読み。0から数える）
  let y1 = (xs.at(4) + es.at(4)) * sy
  let y2 = (xs.at(5) + es.at(5)) * sy
  line((4 * sx, y1), (4.72 * sx, y1), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  line((5 * sx, y2), (4.5 * sx, y2), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  arr((4.6 * sx, y1), (4.6 * sx, y2), color: c.blue, w: 0.9pt, s: 0.45)
  content((4.66 * sx, (y1 + y2) / 2 + 0.04), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$d_i$])
  line((3 * sx, -0.32), (4 * sx, -0.32), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((3.5 * sx, -0.4), anchor: "north", lab(size: 8pt)[$Delta t$])
  // 凡例
  circle((5.0 * sx, 0.42), radius: 0.065, fill: c.blue, stroke: none)
  content((5.0 * sx + 0.15, 0.42), anchor: "west", lab(size: 8pt, fill: c.blue)[読み])
  circle((5.9 * sx, 0.42), radius: 0.05, fill: white, stroke: 0.7pt + c.sub)
  content((5.9 * sx + 0.13, 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[本当の位置])
})

#problem([4], level: "hatten", title: [ぼやけた顕微鏡で、粒の歩みを追う], fuda: "34-3, 34-6, 34-8, 34-9", time: [70分], types: ([見積もり], [説明]))[
  水の中をただよう小さな粒を顕微鏡で見て、その $x$ 座標を、時間 $Delta t = 0.10$~s ごとに読みます（図1）。粒の本当の位置は、拡散係数 $D$ の1次元のランダムウォークで変わり、$Delta t$ のあいだの歩数は十分多いとします。

  像がぼやけているので、1回ごとの読みは、本当の位置からずれます。このずれは、平均0、標準偏差 $epsilon$ で、粒の位置とも、ほかの読みのずれとも独立です。となりどうしの読みの差（あとの読みから前の読みを引いたもの）を、順に $d_1, d_2, d_3, dots$ とします。

  #zu([1], fig1, [粒の位置の記録。青い点が読み、白い丸が本当の位置。見えるのは、青い点だけ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　長い記録を調べると、$d_i^2$ の平均は 0.40 μm²、となりどうしの積 $d_i d_(i + 1)$ の平均は $-0.10$~μm² でした。これらを期待値とみなして、$D$ と $epsilon$ を求めなさい（$sqrt(10) approx 3.16$）。ぼやけを忘れて、$d_i^2$ の平均だけから $D$ を決めると、本当の値の何倍になりますか。],
    [(2)　もしぼやけがまったくなければ、$N$ 個の $d_i^2$ の平均を $2 Delta t$ で割ったものが、$D$ の見積もりになります。この見積もりの標準偏差は、$D$ の何倍ですか。5% にするには、$N$ をいくつにすればよいですか。],
    [(3)　(1) の方法を知らない人が、ぼやけを無視したまま、$m$ 個おきの読みの差を使うことにしました。記録を、時間 $m Delta t$ の重ならない区間 $N \/ m$ 個に分け、区間の両端の読みの差の2乗を平均して、$2 m Delta t$ で割ります。$m$ を大きくすると、見積もりの何がよくなり、何が悪くなりますか。\
      (1) の粒で $N = 1000$ のとき、見積もりと本当の $D$ との差の2乗の期待値がいちばん小さくなる $m$ を求めなさい。そのときの期待値の平方根は、$D$ の何%ですか。また、記録を8倍長くして、$m$ を選び直すと、それは何倍になりますか。ただし、見積もりの標準偏差を求めるときは、ぼやけの分を無視してかまいません（$sqrt(3) approx 1.73$）。],
  )
]
