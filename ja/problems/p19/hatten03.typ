#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の例題と確認問題4.3(3) は、平行な2本の導線にはたらく力の大きさだけ。確認問題9.1 は、直線電流のベクトルポテンシャルを書くだけ。ここは、力のつり合いの安定性を1本・2本で調べ、導線をどう並べても安定には浮かないことを一般に示す（第18巻 第6節は点電荷と静電場の場合）。

#let odot(p, r: 0.13, col: c.orange) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 1pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.13, col: c.blue) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 1pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 1pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 1pt))
}
// 図1：導線に垂直な断面。左 (1) 固定した導線が1本、右 (2) 2本
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let axes(ox) = {
    line((ox - 1.75, 0), (ox + 1.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.35), (ox, 2.05), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.81, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 2.11), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  }
  let height(ox, h) = {
    line((ox - 0.38, 0.03), (ox - 0.38, h), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    line((ox - 0.46, h), (ox - 0.16, h), stroke: st)
    content((ox - 0.46, h / 2), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$h$])
  }
  // (1)
  axes(0)
  odot((0, 0))
  otimes((0, 1.3))
  content((0.2, -0.16), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$I_1$（固定）])
  content((0.2, 1.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$I_2$])
  height(0, 1.3)
  content((0, -0.95), lab(size: 8.5pt)[(1) 固定した導線が1本])
  // (2)
  let ox = 5.4
  axes(ox)
  odot((ox - 0.95, 0))
  odot((ox + 0.95, 0))
  otimes((ox, 1.3))
  content((ox - 0.95, -0.18), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$-a$])
  content((ox + 0.95, -0.18), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$a$])
  content((ox + 0.95, 0.18), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$I_1$])
  content((ox - 0.95, 0.18), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$I_1$])
  content((ox + 0.2, 1.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$I_2$])
  height(ox, 1.3)
  content((ox, -0.95), lab(size: 8.5pt)[(2) 固定した導線が2本])
})

#problem([3], level: "hatten", title: [導線を磁場で浮かせられるか], fuda: "19-3, 19-4, 19-9, 18-6", time: [60分], types: ([説明],))[
  水平にまっすぐ張って固定した長い導線の上に、それと平行な長い導線を、磁場からの力だけで支えて浮かせたいと考えます。導線にそって $z$ 軸をとり、$x$ 軸を水平に、$y$ 軸を鉛直上向きにとります。浮かせる導線は、いつも $z$ 軸に平行なまま動きます。どの導線の電流も一定に保ち、導線の太さと空気の抵抗は無視します。浮かせる導線にはたらく重力は、長さ 1 m あたり $w$ とします。重力加速度の大きさ $g$ は $9.8 space "m/s"^2$、$mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$ とします。$sqrt(10.4) = 3.22$ を使ってかまいません。

  つり合いの位置から導線を少しずらしたとき、もとへ戻す向きの力がはたらくなら「その向きに安定」、さらに遠ざける向きの力がはたらくなら「その向きに不安定」と言うことにします。

  #zu([1], fig1, [導線に垂直な断面。$dot.o$ は $+z$ の向き（紙面の裏から表）、$times.o$ は $-z$ の向きの電流。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　固定した導線は $z$ 軸の上の1本で、$+z$ の向きの電流 $I_1$ を流します。その真上の導線には、逆向きの電流 $I_2$ を流します（図1の左）。つり合いの高さ $h$ を求め、上下の向きと左右の向きのそれぞれについて、安定かどうかを調べなさい。また、上下に少しずらして静かに放したときの振動の周期を、$h$ と $g$ で表しなさい。$I_1 = I_2 = 50$~A、浮かせる導線の質量が 1 m あたり 5.0 g のとき、$h$ と周期はいくらですか。],
    [(2)　固定した導線を $(a, 0)$ と $(-a, 0)$ の2本にし、どちらにも $+z$ の向きの電流 $I_1$ を流します。浮かせる導線は $x = 0$、$y = h$（$h > 0$）に置き、逆向きの電流 $I_2$ を流します（図1の右）。つり合いが上下に安定になる高さの範囲と、左右に安定になる高さの範囲を求めなさい。支えられる重さ $w$ には上限があります。それを求めなさい。さらに、$a = 1.0$~cm、$I_1 = I_2 = 50$~A、$w = 4.0 times 10^(-2)$~N/m のとき、つり合いの高さをすべて求め、それぞれの安定性を答えなさい。],
    [(3)　固定した平行な導線の本数、位置、電流の大きさと向きを自由に選べるとします。どう選んでも、上下、左右、斜めのどの向きにも安定になるように、磁場からの力で浮かせることはできません。このことを示しなさい。],
  )
]
