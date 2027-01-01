#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.1 は水平な円、5.3 は一様な場と半球。ここは傾いた切り口を s と φ で表して外積から面積を求め、場所で速さの変わる流れの流束が、傾き k によらないことを面積分で示す。

// 図1：管を横から見た図。z 軸を右、x 軸を上にとる。半径 1.1 cm、k = 0.8 で描く
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.1
  let k = 0.8
  line((-3.9, a), (k * a, a), stroke: (paint: c.ink, thickness: 1.4pt))
  line((-3.9, -a), (-k * a, -a), stroke: (paint: c.ink, thickness: 1.4pt))
  line((-3.9, a), (k * a, a), (-k * a, -a), (-3.9, -a), close: true, fill: c.gray-l, stroke: none)
  line((-3.9, a), (k * a, a), stroke: (paint: c.ink, thickness: 1.4pt))
  line((-3.9, -a), (-k * a, -a), stroke: (paint: c.ink, thickness: 1.4pt))
  line((-k * a, -a), (k * a, a), stroke: (paint: c.blue, thickness: 1.8pt))
  // 軸
  line((-4.1, 0), (2.9, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -a - 0.35), (0, a + 0.65), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, a + 0.71), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  content((0.08, -0.05), anchor: "north-west", lab(size: 8pt)[O])
  // 速度の分布
  for q in (-0.8, -0.4, 0, 0.4, 0.8) { arr((-3.0, q * a), (-3.0 + 1.6 * (1 - q * q) + 0.0001, q * a), color: c.orange, w: 1.1pt) }
  content((-2.5, a + 0.1), anchor: "south", lab(fill: c.orange)[流れ $bold(v)$])
  content((k * a + 0.1, a + 0.02), anchor: "west", lab(fill: c.blue)[切り口 $z = k x$])
  line((-3.65, 0.03), (-3.65, a - 0.03), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-3.57, a / 2 + 0.05), anchor: "west", lab(size: 8pt, fill: c.sub)[$a$])
})

#problem([5], level: "kihon", title: [斜めに切った管の口], fuda: "15-5", time: [20分], types: ([説明],))[
  $z$ 軸を中心とする半径 $a$ のまっすぐな管を、平面 $z = k x$（$k > 0$）で斜めに切ります（図1）。切り口の点を、$z$ 軸からの距離 $s$ と、$x$ 軸から測った方位角 $phi$ で、次のように表します（$0 <= s <= a$、$0 <= phi <= 2 pi$）。
  $ bold(r)(s, phi) = (s cos phi, thin s sin phi, thin k s cos phi) $
  管の中の水は、$z$ 軸の向きに、軸の上でいちばん速く、管の壁で止まるように流れています。
  $ bold(v) = v_0 (1 - s^2 / a^2) bold(e)_z $
  切り口のところでも、流れはこの形のままだとします。

  #zu([1], fig-k05, [管を横から見た図。水は右へ流れ、青い線の切り口から出ていく。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(r)_s times bold(r)_phi$ を計算し、切り口の面積を求めなさい。切り口が楕円であることから、答えを確かめなさい（2つの半径が $p$、$q$ の楕円の面積は $pi p q$ です）。],
    [(2)　切り口から1秒間に出る水の体積、つまり $bold(v)$ の流束を、面積分で求めなさい（法線は下流側）。],
    [(3)　$k = sqrt(3)$ のとき、切り口の面積は、まっすぐ切った口の何倍ですか。それなのに、出る水の量が $k$ によらない理由を、面に垂直な速度の成分を使って説明しなさい。],
  )
]
