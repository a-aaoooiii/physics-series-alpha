#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：線分の電荷の等ポテンシャル線（楕円 ℓ = 一定）。焦点は線分の両端（c = 1）。a/c = 1.05・1.25・1.6。a/c = 1.25 の面を導体に置きかえる
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 2.0
  let el(a, ..st) = {
    let b = calc.sqrt(a * a - 1)
    curve(t => (k * a * calc.cos(t), k * b * calc.sin(t)), 0deg, 360deg, n: 120, ..st)
  }
  let dash = (paint: c.blue, thickness: 0.7pt, dash: "dashed")
  el(1.6, stroke: dash)
  let a = 1.25
  let b = 0.75
  line(..range(121).map(i => (k * a * calc.cos(3deg * i), k * b * calc.sin(3deg * i))), close: true, fill: luma(232), stroke: (paint: c.ink, thickness: 1.1pt))
  el(1.05, stroke: dash)
  line((-3.9, 0), (4.2, 0), stroke: (paint: c.sub, thickness: 0.4pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.28, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z$])
  line((-k, 0), (k, 0), stroke: (paint: c.red, thickness: 2.4pt))
  circle((-k, 0), radius: 0.06, fill: c.red, stroke: none)
  circle((k, 0), radius: 0.06, fill: c.red, stroke: none)
  // a と b
  line((0, 0), (0, k * b), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.08, 1.05), anchor: "west", lab(size: 8.5pt)[$b$])
  line((0, -0.92), (k * a, -0.92), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((k * a, 0), (k * a, -1.0), stroke: (paint: c.sub, thickness: 0.35pt, dash: "dotted"))
  line((0, 0), (0, -1.0), stroke: (paint: c.sub, thickness: 0.35pt, dash: "dotted"))
  content((1.2, -0.92), anchor: "center", box(fill: luma(232), inset: (x: 2pt, y: 0.5pt), lab(size: 8.5pt)[$a$]))
  // 表面のすぐ外の電場（長さは 1/b² と 1/(ab) に比例）
  let e = 0.62
  arr((k * a, 0), (k * a + e / (b * b), 0), color: c.orange, w: 1.4pt)
  content((k * a + 1.0, 0.1), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.orange)[先]))
  arr((0, k * b), (0, k * b + e / (a * b)), color: c.orange, w: 1.4pt)
  content((0.2, k * b + 0.4), anchor: "west", lab(size: 8.5pt, fill: c.orange)[横腹])
  content((-1.1, 0.95), lab(size: 8.5pt)[導体])
  content((-2.75, 1.95), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$ell =$ 一定])
})

