#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：格子の層。左＝中心を通る層、右＝1つ上（下）の層。白丸は壁の上の点（値0）、数字は φ の添字（中心からずれている向きの数）
#let layer(off) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.78
  let cols = (c.red, c.orange, c.green, c.blue)
  let fills = (c.red-l, c.orange-l, c.green-l, c.blue-l)
  for i in range(-2, 3) {
    line((i * s, -2 * s), (i * s, 2 * s), stroke: (paint: c.line, thickness: 0.6pt))
    line((-2 * s, i * s), (2 * s, i * s), stroke: (paint: c.line, thickness: 0.6pt))
  }
  rect((-2 * s, -2 * s), (2 * s, 2 * s), fill: none, stroke: (paint: c.ink, thickness: 1.1pt))
  for i in range(-2, 3) {
    for j in range(-2, 3) {
      let p = (i * s, j * s)
      if calc.abs(i) == 2 or calc.abs(j) == 2 {
        circle(p, radius: 0.07, fill: white, stroke: (paint: c.sub, thickness: 0.7pt))
      } else {
        let k = off + calc.abs(i) + calc.abs(j)
        circle(p, radius: 0.23, fill: fills.at(k), stroke: (paint: cols.at(k), thickness: 0.9pt))
        content(p, anchor: "center", lab(size: 8.5pt, fill: cols.at(k))[$phi_#k$])
      }
    }
  }
})

