#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「プリズムと光ファイバー」・確認問題3.3(3)・到達テスト2(2) は、ガラスから空気への全反射で、振幅が 1/e になる深さを計算する。ここは向こう側が水で、電場の2乗の減り方を「ものさし」にして粒の明るさから距離を逆算し、この場が水の中を進む平面波ではありえない理由を、山の速さで説明する。

// 図1：ガラス（下）の側から、臨界角より大きい角で光を当てる。水（上）の中に、光が当たると光る粒がまざっている。
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 4.2
  rect((-W, -1.7), (W, 0), fill: c.gray-l, stroke: none)
  rect((-W, 0), (W, 2.0), fill: c.blue-l, stroke: none)
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  // 光（入射角 69°）
  let th = 69deg
  let L = 3.6
  arr((-L * calc.sin(th), -L * calc.cos(th)), (-0.45 * L * calc.sin(th), -0.45 * L * calc.cos(th)), color: c.blue, w: 1.2pt, s: 0.5)
  line((-0.45 * L * calc.sin(th), -0.45 * L * calc.cos(th)), (0, 0), stroke: (paint: c.blue, thickness: 1.2pt))
  arr((0, 0), (L * calc.sin(th), -L * calc.cos(th)), color: c.blue, w: 1.2pt, s: 0.5)
  line((0, -1.55), (0, 1.9), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 1.82), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  arc((0, 0), start: 270deg - th, stop: 270deg, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.52, -0.72), lab(size: 8pt)[$theta_1$])
  // 粒
  for (x, y) in ((-3.3, 0.14), (-1.7, 0.5), (-2.6, 1.25), (-0.8, 0.13), (0.75, 0.95), (1.5, 0.14), (2.2, 1.55), (2.75, 0.42), (3.5, 1.1), (-3.6, 1.7), (-1.0, 1.6)) {
    circle((x, y), radius: 0.1, fill: white, stroke: (paint: c.green, thickness: 1.0pt))
  }
  content((-W - 0.1, 1.0), anchor: "east", lab(size: 8pt)[水（1.33）])
  content((-W - 0.1, -0.85), anchor: "east", lab(size: 8pt)[ガラス（1.52）])
  content((W + 0.1, 1.1), anchor: "west", lab(size: 8pt, fill: c.green)[光る粒])
  content((W + 0.1, -0.85), anchor: "west", lab(size: 8pt, fill: c.blue)[青い光])
})

#problem([5], level: "kihon", title: [表面のすぐ近くだけを照らす光], fuda: "24-3", time: [20分], types: ([説明],))[
  ガラス（屈折率 1.52）の上に水（屈折率 1.33）があり、水の中には、光が当たると光る小さな粒がまざっています（図1）。ガラスの側から、真空の中の波長 $lambda_0 = 488$~nm の青い光を、境目に当てます。粒の明るさは、その場所の電場の2乗の時間平均に比例し、粒は光の進み方を変えないとします。

  #zu([1], fig-k05, [ガラスの側から、水との境目に斜めに光を当てる。$z$ 軸は境目に垂直で、水の側を正とする。])

  境目にそった向きを $x$、境目から水の側への距離を $z$、$k_0 = 2 pi \/ lambda_0$ とします。臨界角をこえた入射角 $theta_1$ で光を当てると、水の中の電場の振幅は $ee^(-kappa z)$ に比例し
  $ kappa = k_0 sqrt((1.52 sin theta_1)^2 - 1.33^2) $
  です。この場の山は、境目にそって $+x$ の向きに進み、波数の $x$ 成分は $1.52 thin k_0 sin theta_1$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　臨界角 $theta_upright(c)$ について、$sin theta_upright(c)$ を求めなさい。],
    [(2)　$1.52 sin theta_1 = 1.42$ となる角（約 $69 degree$）で当てます。粒の明るさが、境目のすぐ近くの粒の $1 \/ ee$ になる深さを求めなさい（$sqrt(0.2475) approx 0.4975$、$4 pi approx 12.57$ を使ってよい）。],
    [(3)　(2) の光で、ある粒の明るさは、境目のすぐ近くにある同じ粒の $1 \/ 10$ でした。この粒は、境目からどれだけ離れていますか（$ln 10 approx 2.30$ を使ってよい）。],
    [(4)　臨界角より小さい角で当てると、境目の近くの粒だけを見ることはできません。その理由を説明しなさい。また、(2) の場の山が境目にそって進む速さを $c$ で表し、水の中の光の速さと比べて、この場が、水の中をどこかへ進んでいく平面波ではありえないことを説明しなさい。],
  )
]
