#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.3・到達テスト3 は、U の式からつり合いの点とセパラトリクスを計算する。ここは式を与えず、深さの違う2つの谷の図だけから軌道の図を描く。同じエネルギーに2つの軌道がある場面で、エネルギーだけでは動きが決まらないことを言葉にする。

// 図1：U(q) = (q² − 1)² + 0.3q（式は問題文に書かない）。谷底 q = −1.036（−0.305）、山 0.075（1.011）、谷底 0.960（0.294）。
// 水平線は E1 = 0、E2 = 0.6、E3 = 山の高さ、E4 = 1.6
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 1.55)
  let U(q) = calc.pow(q * q - 1, 2) + 0.3 * q
  let (qa, qb, qc) = (-1.03558, 0.07543, 0.96015)
  let st = (paint: c.sub, thickness: 0.5pt)
  let y0 = -0.62
  line((-1.75 * sx, y0 * sy), (1.75 * sx, y0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.75 * sx + 0.06, y0 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  for (e, tt, col, ds) in ((0.0, [$E_1$], c.green, "solid"), (0.6, [$E_2$], c.blue, "solid"), (U(qb), [$E_3$], c.red, "dashed"), (1.6, [$E_4$], c.purple, "solid")) {
    line((-1.75 * sx, e * sy), (1.6 * sx, e * sy), stroke: (paint: col, thickness: 0.8pt, dash: ds))
    content((1.6 * sx + 0.08, e * sy), anchor: "west", lab(size: 8pt, fill: col, tt))
  }
  for (q, tt) in ((qa, [$q_"A"$]), (qb, [$q_"B"$]), (qc, [$q_"C"$])) {
    line((q * sx, y0 * sy), (q * sx, U(q) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((q * sx, y0 * sy - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, tt))
  }
  fplot(U, -1.68, 1.565, sx: sx, sy: sy, n: 160, stroke: (paint: c.ink, thickness: 1.5pt))
  content((-1.68 * sx - 0.02, U(-1.68) * sy + 0.06), anchor: "south", lab(size: 8.5pt)[$U(q)$])
})

#problem([3], level: "kihon", title: [ポテンシャルの図から、相空間の図を描く], fuda: "14-3", time: [15分], types: ([作図], [説明]))[
  質量 $m$ の物体が、直線の上（座標 $q$）を、図1のポテンシャルエネルギー $U(q)$ のもとで動きます（$H = p^2 \/ (2 m) + U(q)$）。$U$ は $q_"A"$ と $q_"C"$ に谷底、$q_"B"$ に山の頂上をもち、図の外では、左へ行っても右へ行っても、限りなく高くなります。エネルギー $E_1$〜$E_4$ のうち、$E_3$ は山の頂上の高さにちょうど等しい値です。

  #zu([1], fig-k03, [物体のポテンシャルエネルギー $U(q)$ と、4つのエネルギー。左の谷のほうが深い。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$E_1$、$E_2$、$E_4$ のそれぞれについて、相空間 $(q, p)$ の軌道がいくつあるかを答えなさい。それぞれの軌道は、$q_"A"$、$q_"B"$、$q_"C"$ のどれを内側に囲みますか。],
    [(2)　$E_1$〜$E_4$ の軌道を、すべて1枚の相空間に描きなさい。進む向きを矢印で示し、それぞれの閉じた軌道で、$abs(p)$ がいちばん大きくなる位置に印をつけなさい。式の計算は要りません。],
    [(3)　「エネルギーが $E_2$ だ」とわかっただけでは、物体がこの先どこを動くかは決まりません。なぜですか。また、エネルギーが $E_3$ で左の谷にいる物体は、山を越えて右の谷へ移れますか。],
  )
]
