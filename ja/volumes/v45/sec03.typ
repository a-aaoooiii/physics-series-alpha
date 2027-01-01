#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：周期的な境界条件の波数の格子（k_z = 0 の断面）。点の間隔は 2π/L、1つの点が (2π/L)² の面積を占める。半径 k の円の中の点を数える。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  let R = 4.3
  circle((0, 0), radius: R * s, fill: c.blue-l, stroke: 0.8pt + c.blue)
  for i in range(-6, 7) {
    for j in range(-6, 7) {
      let inside = i * i + j * j <= R * R
      circle((i * s, j * s), radius: 0.045, fill: if inside { c.blue } else { c.sub }, stroke: none)
    }
  }
  line((-6.6 * s, 0), (6.9 * s, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -6.6 * s), (0, 6.9 * s), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.95 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_x$])
  content((0.1, 6.9 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_y$])
  rect((4.5 * s, -5.5 * s), (5.5 * s, -4.5 * s), stroke: 0.9pt + c.orange)
  content((6.6 * s, -5.0 * s), anchor: "west", lab(size: 7.5pt, fill: c.orange)[1つの点の領域])
  line((4.5 * s, -6.3 * s), (5.5 * s, -6.3 * s), stroke: 0.6pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.3))
  content((5.0 * s, -6.7 * s), anchor: "north", lab(size: 7.5pt, fill: c.orange)[$2 pi slash L$])
  line((0, 0), (R * s * calc.cos(35deg), R * s * calc.sin(35deg)), stroke: 0.8pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((0.55 * R * s * calc.cos(35deg) - 0.05, 0.55 * R * s * calc.sin(35deg) + 0.08), anchor: "south-east", lab(size: 8pt)[$k$])
})

