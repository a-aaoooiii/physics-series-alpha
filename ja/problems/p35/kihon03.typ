#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節の単振動・確認問題2.3・到達テスト2(2) は、直線の上の運動で p = mẋ なので、速度で数えても運動量で数えても同じ答えになる。ここは曲がった道で ẋ の前の係数が場所によって変わり、速度で数えると誤り、運動量で数えると座標の選び方によらないことを対決させる。

// 図1：水平な面の上に固定した針金を真上から見た図。x の幅はどちらも ℓ（2.2 cm）
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 2.2
  let x0 = 0.5
  let y0 = 0.7
  let h = l * calc.sqrt(3)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (6.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 4.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // x の幅を示す点線
  for xx in (x0, x0 + l, x0 + 2 * l) {
    line((xx, 0), (xx, if xx > x0 + l + 0.1 { y0 + h } else { y0 }), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  content((x0 + l / 2, -0.1), anchor: "north", lab(size: 8.5pt)[幅 $ell$])
  content((x0 + 1.5 * l, -0.1), anchor: "north", lab(size: 8.5pt)[幅 $ell$])
  // 60° の印（つなぎ目から水平に延ばした線）
  line((x0 + l, y0), (x0 + l + 1.1, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arc((x0 + l + 0.6, y0), start: 0deg, stop: 60deg, radius: 0.6, stroke: 0.6pt + c.sub)
  content((x0 + l + 0.68, y0 + 0.36), anchor: "west", lab(size: 8.5pt)[$60 degree$])
  // 針金（つなぎ目は短く丸める）
  let r = 0.18
  let a = (x0 + l - r, y0)
  let b = (x0 + l + r / 2, y0 + r * calc.sqrt(3) / 2)
  line((x0, y0), a, stroke: 2pt + c.blue)
  bezier(a, b, (x0 + l, y0), stroke: 2pt + c.blue)
  line(b, (x0 + 2 * l, y0 + h), stroke: 2pt + c.blue)
  // 両端の止め
  line((x0, y0 - 0.18), (x0, y0 + 0.18), stroke: 2pt + c.ink)
  let e = (x0 + 2 * l, y0 + h)
  line((e.at(0) - 0.156, e.at(1) + 0.09), (e.at(0) + 0.156, e.at(1) - 0.09), stroke: 2pt + c.ink)
  // ビーズ
  circle((x0 + 0.95, y0), radius: 0.14, fill: c.orange, stroke: none)
  content((x0 + 0.95, y0 + 0.2), anchor: "south", lab(size: 8.5pt, fill: c.orange)[ビーズ])
  content((x0 + 0.35, y0 + 0.75), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[部分ア])
  content((x0 + 1.55 * l - 0.1, y0 + 0.62 * h), anchor: "east", lab(size: 8.5pt, fill: c.blue)[部分イ])
})

#problem([3], level: "kihon", title: [曲がった針金：速度で数えると、まちがえる], fuda: "35-2, 35-3, 14-2", time: [20分], types: ([説明],))[
  水平な面の上に、なめらかな（摩擦のない）針金が固定されていて、質量 $m$ のビーズが通してあります（図1は真上から見たところです）。針金は、$x$ 軸に平行な部分アと、$x$ 軸と $60 degree$ をなすまっすぐな部分イからなり、$x$ の幅はどちらも $ell$ です。つなぎ目は短く丸めてあり、その長さは無視します。ビーズは両端で弾性的にはね返ります。

  #zu([1], fig-k03, [水平な面の上に固定した針金を、真上から見た図。])

  針金の形を $y(x)$ とすると、ビーズの運動エネルギーは $m (1 + y'^2) dot(x)^2 \/ 2$ です（$y' = upright(d) y \/ upright(d) x$、$dot(x) = upright(d) x \/ upright(d) t$）。ポテンシャルエネルギーは一定なので、これをそのままエネルギー $E$ とします。ラグランジアン $L$ も同じ式なので、座標 $x$ に対応する運動量は、次のようになります。
  $ p_x = (partial L) / (partial dot(x)) = m (1 + y'^2) dot(x) $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ビーズが動く速さは、どこでも同じです。でたらめな時刻に見たとき、ビーズが部分アにいる確率と、部分イにいる確率を求めなさい。],
    [(2)　かりに、「横軸 $x$、縦軸 $dot(x)$ の平面で、エネルギーが $E$ から $E + delta E$ のあいだの同じ面積には、同じ確率」と考えてみます。$delta E$ は小さいとして、部分アと部分イにいる確率を求め、(1) とくらべなさい。],
    [(3)　(2) の縦軸を $p_x$ に替えて、同じように確率を求めなさい。],
    [(4)　部分アの端から針金に沿って測った道のりを $s$ とすると、座標 $s$ に対応する運動量は $p_s = m dot(s)$ です。微小な面積について $dif x dif p_x = upright(d) s dif p_s$ が、部分アでも部分イでも成り立つことを示しなさい。微視状態を「座標と速度」ではなく「座標と運動量」で数える理由を、この結果から説明しなさい。],
  )
]
