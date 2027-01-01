#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：慣性系の時空図（横 X、縦 T、c = 1）に、一様に加速する系の座標をかく。x が一定の線は、点 (X, T) = (−1/g, 0) を
// 中心とする双曲線（青：x = 0 の床、緑：x = h の天井）、t が一定の線は、その点を通る直線（灰）。g = 1 の目盛り。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let X0 = -1.0
  line((-1.3 * s, 0), (2.4 * s, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.45 * s, 0), anchor: "west", lab(size: 8pt)[$X$])
  line((0, -1.6 * s), (0, 1.75 * s), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.8 * s), anchor: "south", lab(size: 8pt)[$T$])
  // 地平線（光円錐）
  line((X0 * s, 0), ((X0 + 1.7) * s, 1.7 * s), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  line((X0 * s, 0), ((X0 + 1.55) * s, -1.55 * s), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  // t 一定の線
  for tt in (-0.8, -0.4, 0.4, 0.8) {
    let R = 2.25
    line((X0 * s, 0), ((X0 + R * calc.cosh(tt)) * s, R * calc.sinh(tt) * s), stroke: 0.4pt + c.line)
  }
  // x 一定の双曲線：X + 1 = ρ cosh u、T = ρ sinh u
  for (rho, col) in ((1.0, c.blue), (1.6, c.green)) {
    let pts = range(0, 41).map(k => {
      let u = -1.0 + k * 0.05
      ((X0 + rho * calc.cosh(u)) * s, rho * calc.sinh(u) * s)
    })
    line(..pts, stroke: 1.4pt + col)
  }
  content((2.0, 1.45), anchor: "west", lab(size: 7.5pt, fill: c.blue)[床（$x = 0$）])
  content((2.0, 1.05), anchor: "west", lab(size: 7.5pt, fill: c.green)[天井（$x = h$）])
  content(((X0 - 0.05) * s, -0.08), anchor: "north-east", lab(size: 7.5pt, fill: c.red)[$-1 slash g$])
  circle((X0 * s, 0), radius: 0.04, fill: c.red, stroke: none)
  content(((X0 + 0.55) * s, -1.45 * s), anchor: "north", lab(size: 7.5pt, fill: c.red)[地平線])
})

// 図3.2：一様に加速する系で、位置 x に静止した時計の進み方 dτ/dt = 1 + g x（c = 1）。x = −1/g で0になる。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 1.2
  line((-1.5 * sx, 0), (1.4 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.45 * sx, 0), anchor: "west", lab(size: 8pt)[$g x$])
  line((0, -0.1), (0, 2.3 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 2.35 * sy), anchor: "south", lab(size: 8pt)[$upright(d) tau slash upright(d) t$])
  line((-1.0 * sx, 0), (1.2 * sx, 2.2 * sy), stroke: 1.4pt + c.blue)
  for k in (-1, 1) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
  }
  content((-1.0 * sx, -0.12), anchor: "north", lab(size: 7.5pt)[$-1$])
  content((1.0 * sx, -0.12), anchor: "north", lab(size: 7.5pt)[$1$])
  line((0, sy), (-0.08, sy), stroke: 0.5pt + c.sub)
  content((-0.17, sy + 0.06), anchor: "east", lab(size: 7.5pt)[$1$])
  line((0, 2 * sy), (-0.08, 2 * sy), stroke: 0.5pt + c.sub)
  content((-0.12, 2 * sy), anchor: "east", lab(size: 7.5pt)[$2$])
  circle((-1.0 * sx, 0), radius: 0.05, fill: c.red, stroke: none)
  content((-1.0 * sx, 0.12), anchor: "south-east", lab(size: 7.5pt, fill: c.red)[地平線（時計が止まって見える）])
  content((0.8 * sx, 1.3 * sy), anchor: "north-west", lab(size: 7.5pt, fill: c.blue)[高いほど速く進む])
})

#opener(no: 3, title: [曲がった時空], subtitle: [時計の進み方は、計量の成分に入る])

#goals(time: [80〜100分],
  [$c = 1$の単位で時空の量を書き、SIに戻せる],
  [#strong[時空の計量]と固有時の関係を使い、静止した時計の進み方を$g_(0 0)$から求められる],
  [一様に加速する系の計量を座標の取りかえで求め、重力赤方偏移と一致することを確かめられる],
)

#prereq[#box[第2節]（重力赤方偏移）、#box[第29巻]#sym.wj;#box[第4節]（固有時）、#box[第29巻]#sym.wj;#box[第6節]（不変間隔、ミンコフスキー計量）、#box[第47巻]#sym.wj;#box[第2節]（計量テンソル）、#box[第47巻]#sym.wj;#box[第4・7節]（クリストッフェル記号、曲率テンソル）、#box[第2巻]#sym.wj;#box[第7節]（双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]で、重力の中では、場所によって時計の進み方が違うことを見ました。特殊相対論では、時計の進み方は不変間隔から決まり、その係数（ミンコフスキー計量）はどこでも同じでした。

