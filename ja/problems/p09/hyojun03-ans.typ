#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左は (2) の主軸（30° と 120°）と、x の向きにずらしたときの力（(−5/4, −√3/4) の向き。x 軸から 19.1° 傾く）。
// 右は (4)：硬い主軸（30° に仮に描いた直線）を 120° 回すと、別の直線になる
#let fig-axes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ln(ox, a, L, st) = line((ox - L * calc.cos(a), -L * calc.sin(a)), (ox + L * calc.cos(a), L * calc.sin(a)), stroke: st)
  // 左
  line((-1.7, 0), (2.3, 0), stroke: (paint: c.line, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6), (0, 1.9), stroke: (paint: c.line, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for a in (0deg, 60deg) { line((0, 0), (1.45 * calc.cos(a), 1.45 * calc.sin(a)), stroke: (paint: c.sub, thickness: 2.2pt)) }
  content((1.5 * calc.cos(60deg), 1.5 * calc.sin(60deg)), anchor: "south-west", lab(size: 8pt, fill: c.sub)[ばね])
  ln(0, 30deg, 1.75, (paint: c.red, thickness: 1.2pt))
  ln(0, 120deg, 1.75, (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content((1.8 * calc.cos(30deg), 1.8 * calc.sin(30deg)), anchor: "west", lab(size: 8pt, fill: c.red)[$30 degree$：硬い（$3 k \/ 2$）])
  content((1.8 * calc.cos(120deg), 1.8 * calc.sin(120deg)), anchor: "east", lab(size: 8pt, fill: c.green)[$120 degree$：柔らかい（$k \/ 2$）])
  // ずれ (0.95, 0) の点と、そこでの力
  circle((0.95, 0), radius: 0.09, fill: c.blue, stroke: none)
  let th = 180deg + 19.107deg
  arr((0.95, 0), (0.95 + 1.3 * calc.cos(th), 1.3 * calc.sin(th)), color: c.orange, w: 1.4pt)
  content((-0.42, -0.5), anchor: "north", lab(size: 8pt, fill: c.orange)[力])
  // 右
  let ox = 7.4
  circle((ox, 0), radius: 0.09, fill: c.blue, stroke: none)
  for a in (0deg, 120deg, 240deg) { line((ox, 0), (ox + 1.3 * calc.cos(a), 1.3 * calc.sin(a)), stroke: (paint: c.sub, thickness: 2.2pt)) }
  ln(ox, 30deg, 1.6, (paint: c.red, thickness: 1.2pt))
  ln(ox, 150deg, 1.6, (paint: c.red, thickness: 1.0pt, dash: "dashed"))
  arc((ox, 0), start: 33deg, stop: 147deg, radius: 1.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((ox, 1.65), anchor: "south", lab(size: 8pt)[$120 degree$ 回す])
  content((ox + 1.65 * calc.cos(30deg), 1.65 * calc.sin(30deg)), anchor: "west", lab(size: 8pt, fill: c.red)[硬い向き？])
})

#solution([3], level: "hyojun", title: [どの向きにも同じ硬さにするには], aim: [ばねの向きから2次形式の行列を作り、主軸を読むこと。固有値の縮退を、計算と、「回しても同じ」という考えの2通りで示すこと。], fuda: "9-3, 9-5, 9-7", back: [第3節の実対称行列の直交する固有ベクトルと固有値の縮退、第5節の2次形式と主軸変換、第7節の基準振動])[
  #plan[
    平面の中の1つのおもりのずれ $(x, y)$ は、一直線の上の2つのおもりのずれ $(x_1, x_2)$ と同じように、2つの成分をもつベクトルです。そこで、ばね1本ごとに2次形式の行列を作り、本数だけ足します。

    行列ができれば、固有ベクトルの向き（主軸）では、力はずれとちょうど逆を向き、固有値がその向きの「硬さ」（ばね定数）になります。(3) と (4) では、主軸が1組に決まらないのはどんなときかを考えます。
  ]
  #solve[
    #strong[(1)]　ばねの長さを $L$ とすると、壁にとめた端は $L bold(n)$ にあります。おもりが $bold(r)$ にあるときのばねの長さは $abs(L bold(n) - bold(r))$ で、$abs(bold(n)) = 1$ なので
    $ abs(L bold(n) - bold(r)) = sqrt(L^2 - 2 L bold(n) dot bold(r) + abs(bold(r))^2) = L sqrt(1 - (2 bold(n) dot bold(r)) / L + abs(bold(r))^2 / L^2) $
    #par(justify: false)[です。$abs(bold(r))$ は $L$ よりずっと小さいので、2次の $abs(bold(r))^2 \/ L^2$ を無視し、1次の近似 $sqrt(1 + epsilon) approx 1 + epsilon \/ 2$ を使うと、長さは $L - bold(n) dot bold(r)$ です。自然の長さ $L$ からの伸びは $-bold(n) dot bold(r)$ です。おもりが壁に近づく向き（$bold(n) dot bold(r) > 0$）にずれると、ばねは縮みます。]

    したがって、ポテンシャルエネルギーは
    $ U = 1 / 2 k (bold(n) dot bold(r))^2 = 1 / 2 k (n_x x + n_y y)^2 = 1 / 2 k (n_x^2 x^2 + 2 n_x n_y x y + n_y^2 y^2) $
    です。$x y$ の係数を半分ずつ分けると、行列は次のとおりです。
    $ A = k mat(n_x^2, n_x n_y; n_x n_y, n_y^2) $

    おもりが受ける力は $-A bold(r)$ です。行列の1行目と2行目から $n_x$、$n_y$ をくくり出すと、$A bold(r) = k (bold(n) dot bold(r)) bold(n)$ と書けます。$bold(r) = bold(n)$ なら $A bold(n) = k bold(n)$ で、固有値は $k$ です。$bold(n)$ に直角な向き（たとえば $(-n_y, n_x)$）では、$bold(n) dot bold(r) = 0$ なので、固有値は0です。ばねに直角な向きに少し動かしても、1次の近似ではばねは伸び縮みせず、力を出しません。
    #kotae[伸びは $-bold(n) dot bold(r)$、$A$ は1行目が $k (n_x^2, n_x n_y)$、2行目が $k (n_x n_y, n_y^2)$。\ 固有値は、$bold(n)$ の向きが $k$、それに直角な向きが0。]

    #strong[(2)]　2本のばねのポテンシャルエネルギーは足し算なので、行列も足し算です。$0 degree$ のばねは $bold(n) = (1, 0)$、$60 degree$ のばねは $bold(n) = (1 \/ 2, sqrt(3) \/ 2)$ なので
    $ A = k mat(1, 0; 0, 0) + k mat(1 \/ 4, sqrt(3) \/ 4; sqrt(3) \/ 4, 3 \/ 4) = k mat(5 \/ 4, sqrt(3) \/ 4; sqrt(3) \/ 4, 3 \/ 4) $
    です。トレースは $2 k$、行列式は $(15 \/ 16 - 3 \/ 16) k^2 = (3 \/ 4) k^2$ なので、固有方程式は
    $ lambda^2 - 2 k lambda + 3 / 4 k^2 = (lambda - 3 / 2 k) (lambda - 1 / 2 k) = 0 $
    で、固有値は $3 k \/ 2$ と $k \/ 2$ です。

    $lambda = 3 k \/ 2$ では、$A - lambda I$ の1行目が $k (-1 \/ 4, sqrt(3) \/ 4)$ なので、固有ベクトルは $(sqrt(3), 1)$、つまり $30 degree$ の向きです。$lambda = k \/ 2$ では、1行目が $k (3 \/ 4, sqrt(3) \/ 4)$ なので $(-1, sqrt(3))$、つまり $120 degree$ の向きです。2本のばねのちょうど真ん中の向きが硬く、それに直角な向きが柔らかくなりました（図2の左）。

    運動方程式は $m bold(r)'' = -A bold(r)$ なので、角振動数の2乗は、固有値を $m$ で割ったものです。
    $ omega_1 = sqrt((3 k) / (2 m)), quad omega_2 = sqrt(k / (2 m)), quad omega_1 / omega_2 = sqrt(3) $

    $x$ の向きに $a$ だけずらしたときの力は
    $ -A mat(a; 0) = -k a mat(5 \/ 4; sqrt(3) \/ 4) $
    です。$x$ 軸の上の点なのに、力は $y$ の成分をもち、原点を向いていません。そのため、おもりは $x$ 軸からそれて動き出します。まっすぐ戻るのは、力がずれとちょうど逆を向く、主軸の向きにずらしたときだけです。$(a, 0)$ は2つの主軸の向きの成分をどちらももち、2つの成分は違う角振動数で振動します。
    #kotae[固有値 $3 k \/ 2$（$30 degree$ の向き）と $k \/ 2$（$120 degree$ の向き）。角振動数の比は $sqrt(3) : 1$。\ まっすぐ戻らない。$x$ の向きは主軸でなく、力が原点を向かないから。]

    #zu([2], fig-axes, [左：(2) の主軸。太い灰色の線がばねの向き。おもりを $x$ の向きにずらすと（青い点）、力（橙）は原点を向かない。右：(4) の考え方。硬い向きが1つだけあるとすると、全体を $120 degree$ 回したとき、その向きは別の直線（破線）に移ってしまう。])

    #strong[(3)]　$120 degree$ と $240 degree$ のばねの向きは $(-1 \/ 2, sqrt(3) \/ 2)$ と $(-1 \/ 2, -sqrt(3) \/ 2)$ です。3本の行列を足すと、対角でない成分は $sqrt(3) \/ 4$ が逆の符号で打ち消し合い
    $ A = k mat(1, 0; 0, 0) + k mat(1 \/ 4, -sqrt(3) \/ 4; -sqrt(3) \/ 4, 3 \/ 4) + k mat(1 \/ 4, sqrt(3) \/ 4; sqrt(3) \/ 4, 3 \/ 4) = 3 / 2 k mat(1, 0; 0, 1) $
    です。単位行列の数倍なので、運動方程式は
    $ m bold(r)'' = - 3 / 2 k bold(r) $
    となります。$x$ と $y$ は同じ角振動数 $sqrt(3 k \/ (2 m))$ で単振動します。はじめの位置を $bold(r)_0$ として静かにはなすと、どちらの成分も同じ $cos$ がかかるので、$bold(r) = bold(r)_0 cos omega t$ です。これは、原点を通り $bold(r)_0$ の向きの直線の上の往復です。
    #kotae[$A = (3 \/ 2) k I$ なので、$bold(r) = bold(r)_0 cos omega t$ となり、まっすぐ往復する。\ 周期は、向きによらず $2 pi \/ omega = 2 pi sqrt(2 m \/ (3 k))$。]

    #strong[(4)]　もし2つの固有値が違うなら、大きいほうの固有値の固有ベクトルの向きは、1つの直線に決まります。この直線を「硬い向き」と呼びます。ここで、ばねもおもりも含めて、全体を $120 degree$ 回します。硬い向きの直線も、いっしょに $120 degree$ 回ります。

    ところが、回したあとのばねのつなぎ方は、回す前とまったく同じです。同じつなぎ方なら行列 $A$ も同じで、硬い向きも、回す前と同じ直線のはずです。しかし、$120 degree$ 回した直線は、もとの直線とは重なりません（図2の右。直線がもとに重なるのは、$180 degree$ の倍数だけ回したときだけです）。これはおかしいので、2つの固有値は等しくなければなりません。

    2つの固有値がどちらも $lambda$ なら、直交行列 $Q$ による対角化から $A = Q (lambda I) Q^upright(T) = lambda I$ で、どの向きも同じ硬さです。トレースは固有値の和なので $2 lambda$ です。一方、(1) から、ばね1本の行列のトレースは $k (n_x^2 + n_y^2) = k$ で、向きによりません。3本では $3 k$ なので、$2 lambda = 3 k$ から $lambda = 3 k \/ 2$ です。
    #kotae[硬い向きが1つに決まるなら、$120 degree$ 回すと別の向きに移り、おかしい。\ トレース $3 k$ を2つの等しい固有値で分けて、$3 k \/ 2$。]
  ]
  #verify(
    unit: [$n_x$、$n_y$ は単位のない数なので、$A$ と固有値の単位は $k$ と同じ N/m です。$sqrt(m \/ k)$ は $sqrt("kg" \/ ("N/m")) = "s"$ で、周期の単位になります。],
    limit: [(2) で、2本の角を $60 degree$ から $0 degree$ に近づけると、行列は $k$ の1行1列だけが2の行列に近づき、固有値は $2 k$ と0です。同じ向きの2本のばねは、ばね定数 $2 k$ の1本のばねと同じで、直角な向きには力を出しません。],
    number: [(2) の固有ベクトルどうしの内積は $sqrt(3) times (-1) + 1 times sqrt(3) = 0$ で、直交しています。固有値の和 $3 k \/ 2 + k \/ 2 = 2 k$ は、ばね2本分のトレースと一致します。],
  )
  #pitfall[
    #slip([ばね1本のポテンシャルエネルギーを、向きを考えずに $(1 \/ 2) k abs(bold(r))^2$ とする], [ばねの長さが変わるのは、ばねに沿った成分 $bold(n) dot bold(r)$ の分だけです。直角な向きのずれでは、1次の近似で長さが変わりません。], [ばね1本で、直角な向きにも $k$ の硬さが出てしまいます。(2) の行列も $2 k I$ となり、2本でどの向きも同じ硬さになります。])
    #slip([(2) の主軸を、2本のばねの向き（$0 degree$ と $60 degree$）だとする], [もう1本のばねも引くので、ばねの向きにずらしても、力はその向きを向きません。], [実対称行列の、違う固有値の固有ベクトルは直交します。$0 degree$ と $60 degree$ は直交していないので、主軸ではありえません。])
    #slip([(2) の角振動数の比を、固有値の比の 3 とする], [固有値を $m$ で割ったものは、角振動数の2乗です。], [単位を見ます。固有値を $m$ で割ると 1/s² で、角振動数の 1/s になっていません。平方根をとって $sqrt(3)$ です。])
  ]
  #further[
    $90 degree$ おきの4本でも、同じ考えで固有値は等しくなり、トレース $4 k$ から $2 k$ です。向かい合う2本だけのときは、$180 degree$ 回すと直線がもとに重なるので、この考えは使えません。実際、固有値は $2 k$ と0で、違います。
  ]
]