#solution([3], level: "hatten", title: [線分の電荷から、細長い導体を解く], aim: [先に電荷を決めてポテンシャルを求め、その等ポテンシャル面に合う導体の問題を解くこと。「像を探す」のとは逆の道でも、解の一意性が正しさを保証することを知ること。], fuda: "18-1, 18-2, 18-5, 17-8", back: [第17巻第8節のポテンシャルの重ね合わせの積分、第5節の境界値問題と一意性、第2節の静電容量、第1節の表面のすぐ外の電場])[
  #plan[
    (1) の積分は公式ですぐにできますが、そのままでは $s$ と $z$ が入り組んだ式です。$r_1^2 - r_2^2$ を計算すると $z$ が $r_1$、$r_2$ で書けるので、$s$ と $z$ を消して、和 $ell$ と差 $r_1 - r_2$ だけの式に直します。

    (2) では、$ell$ が一定の面、つまり等ポテンシャル面が楕円を回した面であることを使います。その面を導体の表面で置きかえても、外のポテンシャルが変わらないことを、解の一意性から言います。(3) は、対称な軸の上でポテンシャルを微分するだけで済みます。
  ]
  #solve[
    #strong[(1)]　#strong[積分する]。線分の長さは $2 c$ なので、長さ $dif z'$ の部分の電荷は $Q dif z' \/ (2 c)$ です。P からこの部分までの距離は $sqrt(s^2 + (z' - z)^2)$ なので、ポテンシャルの重ね合わせから
    $ phi = Q / (8 pi epsilon_0 c) integral_(-c)^c (dif z') / sqrt(s^2 + (z' - z)^2) $
    です。$w = z' - z$ とおくと、$w$ は $-c - z$ から $c - z$ まで変わります。公式の中の平方根は、上の端で $r_2$、下の端で $r_1$ になるので、次の式が得られます。
    $ phi = Q / (8 pi epsilon_0 c) ln (r_2 + c - z) / (r_1 - c - z) $

    #strong[$z$ を消す]。$r_1^2 = s^2 + (z + c)^2$、$r_2^2 = s^2 + (z - c)^2$ の差をとると、$s$ が消えます。
    $ r_1^2 - r_2^2 = (z + c)^2 - (z - c)^2 = 4 c z $
    左辺は $(r_1 + r_2)(r_1 - r_2)$ です。差を $delta = r_1 - r_2$ とおくと
    $ z = (ell delta) / (4 c), quad r_1 = (ell + delta) / 2, quad r_2 = (ell - delta) / 2 $
    と、すべて $ell$ と $delta$ で書けます。

    分子に入れて、$4 c$ で通分すると
    $ r_2 + c - z = (2 c ell - 2 c delta + 4 c^2 - ell delta) / (4 c) = ((ell + 2 c)(2 c - delta)) / (4 c) $
    です。分母も同じように
    $ r_1 - c - z = (2 c ell + 2 c delta - 4 c^2 - ell delta) / (4 c) = ((ell - 2 c)(2 c - delta)) / (4 c) $
    です。P が $z$ 軸の上になければ、P、$upright(F)_1$、$upright(F)_2$ は三角形をつくります。2辺の差は残りの1辺 $2 c$ より小さいので、$2 c - delta > 0$ です。割り算をすると、この因子が約分で消えて
    $ phi = Q / (8 pi epsilon_0 c) ln (ell + 2 c) / (ell - 2 c) $
    となり、$phi$ は $ell$ だけで決まります。

    P が $z$ 軸の上の $z > c$ にあるときは、$2 c - delta = 0$ なので、上の約分は使えません。このときは直接積分すると
    $ phi = Q / (8 pi epsilon_0 c) integral_(-c)^c (dif z') / (z - z') = Q / (8 pi epsilon_0 c) ln (z + c) / (z - c) $
    です。$ell = 2 z$ なので、同じ式になります。$z < -c$ の側も、上下の対称性から同じです。

    #kotae[$phi = (Q \/ (8 pi epsilon_0 c)) ln ((ell + 2 c) \/ (ell - 2 c))$。\ $r_1^2 - r_2^2 = 4 c z$ を使って $z$ を消すと、差 $r_1 - r_2$ が約分で消える。]

    #strong[(2)]　#strong[等ポテンシャル面の形]。2つの点 $upright(F)_1$、$upright(F)_2$ からの距離の和が一定の点を集めると、平面の上では、この2点を焦点とする楕円になります。和を $2 a$ とすると、長半径は $a$ で、焦点は中心から $c$ の距離にあるので、短半径は $b = sqrt(a^2 - c^2)$ です。

    したがって、$c = sqrt(a^2 - b^2)$ と選んだ線分の電荷では、$ell = 2 a$ の等ポテンシャル面が、問題の導体の表面とちょうど同じ形になります（図2）。その面の上のポテンシャル $V$ は、(1) の式に $ell = 2 a$ を入れたものです。
    $ V = Q / (8 pi epsilon_0 c) ln (2 a + 2 c) / (2 a - 2 c) = Q / (8 pi epsilon_0 c) ln (a + c) / (a - c) $

    #zu([2], fig2, [線分の電荷（赤）の等ポテンシャル面（青の破線と、灰色の面の境）。どれも、線分の両端を焦点とする楕円を回した面。1つの面の内側を導体で置きかえても、外のポテンシャルは変わらない。橙は、表面のすぐ外の電場。])

    #strong[置きかえてよい理由]。導体に全電荷 $Q$ を与えたときの、導体の外の境界値問題を考えます。(1) の $phi$ は、次の条件をすべて満たします。
    - 線分は導体の中（$c < a$）にあるので、導体の外には電荷がなく、ラプラス方程式を満たします。
    - 導体の表面の上で一定の値 $V$ をとり、無限遠で0になります。
    - 導体を囲む面から出ていく流束は、線分の電荷で決まる $Q \/ epsilon_0$ です。導体の全電荷が $Q$ のときと同じです。

    解の一意性（全電荷を決めた場合）から、導体の外のポテンシャルは、この $phi$ に限られます。線分の電荷は、この導体の「像」だったのです。静電容量は、全電荷をポテンシャルで割って求められます。
    $ C = Q / V = (8 pi epsilon_0 c) / (ln ((a + c) \/ (a - c))), quad c = sqrt(a^2 - b^2) $

    #strong[2つの極限]。$(a + c)(a - c) = a^2 - c^2 = b^2$ を使うと、$(a + c) \/ (a - c) = (a + c)^2 \/ b^2$ なので、次のようにも書けます。
    $ C = (4 pi epsilon_0 c) / (ln ((a + c) \/ b)) $

    $b$ が $a$ に近づくと、$c$ は0に近づきます。$x = c \/ a$ とおくと、小さい $x$ では $ln (1 + x) approx x$、$ln (1 - x) approx -x$ なので、対数の部分は $ln ((a + c) \/ (a - c)) approx 2 c \/ a$ です。はじめの式に入れると $C -> 4 pi epsilon_0 a$ で、半径 $a$ の導体球の静電容量に戻ります。

    $a$ が $b$ よりずっと大きいときは、$c approx a$ なので、2つめの式から
    $ C approx (4 pi epsilon_0 a) / (ln (2 a \/ b)) $
    です。長さにほぼ比例し、太さには対数でゆるやかにしか関係しません。

    #kotae[$C = 8 pi epsilon_0 c \/ ln ((a + c) \/ (a - c))$、$c = sqrt(a^2 - b^2)$。\ $b -> a$ で $4 pi epsilon_0 a$、$a$ が $b$ よりずっと大きいとき $4 pi epsilon_0 a \/ ln (2 a \/ b)$ に近づく。]

    #strong[(3)]　導体の外の電場は、線分の電荷の電場と同じです。先と横腹では、対称性から電場の向きが決まっているので、その向きに沿ってポテンシャルを微分します。

    #strong[先]。$z$ 軸の上（$z > c$）では $phi = Q \/ (8 pi epsilon_0 c) times (ln (z + c) - ln (z - c))$ なので
    $ E_z = -(dif phi) / (dif z) = Q / (8 pi epsilon_0 c) (1 / (z - c) - 1 / (z + c)) = Q / (4 pi epsilon_0 (z^2 - c^2)) $
    です。表面の $z = a$ では $a^2 - c^2 = b^2$ なので、分母が $b$ だけで書けます。
    $ E_"先" = Q / (4 pi epsilon_0 b^2) $

    #strong[横腹]。平面 $z = 0$ の上では、上下の対称性から、電場は軸から遠ざかる向きです。ここでは $r_1 = r_2 = sqrt(s^2 + c^2)$ で、これを $u$ とおくと $ell = 2 u$ です。$phi$ の式は、先の計算の $z$ を $u$ に変えたものなので
    $ (dif phi) / (dif u) = -Q / (4 pi epsilon_0 (u^2 - c^2)) = -Q / (4 pi epsilon_0 s^2) $
    です。$dif u \/ upright(d) s = s \/ u$ をかけて、合成関数の微分で
    $ E_s = -(dif phi) / (dif u) (dif u) / (dif s) = Q / (4 pi epsilon_0 s^2) dot s / u = Q / (4 pi epsilon_0 s u) $
    です。表面の $s = b$ では $u = sqrt(b^2 + c^2) = a$ なので
    $ E_"横腹" = Q / (4 pi epsilon_0 a b), quad E_"先" / E_"横腹" = a / b $
    です。細長いほど、先の電場だけが強くなります。

    #strong[数値]。先の電場が $3.0 times 10^6$~V/m になる電荷は
    $ Q = 4 pi epsilon_0 b^2 E_"先" = ((1.0 times 10^(-2))^2 times 3.0 times 10^6) / (8.99 times 10^9) approx 3.3 times 10^(-8) "C" $
    です。$2 a \/ b = 200$ なので、静電容量は $C approx 1.0 \/ (8.99 times 10^9 times 5.30) approx 2.1 times 10^(-11)$~F で、21 pF です。ポテンシャルは、$V = Q \/ C$ に文字の式を入れてから計算します。
    $ V = (b^2 E_"先") / a ln (2 a) / b = ((1.0 times 10^(-2))^2 times 3.0 times 10^6) / 1.0 times 5.30 approx 1.6 times 10^3 "V" $

    #kotae[先は $Q \/ (4 pi epsilon_0 b^2)$、横腹は $Q \/ (4 pi epsilon_0 a b)$ で、先は横腹の $a \/ b$ 倍。\ 数値の導体では、全電荷 $3.3 times 10^(-8)$~C、ポテンシャル $1.6 times 10^3$~V。]
  ]
  #verify(
    unit: [対数の中は長さどうしの比で、単位がありません。$epsilon_0$ の単位は F/m なので、係数 $Q \/ (epsilon_0 c)$ は C ÷ F、つまり V です。$C$ は $epsilon_0 c$ と同じ F、電場は $Q \/ (epsilon_0 b^2)$ と同じ V/m です。],
    limit: [遠くでは、$ell approx 2 r$ が $c$ よりずっと大きく、$ln ((ell + 2 c) \/ (ell - 2 c)) approx 4 c \/ ell = 2 c \/ r$ です。$phi approx Q \/ (4 pi epsilon_0 r)$ で、点電荷のポテンシャルに戻ります。$b = a$ とすると、先も横腹も $Q \/ (4 pi epsilon_0 a^2)$ で、導体球の表面の電場になります。],
    number: [半径 $R$ の導体球では、表面の電場 $E$ とポテンシャルのあいだに $V = E R$ の関係があります。半径 1.0 m の球の表面が放電の目安に届くのは、$3.0 times 10^6$~V のときです。長半径が同じ細長い導体では、その約 1900 分の1のポテンシャルで、先の電場が目安に届きます。],
  )
  #pitfall[
    #slip([線分の長さを、導体の長さと同じ $2 a$ にする], [等ポテンシャル面は、線分の外側を囲みます。線分の端は焦点で、導体の先より内側にあります。], [$c = a$ を $C$ の式に入れると、対数の分母 $a - c$ が0で、$C = 0$ になります。太さ $b$ が0の、針のような場合にあたります。])
    #slip([先の電場を、電荷が表面に一様に広がるとして求める], [静電平衡で一定になるのは、表面のポテンシャルです。面電荷密度は、場所によって違います。], [数値の導体の表面積は約 $0.099 space "m"^2$ なので、一様なら電場は $Q$ を $epsilon_0$ と面積で割った約 $3.8 times 10^4$~V/m です。先の $3.0 times 10^6$~V/m の約 80 分の1で、横腹の値 $3.0 times 10^4$~V/m に近い値になります。])
    #slip([$a$ が $b$ よりずっと大きいとき、$a - c approx 0$ として、静電容量を0とする], [$a$ にくらべて小さくても、対数の分母にある差は捨てられません。], [$(a + c)(a - c) = b^2$ から $a - c approx b^2 \/ (2 a)$ です。数値の導体では $5.0 times 10^(-5)$~m で、0ではありません。])
  ]
  #further[
    この導体を、$z$ 軸に垂直な厚さ $dif z$ の輪切りに分けると、どの輪切りの表面にも、同じ電荷 $Q dif z \/ (2 a)$ があります。先の輪切りは表面が小さいので、そこだけ面電荷密度が大きくなるのです。もっと一般の、軸のまわりに対称な形は、第26巻第9節「軸対称な静電場」の方法で扱います。
  ]
]
