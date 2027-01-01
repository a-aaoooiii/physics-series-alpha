#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：a = (3, 0)、b = (1, 2) の道すじ。青の平行四辺形は (r, s)(0°)、橙は (r, s)(45°)。面積はどちらも 6 cm²
#let fig-ell = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1.0
  let P(u) = (k * (3 * calc.cos(u) + calc.sin(u)), k * 2 * calc.sin(u))
  let par(u, col) = {
    let (p, q) = (P(u), P(u + 90deg))
    line((0, 0), p, (p.at(0) + q.at(0), p.at(1) + q.at(1)), q, close: true, stroke: (paint: col, thickness: 0.7pt, dash: "dashed"))
  }
  line((-3.7, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.35), (0, 3.1), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（cm）])
  content((0, 3.15), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（cm）])
  par(0deg, c.blue)
  par(45deg, c.orange)
  curve(P, 0deg, 360deg, stroke: (paint: c.ink, thickness: 1.2pt))
  arr((0, 0), P(0deg), color: c.blue, w: 1.2pt)
  arr((0, 0), P(90deg), color: c.blue, w: 1.2pt)
  arr((0, 0), P(45deg), color: c.orange, w: 1.2pt)
  arr((0, 0), P(135deg), color: c.orange, w: 1.2pt)
  for i in range(8) { circle(P(45deg * i), radius: 0.055, fill: c.ink, stroke: none) }
  content((P(0deg).at(0) + 0.14, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$0 degree$])
  content((P(45deg).at(0) + 0.14, P(45deg).at(1) + 0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[$45 degree$])
  content((P(90deg).at(0) + 0.1, P(90deg).at(1) - 0.2), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$90 degree$])
  content((P(135deg).at(0) - 0.12, P(135deg).at(1) + 0.12), anchor: "east", lab(size: 8pt, fill: c.orange)[$135 degree$])
  content((-0.1, -0.1), anchor: "north-east", lab[O])
})

