#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) log₁₀λ と log₁₀E。光子 3.093 − x、電子 0.089 − x/2、中性子 −1.544 − x/2。点線は λ = 0.30 nm（−0.523）
// (b) 右へ延ばしたところ。破線は E ≪ mc² の式、実線は (pc)² = E² + 2E·mc² の式
#let k02-l10(x) = calc.log(x, base: 10)
#let k02-ph(x) = k02-l10(1240.0) - x
#let k02-pt(mc, x) = k02-l10(1240.0) - (k02-l10(2 * mc) + x) / 2
#let k02-ex(mc, x) = { let e = calc.pow(10.0, x); k02-l10(1240.0) - k02-l10(e * e + 2 * e * mc) / 2 }
#let k02-frame(x0, x1, y0, y1, sx, sy) = {
  import cetz.draw: *
  for k in range(x0, x1 + 1) {
    line(((k - x0) * sx, 0), ((k - x0) * sx, (y1 - y0) * sy), stroke: 0.4pt + c.line)
    content(((k - x0) * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in range(y0, y1 + 1) {
    line((0, (k - y0) * sy), ((x1 - x0) * sx, (k - y0) * sy), stroke: 0.4pt + c.line)
    if calc.rem(k, 2) == 0 or y1 - y0 < 6 { content((-0.1, (k - y0) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$]) }
  }
  content(((x1 - x0) * sx / 2, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$log_10 (E "/" "eV")$])
  content((-0.45, (y1 - y0) * sy + 0.22), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$log_10 (lambda "/" "nm")$])
}
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.72, 0.6)
  let m(x, y) = ((x + 3) * sx, (y + 2) * sy)
  k02-frame(-3, 4, -2, 6, sx, sy)
  // 中性子の線は log λ = −2 で枠の下に出る（x = 0.913）
  line(m(-3, k02-ph(-3)), m(4, k02-ph(4)), stroke: 1.4pt + c.orange)
  line(m(-3, k02-pt(5.1e5, -3)), m(4, k02-pt(5.1e5, 4)), stroke: 1.4pt + c.blue)
  line(m(-3, k02-pt(9.4e8, -3)), m(0.913, -2), stroke: (paint: c.green, thickness: 1.4pt, dash: "dashed"))
  let y0 = k02-l10(0.30)
  line(m(-3, y0), m(4, y0), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dotted"))
  for (x, col) in ((3.616, c.orange), (1.224, c.blue), (-2.042, c.green)) {
    circle(m(x, y0), radius: 0.07, fill: col, stroke: none)
  }
  let wl(p, anc, col, t) = content(p, anchor: anc, box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: col, t)))
  wl(m(-0.9, 4.45), "west", c.orange, [光子])
  wl(m(-1.9, 1.95), "center", c.blue, [電子])
  wl(m(-2.9, -1.5), "west", c.green, [中性子])
  wl(m(1.95, -0.17), "center", c.ink, [0.30 nm])
})
#let fig-k02b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.05, 0.96)
  let m(x, y) = ((x - 4) * sx, (y + 5) * sy)
  k02-frame(4, 8, -5, 0, sx, sy)
  line(m(4, k02-ph(4)), m(8, k02-ph(8)), stroke: 1.4pt + c.orange)
  line(m(4, k02-pt(5.1e5, 4)), m(8, k02-pt(5.1e5, 8)), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  line(..range(0, 61).map(i => { let x = 4 + 4 * i / 60; m(x, k02-ex(5.1e5, x)) }), stroke: 1.4pt + c.blue)
  circle(m(6.0086, k02-ph(6.0086)), radius: 0.08, fill: white, stroke: 0.9pt + c.ink)
  let wl(p, anc, col, t) = content(p, anchor: anc, box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: col, t)))
  wl(m(4.75, -0.9), "west", c.orange, [光子])
  wl(m(4.08, -3.5), "west", c.blue, [電子（正しい式）])
  line(m(5.0, -3.3), m(5.35, -2.73), stroke: 0.4pt + c.blue)
  wl(m(6.2, -2.0), "west", c.blue, [電子（(1) の式）])
  line(m(7.0, -2.22), m(7.0, -3.35), stroke: 0.4pt + c.blue)
  wl(m(5.95, -2.45), "south-west", c.ink, [1.0 MeV])
  line(m(6.1, -2.5), m(6.03, -2.8), stroke: 0.4pt + c.ink)
})
#let fig-k02 = grid(columns: (auto, auto), column-gutter: 14pt, row-gutter: 6pt, align: center + bottom,
  fig-k02a, fig-k02b,
  lab(size: 8pt)[(a) $E << m c^2$ の範囲], lab(size: 8pt)[(b) 高いエネルギーまで延ばしたとき],
)