// 図3.2：立方体の箱の状態（正の整数の組）を、s = n_x² + n_y² + n_z² の幅 40 ごとに数えた数（棒）と、状態密度から出る (π/4)√s × 40（曲線）。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dh = ((0, 40, 87), (40, 80, 197), (80, 120, 265), (120, 160, 322), (160, 200, 376), (200, 240, 423), (240, 280, 457), (280, 320, 493), (320, 360, 528), (360, 400, 571), (400, 440, 595), (440, 480, 621), (480, 520, 664), (520, 560, 693), (560, 600, 700), (600, 640, 735), (640, 680, 760), (680, 720, 783), (720, 760, 813), (760, 800, 814), (800, 840, 852), (840, 880, 880), (880, 920, 897), (920, 960, 909), (960, 1000, 952), (1000, 1040, 942), (1040, 1080, 999), (1080, 1120, 976), (1120, 1160, 999), (1160, 1200, 1053), (1200, 1240, 1057), (1240, 1280, 1074), (1280, 1320, 1059), (1320, 1360, 1099), (1360, 1400, 1137), (1400, 1440, 1119), (1440, 1480, 1177), (1480, 1520, 1170), (1520, 1560, 1185), (1560, 1600, 1183))
  let dg = ((0, 0.0), (20, 140.5), (40, 198.7), (60, 243.3), (80, 281.0), (100, 314.2), (120, 344.1), (140, 371.7), (160, 397.4), (180, 421.5), (200, 444.3), (220, 466.0), (240, 486.7), (260, 506.6), (280, 525.7), (300, 544.1), (320, 562.0), (340, 579.3), (360, 596.1), (380, 612.4), (400, 628.3), (420, 643.8), (440, 659.0), (460, 673.8), (480, 688.3), (500, 702.5), (520, 716.4), (540, 730.0), (560, 743.4), (580, 756.6), (600, 769.5), (620, 782.3), (640, 794.8), (660, 807.1), (680, 819.2), (700, 831.2), (720, 843.0), (740, 854.6), (760, 866.1), (780, 877.4), (800, 888.6), (820, 899.6), (840, 910.5), (860, 921.3), (880, 931.9), (900, 942.5), (920, 952.9), (940, 963.2), (960, 973.4), (980, 983.5), (1000, 993.5), (1020, 1003.3), (1040, 1013.1), (1060, 1022.8), (1080, 1032.4), (1100, 1041.9), (1120, 1051.4), (1140, 1060.7), (1160, 1070.0), (1180, 1079.2), (1200, 1088.3), (1220, 1097.3), (1240, 1106.3), (1260, 1115.2), (1280, 1124.0), (1300, 1132.7), (1320, 1141.4), (1340, 1150.0), (1360, 1158.6), (1380, 1167.0), (1400, 1175.5), (1420, 1183.8), (1440, 1192.2), (1460, 1200.4), (1480, 1208.6), (1500, 1216.7), (1520, 1224.8), (1540, 1232.8), (1560, 1240.8), (1580, 1248.8), (1600, 1256.6))
  let sx = 0.0055
  let sy = 0.0026
  let P(x, y) = (x * sx, y * sy)
  for (a, b, n) in dh {
    rect(P(a, 0), P(b, n), fill: c.blue-l, stroke: 0.4pt + c.blue)
  }
  line(..dg.map(((a, b)) => P(a, b)), stroke: 1.3pt + c.orange)
  line(P(0, 0), P(1700, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 1400), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(1710, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$epsilon slash epsilon_1$])
  content((0.1, 1400 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[状態の数（幅40ごと）])
  for x in (400, 800, 1200, 1600) {
    line(P(x, 0), (x * sx, -0.08), stroke: 0.5pt + c.sub)
    content((x * sx, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#str(x)])
  }
  for (y, t) in ((500, "500"), (1000, "1000")) {
    line(P(0, y), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  content(P(900, 1150), anchor: "south", lab(size: 8pt, fill: c.orange)[$g(epsilon) prop sqrt(epsilon)$])
})

#opener(no: 3, title: [自由粒子の状態密度], subtitle: [状態を波数の空間で数え、和を積分にかえる])

#goals(time: [70〜90分],
  [周期的な境界条件で、箱の中の自由な粒子の状態を波数の空間の格子点として数えられる],
  [3~次元の#strong[自由粒子の状態密度] $g(epsilon) prop sqrt(epsilon)$を、スピンの数もこめて導ける],
  [状態についての和を、状態密度の積分にかえて計算でき、光子や低い次元の状態密度も求められる],
)

#prereq[#box[第2節]（2~つの分布）、#box[第41巻]#box[第1節]（3~次元の箱、状態の数）、#box[第44巻]#box[第2節]（状態密度）、#box[第27巻]#box[第7節]（3~次元のフーリエ変換）、#box[第5巻]#box[第7節]（球座標）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]で、1~つの状態の占有数の平均がわかりました。粒子の数やエネルギーを求めるには、それをすべての1~粒子の状態について足します。

箱が大きいと、状態はとても細かい間隔で並ぶので、和を積分にかえられます。そのとき必要になるのが、エネルギーごとの状態の数（状態密度）です。

この節で求める状態密度は、金属の電子（#box[第4・5節]）、白色矮星（#box[第6節]）、ボース-アインシュタイン凝縮（#box[第7節]）、黒体放射（#box[第8節]）のすべてで使います。

#recall(src: [#box[第41巻]#box[第1節]、#box[第44巻]#box[第2節]、#box[第27巻]#box[第7節]、#box[第5巻]#box[第7節]])[
  - 3~次元の箱（#box[第41巻]#box[第1節]）：辺$L$の立方体の箱（壁で$phi = 0$）で、エネルギーが$E$以下の状態の数は、$epsilon_1 = pi^2 ℏ^2 slash (2 m L^2)$として$N(E) approx (pi slash 6) (E slash epsilon_1)^(3 slash 2)$です。これは、相空間の体積$L^3 times 4 pi p^3 slash 3$（$p = sqrt(2 m E)$）を$h^3$で割った数です。
  - 状態密度（#box[第44巻]#box[第2節]）：エネルギーが$E$と$E + dif E$のあいだにある状態の数が$rho(E) dif E$です。
  - 平面波と波数の積分（#box[第27巻]#box[第7節]）：平面波は$ee^(ii bold(k) dot bold(r))$で、波数の空間の積分は$integral dif^3 k slash (2 pi)^3$の形で現れます。
  - 球座標（#box[第5巻]#box[第7節]）：向きによらない関数の積分では、$dif^3 k = 4 pi k^2 dif k$です。
]

#part[波数の空間で数える]

#step(1, [周期的な境界条件])[
  大きな箱の中の粒子の性質は、壁のくわしい形によりません。そこで、計算しやすい周期的な境界条件（periodic boundary condition）$phi(x + L, y, z) = phi(x, y, z)$（$y$、$z$も同じ）を使います。

  解は平面波$phi = ee^(ii bold(k) dot bold(r)) slash sqrt(V)$（$V = L^3$）で、$ee^(ii k_x L) = 1$などから
  $ bold(k) = (2 pi) / L (n_x, n_y, n_z), quad n_x, n_y, n_z = 0, plus.minus 1, plus.minus 2, dots $
  です。波数の空間で、状態は間隔が$2 pi slash L$の格子点に並びます。1~つの点が占める体積は、$(2 pi slash L)^3 = (2 pi)^3 slash V$です（図3.1）。
]

#zu("3.1", fig31, [周期的な境界条件の波数の格子（$k_z = 0$の断面）。点の間隔は$2 pi slash L$で、1~つの点が$(2 pi slash L)^2$の正方形（3~次元では立方体）を占める。半径$k$の円（球）の中の点の数を、面積（体積）で数える。])

#step(2, [半径$k$の球の中の状態])[
  $L$が大きいと、半径$k$の球の中の格子点の数は、球の体積を1~つの点の体積で割った数です。1~つの波数に、スピンの向きなどの数$g_s$~個の状態があるとすると（電子では$g_s = 2$）
  $ N(k) = g_s (4 pi k^3 slash 3) / ((2 pi)^3 slash V) = g_s (V k^3) / (6 pi^2) $
  です。壁のある箱（#box[第41巻]#box[第1節]）の$(pi slash 6) (E slash epsilon_1)^(3 slash 2)$に、$E = ℏ^2 k^2 slash (2 m)$を入れても$V k^3 slash (6 pi^2)$になり、境界条件によらず同じです。
]