場所によって時計の進み方が違うなら、不変間隔の係数のほうが場所によって変わる、と考えるのが自然です。

この節では、#box[第47巻]の計量テンソルを時空に使い、時計の進み方を計量の成分として表します。

#recall(src: [#box[第2節]、#box[第2巻]#sym.wj;#box[第7節]、#box[第29巻]#sym.wj;#box[第4・6節]、#box[第47巻]#sym.wj;#box[第2節]])[
  - 不変間隔とミンコフスキー計量（#box[第29巻]#sym.wj;#box[第6節]）：慣性系では、次の式で、$eta = op("diag")(-1, 1, 1, 1)$です。
    $ Delta s^2 = -(c Delta t)^2 + Delta x^2 + Delta y^2 + Delta z^2 = eta_(mu nu) Delta x^mu Delta x^nu $
  - 固有時（#box[第29巻]#sym.wj;#box[第4節]）：物体と一緒に動く時計が測る時間で、慣性系で速さ$V$なら$upright(d) tau = upright(d) t sqrt(1 - V^2 slash c^2)$、つまり$c^2 upright(d) tau^2 = -upright(d) s^2$です。
  - 計量テンソル（#box[第47巻]#sym.wj;#box[第2節]）：$upright(d) s^2 = g_(i j) dif x^i dif x^j$で、座標を取りかえると$g'_(a b) = (partial x^i slash partial x'^a)(partial x^j slash partial x'^b) g_(i j)$です。回る座標では$g_(t t) = -(c^2 - Omega^2 r^2)$でした。
  - 双曲線関数（#box[第2巻]#sym.wj;#box[第7節]）：$cosh^2 u - sinh^2 u = 1$、$upright(d) cosh u slash upright(d) u = sinh u$、$upright(d) sinh u slash upright(d) u = cosh u$です。
  - 重力赤方偏移（#box[第2節]）：重力ポテンシャル（1~kgあたり）が$Delta Phi$だけ高い場所の時計は、$1 + Delta Phi slash c^2$~倍速く進みます。
]

#part[時間を長さで測る]

#step(1, [$c = 1$の単位])[
  時間を、そのあいだに光が進む距離で測ることにします。1~sは$3.0 times 10^8$~m、1~mは約3.3~nsの時間です。

  この単位では光の速さは$c = 1$で、時間と長さは同じ単位（m）になります。速さは$beta = V slash c$のように単位のない数、重力加速度は$g slash c^2$で単位は$"m"^(-1)$、重力ポテンシャルは$Phi slash c^2$で単位のない数です。

  この節から、この巻ではこの単位を使います。SIに戻すには、時間$t$を$c t$に、速さ$V$を$V slash c$に、加速度$g$を$g slash c^2$に、ポテンシャル$Phi$を$Phi slash c^2$に置きかえます。

  たとえば地表では$g = 9.8 slash (3.0 times 10^8)^2 approx 1.1 times 10^(-16) space "m"^(-1)$です。
]

#part[時空の計量]

#step(2, [計量が場所によって変わる時空])[
  #box[第47巻]の計量テンソルを、4~次元の時空に使います。時間と空間をまとめた座標を$x^mu = (t, x, y, z)$（$mu = 0, 1, 2, 3$）として
  $ upright(d) s^2 = g_(mu nu) dif x^mu dif x^nu $
  とします。慣性系では$g_(mu nu) = eta_(mu nu)$ですが、一般には、$g_(mu nu)$は場所と時間の関数です。時計を持って動く物体の固有時は、特殊相対論と同じく$upright(d) tau^2 = -upright(d) s^2$で決めます。

  座標で静止した時計（$dif x^i = 0$）では
  $ upright(d) tau = sqrt(-g_(0 0)) thin dif t $
  です。座標時刻$t$が同じだけ進む間に、静止した時計が刻む固有時$tau$は、計量の成分$g_(0 0)$で決まります。
]

#definition(title: [定義　時空の計量])[
  時空の各点で、不変間隔$upright(d) s^2 = g_(mu nu) dif x^mu dif x^nu$を決める対称なテンソル$g_(mu nu)$を、#strong[時空の計量]（spacetime metric）と呼びます。

  各点で、座標を1~次式で取りかえれば$eta_(mu nu)$にできるもの（成分の符号が$(-, +, +, +)$）とします。時計を持って動く物体の固有時は$upright(d) tau = sqrt(-upright(d) s^2)$です。
]

