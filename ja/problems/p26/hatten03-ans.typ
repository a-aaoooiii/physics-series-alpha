#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：t = 1/2 の重み。横は、いちばん近い縁の点から測った角（0°〜180°）。円 K1 = (1−t²)/(1−2t cosψ+t²)、球 K2 = (1−t²)/(1−2t cosθ+t²)^{3/2}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.036
  let sy = 0.5
  let t = 0.5
  let den(d) = 1 - 2 * t * calc.cos(d * 1deg) + t * t
  let k1(d) = (1 - t * t) / den(d)
  let k2(d) = (1 - t * t) / calc.pow(den(d), 1.5)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (195 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 6.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((195 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[角])
  content((0, 6.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[重み])
  for k in (60, 120, 180) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k degree$])
  }
  content((0, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0 degree$])
  for k in (1, 3, 6) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, sy), (180 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  fplot(k1, 0, 180, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(k2, 0, 180, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((22 * sx, 4.5 * sy), anchor: "west", lab(fill: c.orange)[球 $K_2$（$6$ から $2 \/ 9$ へ）])
  content((48 * sx, 2.1 * sy), anchor: "west", lab(fill: c.blue)[円 $K_1$（$3$ から $1 \/ 3$ へ）])
})

#solution([3], level: "hatten", title: [中の値は、まわりの値の重みつき平均], aim: [級数の解に係数の積分を入れ、和を先に計算して1つの積分にまとめること。重みが正で平均が1であることから、最大・最小の性質を読むこと。], fuda: "26-5, 26-8, 26-9, 2-7", back: [第5節の円の中の解とフーリエ係数、第8節の母関数と $P_l$ による展開、第9節の球面の上の値から中を求める方法、第2巻の複素指数関数])[
  #plan[
    級数の解の係数は、縁の値の積分です。その積分を級数に入れて、和を先に計算すれば、1回の積分が残ります。円の和は、複素指数関数で書くと等比級数になります。

    球では、軸の上で $P_l (1) = 1$ なので、$sum (2 l + 1) t^l P_l (x)$ を計算すればよいことになります。母関数は $sum t^l P_l$ なので、$l$ をかけた和を作る操作を考えます。

    (3) は、2つの重みが正で、縁の値が一定なら中も同じ値になることを使います。
  ]
  #solve[
    #strong[(1)]　円の中の解は、$t = r \/ a$ を使うと次の級数で、係数は縁の値 $f$ のフーリエ係数です。
    $ u = a_0 / 2 + sum_(m = 1)^infinity t^m (a_m cos m phi + b_m sin m phi) $
    $a_m$ と $b_m$ の積分をひとまとめにして、$cos m phi cos m phi' + sin m phi sin m phi' = cos m(phi - phi')$ を使います。
    $ a_m cos m phi + b_m sin m phi = 1 / pi integral_0^(2 pi) f(phi') cos m(phi - phi') dif phi' $
    $a_0 \/ 2$ は $1 \/ (2 pi) integral f dif phi'$ です。$psi = phi - phi'$ と書いて、和と積分の順序を入れかえると、重みは次の和になります。
    $ K_1 = 1 + 2 sum_(m = 1)^infinity t^m cos m psi $

    $t^m cos m psi$ は、$zeta = t ee^(ii psi)$ とおくと $zeta^m$ の実部です。$abs(zeta) = t < 1$ なので、等比級数の和 $sum_(m = 1)^infinity zeta^m = zeta \/ (1 - zeta)$ が使えます。
    $ K_1 = op("Re") (1 + (2 zeta) / (1 - zeta)) = op("Re") (1 + zeta) / (1 - zeta) $
    実部を取り出すため、分母と分子に $1 - overline(zeta)$ をかけます。分子は $1 - abs(zeta)^2 + (zeta - overline(zeta))$ で、$zeta - overline(zeta)$ は実部をもちません。分母は $abs(1 - zeta)^2 = 1 - 2 t cos psi + t^2$ です。
    $ K_1 = (1 - t^2) / (1 - 2 t cos psi + t^2) $

    #kotae[$K_1 = (1 - t^2) \/ (1 - 2 t cos psi + t^2)$。]

    #strong[(2)]　縁の値を $V(x) = sum c_l P_l (x)$ と展開すると、中の値は $sum c_l (r \/ R)^l P_l (cos theta)$ です。$z$ 軸の上では $r = t R$、$cos theta = 1$ で、$P_l (1) = 1$ なので、$u = sum c_l t^l$ です。ここに係数の式 $c_l = ((2 l + 1) \/ 2) integral V P_l dif x$ を入れ、和を先にとります。
    $ u = 1 / 2 integral_(-1)^1 [sum_(l = 0)^infinity (2 l + 1) t^l P_l (x)] V(x) dif x, quad K_2 = sum_(l = 0)^infinity (2 l + 1) t^l P_l (x) $

    母関数 $g = (1 - 2 x t + t^2)^(-1 \/ 2) = sum t^l P_l$ を使います。$l$ をかけるには、$t$ で微分してから $t$ をかければよいので（$t thin upright(d) t^l \/ upright(d) t = l t^l$）、重みは $g$ から次のように作れます。
    $ K_2 = g + 2 t (partial g) / (partial t) $
    $g$ の微分は、合成関数の微分で次のようになります。
    $ (partial g) / (partial t) = -1 / 2 (1 - 2 x t + t^2)^(-3 \/ 2) (-2 x + 2 t) = (x - t) / (1 - 2 x t + t^2)^(3 \/ 2) $
    $g$ も分母を $3 \/ 2$ 乗にそろえて足すと、分子の $x t$ の項が打ち消し合います。
    $ K_2 = ((1 - 2 x t + t^2) + 2 t (x - t)) / (1 - 2 x t + t^2)^(3 \/ 2) = (1 - t^2) / (1 - 2 x t + t^2)^(3 \/ 2) $

    #kotae[$K_2 = (1 - t^2) \/ (1 - 2 x t + t^2)^(3 \/ 2)$。]

    #strong[(3)]　#strong[最大と最小]　どちらの分母も、中の式は $cos psi <= 1$、$x <= 1$ から $1 - 2 t + t^2 = (1 - t)^2$ 以上で、正です。分子も正なので、重み $K_1$、$K_2$ はどこでも正です。

    縁の値がどこでも1なら、解は一意なので、中もどこでも $u = 1$ です。これを (1)(2) の式に入れると、重みの平均は1だとわかります。
    $ 1 / (2 pi) integral_0^(2 pi) K_1 dif phi' = 1, quad 1 / 2 integral_(-1)^1 K_2 dif x = 1 $
    縁の値の最小を $u_"min"$ とします。円の式から、$u_"min"$ に重みの平均1をかけたものを引くと、次のようになります。
    $ u - u_"min" = 1 / (2 pi) integral_0^(2 pi) K_1 (f(phi') - u_"min") dif phi' >= 0 $
    $K_1$ も、かっこの中も、0以上だからです。最大についても、$u_"max" - u >= 0$ が同じように出ます。球の軸の上の点でも、$K_2$ で同じ計算ができます（軸の上にない点は、その点を通る別の直径で考えます。そのとき、縁の値は、その直径のまわりに1周ならした平均でおきかえます）。

    #par(justify: false)[#strong[近い点と遠い点]　いちばん近い点では $cos psi = 1$、$x = 1$、いちばん遠い点では $cos psi = -1$、$x = -1$ です。分母は $(1 - t)^2$ と $(1 + t)^2$、球ではその $3 \/ 2$ 乗になります。$t = 1 \/ 2$ では $(1 + t) \/ (1 - t) = 3$ なので、重みの比は次のとおりです。]
    $ "円": ((1 + t) / (1 - t))^2 = 9, quad quad "球": ((1 + t) / (1 - t))^3 = 27 $
    図1のように、球のほうが、近くの縁の値にずっと強く引かれます。

    #zu([1], fig1, [$t = 1 \/ 2$ の点での重み。横は、いちばん近い縁の点から測った角（円では $abs(psi)$、球では $theta$）。点線は、中心の点（$t = 0$）の重みで、どの向きでも1。])

    #strong[上半分と下半分で値が違う球面]　(2) の式に $V = V_0$（$x > 0$）、$V = -V_0$（$x < 0$）を入れます。積分に要る原始関数は、次の微分からわかります。
    $ (dif) / (dif x) (1 - 2 x t + t^2)^(-1 \/ 2) = t (1 - 2 x t + t^2)^(-3 \/ 2) $
    端の値は、$x = 1$ で $1 \/ (1 - t)$、$x = 0$ で $1 \/ sqrt(1 + t^2)$、$x = -1$ で $1 \/ (1 + t)$ です。
    $ u &= V_0 (1 - t^2) / 2 dot 1 / t [(1 / (1 - t) - 1 / sqrt(1 + t^2)) - (1 / sqrt(1 + t^2) - 1 / (1 + t))] \
      &= V_0 (1 - t^2) / (2 t) [2 / (1 - t^2) - 2 / sqrt(1 + t^2)] = V_0 / t [1 - (1 - t^2) / sqrt(1 + t^2)] $
    2行目では、$1 \/ (1 - t) + 1 \/ (1 + t) = 2 \/ (1 - t^2)$ を使いました。

    $t$ が小さいときは、$(1 + t^2)^(-1 \/ 2) = 1 - t^2 \/ 2 + 3 t^4 \/ 8 - dots$ に $1 - t^2$ をかけて、$t^4$ まで計算します。
    $ (1 - t^2) (1 + t^2)^(-1 \/ 2) = 1 - 3 / 2 t^2 + 7 / 8 t^4 - dots quad "より" quad u = V_0 (3 / 2 t - 7 / 8 t^3 + dots) $
    $t = 3 \/ 4$ では、$1 - t^2 = 7 \/ 16$、$sqrt(1 + t^2) = 5 \/ 4$ なので、次の値になります。
    $ u = 4 / 3 V_0 (1 - 7 / 16 dot 4 / 5) = 4 / 3 dot 13 / 20 V_0 = 13 / 15 V_0 approx 0.867 V_0 $

    #kotae[重みが正で、その平均が1だから、中の値は縁の最大と最小のあいだ。重みの比は、円で 9 倍、球で 27 倍。\ 半球の問題では $u = (V_0 \/ t) [1 - (1 - t^2) \/ sqrt(1 + t^2)] = V_0 (3 t \/ 2 - 7 t^3 \/ 8 + dots)$、$t = 3 \/ 4$ で $(13 \/ 15) V_0 approx 0.867 V_0$。]
  ]
  #verify(
    unit: [$t$、$psi$、$x$ には単位がないので、重みにも単位がありません。$dif phi' \/ (2 pi)$ と $dif x \/ 2$ にも単位がなく、$u$ は縁の値と同じ単位です。],
    limit: [$t = 0$ では $K_1 = K_2 = 1$ で、中心の値は、縁の値の（円の1周、球面の全体での）平均です。$t -> 1$ では、半球の式は $u -> V_0$ となり、すぐ上の球面の値に近づきます。],
    number: [$t = 1 \/ 2$ のとき、いちばん近い点の重みを、和をとる前の級数で計算します。
      $ "円": 1 + 2 (1 / 2 + 1 / 4 + dots) = 3, quad "球": 1 + 3 / 2 + 5 / 4 + 7 / 8 + dots = 6 $
      答えの式の $0.75 \/ 0.25$ と $0.75 \/ 0.125$ に、それぞれ等しくなります。また、半球の式の係数 $3 \/ 2$ と $-7 \/ 8$ は、段の形の関数を $P_l$ で展開した係数そのものです。],
  )
  #pitfall[
    #slip([(1) で、$a_0 \/ 2$ の項も $m >= 1$ の項と同じ形にして、$K_1 = 2 sum_(m = 0)^infinity t^m cos m psi$ とする], [定数の項の係数は $a_0 \/ 2$ で、ほかの項の半分です。], [中心の重みが2になります。縁がどこでも1のとき、中心の値が2になるので気づけます。])
    #slip([(2) で、$2 l + 1$ をかけ忘れ、母関数 $g$ をそのまま重みにする], [展開の係数 $c_l$ には、$(2 l + 1) \/ 2$ がついています。], [縁がどこでも1なら、この重みでも正しい値1が出るので、この確かめでは気づけません。半球の問題では $V_0 (sqrt(1 + t^2) - 1) \/ t$ となり、$t -> 1$ で約 $0.41 V_0$ にしかなりません。])
    #slip([(3) で、球の重みの比も円と同じ9倍とする], [球の分母は $3 \/ 2$ 乗です。], [$t = 1 \/ 2$ で、$K_2$ の値は 6 と $2 \/ 9$ です。この2つの比をとると 27 になります。])
  ]
  #further[
    (1) の式は、ポアソンの積分公式と呼ばれます。球の中の、軸の上にない点でも、$x$ を2つの向きのなす角の $cos$ にかえれば同じ形の重みで書けます。これを、点の源への応答から導く方法は、第27巻第6節「ポアソン方程式のグリーン関数」で扱います。
  ]
]
