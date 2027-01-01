#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.2 は、一様な磁場の中のコイルのトルクの最大値と、半分になる角を求める。ここは、ばねのトルクとつり合って止まる角を求め、磁場の形（一様か、半径の向きか）が、電流と角の関係を曲げたりまっすぐにしたりすることを見る。

#let k04-dot(p, r: 0.12) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle(p, radius: r * 0.28, fill: c.orange, stroke: none)
}
#let k04-cross(p, r: 0.12) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.66
  circle(p, radius: r, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: c.orange, thickness: 1pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: c.orange, thickness: 1pt))
}
// 図1(a)：回転軸の向きから見たコイル。一様な磁場（右向き）
#let fig-k04p = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hb = 1.15
  let th = 32deg
  for y in (-1.25, -0.62, 0.0, 0.62, 1.25) {
    arr((-1.9, y), (1.9, y), color: c.green, w: 0.6pt, s: 0.45)
  }
  content((1.95, 1.25), anchor: "west", lab(fill: c.green)[$bold(B)$])
  let u = (calc.cos(th), calc.sin(th))
  line((-hb * u.at(0), -hb * u.at(1)), (hb * u.at(0), hb * u.at(1)), stroke: (paint: c.ink, thickness: 1.8pt))
  k04-dot((hb * u.at(0), hb * u.at(1)))
  k04-cross((-hb * u.at(0), -hb * u.at(1)))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  arc((0, 0), start: 0deg, stop: th, radius: 0.72, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.9 * calc.cos(14deg), 0.9 * calc.sin(14deg)), anchor: "west", box(fill: white, inset: 1pt, lab[$theta$]))
})
// 図1(b)：まん中の円柱と、円く削った磁石の極。すきまの磁場は半径の向き（左で内向き、右で外向き）
#let fig-k04q = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hb = 1.15
  let ri = 0.9
  let ro = 1.4
  let th = 32deg
  let pole(sg, n) = {
    let a0 = 62deg
    let pts = range(25).map(i => {
      let a = -a0 + 2 * a0 * i / 24
      (sg * ro * calc.cos(a), ro * calc.sin(a))
    })
    line(..pts, (sg * 2.05, ro * calc.sin(a0)), (sg * 2.05, -ro * calc.sin(a0)), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
    content((sg * 1.74, 0), lab(fill: c.sub, n))
  }
  pole(-1, [N])
  pole(1, [S])
  circle((0, 0), radius: ri, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  for a in (-48deg, -24deg, 0deg, 12deg, 54deg) {
    let (cx, sy) = (calc.cos(a), calc.sin(a))
    arr((ri * cx, ri * sy), (ro * cx, ro * sy), color: c.green, w: 0.8pt, s: 0.45)
    arr((-ro * cx, -ro * sy), (-ri * cx, -ri * sy), color: c.green, w: 0.8pt, s: 0.45)
  }
  let u = (calc.cos(th), calc.sin(th))
  line((-hb * u.at(0), -hb * u.at(1)), (hb * u.at(0), hb * u.at(1)), stroke: (paint: c.ink, thickness: 1.8pt))
  k04-dot((hb * u.at(0), hb * u.at(1)))
  k04-cross((-hb * u.at(0), -hb * u.at(1)))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  line((0, 0), (0.8, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arc((0, 0), start: 0deg, stop: th, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.5, 0.15), anchor: "west", lab(size: 8pt)[$theta$])
})

#problem([4], level: "kihon", title: [電流計の目盛りは、なぜ等間隔か], fuda: "19-3", time: [20分], types: ([作図], [説明]))[
  針のついた電流計の中では、磁場の中のコイルが、ばねに引き止められながら回ります。コイルは、導線を長方形に $N = 100$ 回巻いたもので、面積は $S = 4.0 space "cm"^2$ です。回転軸に平行な辺の長さを $a$、残りの辺の長さを $b$ とします（$S = a b$）。電流 $I$ を流すと、コイルは角 $theta$ だけ回って止まります。ばねは、$theta$ に比例する大きさ $kappa theta$ のトルクで、コイルを $theta = 0$ へ戻そうとします（$kappa = 1.6 times 10^(-5)$~N·m/rad）。辺のところの磁場の大きさは、どこも $B = 0.20$~T です。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
      fig-k04p, fig-k04q,
      [(a) 一様な磁場], [(b) 半径の向きの磁場],
    )
  }, [コイルを、回転軸の向きから見た図。太い線がコイルの長さ $b$ の辺で、両端に、紙面に垂直な長さ $a$ の辺がある（$dot.o$ は紙面の裏から表、$times.o$ は表から裏へ流れる電流）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　磁場が一様で、$theta = 0$ のとき磁場がコイルの面に平行だとします（図1(a)）。長さ $a$ の辺にはたらく力から、コイルのトルクが $N I S B cos theta$ となることを示し、止まる角 $theta$ が満たす式を書きなさい。],
    [(2)　磁石の極とまん中の円柱の形を工夫すると、長さ $a$ の辺のところの磁場を、いつもコイルの面に平行にできます（図1(b)）。このとき、止まる角 $theta$ を $N$、$I$、$S$、$B$、$kappa$ で表し、$I = 1.0$~mA と 2.0 mA のときの値を求めなさい。],
    [(3)　(1) の場合に、$theta = 0.45$~rad と 0.74 rad で止まる電流は、それぞれ何 mA ですか。$cos 0.45 = 0.90$、$cos 0.74 = 0.74$ とします。また、横軸を $I$（0 から 2.0 mA）、縦軸を $theta$ として、(1) と (2) の場合のグラフを1つの図に描きなさい。],
    [(4)　(2) の電流計では目盛りが等間隔になるのに、(1) では、電流が大きいところほど目盛りの間隔がつまります。その理由を、長さ $a$ の辺にはたらく力の向きに注目して説明しなさい。],
  )
]
