#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.1・到達テスト2(1) は、極板のあいだの磁場を求めるところまで。ここは磁場の式を与え、電場と磁場の強くなる瞬間を比べる。そのあと、その磁場をコイルで測れるかまで進み、いちばん大きな起電力を出す向きと、起電力が角振動数の2乗に比例することを扱う。

// 図1：円い極板のあいだに、軸から s の点を中心として小さなコイルを置く（横から見た図）
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (A, h) = (3.6, 0.7)
  line((0, -1.6), (0, 1.6), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dash-dotted"))
  content((0, 1.65), anchor: "south", lab(size: 8pt, fill: c.sub)[軸])
  line((-A, h), (A, h), stroke: (paint: c.ink, thickness: 2.4pt))
  line((-A, -h), (A, -h), stroke: (paint: c.ink, thickness: 2.4pt))
  for xx in (-3.1, -2.1, -1.0, 0.9, 3.1) {
    arr((xx, -h + 0.12), (xx, h - 0.12), color: c.blue, w: 0.8pt, s: 0.4)
  }
  content((-3.0, 0), anchor: "west", lab(fill: c.blue)[$bold(E)$])
  circle((1.8, 0), radius: 0.09, fill: c.orange, stroke: none)
  content((1.95, 0.0), anchor: "west", lab(size: 8pt, fill: c.orange)[コイル])
  // 寸法
  line((1.8, -h - 0.12), (1.8, -h - 0.5), stroke: (paint: c.sub, thickness: 0.4pt))
  arr((0.05, -h - 0.38), (1.77, -h - 0.38), color: c.sub, w: 0.6pt, s: 0.4)
  content((0.95, -h - 0.5), anchor: "north", lab(size: 8pt)[$s = 5.0$~cm])
  line((A, h + 0.12), (A, h + 0.5), stroke: (paint: c.sub, thickness: 0.4pt))
  arr((0.05, h + 0.38), (A - 0.03, h + 0.38), color: c.sub, w: 0.6pt, s: 0.4)
  content((A / 2, h + 0.5), anchor: "south", lab(size: 8pt)[$a = 10$~cm])
})

#problem([3], level: "kihon", title: [変位電流の磁場を、小さなコイルでつかまえる], fuda: "21-2, 20-2", time: [20分], types: ([見積もり], [説明]))[
  半径 $a = 10$~cm の2枚の円い極板が、半径よりずっとせまい間隔で向かい合っています（図1）。交流の電源につなぐと、極板のあいだの電場は、軸の向きの成分が
  $ E = E_0 cos omega t, quad E_0 = 1.0 times 10^5 "V/m" $
  と振動します。電場は、極板のあいだでは一様で、外では0とみなします。

  #zu([1], fig-k03, [2枚の円い極板と、そのあいだに置いた小さなコイルの位置（横から見た図）。])

  変わる電場がつくる磁場を、100回巻き（$N = 100$）で、1巻きの面積が $A_upright(c) = 1.0$~cm² の小さなコイルで測ります。コイルの中心を、軸から $s = 5.0$~cm の点に置きます。磁場は、軸を囲む向きで、大きさは軸からの距離だけで決まります。磁場の符号は、電場の正の向き（図1の矢印）に進む右ねじの、回る向きを正とします。コイルは小さいので、コイルを通る磁場は、中心の点の値で一様とみなします。

  数値は、$epsilon_0 = 8.85 times 10^(-12) space "C"^2 "/(N·m"^2")"$、$mu_0 epsilon_0 = 1.11 times 10^(-17) space "s"^2\/"m"^2$ を使って計算しなさい。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　コイルの中心の点の磁場は $B = -(1 \/ 2) mu_0 epsilon_0 omega E_0 s sin omega t$ です（使ってかまいません）。電場がいちばん強い瞬間と、電場が0になる瞬間の磁場の大きさを、それぞれ求めなさい。磁場の強さは、電場の何で決まっていますか。言葉で説明しなさい。],
    [(2)　コイルの面をどの向きに置くと、起電力がいちばん大きくなりますか。軸の向きから見た図を描いて決めなさい。また、そのときの起電力の振幅を式で表しなさい。],
    [(3)　振動数が 1.0 MHz のとき、極板のあいだの変位電流の合計、(1) の磁場、(2) の起電力の、それぞれの振幅を求めなさい。次に、$E_0$ を変えずに振動数を 50 Hz にしたときの、起電力の振幅を求めなさい。2つの起電力を比べて、ゆっくり変わる電場を使った実験では、変位電流に気づきにくい理由を説明しなさい。],
  )
]
