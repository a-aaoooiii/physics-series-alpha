#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.1・10.1・到達テスト8(1) は、ガウス型の波束1つの運動量表示を計算する。ここは計算をほとんどせず、変換の規則だけで、幅・位相・重ね合わせ・位置のずれが運動量の分布をどう変えるかを5つの絵で見分け、そのあとの動きまで予想する。

// 図1：5つの波動関数の実部（青）と、ウ・エの包絡線（灰色の破線）。σ = 1、k₀σ = 3、x₀ = 3σ。高さは ア の山を1として描いた
#let k10-panel(ox, oy, name, f, env: none) = {
  import cetz.draw: *
  let (sx, sy) = (0.3, 0.62)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 6 * sx, oy), (ox + 6.6 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 6.7 * sx, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((ox, oy - 0.07), (ox, oy + 0.07), stroke: st)
  if env != none { for sg in (1, -1) { curve(x => (ox + x * sx, oy + sg * env(x) * sy), -5.9, 5.9, n: 90, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) } }
  curve(x => (ox + x * sx, oy + f(x) * sy), -5.9, 5.9, n: 220, stroke: 1.2pt + c.blue)
  content((ox - 6 * sx, oy + 0.78), anchor: "west", lab(size: 8.5pt, name))
}
#let fig-k10 = cetz.canvas(length: 1cm, {
  let g(x) = calc.exp(-x * x / 4)
  let r2 = calc.sqrt(2)
  k10-panel(0, 0, [ア], g)
  k10-panel(4.9, 0, [イ], x => g(x / 2) / r2)
  k10-panel(9.8, 0, [オ], x => g(x - 3))
  k10-panel(0, -1.75, [ウ（実部）], x => g(x) * calc.cos(3 * x), env: g)
  k10-panel(4.9, -1.75, [エ], x => r2 * g(x) * calc.cos(3 * x), env: x => r2 * g(x))
})

#problem([10], level: "kihon", title: [波束の絵と、運動量の分布を組にする], fuda: "38-10, 10-6", time: [20分], types: ([作図], [説明]))[
  力のはたらかない空間の、質量 $m$ の粒子の、5つの波動関数をくらべます（図1）。$sigma$、$k_0$、$x_0$ は正の定数で、$k_0 sigma$ は1より十分大きいとします。
  #align(center, grid(columns: 2, column-gutter: 26pt, row-gutter: 10pt, align: left,
    [ア：$psi_"ア" = (2 pi sigma^2)^(-1 \/ 4) ee^(-x^2 \/ (4 sigma^2))$], [イ：アの $sigma$ を $2 sigma$ にかえたもの],
    [ウ：$psi_"ア" ee^(ii k_0 x)$], [エ：$sqrt(2) psi_"ア" cos k_0 x$],
    [オ：アを右へ $x_0$ だけずらしたもの],
  ))

  #zu([1], fig-k10, [5つの波動関数。青が波動関数の実部、灰色の破線がウとエの包絡線（$k_0 sigma = 3$、$x_0 = 3 sigma$ で描いた）。])

  アの運動量表示は $tilde(psi)_"ア" (k) = (8 pi sigma^2)^(1 \/ 4) ee^(-sigma^2 k^2)$ です。$f(x)$ の変換を $tilde(f)(k)$ とすると、$ee^(ii k_0 x) f(x)$ の変換は $tilde(f)(k - k_0)$、$f(x - x_0)$ の変換は $ee^(-ii k x_0) tilde(f)(k)$ です。以上は使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　5つの状態の $abs(tilde(psi)(k))^2$ のグラフを、横軸の目盛りをそろえて描きなさい。山の位置、高さ（アの何倍か）、山の標準偏差を答えなさい。],
    [(2)　5つの状態の運動量の期待値 $chevron.l p chevron.r$ を求めなさい。また、アとエの $chevron.l p^2 chevron.r$ を求めなさい。],
    [(3)　十分に時間がたったあと、5つの状態の $abs(psi)^2$ は、それぞれどうなっていますか。図と言葉で予想しなさい。「$chevron.l p chevron.r = 0$ なら、粒子は動かない」という説明がまちがっていることを、アとエを例にして説明しなさい。],
  )
]
