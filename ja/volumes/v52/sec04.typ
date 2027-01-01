#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：1~次元の格子（間隔 a、11個の格子点）の上の波。k = 2π/(5a) の波（青、波長 5a）と、k − 2π/a = −8π/(5a) の波
// （橙の破線、波長 1.25a）。格子点（黒）ではどちらも cos(2πn/5) で、同じ値になる。ずれ（実部）を縦の向きに描く。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.56
  let A = 0.6
  let k1 = 2 * calc.pi / 5
  let k2 = k1 - 2 * calc.pi
  line((-0.25, 0), (10 * a + 0.25, 0), stroke: 0.5pt + c.sub)
  curve(t => (t * a, A * calc.cos(k2 * t)), 0, 10, n: 500, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  curve(t => (t * a, A * calc.cos(k1 * t)), 0, 10, n: 200, stroke: 1.1pt + c.blue)
  for i in range(11) {
    let y = A * calc.cos(k1 * i)
    line((i * a, 0), (i * a, y), stroke: 0.5pt + c.ink)
    circle((i * a, y), radius: 0.065, fill: c.ink, stroke: none)
  }
  // 間隔 a の目盛り
  line((0, -0.88), (a, -0.88), stroke: 0.6pt + c.ink)
  line((0, -0.8), (0, -0.96), stroke: 0.6pt + c.ink)
  line((a, -0.8), (a, -0.96), stroke: 0.6pt + c.ink)
  content((a / 2, -0.98), anchor: "north", lab(size: 8pt)[$a$])
  content((10 * a + 0.4, 0.42), anchor: "west", lab(size: 8pt, fill: c.blue)[$k = 2 pi slash (5 a)$])
  content((10 * a + 0.4, -0.42), anchor: "west", lab(size: 8pt, fill: c.orange)[$k - 2 pi slash a$])
})

// 図4.2：正方格子（1辺 a）の逆格子（点、間隔 g = 2π/a）と、ブラッグ面（灰の線）。
// 第1ブリルアンゾーン（青）は |kx|, |ky| ≤ π/a の正方形。第2ゾーン（橙）は |kx| + |ky| ≤ 2π/a から第1ゾーンを除いた4つの三角形。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 1.5
  let h = g / 2
  let R = 1.25 * g
  // 第2ゾーン（ひし形）と第1ゾーン（正方形）
  line((g, 0), (0, g), (-g, 0), (0, -g), close: true, fill: c.orange.lighten(75%), stroke: none)
  rect((-h, -h), (h, h), fill: c.blue.lighten(70%), stroke: none)
  // ブラッグ面：G = (±1, 0)・(0, ±1) と G = (±1, ±1) の垂直二等分線
  let bs = 0.5pt + c.sub
  for x in (-h, h) {
    line((x, -R), (x, R), stroke: bs)
    line((-R, x), (R, x), stroke: bs)
  }
  line((-0.25 * g, R), (R, -0.25 * g), stroke: bs)
  line((-R, 0.25 * g), (0.25 * g, -R), stroke: bs)
  line((-0.25 * g, -R), (R, 0.25 * g), stroke: bs)
  line((-R, -0.25 * g), (0.25 * g, R), stroke: bs)
  // 逆格子点
  for i in (-1, 0, 1) { for j in (-1, 0, 1) {
    circle((i * g, j * g), radius: 0.055, fill: c.purple, stroke: none)
  } }
  content((0.06, -0.06), anchor: "north-west", lab(size: 8pt)[$Gamma$])
  circle((h, 0), radius: 0.04, fill: c.ink, stroke: none)
  content((h + 0.05, -0.05), anchor: "north-west", lab(size: 8pt)[X])
  circle((h, h), radius: 0.04, fill: c.ink, stroke: none)
  content((h + 0.08, h + 0.08), anchor: "south-west", lab(size: 8pt)[M])
  content((-0.3 * g, 0.27 * g), lab(size: 8pt, fill: c.blue)[1])
  content((0, 0.74 * g), lab(size: 8pt, fill: c.orange)[2])
  content((-0.74 * g, 0), lab(size: 8pt, fill: c.orange)[2])
  content((0.76 * g, 0), lab(size: 8pt, fill: c.orange)[2])
  content((0, -0.74 * g), lab(size: 8pt, fill: c.orange)[2])
})

#opener(no: 4, title: [ブリルアンゾーン], subtitle: [格子の上の波は、波数を逆格子ベクトルだけずらしても同じ])

