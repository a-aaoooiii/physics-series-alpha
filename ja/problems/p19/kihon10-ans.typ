#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上は A_x（単位 μ0Kd/2）、下は B_y（単位 μ0K）。横軸は z/d。面は z = ±d/2（橙の点線）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  // 2枚の面
  for (z, tt) in ((-0.5, [$K bold(e)_x$]), (0.5, [$-K bold(e)_x$])) {
    line((z * sx, -4.1), (z * sx, 1.35), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dotted"))
    content((z * sx, 1.42), anchor: "south", lab(fill: c.orange, tt))
  }
  // 上：A_x
  line((-1.6 * sx, 0), (1.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.2), (0, 1.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0.08, 1.3), anchor: "west", lab(size: 8pt, fill: c.sub)[$A_x$])
  let h = 0.85
  line((-1.5 * sx, h), (-0.5 * sx, h), (0.5 * sx, -h), (1.5 * sx, -h), stroke: (paint: c.blue, thickness: 1.5pt))
  content((-1.0 * sx, h + 0.1), anchor: "south", lab(fill: c.blue)[$mu_0 K d \/ 2$])
  content((1.0 * sx, -h - 0.1), anchor: "north", lab(fill: c.blue)[$-mu_0 K d \/ 2$])
  // 下：B_y
  let oy = -2.35
  line((-1.6 * sx, oy), (1.6 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, oy - 1.7), (0, oy + 0.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.6 * sx + 0.06, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0.08, oy + 0.55), anchor: "west", lab(size: 8pt, fill: c.sub)[$B_y$])
  let b = 1.25
  line((-1.5 * sx, oy), (-0.5 * sx, oy), stroke: (paint: c.green, thickness: 1.8pt))
  line((0.5 * sx, oy), (1.5 * sx, oy), stroke: (paint: c.green, thickness: 1.8pt))
  line((-0.5 * sx, oy - b), (0.5 * sx, oy - b), stroke: (paint: c.green, thickness: 1.8pt))
  content((0.5 * sx + 0.12, oy - b), anchor: "west", lab(fill: c.green)[$-mu_0 K$])
  content((-0.5 * sx - 0.08, oy - 0.1), anchor: "north-east", lab(size: 8pt)[$-d \/ 2$])
  content((0.5 * sx + 0.08, oy - 0.1), anchor: "north-west", lab(size: 8pt)[$d \/ 2$])
})

