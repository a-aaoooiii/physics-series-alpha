#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 n の先から見下ろした、n に垂直な面。r⊥ と n×r は同じ長さで直交し、θ = 50° 回した先は cosθ r⊥ + sinθ n×r。
//      右 (1, 1, 1) の先から原点を見たところ。3つの基本ベクトルは 120° おきに見え、e_x → e_y → e_z → e_x と移る
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.75
  let th = 50deg
  let P(a, l) = (l * calc.cos(a), l * calc.sin(a))
  circle((0, 0), radius: r, stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  line((r * calc.cos(th), 0), P(th, r), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line((0, r * calc.sin(th)), P(th, r), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  arr((0, 0), (r, 0), color: c.ink, w: 1.2pt)
  arr((0, 0), (0, r), color: c.green, w: 1.2pt)
  arr((0, 0), P(th, r), color: c.blue, w: 1.4pt)
  arc((0, 0), start: 0deg, stop: th, radius: 0.55, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt), mark: (end: "stealth", fill: c.red, scale: 0.35))
  content((0.62, 0.27), anchor: "west", lab(size: 8.5pt, fill: c.red)[$theta$])
  circle((0, 0), radius: 0.1, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  circle((0, 0), radius: 0.03, fill: c.ink, stroke: none)
  content((-0.16, -0.08), anchor: "north-east", lab(size: 8.5pt)[$bold(n)$])
  content((r + 0.08, 0), anchor: "west", lab(size: 8.5pt)[$bold(r)_perp$])
  content((-0.08, r + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.green)[$bold(n) times bold(r)$])
  content((r * calc.cos(th) + 0.08, r * calc.sin(th) + 0.06), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[回した $bold(r)_perp$])
  content((0, -r - 0.22), anchor: "north", lab(size: 8pt)[$bold(n)$ の先から見下ろした図])
  // 右
  let ox = 6.6
  let q = 1.5
  let names = ($bold(e)_x$, $bold(e)_y$, $bold(e)_z$)
  for i in range(3) {
    let a = -150deg + 120deg * i
    let p = P(a, q)
    arr((ox, 0), (ox + p.at(0), p.at(1)), color: c.blue, w: 1.3pt)
    let l = P(a, q + 0.28)
    content((ox + l.at(0), l.at(1)), lab(size: 8.5pt, fill: c.blue)[#names.at(i)])
    arc((ox, 0), start: a + 14deg, stop: a + 106deg, radius: 0.95, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  }
  circle((ox, 0), radius: 0.1, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  circle((ox, 0), radius: 0.03, fill: c.ink, stroke: none)
  content((ox, -r - 0.22), anchor: "north", lab(size: 8pt)[$(1, 1, 1)$ の先から原点を見た図])
})

#solution([2], level: "hatten", title: [2回続けて回すと、どの軸のまわりに何度か], aim: [ベクトルを軸に平行な部分と垂直な部分に分けて、好きな軸のまわりの回転を行列に書くこと。行列の積から、軸と角を読み戻すこと。], fuda: "8-2, 8-7, 8-8, 4-3", back: [第2節の線形変換と行列の積・転置、第7節の「ある向きの部分を引くと直交する残りになる」、第8節の直交行列、第4巻第3節の外積とベクトル三重積])[
  #plan[
    回しても、軸に平行な部分は動きません。動くのは軸に垂直な部分だけで、それは軸に垂直な面の中の、平面の回転です。この2つを $bold(n) times$ の操作 $N$ で書けば、$R$ が $N$ の式になります。

    $N$ は転置すると符号が変わり、$N^2$ は変わらないので、$R - R^upright(T)$ をとると $N$ だけが残り、そこから軸が読めます。角は対角の成分の和から読めます。(2) と (3) は、2つの行列の積を1つ計算して、この読み方を使います。
  ]
  #solve[
    #strong[(1)]　#strong[$bold(r)$ を2つに分ける]。$bold(r)$ の $bold(n)$ の向きの部分を $bold(r)_parallel = (bold(n) dot bold(r)) bold(n)$、残りを $bold(r)_perp = bold(r) - bold(r)_parallel$ とします。$bold(r)_perp$ は $bold(n)$ に垂直です。

    $bold(n) times bold(r)_parallel = bold(0)$ なので、$bold(n) times bold(r) = bold(n) times bold(r)_perp$ です。このベクトルは $bold(n)$ にも $bold(r)_perp$ にも垂直で、大きさは $abs(bold(r)_perp)$ です。向きは、右ねじの決まりから、$bold(r)_perp$ を $bold(n)$ のまわりに $90 degree$ 回した向きです。

    そこで、$bold(n)$ に垂直な面の中で見ると、$bold(r)_perp$ と $bold(n) times bold(r)$ は、長さが同じで直交する2本の矢印です（図1の左）。$bold(r)_perp$ を角 $theta$ だけ回すと $cos theta thin bold(r)_perp + sin theta thin bold(n) times bold(r)$ になります。軸に平行な部分は動かないので、次の式になります。
    $ R bold(r) = bold(r)_parallel + cos theta thin bold(r)_perp + sin theta thin bold(n) times bold(r) $

    #strong[$N$ で書く]。$N bold(r) = bold(n) times bold(r)$ です。$N$ を2回かけたものを、ベクトル三重積の公式と $bold(n) dot bold(n) = 1$ で計算すると
    $ N^2 bold(r) = bold(n) times (bold(n) times bold(r)) = bold(n) (bold(n) dot bold(r)) - bold(r) (bold(n) dot bold(n)) = bold(r)_parallel - bold(r) = -bold(r)_perp $
    です。したがって $bold(r)_perp = -N^2 bold(r)$、$bold(r)_parallel = bold(r) + N^2 bold(r)$ で、上の式に入れると
    $ R bold(r) = bold(r) + N^2 bold(r) - cos theta thin N^2 bold(r) + sin theta thin N bold(r) $
    です。どの $bold(r)$ でも成り立つので、行列の式として次のように書けます。
    $ R = I + sin theta thin N + (1 - cos theta) N^2 $

    #zu([1], fig1, [左：$bold(n)$ に垂直な面の中の回転（$bold(n)$ は手前向き）。右：逆の順番の回転 $(x, y, z) -> (z, x, y)$ を、軸 $(1, 1, 1)$ の先から見たところ。3本の基本ベクトルは $120 degree$ おきに見え、順に次の位置へ移る。])

    #strong[読み戻す]。$bold(n) times bold(r)$ の成分は $(n_2 z - n_3 y, n_3 x - n_1 z, n_1 y - n_2 x)$ なので
    $ N = mat(0, -n_3, n_2; n_3, 0, -n_1; -n_2, n_1, 0) $
    です。行と列を入れかえると、すべての成分の符号が変わります。$N^2$ のほうは、転置しても変わりません。
    $ N^upright(T) = -N, quad (N N)^upright(T) = N^upright(T) N^upright(T) = (-N)(-N) = N^2 $
    そこで、$R$ からその転置を引くと、$I$ と $N^2$ の項が消えて、$N$ の項だけが残ります。
    $ R - R^upright(T) = 2 sin theta thin N $

    対角の成分の和を考えます。$I$ では3、$N$ では0です。$N^2 bold(r) = bold(n) (bold(n) dot bold(r)) - bold(r)$ から、$N^2$ の対角の成分は $n_1^2 - 1$、$n_2^2 - 1$、$n_3^2 - 1$ で、その和は $1 - 3 = -2$ です。したがって、$R$ の対角の成分の和は次のとおりです。
    $ 3 - 2 (1 - cos theta) = 1 + 2 cos theta $

    $R$ の $(i, j)$ 成分を $R_(i j)$ と書きます。$0 < theta < 180 degree$ では、まず対角の成分の和から $cos theta$ が出て、$theta$ が1つに決まります。次に、$sin theta > 0$ なので、$R - R^upright(T)$ の成分を $2 sin theta$ で割れば、軸の向きが出ます。
    $ (n_1, n_2, n_3) = 1 / (2 sin theta) (R_(32) - R_(23), R_(13) - R_(31), R_(21) - R_(12)) $

    #kotae[$R = I + sin theta thin N + (1 - cos theta) N^2$。対角の成分の和は $1 + 2 cos theta$、$R - R^upright(T) = 2 sin theta thin N$。\ はじめの和から $theta$ を、次に $R - R^upright(T)$ の成分を $2 sin theta$ で割って $bold(n)$ を読む。]

    #strong[(2)]　行列の列は、基本ベクトルの行き先です。$x$ 軸のまわりの $90 degree$ では $bold(e)_x$ は動かず、$bold(e)_y$ は $bold(e)_z$ に、$bold(e)_z$ は $-bold(e)_y$ に移ります。$y$ 軸のまわりの $90 degree$ では $bold(e)_z$ は $bold(e)_x$ に、$bold(e)_x$ は $-bold(e)_z$ に移ります。
    $ R_x = mat(1, 0, 0; 0, 0, -1; 0, 1, 0), quad R_y = mat(0, 0, 1; 0, 1, 0; -1, 0, 0) $

    先にする操作が右に来るので、全体は $R_y R_x$ です。
    $ R_y R_x = mat(0, 0, 1; 0, 1, 0; -1, 0, 0) mat(1, 0, 0; 0, 0, -1; 0, 1, 0) = mat(0, 1, 0; 0, 0, -1; -1, 0, 0) $
    対角の成分の和は0なので、$1 + 2 cos theta = 0$、$cos theta = -1 \/ 2$ で、$theta = 120 degree$ です。$2 sin theta = sqrt(3)$ なので、軸の向きは次のとおりです。
    $ bold(n) = 1 / sqrt(3) (0 - (-1), 0 - (-1), 0 - 1) = 1 / sqrt(3) (1, 1, -1) $

    #strong[逆の順番]。$y$ 軸のまわりが先なら、全体は $R_x R_y$ です。
    $ R_x R_y = mat(1, 0, 0; 0, 0, -1; 0, 1, 0) mat(0, 0, 1; 0, 1, 0; -1, 0, 0) = mat(0, 0, 1; 1, 0, 0; 0, 1, 0) $
    対角の成分の和はやはり0で、$theta = 120 degree$ です。軸は $(1 - 0, 1 - 0, 1 - 0) \/ sqrt(3) = (1, 1, 1) \/ sqrt(3)$ に変わります。

    #strong[別の説明]。この行列は、$(x, y, z)$ を $(z, x, y)$ に移します。成分を1つずつずらす操作です。3つの成分が等しいベクトルは動かないので、軸は $(1, 1, 1)$ に平行です。

    3回くり返すと、成分はもとの場所に戻ります。3回で角は $3 theta$ なので、$3 theta$ は $360 degree$ の整数倍です。1回では動くベクトルがあるので、$(1, 1, 1)$ の向きのまわりの角は $120 degree$ か $240 degree$ です。

    $(1, 1, 1)$ の先から原点を見ると、$bold(e)_x$、$bold(e)_y$、$bold(e)_z$ は、この順に反時計回りに $120 degree$ おきに並びます（図1の右）。$bold(e)_x$ は $bold(e)_y$ に移るので、右ねじの向きに $120 degree$ の回転です。

    #kotae[$x$ 軸が先なら、$(1, 1, -1) \/ sqrt(3)$ のまわりの $120 degree$。逆の順番では、角は同じ $120 degree$ で、軸が $(1, 1, 1) \/ sqrt(3)$ に変わる。逆の順番は $(x, y, z)$ を $(z, x, y)$ に移す操作で、$(1, 1, 1)$ が動かず、3回でもとに戻る。]

    #strong[(3)]　#strong[角の関係]。(2) と同じように、2つの行列は次のとおりです。
    $ R_x = mat(1, 0, 0; 0, cos alpha, -sin alpha; 0, sin alpha, cos alpha), quad R_y = mat(cos beta, 0, sin beta; 0, 1, 0; -sin beta, 0, cos beta) $
    全体は $R = R_y R_x$ で、積を計算すると
    $ R = mat(cos beta, sin beta sin alpha, sin beta cos alpha; 0, cos alpha, -sin alpha; -sin beta, cos beta sin alpha, cos beta cos alpha) $
    です。対角の成分の和が $1 + 2 cos theta$ なので
    $ cos beta + cos alpha + cos alpha cos beta = 1 + 2 cos theta $
    です。両辺に1を足すと、左辺は因数分解できます。
    $ (1 + cos alpha)(1 + cos beta) = 2 (1 + cos theta) $

    半分の角で書き直します。2倍角の公式から $1 + cos phi = 2 cos^2 (phi \/ 2)$ なので
    $ 4 cos^2 alpha / 2 cos^2 beta / 2 = 4 cos^2 theta / 2 $
    です。3つの角は0と $180 degree$ のあいだなので、半分の角の $cos$ はどれも正です。平方根をとると、次の関係になります。
    $ cos theta / 2 = cos alpha / 2 cos beta / 2 $

    #strong[小さい角]。角 $phi$ が小さいとき、$phi$ の2次までで $cos(phi \/ 2) approx 1 - phi^2 \/ 8$ です。これを関係の式に入れて、4次の項 $alpha^2 beta^2 \/ 64$ を落とすと、$theta$ が決まります。
    $ 1 - theta^2 / 8 approx (1 - alpha^2 / 8)(1 - beta^2 / 8) approx 1 - (alpha^2 + beta^2) / 8, quad theta approx sqrt(alpha^2 + beta^2) $

    軸の向きは、$R - R^upright(T)$ の成分から読みます。
    $ 2 sin theta thin bold(n) = (sin alpha (1 + cos beta), sin beta (1 + cos alpha), -sin alpha sin beta) $
    $alpha$ と $beta$ が小さいと、右辺は $(2 alpha, 2 beta, -alpha beta)$ に近づきます。3つ目の成分は小さい角どうしの積なので、ほかの2つに比べて、いくらでも小さくなります。したがって、軸は $(alpha, beta, 0)$ の向きに近づきます。

    #strong[矢印で足してよいか]。小さい角の結果は、$x$ 軸の向きの長さ $alpha$ の矢印と、$y$ 軸の向きの長さ $beta$ の矢印を足した $(alpha, beta, 0)$ の、長さと向きそのものです。順番を逆にすると、同じ計算で3つ目の成分の符号だけが変わりますが、その違いも、小さい角どうしの積の大きさしかありません。

    軸が違う大きな回転では、これが成り立ちません。(2) の $90 degree$ と $90 degree$ を矢印で足すと、$(1, 1, 0) \/ sqrt(2)$ のまわりの $90 degree times sqrt(2) approx 127 degree$ になりますが、正しくは $120 degree$ で、軸は $z$ の向きにも傾きます。矢印の足し算は順番によらないのに、回転の結果は順番で変わるからです。軸が同じ2つの回転なら、角を足すだけなので、大きな角でも矢印で足せます。

    #kotae[$cos(theta \/ 2) = cos(alpha \/ 2) cos(beta \/ 2)$。\ 小さい角では $theta approx sqrt(alpha^2 + beta^2)$ で、軸は $(alpha, beta, 0)$ の向きに近づく。\ 矢印で足してよいのは、$alpha beta$ の大きさの差を無視できる小さい回転か、同じ軸の回転。]
  ]
  #verify(
    unit: [$bold(n)$ は単位ベクトルで、成分に単位がありません。$N$ と $R$ の成分にも単位がないので、$R bold(r)$ の単位は $bold(r)$ と同じです。小さい角の式は、両辺とも rad です。],
    limit: [(1) で $bold(n) = (0, 0, 1)$ とすると、$R$ の左上の2行2列は平面の回転行列 $R(theta)$ になり、$z$ 成分は変わりません。(3) で $beta -> 0$ とすると $cos(theta \/ 2) -> cos(alpha \/ 2)$ で $theta -> alpha$、軸は $x$ 軸に近づき、$x$ 軸のまわりの1回の回転に戻ります。],
    number: [(3) の関係に $alpha = beta = 90 degree$ を入れると $cos(theta \/ 2) = 1 \/ 2$、$theta = 120 degree$ で、(2) と一致します。$alpha = beta = 10 degree$ では、正しい角は $14.133 degree$、矢印の長さは $10 degree times sqrt(2) approx 14.142 degree$ で、差は $0.01 degree$ ほどです。また、(2) の行列は $(1, 1, -1)$ を動かさず、列が正規直交（直交行列）なので、回転らしく、長さも角も変えません。],
  )
  #pitfall[
    #slip([「$x$ 軸が先」を、積 $R_x R_y$ と書く], [行列の積は、ベクトルに近い右の行列の操作が先です。], [角はどちらの順番でも $120 degree$ なので、角からは気づけません。1列目（$bold(e)_x$ の行き先）を追います。$bold(e)_x$ は $x$ 軸のまわりでは動かず、次に $y$ 軸のまわりで $-bold(e)_z$ に移るはずです。$R_x R_y$ の1列目は $bold(e)_y$ で、合いません。])
    #slip([$90 degree$ の回転2つを、矢印のように足す], [軸が違う回転を足せるのは、角が小さいときだけです。], [軸が $(1, 1, 0)$ なら、$(1, 1, 0)$ は動かないはずです。(2) の行列をかけると $(1, 0, -1)$ になり、動いてしまいます。])
    #slip([$R - R^upright(T) = 0$ だから、回転していないとする], [$theta = 180 degree$ でも $sin theta = 0$ なので、$R - R^upright(T)$ は0です。], [対角の成分の和を見ます。回転していなければ3、$180 degree$ なら $-1$ です。このとき軸は、$R bold(n) = bold(n)$ を満たす向きとして探します。])
  ]
  #further[
    (3) の角と軸は、半分の角を使うと、次の1つの式にまとまります。
    $ bold(n) tan theta / 2 = (tan alpha / 2, tan beta / 2, -tan alpha / 2 tan beta / 2) $
    逆に、好きな向きへの回転を、決まった軸のまわりの3回の回転に分けて表す方法は、第13巻第6節「オイラー角」で扱います。
  ]
]