#goals(time: [70〜90分],
  [格子点の上だけで値をもつ波では、波数$bold(k)$と$bold(k) + bold(G)$が同じ波を表すことを示し、1~次元の格子の波数を$-pi slash a < k <= pi slash a$にしまえる],
  [#strong[ブリルアンゾーン]を、逆格子の原点とほかの逆格子点を結ぶ線分の垂直二等分面で作り、その境目がちょうどブラッグ反射の条件を満たす波数であることを示せる],
  [正方格子と立方体の格子のブリルアンゾーンの形と体積を求め、ゾーンの中に許される波数の数が、結晶の単位胞の数に等しいことを示せる],
)

#prereq[#box[第1節]（立方体の格子の単位胞の体積）、#box[第2節]（逆格子とその単位胞の体積）、#box[第3節]（ラウエ条件とブラッグ条件）、#box[第9巻]#sym.wj;#box[第9節]（輪の列の基準振動）、#box[第45巻]#sym.wj;#box[第3節]（周期的な境界条件）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

結晶の原子の振動は、原子が並ぶ格子点の上だけに値をもつ波です。このような波では、波数がちがっても、格子点の上ではまったく同じ波になることがあります。

同じ波を2回数えずに済むよう、波数を選ぶ範囲を決めます。これがブリルアンゾーンです。#box[第5節]ではこの範囲で格子振動を調べます。

#recall(src: [#box[第1節]、#box[第2節]、#box[第3節]、#box[第9巻]#sym.wj;#box[第9節]、#box[第45巻]#sym.wj;#box[第3節]])[
  - 単位胞の体積（#box[第1節]）：1辺$a$の立方体の格子で、体心立方格子は$V_"c" = a^3 slash 2$、面心立方格子は$a^3 slash 4$です。
  - 逆格子（#box[第2節]）：逆格子ベクトル$bold(G)$は、すべての格子点$bold(R)$で$ee^(ii bold(G) dot bold(R)) = 1$を満たします。基本ベクトル$bold(b)_i$は$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$を満たし、逆格子の単位胞の体積は$(2 pi)^3 slash V_"c"$です。体心立方格子（1辺$a$）の逆格子は1辺$4 pi slash a$の面心立方格子で、面心立方格子の逆格子は体心立方格子です。
  - ラウエ条件（#box[第3節]）：散乱で波数が$bold(k)$から$bold(k)' = bold(k) + bold(G)$に変わる向きで強め合います。#h(1.2pt)$abs(bold(k)') = abs(bold(k))$と合わせると$2 bold(k) dot bold(G) + G^2 = 0$で、これはブラッグ条件と同じです。
  - 輪の列（#box[第9巻]#sym.wj;#box[第9節]）：$N$~個のおもりが輪につながった列の基準振動は$x_n = ee^(ii n theta)$の形で、輪につながる条件$ee^(ii N theta) = 1$から$theta_j = 2 pi j slash N$（$j = 0, 1, dots, N - 1$）です。
  - 周期的な境界条件（#box[第45巻]#sym.wj;#box[第3節]）：1辺$L$の箱で$ee^(ii k_x L) = 1$などとすると、波数は間隔$2 pi slash L$の格子点に並び、1~つの点が波数の空間で占める体積は$(2 pi)^3 slash V$（$V = L^3$）です。
]

#part[同じ波を表す波数]

#step(1, [格子点の上の波])[
  格子点$bold(R)$にある原子が、つり合いの位置から$bold(u)_(bold(R))$だけずれているとします。結晶の中を進む波は
  $ bold(u)_(bold(R)) = bold(A) ee^(ii (bold(k) dot bold(R) - omega t)) $
  の形で書けます。1~次元の格子（間隔$a$、$R = n a$）なら、隣どうしの位相のずれが$theta = k a$の波で、#box[第9巻]#sym.wj;#box[第9節]の輪の列の基準振動と同じ形です。

  この波は、格子点$bold(R)$の上でしか値をもちません。波数を逆格子ベクトル$bold(G)$だけずらすと、$ee^(ii bold(G) dot bold(R)) = 1$から
  $ ee^(ii (bold(k) + bold(G)) dot bold(R)) = ee^(ii bold(k) dot bold(R)) ee^(ii bold(G) dot bold(R)) = ee^(ii bold(k) dot bold(R)) $
  なので、すべての原子のずれが同じになります。#strong[$bold(k)$と$bold(k) + bold(G)$は、同じ波を表すのです]（図4.1）。
]