#step(3, [エネルギーで数える])[
  $epsilon = ℏ^2 k^2 slash (2 m)$から$k = sqrt(2 m epsilon) slash ℏ$なので
  $ N(epsilon) = g_s V / (6 pi^2) ((2 m epsilon) / ℏ^2)^(3 slash 2) $
  です。これを$epsilon$で微分すると、$upright(d) epsilon^(3 slash 2) slash upright(d) epsilon = (3 slash 2) epsilon^(1 slash 2)$から、次の状態密度になります。
]

#definition(title: [定義　自由粒子の状態密度])[
  体積$V$の箱の中の、質量$m$の自由な粒子の、1~粒子の状態のエネルギーごとの数
  $ g(epsilon) = (upright(d) N) / (upright(d) epsilon) = g_s V / (4 pi^2) ((2 m) / ℏ^2)^(3 slash 2) sqrt(epsilon) $
  を、#strong[自由粒子の状態密度]（density of states of free particles）と呼びます。

  $g_s$はスピンの向きなどの数です。$g(epsilon) dif epsilon$が$epsilon$と$epsilon + dif epsilon$のあいだの状態の数で、#box[第44巻]#box[第2節]の状態密度$rho(E)$と同じものです（#box[第44巻]#box[第2節]の確認問題2.2(1)は$g_s = 1$のときです）。
]

#readeq[
  - #strong[意味]：状態の数は$epsilon^(3 slash 2)$で増えるので、状態密度は$sqrt(epsilon)$に比例します。高いエネルギーほど、同じ幅に多くの状態があります（図3.2）。
  - #strong[単位]：$2 m slash ℏ^2$の単位は#box[1/(J·m²)]なので、$(2 m slash ℏ^2)^(3 slash 2) sqrt(epsilon)$の単位は#box[1/(J·m³)]で、$V$をかけると#box[1/J]です。状態の数をエネルギーで割った単位で合っています。
  - #strong[確かめ]：$p = sqrt(2 m epsilon)$とすると、$g(epsilon) dif epsilon$は$g_s V 4 pi p^2 dif p slash h^3$に等しく、相空間の体積を$h^3$で割った数です（確認問題3.1）。
]

