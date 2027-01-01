#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：軸の向きから見た図。磁場（緑）は軸を囲む向き。コイル（橙）の面は軸を含む向きに置くので、線に見える。法線は磁場の向き
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 2.15
  circle((0, 0), radius: A, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt)[軸])
  for rr in (0.62, 1.15) {
    circle((0, 0), radius: rr, stroke: (paint: c.green, thickness: 0.8pt))
    for th in (100deg, 210deg, 300deg) {
      let p = (rr * calc.cos(th), rr * calc.sin(th))
      let q = (rr * calc.cos(th + 9deg), rr * calc.sin(th + 9deg))
      line(p, q, stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
    }
  }
  content((-1.0, 0.8), anchor: "south-east", lab(fill: c.green)[$bold(B)$])
  // コイル（半径の向きの線分に見える）
  line((0.85, 0), (1.45, 0), stroke: (paint: c.orange, thickness: 3pt))
  arr((1.15, 0.05), (1.15, 0.85), color: c.red, w: 1.1pt, s: 0.5)
  content((1.22, 0.55), anchor: "west", lab(size: 8pt, fill: c.red)[法線])
  line((1.3, -0.06), (2.4, -0.85), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.45, -0.85), anchor: "west", lab(fill: c.orange)[コイル（面は軸を含む向き）])
  content((2.4, 1.3), anchor: "west", lab[極板])
  line((1.85, 1.1), (2.35, 1.3), stroke: (paint: c.sub, thickness: 0.4pt))
})

