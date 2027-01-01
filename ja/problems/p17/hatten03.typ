#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節のグリーンの恒等式は、解の一意性の証明（同じ関数を2つ入れる）に使う。ここは違う関数を入れて役を入れかえ、「面の上の値だけから、中の電荷の双極子モーメントを出す式」を作る。確認問題10.1 は電荷の配置から双極子モーメントを求めるが、ここは配置を知らずに外から求める。

// 図1：閉じた面 S（青）、中の電荷（赤）、外の電荷（灰）、面の上の点での外向きの法線と電場の法線成分
#let fig1 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  hobby((0, 1.05), (1.45, 0.8), (1.75, -0.25), (0.6, -1.05), (-1.0, -0.85), (-1.5, 0.25), close: true,
    stroke: (paint: c.blue, thickness: 1pt), fill: c.blue.lighten(92%))
  hobby((-0.1, 0.45), (0.65, 0.25), (0.5, -0.4), (-0.35, -0.45), (-0.65, 0.05), close: true,
    stroke: (paint: c.red, thickness: 0.7pt), fill: c.red.lighten(80%))
  content((0.0, 0.0), anchor: "center", lab(fill: c.red)[$rho$])
  content((-1.42, 0.85), anchor: "center", lab(fill: c.blue)[$S$])
  content((-1.0, -0.15), anchor: "center", lab[$V$])
  arr((1.62, 0.5), (2.2, 0.78), color: c.green, w: 0.9pt)
  content((2.25, 0.8), anchor: "west", lab(fill: c.green)[$hat(bold(n))$])
  circle((1.62, 0.5), radius: 0.045, fill: c.ink, stroke: none)
  content((1.5, 0.42), anchor: "north-east", lab(size: 8pt)[$phi$、$E_n$])
  circle((3.3, -0.55), radius: (0.32, 0.22), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"), fill: c.gray-l)
  circle((-2.6, -0.45), radius: (0.22, 0.3), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"), fill: c.gray-l)
  content((3.3, -0.86), anchor: "north", lab(size: 8pt, fill: c.sub)[外の電荷（わからない）])
})
#problem([3], level: "hatten", title: [面の上だけ測って、中の双極子を言い当てる], fuda: "17-4, 17-9, 17-10, 15-8", time: [75分], types: ([長い計算], [説明]))[
  中を開けられない箱の中に、電荷が密度 $rho$ で広がっています。箱を囲む閉じた面を $S$、$S$ に囲まれた領域を $V$ とします（図1）。中の電荷は、どれも $S$ より内側にあり、$S$ の上に電荷はありません。$S$ の外にも電荷があるかもしれませんが、その位置も大きさもわかりません。

  $S$ の上のすべての点で、静電ポテンシャル $phi$ と、電場の外向きの法線成分 $E_n = bold(E) dot hat(bold(n))$ が測ってあります。測ったのは、中の電荷と外の電荷の両方がつくる、全体の $phi$ と $E_n$ です。

  #zu([1], fig1, [閉じた面 $S$（青）と、中の電荷（赤）。外の電荷（灰色）は、あるかどうかもわからない。$hat(bold(n))$ は外向きの単位法線ベクトル。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　中の電荷の双極子モーメントの $z$ 成分 $p_z = integral_V z rho dif V$ を、$S$ の上の $phi$ と $E_n$ だけから計算する式を作りなさい。また、外の電荷がどんなものでも、この式で正しい $p_z$ が出る理由を説明しなさい。],
    [(2)　原点に、双極子モーメント $p bold(e)_z$ の小さな電気双極子があり、外の電荷が、一様な電場 $E_0 bold(e)_z$ をつくっています。$S$ を、原点を中心とする半径 $R$ の球面として、(1) の式の値を計算し、$p$ になることを確かめなさい。式の中の、$E_n$ がかかわる部分だけでは、値はいくらになりますか。],
    [(3)　$z$ のかわりに関数 $w(x, y, z)$ をかけた積分 $integral_V w rho dif V$ も、(1) と同じやり方で、$S$ の上の値だけから計算できるのは、$w$ がどんな条件を満たすときですか。また、$w = x^2 + y^2 + z^2$ のときは、$S$ の上の値をどう組み合わせても計算できないことを、例を作って示しなさい。],
  )
]
