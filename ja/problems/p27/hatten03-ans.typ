#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：線電荷と同じ高さ z = z0 = d/2 での φ（λ/(2πε0) を単位）。横は x/d。
// 閉じた形 ½ ln[(cosh πq − cos 2πa)/(cosh πq − 1)]（a = 1/2 なので cos 2πa = −1）、近く ln(2/(πq))、遠く 2 e^{−πq}（q = |x|/d）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.2
  let sy = 0.85
  let st = (paint: c.sub, thickness: 0.5pt)
  let full(q) = 0.5 * calc.ln((calc.cosh(calc.pi * q) + 1) / (calc.cosh(calc.pi * q) - 1))
  line((-0.15, 0), (1.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.5), (0, 3.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x \/ d$])
  content((0, 3.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$phi$（$lambda \/ (2 pi epsilon_0)$ を1として）])
  for k in (0.5, 1) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (1, 2, 3) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(q => 2 * calc.exp(-calc.pi * q), 0, 1.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.green, thickness: 1.2pt, dash: "dotted"))
  fplot(q => calc.ln(2 / (calc.pi * q)), 0.0235, 0.75, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(full, 0.0235, 1.2, sx: sx, sy: sy, n: 240, stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.13 * sx, 2.25 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[(2) の式])
  content((0.74 * sx, -0.26 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[近くの形])
  content((0.02 * sx, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[遠くの形])
})

#solution([3], level: "hatten", title: [接地した2枚の板のあいだの線電荷], aim: [片方の向きを固有関数で展開し、もう片方の向きをグリーン関数で解くこと。級数を対数にまとめて近くと遠くを読み、恒等式から電荷の合計だけを取り出すこと。], fuda: "27-5, 27-6, 27-8, 25-5", back: [第8節の固有関数展開と完全性の関係、第5節のつなぎの条件、第6節のグリーンの第2の恒等式と平面のグリーン関数、第25巻の複素数の対数])[
  #plan[
    板の上で0になる条件は $z$ の向きにあるので、$z$ を $sin(n pi z \/ d)$ で展開します。すると、係数ごとに、$x$ だけの「1点の源への応答」の問題になり、つなぎの条件で解けます。

    (2) は、$sin$ の積を $cos$ の差に直すと、$ee^(-n pi abs(x) \/ d) cos n theta$ は、複素数 $w$ の $n$ 乗の実部です。(3) は、$phi$ の値でなく、下の板での傾きの合計だけが欲しいので、下の板で1、上の板で0になる調和な関数を選びます。
  ]
  #solve[
    #strong[(1)]　$k_n = n pi \/ d$ とし、$phi = sum_n f_n (x) sin k_n z$ とおきます。源の $delta(z - z_0)$ も、同じ関数の和で書けます（完全性の関係）。
    $ delta(z - z_0) = 2 / d sum_(n = 1)^infinity sin k_n z_0 sin k_n z $
    もとの式に入れて、$sin k_n z$ の係数を比べます。
    $ f''_n - k_n^2 f_n = -(2 lambda) / (epsilon_0 d) sin (k_n z_0) thin delta(x) $

    $x != 0$ では右辺が0なので、$f_n$ は $ee^(k_n x)$ と $ee^(-k_n x)$ の重ね合わせです。$abs(x) -> infinity$ で0に近づき、$x = 0$ でつながるのは $f_n = A_n ee^(-k_n abs(x))$ です。

    $x = 0$ をはさむ短い区間で積分すると、傾きの飛びが右辺の係数に等しくなります。傾きは、$x = 0$ のすぐ右で $-k_n A_n$、すぐ左で $k_n A_n$ なので、次の式から $A_n$ が決まります。
    $ -2 k_n A_n = -(2 lambda) / (epsilon_0 d) sin k_n z_0, quad A_n = lambda / (epsilon_0 d k_n) sin k_n z_0 = lambda / (pi epsilon_0 n) sin (n pi z_0) / d $

    #kotae[$phi = (lambda \/ (pi epsilon_0)) sum_(n = 1)^infinity (1 \/ n) sin(n pi z_0 \/ d) sin(n pi z \/ d) thin ee^(-n pi abs(x) \/ d)$]

    #strong[(2)]　$q = ee^(-pi abs(x) \/ d)$、$theta_plus.minus = pi (z plus.minus z_0) \/ d$ とおきます。$sin A sin B = (cos(A - B) - cos(A + B)) \/ 2$ を使うと、級数は、同じ形の2つの和の差になります。
    $ phi = lambda / (2 pi epsilon_0) [sum_n q^n / n cos n theta_- - sum_n q^n / n cos n theta_+] $

    $w = q ee^(ii theta)$ とおくと、$q^n cos n theta$ は $w^n$ の実部です。$x != 0$ なら $abs(w) = q < 1$ なので、与えられた式が使えます。複素数の対数の実部は、絶対値の対数です。
    $ sum_(n = 1)^infinity q^n / n cos n theta = op("Re") [-ln(1 - w)] = -ln abs(1 - q ee^(ii theta)) = -1 / 2 ln(1 - 2 q cos theta + q^2) $
    2つの差は、対数の中の割り算になります。$(1 + q^2) \/ (2 q) = cosh(pi x \/ d)$ なので、分子と分母をそれぞれ $2 q$ で割ると、次の形にまとまります。
    $ phi = lambda / (4 pi epsilon_0) ln (cosh(pi x \/ d) - cos(pi (z + z_0) \/ d)) / (cosh(pi x \/ d) - cos(pi (z - z_0) \/ d)) $
    級数は $x = 0$ の上では収束がおそいのですが、この式は、線電荷の点を除いて、$x = 0$ でもそのまま使えます。

    #strong[線のすぐ近く]　$cosh a - cos b$ は、$a$ と $b$ が小さいとき、2次までの近似で $(a^2 + b^2) \/ 2$ です。$s^2 = x^2 + (z - z_0)^2$ なので、分母はおよそ $pi^2 s^2 \/ (2 d^2)$ になります。分子では $x = 0$、$z = z_0$ とおけて、$1 - cos(2 pi z_0 \/ d) = 2 sin^2 (pi z_0 \/ d)$ です。
    $ phi approx lambda / (4 pi epsilon_0) ln (4 d^2 sin^2 (pi z_0 \/ d)) / (pi^2 s^2) = -lambda / (2 pi epsilon_0) ln s + lambda / (2 pi epsilon_0) ln((2 d) / pi sin (pi z_0) / d) $
    1つ目の項は、板がないときの線電荷のポテンシャルです。板のはたらきは、近くでは定数を足すことだけです。

    #strong[遠く]　$q$ がとても小さいので、(1) の級数は、$n = 1$ の項だけでほとんど決まります。
    $ phi approx lambda / (pi epsilon_0) sin (pi z_0) / d sin (pi z) / d thin ee^(-pi abs(x) \/ d) $
    $abs(x)$ が $d$ だけ増えるごとに、$ee^(-pi) approx 0.043$ 倍になります。板がないときの $-(lambda \/ (2 pi epsilon_0)) ln s$ は、遠くで0に近づくことさえなく、ゆっくり変わり続けます。板に現れる逆の電荷が、線電荷の場をほとんど打ち消すのです（図2）。

    #zu([2], fig2, [$z_0 = d \/ 2$ のときの、線電荷と同じ高さでの $phi$（青の実線）。線の近くでは対数の形（橙の破線）、$x$ が $d$ の半分をこえると、指数関数の形（緑の点線）とほとんど重なる。])

    #kotae[$phi = (lambda \/ (4 pi epsilon_0)) ln(C_+ \/ C_-)$、$C_plus.minus = cosh(pi x \/ d) - cos(pi (z plus.minus z_0) \/ d)$。\ 近く：$-(lambda \/ (2 pi epsilon_0)) ln s$ と、定数の和。遠く：$(lambda \/ (pi epsilon_0)) sin(pi z_0 \/ d) sin(pi z \/ d) ee^(-pi abs(x) \/ d)$ で、板がないときの対数とちがい、指数関数で小さくなる。]

    #strong[(3)]　グリーンの第2の恒等式を、$-X <= x <= X$、$0 <= z <= d$、$y$ の向きの長さ1の箱に使います。
    $ integral_V (u nabla^2 v - v nabla^2 u) dif V = integral.surf_S (u (partial v) / (partial n) - v (partial u) / (partial n)) dif S $
    $u = phi$ とし、$v$ には、下の板で1、上の板で0になり、ラプラス方程式を満たす $v = 1 - z \/ d$ を選びます。

    #strong[左辺]　$nabla^2 v = 0$ で、$nabla^2 phi$ は線電荷の場所のデルタ関数です。$v$ の線電荷の場所での値が取り出されます。
    $ integral_V (-v nabla^2 phi) dif V = lambda / epsilon_0 (1 - z_0 / d) $

    #strong[右辺]　板の上では $phi = 0$ なので、$u partial v \/ partial n$ の項は消えます。上の板では $v = 0$ なので、残りの項も消えます。$x = plus.minus X$ の面では、$phi$ も傾きも $ee^(-pi X \/ d)$ のように小さくなるので、$X -> infinity$ で消えます。$y$ に垂直な2つの面では、何も $y$ によらないので、$y$ の向きの微分は0です。

    残るのは下の板です。箱から見た外向きの法線は $-z$ の向きなので、$partial phi \/ partial n = -partial phi \/ partial z$ です。$v = 1$ を入れると、恒等式は次のようになります。
    $ lambda / epsilon_0 (1 - z_0 / d) = integral_(-infinity)^infinity lr((partial phi) / (partial z) |)_(z = 0) dif x $

    #strong[電荷にする]　導体の表面の電荷密度は、導体から外（$+z$ の向き）へ向かう電場の $epsilon_0$ 倍です。$sigma = epsilon_0 E_z = -epsilon_0 partial phi \/ partial z$ なので、$x$ で積分すると合計が出ます。
    $ lambda_1 = integral_(-infinity)^infinity sigma dif x = -epsilon_0 dot lambda / epsilon_0 (1 - z_0 / d) = -lambda (1 - z_0 / d) $

    #strong[級数から]　(1) を $z$ で微分して $z = 0$ とおくと、$n$ 番目の項に $n pi \/ d$ がかかり、$1 \/ n$ と打ち消し合います。
    $ sigma = -lambda / d sum_(n = 1)^infinity sin (n pi z_0) / d thin ee^(-n pi abs(x) \/ d) $
    $integral_(-infinity)^infinity ee^(-n pi abs(x) \/ d) dif x = 2 d \/ (n pi)$ を使って、項ごとに積分します。最後に、与えられた和で $theta = pi z_0 \/ d$ とおきます。
    $ lambda_1 = -(2 lambda) / pi sum_(n = 1)^infinity 1 / n sin (n pi z_0) / d = -(2 lambda) / pi dot 1 / 2 (pi - (pi z_0) / d) = -lambda (1 - z_0 / d) $

    #kotae[$lambda_1 = -lambda (1 - z_0 \/ d)$。第2の恒等式（$v = 1 - z \/ d$）でも、級数の項ごとの積分でも、同じ値。]
  ]
  #verify(
    unit: [$lambda \/ epsilon_0$ は (C/m)/(F/m) $=$ C/F $=$ V で、$ln$、$cosh$、$cos$ の中には単位がないので、$phi$ は V です。(3) では、$sigma$（C/m²）を $x$ で積分して C/m になります。],
    limit: [上の板を遠ざけて $d -> infinity$ とすると、$cosh$ と $cos$ の中が小さくなり、(2) と同じ近似が使えます。
      $ phi -> lambda / (4 pi epsilon_0) ln (x^2 + (z + z_0)^2) / (x^2 + (z - z_0)^2) $
      線電荷と、下の板について折り返した点の像 $-lambda$ のポテンシャルです。$lambda_1 -> -lambda$ となり、これも板が1枚のときと同じです。],
    number: [線電荷がまん中（$z_0 = d \/ 2$）なら $lambda_1 = -lambda \/ 2$ です。上の板の分は、対称性から、$z_0$ を $d - z_0$ にかえた $-lambda z_0 \/ d$ で、2枚の合計はいつも $-lambda$ です。板の外へもれる電気力線がないことと合っています。],
  )
  #pitfall[
    #slip([(1) で、傾きの飛びを $-k_n A_n$ とする（片側だけ数える）], [$x = 0$ の右と左の両方で傾きが変わるので、飛びは $-2 k_n A_n$ です。], [$phi$ が2倍になります。線のすぐ近くで、$ln s$ の係数が $-lambda \/ (pi epsilon_0)$ になり、線電荷のまわりのガウスの法則と合いません。])
    #slip([(2) の遠くの形を、板がないときと同じ $ln$ とみる], [遠くから見ると、線電荷と、板に現れた $-lambda$ の電荷が打ち消し合います。], [(2) の式の対数の中は、$abs(x) -> infinity$ で1に近づき、$phi -> 0$ になります。])
    #slip([(3) で、電荷密度を $sigma = +epsilon_0 partial phi \/ partial z$ とする], [$partial phi \/ partial z$ は、電場の成分の符号をかえたものです。], [$lambda_1$ が、線電荷と同じ符号の $+lambda (1 - z_0 \/ d)$ になります。線電荷に近い板には、逆の符号の電荷が引き寄せられるはずです。])
  ]
  #further[
    点電荷でも、$v = 1 - z \/ d$ を使う (3) の計算はそのまま成り立ち、下の板の電荷は $-q (1 - z_0 \/ d)$ です。電荷が板のあいだを速さ $V$ で動くと、板の電荷は $q V \/ d$ の割合で変わり、外の回路に電流が流れます。放射線の粒を電気の信号として数える装置は、このしくみを使っています。
  ]
]
