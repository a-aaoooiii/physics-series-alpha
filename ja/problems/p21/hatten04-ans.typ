#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// F(y) = Σ (−1)^m y^m/(m!)²。x = ωs/c とすると y = x²/4
#let F(y) = {
  let sum = 0.0
  let term = 1.0
  for m in range(12) {
    sum += term
    term = -term * y / ((m + 1) * (m + 1))
  }
  sum
}
// −df/dx（x = ωs/c）：Σ_{m≥1} (−1)^{m+1} (x/2)^{2m−1}/(m!(m−1)!)
#let G(x) = {
  let sum = 0.0
  let term = x / 2
  for m in range(1, 13) {
    sum += term
    term = -term * (x * x / 4) / (m * (m + 1))
  }
  sum
}

// 図1：左 缶の断面（0 < ωt < π/2）。電場（青、上向き、軸の近くで強い）、磁場（緑：右側は ⊙、左側は ⊗。B_φ < 0）、S（赤、外向き）
// 右 f(s)（電場）と、磁場の大きさ −(c/ω)f′(s) のグラフ。横軸は ωs/c、壁は 2.405
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let odot(p, r: 0.1, col: c.green) = {
    circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
    circle(p, radius: r * 0.28, fill: col, stroke: none)
  }
  let otimes(p, r: 0.1, col: c.green) = {
    let (x, y) = p
    let e = r * 0.68
    circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
    line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
    line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
  }
  let a = 2.1
  let h = 1.9
  rect((-a, 0), (a, h), stroke: (paint: c.ink, thickness: 2.2pt))
  line((0, -0.3), (0, h + 0.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((0, h + 0.4), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$ 軸])
  for x in (-1.5, -0.95, -0.4, 0.4, 0.95, 1.5) {
    let len = 1.2 * F(calc.pow(2.405 * x / a / 2, 2))
    arr((x, 0.95 - len / 2), (x, 0.95 + len / 2), color: c.blue, w: 1.1pt, s: 0.45)
  }
  content((-0.32, 1.35), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  for x in (0.68, 1.22, 1.78) {
    odot((x, 1.62))
    otimes((-x, 1.62))
  }
  content((1.78, 1.46), anchor: "north", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  for sg in (1, -1) {
    arr((sg * 0.5, 0.22), (sg * 1.05, 0.22), color: c.red, w: 1.2pt, s: 0.5)
    arr((sg * 1.25, 0.22), (sg * 1.75, 0.22), color: c.red, w: 1.2pt, s: 0.5)
  }
  content((0, 0.22), anchor: "center", lab(size: 8.5pt, fill: c.red)[$bold(S)$])
  content((0, -0.42), anchor: "north", lab(size: 8.5pt)[$0 < omega t < pi \/ 2$ の場])
  // 右
  group({
    translate((4.4, 0))
    let sx = 1.6
    let sy = 1.75
    xy-axes(x0: 0, x1: 2.75, y0: 0, y1: 1.08, sx: sx, sy: sy, xt: (1, 2), yt: (0.5, 1), xl: [$omega s \/ c$], yl: [])
    line((2.405 * sx, 0), (2.405 * sx, 1.08 * sy), stroke: (paint: c.ink, thickness: 1.4pt))
    content((2.405 * sx + 0.08, 1.02 * sy), anchor: "west", lab(size: 8.5pt)[壁])
    fplot(x => F(x * x / 4), 0, 2.405, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
    fplot(G, 0, 2.405, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.4pt, dash: "dashed"))
    content((0.62 * sx, 0.97 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$f$（電場）])
    content((2.405 * sx + 0.1, 0.52 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[$-(c \/ omega) f'$（磁場）])
  })
})

#solution([4], level: "hatten", title: [閉じた缶の中で、振動し続ける場], aim: [ファラデーの法則とアンペール-マクスウェルの法則を組み合わせて1つの関数の式にし、べき級数で解いて、交互に符号の変わる和を上と下からはさむこと。], fuda: "21-2, 21-3, 21-4, 2-5", back: [第3節のマクスウェル方程式の積分の形、第2節の変位電流、第4節のポインティングの定理、第2巻第5節のべき級数])[
  #plan[
    変わる磁場が電場の $s$ による違いをつくり、変わる電場（変位電流）が磁場をつくります。2つの法則を、細い長方形と円に使って、$E_z$ と $B_phi$ の微分の式にします。$B_phi$ を消すと $f$ だけの式になり、べき級数の係数を順に決められます。

    (2) は、$f(a) = 0$ となるいちばん小さい $omega$ を探します。級数は符号が交互に変わるので、数項で値の上と下がわかります。(3) は、ポインティングの定理を缶の中で使い、壁を通る流れを調べます。
  ]
  #solve[
    #strong[(1)]　#strong[ファラデーの法則]　軸を含む面の中に、$s$ から $s + Delta s$ まで、高さ $h$ の細い長方形をとります。$bold(e)_z times bold(e)_s = bold(e)_phi$ なので、法線を $bold(e)_phi$ の向きにとると、まわる向きは「$s$ の辺を上へ、$s + Delta s$ の辺を下へ」です。上下の辺では、電場が辺に垂直なので、線積分は0です。
    $ h E_z (s, t) - h E_z (s + Delta s, t) = -(partial B_phi) / (partial t) h Delta s $
    両辺を $-h Delta s$ で割り、$Delta s -> 0$ とすると、1つめの式が出ます。
    $ (partial E_z) / (partial s) = (partial B_phi) / (partial t) $

    #strong[アンペール-マクスウェルの法則]　軸を中心とする半径 $s$ の円板では、電流が0なので
    $ 2 pi s B_phi = 1 / c^2 (upright(d)) / (upright(d) t) integral_0^s E_z (s', t) 2 pi s' dif s' $
    です（$mu_0 epsilon_0 = 1 \/ c^2$ を使いました）。両辺を $2 pi$ で割って $s$ で微分すると、微積分の基本定理から
    $ (partial (s B_phi)) / (partial s) = s / c^2 (partial E_z) / (partial t) $
    です。残りの2つの式 $op("div") bold(E) = 0$、$op("div") bold(B) = 0$ は、$E_z$ が $z$ によらず、$B_phi$ が軸のまわりの角によらないので、はじめから成り立っています。

    #strong[磁場を消す]　1つめの式に $E_z = E_0 f cos omega t$ を入れると、$partial B_phi \/ partial t = E_0 f'(s) cos omega t$ です（$f'$ は $s$ での微分）。$t = 0$ で磁場が0なので、時間で積分して
    $ B_phi (s, t) = E_0 / omega f'(s) sin omega t $
    です。2つめの式に入れると、左辺は $(E_0 \/ omega)(s f')' sin omega t$、右辺は $-(omega s \/ c^2) E_0 f sin omega t$ です。共通の $E_0 sin omega t$ を落とし、$omega$ をかけると、$f$ だけの式になります。
    $ (s f')' = -(omega / c)^2 s f $

    #strong[べき級数で解く]　$f = a_0 + a_1 s + a_2 s^2 + dots$ とおいて、係数を決めます。左辺の計算を、$s^k$ の項について行うと
    $ (s dot k s^(k - 1))' = (k s^k)' = k^2 s^(k - 1) $
    なので、左辺の $s^(k - 1)$ の係数は $k^2 a_k$ です。右辺の $s^(k - 1)$ の係数は、$k >= 2$ なら $-(omega \/ c)^2 a_(k - 2)$ で、$k = 1$ なら0です。両辺を比べて
    $ a_1 = 0, quad a_k = -1 / k^2 (omega / c)^2 a_(k - 2) quad (k >= 2) $
    です。$a_1 = 0$ から、奇数番めの係数はすべて0です。

    偶数番めは、$f(0) = 1$ から $a_0 = 1$ で、$k = 2 m$ とおくと、1つ進むたびに
    $ -1 / (2 m)^2 (omega / c)^2 = -1 / m^2 (omega / (2 c))^2 $
    がかかります。$m = 1, 2, 3, dots$ と順にかけていくと、分母は $(m !)^2$ になります。
    $ f(s) = sum_(m = 0)^infinity (-1)^m / (m !)^2 ((omega s) / (2 c))^(2 m) = 1 - ((omega s) / (2 c))^2 + 1 / 4 ((omega s) / (2 c))^4 - 1 / 36 ((omega s) / (2 c))^6 + dots $
    となりの項との比は、大きさが $(omega s \/ 2 c)^2 \/ m^2$ で、$m$ が大きくなると0に近づきます。だから、この級数は、どんな $s$ でも収束します。

    #kotae[$f(s) = sum_(m = 0)^infinity (-1)^m \/ (m !)^2 dot (omega s \/ 2 c)^(2 m)$、$B_phi = (E_0 \/ omega) f'(s) sin omega t$。]

    #strong[(2)]　$y = (omega a \/ 2 c)^2$ とおくと、壁の条件 $f(a) = 0$ は
    $ F(y) = 1 - y + y^2 / 4 - y^3 / 36 + y^4 / 576 - y^5 / 14400 + dots = 0 $
    です。$y$ は $omega$ とともに大きくなるので、いちばん小さい正の解 $y$ を探します。

    #strong[解の場所]　まず、$0 < y < 2$ では $F$ が減り続けることを確かめます。
    $ F'(y) = -1 + y / 2 - y^2 / 12 + y^3 / 144 - dots $
    符号が交互に変わり、項の大きさは順に小さくなっていきます（$y < 2$ なら、2つめの項も1より小さい）。このような和では、項を1つずつ足していくと、増える・減るを交互にくり返し、動く幅はだんだんせまくなります。だから、最後に落ち着く値は、ある項まで足した値と、次の項まで足した値の、いつもあいだにあります。

    1項めまでの値は $-1$、2項めまでの値は $-1 + y \/ 2$ なので、$-1 < F'(y) < -1 + y \/ 2 < 0$ です。したがって、$0 < y < 2$ で $F = 0$ となるのは、多くても1か所です。

    整数の $y$ を入れてみると、$F(1) = 1 - 1 + 0.25 - 0.028 + 0.002 approx 0.224$、$F(2) approx -0.197$ なので、解は1と2のあいだにあります。まん中の近くを調べます。
    $ F(1.4) &= 1 - 1.4 + 0.49 - 0.0762 + 0.0067 - 0.0004 + dots approx +0.020 \
      F(1.5) &= 1 - 1.5 + 0.5625 - 0.0938 + 0.0088 - 0.0005 + dots approx -0.023 $
    残した最後の項の次の項（$m = 6$）は $1.5^6 \/ 720^2 approx 2 times 10^(-5)$ なので、小数第3位までの値には響きません。符号が変わるので、解は $1.4 < y < 1.5$ にあります。

    $omega a \/ c = 2 sqrt(y)$ です。$1.183^2 < 1.4$、$1.225^2 > 1.5$ なので、$sqrt(1.4) > 1.183$、$sqrt(1.5) < 1.225$ から
    $ 2.366 < (omega a) / c < 2.450 $
    です。幅は 0.084 で、0.1 より小さくなっています。

    #strong[振動数]　角振動数を $2 pi$ で割ったものが振動数なので、$omega a \/ c$ に次の値をかければ、$a = 0.12$~m の缶の振動数になります。
    $ c / (2 pi a) = (3.0 times 10^8) / (2 pi times 0.12) approx 3.98 times 10^8 "Hz" $
    下は切り捨て、上は切り上げて、0.94 GHz と 0.98 GHz のあいだです。

    #strong[高さによらない理由]　(1) の2つの式にも、側面の壁の条件にも、$d$ が出てきません。場が $z$ によらず、電場が上下の壁に垂直なので、上下の壁の条件（壁にそった電場が0）は、どんな高さでも、はじめから満たされているからです。

    #kotae[$2.366 < omega a \/ c < 2.450$。$a = 12$~cm では 0.94 GHz 以上 0.98 GHz 以下。\ 電場が $z$ によらず上下の壁に垂直なので、高さの条件がつかない。]

    #strong[(3)]　#strong[合計が変わらないこと]　缶の中には電流がないので、$bold(J) dot bold(E) = 0$ です。ポインティングの定理から、缶の中のエネルギー $U$ の減る割合は、壁のすぐ内側の面を通って出ていくエネルギーに等しくなります。

    $bold(e)_z times bold(e)_phi = -bold(e)_s$ なので、ポインティングベクトルは
    $ bold(S) = 1 / mu_0 E_z B_phi (bold(e)_z times bold(e)_phi) = -(E_z B_phi) / mu_0 bold(e)_s $
    です。$s$ の向きの成分しかないので、上下の壁を通る流れは0です。側面の壁では $E_z = 0$ なので、ここでも $bold(S) = bold(0)$ です。どの壁からもエネルギーは出入りせず、$U$ は一定です。

    #strong[1/4周期の流れ]　$0 < omega t < pi \/ 2$ では、$cos omega t > 0$、$sin omega t > 0$ です。(2) で見たように、$F$ は $0 < y < 2$ で減り続け、壁（$y < 1.5$）ではじめて0になります。だから、缶の中（$0 < s < a$）では $f > 0$、$f' < 0$ です。

    すると、$E_z = E_0 f cos omega t > 0$、$B_phi = (E_0 \/ omega) f' sin omega t < 0$ なので、$S_s = -E_z B_phi \/ mu_0$ は正です。エネルギーは、軸の近くから、側面の壁の側へ流れます（図1）。

    $t = 0$ では磁場が0で、エネルギーは、すべて電場のものです。電場は軸の上でいちばん強いので、エネルギーは軸の近くに集まっています。1/4周期のあとは電場が0で、エネルギーは、すべて磁場のものです。磁場は軸の上で0（$f'(0) = 0$）なので、エネルギーは、軸から離れたところにあります。電場のエネルギーが磁場のエネルギーに変わることと、中心から外側へ移ることは、同じ1つの出来事です。

    次の1/4周期では、$cos omega t$ だけが負に変わるので、$bold(S)$ は軸へ向かい、エネルギーは中心へ戻ります。

    #zu([1], fig1, [左：$0 < omega t < pi \/ 2$ の場を、軸を含む断面で見た図。電場（青）と磁場（緑。右側で手前向き、左側で向こう向き）から、$bold(S)$（赤）は外向きになる。右：電場の形 $f$（実線）と磁場の形 $-(c \/ omega) f'$（破線）。電場は軸の上でいちばん強く、磁場は軸の上で0。])

    #kotae[壁では $bold(S)$ の法線成分が0、中では $bold(J) dot bold(E) = 0$ なので、合計は一定。\ はじめの1/4周期は $S_s > 0$ で、軸の近く（電場のエネルギー）から外側（磁場のエネルギー）へ流れる。]
  ]
  #verify(
    unit: [$omega s$ は m/s で、速さの単位です。$c$ で割った $omega s \/ c$ は、単位のない数です。べき級数の中に入れてよい形になっています。磁場 $(E_0 \/ omega) f'$ は、V/m に s をかけて m で割った $"V·s/m"^2 = "T"$ で、磁場の単位です。],
    limit: [$omega -> 0$ では $f -> 1$ で、一様な電場（ゆっくり変わるコンデンサーの中）に戻ります。最初の補正 $-(omega s \/ 2 c)^2$ は、一様な電場の変位電流がつくる磁場 $s \/ (2 c^2) dot partial E_z \/ partial t$ から、ファラデーの法則で求めた電場のずれと同じです。],
    number: [$F(1.4)$ と $F(1.5)$ の値を直線でつないで0になるところを探すと、$y$ は約 1.447 で、$omega a \/ c$ は約 2.41 になります。くわしく計算した値は 2.405 で、求めた範囲に入っています。$a = 12$~cm では、約 0.96 GHz です。],
  )
  #pitfall[
    - 級数を $1 - y$ で止めて $y = 1$ とする誤り：$omega a \/ c = 2$、振動数は 0.80 GHz になります。捨てた次の項 $y^2 \/ 4$ が、$y = 1$ で 0.25 もあり、$F(1) approx 0.22$ が0になっていないことで気づけます。
    - (1) で、$(s f')'$ の中の $s$ を落として $f'' = -(omega \/ c)^2 f$ とする誤り：$f = cos(omega s \/ c)$ となり、壁の条件から $omega a \/ c = pi \/ 2 approx 1.57$ になります。円の周の長さが $s$ に比例することを忘れた形です。$s^2$ の係数が $-(1 \/ 2)(omega \/ c)^2$ で、級数の $-(1 \/ 4)(omega \/ c)^2$ と合わないことで気づけます。
    - 磁場も $cos omega t$ に比例するとしてしまう誤り：電場と磁場が同時に0になり、その瞬間にエネルギーがどこにもなくなります。(3) の「合計は一定」と合わないことで気づけます。
  ]
  #further[
    この級数で決まる関数は、第27巻第3節「ベッセル関数」で、円い太鼓の膜の振動にも出てきます（$f = 0$ となる最初の値が 2.405）。場が $z$ によっても変わる振動や、筒の中を進む波は、第24巻第8節「導波管」で調べます。
  ]
]
