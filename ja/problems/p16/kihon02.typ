#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.2 は、場の式がわかっている剛体の回転で、回転の成分と長方形の循環を計算する。ここは場の式がなく、はかった3つの循環から回転ベクトルを組み立て、向きを変えた輪の循環と羽根車の速さを予想する。
// 目次案からの変更：循環の値を (8.0, −4.0, 8.0) から (4.0, −8.0, 8.0) に替えた。前の値では、回転の成分をそのまま足した 2.0 − 1.0 + 2.0 が大きさ 3.0 と偶然同じになり、誤りに気づけないため。

// 図1：法線が x、y、z 軸の正の向きの、3つの四角い輪。斜めから見た図（x 軸は手前の左下、y 軸は右、z 軸は上）
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(p) = (-0.5 * p.at(0) + p.at(1), -0.42 * p.at(0) + p.at(2))
  let panel(ox, pts, nv, nlab, nanchor, nd, name) = {
    group({
      translate((ox, 0))
      // 座標軸
      for (v, t, an, d) in (((1.75, 0, 0), [$x$], "north-east", (0, 0)), ((0, 1.35, 0), [$y$], "west", (0.05, 0)), ((0, 0, 1.35), [$z$], "south", (0, 0.03))) {
        let q = pr(v)
        line((0, 0), q, stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
        content((q.at(0) + d.at(0), q.at(1) + d.at(1)), anchor: an, lab(size: 8pt, fill: c.sub, t))
      }
      line(..pts.map(pr), close: true, fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 1.2pt))
      for i in range(4) {
        let (p, q) = (pr(pts.at(i)), pr(pts.at(calc.rem(i + 1, 4))))
        let m(u) = (p.at(0) + u * (q.at(0) - p.at(0)), p.at(1) + u * (q.at(1) - p.at(1)))
        arr(m(0.42), m(0.62), color: c.blue, w: 1.2pt, s: 0.55)
      }
      let q = pr(nv)
      arr((0, 0), q, color: c.red, w: 1.4pt)
      content((q.at(0) + nd.at(0), q.at(1) + nd.at(1)), anchor: nanchor, lab(size: 8pt, fill: c.red, nlab))
      circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
      content((0.15, -1.35), anchor: "north", lab(name))
    })
  }
  let h = 0.6
  panel(0, ((0, -h, -h), (0, h, -h), (0, h, h), (0, -h, h)), (1.2, 0, 0), [$hat(bold(n)) = bold(e)_x$], "east", (-0.1, 0.06), [輪1])
  panel(4.5, ((-h, 0, -h), (-h, 0, h), (h, 0, h), (h, 0, -h)), (0, 0.95, 0), [$hat(bold(n)) = bold(e)_y$], "south-west", (-0.5, 0.1), [輪2])
  panel(9.0, ((h, -h, 0), (h, h, 0), (-h, h, 0), (-h, -h, 0)), (0, 0, 0.95), [$hat(bold(n)) = bold(e)_z$], "west", (0.14, -0.12), [輪3])
})

#problem([2], level: "kihon", title: [3つの小さな輪で、回転をはかる], fuda: "16-2", time: [15分], types: ([説明],))[
  水の流れの速度 $bold(v)$ が、式ではわかっていません。そこで、水の中の1点に、面積 $4.0 space "cm"^2$ の小さな四角い輪を、向きを変えて順に置き、輪にそった $bold(v)$ の循環 $Gamma$ をはかりました（図1）。輪をたどる向きは、輪の単位法線ベクトル $hat(bold(n))$ と右手の関係にとります。結果は次のとおりです。
  - 輪1（$hat(bold(n))$ が $x$ 軸の正の向き）：$Gamma_1 = 4.0 times 10^(-4) space "m"^2\/"s"$
  - 輪2（$hat(bold(n))$ が $y$ 軸の正の向き）：$Gamma_2 = -8.0 times 10^(-4) space "m"^2\/"s"$
  - 輪3（$hat(bold(n))$ が $z$ 軸の正の向き）：$Gamma_3 = 8.0 times 10^(-4) space "m"^2\/"s"$

  #zu([1], fig-k02, [同じ点に順に置いた3つの輪（青）。矢印は輪をたどる向き、赤い矢印は単位法線ベクトル $hat(bold(n))$。])

  流れは時間によって変わらず、輪は小さいので、輪の近くでは $op("rot") bold(v)$ は一定とみなします。面積 $Delta S$ の小さな平らな輪の循環が $Gamma = (op("rot") bold(v)) dot hat(bold(n)) thin Delta S$ であることは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この点での $op("rot") bold(v)$ の3つの成分と、大きさを求めなさい。],
    [(2)　同じ輪の向きを自由に変えるとき、循環がいちばん大きくなる $hat(bold(n))$ と、そのときの循環を求めなさい。また、この点に、軸をその $hat(bold(n))$ の向きにした小さな羽根車（長さの等しい2本の腕を直角に組んだ十字）を置くと、どちら向きに、どんな角速度で回りますか。腕の1本ずつは、「両端の流れの速度の差の、腕に垂直な成分」を腕の長さで割った角速度で回され、羽根車はその2本の平均で回るとします。],
    [(3)　$hat(bold(n)) = (0, 3 \/ 5, 4 \/ 5)$ の向きに置いた同じ輪の循環を求めなさい。また、循環が0になる $hat(bold(n))$ を1つ見つけなさい。],
    [(4)　輪をどの向きに置いても、その循環は、はかった3つの値 $Gamma_1$、$Gamma_2$、$Gamma_3$ だけからわかります。その理由を説明しなさい。],
  )
]
