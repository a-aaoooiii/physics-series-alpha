#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節ステップ3は「温度が等しければ μ の高いほうから低いほうへ移る」、第2節の例題は理想気体の μ(T, P)。ここは重力があるので、高さで μ が違っていても平衡になる。液面の上下で圧力が違う水と水蒸気のつり合いを、同じ条件から確かめる。

// 図1：底に水、細い管の中の高さ h に液面。残りは水蒸気
#let fig-tube = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 水だまり
  rect((0, 0), (5.2, 0.7), fill: c.blue-l, stroke: none)
  // 管の中の水
  rect((2.3, 0.25), (2.7, 2.35), fill: c.blue-l, stroke: none)
  // 液面（曲がっている）
  merge-path(fill: white, stroke: none, {
    line((2.3, 2.36), (2.3, 2.35))
    bezier((2.3, 2.35), (2.7, 2.35), (2.4, 2.08), (2.6, 2.08))
    line((2.7, 2.35), (2.7, 2.36))
  })
  bezier((2.3, 2.35), (2.7, 2.35), (2.4, 2.08), (2.6, 2.08), stroke: 1.1pt + c.blue)
  line((0, 0.7), (2.3, 0.7), stroke: 1.1pt + c.blue)
  line((2.7, 0.7), (5.2, 0.7), stroke: 1.1pt + c.blue)
  // 管と容器
  line((2.3, 0.25), (2.3, 2.75), stroke: 1.0pt + c.ink)
  line((2.7, 0.25), (2.7, 2.75), stroke: 1.0pt + c.ink)
  rect((0, 0), (5.2, 3.3), stroke: 1.8pt + c.ink)
  content((1.1, 0.33), lab(size: 8.5pt, fill: c.blue)[水])
  content((1.1, 2.2), lab(size: 8.5pt)[水蒸気])
  content((2.5, 2.8), anchor: "south", lab(size: 8pt)[細い管])
  // 高さ h
  line((2.8, 2.15), (3.75, 2.15), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((3.6, 0.7), (3.6, 2.15), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((3.7, 1.42), anchor: "west", lab(size: 9pt)[$h$])
  // 高さの軸
  line((5.75, 0.7), (5.75, 3.2), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((5.75, 3.25), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$])
  line((5.67, 0.7), (5.83, 0.7), stroke: 0.6pt + c.sub)
  content((5.88, 0.7), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z = 0$])
})

#problem([1], level: "hyojun", title: [重さのある気体：下のほうが $mu$ は高いのに], fuda: "33-1, 33-2, 33-5, 1-10", time: [30分], types: ([説明],))[
  背の高い閉じた容器の中に、1種類の物質が入っています。温度は、どこも $T$ に保たれています。1 mol の質量を $M_upright(w)$、重力加速度を $g$、高さ $z$ での圧力を $P(z)$ とします。

  高さ $z$ の薄い層の化学ポテンシャル $mu(T, P(z))$ は、重力を入れずに、その層の温度と圧力だけで決まる値とします。重力のポテンシャルエネルギーまで含めると、高さ $z$ の層のヘルムホルツの自由エネルギーは、層の物質 1 mol につき $M_upright(w) g z$ だけ大きくなります。温度と体積が一定なので、重力の分まで含めた $F$ が最小の状態が平衡です。

  (3) と (4) では、中身が 293 K の水と水蒸気だけの容器を考えます（図1）。底の水面（$z = 0$）での圧力は $2.34 times 10^3$~Pa です。細い管が水を高さ $h = 0.10$~m まで吸い上げ、そこで液面が止まっています。管の中の液面は曲がっていて、液面のすぐ下の水と、すぐ上の水蒸気の圧力の差を支えています。

  #zu([1], fig-tube, [底に水、残りは水蒸気。細い管の中では、高さ $h$ に液面がある（管は太く描いた）。])

  $R = 8.314$~J/(mol·K)、$g = 9.8 space "m/s"^2$、水の $M_upright(w) = 0.018$~kg/mol とし、水の密度は $1.0 times 10^3$~kg/m³ で一定とします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　高さ $z_1$ の薄い層から、高さ $z_2$ の薄い層へ、物質を $dif n$ だけ移します。全体の $F$ はどれだけ変わりますか。平衡のとき、どの高さでも同じ値になる量を答えなさい。下の層のほうが $mu$ は高いのに、物質が上の層へ移っていかないのは、なぜですか。],
    [(2)　$dif P \/ upright(d) z$ を、$M_upright(w)$、$g$ と、その高さでの 1 mol あたりの体積 $v$ で表しなさい。薄い層にはたらく力のつり合いからも、同じ式が出ることを確かめなさい。また、理想気体の $P(z)$ を、$z = 0$ での圧力 $P_0$ を使って求め、空気（$M_upright(w) = 0.029$~kg/mol、288 K）で $R T \/ (M_upright(w) g)$ の値を計算しなさい。],
    [(3)　管の中の液面の、すぐ下の水と、すぐ上の水蒸気の圧力は、底の水面での圧力より、それぞれどれだけ低いですか。圧力が違うのに、水と水蒸気が高さ $h$ でつり合っていることを確かめなさい。],
    [(4)　「高いところほど水蒸気はうすい。だから、管の中の液面では水が蒸発し続け、底の水面で水にもどる。この流れは、いつまでも続く」という考えの、どこが誤りですか。],
  )
]
