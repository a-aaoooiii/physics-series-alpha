#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節 ステップ6 は、条件を満たす c が2つあることと 1.51・0.66 の値を、理由なしに述べる。確認問題4.3 は、1つの膜の面積を計算して円筒と比べる。ここは、その値がどこから来るかを導き、2つの膜の面積の大小を微分だけで決め、膜が切れる前と後を面積と力で説明する。

// 図1：a/r₀ = 0.55 のときの、くびれの太い膜（u = 0.6836、青）と細い膜（u = 1.9247、橙の破線）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let a = 0.55
  let sx = 1.75 * 1.6
  let Y(u, X) = { let cc = a / u; cc * calc.cosh(X / cc) }
  line((-a * sx - 0.9, 0), (a * sx + 1.15, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((a * sx + 1.2, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for sg in (-1, 1) {
    curve(X => (X * sx, sg * Y(0.6836, X) * s), -a, a, n: 60, stroke: (paint: c.blue, thickness: 1.3pt))
    curve(X => (X * sx, sg * Y(1.9247, X) * s), -a, a, n: 80, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
    circle((sg * a * sx, 0), radius: (0.2, s), stroke: (paint: c.sub.darken(30%), thickness: 1.4pt))
    line((sg * a * sx, -0.06), (sg * a * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  line((a * sx + 0.45, 0), (a * sx + 0.45, s), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((a * sx + 0.55, s * 0.55), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$r_0$])
  content((-a * sx, -s - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$x = -a$])
  content((a * sx, -s - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$x = a$])
  content((0, Y(0.6836, 0) * s + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[太い膜])
  content((0, Y(1.9247, 0) * s + 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[細い膜])
})

#problem([2], level: "hatten", title: [輪をどこまで離せるか：膜が切れるまで], fuda: "12-3, 12-4, 2-7", time: [75分], types: ([長い計算], [作図], [説明]))[
  半径 $r_0$ の2つの輪を、中心が $x$ 軸の上にあり、$x$ 軸に垂直になるように、$x = -a$ と $x = a$ に置きます。この2つの輪のあいだに、シャボン膜を張ります。$x$ 軸をふくむ平面で切った断面が
  $ y = c cosh x / c quad (c > 0 "は、くびれの半径") $
  の形で、輪の上で $y = r_0$ となるとき、膜の面積は停留します。

  $a$ があまり大きくなければ、この条件を満たす $c$ は2つあります（図1）。くびれの太い膜は、少しだけ形をずらしたどの膜よりも面積が小さく、実際に張られる膜です。くびれの細い膜は、面積が停留しますが、最小ではありません。

  #zu([1], fig1, [同じ2つの輪（灰色）のあいだの、2つの膜の断面。青の実線がくびれの太い膜、橙の破線がくびれの細い膜。])

  $u = a \/ c$ とおき、膜の面積を $A$ とします。2つの輪を、それぞれ平らな膜でふさぐと、面積の和は $2 pi r_0^2$ です。

  次の値を使ってかまいません：$cosh 0.64 approx 1.21$、$tanh 0.64 approx 0.565$、$cosh 1.20 approx 1.81$、$tanh 1.20 approx 0.834$。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$a \/ r_0$ と $A \/ (2 pi r_0^2)$ を、それぞれ $u$ だけで表しなさい。また、$r_0$ を変えずに輪をいちばん遠くまで離したとき、$u$ はどんな条件を満たしますか。そのときの $A$ は、$2 pi r_0^2$ の何倍ですか。],
    [(2)　$r_0$ を変えずに $a$ を変えるとき、$dif A \/ upright(d) a$ を $c$ だけで表しなさい。その結果から、同じ $a$ では、太い膜と細い膜のどちらの面積が大きいかを答え、横軸を $a \/ r_0$、縦軸を $A \/ (2 pi r_0^2)$ として、2つの膜の面積を1枚のグラフに描きなさい。],
    [(3)　$u = 0.64$ のとき、太い膜の面積が、平らな膜2枚の面積とほぼ同じであることを確かめなさい。輪をさらに離すと、平らな膜2枚のほうが面積が小さくなるのに、膜はしばらく切れません。その理由と、どこまで離すと切れるかを、停留と最小の違いから説明しなさい。\
      また、膜の面積を $Delta A$ だけ増やすには、$tau Delta A$ の仕事が要ります（$tau$ は正の定数）。1つの輪を引いて支える力の大きさを $tau$ と $c$ で表し、$r_0 = 5.0$~cm、$tau = 0.050$~N/m のとき、切れる直前の輪の間隔と、この力を求めなさい。],
  )
]