#zu("4.1", fig41, [1~次元の格子（間隔$a$）の上の波。波数$k = 2 pi slash (5 a)$の波（青）と、$k - 2 pi slash a = -8 pi slash (5 a)$の波（橙の破線）は、格子点（黒の点）ではまったく同じ値をとる。原子のずれ（実部）を縦の向きに描いた。])

#step(2, [1~次元の基本の領域])[
  1~次元の格子の逆格子ベクトルは$G = 2 pi m slash a$（$m$は整数）です。どの波数も、$2 pi slash a$の整数倍を足し引きすれば、長さ$2 pi slash a$の範囲
  $ -pi / a < k <= pi / a $
  に入れられます。たとえば$k = 1.3 pi slash a$は、$2 pi slash a$を引いた$-0.7 pi slash a$と同じ波です。範囲の両端の$plus.minus pi slash a$は、差が$2 pi slash a$なので同じ波で、片方だけを入れました。

  3~次元でも同じように、たがいに$bold(G)$だけずれた波数の組から、原点にいちばん近いものを1~つずつ選びます。
]

#definition(title: [定義　ブリルアンゾーン])[
  波数の空間で、逆格子の原点に、ほかのどの逆格子点よりも近い点の集まりを、#strong[第1ブリルアンゾーン]（first Brillouin zone）、または単に#strong[ブリルアンゾーン]と呼びます。

  原点とほかの逆格子点を結ぶ線分の垂直二等分面のうち、原点に近いものに囲まれた領域です。
]

#part[ゾーンの境目とブラッグ反射]

#step(3, [ブラッグ面])[
  #box[第3節]のラウエ条件とブラッグ条件は、$2 bold(k) dot bold(G) + G^2 = 0$、つまり
  $ abs(bold(k) + bold(G))^2 = k^2 + 2 bold(k) dot bold(G) + G^2 = k^2 $
  でした。#h(1.2pt)$abs(bold(k) + bold(G)) = abs(bold(k) - (-bold(G)))$は、波数$bold(k)$から逆格子点$-bold(G)$までの距離です。ブラッグ反射の条件は、#strong[$bold(k)$が、原点と逆格子点$-bold(G)$から等しい距離にあること]、つまり、原点と$-bold(G)$を結ぶ線分の垂直二等分面の上にあることです。

  $-bold(G)$もまた逆格子ベクトルなので、ブラッグ反射が起きる波数は、原点とほかの逆格子点を結ぶ線分の垂直二等分面（#strong[ブラッグ面]、Bragg plane）の上にあります。

  ゾーンの内側の点は、ほかのどの逆格子点$-bold(G)$よりも原点に近いので$abs(bold(k)) < abs(bold(k) + bold(G))$で、ブラッグ面の上にはありません。

  境目の点は、少なくとも1~つの逆格子点と、原点からと等しい距離にあります。
]

#theorem(title: [定理　ゾーンの境目とブラッグ反射])[
  第1ブリルアンゾーンの内側の波数$bold(k)$では、0でないどの逆格子ベクトル$bold(G)$についても$abs(bold(k) + bold(G)) > abs(bold(k))$で、ブラッグ反射の条件を満たしません。

  ゾーンの境目の波数は、少なくとも1~つの$bold(G)$について$abs(bold(k) + bold(G)) = abs(bold(k))$を満たし、ブラッグ反射の条件を満たします。
]

1辺$a$の正方格子では、逆格子は1辺$2 pi slash a$の正方格子です。原点にいちばん近い4~つの逆格子点$(plus.minus 2 pi slash a, 0)$、$(0, plus.minus 2 pi slash a)$のブラッグ面は、直線$k_x = plus.minus pi slash a$、$k_y = plus.minus pi slash a$で、ブリルアンゾーンは1辺$2 pi slash a$の正方形になります（図4.2の青。確認問題4.2(1)）。

#zu("4.2", fig42, [正方格子の逆格子（点、間隔$2 pi slash a$）とブラッグ面（灰の線）。第1ブリルアンゾーン（青）は$abs(k_x), abs(k_y) <= pi slash a$の正方形で、その外の4~つの三角形（橙）は、ブラッグ面をちょうど1#sym.wj;枚越えた第2ゾーン（深追い注意）。Γ はゾーンの中心、XとMは境目の特別な点。])