#solution([5], level: "hyojun", title: [楕円を回る点の、変わらない2つの量], aim: [運動を「一定の行列」と「時刻で変わる行列」の積に分け、行列式と、回転が長さを変えないことから、時刻によらない量を見つけること。], fuda: "8-2, 8-5, 8-8, 5-5", back: [第2節の行列の積と回転行列、第5節の積の行列式と面積の倍率、第8節の直交行列は長さを変えない、第5巻第5節の面積速度])[
  #plan[
    $bold(r) = bold(a) cos omega t + bold(b) sin omega t$ は、$M$ の列の線形結合です。列に並べる2つのベクトルを、どちらも $bold(a)$ と $bold(b)$ の線形結合で書けば、並べた行列は「$M$ × 係数を並べた行列」になります。時刻で変わるのは、右の行列だけです。

    あとは、右の行列の性質を使います。行列式が時刻によらないことから面積が、回転行列が長さを変えないことから2乗の和が決まります。
  ]
  #solve[
    #strong[(1)]　位置を時刻で微分すると、速度は $bold(v) = -omega bold(a) sin omega t + omega bold(b) cos omega t$ です。$bold(r)$ の係数 $(cos omega t, sin omega t)$ と、$bold(v)$ の係数 $(-omega sin omega t, omega cos omega t)$ を列に並べて、$M$ の右に置きます。
    $ mat(bold(r), bold(v)) = M mat(cos omega t, -omega sin omega t; sin omega t, omega cos omega t) $
    左辺は、$bold(r)$ と $bold(v)$ を縦に書いて、列に並べたものです。右の行列の行列式を計算します。
    $ omega cos^2 omega t + omega sin^2 omega t = omega $
    積の行列式は行列式の積なので
    $ det mat(bold(r), bold(v)) = omega det M $
    です。平面の2つのベクトルでは、$abs(bold(r) times bold(v))$ は、2つを列に並べた行列の行列式の絶対値です。右辺には $t$ が入っていないので、面積速度はどの時刻でも同じです。
    #kotae[面積速度は $omega abs(det M) \/ 2$ で、時刻によらない。]

    #strong[(2)]　点 $(cos omega t, sin omega t)$ は、半径1の円の上を回ります。円が囲む面積は $pi$ です。線形変換 $M$ は、どんな図形の面積も $abs(det M)$ 倍にするので、道すじが囲む面積は $pi abs(det M)$ です。

    1周の時間は $2 pi \/ omega$ です。これに (1) の面積速度をかけると
    $ (2 pi) / omega times (omega abs(det M)) / 2 = pi abs(det M) $
    で、一致します。面積速度は、1秒あたりに掃く面積なので、1周ぶん掃けば、囲む面積になります。
    #kotae[面積は $pi abs(det M)$ で、（1周の時間 $2 pi \/ omega$）×（面積速度）と一致する。]

    #strong[(3)]　$omega (t + pi \/ (2 omega)) = omega t + 90 degree$ です。$cos (omega t + 90 degree) = -sin omega t$、$sin (omega t + 90 degree) = cos omega t$ なので、$bold(s) = -bold(a) sin omega t + bold(b) cos omega t$ です。係数を列に並べると、回転行列が現れます。
    $ mat(bold(r), bold(s)) = M mat(cos omega t, -sin omega t; sin omega t, cos omega t) = M R(omega t) $

    #strong[面積]：回転行列の行列式は1なので、$det mat(delim: "(", bold(r), bold(s)) = det M$ です。平行四辺形の面積は $abs(det M)$ で、時刻によりません。

    #strong[2乗の和]：$abs(bold(r))^2 + abs(bold(s))^2$ は、行列 $M R(omega t)$ の4つの成分の2乗の和です。これを、列ごとではなく、行ごとにまとめます。$M$ の1行目を $(p, q)$ とすると、$M R(omega t)$ の1行目は
    $ (p cos omega t + q sin omega t, space -p sin omega t + q cos omega t) $
    です。これは、ベクトル $(p, q)$ を角 $-omega t$ だけ回したものです。回しても長さは変わらないので、1行目の2乗の和は、いつも $p^2 + q^2$ です。2行目も同じです。

    したがって、4つの成分の2乗の和は、$M$ の4つの成分の2乗の和のままです。$M$ の列は $bold(a)$ と $bold(b)$ なので、次のようになります。右辺に $t$ は入っていません。
    $ abs(bold(r))^2 + abs(bold(s))^2 = abs(bold(a))^2 + abs(bold(b))^2 $
    #kotae[$bold(r)$ と $bold(s)$ を並べた行列は $M R(omega t)$。面積は $abs(det M)$、2乗の和は $abs(bold(a))^2 + abs(bold(b))^2$ で、どちらも時刻によらない。]

    #strong[(4)]　(1) の速度の式と (3) の $bold(s)$ を比べると、$bold(v) = omega bold(s)$ です。$1 \/ 4$ 周先の位置は、いまの速度を $omega$ で割ったものになっています。

    平行四辺形の面積は $abs(bold(r) times bold(s)) = abs(bold(r) times bold(v)) \/ omega$ です。O のまわりの角運動量の大きさは $m abs(bold(r) times bold(v))$ なので、面積の $m omega$ 倍です。面積が変わらないことは、角運動量の保存にあたります。力がいつも O を向いているので、O のまわりのトルクが0だからです。

    2乗の和には、力学的エネルギーが対応します。$m omega^2 = k$ なので、運動エネルギーは $m abs(bold(v))^2 \/ 2 = m omega^2 abs(bold(s))^2 \/ 2 = k abs(bold(s))^2 \/ 2$ です。したがって
    $ 1 / 2 m abs(bold(v))^2 + 1 / 2 k abs(bold(r))^2 = k / 2 (abs(bold(s))^2 + abs(bold(r))^2) $
    です。2乗の和が変わらないことは、力学的エネルギーの保存にあたります。
    #kotae[$bold(v) = omega bold(s)$ なので、面積は角運動量の、2乗の和は力学的エネルギーの保存。]

    #strong[(5)]　$cos 45 degree = sin 45 degree = 1 \/ sqrt(2)$ を使います。
    - $0 degree$：$bold(a) = (3, 0)$
    - $45 degree$：$(bold(a) + bold(b)) \/ sqrt(2) = (4, 2) \/ sqrt(2) approx (2.83, 1.41)$
    - $90 degree$：$bold(b) = (1, 2)$
    - $135 degree$：$(-bold(a) + bold(b)) \/ sqrt(2) = (-2, 2) \/ sqrt(2) approx (-1.41, 1.41)$
    $180 degree$ 進むと、位置の符号が変わります。だから、残りの半周は、この4点を O について折り返した点を通ります。なめらかにつなぐと、図1の斜めの楕円になります。

    $det M = 3 times 2 - 1 times 0 = 6$ なので、道すじが囲む面積は $6 pi approx 18.8 space "cm"^2$、平行四辺形の面積は $6 space "cm"^2$ です。2乗の和は $abs(bold(a))^2 + abs(bold(b))^2 = 9 + 5 = 14 space "cm"^2$ です。
    #kotae[位置は順に $(3, 0)$、$(2.83, 1.41)$、$(1, 2)$、$(-1.41, 1.41)$（cm）。\ 囲む面積は $6 pi approx 18.8$~cm²、平行四辺形は 6 cm²、2乗の和は 14 cm²。]
  ]
  #zu([1], fig-ell, [$bold(a) = (3, 0)$、$bold(b) = (1, 2)$ の道すじ。青の破線は $omega t = 0 degree$、橙の破線は $45 degree$ のときに、$bold(r)$ と $bold(s)$ が作る平行四辺形。形は違うが、面積は同じ。])
  #verify(
    unit: [$det M$ は長さ×長さなので、$pi abs(det M)$ は m²、面積速度 $omega abs(det M) \/ 2$ は m²/s です。$k abs(bold(r))^2 \/ 2$ は N/m × m² = J で、エネルギーになります。],
    limit: [$bold(b)$ を零ベクトルに近づける（静かに離す）と、$det M -> 0$ となり、囲む面積も角運動量も0に近づきます。O に向かってまっすぐ往復する運動になるので、合っています。],
    number: [$45 degree$ の位置で、(5) の値を確かめます。$bold(r) = (4, 2) \/ sqrt(2)$、$bold(s) = (-2, 2) \/ sqrt(2)$ なので、2乗の和は $20 \/ 2 + 8 \/ 2 = 14$、行列式は $(4 times 2 + 2 times 2) \/ 2 = 6$ です。どちらも $0 degree$ のときと同じです。],
  )
  #pitfall[
    #slip([回転行列は長さを変えないので、$abs(bold(r)(t))$ も変わらないと考える], [$R(omega t)$ は $M$ の右からかかっているので、回るのは $M$ の行です。列である $bold(r)$ の長さは変わります。], [数値の例で $abs(bold(r))^2$ を計算すると、$0 degree$ から順に 9、10、5、4 と変わっています。])
    #slip([積の順番を逆にして、$R(omega t) M$ と書く], [$R(omega t) M$ は、$bold(a)$ と $bold(b)$ を、形を保ったまま回す操作です。運動がすべて円になってしまいます。], [$45 degree$ の位置を計算すると、$bold(a)$ を回した $(2.12, 2.12)$ になり、正しい $(2.83, 1.41)$ と合いません。面積と2乗の和は同じ値になるので、そこでは気づけません。])
  ]
  #further[
    2つの変わらない量から、楕円の形が決まります。$bold(r)$ と $bold(s)$ が直交するのは、速度 $bold(v) = omega bold(s)$ が $bold(r)$ に垂直なとき、つまり O からの距離が最大か最小のときです。このとき、2つの大きさは、楕円の長い半径 $A$ と短い半径 $B$ です。だから $A^2 + B^2 = 14$、$A B = 6$ です。$(A + B)^2 = 26$、$(A - B)^2 = 2$ から、$A approx 3.26$~cm、$B approx 1.84$~cm です。楕円の長い向きを計算で見つける方法は、第9巻第5節「2次形式」で扱います。
  ]
]