#solution([2], level: "kihon", title: [同じエネルギーなら、どちらの波が短いか], aim: [光子と粒子で、エネルギーと波長の関係がちがうことを両対数グラフで見て、式の使える範囲の外で出た結果を見ぬくこと。], fuda: "38-1, 38-3, 30-3", back: [第1節のド・ブロイ波長と光子、第3節の $p = ℏ k$、第30巻第3節のエネルギーと運動量の関係])[
  #plan[波長は、光子でも粒子でも $lambda = h \/ p$ です。ちがうのは、エネルギーと運動量の関係だけです。光子は $E = p c$、遅い粒子は $E = p^2 \/ (2 m)$ で、どちらも $p c$ を求めてから $lambda = h c \/ (p c)$ とすると、eV と nm だけで計算できます。べきの形なので、両対数グラフでは直線になります。]
  #solve[
    #strong[(1)]　光子は $p c = E$ なので、$lambda = h c \/ E$ です。粒子は、$E << m c^2$ なら $p = sqrt(2 m E)$ です。両辺に $c$ をかけると $p c = sqrt(2 m c^2 E)$ なので
    $ lambda_"粒子" = (h c) / sqrt(2 m c^2 E) $
    です。比は、$h c$ が約分されて
    $ lambda_"粒子" / lambda_"光子" = E / sqrt(2 m c^2 E) = sqrt(E / (2 m c^2)) $
    となります。$E << m c^2$ では1よりずっと小さく、粒子の波のほうが短いのです。

    $E = 100$~eV の光子では $1240 \/ 100 = 12.4$~nm です。電子では $2 m c^2 = 1.02 times 10^6$~eV なので、$p c = sqrt(1.02 times 10^8) approx 1.01 times 10^4$~eV で、波長は $1240 \/ (1.01 times 10^4) approx 0.12$~nm です。光子のおよそ100分の1です。
    #kotae[光子は $h c \/ E$、粒子は $h c \/ sqrt(2 m c^2 E)$。比は $sqrt(E \/ (2 m c^2))$。\ 100 eV では、光子 12.4 nm、電子 0.12 nm。]

    #strong[(2)]　(1) の式の対数をとると、光子は $log_10 lambda = log_10 (h c) - log_10 E$ で、傾き $-1$ の直線です。粒子は $E$ の $-1 \/ 2$ 乗なので、傾き $-1 \/ 2$ の直線です。

    直線は、1点と傾きがあれば描けます。$E = 1$~eV での波長は、光子が 1240 nm、電子が $1240 \/ (1.01 times 10^3) approx 1.2$~nm、中性子が $1240 \/ (4.34 times 10^4) approx 0.029$~nm です（中性子では $2 m c^2 = 18.8 times 10^8$~eV）。対数は、$1240 approx 3 times 2^2 times 10^2$、$1.2 = 3 times 2^2 \/ 10$、$0.029 approx 3 \/ 10^2$ と見て、$log_10 2 approx 0.30$ と $log_10 3 approx 0.48$ から出します。
    $ 0.48 + 0.60 + 2 approx 3.1, quad 0.48 + 0.60 - 1 approx 0.1, quad 0.48 - 2 approx -1.5 $

    #zu([1], fig-k02, [(a) 3つの波長の両対数グラフ。点線は 0.30 nm。(b) 光子と電子の線を右へ延ばしたもの。(1) の式の破線は 1.0 MeV で光子の線と交わるが、正しい式の実線は、交わらずに下から近づく。])

    電子と中性子の線は平行です。同じ $E$ での波長の比は、質量の比の平方根で決まり、$4.34 times 10^4 \/ (1.01 times 10^3) approx 43$ 倍です。中性子の線は、電子の線より $log_10 43 approx 1.6$ だけ下にあります（$43 approx 2^2 times 10$ なので、$0.60 + 1$ です）。

    0.30 nm は、縦軸では $log_10 0.30 approx 0.48 - 1 = -0.52$ です。図1 (a) の点線と3本の線の交点を読むと、横軸の値は、光子が 3.6、電子が 1.2、中性子が $-2.0$ くらいです。計算では、このとき $p c = 1240 \/ 0.30 approx 4.13 times 10^3$~eV です。光子なら、これがそのままエネルギーです。粒子では $E = (p c)^2 \/ (2 m c^2)$ なので、電子と中性子では、それぞれ次のようになります。
    $ (1.71 times 10^7) / (1.02 times 10^6) "eV" approx 17 "eV", quad (1.71 times 10^7) / (1.88 times 10^9) "eV" approx 9.1 times 10^(-3) "eV" $
    #kotae[傾きは、光子が $-1$、電子と中性子が $-1 \/ 2$。中性子の線は電子の線と平行で、波長が 43 分の1（図1 (a)）。\ 0.30 nm になるのは、光子 4.1 keV、電子 17 eV、中性子 9.1 meV。]

    #strong[(3)]　(1) の比 $sqrt(E \/ (2 m c^2))$ が1になるのは
    $ E = 2 m c^2 = 1.02 times 10^6 "eV" approx 1.0 "MeV" $
    のときです。けれども、このエネルギーは $E << m c^2$ を満たさず、(1) の粒子の式は使えません。そこで、いつでも成り立つ関係を展開して、両辺から $(m c^2)^2$ を引くと
    $ (p c)^2 = E^2 + 2 E m c^2 $
    です。質量のある粒子では、右辺の第2項がいつも正なので、$p c > E$ です。光子は $p c = E$ なので、同じ $E$ では、粒子の運動量のほうがいつも大きく、波長はいつも短くなります。
    #kotae[延ばした直線は $E = 2 m c^2 approx 1.0$~MeV で交わるが、本当には等しくならない。\ $(p c)^2 = E^2 + 2 E m c^2 > E^2$ なので、粒子の波長のほうがいつも短い。]
  ]
  #verify(
    limit: [正しい式の比は $E \/ (p c) = 1 \/ sqrt(1 + 2 m c^2 \/ E)$ です。$E << m c^2$ では $sqrt(E \/ (2 m c^2))$ となって (1) に戻ります。$E >> m c^2$ では1に近づきます。],
    number: [$E = 2 m c^2$ を正しい式に入れると、$(p c)^2 = 2 E^2$ です。電子の波長は光子の $1 \/ sqrt(2) approx 0.71$ 倍で、交わって見えた点でも、はっきり短いままです。],
  )
  #pitfall[
    #slip([電子の波長にも $h c \/ E$ を使い、100 eV で 12.4 nm とする], [$E = p c$ は、質量0の光子の関係です。遅い粒子では $E = p^2 \/ (2 m)$ です。], [波長が 10 nm もあったら、間隔 0.2 nm ほどの原子の並びでは、$d sin phi = lambda$ を満たす角がありません。けれども、54 eV の電子が結晶で回折することは、実験で確かめられています。])
    #slip([$lambda$ が $E^(-1 \/ 2)$ に比例するのを、傾き $-2$ の直線とする], [傾きは指数そのものです。$E$ が100倍（横に2目盛り）で、$lambda$ は10分の1（下に1目盛り）です。], [電子は 1 eV で 1.2 nm、100 eV で 0.12 nm です。この2点を結ぶと、傾きは $-1 \/ 2$ になります。])
  ]
  #further[物の細かいところを波で見分けるには、それと同じくらいか、もっと短い波長が要ります。0.10 nm の波長になるのは、光子では 12 keV ですが、電子では 150 eV、中性子では 0.08 eV ほどです。]
]
