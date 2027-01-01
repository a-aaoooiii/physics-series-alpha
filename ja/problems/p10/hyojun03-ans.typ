#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上は k1σ = 1（像はほぼ cos の形）、下は p = 2.0 mm、σ = 50 μm（縁だけがなめらかになる）。灰色はもとの縞
#let img(u, ks, nmax) = { // u = x/p、ks = k1σ
  let s = 0.5
  for j in range(0, nmax) {
    let n = 2 * j + 1
    s += 2 / calc.pi * calc.pow(-1, j) / n * calc.exp(-calc.pow(n * ks, 2) / 2) * calc.cos(2 * calc.pi * n * u)
  }
  s
}
#let fig-img = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 5.6
  let sy = 1.05
  for (y0, ks, nm, lbl) in ((1.95, 1.0, 4, [$k_1 sigma = 1$]), (0, 0.1571, 14, [$p = 2.0$~mm])) {
    line((-0.62 * sx, y0), (0.68 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - 0.08), (0, y0 + 1.42 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0.68 * sx + 0.06, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0.08, y0 + 1.38 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$s(x)$])
    line((-0.6 * sx, y0), (-0.25 * sx, y0), (-0.25 * sx, y0 + sy), (0.25 * sx, y0 + sy), (0.25 * sx, y0), (0.6 * sx, y0), stroke: (paint: c.sub, thickness: 1.3pt, dash: "dashed"))
    curve(u => (u * sx, y0 + sy * img(u, ks, nm)), -0.6, 0.6, n: 240, stroke: (paint: c.blue, thickness: 1.3pt))
    for (u, t) in ((-0.5, [$-p \/ 2$]), (-0.25, [$-p \/ 4$]), (0, [$0$]), (0.25, [$p \/ 4$]), (0.5, [$p \/ 2$])) {
      line((u * sx, y0 - 0.05), (u * sx, y0 + 0.05), stroke: st)
      content((u * sx, y0 - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    content((-0.25 * sx - 0.1, y0 + sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
    content((0.46 * sx, y0 + 0.98 * sy), anchor: "center", lab(size: 8.5pt, fill: c.blue, lbl))
  }
})

#solution([3], level: "hyojun", title: [ぼやけた縞模様], aim: [ぼやけを、成分ごとに決まった数をかける操作として使うこと。残る成分の数から像の形を読み、見分けられる限界の周期を見積もること。], fuda: "10-2, 10-7, 10-9", back: [第2節の偶関数のフーリエ級数、第7節のガウス関数の変換と幅の反比例関係、第9節の畳み込みと、ぼやけの重ね合わせ])[
  #plan[
    縞をそのままぼかすのではなく、先に $cos$ の成分に分けます。ガウス関数でぼかすと、どの成分も形は変わらず、大きさだけが小さくなるからです。細かい成分ほど小さくなるので、どの成分が残っているかを見れば、像の形も、見えやすさも読めます。

    (3) は、2つのぼやけを1つにまとめてから、$C$ の式を $p$ について解きます。(4) は、(3) と反対に、多くの成分が残る場合です。
  ]
  #solve[
    #strong[(1)]　$cos k x$ をぼかします。畳み込みは順番を入れかえてもよいので、$g_sigma (u) cos k (x - u)$ を $u$ で積分します。$cos k (x - u) = cos k x cos k u + sin k x sin k u$ と分けると
    $ integral_(-infinity)^infinity g_sigma (u) cos k (x - u) dif u = cos k x integral_(-infinity)^infinity g_sigma (u) cos k u dif u + sin k x integral_(-infinity)^infinity g_sigma (u) sin k u dif u $
    です。$g_sigma$ は偶関数なので、2つ目の積分は0で、1つ目の積分は $g_sigma$ のフーリエ変換 $upright(e)^(-sigma^2 k^2 \/ 2)$ そのものです。したがって、$cos k x$ は $upright(e)^(-sigma^2 k^2 \/ 2) cos k x$ になります。定数の項は $k = 0$ の場合で、変わりません。縞の $cos n k_1 x$ の項（$n$ 番目の成分と呼びます）では $k = n k_1$ なので、像は次のとおりです。
    $ s(x) = 1 / 2 + 2 / pi (upright(e)^(-k_1^2 sigma^2 \/ 2) cos k_1 x - (upright(e)^(-9 k_1^2 sigma^2 \/ 2)) / 3 cos 3 k_1 x + dots.c) $
    #kotae[$s(x)$ は、$f(x)$ の $n$ 番目の成分（$cos n k_1 x$ の項）を、それぞれ $upright(e)^(-n^2 k_1^2 sigma^2 \/ 2)$ 倍したもの。定数の項は $1 \/ 2$ のまま。]

    #strong[(2)]　(1) の式に $k_1 sigma = 1$ を入れます。$cos k_1 x$ の成分は $upright(e)^(-1 \/ 2) approx 0.607$ 倍、$cos 3 k_1 x$ の成分は $upright(e)^(-9 \/ 2) approx 0.0111$ 倍になります。3番目の成分はもともと1番目の $1 \/ 3$ なので、像の中では、1番目の
    $ (0.0111 \/ 3) / 0.607 approx 0.0061 $
    倍、つまり1%もありません。5番目からの成分は、もっと小さくなります。像は、平均 $1 \/ 2$ のまわりで $cos k_1 x$ の形にゆれる、なめらかな模様です（図2の上）。

    1番目の成分だけを残すと、像の最大と最小は $1 \/ 2 plus.minus (2 \/ pi) upright(e)^(-1 \/ 2)$ です。最大と最小の和は1、差は $(4 \/ pi) upright(e)^(-1 \/ 2)$ なので
    $ C = 4 / pi upright(e)^(-1 \/ 2) approx 1.273 times 0.607 approx 0.77 $
    です。3番目の成分を無視したことによるずれは1%に届かず、この値には響きません。
    #kotae[0.607 倍と 0.0111 倍。像はほぼ $cos k_1 x$ の形で、$C approx 0.77$。]

    #strong[(3)]　ガウス関数のぼやけを重ねると、幅の2乗が足されるので、装置全体の幅は
    $ sigma = sqrt(14^2 + 48^2) = sqrt(2500) = 50 "μm" $
    です。見分けられる限界は $C$ が小さいところ、つまり $k_1 sigma$ が大きいところにあります。(2) より $k_1 sigma$ が大きければ、3番目からの成分はもっと小さいので、1番目だけの式 $C = (4 \/ pi) upright(e)^(-k_1^2 sigma^2 \/ 2)$ が使えます。$C >= 0.05$ の条件は
    $ upright(e)^(k_1^2 sigma^2 \/ 2) <= 4 / (0.05 pi) = 80 / pi quad "つまり" quad k_1^2 sigma^2 <= 2 ln 80 / pi approx 6.47 $
    です。したがって $k_1 sigma <= 2.54$ です。限界の 2.54 は1より大きいので、1番目だけの式を使ってよかったことも確かめられました。$k_1 = 2 pi \/ p$ を入れると
    $ p >= (2 pi) / 2.54 sigma approx 2.47 sigma = 2.47 times 50 approx 1.2 times 10^2 "μm" $
    です。見分けられるのは、周期がぼやけの幅 $sigma$ の約2.5倍以上の縞です。
    #kotae[$sigma = 50$~μm で、いちばん細かい縞の周期は $p approx 2.47 sigma approx 0.12$~mm。]

    #strong[(4)]　$p = 2.0$~mm では、帯の幅は 1.0 mm で、$sigma = 0.050$~mm の20倍です。像の明るさ $s(x)$ は、$x$ のまわりの、$sigma$ の数倍の範囲の $f$ を、重みをつけて平均したものです。
    - 明るい帯のまん中では、まわりの $f$ がすべて1なので、$s = 1$ です。暗い帯のまん中では0です。
    - 帯の境目では、片側の半分が明るく、反対側の半分が暗いので、$s = 1 \/ 2$ です。
    - 境目から $2 sigma = 0.1$~mm ほど離れると、平均する範囲に反対側の帯がほとんど入らないので、$s$ は1か0に近くなります。
    像は、もとの縞の縁だけが、合わせて 0.2 mm ほどの幅でなめらかになった形です（図2の下）。

    #zu([2], fig-img, [像の明るさ $s(x)$（青）と、もとの縞（灰色の破線）。上：$k_1 sigma = 1$ では、$cos k_1 x$ の形しか残らない。下：$p = 2.0$~mm、$sigma = 50$~μm では、縁だけがなめらかになる。])

    成分の数で言うと、$k_1 sigma = 2 pi times 0.050 \/ 2.0 approx 0.157$ です。$n$ 番目の成分が半分以上残る条件は $upright(e)^(-n^2 k_1^2 sigma^2 \/ 2) >= 1 \/ 2$、つまり
    $ n k_1 sigma <= sqrt(2 ln 2) approx 1.18 quad "より" quad n <= 1.18 / 0.157 approx 7.5 $
    なので、奇数の $n$ では $n = 1, 3, 5, 7$ が残ります。これだけの成分が残るので、四角い形がほとんど保たれるのです。

    (2) の $C$ の式に $k_1 sigma approx 0.157$ を入れると、$(4 \/ pi) times 0.988 approx 1.26$ と、1をこえてしまいます。明るさは負にならないので、$C$ は1をこえません。3番目からの成分も大きく残っているのに、無視したのが原因です。グラフから読んだ本当の値は、最大が1、最小が0なので、$C approx 1$ です。
    #kotae[まん中は1、境目は $1 \/ 2$、移り変わりの幅は 0.2 mm ほど（図2の下）。\ 半分以上残るのは $n = 7$ まで。$C$ の式は、3番目からの成分も大きいので使えない。]
  ]
  #verify(
    unit: [$k_1 sigma$ は（1/m）×（m）で単位がなく、指数に入れられます。$C$ は明るさを明るさで割ったもので、単位のない数です。(3) の $p approx 2.47 sigma$ は、両辺とも長さです。],
    limit: [ぼやけをなくす（$sigma -> 0$）と、どの成分の倍率も1になって、像はもとの縞に戻ります。逆に $sigma$ をとても大きくすると、残るのは定数の項だけで、一様な明るさ $1 \/ 2$ の灰色になります。],
    number: [(2) の $C$ を、3番目の成分も入れて計算し直します。$x = 0$ では、3番目の成分が1番目を少し打ち消すので、$C approx (4 \/ pi)(0.607 - 0.0037) approx 0.768$ です。1番目だけの値は 0.772 で、どちらも四捨五入すると 0.77 です。],
  )
  #pitfall[
    #slip([装置のぼやけの幅を、$14 + 48 = 62$~μm とする。], [ガウス関数のぼやけを重ねると、足されるのは幅ではなく幅の2乗です。], [限界の周期が約 0.15 mm と、大きめに出ます。成分ごとの倍率で考えると、2つのぼやけの倍率の積の指数には $14^2 + 48^2 = 50^2$ が現れ、$62^2$ にはなりません。])
    #slip([どの成分も同じ $upright(e)^(-k_1^2 sigma^2 \/ 2)$ 倍になるとする。], [$n$ 番目の成分の波数は $n k_1$ なので、指数は $n^2$ 倍になります。], [像が、高さ 0.607 倍の、角のある四角い縞のままになります。ぼかしたのに角がなくならないのは、おかしいと気づけます。])
  ]
  #further[
    この装置で見分けられない細かい縞は、像の明るさの測定がとても正確なら、$C$ が 0.05 より小さくても、わずかに残ったゆれとして読めます。ただし $C$ は $upright(e)^(-k_1^2 sigma^2 \/ 2)$ で急に小さくなるので、限界はあまり下がりません。100倍小さい $C = 0.0005$ まで読めても、見分けられる周期は約 $1.6 sigma$ で、0.05 のときの約 0.64 倍です。
  ]
]