#step(3, [弱い重力の中の$g_(0 0)$])[
  重力が弱く、時間とともに変わらないとき、遠く（$Phi = 0$）の時計の時間を$t$とします。#box[第2節]から、重力ポテンシャル$Phi$（$c = 1$で単位のない数）の場所に静止した時計は$upright(d) tau = (1 + Phi) thin dif t$で進むので、ステップ2の式とくらべると
  $ -g_(0 0) = (1 + Phi)^2 approx 1 + 2 Phi quad -> quad g_(0 0) approx -(1 + 2 Phi) $
  です。ここでは$Phi^2$を無視しました。平らな時空の慣性系では$g_(0 0)=-1$です。弱い重力のもとでのずれは$-2 Phi$です。

  地表では$Phi = -G M slash (R c^2) approx -7.0 times 10^(-10)$なので、$g_(0 0) approx -(1 - 1.4 times 10^(-9))$です。
]

#part[一様に加速する系の計量]

#step(4, [座標を取りかえる])[
  重力のない時空の慣性系の座標を$(T, X, Y, Z)$とし、新しい座標$(t, x, y, z)$を
  $ T = (1 / g + x) sinh(g t), quad X = (1 / g + x) cosh(g t) - 1 / g, quad Y = y, quad Z = z $
  で決めます（$g > 0$は定数で、$x > -1 slash g$の範囲で使います）。$x$を止めて$t$を動かすと、$(X + 1 slash g)^2 - T^2 = (1 slash g + x)^2$の双曲線をたどります（図3.1）。微分すると
  $ dif T = sinh(g t) dif x + (1 + g x) cosh(g t) dif t, quad dif X = cosh(g t) dif x + (1 + g x) sinh(g t) dif t $
  です。#h(1.2pt)$-upright(d) T^2 + dif X^2$を計算すると、$dif x dif t$の項は打ち消し、$cosh^2 - sinh^2 = 1$から
  $ upright(d) s^2 = -(1 + g x)^2 dif t^2 + dif x^2 + dif y^2 + dif z^2 $
  になります。
]

#zu("3.1", fig31, [慣性系の時空図に描いた加速する系の座標。$g=1$とした。$x$が一定の線は双曲線で、青が床、緑が天井を表す。灰色の直線上では$t$が一定で、どの直線も$T=0$、$X=-1 slash g$の点を通る。加速する系の座標で表せるのは赤い破線の右側に限られる。])

#step(5, [加速する観測者と、時計の進み方])[
  $x = 0$に静止した観測者は、$X = (cosh(g t) - 1) slash g$、$T = sinh(g t) slash g$を動きます。$t$が小さいとき$X approx g t^2 slash 2$、$T approx t$なので、慣性系に対して加速度$g$で動き始める観測者です。

  $upright(d) tau = (1 + g x) dif t$なので、$x = 0$の時計では$tau = t$です。高さ$x = h$の時計は$x = 0$の時計の$1 + g h$~倍速く進み、#box[第2節]の重力赤方偏移と同じ結果です（図3.2）。

  等価原理から、地表の近くの静止した系の計量も、狭い範囲ではこの形です。
]

#zu("3.2", fig32, [一様に加速する系で、位置$x$に静止した時計の進み方$upright(d) tau slash upright(d) t = 1 + g x$。高いほど速く進み、$x = -1 slash g$では0になる。])

#readeq[
  - #strong[$g_(0 0)$と重力]：$g x$の1~次で、ステップ3の弱い重力の$g_(0 0) = -(1 + 2 Phi)$と比べると、$Phi = g x$にあたります。一様な重力のポテンシャルそのものです。
  - #strong[曲がってはいない]：この計量は、慣性系の$eta$を座標で書きかえただけなので、曲率テンソルはすべて0です（#box[第47巻]#sym.wj;#box[第7節]：テンソルは1~つの座標で0ならどの座標でも0）。一様な重力は、座標で作れます。
  - #strong[本当の重力]：地球のまわりのように一様でない重力では、#box[第1節]の潮汐力があり、どの座標を選んでも消せません。この消せない部分が、時空の曲率です（#box[第5節]）。
]

#example("read-3",split:false,title: [地球の表面の時計と、遠くの時計])[
  地表では$Phi = -G M slash (R c^2)$で、$G M = 3.99 times 10^(14) space "m"^3"/s"^2$、$R = 6.37 times 10^6$~mから
  $ Phi = -(3.99 times 10^(14)) / (6.37 times 10^6 times (3.0 times 10^8)^2) approx -7.0 times 10^(-10) $
  です。地表の時計は、遠くの時計より$7.0 times 10^(-10)$の割合でゆっくり進み、1~日では$7.0 times 10^(-10) times 86400 approx 6.0 times 10^(-5)$~s、つまり約60~μs遅れます。

  $c = 1$の単位では$g_(0 0) approx -(1 - 1.4 times 10^(-9))$で、時空の計量は$eta$からほんの少しだけずれています。
]