#readeq[
  - #strong[境目の波]：1~次元で$k = pi slash a$の波は$ee^(ii pi n) = (-1)^n$で、隣どうしが逆向きにずれます。$k = pi slash a$と$-pi slash a$は同じ波なので、右へ進む波と左へ進む波の区別がなく、定在波です（確認問題4.1(3)）。ブラッグ反射で、進む向きが行ったり来たりしている、と見ることもできます。#box[第5節]で、1~次元の列では、境目で波が進まない（群速度が0になる）ことを確かめます。
  - #strong[特別な点の名前]：ゾーンの中心を Γ（ガンマ）点と呼びます。正方格子では、辺の中点$(pi slash a, 0)$をX点、角$(pi slash a, pi slash a)$をM点と呼びます（図4.2）。
]

#part[ゾーンの体積と波数の数]

#step(4, [どの波数もゾーンにしまえる])[
  どんな波数$bold(k)$も、いちばん近い逆格子点を$bold(G)_0$として、$bold(q) = bold(k) - bold(G)_0$とおきます。どの逆格子ベクトル$bold(G)$についても、$bold(G)_0 + bold(G)$は逆格子点で、$bold(G)_0$がいちばん近いので
  $ abs(bold(q) - bold(G)) = abs(bold(k) - (bold(G)_0 + bold(G))) >= abs(bold(k) - bold(G)_0) = abs(bold(q)) $
  です。つまり$bold(q)$はゾーンの中にあり、格子点の上では$bold(k)$と同じ波です。いいかえると、ゾーンを逆格子ベクトルだけずらした写しを全部並べると、波数の空間をすき間なく埋めつくします。

  境目でない点では、いちばん近い逆格子点は1~つに決まるので、写しどうしは境目のほかでは重なりません。

  逆格子点1~つあたりの体積は逆格子の単位胞の体積なので、#strong[ゾーンの体積は$(2 pi)^3 slash V_"c"$]です。
]

#step(5, [ゾーンの中の波数の数])[
  結晶が、$bold(a)_1$、$bold(a)_2$、$bold(a)_3$の向きにそれぞれ$N_1$、$N_2$、$N_3$~個の単位胞を並べたもので、単位胞の数が$N = N_1 N_2 N_3$だとします。

  #box[第45巻]#sym.wj;#box[第3節]と同じく周期的な境界条件$bold(u)_(bold(R) + N_i bold(a)_i) = bold(u)_(bold(R))$を使うと、$ee^(ii N_i bold(k) dot bold(a)_i) = 1$から$bold(k) dot bold(a)_i = 2 pi m_i slash N_i$（$m_i$は整数）です。$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$なので
  $ bold(k) = m_1 / N_1 bold(b)_1 + m_2 / N_2 bold(b)_2 + m_3 / N_3 bold(b)_3 $
  です。許される波数は、逆格子の単位胞を$N$~個に分けた細かい格子に並び、1~つの点が占める体積は$(2 pi)^3 slash (N V_"c") = (2 pi)^3 slash V$（$V = N V_"c"$は結晶の体積）です。ゾーンの中の点の数は
  $ ((2 pi)^3 slash V_"c") / ((2 pi)^3 slash V) = V / V_"c" = N $
  で、#strong[単位胞の数とちょうど同じ]です。
]