#solution([10], level: "kihon", title: [面電流のベクトルポテンシャルを、電荷の面と見比べる], aim: [同じ形の方程式の解を写してベクトルポテンシャルを書くこと。面で場が跳ぶときに、ポテンシャルは折れるだけでつながっていることを、グラフで見ること。], fuda: "19-8, 19-9", back: [第8節の面電流の磁場、第9節のポアソン方程式と、磁束を $bold(A)$ の循環で表す式])[
  #plan[方程式の右辺を比べると、$rho \/ epsilon_0$ が $mu_0 J_x$ に対応します。だから、$phi$ の答えの $sigma \/ epsilon_0$ を $mu_0 K$ に置きかえると $A_x$ になります。電流の $y$、$z$ 成分は0なので、$A_y$、$A_z$ は0にできます。2枚の面では、絶対値の中をずらして足し、範囲ごとに絶対値をはずします。]
  #solve[
    #strong[(1)]　2つの方程式は、$rho \/ epsilon_0$ と $mu_0 J_x$ を入れかえただけの、同じ形です。面に広がった量では、$sigma \/ epsilon_0$ が $mu_0 K$ に対応するので
    $ A_x = -(mu_0 K abs(z)) / 2, quad A_y = A_z = 0 $
    です。$A_x$ は $z$ だけの関数なので、回転の成分で残るのは、$y$ 成分の $partial A_x \/ partial z$ だけです。

    $z > 0$ では $abs(z) = z$ なので $B_y = -mu_0 K \/ 2$、$z < 0$ では $abs(z) = -z$ なので $B_y = +mu_0 K \/ 2$ です。面からの距離によらない、よく知っている面電流の磁場になりました。
    #kotae[$bold(A) = (-mu_0 K abs(z) \/ 2, thin 0, thin 0)$。$bold(B)$ は、上側で $-(mu_0 K \/ 2) bold(e)_y$、下側で $+(mu_0 K \/ 2) bold(e)_y$。]

    #strong[(2)]　下の面は $z = -d \/ 2$ なので $abs(z)$ を $abs(z + d \/ 2)$ に、上の面は $abs(z - d \/ 2)$ に置きかえます。上の面では電流の符号も逆です。
    $ A_x = -(mu_0 K) / 2 abs(z + d / 2) + (mu_0 K) / 2 abs(z - d / 2) $
    範囲ごとに絶対値をはずします。あいだ（$-d \/ 2 < z < d \/ 2$）では、1つ目の絶対値の中は正、2つ目は負なので
    $ A_x = -(mu_0 K) / 2 (z + d / 2) + (mu_0 K) / 2 (d / 2 - z) = -mu_0 K z $
    です。上の外側（$z > d \/ 2$）では、どちらの中も正で、$z$ が打ち消し合います。
    $ A_x = -(mu_0 K) / 2 (z + d / 2) + (mu_0 K) / 2 (z - d / 2) = -(mu_0 K d) / 2 $
    下の外側（$z < -d \/ 2$）では、どちらの中も負で、符号が逆の $+mu_0 K d \/ 2$ になります。外側では、$A_x$ は一定です。

    $B_y = partial A_x \/ partial z$ は、あいだで $-mu_0 K$、外側で0です。$A_x$ のグラフの傾きが、そのまま $B_y$ のグラフの高さになります（図1）。
    #kotae[あいだ：$A_x = -mu_0 K z$、$B_y = -mu_0 K$。\ 外側：上で $A_x = -mu_0 K d \/ 2$、下で $A_x = +mu_0 K d \/ 2$、$B_y$ はどちらも0。グラフは図1。]
    #zu([1], fig-k10a, [逆向きの2枚の面電流（橙の点線の位置）がつくる $A_x$（上）と $B_y$（下）。$A_x$ は面で折れるだけで、つながっている。その傾きである $B_y$ は面で跳ぶ。])

    #strong[(3)]　法線 $+bold(e)_y$ と右手の関係になる回り方は、$bold(e)_z times bold(e)_x = bold(e)_y$ から、$z$ の向きから $x$ の向きへ回る向きです。つまり、上の辺を $+x$ の向きに、下の辺を $-x$ の向きに進みます。

    $bold(A)$ は $x$ 成分だけなので、$z$ の向きの辺では $bold(A) dot dif bold(r) = 0$ です。上の辺（$z = d \/ 2$）と下の辺（$z = -d \/ 2$）の分を足すと
    $ Phi = (-(mu_0 K d) / 2) ell + (mu_0 K d) / 2 (-ell) = -mu_0 K d ell $
    です。$B_y$ に面積をかけると $(-mu_0 K) times d ell$ で、一致します。長方形の中の磁場を知らなくても、縁の $bold(A)$ だけで磁束がわかりました。
    #kotae[$Phi = -mu_0 K d ell$ で、$B_y times d ell$ と一致する。]

    #strong[(4)]　電荷の面では、$E_z = -upright(d) phi \/ upright(d) z$ から、上側で $sigma \/ (2 epsilon_0)$、下側で $-sigma \/ (2 epsilon_0)$ です。(1) の磁場と並べると、次の表になります。
    #align(center, table(columns: 3, align: (left + horizon, center + horizon, center + horizon), inset: (x: 8pt, y: 5.5pt), stroke: 0.5pt + c.sub,
      [], [電荷の面（$sigma$）], [面電流（$K bold(e)_x$）],
      [跳ぶ成分], [面に垂直な $E_z$], [面に平行な $B_y$],
      [跳び（上 $-$ 下）], [$sigma \/ epsilon_0$], [$-mu_0 K$],
      [ポテンシャル], [$phi$ は跳ばずに折れる], [$A_x$ は跳ばずに折れる],
      [傾きの跳び], [$-sigma \/ epsilon_0$], [$-mu_0 K$],
    ))
    #kotae[電場は面に垂直な成分が $sigma \/ epsilon_0$、磁場は面に平行な成分が $-mu_0 K$ だけ跳ぶ。\ ポテンシャルは、どちらも跳ばずに折れるだけ。]
  ]
  #verify(
    unit: [$mu_0 K z$ の単位は $"N/A"^2 times "A/m" times "m" = "N/A" = "T" dot "m"$ で、$bold(A)$ の単位です。$z$ で微分すると T になります。],
    limit: [$d -> 0$ では、外側の $A_x = minus.plus mu_0 K d \/ 2$ も0に近づきます。逆向きの電流が重なって、電流がなくなるからです。],
    other: [2枚の面の磁場を直接足しても確かめられます。あいだでは、どちらの面の磁場も $-mu_0 K \/ 2$ で、和は $-mu_0 K$ です。外側では、逆の符号の2つが打ち消し合って0です。$A_x$ から出した値と一致します。],
  )
  #pitfall[
    #slip([対応を写すときに符号を落として、$A_x = +mu_0 K abs(z) \/ 2$ とする], [2つの方程式の右辺は、どちらもマイナスがついた同じ形なので、解の符号も同じです。], [回転をとると、面の上側の磁場が $+bold(e)_y$ の向きになります。$bold(e)_x$ の向きの電流の上側では、右ねじの向きから $-bold(e)_y$ のはずです。])
    #slip([外側では磁場が0なので、$A_x$ も0だとする], [磁場が0なら、$A_x$ が一定だとわかるだけです。その値は、あいだの $A_x$ とつながるように決まります。], [外側で $A_x = 0$ とすると、$A_x$ のグラフが、面で $mu_0 K d \/ 2$ だけ跳んでしまいます。])
  ]
  #further[全体に同じ定数を足しても磁場は変わりませんが、外側の $A_x$ を上下とも0にすることはできません。2枚のあいだを通る磁束が、上下の差として残るからです。長いソレノイドの外で $bold(A)$ を0にできないのと、同じ理由です。]
]
