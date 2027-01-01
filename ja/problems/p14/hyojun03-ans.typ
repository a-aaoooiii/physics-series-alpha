#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：θ(t) = 2 arcsin(tanh 7t)。縦は度。水平・170°・179°・179.9° の点を打つ
#let fig-graph = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (sx, sy) = (6.6, 0.0195)
  line((-0.1, 0), (1.28 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 212 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.28 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 212 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta$（度）])
  line((0, 180 * sy), (1.24 * sx, 180 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((1.24 * sx + 0.06, 180 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[真上])
  for (k, tx) in ((45, [$45$]), (90, [$90$]), (135, [$135$]), (180, [$180$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  let th(t) = 2 * calc.asin(calc.tanh(7 * t)) / 1deg
  curve(t => (t * sx, th(t) * sy), 0, 1.2, n: 200, stroke: (paint: c.blue, thickness: 1.3pt))
  let pts = ((0.126, 90, [$0.13$], [水平]), (0.447, 170, [$0.45$], [あと $10 degree$]), (0.776, 179, [$0.78$], [あと $1 degree$]), (1.104, 179.9, [$1.1$], [あと $0.1 degree$]))
  for (t, a, tx, nm) in pts {
    line((t * sx, 0), (t * sx, a * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((t * sx, a * sy), radius: 0.055, fill: c.orange, stroke: none)
    content((t * sx, -0.1), anchor: "north", lab(size: 8pt)[#tx])
    if a > 100 { content((t * sx, 187 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[#nm]) } else { content((t * sx + 0.14, a * sy - 0.05), anchor: "west", lab(size: 8pt, fill: c.orange)[#nm]) }
  }
})

#solution([3], level: "hyojun", title: [真上まで、あと1°], aim: [セパラトリクスの上の運動を近似なしで解き、不安定なつり合いの点への近づき方を、時間の見積もりにすること。], fuda: "14-3, 3-2", back: [第3節の振り子の相空間（セパラトリクス）、第3巻第2節の変数分離、第2巻第7節の双曲線関数])[
  #plan[
    「ちょうど真上に届く」とは、真上で運動量が0になることです。これで $H$ の値が決まり、$dot(theta)$ が $theta$ だけの式になります。$H$ が一定なので、2階の運動方程式を解かずに、1階の方程式を変数分離で解けます。残りの角 $delta$ は、$sin(theta \/ 2)$ を $delta$ で書き直してから、時刻が大きいときの形を調べます。
  ]
  #solve[
    #strong[(1)]　真上（$theta = pi$）にちょうど届くとき、そこでの運動量は0です。$cos pi = -1$ なので、$H$ の値は $m g ell$ です。$H$ は時刻をじかに含まないので、はじめからずっとこの値です。$p = m ell^2 dot(theta)$ を使って $H = m g ell$ を書くと
    $ 1 / 2 m ell^2 dot(theta)^2 = m g ell (1 + cos theta) = 2 m g ell cos^2 (theta / 2) $
    となります（半角の公式 $1 + cos theta = 2 cos^2 (theta \/ 2)$ を使いました）。両辺を $m ell^2 \/ 2$ で割ると $dot(theta)^2 = 4 omega^2 cos^2 (theta \/ 2)$ です。$theta$ が増える向きに動いていて、$0 <= theta < pi$ では $cos(theta \/ 2) > 0$ なので、正の平方根をとって
    $ dot(theta) = 2 omega cos(theta / 2) $
    が得られます。止まる（$dot(theta) = 0$）のは、真上だけです。

    次に、$s = sin(theta \/ 2)$ を時刻で微分します。合成関数の微分で、かっこの中の $1 \/ 2$ が前に出ます。
    $ dot(s) = 1 / 2 cos(theta / 2) dot(theta) = omega cos^2 (theta / 2) = omega (1 - s^2) $
    $s$ だけの方程式になりました。変数を分けて、時刻0（$s = 0$）から $t$ まで積分します。左辺は、部分分数 $1 \/ (1 - s^2) = (1 \/ 2) [1 \/ (1 - s) + 1 \/ (1 + s)]$ を使うと
    $ integral_0^s (dif u) / (1 - u^2) = 1 / 2 ln (1 + s) / (1 - s) = omega t $
    となります。両辺を2倍して指数関数に直すと $(1 + s) \/ (1 - s) = ee^(2 omega t)$ で、$s$ について解くと
    $ s = (ee^(2 omega t) - 1) / (ee^(2 omega t) + 1) = (ee^(omega t) - ee^(-omega t)) / (ee^(omega t) + ee^(-omega t)) = tanh omega t $
    です（途中で、分母と分子に $ee^(-omega t)$ をかけました）。
    #kotae[$H = m g ell$、$dot(s) = omega (1 - s^2)$。変数分離で $sin(theta \/ 2) = tanh omega t$。]

    #strong[(2)]　$theta \/ 2 = pi \/ 2 - delta \/ 2$ なので、$sin(theta \/ 2) = cos(delta \/ 2)$ です。(1) の結果は $cos(delta \/ 2) = tanh omega t$ と書けます。$delta$ を取り出しやすいように、サインに直します。
    $ sin(delta / 2) = sqrt(1 - tanh^2 omega t) = 1 / (cosh omega t) = 2 / (ee^(omega t) + ee^(-omega t)) $
    （$cosh^2 - sinh^2 = 1$ の両辺を $cosh^2$ で割ると、$1 - tanh^2 = 1 \/ cosh^2$ です。）ここまでは近似なしです。

    $delta$ が小さいとき、左辺はほぼ $delta \/ 2$ です。また、$cosh omega t$ が大きいので $ee^(omega t)$ も大きく、右辺の分母では $ee^(-omega t)$ を無視できます。したがって $delta \/ 2 approx 2 ee^(-omega t)$、つまり
    $ delta approx 4 ee^(-omega t), quad t approx 1 / omega ln 4 / delta $
    と近似できます。2つめの式は、1つめの式を $t$ について解いたものです。

    角を rad に直して入れます。$1 degree$ では $4 \/ delta approx 229 = 10^2 times 2.29$、$10 degree$ では22.9、$0.1 degree$ では2290なので、時刻は次のようになります。
    - $10 degree$：$t approx (2.30 + 0.83) \/ 7.0 = 3.13 \/ 7.0 approx 0.45$~s
    - $1 degree$：$t approx (2 times 2.30 + 0.83) \/ 7.0 = 5.43 \/ 7.0 approx 0.78$~s
    - $0.1 degree$：$t approx (3 times 2.30 + 0.83) \/ 7.0 = 7.73 \/ 7.0 approx 1.1$~s
    #kotae[$sin(delta \/ 2) = 1 \/ cosh omega t$ から $delta approx 4 ee^(-omega t)$。順に $0.45$~s、$0.78$~s、$1.1$~s。]

    #strong[(3)]　$delta approx 4 ee^(-omega t)$ で、$delta$ が $1 \/ 10$ になるのは $ee^(-omega t)$ が $1 \/ 10$ になるときです。かかる時間は、どこから始めても
    $ (ln 10) / omega approx 2.30 / 7.0 approx 0.33 "s" $
    です。$10 degree$ から $1 degree$ へも、$1 degree$ から $0.1 degree$ へも、同じ $0.33$~s かかります。残りを $1 \/ 10$ にすることを何回くり返しても、残りは0にはなりません。真上に着くには、$0.33$~s を限りなく多く足さなければならないのです。

    近似を使わなくても、同じことが言えます。真上では $sin(theta \/ 2) = 1$ ですが、$tanh omega t$ はどんな時刻でも1より小さいので、真上に着く時刻はありません。

    棒が水平になるのは、$theta \/ 2 = 45 degree$ なので、$s = sin(theta \/ 2)$ が $1 \/ sqrt(2)$ になるときです。(1) の途中で出てきた、$omega t$ を $s$ で表す式に入れると
    $ omega t = 1 / 2 ln (sqrt(2) + 1) / (sqrt(2) - 1) = 1 / 2 ln (sqrt(2) + 1)^2 = ln(1 + sqrt(2)) approx 0.88 $
    なので（分母と分子に $sqrt(2) + 1$ をかけました）、$t approx 0.88 \/ 7.0 approx 0.13$~s です。グラフは図2のように、はじめの傾き $2 omega = 14$~rad/s で立ち上がり、$0.4$~s を過ぎると、$180 degree$ の線にはりつくように近づきます。
    #kotae[$1 \/ 10$ になるごとに約 $0.33$~s。$tanh omega t < 1$ なので、着く時刻はない。\ 水平になるのは約 $0.13$~s。グラフは図2。]
  ]
  #zu([2], fig-graph, [$theta$ のグラフ。$0.13$~s で水平になり、残りの角は、約 $0.33$~s ごとに $1 \/ 10$ になる。真上（赤の破線）には着かない。])
  #verify(
    unit: [$omega t$ は（rad/s）×s で、単位のない数です。$4 ee^(-omega t)$ も単位のない数で、rad で測った角 $delta$ と合います。],
    limit: [$t$ が小さいとき $tanh omega t approx omega t$、$sin(theta \/ 2) approx theta \/ 2$ なので、$theta approx 2 omega t$ です。(1) の $dot(theta) = 2 omega cos(theta \/ 2)$ で $theta = 0$ とした、はじめの角速度 $2 omega$ と一致します。],
    number: [はじめのおもりの速さは $2 omega ell = 2 times 7.0 times 0.20 = 2.8$~m/s です。この速さで真上に投げたときに届く高さは $2.8^2 \/ (2 times 9.8) = 0.40$~m で、真下から真上までの高さ $2 ell$ と一致します。また、残り $10 degree$ の時刻を近似なしの式で計算すると $0.447$~s で、見積もりとの差は $0.001$~s より小さくなります。],
  )
  #pitfall[
    - (2) で、$delta$ に度の数をそのまま入れる誤りです。$10 degree$ で $ln (4 \/ 10)$ は負になり、打ち出す前の時刻（約 $-0.13$~s）が出るので気づけます。$1 degree$ では $(ln 4) \/ 7.0 approx 0.20$~s と、正の数が出てしまいますが、$10 degree$ の正しい答え $0.45$~s より早いので、おかしいとわかります。
    - (1) で、$sin(theta \/ 2)$ を微分するときの $1 \/ 2$ を忘れる誤りです。$dot(s) = 2 omega (1 - s^2)$ となり、$s = tanh 2 omega t$ で、どの時刻も半分（$1 degree$ で約 $0.39$~s）になります。$t$ が小さいときに $theta approx 4 omega t$ となり、はじめの角速度 $2 omega$ と合わないことで気づけます。
    - はじめの角速度 $14$~rad/s のまま回ると考えて、$pi \/ 14 approx 0.22$~s で真上に着くとする誤りです。登るほど遅くなるので、$0.22$~s では、まだ約 $133 degree$ です。
  ]
  #further[
    打ち出す速さがわずかでも大きければ、おもりは真上を越えて回り続け、小さければ、手前で引き返します。真上の近くでは、わずかな違いが、約 $0.33$~s ごとに10倍に広がるからです。はじめの小さな違いが指数関数で大きくなる運動は、第61巻第6節「カオス」で主役になります。
  ]
]