#example("read-4",split:false,title: [面心立方格子のブリルアンゾーン])[
  面心立方格子（1辺$a$）の格子点には、立方体の頂点$a (1, 0, 0)$などと、面の中心$(a slash 2)(0, 1, 1)$などがあります。

  $ee^(ii bold(G) dot bold(R)) = 1$が頂点で成り立つには$bold(G) = (2 pi slash a)(n_1, n_2, n_3)$（$n_i$は整数）で、面の中心でも成り立つには、$pi (n_2 + n_3)$などが$2 pi$の整数倍、つまり$n_1$、$n_2$、$n_3$がすべて奇数か、すべて偶数です（#box[第3節]の定理で現れる反射と同じ）。

  すべて偶数の点は1辺$4 pi slash a$の立方体の頂点に、すべて奇数の点はその中心に並ぶので、逆格子は1辺$4 pi slash a$の体心立方格子です。

  原点にいちばん近いのは$(2 pi slash a)(plus.minus 1, plus.minus 1, plus.minus 1)$の8~個（#h(1.2pt)$abs(bold(G)) = 2 sqrt(3) pi slash a$）、次は$(2 pi slash a)(plus.minus 2, 0, 0)$などの6~個（#h(1.2pt)$abs(bold(G)) = 4 pi slash a$）です。原点と$bold(G)$のブラッグ面$bold(k) dot bold(G) = G^2 slash 2$（ステップ3の$-bold(G)$を$bold(G)$と書いたもの）は、$bold(G) = (2 pi slash a)(1, 1, 1)$では$k_x + k_y + k_z = 3 pi slash a$、$bold(G) = (2 pi slash a)(2, 0, 0)$では$k_x = 2 pi slash a$です。

  ゾーンは、八面体$abs(k_x) + abs(k_y) + abs(k_z) <= 3 pi slash a$の6~つの頂点を、#h(1.2pt)$abs(k_x)$#h(1.2pt)、#h(1.2pt)$abs(k_y)$#h(1.2pt)、#h(1.2pt)$abs(k_z) <= 2 pi slash a$で切り落とした立体で、六角形8#sym.wj;枚と正方形6#sym.wj;枚の面をもつ切頂八面体（せっちょうはちめんたい）です。

  八面体の体積は、底面が$abs(k_y) + abs(k_z) <= 3 pi slash a$の正方形（面積$2 (3 pi slash a)^2$）で高さ$3 pi slash a$の角錐2~つ分で、$(4 slash 3)(3 pi slash a)^3 = 36 pi^3 slash a^3$です。切り落とす角は、頂点$(3 pi slash a, 0, 0)$を頂点とする高さ$pi slash a$の角錐で、底面は$abs(k_y) + abs(k_z) <= pi slash a$の正方形（面積$2 pi^2 slash a^2$）なので、体積は$(1 slash 3)(2 pi^2 slash a^2)(pi slash a) = (2 slash 3) pi^3 slash a^3$です。6~つを引くと
  $ 36 pi^3 / a^3 - 6 times 2 / 3 pi^3 / a^3 = 32 pi^3 / a^3 = 4 ((2 pi) / a)^3 $
  です。面心立方格子の単位胞の体積は$V_"c" = a^3 slash 4$なので、$(2 pi)^3 slash V_"c" = 32 pi^3 slash a^3$で、ステップ4と一致します。ゾーンはこの立体の中にあって体積が等しいので、ほかのブラッグ面が切り落とす部分はありません。

  銅（$a = 0.361$~nm）では、原点から正方形の面の中心（X点）まで$2 pi slash a = 17.4 space "nm"^(-1)$、六角形の面の中心（L点）まで$sqrt(3) pi slash a = 15.1 space "nm"^(-1)$です。
]

#stuck[
  #qa(
    [ゾーンの外の波数には、意味がないのですか。],
    [格子点の上でしか値をもたない波（原子のずれ）では、ゾーンの外の波数は、ゾーンの中のどれかと同じ波なので、新しい波はありません。X線のように、原子のあいだも含めてどこでも値をもつ波では、$bold(k)$と$bold(k) + bold(G)$は別の波で、X線の波数（40.8 $"nm"^(-1)$）がゾーンの外にあってもかまいません。],
  )
]

#misread[
  「ブリルアンゾーンは、結晶の単位胞を、そのまま波数の空間に描いたもの」というのは誤りです。ゾーンは逆格子で決まる領域で、体積は単位胞の体積に反比例します。

  形も同じとは限りません。同じ作り方を実空間の格子に使った領域を、ウィグナー-ザイツ胞（Wigner-Seitz cell）と呼びます。

  面心立方格子では、この胞は12#sym.wj;枚のひし形の面をもつ菱形十二面体（ひしがたじゅうにめんたい）で、ゾーン（#study-ref("read-4")[解説例「面心立方格子のブリルアンゾーン」]の切頂八面体）とは形がちがいます。
]

