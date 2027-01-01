#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.2 は、止まっている物体への1回の弾性衝突で、あとの速度の公式と極限を求める。ここは2回の衝突をつなぎ、あいだにはさむ球の質量を変数にして、伝わる速さがいちばん大きくなる質量を選ぶ。

// 図1：上は直接当てる場合、下はあいだに球 C をはさむ場合
#let fig-chain = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ball(x, r, col, coll, label, name) = {
    circle((x, r), radius: r, fill: coll, stroke: (paint: col, thickness: 0.9pt))
    content((x, r), lab(size: 8.5pt)[#label])
    content((x, 2 * r + 0.08), anchor: "south", lab(size: 8.5pt, fill: col)[#name])
  }
  let base(y) = line((-0.4, y), (9.4, y), stroke: (paint: c.sub, thickness: 0.7pt))
  base(0)
  ball(1.0, 0.55, c.blue, c.blue-l, [$4 m$], [A])
  arr((1.7, 0.55), (2.8, 0.55), color: c.red, w: 1.1pt)
  content((2.25, 0.65), anchor: "south", lab(fill: c.red)[速さ $v$])
  ball(8.0, 0.34, c.orange, c.orange-l, [$m$], [B])
  group({
    translate((0, -1.9))
    base(0)
    ball(1.0, 0.55, c.blue, c.blue-l, [$4 m$], [A])
    arr((1.7, 0.55), (2.8, 0.55), color: c.red, w: 1.1pt)
    content((2.25, 0.65), anchor: "south", lab(fill: c.red)[速さ $v$])
    ball(4.9, 0.43, c.green, c.green-l, [$x m$], [C])
    ball(8.0, 0.34, c.orange, c.orange-l, [$m$], [B])
  })
})

#problem([2], level: "hyojun", title: [あいだに1つはさむと、よく伝わる], fuda: "5-2", time: [30分], types: ([説明],))[
  なめらかな直線の上で、質量 $4 m$ の球 A が速さ $v$ で進み、止まっている質量 $m$ の球 B に正面からぶつかります（図1の上）。衝突はすべて弾性衝突とします。

  #zu([1], fig-chain, [上：A を B に直接ぶつける。下：A と B のあいだに、止まっている質量 $x m$ の球 C をはさむ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　衝突のあとの B の速さを求めなさい。また、はじめに A がもっていた運動エネルギーのうち、B にわたった割合を求めなさい。],
    [(2)　A と B のあいだに、止まっている質量 $x m$ の球 C をはさみます（$x$ は正の数。図1の下）。衝突は、A と C、C と B の順に1回ずつ起こるとして、そのときの B の速さを $x$ で表しなさい。],
    [(3)　(2) の B の速さがいちばん大きくなる $x$ と、そのときの B の速さ、B にわたる運動エネルギーの割合を求めなさい。また、その $x$ では、2回の衝突のあとに球どうしがもうぶつからないことを確かめなさい。],
    [(4)　$x = 1$ のときと $x = 4$ のときは、B の速さが (1) と同じになります。(2) の式で確かめたうえで、そうなる理由を、式を使わずに説明しなさい。],
    [(5)　A と B のあいだに、質量が $4 m$ から $m$ まで少しずつ軽くなる球をたくさん並べ、となりどうしの質量のちがいをとても小さくします。B の速さは、どんな値に近づくと予想できますか。運動エネルギーに注目して答えなさい。],
  )
]