#zu("3.2", fig32, [壁のある立方体の箱（#box[第41巻]#box[第1節]）の状態を、$s = n_x^2 + n_y^2 + n_z^2$（$epsilon slash epsilon_1$）の幅40ごとに数えた数（棒）と、状態密度から出る値（曲線）。棒は面の層の分（幅40ごとに約47）だけ曲線より低いが、$epsilon slash epsilon_1$が大きいところほど、曲線との比が1に近づく。])

#part[和を積分にかえる]

#step(4, [状態についての和])[
  状態の間隔は、状態密度の逆数$1 slash g(epsilon)$です。占有数の平均のように、なめらかに変わる関数$F(epsilon)$をすべての状態について足すと、間隔の中では$F$はほとんど変わらないので
  $ sum_j F(epsilon_j) approx integral_0^infinity F(epsilon) g(epsilon) dif epsilon $
  です。粒子の数とエネルギーは、分布$f(epsilon)$（$f_"F"$か$f_"B"$）を使って
  $ N = integral_0^infinity g(epsilon) f(epsilon) dif epsilon, quad E = integral_0^infinity epsilon g(epsilon) f(epsilon) dif epsilon $
  となります。
]

#example("read-3",split:false,title: [1~cm³の箱の中の電子の状態])[
  体積$V = 1.0 times 10^(-6)$~m³で、エネルギーが1.0~eV以下の電子（$g_s = 2$）の状態の数を求めます。$k = sqrt(2 m epsilon) slash ℏ$は
  $ k = sqrt(2 times 9.11 times 10^(-31) times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 5.12 times 10^9 space "m"^(-1) $
  なので、状態の数は
  $ N = (2 V k^3) / (6 pi^2) approx 4.53 times 10^21 $
  です。銅の中を自由に動く電子は、1~cm³に$8.5 times 10^22$~個あります。$N prop epsilon^(3 slash 2)$なので、低い状態から詰めると、$(8.5 times 10^22 slash (4.53 times 10^21))^(2 slash 3) approx 7$~eVほどまで埋まります（#box[第4節]）。
]

#step(5, [光子の状態密度])[
  状態密度は、エネルギーと波数の関係によって形が変わります。半径$k$と$k + dif k$の球殻の中の状態は、ステップ2から$g_s V k^2 dif k slash (2 pi^2)$です。

  光子では$omega = c k$で、偏光の向きが2~つ（$g_s = 2$）あるので、角振動数が$omega$と$omega + dif omega$のあいだの状態（電磁波の基準振動）の数は
  $ g(omega) dif omega = 2 V k^2 / (2 pi^2) (dif omega) / c = V / (pi^2 c^3) omega^2 dif omega $
  です。黒体放射（#box[第8節]）で使います。
]

#stuck[
  #qa(
    [壁のある箱で数えるのと、周期的な境界条件で数えるのとで、ちがいはないのですか。],
    [壁のある箱では、$k$の成分が正の値だけで、格子の間隔が$pi slash L$です。点1~つの体積は$(pi slash L)^3$と小さいかわりに、球の$1 slash 8$だけを数えるので、数は同じになります。ちがいは、球の$1 slash 8$から座標の面に沿った薄い層を引く小さな補正（#box[第41巻]#box[第1節]の面の層。図3.2で棒が曲線より少し低いのはこのため）だけで、大きな箱では無視できます。],
  )
]

#misread[
  「状態密度は、どの次元でもエネルギーとともに増える」は誤りです。3~次元では$sqrt(epsilon)$に比例しますが、2~次元では$epsilon$によらない一定の値、1~次元では$1 slash sqrt(epsilon)$に比例して減ります（確認問題3.1）。

  電子の波長ほどまで薄い膜や細い線（#box[第41巻]#box[第1節]）では、電子の性質がふつうの金属と変わることがあり、その理由の1~つがこれです。
]