#summary[格子点の上の波は、波数を$bold(G)$だけずらしても同じで、ゾーンにしまえます。\ ゾーンの境目はブラッグ反射の条件を満たし、中の波数の数は単位胞の数です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  1~次元の格子（間隔$a$）で調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　波数$1.8 pi slash a$と$-0.2 pi slash a$の波で、原子のずれ$ee^(ii k n a)$がすべての$n$で同じになることを確かめなさい。また、波数$3.6 pi slash a$をゾーンの中の波数に直しなさい。],
    [(2)　6~個の原子が輪につながった列（周期的な境界条件）で、ゾーン$-pi slash a < k <= pi slash a$の中の許される波数をすべて書き出し、6~個あることを確かめなさい。],
    [(3)　$k = pi slash a$の波で、原子のずれが1~つおきに逆向きになることと、$k = pi slash a$と$k = -pi slash a$が同じ波であることを示しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  1辺$a$の正方格子で調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ブリルアンゾーンが正方形$abs(k_x), abs(k_y) <= pi slash a$であることを示しなさい（2#sym.wj;番目に近い逆格子点のブラッグ面も調べること）。その面積が$(2 pi)^2 slash V_"c"$（$V_"c" = a^2$）に等しいことを確かめなさい。],
    [(2)　図4.2の第2ゾーンの4~つの三角形を、それぞれ逆格子ベクトルだけずらすと、第1ゾーンをちょうど埋めることを示しなさい。],
    [(3)　波数$bold(k) = (pi slash a)(1, 1 slash 2)$の波がブラッグ反射の条件を満たす逆格子ベクトル$bold(G)$（0でないもの）をすべて求め、反射した波の波数$bold(k) + bold(G)$を求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  立方体の格子で調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　単純立方格子（1辺$a$）のブリルアンゾーンが1辺$2 pi slash a$の立方体であることを示し、原点から面の中心、辺の中点、頂点までの距離を求めなさい。],
    [(2)　体心立方格子（1辺$a$）の逆格子は1辺$4 pi slash a$の面心立方格子です。ゾーンが$abs(k_x) + abs(k_y) <= 2 pi slash a$、#h(1.2pt)$abs(k_y) + abs(k_z) <= 2 pi slash a$、#h(1.2pt)$abs(k_z) + abs(k_x) <= 2 pi slash a$で表されることを示しなさい。また、その体積を、1辺$2 pi slash a$の立方体と、その6~つの面にのる高さ$pi slash a$の角錐の和として求め、$(2 pi)^3 slash V_"c"$（$V_"c" = a^3 slash 2$）に等しいことを確かめなさい。],
    [(3)　銅（面心立方、$a = 0.361$~nm）で、波数の大きさが$sqrt(3) pi slash a$より小さい波は、どの逆格子ベクトルでもブラッグ反射の条件を満たさないことを示しなさい。この条件を波長で書き、#box[第3節]の$(1 1 1)$の格子面の間隔$d$と比べなさい。],
  )
]

#deepdive[
  原点からまっすぐ進み、ブラッグ面をちょうど1#sym.wj;枚横切った先の領域を第2ブリルアンゾーン、2#sym.wj;枚横切った先を第3ブリルアンゾーン、…と呼びます（図4.2の橙が第2ゾーン）。

  どのゾーンも体積は同じで、逆格子ベクトルだけずらした断片を集めると、第1ゾーンをちょうど埋めます（確認問題4.2(2)）。

  ブリルアンは1930~年に、結晶の中を進む電子の波を調べるなかで、この領域を考えました。結晶の中の電子の波も、格子の周期をもつ関数と平面波の積の形に書けて、波数を第1ゾーンにしまえます（#box[第53巻]#sym.wj;#box[第2節]「ブロッホの定理」）。

  ゾーンの境目ではブラッグ反射のために、電子のエネルギーにすき間が開きます（#box[第53巻]#sym.wj;#box[第3節]「バンドギャップ」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([格子点の上の波で、$bold(k)$と$bold(k) + bold(G)$が同じ波を表すことを示し、1~次元の波数をゾーンにしまえる], [ステップ1・2、図4.1、確認問題4.1(1)(3)]),
  ([ブリルアンゾーンを作り、その境目がブラッグ反射の条件を満たすことを示せる], [ステップ2・3、定義、定理、図4.2、式を読む、手が止まりやすいところ、確認問題4.2]),
  ([ゾーンの形と体積を求め、ゾーンの中の波数の数が単位胞の数に等しいことを示せる], [ステップ4・5、#study-ref("read-4")[解説例「面心立方格子のブリルアンゾーン」]、よくある誤解、確認問題4.1(2)・4.3]),
)

#nextsec([第5節　格子振動])[
  ばねでつながった原子の列の振動を、ブリルアンゾーンの中の波数で調べます。2~種類の原子が交互に並ぶと、分散関係が、音の波につながる音響モードと、光と結びつく光学モードの2~本に分かれます。
]
]
