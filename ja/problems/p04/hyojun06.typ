#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題1.3は、向きの決まった2本の糸の張力を求める。例題「原点からの距離の勾配」は計算だけ。ここは、つり合いを「距離の和の勾配が0」と言い直して糸の角を求め、いちばん短い道の問題と同じだとわかるところまで進む。

// 図1：板と3つの穴、結び目、おもり（斜めから見た図）。板の上の点 (x, y) を、右と奥に写す
#let fig-board = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(x, y) = (x + 0.42 * y, 0.42 * y)
  let H = (P(-1.9, -0.9), P(1.8, -1.0), P(-0.75, 1.45))
  let K = P(-0.1, -0.15)
  // 糸（板の下）とおもり
  let len = (1.55, 1.15, 2.0)
  for i in range(3) {
    let q = H.at(i)
    line(q, (q.at(0), q.at(1) - len.at(i)), stroke: (paint: c.sub, thickness: 0.7pt, dash: if i == 2 { "dashed" } else { none }))
  }
  // 板
  line(P(-3.0, -1.7), P(2.9, -1.7), P(2.9, 2.1), P(-3.0, 2.1), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  // 板より手前に見える、糸の下の部分とおもり
  for i in range(3) {
    let q = H.at(i)
    let yb = q.at(1) - len.at(i)
    let ye = -0.42 * 1.7
    line((q.at(0), ye), (q.at(0), yb), stroke: (paint: c.sub, thickness: 0.7pt))
    rect((q.at(0) - 0.17, yb - 0.36), (q.at(0) + 0.17, yb), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((q.at(0) + 0.24, yb - 0.2), anchor: "west", lab(fill: c.orange)[#([$m_1$], [$m_2$], [$m_3$]).at(i)])
  }
  // 板の上の糸
  for q in H {
    line(K, q, stroke: (paint: c.blue, thickness: 1.1pt))
    circle(q, radius: (0.09, 0.055), fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  }
  circle(K, radius: 0.075, fill: c.red, stroke: none)
  content((K.at(0) + 0.05, K.at(1) - 0.12), anchor: "north", lab(fill: c.red)[結び目 $bold(r)$])
  content((H.at(0).at(0) - 0.12, H.at(0).at(1) + 0.03), anchor: "east", lab[$bold(a)_1$])
  content((H.at(1).at(0) + 0.14, H.at(1).at(1) + 0.03), anchor: "west", lab[$bold(a)_2$])
  content((H.at(2).at(0) + 0.14, H.at(2).at(1) + 0.03), anchor: "west", lab[$bold(a)_3$])
  content((P(2.9, 2.1).at(0) + 0.08, P(2.9, 2.1).at(1) - 0.1), anchor: "west", lab(size: 8pt, fill: c.sub)[水平な板])
})

#problem([6], level: "hyojun", title: [結び目のつり合いと、いちばん短い道], fuda: "4-1, 4-8, 4-10", time: [40分], types: ([作図], [説明]))[
  水平な板に、3つの小さな穴があいています。板の上の1点を原点として、穴の位置ベクトルを $bold(a)_1$、$bold(a)_2$、$bold(a)_3$ とします（3つの穴は、1つの直線の上にはありません）。3本の糸を板の上で1つに結び、それぞれを穴に通して、板の下に質量 $m_1$、$m_2$、$m_3$ のおもりをつるします（図1）。糸は軽くて伸びず、摩擦は無視します。重力の加速度の大きさを $g$ とします。

  結び目の位置ベクトルを $bold(r)$ とし、結び目は穴とは重ならないとします。穴 $i$ から結び目へ向かう単位ベクトルを
  $ hat(bold(u))_i = (bold(r) - bold(a)_i) / abs(bold(r) - bold(a)_i) quad (i = 1, 2, 3) $
  とします。

  #zu([1], fig-board, [水平な板の3つの穴に糸を通し、板の上で結ぶ。板の下のおもりが、それぞれの糸を引く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3つのおもりのポテンシャルエネルギーの和が
      $ U(bold(r)) = g (m_1 abs(bold(r) - bold(a)_1) + m_2 abs(bold(r) - bold(a)_2) + m_3 abs(bold(r) - bold(a)_3)) + "（定数）" $
      であることを示しなさい。また、$-nabla U$ を求め、それが、手で止めた結び目を3本の糸が引く力の和であることを、力の矢印の図を描いて確かめなさい。],
    [(2)　結び目がつり合って静止しています。3つのおもりの質量が等しいとき、どの2本の糸のなす角も $120 degree$ であることを示しなさい。質量の比が $m_1 : m_2 : m_3 = 3 : 4 : 5$ のとき、1本目と2本目の糸のなす角は何度ですか。],
    [(3)　結び目を、単位ベクトル $hat(bold(e))$ の向きにまっすぐ、距離 $s$ だけ動かします。このとき $dif^2 abs(bold(r) - bold(a)_i) \/ upright(d) s^2 >= 0$ であることを示し、つり合いの位置で $U$ がいちばん小さいことを説明しなさい。],
    [(4)　3つの町が、平らな土地の $(-3, 0)$、$(3, 0)$、$(0, 4)$ にあります（単位は km）。1つの分かれ道から、3つの町へまっすぐな道を1本ずつ通すとき、道の長さの和がいちばん短くなる分かれ道の位置と、そのときの長さの和を求めなさい（$sqrt(3) = 1.73$）。],
  )
]
