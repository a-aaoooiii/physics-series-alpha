#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) l = 1, m = 0 の形 j1(2.082 r/a) cosθ の等しい線（値は壁の上の端を1として ±0.2, 0.4, 0.6, 0.8）。(b) z 軸の上の値
#let j1(x) = if x < 0.01 { x / 3 } else { calc.sin(x) / (x * x) - calc.cos(x) / x }
#let x1 = 2.0816
#let jm = j1(x1)
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 1.75
  let st = (paint: c.sub, thickness: 0.5pt)
  // r のところで cosθ = C·jm/j1(x1 r)。r は、j1(x1 r) = C·jm となる rm から 1 まで
  let inv(C) = {
    let lo = 0.0
    let hi = 1.0
    for _ in range(40) {
      let mid = (lo + hi) / 2
      if j1(x1 * mid) < C * jm { lo = mid } else { hi = mid }
    }
    hi
  }
  circle((0, 0), radius: A, fill: white, stroke: none)
  for C in (0.2, 0.4, 0.6, 0.8) {
    let rm = inv(C)
    let half = range(61).map(i => {
      let w = i / 60
      let r = rm + (1 - rm) * w * w
      let ct = calc.min(1.0, C * jm / j1(x1 * r))
      (A * r * calc.sqrt(1 - ct * ct), A * r * ct)
    })
    let pts = half.rev().map(p => (-p.at(0), p.at(1))) + half
    line(..pts, stroke: (paint: c.blue, thickness: 1pt))
    line(..pts.map(p => (p.at(0), -p.at(1))), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  }
  line((-A, 0), (A, 0), stroke: (paint: c.ink, thickness: 1.3pt))
  circle((0, 0), radius: A, stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, A), (0, A + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, A + 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 0.84 * A), lab(size: 11pt, fill: c.blue)[$+$])
  content((0, -0.84 * A), lab(size: 11pt, fill: c.orange)[$-$])
  content((A + 0.08, 0), anchor: "west", lab(size: 8pt)[$psi = 0$])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.2 * sx, 0), (1.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.2 * sy), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$psi$（$z$ 軸の上）])
  for (k, tx) in ((-1, [$-a$]), (1, [$a$])) {
    line((k * sx, -1.1 * sy), (k * sx, 1.1 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    content((k * sx + (if k > 0 { 0.08 } else { -0.08 }), -0.12), anchor: if k > 0 { "north-west" } else { "north-east" }, lab(size: 8pt, fill: c.sub, tx))
  }
  fplot(q => if q >= 0 { j1(x1 * q) / jm } else { -j1(-x1 * q) / jm }, -1, 1, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
})
#let fig1 = grid(columns: (1fr, 1fr), column-gutter: 6pt, row-gutter: 5pt, align: center + horizon, fig1a, fig1b, lab(size: 8.5pt)[(a)　断面], lab(size: 8.5pt)[(b)　$z$ 軸の上の値])

#solution([1], level: "sogo", title: [球形の部屋は、どの音に響くか], aim: [変数分離、端の条件と直交性、加法定理、固有関数の和を、1つの部屋の音で通すこと。式を、響きの形・源の置き場所・一様な圧力の変化という、目に見える意味に読みかえること。], fuda: "27", back: [第1節の球面調和関数と加法定理、第2節の端の項と重み、第3節の球ベッセル関数、第7節の点の源と $ee^(-ii omega t)$ の成分、第8節のグリーン関数を固有関数の和で書く式、第26巻のノイマン条件])[
  #plan[
    向きの部分は球面調和関数、中心からの距離の部分は球ベッセル関数です。壁の条件が「値が0」でなく「傾きが0」なので、$j_l$ の零点でなく、$j_l$ の傾きが0になる点が、響きを決めます。

    点の源の問題は、固有関数の和で解きます。同じ $l$ の $2 l + 1$ 個の形は $k$ が同じなので、和を先にまとめると、加法定理で、源の向きだけが残ります。(5) と (6) は、この和のどの項が大きいかを読む問題です。
  ]
  #solve[
    #strong[(1)]　球座標のラプラシアンは、$r$ の微分の部分と、角の微分の部分の和です。$Y_(l m)$ に角の部分を作用させると $-l(l + 1) Y_(l m) \/ r^2$ になるので、$psi = R Y_(l m)$ を入れると、次の式になります。
    $ nabla^2 psi + k^2 psi = [1 / r^2 (r^2 R')' - (l(l + 1)) / r^2 R + k^2 R] Y_(l m) = 0 $
    かっこの中が0なので、$r^2$ をかけると、求める式です。

    #strong[直交性]　$R_1$（$k = k_1$）と $R_2$（$k = k_2$）の式に、それぞれ相手の関数をかけて引きます。$l(l + 1)$ の項は消え、微分の項は1つにまとまります。
    $ (r^2 (R'_1 R_2 - R_1 R'_2))' + (k_1^2 - k_2^2) r^2 R_1 R_2 = 0 $
    0から $a$ まで積分します。$r = 0$ では、$r^2 = 0$ で、$R$ も $R'$ も有限なので、端の項は0です。$r = a$ では、壁の条件から $R'_1 = R'_2 = 0$ で、やはり0です。$k_1^2 != k_2^2$ なら、次の式が残ります。
    $ integral_0^a R_1 R_2 r^2 dif r = 0 $

    #strong[一様な形]　$l = 0$、$k = 0$ で $R$ を定数とすると、方程式の3つの項はどれも0で、$R' = 0$ なので壁の条件も満たします。どこも同じ値の $psi$ も、$k = 0$ の固有関数です。

    #kotae[角の部分が $-l(l + 1) \/ r^2$ 倍になることから、$R$ の式が出る。端の項は、$r = 0$ では $r^2 = 0$、$r = a$ では $R' = 0$ で消えるので、重み $r^2$ で直交する。定数も、$l = 0$、$k = 0$ の固有関数。]

    #strong[(2)]　$R' = k j'_l (k r)$ なので、壁の条件は $j'_l (x) = 0$（$x = k a$）です。$l = 0$ では、商の微分から次のようになります。
    $ j'_0 (x) = (x cos x - sin x) / x^2 = 0 quad "より" quad tan x = x $
    $l = 1$ では、$j_1$ の2つの項をそれぞれ微分して足します。
    $ j'_1 (x) = (cos x) / x^2 - (2 sin x) / x^3 + (sin x) / x + (cos x) / x^2 = (2 x cos x - (2 - x^2) sin x) / x^3 $
    分子を0とおいて、$(2 - x^2) cos x$ で割ると $tan x = 2 x \/ (2 - x^2)$ です。

    振動数は $f = c k \/ (2 pi) = (c \/ (2 pi a)) x$ なので、$x$ の小さい順に、低い響きになります。
    $ 108.2 times 2.082 approx 225 "Hz", quad 108.2 times 3.342 approx 362 "Hz", quad 108.2 times 4.493 approx 486 "Hz" $
    ほかの解はどれも 4.5 より大きいので、この3つが、低いほうから3つです。

    向きによらない $l = 0$ の響きは、いちばん低くなりません。$l = 1$ では、空気が部屋の片側から反対側へ、直径いっぱいを使って行き来します。$l = 0$ では、中心とまわりのあいだ、つまり半径の長さの中で行き来するので、波長が短くなるのです。

    #kotae[$l = 0$ は $j'_0 = 0$ から $tan x = x$、$l = 1$ は $j'_1 = 0$ から $tan x = 2 x \/ (2 - x^2)$。低い順に、225 Hz（$l = 1$）、362 Hz（$l = 2$）、486 Hz（$l = 0$）。]

    #strong[(3)]　$j_1 (k r)$ は、中心で0、壁（$k r = 2.082$）でいちばん大きくなります。$cos theta$ は、上半分で正、下半分で負、$z = 0$ の面で0です。したがって、$z = 0$ の面では圧力がまったく変わらず、上の端と下の端で、いちばん大きく、逆の符号で変わります（図1）。壁では傾きが0なので、等しい線は壁に垂直に当たります。

    #zu([1], fig1, [いちばん低い響きの形。(a) 圧力の変化の等しい線。青の実線は正、橙の破線は負で、上下の端の値を $plus.minus 1$ として 0.2 きざみ。(b) $z$ 軸の上の値。壁で傾きが0になる。])

    #strong[軸の向き]　$r Y_(1 0)$ は $z$ に、$r Y_(1, plus.minus 1)$ は $x plus.minus ii y$ に比例します。3つを足し引きすると $x$、$y$、$z$ が作れるので、$l = 1$ の3つの形は、次の3つにとりかえられます。
    $ (j_1 (k r)) / r x, quad (j_1 (k r)) / r y, quad (j_1 (k r)) / r z $
    好きな向きの、長さ1のベクトルを $hat(bold(n))$ とし、その成分 $n_x$、$n_y$、$n_z$ を順にかけて足します。$n_x x + n_y y + n_z z$ は内積 $hat(bold(n)) dot bold(r)$ で、$hat(bold(n))$ と $bold(r)$ のなす角を $gamma_n$ とすると $r cos gamma_n$ です。
    $ (j_1 (k r)) / r (n_x x + n_y y + n_z z) = j_1 (k r) cos gamma_n $
    これは、$z$ 軸のかわりに $hat(bold(n))$ を軸にした、同じ形です。3つとも $k$ が同じなので、和も同じ振動数で響きます。

    #kotae[図1。$z = 0$ の面で0、上下の端でいちばん大きく、逆の符号。$j_1 (k r) \/ r$ に $x$、$y$、$z$ をかけた3つの形に $hat(bold(n))$ の成分をかけて足すと、$j_1 (k r) cos gamma_n$ となり、$hat(bold(n))$ を軸にした同じ形になる。]

    #strong[(4)]　固有関数は $Phi_(l n m) = j_l (k_(l n) r) Y_(l m) (theta, phi)$ です。$Y_(l m)$ の大きさは1にそろえてあるので、2乗の体積積分は $N_(l n)$ です。違う $l$ か $m$ では $Y_(l m)$ の直交性で、同じ $l$、$m$ で違う $n$ では (1) の直交性で、積の積分は0になります。

    $psi = sum b_(l n m) Phi_(l n m)$ とおきます。$nabla^2 Phi_(l n m) = -k_(l n)^2 Phi_(l n m)$ なので、もとの式は次の形です。
    $ sum_(l, n, m) (k_(l n)^2 - k^2) b_(l n m) Phi_(l n m) = delta^3 (bold(r) - bold(r)') $
    両辺に $overline(Phi_(l n m))$ をかけて部屋全体で積分すると、左辺は1つの項だけが残り、右辺は $bold(r)'$ での値になります。
    $ (k_(l n)^2 - k^2) N_(l n) b_(l n m) = j_l (k_(l n) r') overline(Y_(l m) (theta', phi')) $
    $b_(l n m)$ を和に戻します。$m$ によるのは球面調和関数の積だけなので、先に $m$ で足すと、加法定理が使えます。
    $ sum_m overline(Y_(l m) (theta', phi')) Y_(l m) (theta, phi) = (2 l + 1) / (4 pi) P_l (cos gamma) $
    これで、求める式になります。どの項も $gamma$ だけによるので、響きの模様の軸は、いつも源のほうを向きます。

    #kotae[固有関数で展開すると、係数は $j_l (k_(l n) r') overline(Y_(l m) (theta', phi')) \/ (N_(l n) (k_(l n)^2 - k^2))$。$m$ の和を加法定理でまとめると、求める式になる。]

    #strong[(5)]　225 Hz の響きは、$l = 1$ のいちばん小さい $k_(1 1) = 2.082 \/ a$ の項です。源を中心に置くと $r' = 0$ で、分子に $j_1 (0) = 0$ が入ります。$k$ が $k_(1 1)$ に近づいて分母が小さくなっても、この項は0のままなので、響きは起こりません。中心は、この響きの圧力の変化が、いつも0の点です。

    この項の大きさは、源の位置では $j_1 (k_(1 1) r')$ に比例します。$k_(1 1) r'$ は、$r'$ が0から $a$ まで動くあいだに、0から 2.082 まで変わり、$j_1$ はそのあいだ増え続けます。したがって、$r' = a$、つまり壁ぎわがいちばん強く響きます。球なので、壁のどこに置いても同じ強さで、模様の軸だけが源の向きに変わります。

    #kotae[$j_1 (0) = 0$ で、源のある中心は、この響きの圧力がいつも変わらない点だから。いちばん強く響くのは、壁ぎわ（$r' = a$）に置いたとき。]

    #strong[(6)]　$k$ が小さいとき、$k_(l n) != 0$ の項の分母は $k_(l n)^2$ に近づきます。これらの項の和は、源のすぐ近くを除けば、有限のままです。一様な形（$l = 0$、$k_(l n) = 0$）の項だけは、分母が $-k^2$ で、限りなく大きくなります。この項では $j_0 (0) = 1$、$P_0 = 1$、$N = integral_0^a r^2 dif r = a^3 \/ 3$ なので、次の値になります。
    $ psi approx 1 / (4 pi) dot 1 / ((a^3 \/ 3)(-k^2)) = -1 / (k^2 dot 4 pi a^3 \/ 3) = -1 / (k^2 V) $

    #strong[別の道]　もとの式を部屋全体で積分します。$nabla^2 psi$ の積分は、ガウスの定理で、壁の上の $partial psi \/ partial r$ の積分になり、壁の条件から0です。
    $ k^2 integral psi dif V = -1 $
    $psi$ がどこでも同じ値なら、$k^2 V psi = -1$ で、上の答えと一致します。

    #strong[空気のようす]　振動がゆっくりだと、圧力の違いは、すぐに部屋全体へならされます。源が空気を押し出すと、部屋全体の空気がいっせいに押し縮められ、圧力はどこでも同じだけ上がります。源を置く場所にもよりません。ただし、源のすぐ近くでは、点の源のポテンシャルと同じ $1 \/ (4 pi abs(bold(r) - bold(r)'))$ の分が加わります。この項が無視できないのは、源からの距離が $k^2 V \/ (4 pi)$ くらいまでの、せまいところだけです。

    マイナスの符号は、時間で見るとわかります。$psi$ がどこでも同じなら、もとの波動方程式を部屋全体で平均した式は $(1 \/ c^2) partial^2 psi \/ partial t^2 = ee^(-ii omega t) \/ V$ です。源が決めるのは圧力の2階の時間微分で、$ee^(-ii omega t)$ の振動では、2階の微分はもとの $-omega^2$ 倍だからです。

    #kotae[一様な形の項だけが $1 \/ k^2$ のように大きくなり、源のすぐ近くを除いて $psi approx -1 \/ (k^2 V)$。全体の積分 $k^2 integral psi dif V = -1$ とも合う。部屋全体の空気が、いっせいに、同じだけ押し縮められたりゆるんだりしている。]

    #strong[(7)]　#strong[立方体]　1辺を $b$ とします。$n_1$、$n_2$、$n_3$ を0以上の整数として、壁で傾きが0になる形と、その $k$ は次のとおりです。
    $ cos (n_1 pi x) / b cos (n_2 pi y) / b cos (n_3 pi z) / b, quad k^2 = pi^2 / b^2 (n_1^2 + n_2^2 + n_3^2) $
    一様な形の次に $k$ が小さいのは、1つの向きにだけ変わる $k = pi \/ b$ で、振動数は $c \/ (2 b)$ です。
    $ b = 30^(1 \/ 3) approx 3.11 "m", quad f = c / (2 b) = 340 / 6.22 approx 55 "Hz" $

    #strong[球]　$(4 pi \/ 3) a^3 = 30$ から $a = (90 \/ (4 pi))^(1 \/ 3) approx 1.93$~m です。いちばん低い響きは $l = 1$ の $k = 2.082 \/ a$ です。
    $ f = (2.082 times 340) / (2 pi times 1.93) approx 58 "Hz" $

    2つの値の違いは 7% 以内です。縦・横・高さがあまり違わなければ、いちばん低い響きは、形の細かい違いではなく、部屋の端から端までの長さでほぼ決まります。どちらで見積もっても、60 Hz より少し低い音です。

    #kotae[立方体とみて約 55 Hz、球とみて約 58 Hz。違いは 7% 以内で、60 Hz より少し低いところに、いちばん低い響きがある。]
  ]
  #verify(
    unit: [$N_(l n)$ は m³、$k_(l n)^2 - k^2$ は 1/m² なので、(4) の $psi$ は 1/m です。$delta^3$（1/m³）を $nabla^2$（1/m²）で割った単位と合います。(6) の $1 \/ (k^2 V)$ も m²/m³ $=$ 1/m です。],
    limit: [$x$ が小さいと、$tan x approx x + x^3 \/ 3$、$2 x \/ (2 - x^2) approx x + x^3 \/ 2$ です。$x = 0$ は $l = 1$ の式も満たしますが、$j_1 (0 dot r) = 0$ なので、形がなく、響きには数えません。$l = 0$ の $x = 0$ は、一様な形です。],
    number: [(7) の比は、部屋の大きさによりません。同じ体積なら $b = (4 pi \/ 3)^(1 \/ 3) a approx 1.61 a$ で、立方体は $c \/ (2 b) approx 0.310 c \/ a$、球は $2.082 c \/ (2 pi a) approx 0.331 c \/ a$ です。一方、3.0 m × 4.0 m × 2.5 m の部屋（30 m³）では、いちばん長い辺で決まり、$340 \/ 8.0 approx 43$~Hz です。縦横の差が大きいほど、この見積もりより低くなります。],
  )
  #pitfall[
    #slip([(2) で、壁の条件を $psi = 0$ とする], [かたい壁では、空気は壁に垂直に動けず、圧力の変化はむしろ大きくなります。0になるのは傾きです。], [いちばん低い響きが $l = 0$ の $x = pi$ で、約 340 Hz になります。この条件では、どこも同じ圧力の変化が許されず、(6) の答えも出ません。])
    #slip([(4) の和で、一様な形（$l = 0$、$k = 0$）の項を落とす], [傾きが0の条件では、定数も固有関数です。落とすと、組が完全でなくなります。], [$k -> 0$ で $psi$ が有限になり、$k^2 integral psi dif V = -1$ が成り立ちません（左辺は0になります）。])
    #slip([(5) で、「中心は、どの向きにも同じように広がるので、いちばんよく響く」と考える], [中心の源が動かすのは、向きによらない $l = 0$ の形だけです。], [(4) の式に $r' = 0$ を入れると、$l >= 1$ の項がすべて消えます。])
  ]
  #further[
    1つの $l$ に、同じ振動数の形が $2 l + 1$ 個あるのは、部屋がどの向きから見ても同じだからです。球が少しつぶれると、軸の向きによって振動数が分かれます。中心からの力だけを受ける電子でも、同じ数え方が、エネルギーの重なりを決めます（第41巻第7節「水素原子の波動関数」）。
  ]
]
