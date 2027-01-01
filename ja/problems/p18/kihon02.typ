#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.1は2つの導体の電荷を与えて電場を求め、到達テスト1は外の殻を大地につなぐ。ここは中の球を大地につなぎ、「大地につないだ導体の電荷は0」という思いこみを、球のポテンシャルの式で崩す。グラフを描き、殻の電荷とポテンシャルの比が増えるわけを並列で読む。

// 図1：半径 b の薄い球殻と、中の半径 a = b/2 の球（断面）。球は、殻の穴を通した細い導線で大地につながる
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.6
  circle((0, 0), radius: b, fill: white, stroke: (paint: c.blue, thickness: 2pt))
  circle((0, 0), radius: b / 2, fill: luma(228), stroke: (paint: c.ink, thickness: 0.8pt))
  // 穴と導線
  line((b - 0.16, -0.01), (b + 0.16, -0.01), stroke: (paint: white, thickness: 9pt))
  line((b / 2, 0), (2.7, 0), (2.7, -0.75), stroke: (paint: c.ink, thickness: 0.8pt))
  for (i, w) in ((0, 0.24), (1, 0.16), (2, 0.08)) {
    line((2.7 - w, -0.75 - 0.09 * i), (2.7 + w, -0.75 - 0.09 * i), stroke: (paint: c.ink, thickness: 0.8pt))
  }
  content((2.7, -1.08), anchor: "north", lab(size: 8pt)[大地])
  content((2.0, 0.08), anchor: "south-west", lab(size: 8pt)[細い導線])
  // 半径
  let dim(t, r, col) = line((0, 0), (r * calc.cos(t), r * calc.sin(t)), stroke: (paint: col, thickness: 0.6pt), mark: (end: "stealth", fill: col, scale: 0.4))
  dim(215deg, b / 2, c.sub)
  dim(112deg, b - 0.03, c.sub)
  content((-0.42, -0.08), anchor: "south", lab(size: 8pt)[$a$])
  content((-0.52, 1.13), anchor: "east", lab(size: 8pt)[$b$])
  line((-1.25, 1.02), (-2.1, 1.35), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-2.15, 1.35), anchor: "east", lab(size: 8pt, fill: c.blue)[球殻（電荷 $Q$）])
  line((-0.55, -0.35), (-2.1, -0.75), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-2.15, -0.75), anchor: "east", lab(size: 8pt)[球])
})

#problem([2], level: "kihon", title: [大地につないでも、電荷は0とは限らない], fuda: "18-1, 18-2", time: [20分], types: ([作図],))[
  半径 $b$ の薄い導体の球殻が、絶縁されて置いてあり、全電荷は $Q$（$Q > 0$）で一定です。球殻の中に、中心を合わせて、半径 $a$（$a < b$）の導体球を置きます。球だけを、球殻の小さな穴に通した細い導線で、大地につなぎます。導線は球殻にふれていません（図1）。穴の影響と、導線の電荷は無視します。ポテンシャルの基準は無限遠にとり、大地のポテンシャルも0とします。

  #zu([1], fig-k02, [電荷 $Q$ をもつ薄い球殻と、大地につないだ中の球（断面）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　球の電荷を求めなさい。],
    [(2)　$b = 2 a$ とします。中心からの距離を $r$、中心から外へ向かう向きを正とした電場を $E(r)$、ポテンシャルを $phi(r)$ とします。$0 <= r <= 4 a$ の範囲で、2つのグラフを上下に並べて描きなさい。縦軸の単位は、$phi_0 = Q \/ (4 pi epsilon_0 b)$ を使って、$phi$ では $phi_0$、$E$ では $phi_0 \/ a$ とします。],
    [(3)　球殻の電荷 $Q$ と、球殻のポテンシャルの比を求めなさい。$b = 2 a$ のとき、この比は、中の球がないときの何倍ですか。大きくなる理由を、球殻が2つのコンデンサーの一方の極を兼ねていると見て、説明しなさい。],
  )
]
