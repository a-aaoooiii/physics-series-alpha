#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上から見た箱（xz 面）。平面波は壁に 45° で当たりつづけ、4つの向きの平面波が入れかわる
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 2.6
  rect((0, 0), (A, A), stroke: (paint: c.ink, thickness: 1.5pt), fill: c.blue-l)
  let pts = ((0.3 * A, 0), (A, 0.7 * A), (0.7 * A, A), (0, 0.3 * A))
  for i in range(4) {
    let p = pts.at(i)
    let q = pts.at(calc.rem(i + 1, 4))
    let m = (p.at(0) + 0.6 * (q.at(0) - p.at(0)), p.at(1) + 0.6 * (q.at(1) - p.at(1)))
    arr(p, m, color: c.red, w: 1.0pt, s: 0.45)
    line(m, q, stroke: (paint: c.red, thickness: 1.0pt))
  }
  // 入射角 45°（右の壁）
  line((A, 0.7 * A), (A - 0.95, 0.7 * A), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arc((A, 0.7 * A), start: 180deg, stop: 225deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((A - 0.62, 0.7 * A - 0.26), anchor: "east", lab(size: 8pt)[$45 degree$])
  line((0, -0.2), (A, -0.2), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((A / 2, -0.26), anchor: "north", lab(size: 8pt)[$a$])
  arr((A + 0.4, 0.1), (A + 1.0, 0.1), color: c.sub, w: 0.5pt, s: 0.35)
  content((A + 1.05, 0.1), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  arr((A + 0.4, 0.1), (A + 0.4, 0.7), color: c.sub, w: 0.5pt, s: 0.35)
  content((A + 0.4, 0.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
})

#solution([5], level: "hatten", title: [銅の箱は、電波をどれだけ長くとどめるか], aim: [箱の中の場から、たまっているエネルギーと壁の熱を積分してQ値を出し、斜めに反射をくり返す平面波を数える別の道で、同じ答えに着くこと。], fuda: "24-2, 24-7, 24-8, 3-10", back: [第2節の s 偏光、第7節のよい導体の反射、第8節の平面波への分け方、第3巻のQ値])[
  #plan[
    磁場は、ファラデーの法則で電場から決まります。壁の熱は、6つの面ごとに、面にそった磁場の強さの2乗を積分します。

    別の道では、$sin$ の積を平面波に分け、「1回の反射で失う割合」に「1秒あたりの反射の回数」をかけます。$b$ が大きい箱では、上下の面の熱を無視できるので、2つの道の答えを比べられます。
  ]
  #solve[
    #strong[(1)]　#strong[角振動数]　$E_y$ を波動方程式に入れると、$x$ と $z$ の2回微分がそれぞれ $-(pi \/ a)^2$ を、時間の2回微分が $-omega^2$ をかけます。
    $ 2 (pi / a)^2 = omega^2 / c^2, quad omega = (sqrt(2) pi c) / a $

    #strong[磁場]　電場は $y$ 成分だけなので、$op("rot") bold(E) = (-partial E_y \/ partial z, 0, partial E_y \/ partial x)$ です。ファラデーの法則 $partial bold(B) \/ partial t = -op("rot") bold(E)$ から、時間で変わらない磁場はないとして、時間で積分します。
    $ B_x &= (pi E_0) / (omega a) sin((pi x) / a) cos((pi z) / a) sin omega t \
      B_z &= -(pi E_0) / (omega a) cos((pi x) / a) sin((pi z) / a) sin omega t $
    係数は、$omega$ の式から $pi E_0 \/ (omega a) = E_0 \/ (sqrt(2) c)$ です。$B_y = 0$ です。

    #strong[エネルギー]　密度は $epsilon_0 E_y^2 \/ 2 + (B_x^2 + B_z^2) \/ (2 mu_0)$ です。$sin^2$ も $cos^2$ も、0から $a$ まで積分すると $a \/ 2$ で、高さの向きは $b$ をかけるだけです。電場の分は
    $ U_E = epsilon_0 / 2 E_0^2 dot a / 2 dot a / 2 dot b cos^2 omega t = 1 / 8 epsilon_0 E_0^2 a^2 b cos^2 omega t $
    です。磁場の分は、$B_x^2$ と $B_z^2$ が同じ大きさの積分になるので2倍し、$1 \/ (mu_0 c^2) = epsilon_0$ を使います。
    $ U_B = 1 / (2 mu_0) dot E_0^2 / (2 c^2) dot 2 dot a / 2 dot a / 2 dot b sin^2 omega t = 1 / 8 epsilon_0 E_0^2 a^2 b sin^2 omega t $
    2つを足すと、$cos^2 omega t + sin^2 omega t = 1$ なので、合計は時間によりません。

    #kotae[$omega = sqrt(2) pi c \/ a$。磁場は $B_x = E_0 \/ (sqrt(2) c) sin(pi x \/ a) cos(pi z \/ a) sin omega t$、$B_z = -E_0 \/ (sqrt(2) c) cos(pi x \/ a) sin(pi z \/ a) sin omega t$、$B_y = 0$。\ $U = epsilon_0 E_0^2 a^2 b \/ 8$ で、電場と磁場のあいだを行き来しながら一定。]

    #strong[(2)]　磁場の強さ $bold(H) = bold(B) \/ mu_0$ の振幅の係数を $h = E_0 \/ (sqrt(2) mu_0 c)$ とおきます。面ごとに、面にそった成分の振幅の2乗 $H_upright(t)^2$ を積分します。

    #strong[側面 $x = 0$ と $x = a$]　面にそうのは $H_z$ で、$cos(pi x \/ a) = plus.minus 1$ なので、振幅は $h sin(pi z \/ a)$ です。1つの面での積分は $h^2 dot (a \/ 2) dot b$、2つの面で $h^2 a b$ です。

    #strong[側面 $z = 0$ と $z = a$]　面にそうのは $H_x$ で、同じように2つの面で $h^2 a b$ です。

    #strong[上下の面 $y = 0$ と $y = b$]　$H_x$ と $H_z$ の両方が面にそっています。1つの面での積分は $h^2 (a^2 \/ 4 + a^2 \/ 4) = h^2 a^2 \/ 2$、2つの面で $h^2 a^2$ です。

    全部を足して、熱の式の係数をかけます。
    $ P = 1 / 2 op("Re") Z dot h^2 (2 a b + a^2) = 1 / 2 dot (mu_0 omega delta) / 2 dot E_0^2 / (2 mu_0^2 c^2) dot a (a + 2 b) = (epsilon_0 omega delta E_0^2) / 8 a (a + 2 b) $
    最後の等号で、$1 \/ (mu_0 c^2) = epsilon_0$ を使いました。$U$ と比べると、$epsilon_0$、$omega$、$E_0$ がすべて約分されます。
    $ Q = (omega U) / P = (a^2 b) / (delta a (a + 2 b)) = (a b) / (delta (a + 2 b)) $

    箱の体積は $V = a^2 b$、内側の表面積は $S = 2 a^2 + 4 a b = 2 a (a + 2 b)$ なので、この式は次のように書きなおせます。
    $ Q = (2 V) / (S delta) $
    $S delta$ は、電流が流れる、厚さ $delta$ の皮の体積です。エネルギーは箱の体積にたまり、皮の中で失われるので、$Q$ は「箱の体積が、皮の体積の何倍か」で決まります。

    #kotae[$P = epsilon_0 omega delta E_0^2 a (a + 2 b) \/ 8$、$Q = a b \/ [delta (a + 2 b)] = 2 V \/ (S delta)$。箱の体積と、電流の流れる厚さ $delta$ の皮の体積との比の、2倍。]

    #strong[(3)]　#strong[1回の反射で失う割合]　s 偏光の電場は面に平行なので、境界条件は $1 + r = t$ です。磁場の強さの接線成分には、真空の側では $cos theta$ がかかり、導体の側では、波が面にほぼ垂直に進むので、かかりません。
    $ (1 - r) / Z_0 cos theta = (1 + r) / Z $
    $zeta = Z \/ Z_0$ とおいて $r$ について解きます。$abs(zeta)$ は1よりずっと小さいので、2乗の項を落とします。
    $ r = -(1 - zeta cos theta) / (1 + zeta cos theta) approx -(1 - 2 zeta cos theta), quad 1 - abs(r)^2 approx 4 op("Re") zeta cos theta = (4 op("Re") Z) / Z_0 cos theta $
    垂直に当たるときの式に、$cos theta$ がかかった形です。

    #strong[平面波に分ける]　$sin(pi x \/ a) sin(pi z \/ a)$ の2つの $sin$ を、それぞれ指数関数2つに分けると、波数ベクトルが $(plus.minus pi \/ a, 0, plus.minus pi \/ a)$ の4つの平面波になります。電場は $y$ の向きで、4つの側面のどれに対しても s 偏光です。波の進む向きは、どの側面の法線とも $45 degree$ をなします（図2）。

    #zu([2], fig2, [上から見た箱。4つの向きの平面波が、反射のたびに入れかわる。どの側面にも、入射角 $45 degree$ で当たる。])

    #strong[反射の回数]　平面波の速さの $x$ 成分は $c \/ sqrt(2)$ なので、$x$ の向きの壁には、時間 $sqrt(2) a \/ c$ ごとに1回、つまり1秒あたり $c \/ (sqrt(2) a)$ 回当たります。$z$ の向きの壁も同じなので、合わせて1秒あたり $sqrt(2) c \/ a$ 回です。

    1回で失う割合は、$op("Re") Z \/ Z_0 = (mu_0 omega delta \/ 2) \/ (mu_0 c) = omega delta \/ (2 c)$ と $cos 45 degree = 1 \/ sqrt(2)$ から、$sqrt(2) omega delta \/ c$ です。1秒あたりに失う割合は、2つの積です。
    $ P / U = (sqrt(2) c) / a dot (sqrt(2) omega delta) / c = (2 omega delta) / a, quad Q = (omega U) / P = a / (2 delta) $
    この数え方には、上下の面の熱が入っていません。上下の面の熱は $a^2$ に、側面の熱は $2 a b$ に比例するので、$b$ が $a$ よりずっと大きければ、上下の面は無視できます。(2) の式も、$a + 2 b approx 2 b$ とすると $Q approx a b \/ (2 b delta) = a \/ (2 delta)$ で、同じになります。

    #strong[数値]　与えられた振動数は、(1) の $omega \/ (2 pi) = c \/ (sqrt(2) a)$ に $a = 0.30$~m を入れた値です。まず、この振動数での表皮の深さを求めます。
    $ delta = sqrt(2 / (mu_0 sigma omega)) = sqrt(2 / (4 pi times 10^(-7) times 6.0 times 10^7 times 2 pi times 7.1 times 10^8)) approx 2.44 times 10^(-6) "m" $
    $delta$ は $a$ や $b$ の10万分の1ほどで、場の形が変わらないという前提は成り立っています。
    $ Q = (0.30 times 0.20) / (2.44 times 10^(-6) times (0.30 + 0.40)) approx 3.5 times 10^4 $

    箱のエネルギーは、1秒あたりに $P = (omega \/ Q) U$ だけ減るので、$U$ の時間微分は $-(omega \/ Q) U$ です。この微分方程式の解は $ee^(-omega t \/ Q)$ に比例し、$1 \/ ee$ になる時間は次のとおりです。
    $ Q / omega = (3.5 times 10^4) / (2 pi times 7.1 times 10^8) approx 7.9 times 10^(-6) "s" $
    約 8 μs です。短いようですが、光が約 2.4 km も進む時間で、そのあいだに電波は約 5600 回振動します。

    #kotae[失う割合は $4 (op("Re") Z \/ Z_0) cos theta$。側面だけなら $Q = a \/ (2 delta)$ で、(2) の $b >> a$ の場合と一致。数値は $Q approx 3.5 times 10^4$、エネルギーが $1 \/ ee$ になる時間は約 8 μs。]
  ]
  #verify(
    unit: [$Q = a b \/ [delta (a + 2 b)]$ は m² ÷ m² で、単位のない数です。$U$ は (F/m)(V/m)²(m³) $=$ F·V² $=$ J です。],
    limit: [$sigma -> infinity$ では $delta -> 0$ で $Q -> infinity$ となり、電波はいつまでも残ります。$b -> 0$（平たい箱）では $Q -> b \/ delta -> 0$ です。たまるエネルギーは $b$ とともに0に近づくのに、上下の面の熱は残るからです。],
    number: [約 5600 回の振動は、$Q \/ (2 pi) approx 3.5 times 10^4 \/ 6.28$ と一致します。Q値の、「エネルギーが $1 \/ ee$ になるまでの振動の回数の $2 pi$ 倍」という読み方のとおりです。],
  )
  #pitfall[
    #slip([(1) で、磁場も $cos omega t$ に比例するとする], [進む平面波では電場と磁場が同じ位相ですが、定在波では、磁場が電場より $90 degree$ ずれます。ファラデーの法則で時間の積分をすると、$cos$ が $sin$ に変わります。], [$U = (1 \/ 4) epsilon_0 E_0^2 a^2 b cos^2 omega t$ となり、壁で失う前なのに、エネルギーの合計が0になる瞬間ができます。])
    #slip([(2) で、上下の面の熱を忘れる], [上下の面では電場が面に垂直なので、何も起こらないように見えますが、磁場は面にそっていて、電流が流れます。], [$b$ によらず $Q = a \/ (2 delta) approx 6.1 times 10^4$ となります。平たい箱（$b -> 0$）でも $Q$ が小さくならないのは、おかしいと気づけます。])
    #slip([(3) で、反射の回数を、1組の壁について1秒あたり $c \/ a$ 回とする], [波は斜めに進むので、壁に垂直な向きの速さは $c \/ sqrt(2)$ です。], [$Q = a \/ (2 sqrt(2) delta)$ となり、(2) で $b >> a$ とした $a \/ (2 delta)$ の約 0.71 倍で、合いません。])
  ]
  #further[
    $Q = 2 V \/ (S delta)$ がこのまま成り立つのは、この形の電波の場合です。ほかの形の波では、前につく数の2が変わりますが、およその大きさを $V \/ (S delta)$ が決めることは同じです。壁を、電気抵抗が0になる超伝導体で作ると、$Q$ をずっと大きくできます。その性質は、第54巻第4節「超伝導の現象」で扱います。
  ]
]
