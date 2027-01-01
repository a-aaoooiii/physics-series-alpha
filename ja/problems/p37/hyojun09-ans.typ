#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ランダウ理論（2a0Tc = 1、4b = 1 の単位）。左：h = t m + m³ を t = ±0.04, ±0.16 で。右：M = m/|t|^(1/2)、H = h/|t|^(3/2) で、H = ±M + M³
#let fig-coll = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左：横 h（0〜0.12）、縦 m（0〜0.62）
  let ax = 30.0
  let ay = 5.2
  line((0, 0), (0.128 * ax, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 0.63 * ay), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.128 * ax + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$])
  content((0, 0.63 * ay + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$m$])
  content((-0.1, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  let hm(t, m) = t * m + m * m * m
  let dr(t, m0, m1, col, dash) = curve(m => (hm(t, m) * ax, m * ay), m0, m1, stroke: (paint: col, thickness: 1.2pt, dash: dash))
  dr(-0.16, 0.4, 0.6, c.blue, "solid")
  dr(-0.04, 0.2, 0.5202, c.blue, "dashed")
  dr(0.04, 0, 0.4662, c.orange, "dashed")
  dr(0.16, 0, 0.3872, c.orange, "solid")
  content((0.122 * ax, 0.597 * ay), anchor: "west", lab(size: 8pt, fill: c.blue)[$t = -0.16$])
  content((0.122 * ax, 0.523 * ay), anchor: "west", lab(size: 8pt, fill: c.blue)[$t = -0.04$])
  content((0.122 * ax, 0.462 * ay), anchor: "west", lab(size: 8pt, fill: c.orange)[$t = +0.04$])
  content((0.122 * ax, 0.387 * ay), anchor: "west", lab(size: 8pt, fill: c.orange)[$t = +0.16$])
  // 右：横 H（0〜3）、縦 M（0〜1.75）
  let ox = 6.9
  let bx = 1.15
  let by = 1.8
  line((ox, 0), (ox + 3.2 * bx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, 0), (ox, 1.82 * by), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.2 * bx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$H$])
  content((ox, 1.82 * by + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$M$])
  content((ox - 0.1, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  curve(m => (ox + (m * m * m - m) * bx, m * by), 1, 1.6717, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(m => (ox + (m * m * m + m) * bx, m * by), 0, 1.2134, stroke: (paint: c.orange, thickness: 1.4pt))
  // 点：左の4本の曲線から取った値を移したもの（丸＝|t| = 0.16、四角＝|t| = 0.04）
  for m in (1.0, 1.25, 1.5) { circle((ox + (m * m * m - m) * bx, m * by), radius: 0.075, fill: c.blue, stroke: none) }
  for m in (1.12, 1.38, 1.6) { rect((ox + (m * m * m - m) * bx - 0.07, m * by - 0.07), (ox + (m * m * m - m) * bx + 0.07, m * by + 0.07), fill: white, stroke: 0.9pt + c.blue) }
  for m in (0.25, 0.7, 1.05) { circle((ox + (m * m * m + m) * bx, m * by), radius: 0.075, fill: c.orange, stroke: none) }
  for m in (0.45, 0.9, 1.17) { rect((ox + (m * m * m + m) * bx - 0.07, m * by - 0.07), (ox + (m * m * m + m) * bx + 0.07, m * by + 0.07), fill: white, stroke: 0.9pt + c.orange) }
  content((ox + 1.5 * bx, 1.62 * by), anchor: "south", lab(size: 8pt, fill: c.blue)[$t < 0$])
  content((ox + 2.0 * bx, 0.8 * by), anchor: "north", lab(size: 8pt, fill: c.orange)[$t > 0$])
  arr((5.45, 0.9), (6.35, 0.9), color: c.sub, w: 1.0pt)
  content((5.9, 1.0), anchor: "south", lab(size: 8pt, fill: c.sub)[目盛りを\ 取りかえる])
})

#solution([9], level: "hyojun", title: [ばらばらのデータを、曲線に重ねる], aim: [変数を $abs(t)$ のべきで割って、温度の違うデータを重ねること。重なるという1つの仮定から、臨界指数のあいだの関係を導くこと。], fuda: "37-7, 37-9", back: [第7節の最小の条件と秩序変数・磁化率、第9節の臨界指数の定義とスケーリング関係])[
  #plan[
    (1) では、最小の条件の式を $abs(t)^(3 \/ 2)$ で割ると、$t$ が $M$ と $H$ の中にすべて入ります。

    (2) は、その見方を一般の臨界点に広げたものです。$h$ で微分するたびに、$h \/ abs(t)^Delta$ の中から $1 \/ abs(t)^Delta$ が1つずつ出ます。$h = 0$ では $Phi$ の部分がただの数になるので、前に出た $abs(t)$ のべきが、そのまま臨界指数です。
  ]
  #solve[
    #strong[(1)]　$f$ を $m$ で微分して0とおくと、$2 a_0 T_upright(c) t m + 4 b m^3 = h$ です。両辺を $abs(t)^(3 \/ 2)$ で割ります。$m^3 \/ abs(t)^(3 \/ 2) = M^3$ で、$t m \/ abs(t)^(3 \/ 2) = (t \/ abs(t)) M$ です。$t \/ abs(t)$ は、$t > 0$ で $+1$、$t < 0$ で $-1$ なので
    $ 2 a_0 T_upright(c) M + 4 b M^3 = H quad (t > 0), quad -2 a_0 T_upright(c) M + 4 b M^3 = H quad (t < 0) $
    です。どちらの式にも $t$ が残っていません。どの温度のデータも、この2本の曲線のどちらかに乗ります（図1）。

    $H = 0$ とすると、$t > 0$ の式では $M = 0$ だけです。$T_upright(c)$ より上では、磁場がなければ秩序変数は0です。$t < 0$ の式では、$M = 0$ のほかに $M^2 = a_0 T_upright(c) \/ (2 b)$ が出て、こちらが実現します。もとの変数にもどすと $m_0 = sqrt(a_0 T_upright(c) \/ (2 b)) (-t)^(1 \/ 2)$ で、自発磁化です。
    #kotae[$plus.minus 2 a_0 T_upright(c) M + 4 b M^3 = H$（$+$ は $t > 0$、$-$ は $t < 0$）。$H = 0$ では、$t > 0$ で $M = 0$、$t < 0$ で自発磁化 $M = sqrt(a_0 T_upright(c) \/ (2 b))$。]
    #zu([1], fig-coll, [ランダウ理論の秩序変数（単位を選んで $2 a_0 T_upright(c) = 4 b = 1$ とした）。左の4つの温度の曲線は、$M$ と $H$ で描くと、右の2本に重なる。丸は $abs(t) = 0.16$、四角は $0.04$ のデータ。])

    #strong[(2)]　$x = h \/ abs(t)^Delta$ とおきます。$h$ で微分すると、合成関数の微分で $partial x \/ partial h = abs(t)^(-Delta)$ がかかります。
    $ m = -(partial f_"変") / (partial h) = -abs(t)^(2 - alpha - Delta) Phi'_plus.minus (x), quad chi = (partial m) / (partial h) = -abs(t)^(2 - alpha - 2 Delta) Phi''_plus.minus (x) $
    $h = 0$ では $x = 0$ なので、$Phi'$ と $Phi''$ はただの数です。$t < 0$ の $m$ が $(-t)^beta$、$chi$ が $abs(t)^(-gamma)$ に比例することと比べると、2つの指数が決まります。
    $ beta = 2 - alpha - Delta, quad gamma = 2 Delta - 2 + alpha $

    次に、$h$ を決めて $t -> 0$ とします。$x$ は限りなく大きくなります。$x$ の定義から $abs(t)^Delta = h \/ x$、つまり $abs(t)^beta = h^(beta \/ Delta) x^(-beta \/ Delta)$ です。これを $m$ の式に入れます。
    $ m = -abs(t)^beta Phi'_plus.minus (x) = h^(beta \/ Delta) [-x^(-beta \/ Delta) Phi'_plus.minus (x)] $
    $m$ が0でない有限の値になるのは、角かっこの中が、$x -> infinity$ で0でない一定の値に近づくときです。この値は $h$ によらないので、$m prop h^(beta \/ Delta)$ です。$delta$ の定義 $m prop h^(1 \/ delta)$ と比べます。
    $ 1 / delta = beta / Delta quad "より" quad delta = Delta / beta $

    2つの関係を導きます。$2 beta + gamma$ を作ると、$Delta$ が消えます。
    $ 2 beta + gamma = 2 (2 - alpha - Delta) + (2 Delta - 2 + alpha) = 2 - alpha $
    移項して、$alpha + 2 beta + gamma = 2$ です。また、$gamma = Delta - (2 - alpha - Delta) = Delta - beta$ です。$Delta = beta delta$ を入れると
    $ gamma = beta delta - beta = beta (delta - 1) $
    です。4つの指数は、$alpha$ と $Delta$ の2つだけで決まっています。
    #kotae[$beta = 2 - alpha - Delta$、$gamma = 2 Delta - 2 + alpha$、$delta = Delta \/ beta$。\ $Delta$ を消すと、$alpha + 2 beta + gamma = 2$ と $gamma = beta (delta - 1)$。]

    #strong[(3)]　(2) から $m \/ abs(t)^beta$ は、$h \/ abs(t)^Delta$ だけで決まります。$Delta = beta delta = 0.326 times 4.79 approx 1.56$ です。

    同じ点に重なるのは、$h \/ t^Delta$ が等しいときです。$t$ が 0.020 から 0.0050 へ $1 \/ 4$ になるので、$h$ は
    $ (1 / 4)^(1.56) = 1 / 8.7 approx 0.115 $
    倍です。このとき $m \/ t^beta$ も等しいので、$m$ は次のとおりです。
    $ m = 0.30 times (1 / 4)^(0.326) = 0.30 / 1.57 approx 0.19 $

    2つの変数 $t$、$h$ の関数だった $m$ が、目盛りを取りかえると、1つの変数の関数になっています。だから、ある温度で曲線の一部を測れば、ほかの温度の、それに重なる部分がすべてわかります。$T_upright(c)$ にごく近くて測りにくい温度の値も、少し離れた温度のデータから言えます。
    #kotae[$0.115 h_1$ のときで、$m approx 0.19$。\ $m \/ abs(t)^beta$ が $h \/ abs(t)^Delta$ だけの関数なので、1つの温度のデータが、ほかの温度の曲線も決めるから。]
  ]
  #verify(
    unit: [$t$ と $m$ は単位のない数で、$h$、$a_0 T_upright(c)$、$b$ はエネルギーです。(1) の2つの式は、どの項もエネルギーでそろっています。],
    limit: [ランダウ理論の指数を入れると、(2) は (1) にもどります。$alpha = 0$、$beta = 1 \/ 2$ から $Delta = 3 \/ 2$ で、$gamma = 1$、$delta = 3$ です。(1) の $H$ の割り方 $abs(t)^(3 \/ 2)$ と同じです。],
    number: [2次元イジング模型の厳密な値 $alpha = 0$、$beta = 1 \/ 8$ では、$Delta = 2 - 1 \/ 8 = 15 \/ 8$ です。ここから $gamma = 7 \/ 4$、$delta = 15$ となり、知られている値と一致します。],
  )
  #pitfall[
    #slip([(2) で、$h$ で微分したときの $abs(t)^(-Delta)$ を忘れ、$beta = 2 - alpha$ とする], [$Phi$ の中身は $h$ ではなく $h \/ abs(t)^Delta$ です。], [平均場近似の値を入れると、$beta = 2$ となり、$1 \/ 2$ と合いません。$chi$ まで忘れると、$m$ と $chi$ が同じべきになります。])
    #slip([(2) で、$t -> 0$ のとき $abs(t)^beta -> 0$ だから $m -> 0$ とする], [$x = h \/ abs(t)^Delta$ が限りなく大きくなり、$Phi'$ も大きくなります。], [$T_upright(c)$ でも、磁場をかければ $m$ は0ではありません。(1) の $4 b m^3 = h$ から確かめられます。])
    #slip([(3) で、ランダウ理論の $Delta = 3 \/ 2$ と $beta = 1 \/ 2$ を使う], [この磁石の指数は、3次元イジング模型の値です。], [$h$ は $1 \/ 8 = 0.125$ 倍と近い値になり、気づきにくい誤りです。$m$ は $0.15$ となり、正しい 0.19 より2割ほど小さく出ます。])
  ]
  #further[
    指数がわかっていないときは、逆に使います。$beta$ と $Delta$ をいろいろに変えて、データがいちばんよく1本に重なる組を選ぶと、2つの指数が同時に決まります。なぜこの形に書けるのかは、相関長だけが大切な長さになるという見方から説明されます。
  ]
]
