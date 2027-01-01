#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S で同時、4.0 m 離れた2つのできごとの、S′ での差 (Δx′, cΔt′) = 4γ(1, −β)。双曲線 Δx′² − (cΔt′)² = 16 の右の枝
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.5
  xy-axes(x0: 0, x1: 8, y0: -6, y1: 6, sx: s, sy: s, xt: (), yt: (-4, 4), xl: [$Delta x'$（m）], yl: [$c Delta t'$（m）])
  for k in (2, 6) {
    line((k * s, -0.06), (k * s, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 0), (6.6 * s, 6.6 * s), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (6.6 * s, -6.6 * s), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((5.6 * s - 0.1, 6.2 * s), anchor: "south-east", lab(size: 8pt, fill: c.orange)[光で結べる差])
  curve(u => (4 * calc.cosh(u) * s, 4 * calc.sinh(u) * s), -1.13, 1.13, n: 80, stroke: (paint: c.blue, thickness: 1.5pt))
  let pt(b, body, an, dx, dy) = {
    let g = 1 / calc.sqrt(1 - b * b)
    let p = (4 * g * s, -4 * g * b * s)
    circle(p, radius: 0.07, fill: c.blue, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8pt, fill: c.blue, body))
  }
  pt(0, [$beta = 0$ で $(4.0, 0)$], "south-west", 0.12, 0.1)
  pt(0.6, [$beta = 0.60$ で $(5.0, -3.0)$], "west", 0.14, 0.05)
  pt(-0.6, [$beta = -0.60$ で $(5.0, 3.0)$], "west", 0.14, -0.05)
  pt(0.8, [$beta = 0.80$ で $(6.7, -5.3)$], "west", 0.2, 0.03)
  pt(-0.8, [$beta = -0.80$ で $(6.7, 5.3)$], "west", 0.2, -0.03)
})