#solution([3], level: "kihon", title: [変位電流の磁場を、小さなコイルでつかまえる], aim: [変わる電場から磁場、変わる磁場から起電力へと、2つの法則を続けて使うこと。微分を2回するので、信号が角振動数の2乗に比例することを読み取ること。], fuda: "21-2, 20-2", back: [第2節の「極板のあいだの磁場」、第20巻のファラデーの法則])[
  #plan[磁場の式は、軸を中心とする半径 $s$ の円に、アンペール-マクスウェルの法則を使って出したものです。(1) では、この式を電場の式と並べて、強くなる瞬間を比べます。次に、この磁場がコイルを通る磁束を時刻で微分して、ファラデーの法則で起電力を出します。

  時刻での微分を2回するので、振幅には $omega$ が2回かかります。(3) では、この $omega^2$ が信号の大きさをどう変えるかを、2つの振動数で比べます。]
  #solve[
    #strong[(1)]　磁場の式がどこから来たかを、先に見ておきます。軸を中心とする半径 $s$ の円を、極板に平行な面の中にとります。この円を縁とする平らな円板には、電流は通らず、電場の流束 $pi s^2 E$ だけが通ります。電場の正の向きに進む右ねじの、回る向きを正として磁場を $B$ と書くと、アンペール-マクスウェルの法則は
    $ B times 2 pi s = mu_0 epsilon_0 (upright(d)) / (upright(d) t) (pi s^2 E_0 cos omega t) = -mu_0 epsilon_0 omega pi s^2 E_0 sin omega t $
    です。両辺を $2 pi s$ で割ると、問題文の式になります。
    $ B = -(mu_0 epsilon_0 omega E_0 s) / 2 sin omega t $
    電場がいちばん強いのは、$cos omega t = plus.minus 1$ の瞬間です。このとき $sin omega t = 0$ なので、磁場は0です。電場が0になるのは $cos omega t = 0$ の瞬間です。このとき $sin omega t = plus.minus 1$ なので、磁場の大きさは $mu_0 epsilon_0 omega E_0 s \/ 2$ で、いちばん大きくなります。

    磁場の強さを決めているのは、電場の強さではなく、電場の変わる割合です。電場は、いちばん強い瞬間には増えも減りもせず、0を横切る瞬間にいちばん速く変わります。
    #kotae[電場がいちばん強い瞬間は0、電場が0の瞬間は $mu_0 epsilon_0 omega E_0 s \/ 2$（磁場の振幅）。\ 磁場の強さは、電場の強さではなく、電場の変わる割合で決まる。]

    #strong[(2)]　起電力は、コイルを通る磁束の変わる割合で決まります。同じ磁場なら、磁束がいちばん大きくなる向き、つまり、コイルの法線を磁場の向きにそろえたときに、起電力もいちばん大きくなります。

    磁場は軸を囲む向きなので、軸の向きから見ると、図2のように円にそっています。法線を、円にそった向きに向けます。このとき、コイルの面は、軸とコイルの中心を含む平面の中にあります。

    #zu([2], fig-k03a, [軸の向きから見た図。磁場（緑）は軸を囲む円にそっている。コイル（橙）の面を、軸を含む向きに立てると、法線（赤）が磁場の向きにそろう。])

    このとき、$N$ 回巻きのコイルを通る磁束は、1巻き分の $N$ 倍を数えて $N A_upright(c) B$ です。起電力は、ファラデーの法則から
    $ -N A_upright(c) (upright(d) B) / (upright(d) t) = (N A_upright(c) mu_0 epsilon_0 omega^2 E_0 s) / 2 cos omega t $
    です。$sin omega t$ の微分で、$omega$ がもう1つ出てきました。
    #kotae[コイルの面が軸を含む向き（法線が、軸を囲む向き）。\ 起電力の振幅は $N A_upright(c) mu_0 epsilon_0 omega^2 E_0 s \/ 2$。]

    #strong[(3)]　1.0 MHz では、$omega = 2 pi times 1.0 times 10^6 = 6.28 times 10^6$~rad/s です。変位電流の合計の振幅は、密度の振幅 $epsilon_0 omega E_0$ に、極板の面積 $pi a^2 = 3.14 times 10^(-2)$~m² をかけて
    $ 8.85 times 10^(-12) times 6.28 times 10^6 times 1.0 times 10^5 times 3.14 times 10^(-2) approx 0.17 "A" $
    です。磁場の振幅は
    $ (1.11 times 10^(-17) times 6.28 times 10^6 times 1.0 times 10^5 times 0.050) / 2 approx 1.7 times 10^(-7) "T" $
    です。起電力の振幅は、この磁場に $N A_upright(c)$ と $omega$ をかけたものです。巻き数と面積の積は $N A_upright(c) = 1.0 times 10^(-2)$~m² なので
    $ 1.0 times 10^(-2) times 6.28 times 10^6 times 1.74 times 10^(-7) approx 1.1 times 10^(-2) "V" $
    で、11 mV です。

    50 Hz では $omega = 2 pi times 50 = 314$~rad/s です。同じ式に入れると、起電力の振幅は
    $ (1.0 times 10^(-2) times 1.11 times 10^(-17) times 314^2 times 1.0 times 10^5 times 0.050) / 2 approx 2.7 times 10^(-11) "V" $
    です。$omega$ が $1 \/ (2.0 times 10^4)$ 倍になったので、$omega^2$ に比例する起電力は、$1 \/ (4.0 times 10^8)$ 倍になりました。

    11 mV なら、ふつうの測定器で測れます。けれども $2.7 times 10^(-11)$~V は、ほかの雑音に埋もれてしまう小ささです。電場がゆっくり変わると、変位電流がつくる磁場が小さくなり（$omega$ に比例）、さらに、その磁場の変わり方もゆっくりになります（もう1つの $omega$）。$omega$ が2回かかるので、ゆっくりした実験では、変位電流の磁場はほとんど見えません。
    #kotae[1.0 MHz：変位電流 0.17 A、磁場 $1.7 times 10^(-7)$~T、起電力 11 mV。\ 50 Hz：起電力 $2.7 times 10^(-11)$~V。\ 磁場と起電力で $omega$ が1回ずつかかり、信号が $omega^2$ に比例して小さくなるから。]
  ]
  #verify(
    unit: [$N A_upright(c) mu_0 epsilon_0 omega^2 E_0 s$ の単位は $"m"^2 times ("s"^2\/"m"^2) times (1\/"s"^2) times ("V/m") times "m" = "V"$ で、起電力の単位です。],
    number: [磁場を、変位電流の合計 0.17 A から求め直します。半径 $a$ の中を一様に流れる電流 $I$ の磁場 $mu_0 I s \/ (2 pi a^2)$ と同じ形で、$mu_0 \/ (2 pi)$ は $2.0 times 10^(-7)$~T·m/A なので、次のとおり (3) の値と一致します。
      $ 2.0 times 10^(-7) times (0.17 times 0.050) / (0.10)^2 = 1.7 times 10^(-7) "T" $],
    other: [電場を一様とみなしてよいかも確かめます。磁場が変わると、ファラデーの法則から電場も場所によって変わりますが、軸の上と極板の縁での差は、$E_0$ の $mu_0 epsilon_0 omega^2 a^2 \/ 4$ 倍です。1.0 MHz では約 $1.1 times 10^(-6)$ 倍なので、無視できます。],
    other-label: [仮定],
  )
  #pitfall[
    - 半径 $s$ の円板を通る分ではなく、変位電流の合計 0.17 A を使って、$mu_0 I \/ (2 pi s)$ とする→$s < a$ では、円の外側を通る分は数えません。→磁場が約 $7 times 10^(-7)$~T と、$(a \/ s)^2 = 4$ 倍になります。軸に近づくほど大きくなってしまうので、おかしいと気づけます。
    - コイルの面を極板に平行に置く→法線が軸の向きになり、磁場はコイルの面にそって通りすぎるだけです。→磁束が0なので、起電力も0になります。
    - 起電力が $omega$ に比例すると思い、50 Hz の値を $1 \/ (2.0 times 10^4)$ 倍の $5.5 times 10^(-7)$~V とする→微分は、電場から磁場、磁場から起電力の2回あります。→単位を確かめると、$omega$ が1つ足りないことに気づけます。
  ]
  #further[振動数をもっと上げれば、信号はもっと大きくなります。ただし、確かめで見た電場のずれも $omega^2$ に比例して大きくなります。$omega a$ が $1 \/ sqrt(mu_0 epsilon_0)$ と同じになる振動数は約 480 MHz で、そこまで上げると、もう「一様な電場」とはみなせません。電場と磁場が互いに相手を変えながら振動するようすは、第23巻第1節「電磁波の波動方程式」で調べます。]
]
