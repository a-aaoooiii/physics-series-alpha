#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.2 は、向きを決めた2つの双極子について、引き合うか反発するかを答える。ここは2本の針がどちらも自由に回れるとし、エネルギーを2つの角の関数で書いて、いちばん低い並び方と、「トルクは0だが落ち着かない」並び方を見分ける。

// 図1：2本の針の磁気モーメント（赤）と、中心を結ぶ直線（点線）から測った角
#let fig-k11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let D = 3.6
  line((-1.0, 0), (D + 1.4, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for (x, a, nm, tn) in ((0, 38deg, [$bold(m)_1$], [$theta_1$]), (D, 68deg, [$bold(m)_2$], [$theta_2$])) {
    let u = (calc.cos(a), calc.sin(a))
    line((x - 0.62 * u.at(0), -0.62 * u.at(1)), (x, 0), stroke: (paint: c.red, thickness: 2pt))
    arr((x, 0), (x + 0.85 * u.at(0), 0.85 * u.at(1)), color: c.red, w: 2pt, s: 0.7)
    circle((x, 0), radius: 0.07, fill: c.ink, stroke: none)
    content((x + 0.92 * u.at(0), 0.92 * u.at(1)), anchor: "south-west", lab(fill: c.red, nm))
    arc((x, 0), start: 0deg, stop: a, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    content((x + 0.62 * calc.cos(a / 2), 0.62 * calc.sin(a / 2)), anchor: "west", lab(tn))
  }
  line((0, -0.75), (D, -0.75), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.45))
  content((D / 2, -0.7), anchor: "south", lab[$d$])
})

#problem([11], level: "kihon", title: [2つの方位磁針は、どう並ぶと落ち着くか], fuda: "19-10", time: [20分], types: ([作図], [説明]))[
  磁気モーメントの大きさがどちらも $m$ の、同じ方位磁針の針を2本、中心を距離 $d$ だけ離して水平な台の上に置きます。2本の針は、どちらも中心のまわりに、水平な面の中を自由に回れます。$d$ は針の長さより十分大きいので、針は磁気双極子とみなせます。(3) までは、2本の針がつくる磁場だけを考えます。針の磁気モーメント $bold(m)_1$、$bold(m)_2$ の向きを、1本目の中心から2本目の中心へ向かう向きから反時計回りに測った角 $theta_1$、$theta_2$ で表します（図1）。

  #zu([1], fig-k11, [台を上から見た図。赤が針の磁気モーメントで、破線は2本の針の中心を結ぶ直線。])

  磁気モーメント $bold(m)$ の磁気双極子が、そこから距離 $r$、向き $hat(bold(r))$ の点につくる磁場は $bold(B) = (mu_0 \/ (4 pi)) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) \/ r^3$ で、磁場 $bold(B)$ の中の磁気双極子のエネルギーは $U = -bold(m) dot bold(B)$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2本の針の向きで決まるエネルギーが、次の式になることを示しなさい。
      $ U = -U_0 (2 cos theta_1 cos theta_2 - sin theta_1 sin theta_2), quad U_0 = (mu_0 m^2) / (4 pi d^3) $],
    [(2)　2本の針を、次の4通りに並べます。1本目の針が2本目の針の位置につくる磁場の向きを、それぞれ図に描きなさい。また、$U$ を $U_0$ の何倍かで答え、どの並べ方で落ち着くかを説明しなさい。
      - 並べ方 a：$theta_1 = theta_2 = 0$（$arrow.r arrow.r$）
      - 並べ方 b：$theta_1 = 90 degree$、$theta_2 = -90 degree$（$arrow.t arrow.b$）
      - 並べ方 c：$theta_1 = theta_2 = 90 degree$（$arrow.t arrow.t$）
      - 並べ方 d：$theta_1 = 0$、$theta_2 = 180 degree$（$arrow.r arrow.l$）],
    [(3)　並べ方 b では、どちらの針にはたらくトルクも0です。それでも針がこの並び方に落ち着かないことを、2本の針をどちらも直線の側へ同じ角 $epsilon$ だけ倒した、$theta_1 = 90 degree - epsilon$、$theta_2 = -(90 degree - epsilon)$ のエネルギーから説明しなさい。],
    [(4)　$m = 0.20$~A·m²、$mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$ とします。相手の針が、2つの中心を結ぶ直線の向きを向いているとき、相手の針がつくる磁場の大きさが、地磁気の水平成分 $3.0 times 10^(-5)$~T と同じになる距離 $d$ を求めなさい（$0.11^3 = 1.33 times 10^(-3)$）。距離をその2倍にすると、相手の磁場は何倍になりますか。2つの方位磁針を近くで使うときに気をつけることを、1文で書きなさい。],
  )
]
