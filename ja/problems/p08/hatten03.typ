#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節ステップ4 は直交行列の分類で折り返しの行列に触れるだけ、第5巻 第2節は1回の衝突の前後だけ。ここは、目盛りを質量で変えた平面で「物体どうしの衝突」と「壁との衝突」を2つの折り返しと読み、回転の角で衝突の回数を数える。
// 目次案からの変更：(3) の2つ目の質量比を 100 倍から 36 倍に替えた。100 倍はよく知られた例で、θ ≈ √(m/M) だけでも正しい回数が出る。36 倍では、その近似だと1回少なくなり、次の項まで入れて上下からはさむ必要がある。

// 図1：左から、壁、A（質量 m、止まっている）、B（質量 M、左へ速さ V0）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.2, 0), (8.2, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  rect((-0.2, 0), (0, 1.35), fill: c.gray-l, stroke: none)
  line((0, 0), (0, 1.35), stroke: (paint: c.ink, thickness: 1.2pt))
  content((-0.3, 0.75), anchor: "east", lab(size: 8.5pt)[壁])
  rect((2.0, 0), (2.6, 0.6), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  content((2.3, 0.3), lab(size: 8.5pt, fill: c.blue)[$m$])
  content((2.3, 0.68), anchor: "south", lab(size: 8.5pt, fill: c.blue)[A（止まっている）])
  rect((5.6, 0), (6.7, 1.0), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  content((6.15, 0.5), lab(size: 8.5pt, fill: c.orange)[$M$])
  content((6.15, 1.06), anchor: "south", lab(size: 8.5pt, fill: c.orange)[B])
  arr((5.5, 0.5), (4.6, 0.5), color: c.orange, w: 1.3pt)
  content((4.95, 0.58), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$V_0$])
  arr((7.2, 0.5), (8.1, 0.5), color: c.sub, w: 0.8pt)
  content((7.65, 0.58), anchor: "south", lab(size: 8pt, fill: c.sub)[正の向き])
})

#problem([3], level: "hatten", title: [壁と2つの物体：衝突を、回転で数える], fuda: "8-2, 8-7, 8-8, 5-2", time: [75分], types: ([作図], [見積もり]))[
  水平でなめらかな床の上の一直線に、左から順に、固定された壁、質量 $m$ の物体 A、質量 $M$ の物体 B が並んでいます（$M >= m$）。はじめ A は止まっていて、B が速さ $V_0$ で左へ進んできます（図1）。A と B の衝突も、A と壁の衝突も弾性衝突で、2つの衝突が同時に起こることはないとします。

  速度は右向きを正とし、A の速度を $v$、B の速度を $V$ とします。はじめは $v = 0$、$V = -V_0$ です。

  #zu([1], fig1, [壁と、2つの物体 A、B。B が A に当たり、A は壁とのあいだを行き来しながら、何度も B に当たる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$X = sqrt(M) V$、$Y = sqrt(m) v$ とおき、2つの速度の組を、平面の点 $(X, Y)$ で表します。A と B の衝突、A と壁の衝突で、点 $(X, Y)$ はそれぞれどんな操作で移りますか。保存される量をもとに導きなさい。],
    [(2)　もう衝突が起こらなくなる条件を $v$ と $V$ で書き、それが $(X, Y)$ の平面のどの部分にあたるかを図に描きなさい。次に、$tan theta = sqrt(m \/ M)$ となる角 $theta$（$0 < theta <= 45 degree$）を使って、衝突の回数 $N$（A と B、A と壁の合計）の決まり方を求めなさい。],
    [(3)　$M = 3 m$ のとき、$N$ と、最後の $v$、$V$ を求めなさい。また、$M = 36 m$ のとき、$N$ を求めなさい。$0 < u < 1$ のとき、$tan theta = u$ となる鋭角 $theta$（単位は rad）について、次の不等式が成り立つことは使ってかまいません。
      $ u - u^3 / 3 < theta < u - u^3 / 3 + u^5 / 5 $],
  )
]
