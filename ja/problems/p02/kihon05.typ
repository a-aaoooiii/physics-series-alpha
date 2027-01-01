#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節の例題「高いところでの重力の加速度」は1次まで、第4節の例題「万有引力のポテンシャルエネルギーと mgh」は2次まで、どちらも片側だけを展開する。ここは距離の2乗に反比例する力を、近い側と遠い側の両方で展開して比べ、差に奇数次、和に偶数次の項だけが残ることを読む。

// 図1：地球の中心と月の中心のあいだの距離を1としたときの、近い側と遠い側（地球の大きさは誇張）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (d, r) = (7.6, 1.15)
  circle((0, 0), radius: 0.32, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  content((0, 0.42), anchor: "south", lab[月])
  circle((d, 0), radius: r, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content((d, r + 0.08), anchor: "south", lab[地球])
  line((0, 0), (d + r, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for (x, t, an, dx) in ((d - r, [近い側], "south-east", -0.08), (d, [中心], "south", 0), (d + r, [遠い側], "south-west", 0.08)) {
    circle((x, 0), radius: 0.07, fill: c.orange, stroke: none)
    content((x + dx, 0.12), anchor: an, lab(t))
  }
  // 距離
  for (i, x, t) in ((0, d - r, [$1 - epsilon$]), (1, d, [$1$]), (2, d + r, [$1 + epsilon$])) {
    let y = -1.45 - 0.42 * i
    line((x, -0.1), (x, y - 0.1), stroke: (paint: c.line, thickness: 0.5pt))
    arr((0.05, y), (x, y), color: c.sub, w: 0.6pt, s: 0.4)
    content((2.6, y), box(fill: white, inset: (x: 3pt, y: 1pt), lab(size: 8.5pt, t)))
  }
  line((0, -0.32), (0, -2.45), stroke: (paint: c.line, thickness: 0.5pt))
})

#problem([5], level: "kihon", title: [近い側と遠い側で、引く力はどれだけ違うか], fuda: "2-4", time: [15分], types: ([説明],))[
  月が物体を引く力の大きさは、月の中心から物体までの距離の2乗に反比例します。地球の中心から月の中心までの距離を1とすると、地球の半径はおよそ $epsilon = 1 \/ 60$ です。同じ質量の物体を、地球の中心、月にいちばん近い側、いちばん遠い側の3か所に置いたとします（図1）。月が引く力の大きさを、地球の中心での大きさで割ると、近い側では次の $f(epsilon)$、遠い側では $f(-epsilon)$ になります。
  $ f(epsilon) = 1 / (1 - epsilon)^2 $

  #zu([1], fig-k05, [月の中心から3つの点までの距離。地球と月の大きさは、実際より大きく描いてある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$f(epsilon)$ と $f(-epsilon)$ を、$epsilon$ について2次まで展開しなさい。$epsilon = 1 \/ 60$ を入れた値を小数第4位まで求め、正確な値 $(60 \/ 59)^2 = 1.03418 dots$、$(60 \/ 61)^2 = 0.96748 dots$ と比べなさい。],
    [(2)　地球の中心とくらべて、近い側では何%強く、遠い側では何%弱く引かれますか。この2つの割合がほとんど同じ大きさになる理由と、少しだけ違う理由を、(1) の展開の項を使って説明しなさい。],
    [(3)　差 $D = f(epsilon) - f(-epsilon)$ の展開には $epsilon$ の奇数次の項だけが、和 $S = f(epsilon) + f(-epsilon)$ の展開には偶数次の項だけが現れることを示し、$D$ と $S$ を3次まで求めなさい。$D$ を1次の項だけで見積もると、ずれはおよそ何%ですか。],
  )
]