#solution([4], level: "kihon", title: [同時に光った2つのランプ], aim: [同じ2つのできごとを、不変間隔とローレンツ変換の2つの道具で調べて一致させ、「できごとの距離」と「棒の長さ」を区別すること。], fuda: "29-3, 29-6", back: [第3節のローレンツ変換、第6節の不変間隔])[
  #plan[2つのできごとは S で同時なので、不変間隔は $4.0^2$ だけで決まります。S′ で測った 5.0 m と合わせると、時刻の差が出ます。同じことをローレンツ変換でも計算し、$beta$ の符号まで決めます。(4) では、棒の長さを測るときに、どの2つのできごとを選ぶかを考えます。]
  #solve[
    #strong[(1)]　S では $Delta t = 0$、$Delta x = 4.0$~m なので、$Delta s^2 = 16 space "m"^2$ です。S′ でも同じ値なので
    $ -(c Delta t')^2 + (5.0 "m")^2 = 16 space "m"^2 $
    です。移項すると $(c Delta t')^2 = 25 - 16 = 9.0 space "m"^2$ となり、$c abs(Delta t') = 3.0$~m です。
    #kotae[$c abs(Delta t') = 3.0$~m（光が 3.0 m 進む時間、$1.0 times 10^(-8)$~s だけ違う）。]

    #strong[(2)]　$Delta t = 0$ なので、$Delta x' = gamma Delta x$ です。したがって $gamma = 5.0 \/ 4.0 = 5 \/ 4$ で
    $ beta^2 = 1 - 1 / gamma^2 = 1 - 16 / 25 = 9 / 25, quad beta = plus.minus 0.60 $
    です。距離だけでは、S′ がどちら向きに動くかは決まりません。時刻の差は
    $ c Delta t' = -gamma beta Delta x = minus.plus 5 / 4 times 0.60 times 4.0 "m" = minus.plus 3.0 "m" $
    で、大きさは (1) と一致します。$Delta t'$ は、前のランプの時刻から後ろのランプの時刻を引いたものです。$beta = +0.60$ では負なので前のランプが先に光り、$beta = -0.60$ では後ろのランプが先に光ります。どちらの場合も、S′ が進む側のランプが先です。
    #kotae[$gamma = 5 \/ 4$、$beta = plus.minus 0.60$。$beta = +0.60$ なら前のランプが、$beta = -0.60$ なら後ろのランプが、$(3.0 "m") \/ c$ だけ先に光る。]

    #strong[(3)]　$Delta x' = gamma times 4.0$~m、$c Delta t' = -beta Delta x'$ から計算します。$beta = plus.minus 0.80$ では $gamma = 5 \/ 3$ なので、$Delta x' = 20 \/ 3 approx 6.7$~m、$c Delta t' = minus.plus 16 \/ 3 approx minus.plus 5.3$~m です。

    どの $beta$ でも $Delta s^2$ は同じ $16 space "m"^2$ なので、点はいつも
    $ Delta x'^2 - (c Delta t')^2 = 16 space "m"^2 $
    を満たします。これは双曲線で、図1の青い曲線です。$beta$ が $plus.minus 1$ に近づくと、点は橙の破線（$45 degree$ の線）にそって、いくらでも遠くへ動きます。

    #zu([1], fig-k04, [S で同時に光った2つのできごとの差を、いろいろな慣性系で測ったもの。点は双曲線（青）の上を動く。いちばん左の点が、2つのできごとが同時になる S。])

    双曲線の式を $Delta x'^2 = 16 space "m"^2 + (c Delta t')^2$ と書き直すと、$Delta x'$ がいちばん小さいのは $Delta t' = 0$ のときです。つまり、2つのできごとが同時になる慣性系で測った距離が、いちばん短くなります。
    #kotae[順に $(4.0, 0)$、$(5.0, minus.plus 3.0)$、$(6.7, minus.plus 5.3)$（単位は m。複号は $beta$ の符号と同じ順）。双曲線の上を動く。いちばん短いのは、同時になる系（S）で、4.0 m。]

    #strong[(4)]　棒の長さは、両端の位置を#strong[同じ時刻に]読みとって測ります。S′ では、2つのランプは同時には光りません。だから、5.0 m は「違う時刻に光った2つのできごとの距離」で、棒の長さではありません。S′ で棒の両端を同時に読みとれば、棒は速さ $0.60 c$ で動いているので、長さの縮みから
    $ (4.0 "m") / gamma = 4.0 "m" times 4 / 5 = 3.2 "m" $
    です。棒は、たしかに縮んでいます。5.0 m と 3.2 m は、選んだできごとの組が違うので、食い違いではありません。
    #kotae[S′ の棒の長さは 3.2 m で、縮んでいる。5.0 m は、同時でない2つのできごとの距離なので、棒の長さではない。]
  ]
  #verify(
    limit: [$beta -> 0$ とすると $gamma -> 1$ で、距離は 4.0 m、時刻の差は0に戻ります。],
    number: [(4) の 3.2 m から、(2) の 5.0 m を作れます。$beta = +0.60$ の S′ では、棒は後ろ向きに $0.60 c$ で動きます。前のランプが光ってから後ろのランプが光るまでの $(3.0 "m") \/ c$ のあいだに、後ろの端は $0.60 times 3.0 = 1.8$~m だけ後ろへ下がります。だから、2つのできごとの距離は $3.2 + 1.8 = 5.0$~m です。],
  )
  #pitfall[
    #slip([長さの縮みを使って、$Delta x' = (4.0 "m") \/ gamma$ とする], [長さの縮みの式が使えるのは、S′ で同時に読みとった両端の差です。ここの2つのできごとが同時なのは、S′ ではなく S です。], [この式からは 4.0 m より短い値しか出ません。測った 5.0 m に合わせようとすると $gamma = 0.80$ となり、$gamma >= 1$ に反します。])
    #slip([(1) で $Delta s^2 = (c Delta t)^2 + Delta x^2$ と、符号を両方とも正にする], [時間の部分にだけマイナスがつくのが、不変間隔です。], [$(c Delta t')^2 = 16 - 25 = -9.0 space "m"^2$ と、2乗が負になってしまいます。])
  ]
  #further[時間的な間隔では、役割が入れかわります。同じ場所で起きた2つのできごとの時間の差は、その場所が止まって見える系でいちばん短く、ほかの系では $gamma$ 倍に延びます。時間の遅れと、ここで見た「同時の距離がいちばん短い」は、同じ形の双曲線の、上の枝と右の枝です。]
]
