#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト4 は3つの井戸の輪を射影の形で解き、第7節の例題は縮退した準位の中で固有ケットを選び直す。ここは縮退が「交換しない2つの演算子」から来ることを一般に示し、4つの井戸の輪を、1つずらす演算子の固有値だけで解く。

// 図1：輪に並んだ4つの井戸。0 から左回りに 0、1、2、3。S は1つずらす、M は 0 と 2 を通る線での折り返し
#let fig-ring = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.35
  let P(n, r) = (r * calc.cos(n * 90deg), r * calc.sin(n * 90deg))
  circle((0, 0), radius: R, stroke: 0.7pt + c.sub)
  line((-2.35, 0), (2.35, 0), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  for n in range(4) {
    circle(P(n, R), radius: 0.3, fill: c.blue-l, stroke: 1pt + c.blue)
    content(P(n, R), lab(fill: c.blue)[$#n$])
  }
  curve(t => (1.95 * calc.cos(t * 1deg), 1.95 * calc.sin(t * 1deg)), 22, 66, n: 30, stroke: 1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((1.62, 1.55), anchor: "west", lab(fill: c.blue)[$hat(S)$：1つずらす])
  line((0, 0.85), (0, -0.85), stroke: 1pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.5))
  content((2.45, 0), anchor: "west", lab(fill: c.orange)[$hat(M)$：この線で折り返す])
})

#problem([4], level: "hyojun", title: [縮退はどこから来るか：輪になった4つの井戸], fuda: "40-4, 40-5, 40-7, 40-8", time: [40分], types: ([説明],))[
  エネルギーの準位が縮退するわけを、はじめに一般の形で、次に輪になった4つの井戸で調べます。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　観測量 $hat(H)$ の固有値はとびとびだとします。演算子 $hat(A)$、$hat(B)$ がどちらも $hat(H)$ と交換し、$[hat(A), hat(B)] != 0$ なら、$hat(H)$ には縮退した準位が必ずあることを示しなさい（$hat(A)$、$hat(B)$ は、エルミートでなくてもかまいません）。],
  )
  同じ形の4つの井戸が輪に並び、粒子はとなりの井戸へ行き来できます（図1）。それぞれの井戸にいる状態 $|0 chevron.r$、$|1 chevron.r$、$|2 chevron.r$、$|3 chevron.r$ は正規直交で、番号は4で割った余りで読みます（$|4 chevron.r = |0 chevron.r$、$lr(|-1 chevron.r) = |3 chevron.r$）。ハミルトニアン $hat(H)$ と、1つずらす演算子 $hat(S)$、折り返す演算子 $hat(M)$ を、次のように決めます（$Delta > 0$）。
  $ hat(H) |n chevron.r = -Delta (|n + 1 chevron.r + |n - 1 chevron.r), quad hat(S) |n chevron.r = |n + 1 chevron.r, quad hat(M) |n chevron.r = lr(|-n chevron.r) $
  #zu([1], fig-ring, [輪に並んだ4つの井戸。$hat(M)$ は、井戸0と2を通る線で折り返し、1と3を入れかえる。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(2)　$hat(S)$ と $hat(M)$ が、どちらも $hat(H)$ と交換することと、$hat(S)$ と $hat(M)$ はたがいに交換しないことを示しなさい。],
    [(3)　$hat(S)$ の固有値と固有ケットをすべて求め、それを使って $hat(H)$ のエネルギーを求めなさい。また、縮退した準位の固有ケットに $hat(M)$ をかけるとどうなるかを調べ、(1) とのつながりを説明しなさい。],
    [(4)　粒子ははじめ井戸0にいます。時刻 $t$ に、それぞれの井戸に見つかる確率を、$phi = Delta t \/ ℏ$ で表しなさい。向かいの井戸2に確実に見つかる最初の時刻はいつですか。],
  )
]
