#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節 ステップ2〜4・確認問題4.2 は、重力が一定の平らな場所の最速降下線を、答えの曲線を与えて確かめる。第6巻 第1節 確認問題1.4 は、まっすぐなトンネル。ここは、重力が場所で変わる球の中で、いちばん早い道を極座標で最初から解き、曲線の名前を知らないまま、深さと時間を出す。

// 図1：地球の断面とトンネル。トンネルは、半径 a = (R − b)/2 の円が地表の内側を転がるときの曲線（A から B まで 110°）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.15
  let half = 55
  let span = 2 * half * calc.pi / 180
  let a = R * span / (2 * calc.pi)
  let ph(u) = {
    let X = (R - a) * calc.cos(u) + a * calc.cos((R - a) / a * u)
    let Y = (R - a) * calc.sin(u) - a * calc.sin((R - a) / a * u)
    let t0 = (90 + half) * calc.pi / 180
    (calc.cos(t0) * X + calc.sin(t0) * Y, calc.sin(t0) * X - calc.cos(t0) * Y)
  }
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.sub.darken(30%), thickness: 0.9pt))
  curve(ph, 0, span, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  let A = ph(0)
  let B = ph(span)
  let P = ph(0.74 * span)
  let b = R - 2 * a
  let thin = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (0, b), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), P, stroke: (paint: c.orange, thickness: 0.8pt))
  line((0, 0), (-R * 0.94, -R * 0.342), stroke: thin)
  let ang = calc.atan2(P.at(0), P.at(1))
  arc((0, 0), start: 90deg, stop: ang, radius: 0.42, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((0.17, 0.6), anchor: "center", lab(size: 8pt, fill: c.orange)[$phi$])
  content((P.at(0) * 0.62 + 0.1, P.at(1) * 0.62 - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$r$])
  content((-0.08, b * 0.5), anchor: "east", lab(size: 8pt, fill: c.sub)[$b$])
  content((-R * 0.5, -R * 0.182 - 0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$R$])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.05, -0.08), anchor: "north-west", lab(size: 8.5pt)[O])
  for (q, nm, an) in ((A, [A], "south-east"), (B, [B], "south-west")) {
    circle(q, radius: 0.075, fill: c.ink, stroke: 0.6pt + white)
    content((q.at(0) * 1.03, q.at(1) * 1.03), anchor: an, lab(size: 8.5pt, nm))
  }
  circle(P, radius: 0.085, fill: c.orange, stroke: 0.6pt + white)
  // 地表に沿った距離 D
  arc((0, 0), start: 90deg + 52deg, stop: 90deg - 52deg, radius: R + 0.22, anchor: "origin", stroke: thin, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0, R + 0.3), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$D$])
  content((0, 1.22), anchor: "center", lab(size: 8pt, fill: c.blue)[トンネル])
})

#problem([1], level: "hatten", title: [地球の中を通る、いちばん早いトンネル], fuda: "12-2, 12-4, 6-1", time: [85分], types: ([長い計算], [見積もり]))[
  地球を、中身が一様な、半径 $R$ の球とみなします。地表の2点 A と B を、なめらかで細いトンネルで結び、A の入り口で物体を静かにはなします。物体は重力だけで進み、B の出口に着きます。地球の自転と、空気の抵抗は無視します。

  一様な球の中では、物体にはたらく重力は中心 O を向き、その大きさは O からの距離に比例します。地表での重力の加速度の大きさを $g$ とします。

  トンネルは、A、B、O を通る平面の中に掘ります。その形を、O からの距離 $r$ と、O から見た角 $phi$ の関数 $r(phi)$ で表します。$phi$ は、いちばん深いところの向きから測ります。いちばん深いところの $r$ の値を $b$（$0 < b < R$）、A から B まで地表に沿って測った距離を $D$（$D < pi R$）とします（図1）。

  #zu([1], fig1, [地球の断面とトンネル（青）。橙の点は、トンネルの中の物体。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　A から B までにかかる時間を、$r(phi)$ の汎関数として書きなさい。また、この時間を停留させる形では、$(dif r \/ upright(d) phi)^2$ が、$r$、$R$、$b$ のどんな式になりますか。],
    [(2)　(1) の形のトンネルを、A から B まで通り抜けるのにかかる時間を、$b$、$R$、$g$ で表しなさい。],
    [(3)　(1) の形のトンネルについて、いちばん深いところの深さ $R - b$ と、かかる時間を、$D$、$R$、$g$ で表しなさい。次の積分は使ってかまいません。
      $ integral_b^R sqrt((R^2 - r^2) / (r^2 - b^2)) thin (dif r) / r = pi / 2 (R / b - 1) $
      さらに、$D = 400$~km、$R = 6.4 times 10^6$~m、$g = 9.8 space "m/s"^2$ のとき、深さと時間を、同じ2点を結ぶまっすぐなトンネルと比べ、早く着く理由を説明しなさい。まっすぐなトンネルでは、かかる時間は $D$ によらず $pi sqrt(R \/ g) approx 2.54 times 10^3$~s です（$sqrt(25.4) approx 5.04$）。],
  )
]
