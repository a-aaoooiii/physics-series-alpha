#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「3つのおもりをつなぐばねの行列」・確認問題1.1 は、行列から固有方程式を解いて固有ベクトルを求める。ここは逆向きに、2つのベクトルの行き先から固有値を読み、行列を組み立てる。到達テスト1(3) は何乗の式を求める問題で、ここは、くり返しかけた点の向きがどこへ近づくかを図で調べる。

// 図1：2つのベクトル（青）と、その行き先（橙）
#let fig-k01 = cetz.canvas(length: 0.66cm, {
  import cetz.draw: *
  for i in range(-2, 6) { line((i, -1.5), (i, 2.6), stroke: (paint: c.line, thickness: 0.35pt)) }
  for j in range(-1, 3) { line((-2.4, j), (5.4, j), stroke: (paint: c.line, thickness: 0.35pt)) }
  arr((-2.4, 0), (5.7, 0), color: c.sub, w: 0.6pt, s: 0.45)
  arr((0, -1.5), (0, 2.9), color: c.sub, w: 0.6pt, s: 0.45)
  content((5.8, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  arr((0, 0), (4, 2), color: c.orange, w: 0.9pt)
  arr((0, 0), (1, -1), color: c.orange, w: 0.9pt)
  arr((0, 0), (2, 1), color: c.blue, w: 2pt, s: 0.7)
  arr((0, 0), (-1, 1), color: c.blue, w: 2pt, s: 0.7)
  content((1.95, 1.15), anchor: "south", box(fill: white, inset: 1pt, lab(fill: c.blue)[$(2, 1)$]))
  content((-1.1, 1.08), anchor: "south", box(fill: white, inset: 1pt, lab(fill: c.blue)[$(-1, 1)$]))
  content((4.1, 2.05), anchor: "west", box(fill: white, inset: 1pt, lab(fill: c.orange)[$(4, 2)$]))
  content((1.1, -1.05), anchor: "west", box(fill: white, inset: 1pt, lab(fill: c.orange)[$(1, -1)$]))
})

#problem([1], level: "kihon", title: [2つの矢印だけで、行列がわかる], fuda: "9-1", time: [20分], types: ([作図],))[
  平面のベクトルを動かす線形変換 $f$ があります。$f$ を表す行列 $A$ は知らされていませんが、2つのベクトルの行き先だけがわかっています（図1）。
  $ f(2, 1) = (4, 2), quad f(-1, 1) = (1, -1) $

  #zu([1], fig-k01, [2つのベクトル（青の太い矢印）と、$f$ による行き先（橙の細い矢印）。])

  線形変換は、和と数倍を保ちます。つまり、$bold(u)$、$bold(v)$ をベクトル、$a$、$b$ を数とすると、$f(a bold(u) + b bold(v)) = a f(bold(u)) + b f(bold(v))$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$A$ の固有値を2つとも答え、それぞれの固有ベクトルを1つずつ挙げなさい。図1のどこからわかるかも書きなさい。],
    [(2)　$bold(e)_x = (1, 0)$ と $bold(e)_y = (0, 1)$ を、$(2, 1)$ と $(-1, 1)$ の線形結合で書きなさい。それを使って $f(bold(e)_x)$ と $f(bold(e)_y)$ を求め、$bold(e)_x$ のほうは、矢印をつないだ図でも確かめなさい。さらに $A$ を書き、固有方程式の解が (1) の固有値になることを確かめなさい。],
    [(3)　点 $(1, 0)$ に、$A$ を1回、2回、…、5回かけた点を求め、図に描きなさい。回数をふやすと、原点とその点を結ぶ直線は、ある決まった直線に近づきます。どの直線かを答え、近づくわけを説明しなさい。また、出発点を変えたとき、その直線に近づかないのは、どこから出発したときですか（原点は除きます）。],
  )
]