#stuck[
  #qa(
    [加速する系の計量では曲率が0なのに、なぜ時計の進み方が場所によって違うのですか。],
    [時計の進み方は$g_(0 0)$の値で決まり、$g_(0 0)$は座標の選び方で変わります。高さの違う時計は、慣性系では別々の双曲線を動き、同じ$t$のあいだに刻む固有時が違うのです。曲率はテンソルなので、1~つの座標で0なら、どの座標でも0です。],
  )
]

#misread[
  「計量が$eta$と違えば、時空は曲がっている」は誤りです。極座標の平面の計量が$op("diag")(1, r^2)$でも平面であるのと同じで、加速する系の計量$-(1 + g x)^2 dif t^2 + dif x^2$も、平らな時空を別の座標で書いただけです。曲がっているかどうかは、曲率テンソルで判断します。
]

#summary[時空の計量$g_(mu nu)$を使うと、座標で静止した時計の進み方は$sqrt(-g_(0 0))$です。\ 弱い重力では$g_(0 0) approx -(1 + 2 Phi)$で、一様な重力は加速する系の座標で表せます。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $c = 1$の単位に慣れます（$c = 3.0 times 10^8$~#box[m/s]）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1~nsと1~年（$3.16 times 10^7$~s）を、mで表しなさい。],
    [(2)　地表の重力加速度$9.8 space "m/s"^2$を、$c = 1$の単位（$"m"^(-1)$）で表しなさい。],
    [(3)　$c = 1$で書いた$upright(d) tau slash upright(d) t = 1 + g h$を、SIの式に戻しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  一様に加速する系の座標を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ4の$dif T$、$dif X$から、#h(1.2pt)$-upright(d) T^2 + dif X^2 = -(1 + g x)^2 dif t^2 + dif x^2$を確かめなさい。],
    [(2)　$x$に静止した観測者の世界線が、半径$1 slash g + x$の双曲線であることから、その観測者が感じる加速度が$g slash (1 + g x)$であることを示しなさい（$X' = X + 1 slash g$として、双曲線$X'^2 - T^2 = rho^2$を動く物体が感じる加速度は$1 slash rho$です）。],
    [(3)　床（$x = 0$）と高さ$h$の天井の時計の進み方の比を求め、#box[第2節]の結果と同じであることを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  計量と時計の進み方、曲率を調べます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　#box[第47巻]#sym.wj;#box[第2節]の回る座標の計量（$g_(t t) = -(1 - Omega^2 r^2)$）で、半径$r$に静止した時計の進み方を求め、速さ$V = Omega r$の時間の遅れと同じであることを確かめなさい。],
    [(2)　加速する系の計量$upright(d) s^2 = -(1 + g x)^2 dif t^2 + dif x^2$（$y$、$z$は省く）の、0でないクリストッフェル記号を、#box[第47巻]#sym.wj;#box[第4節]の次の式で求めなさい。
      $ Gamma^l_(i j) = 1 / 2 g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j)) $],
    [(3)　（2）と#box[第47巻]#sym.wj;#box[第7節]の次の式から$R^x""_(t x t)$を計算し、0になることを確かめなさい。
      $ R^i""_(j k l) = partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j) $],
  )
]

#deepdive[
  図3.1の赤の破線は地平線です。上の破線より上で起きたできごとの光は、加速を続ける観測者に決して届かず、下の破線より下のできごとには、観測者が出した光が決して届きません。

  $x = -1 slash g$では$g_(0 0) = 0$になり、時計が止まって見えます。同じ性質は、ブラックホールの地平線（#box[第49巻]#sym.wj;#box[第4節]「ブラックホール」）にもあります。

  加速する観測者には、まわりの真空が温度をもって見えるという予言（ウンルー効果）もあります。場の量子論の結果で、このシリーズでは扱いません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$c = 1$の単位で時空の量を書き、SIに戻せる], [ステップ1、確認問題3.1]),
  ([時空の計量と固有時の関係を使い、静止した時計の進み方を$g_(0 0)$から求められる], [ステップ2・3、定義（時空の計量）、#study-ref("read-3")[解説例「地球の表面の時計と、遠くの時計」]、確認問題3.3(1)]),
  ([一様に加速する系の計量を求め、重力赤方偏移と一致することを確かめられる], [ステップ4・5、図3.1、図3.2、式を読む、手が止まりやすいところ、よくある誤解、確認問題3.2・3.3(2)(3)]),
)

#nextsec([第4節　自由落下は測地線])[
  慣性系では、自由な物体の世界線は、固有時をいちばん長くする直線でした。同じ原理を曲がった時空に広げると、自由落下は時空の測地線になります。

  加速する系で、測地線の方程式から「落ちる」運動が出ることを確かめます。
]
]
