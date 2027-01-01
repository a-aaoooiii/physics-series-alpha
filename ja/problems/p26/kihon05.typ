#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.3(3) は、2つの円のあいだで r^(1/2) cos(φ/2) が使えない理由を答える。ここは、扇形の板なら整数でないべきが使えることを、2本の辺の条件から示す。指数 π/α が角の開き方で変わり、とがった角ほど奥が冷たいことを読む。

// 図1：中心角 α の扇形。まっすぐな2辺は 0~℃（青）、弧は U0 sin(πφ/α)（赤）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 3.3
  let al = 60deg
  line((0, 0), ..range(31).map(i => (A * calc.cos(al * i / 30), A * calc.sin(al * i / 30))), close: true, fill: c.gray-l, stroke: none)
  line((0, 0), (A, 0), stroke: (paint: c.blue, thickness: 2pt))
  line((0, 0), (A * calc.cos(al), A * calc.sin(al)), stroke: (paint: c.blue, thickness: 2pt))
  arc((0, 0), start: 0deg, stop: al, radius: A, anchor: "origin", stroke: (paint: c.red, thickness: 2pt))
  // 中央の線
  line((0, 0), (A * calc.cos(al / 2), A * calc.sin(al / 2)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  let ph = 42deg
  let q = 2.1
  arr((0, 0), (q * calc.cos(ph), q * calc.sin(ph)), color: c.ink, w: 0.8pt, s: 0.45)
  circle((q * calc.cos(ph), q * calc.sin(ph)), radius: 0.05, fill: c.ink, stroke: none)
  content((q * calc.cos(ph) + 0.05, q * calc.sin(ph) + 0.05), anchor: "south-west", lab(size: 8pt)[$(r, phi)$])
  arc((0, 0), start: 0deg, stop: ph, radius: 0.85, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.02 * calc.cos(13deg), 1.02 * calc.sin(13deg)), lab(size: 8pt)[$phi$])
  content((A / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[$phi = 0$：0~℃])
  content((A / 2 * calc.cos(al) - 0.15, A / 2 * calc.sin(al) + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$phi = alpha$：0~℃])
  content((A * calc.cos(al / 2) + 0.12, A * calc.sin(al / 2) + 0.05), anchor: "west", lab(size: 8pt, fill: c.red)[$r = a$：$U_0 sin(pi phi \/ alpha)$])
  content((-0.1, -0.05), anchor: "east", lab(size: 8pt, fill: c.sub)[O])
})

#problem([5], level: "kihon", title: [扇形の板：1周しない角], fuda: "26-5", time: [15分], types: ([説明],))[
  半径 $a$、中心角 $alpha$ の扇形の薄い板があります（図1）。両面は断熱してあり、板の中に熱の源はありません。2本のまっすぐな辺 $phi = 0$ と $phi = alpha$ を 0~℃ に、弧 $r = a$ を $U_0 sin(pi phi \/ alpha)$（$U_0 > 0$）に保ちます。時刻によらない温度 $u(r, phi)$ は、極座標のラプラス方程式
  $ 1 / r (partial) / (partial r) (r (partial u) / (partial r)) + 1 / r^2 (partial^2 u) / (partial phi^2) = 0 $
  を満たします。

  #zu([1], fig-k05, [中心角 $alpha$ の扇形の板。点線は中央の線 $phi = alpha \/ 2$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$u = R(r) Phi(phi)$ とおいて変数を分け、板の温度が
    $ u(r, phi) = U_0 (r / a)^(pi \/ alpha) sin (pi phi) / alpha $
    となることを示しなさい。どの条件が角の部分を決め、どの条件が $r$ の部分を決めたかがわかるように書くこと。],
    [(2)　中央の線の上の、$r = a \/ 2$ の点の温度は、$alpha = pi$、$pi \/ 3$、$pi \/ 6$ のとき、それぞれ $U_0$ の何倍ですか。角がとがっているほど奥が冷たいのはなぜかを、2本の辺の役割から説明しなさい。],
    [(3)　切れ目のない円い板では、角の部分は $cos m phi$、$sin m phi$（$m$ は0以上の整数）に限られます。扇形の板で、$pi \/ alpha$ が整数でなくてもよいのはなぜですか。また、円い板に、中心から縁まで半径にそって切れ目を入れ、切れ目の両側を 0~℃ に保ちます（$alpha = 2 pi$ の扇形です）。縁を $U_0 sin(phi \/ 2)$ に保つとき、切れ目のちょうど反対側の $phi = pi$、$r = a \/ 2$ の温度は $U_0$ の何倍ですか（3けた。$sqrt(2) approx 1.414$ とします）。],
  )
]
