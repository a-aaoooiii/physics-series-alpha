#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の定理と確認問題8.1(2) は「鏡に映しても変わらない分布 → 面の上の磁場は面に垂直」だけを使う。ここは「映すと電流がすべて逆になる分布 → 面に平行」という対になる規則を自分で示し、4つの場面で使い分ける。

#let k09-dot(p, r: 0.12, col: c.orange) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 1pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let k09-cross(p, r: 0.12, col: c.orange) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.66
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 1pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 1pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 1pt))
}
#let k09-mirror = (paint: c.blue, thickness: 1.1pt, dash: "dashed")
#let k09-axis = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
// 図1 の4つの場面。青の破線が鏡の面
#let fig-k09(kind) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.72
  let w = 1.45
  if kind in ("a", "b") {
    line((0, -1.3), (0, 1.3), stroke: k09-mirror)
  } else {
    line((0, -1.3), (0, 1.3), stroke: k09-axis)
    line((-w, 0), (w, 0), stroke: k09-mirror)
  }
  if kind == "a" {
    k09-cross((-R, 0))
    k09-dot((R, 0))
  } else if kind == "b" {
    circle((0, 0), radius: R, stroke: (paint: c.orange, thickness: 1.4pt))
    for a in (-12deg, 168deg) {
      arc((0, 0), start: a, stop: a + 24deg, radius: R, anchor: "origin", stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
    }
  } else if kind == "c" {
    k09-dot((-R, 0))
    k09-cross((R, 0))
  } else {
    k09-dot((-R, 0.6))
    k09-cross((R, 0.6))
    k09-cross((-R, -0.6))
    k09-dot((R, -0.6))
  }
})

#problem([9], level: "kihon", title: [鏡に映すと、電流が逆になるとき], fuda: "19-8", time: [20分], types: ([作図], [説明]))[
  電流の分布が、ある平面について鏡に映しても変わらないとき、その平面の上の点の磁場は、平面に垂直です（この規則は使ってかまいません）。この問題では、鏡に映した分布が、もとの分布の電流の向きをすべて逆にしたものになる場合を考えます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　鏡の面を $y = 0$ とし、面の上に点 P をとります。もとの分布の小さな部分の向きを $(A_1, A_2, A_3)$、そこから P へのベクトルを $(C_1, C_2, C_3)$ とします。鏡に映した位置にも電流の小さな部分があり、その向きが $(-A_1, A_2, -A_3)$、そこから P へのベクトルが $(C_1, -C_2, C_3)$ となることを説明しなさい。この2つの部分がつくる磁場を足し合わせて、P の磁場が鏡の面に平行であることを示しなさい。],
    [(2)　図1の (a) から (d) について、鏡に映した電流の分布が「変わらない」か「すべて逆になる」かを答え、鏡の面の上の磁場の向きを図に描きなさい。(b) では、円電流の輪を含む面（紙面）の上の点について描きなさい。],
    [(3)　2つの規則を使って、円電流の磁場は、どの点でも、軸のまわりを回る向き（$bold(e)_phi$ の向き）の成分をもたないことを説明しなさい。さらに、円電流の輪を含む面の上では、軸の向き（$z$ 軸の向き）の成分だけになることを説明しなさい。],
  )
  #zu([1], {
    set text(size: 9pt)
    grid(columns: 4, column-gutter: 7mm, row-gutter: 6pt, align: center + horizon,
      fig-k09("a"), fig-k09("b"), fig-k09("c"), fig-k09("d"),
      [(a) 往復する導線], [(b) 円電流（正面）], [(c) 円電流（断面）], [(d) 2つの円電流],
    )
  }, [青の破線が鏡の面で、どれも紙面に垂直。橙が電流（$dot.o$ は紙面の裏から表、$times.o$ は表から裏）。(a) は平行な長い2本の導線。(b) は円電流を軸の向きから、(c) は同じ円電流を軸を含む断面で見た図。(d) は、軸を含む断面で見た、同じ大きさで電流が逆向きの2つの円電流で、鏡の面から同じ距離にある。灰色の点線は円電流の軸。])
]