#solution([9], level: "hyojun", title: [ほこりの舞う箱の中のポテンシャル：電荷がある場所の緩和法], display: [ほこりの舞う箱の中のポテンシャル：\ 電荷がある場所の緩和法], aim: [電荷がある場所では、中心の値がまわりの平均よりどれだけ高いかを求めること。対称性で未知の値を減らして立体の格子を解き、球面の平均から本当の値の下限を決めること。], fuda: "18-6, 17-9", back: [第6節の平均値の性質と緩和法、第17巻第9節のポアソン方程式])[
  #plan[
    電荷のない場所では、中心の値はまわりの平均と同じでした。正の電荷があると、中心のほうが高くなります。どれだけ高いかを、(1) ではガウスの法則で、(2) では差分近似で求めます。

    (3) では、箱の中心から見て「いくつの向きにずれているか」で、格子点を分けます。(4) は、(1) の式を、いちばん低い点と、箱の中心に使います。
  ]
  #solve[
    #strong[(1)]　$nabla phi = -bold(E)$ なので、球面の上の $nabla phi dot hat(bold(n))$ の平均は、球面から出ていく電場の流束にマイナスをつけて、面積 $4 pi r^2$ で割ったものです。球の中の電荷は $rho times (4 \/ 3) pi r^3$ なので、ガウスの法則から
    $ (dif macron(phi)) / (dif r) = -1 / (4 pi r^2) times 1 / epsilon_0 times 4 / 3 pi r^3 rho = -(rho r) / (3 epsilon_0) $
    です。$r$ を0に近づけると、球面の上の点はどれも $bold(c)$ に近づくので、$macron(phi)$ は $phi(bold(c))$ に近づきます。0から $r$ まで積分すると、示したい式になります。
    $ macron(phi)(r) = phi(bold(c)) - integral_0^r (rho r') / (3 epsilon_0) dif r' = phi(bold(c)) - (rho r^2) / (6 epsilon_0) $
    正の電荷があると、中心の値は、まわりの平均より $rho r^2 \/ (6 epsilon_0)$ だけ高くなります。
    #kotae[ガウスの法則から $dif macron(phi) \/ upright(d) r = -rho r \/ (3 epsilon_0)$。0から $r$ まで積分すると、示したい式になる。]

    #strong[(2)]　差分近似を $x$、$y$、$z$ の3つの向きに使って足すと、左辺は（6つのとなりの和）$- 6 phi$、右辺は $h^2 nabla^2 phi$ です。ポアソン方程式から $nabla^2 phi = -rho \/ epsilon_0$ なので
    $ (6 med "つのとなりの和") - 6 phi approx -(rho h^2) / epsilon_0 $
    です。$phi$ について解くと、次の式になります。
    $ phi approx (6 med "つのとなりの平均") + (rho h^2) / (6 epsilon_0) $
    (1) の式を $phi(bold(c)) = macron(phi)(r) + rho r^2 \/ (6 epsilon_0)$ と書き直して $r = h$ とすると、球面の平均が、6つのとなりの平均にかわっただけの、同じ形です。
    #kotae[$phi approx$（6つのとなりの平均）$+ rho h^2 \/ (6 epsilon_0)$。(1) の $r = h$ の式で、球面の平均を6つのとなりの平均に置きかえた形。]

    #strong[(3)]　箱の中心を原点にとると、内部の格子点の座標は、どの向きも $-h$、$0$、$h$ のどれかです。箱は、3つの向きを入れかえても、向きを逆にしても同じ形なので、値は「0でない座標がいくつあるか」だけで決まります。その数を添字にして、値を $phi_0$（中心、1個）、$phi_1$（6個）、$phi_2$（12個）、$phi_3$（角の近く、8個）とします（図1）。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
        layer(0), layer(1),
        [(a) 中心を通る層], [(b) 1つ上（または下）の層],
      )
    }, [格子を、$z$ に垂直な層に分けて上から見た図。白い小さな丸は壁の上の点で、値は0。(b) のもう1つ外側の層は、すべて壁の上にある。])

    となりを数えます。0でない座標の向きに動くと、一方は中心に近づき（添字が1つ減る）、もう一方は壁に着きます（値0）。0の座標の向きに動くと、2つとも添字が1つ増えます。たとえば $phi_1$ の点では、中心が1つ、壁が1つ、$phi_2$ の点が4つです。

    $rho h^2 \/ epsilon_0$ を単位にして、(2) の式の両辺を6倍すると、4つの式は次のとおりです。
    $ 6 phi_0 &= 6 phi_1 + 1 \
    6 phi_1 &= phi_0 + 4 phi_2 + 1 \
    6 phi_2 &= 2 phi_1 + 2 phi_3 + 1 \
    6 phi_3 &= 3 phi_2 + 1 $

    1つ目から $phi_0 = phi_1 + 1 \/ 6$ で、これを2つ目に入れると $5 phi_1 = 4 phi_2 + 7 \/ 6$ です。4つ目から $2 phi_3 = phi_2 + 1 \/ 3$ で、これを3つ目に入れると $5 phi_2 = 2 phi_1 + 4 \/ 3$ です。残った2つの式から $phi_1$ を消します。$5 phi_2 = 2 phi_1 + 4 \/ 3$ を5倍し、$5 phi_1 = 4 phi_2 + 7 \/ 6$ を2倍した $10 phi_1 = 8 phi_2 + 7 \/ 3$ を入れると
    $ 25 phi_2 = 10 phi_1 + 20 / 3 = 8 phi_2 + 7 / 3 + 20 / 3 = 8 phi_2 + 9 $
    なので、$phi_2 = 9 \/ 17$ です。順に戻ると、ほかの値も決まります。
    $ phi_1 = 1 / 5 (36 / 17 + 7 / 6) = 67 / 102, quad phi_0 = 67 / 102 + 1 / 6 = 14 / 17, quad phi_3 = 1 / 6 (27 / 17 + 1) = 22 / 51 $

    単位の大きさは
    $ (rho h^2) / epsilon_0 = (1.0 times 10^(-7) times 1.0^2) / (8.85 times 10^(-12)) approx 1.13 times 10^4 "V" $
    なので、箱の中心は $(14 \/ 17) times 1.13 times 10^4 approx 9.3 times 10^3$~V です。
    #kotae[$rho h^2 \/ epsilon_0$ を単位として、中心から順に $14 \/ 17$、$67 \/ 102$、$9 \/ 17$、$22 \/ 51$。中心は約 $9.3 times 10^3$~V。]

    #strong[(4)]　壁も含めた箱の中で、$phi$ がいちばん小さくなる点を考えます。それが箱の内部の点 $bold(c)$ だったとします。$bold(c)$ を中心とする小さな球面をとると、(1) から、球面の上の平均は $phi(bold(c))$ より $rho r^2 \/ (6 epsilon_0)$ だけ小さくなります。すると、球面の上に $phi(bold(c))$ より小さい値の点があることになり、$bold(c)$ がいちばん小さいことと食い違います。

    したがって、いちばん小さい値は壁の上の0だけで、内部ではどこでも $phi > 0$ です。

    次に、箱の中心を中心とする、半径 $r = L \/ 2 = 2 h$ の球面を考えます。この球は箱にちょうど収まり、壁とは6つの点だけでふれます。球面のほかの点では $phi > 0$ なので、平均 $macron(phi)(2 h)$ は正です。(1) から
    $ phi("中心") = macron(phi)(2 h) + (rho (2 h)^2) / (6 epsilon_0) > (2 rho h^2) / (3 epsilon_0) $
    です。単位 $rho h^2 \/ epsilon_0$ で、(3) の中心の値は $14 \/ 17 approx 0.82$、この下限は $2 \/ 3 approx 0.67$ なので、矛盾しません。
    #kotae[(1) から、内部に最小の点はないので $phi > 0$。半径 $2 h$ の球面の平均が正なので、中心は $2 rho h^2 \/ (3 epsilon_0)$（約 $7.5 times 10^3$~V）より大きく、$14 \/ 17 > 2 \/ 3$ と合う。]
  ]
  #verify(
    unit: [$rho r^2 \/ epsilon_0$ は、C/m³ × m² ÷ (C/(V·m)) = V です（$epsilon_0$ の単位 F/m は C/(V·m)）。],
    limit: [$rho$ を0にすると、(1) は平均値の性質に、(2) は「6つのとなりの平均」に戻ります。箱の中の $phi$ はどこでも0になり、壁を接地した空の箱と合います。],
    number: [(2) の式を27個の点すべてで足すと、内部の点どうしのやりとりは打ち消し合い、壁ととなり合う点の値だけが残ります。壁のとなりは $phi_1$ に1つ、$phi_2$ に2つ、$phi_3$ に3つなので、$6 phi_1 + 24 phi_2 + 24 phi_3 = 27$ のはずです。実際に $67 \/ 17 + 216 \/ 17 + 176 \/ 17 = 27$ です。],
  )
  #pitfall[
    #slip([(2) の式を、$phi approx$（平均）$- rho h^2 \/ (6 epsilon_0)$ とする], [ポアソン方程式の右辺は $-rho \/ epsilon_0$ です。正の電荷のあるところは、まわりより高くなります。], [4つの値がすべて負になり、中心が約 $-9.3 times 10^3$~V になります。正の電荷を集めた場所のポテンシャルが、接地した壁より低いことになります。])
    #slip([壁ととなり合う点で、壁の値0を数えず、内部のとなりだけで平均する], [壁の点も6つのとなりの1つです。値が0でも、平均を下げるはたらきがあります。], [壁の影響が式に入らず、4つの式が互いに食い違って、解がなくなります。])
    #slip([平面の格子と同じように、4つのとなりの平均に $rho h^2 \/ (4 epsilon_0)$ を足す], [それは、$z$ の向きに長くのびた箱の中の式です。立方体の箱では、上下の壁も平均に含めます。], [中心が $9 \/ 8$（約 $1.3 times 10^4$~V）になります。上下の壁がないので、立方体の値より高くなるのです。])
  ]
  #further[
    格子を細かくしていくと、中心の値は $0.90 thin rho h^2 \/ epsilon_0$（$h = 1.0$~m）に近づきます。(3) の $14 \/ 17 approx 0.82$ は、それより1割近く小さい値です。粗い格子の誤差がどこから来て、どうすれば小さくなるかは、第63巻第8節「偏微分方程式の数値解法」で扱います。
  ]
]
