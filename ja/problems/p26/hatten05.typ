#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「一様に帯電した円輪」は原点を中心とする輪1つ（軸の上の値を2項展開）、確認問題10.3 は ±b の同じ電荷。ここは輪が原点からずれているので、軸の上の値がそのまま母関数の形になる。2つの輪で消える項を選び、間隔を決める設計の問題。

// 図1：共通の軸をもつ2つの輪
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.35
  let h = 1.25
  let e = 0.24
  let st = (paint: c.sub, thickness: 0.5pt)
  // z 軸
  line((0, -1.95), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.31), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  for (z, col, t) in ((h, c.red, [電荷 $Q$]), (-h, c.blue, [電荷 $-Q$])) {
    circle((0, z), radius: (a, e), stroke: (paint: col, thickness: 1.6pt))
    content((a + 0.2, z), anchor: "west", lab(size: 8.5pt, fill: col, t))
  }
  // 半径と高さ
  line((0.03, h + 0.46), (a, h + 0.46), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.28))
  line((a, h + 0.05), (a, h + 0.55), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.5 * a, h + 0.5), anchor: "south", lab(size: 8pt)[$a$])
  circle((0, h), radius: 0.04, fill: c.ink, stroke: none)
  circle((0, -h), radius: 0.04, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((0.12, -0.02), anchor: "north-west", lab(size: 8pt)[原点])
  for (z0, z1) in ((0.06, h), (-0.06, -h)) {
    line((-0.55, z0), (-0.55, z1), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.28))
    content((-0.63, z1 / 2), anchor: "east", lab(size: 8pt)[$h$])
  }
  line((-0.7, 0), (0, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([5], level: "hatten", title: [2つの帯電した輪で、一様な電場を作る], fuda: "26-7, 26-8, 26-10, 17-8", time: [60分], types: ([見積もり],))[
  半径 $a$ の細い輪を2つ用意し、$z$ 軸を共通の軸として、$z = h$ と $z = -h$ に平行に置きます（図1）。上の輪には電荷 $Q$ を、下の輪には電荷 $-Q$ を、輪の上に一様に固定します（$Q > 0$）。ほかに電荷はありません。間隔をうまく選んで、原点のまわりに、できるだけ一様な電場を作ります。点の位置は、原点からの距離 $r$ と、$z$ 軸からの角 $theta$ で表します。

  #zu([1], fig1, [$z$ 軸を共通の軸とする、2つの帯電した輪。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　原点の近くの静電ポテンシャル $phi(r, theta)$ を、ルジャンドル多項式を使った級数で求めなさい。その級数が使える $r$ の範囲も答えなさい。],
    [(2)　電場は、原点から離れるにつれて、原点での値からずれていきます。原点の近くで、そのずれが $r$ のできるだけ高いべきに比例するようにするには、$h$ を $a$ の何倍にすればよいですか。また、そのときの原点の電場の向きを答え、大きさが $Q \/ (4 pi epsilon_0 a^2)$ の何倍かを求めなさい（$sqrt(1.5) approx 1.22$、$sqrt(0.60) approx 0.775$）。],
    [(3)　求めた間隔のとき、$z$ 軸の上で、電場の大きさと原点での値との差が 1% 以内になる範囲を見積もりなさい。$h = a$ とした場合の範囲とも比べなさい。次の式と値を使ってよいとします。
      $ P_5 (x) = (63 x^5 - 70 x^3 + 15 x) / 8, quad 270^(1 \/ 4) approx 4.05, quad sqrt(2.5) approx 1.58, quad sqrt(0.75) approx 0.866 $],
  )
]