#summary[体積$V$の箱の中で、波数の格子点は$(2 pi)^3 slash V$の体積ごとに1~つあります。\ 自由粒子の状態密度は$g(epsilon) = g_s (V slash (4 pi^2)) (2 m slash ℏ^2)^(3 slash 2) sqrt(epsilon)$です。]

#exercise("E3-0", [状態を2等分する境目],kind:[例題])[
大きな立方体の箱に入った非相対論的な自由粒子を考えます。エネルギーが0から$E$までの状態を数の等しい2群に分けます。

低いほうから数えて半分に達するエネルギーを求めてください。同じ箱で、角振動数が0から$Omega$までの光の状態を同様に分けると、境目はどこですか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  いろいろな状態密度を求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$g(epsilon) dif epsilon$が、$g_s V 4 pi p^2 dif p slash h^3$（$p = sqrt(2 m epsilon)$）に等しいことを確かめなさい。],
    [(2)　面積$A$の2~次元の箱で、周期的な境界条件のもとで、$g(epsilon) = g_s A m slash (2 pi ℏ^2)$を示しなさい。],
    [(3)　長さ$L$の1~次元の箱で、$g(epsilon) = (g_s L slash (pi ℏ)) sqrt(m slash (2 epsilon))$を示しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  1~cm³の箱の中の電子（$g_s = 2$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1.0~eV以下の状態が$4.53 times 10^21$個あるとして、5.0~eV以下の状態の数と、5.0~eVでの状態密度（1~eVあたりの数）を求めなさい。],
    [(2)　5.0~eVのあたりの状態の間隔をeVで求め、$k_"B" T approx 0.025$~eVとくらべなさい。],
    [(3)　銅の電子の数をもう1~桁詳しく$8.47 times 10^22$~個として、低い状態から詰めたときのいちばん上の状態のエネルギーを、有効数字2~桁で求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  光子の状態を数えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　体積$V$の中で、角振動数が$omega$以下の光子の状態の数が$V omega^3 slash (3 pi^2 c^3)$になることを示しなさい。],
    [(2)　(1)の数を波長で書き換えると、波長$lambda$以上の状態の数は$8 pi V slash (3 lambda^3)$です。1~cm³の中で、波長400~nmから700~nmのあいだにある状態の数を求めなさい。],
    [(3)　(2)の数を、1~cm³の空気の中の分子の数（約$2.5 times 10^19$~個）とくらべなさい。],
  )
]

#deepdive[
  結晶の中の電子では、エネルギーと波数の関係が自由な粒子と変わり、状態密度はもっと複雑な形になり、状態のないエネルギーのすきまもできます。

  電子がちょうどすきまの下まで埋まるか、とちゅうまでしか埋まらないかで、金属と絶縁体が分かれます（#box[第53巻]#box[第5節]「金属と絶縁体」）。

  波数の格子の考えは、結晶の格子振動の状態を数えるときにも使います（#box[第11節]）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([周期的な境界条件で、状態を波数の格子点として数えられる], [ステップ1・2、図3.1、手が止まりやすいところ、確認問題3.1(2)(3)]),
  ([3~次元の自由粒子の状態密度を、スピンの数もこめて導ける], [ステップ3、定義、式を読む、図3.2、#study-ref("read-3")[解説例「1~cm³の箱の中の電子の状態」]、確認問題3.1(1)・3.2]),
  ([和を状態密度の積分にかえ、光子や低い次元の状態密度も求められる], [ステップ4・5、よくある誤解、確認問題3.1(2)(3)・3.3]),
)

#nextsec([第4節　縮退フェルミ気体])[
  温度0のフェルミ粒子は、低い状態から1~つずつ埋まります。埋まったいちばん上のエネルギー（フェルミエネルギー）を、粒子の数と状態密度から求め、金属の電子では、それが室温の熱のエネルギーよりずっと大きいことを見ます。
]
]
