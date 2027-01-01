#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：共存曲線の上の近い2点。どちらの点でもμ₁ = μ₂ なので、動いた分のdμ₁ とdμ₂ も等しい。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 2.0
  line((0, 0), (2.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.55 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.22 * sx, 0), anchor: "west", lab(size: 8pt)[$T$])
  content((0.05, 1.57 * sy), anchor: "south-west", lab(size: 8pt)[$P$])
  let f(t) = 0.12 * calc.exp(1.25 * t)
  fplot(f, 0.25, 1.95, sx: sx, sy: sy, stroke: 1.3pt + c.ink)
  let ta = 1.05
  let tb = 1.45
  // 小さな直角三角形
  line((ta * sx, f(ta) * sy), (tb * sx, f(ta) * sy), stroke: (paint: c.blue, thickness: 0.8pt))
  line((tb * sx, f(ta) * sy), (tb * sx, f(tb) * sy), stroke: (paint: c.blue, thickness: 0.8pt))
  content(((ta + tb) / 2 * sx, f(ta) * sy - 0.06), anchor: "north", lab(size: 8pt, fill: c.blue)[$dif T$])
  content((tb * sx + 0.08, (f(ta) + f(tb)) / 2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$dif P$])
  circle((ta * sx, f(ta) * sy), radius: 0.06, fill: c.red, stroke: none)
  circle((tb * sx, f(tb) * sy), radius: 0.06, fill: c.red, stroke: none)
  content((ta * sx - 0.1, f(ta) * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[$(T, P)$])
  content((tb * sx - 0.1, f(tb) * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[$(T + dif T, P + dif P)$])
  content((0.55 * sx, 1.2 * sy), lab(size: 8.5pt)[相1（液体）])
  content((1.85 * sx, 0.22 * sy), lab(size: 8.5pt)[相2（気体）])
  content((1.97 * sx, f(1.95) * sy), anchor: "west", lab(size: 8pt)[$mu_1 = mu_2$])
})

// 図7.2：水の蒸気圧の測定値（0〜100~°C）を、横軸1/T、縦軸ln Pで描いたもの。ほぼ直線になる。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 2.55
  let y0 = 6.0
  let sx = 4.2
  let sy = 0.52
  let Q(x, y) = ((x - x0) * sx, (y - y0) * sy)
  line(Q(x0, y0), Q(3.85, y0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line(Q(x0, y0), Q(x0, 12.4), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content(Q(3.87, y0), anchor: "west", lab(size: 8pt)[$1 slash T$（$10^(-3)$ $"K"^(-1)$）])
  content(Q(x0 + 0.02, 12.45), anchor: "south-west", lab(size: 8pt)[$ln (P slash "Pa")$])
  for xt in (2.8, 3.2, 3.6) {
    line(Q(xt, y0), Q(xt, y0 - 0.15), stroke: 0.5pt + c.sub)
    content(Q(xt, y0 - 0.2), anchor: "north", lab(size: 8pt)[#str(xt)])
  }
  for yt in (7, 9, 11) {
    line(Q(x0, yt), (Q(x0, yt).at(0) - 0.08, Q(x0, yt).at(1)), stroke: 0.5pt + c.sub)
    content((Q(x0, yt).at(0) - 0.12, Q(x0, yt).at(1)), anchor: "east", lab(size: 8pt)[#str(yt)])
  }
  // 両端を結ぶ直線
  line(Q(2.68, 11.527), Q(3.661, 6.416), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  // 測定値（0, 20, 40, 60, 80, 100~°C）
  for (x, y) in ((3.661, 6.416), (3.411, 7.757), (3.193, 8.907), (3.002, 9.901), (2.832, 10.767), (2.68, 11.527)) {
    circle(Q(x, y), radius: 0.06, fill: c.red, stroke: none)
  }
  content(Q(2.72, 11.6), anchor: "south-west", lab(size: 8pt, fill: c.red)[100~°C])
  content(Q(3.7, 6.47), anchor: "south-west", lab(size: 8pt, fill: c.red)[0~°C])
  content(Q(3.25, 9.6), anchor: "south-west", lab(size: 8pt, fill: c.blue)[傾き$-L slash R$])
})

#opener(no: 7, title: [クラウジウス-クラペイロンの式], subtitle: [共存曲線の傾きは、潜熱と体積の差で決まる])

#goals(time: [70〜90分],
  [共存曲線の傾きを表す#strong[クラウジウス-クラペイロンの式]を、ギブス-デュエムの関係式から導ける],
  [#strong[潜熱]を定義し、2つの相のエントロピーの差やエンタルピーの差と結びつけられる],
  [気体を理想気体とみなす近似で、蒸気圧の温度変化と沸点の圧力変化を求められる],
)

#prereq[第2・6節（ギブス-デュエムの関係式、エンタルピー、相平衡、相図）、第32巻第8節（エントロピーと可逆な熱）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

圧力鍋で調理すると、水は100~°Cより高い温度で沸騰するので、食材が早く煮えます。逆に、高い山の上では、水は100~°Cより低い温度で沸騰します。

第6節で、沸点が液体と気体の共存曲線の上の点であることを見ました。では、圧力を変えると沸点はどれだけ変わるのでしょうか。

共存曲線の接線から、小さな圧力変化に対する沸点の変化を読み取れます。この節では、接線の傾きを潜熱とモル体積の差で表します。

#recall(src: [第2・6節、第32巻第8節])[
  - ギブス-デュエムの関係式（第2節）：1~molあたりのエントロピー$s$と体積$v$を使うと、$dif mu = -s dif T + v dif P$です。
  - エンタルピー（第2節）：$H = U + P V$です。圧力一定で、外からされる仕事が$-P dif V$だけのとき、系に入る熱は$Delta H$に等しくなります。1~molあたりのエンタルピーを$h = H slash n$と書くと、$mu = G slash n = h - T s$です。
  - 相平衡（第6節）：2つの相が共存するのは、$mu_1 (T, P) = mu_2 (T, P)$が成り立つときで、その$(T, P)$は相図の上の共存曲線をつくります。
  - エントロピー（第32巻第8節）：温度$T$で可逆的に入る熱を$Q_"rev"$とすると、エントロピーの増加は$Delta S = Q_"rev" slash T$です。
]

#part[共存曲線の傾き]

#step(1, [共存曲線にそって動く])[
  共存曲線の上の点$(T, P)$から、同じ共存曲線の上の近い点$(T + dif T, P + dif P)$に動きます（図7.1）。どちらの点でも$mu_1 = mu_2$なので、動いたときの変化も等しく、$dif mu_1 = upright(d) mu_2$です。ギブス-デュエムの関係式を使うと
  $ -s_1 dif T + v_1 dif P = -s_2 dif T + v_2 dif P $
  です。$dif P$の項を左辺に、$dif T$の項を右辺に集めると、$(v_2 - v_1) dif P = (s_2 - s_1) dif T$なので
  $ (dif P) / (dif T) = (s_2 - s_1) / (v_2 - v_1) = (Delta s) / (Delta v) $
  です。共存曲線の傾きは、2つの相の1~molあたりのエントロピーの差と、体積の差の比で決まります。
]

#zu("7.1", fig71, [共存曲線の上の近い2点。どちらの点でも$mu_1 = mu_2$なので、2点の間の変化$dif mu_1$と$dif mu_2$も等しい。])

#step(2, [エントロピーの差を熱で測る])[
  共存曲線の上の温度$T$と圧力$P$を保ったまま、物質1~molを相1から相2へ移します。

  途中のどの状態も、2つの相が温度$T$、圧力$P$で共存する平衡状態です。熱源の温度を$T$からわずかに上げ下げするだけで、どちら向きにも移せるので、この移し方は可逆で、入る熱は$Q_"rev" = T (s_2 - s_1)$です。

  圧力一定なので、この熱はエンタルピーの差$h_2 - h_1$にも等しくなります。実際、$mu_1 = mu_2$を$h_1 - T s_1 = h_2 - T s_2$と書けば、$h_2 - h_1 = T (s_2 - s_1)$が確かめられます。

  この熱を加えている間、温度は変わりません。熱が、温度を上げることには表れず、相を移すことに使われるので、「潜んだ熱」と呼ばれます。

  この熱を$L$と書くと$Delta s = L slash T$で、ステップ1の傾きは$L slash (T Delta v)$になります。
]

#definition(title: [定義　潜熱])[
  共存曲線の上の温度$T$と圧力$P$を保ったまま、物質1~molを相1から相2へ移すのに必要な熱
  $ L = T (s_2 - s_1) = h_2 - h_1 $
  を、#strong[潜熱]（latent heat）と呼びます。固体から液体へは融解熱、液体から気体へは蒸発熱、固体から気体へは昇華熱と呼びます。単位はJ/molです。
]

#theorem(title: [クラウジウス-クラペイロンの式])[
  2つの相の共存曲線の傾きは
  $ (dif P) / (dif T) = L / (T Delta v) $
  です。$L$は相1から相2への潜熱、$Delta v = v_2 - v_1$はモル体積の差です。これを、#strong[クラウジウス-クラペイロンの式]（Clausius-Clapeyron equation）と呼びます。
]

#readeq[
  - #strong[単位]　潜熱を温度とモル体積の差で割ると、単位は#box[J/(K·m³)]です。これは圧力の温度変化率の単位Pa/Kと一致します。
  - #strong[沸騰]：液体から気体へは$L > 0$、$Delta v > 0$なので、傾きは正です。圧力を上げると、沸点は上がります。
  - #strong[水の融解]：氷は水に浮くので、モル体積は氷のほうが大きく、固体から液体へは$Delta v < 0$です。$L > 0$なので傾きは負で、圧力を上げると、氷の融点は下がります。通常の物質では固体のほうが体積が小さく、傾きは正です。
  - #strong[三重点の近く]：三重点では、$L = Delta h$なので、昇華熱は融解熱と蒸発熱の和で、$Delta v$はどちらもほぼ気体の体積です。そのため、固体と気体の共存曲線のほうが、液体と気体の共存曲線より傾きが大きくなります（第6節の図6.2）。
]

#part[蒸気圧の式]

#step(3, [気体を理想気体とみなす])[
  液体と気体の共存曲線の上の圧力を、その温度での#strong[蒸気圧]（vapor pressure）と呼びます。

  臨界点から遠いところでは、気体のモル体積は液体よりずっと大きいので、$Delta v approx v_"気"$と近似できます。

  さらに気体を理想気体とみなすと、$v_"気" = R T slash P$です。クラウジウス-クラペイロンの式に入れると
  $ (dif P) / (dif T) = (L P) / (R T^2), quad "つまり" quad (dif (ln P)) / (dif T) = L / (R T^2) $
  です。$L$が温度によらないとして、温度$T_0$で蒸気圧が$P_0$という点から積分すると
  $ ln frac(P,P_0) = -L / R (1 / T - 1 / T_0) $
  です。横軸に$1 slash T$、縦軸に$ln P$をとると、傾き$-L slash R$の直線になります（図7.2）。
]

#zu("7.2", fig72, [水の蒸気圧の測定値（0, 20, 40, 60, 80, 100~°C）。横軸に$1 slash T$、縦軸に$ln P$をとると、ほぼ直線にのる。傾きから、0〜100~°Cをならした値$L approx 4.3 times 10^4$~J/molが読める。])

#example("read-13",split:false,title: [山の上の沸点])[
  標高3800~mほどの山の上では、気圧はおよそ$0.64 times 10^5$~Paです。100~°Cでの水の蒸発熱を$L = 4.07 times 10^4$~J/mol、1気圧（$1.013 times 10^5$~Pa）の沸点を373~Kとして、この気圧での沸点を求めます。

  ステップ3の式を$1 slash T$について解くと
  $ 1 / T = 1 / T_0 - R / L ln frac(P,P_0) $
  です。$ln (0.64 slash 1.013) approx -0.459$、$R slash L = 8.314 slash (4.07 times 10^4) space "K"^(-1) approx 2.04 times 10^(-4) space "K"^(-1)$なので
  $ 1 / T approx (2.681 times 10^(-3) + 2.04 times 10^(-4) times 0.459) space "K"^(-1) approx 2.775 times 10^(-3) space "K"^(-1) $
  で、$T approx 360$~K（約87~°C）です。山の上で炊いたご飯に芯が残りやすいのは、このためです。
]

#stuck[
  #qa(
    [潜熱を加えている間、温度が上がらないのに、加えた熱はどこへ行ったのですか。],
    [$L = h_2 - h_1 = (u_2 - u_1) + P (v_2 - v_1)$です。1つ目の項は内部エネルギーの増加（高校で学んだ分子の見方では、分子どうしを引き離す分）、2つ目の項は、膨らむときにまわりの大気を押しのける仕事の分です。100~°Cの水の蒸発では、$P Delta v approx R T approx 3.1 times 10^3$~J/molで、残りの大部分が内部エネルギーの増加です。],
  )
  #qa(
    [ステップ3の近似は、いつ使えなくなりますか。],
    [臨界点に近づくと、液体と気体の体積の差が小さくなり、$Delta v approx v_"気"$の近似が使えません。また、温度の範囲が広いと、蒸発熱$L$の温度依存性も無視できません。図7.2の直線から少しずれるのは、主にこのためです。],
  )
]

#misread[
  「圧力を上げると、どんな物質でも融点が上がる」は誤りです。クラウジウス-クラペイロンの式の傾きの符号は、$Delta v$の符号で決まります。

  水のように、固体のほうが体積の大きい物質では、圧力を上げると融点が下がります。
]

#summary[共存曲線の傾きは$dif P slash upright(d) T = L slash (T Delta v)$で、潜熱は$L = T Delta s = Delta h$です。\ 液体の体積を無視し、蒸気を理想気体、蒸発熱を一定とみなすと、$ln P$は$1 slash T$の#box[1次式]になり、傾きが$-L slash R$です。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  1気圧（$1.013 times 10^5$~Pa）の水の沸点は373~Kで、蒸発熱は$L = 4.07 times 10^4$~J/mol、モル体積の差は$Delta v = 3.0 times 10^(-2)$~m³/molです。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この点での共存曲線の傾き$dif P slash upright(d) T$を求めなさい。],
    [(2)　圧力が$1.0 times 10^3$~Pa上がると、沸点はおよそ何K上がりますか。],
    [(3)　ステップ3の式を使って、$2.0 times 10^5$~Pa（圧力鍋の中くらいの圧力）での沸点を求めなさい。],
    [(4)　1気圧、373~Kの蒸発で、1~molあたりのエントロピーの増加$Delta s$と、内部エネルギーの増加$Delta u$を求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  0~°C（273~K）の氷の融解熱は$L = 6.0 times 10^3$~J/mol、モル体積は、氷が$19.6 times 10^(-6)$~m³/#sym.wj;mol、水が$18.0 times 10^(-6)$~m³/#sym.wj;molです。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　固体と液体の共存曲線の$dif T slash upright(d) P$を、ギブス-デュエムの関係式から融解熱と体積の差で表し、圧力を1~Pa上げたときの融点の変化を求めなさい。],
    [(2)　質量60~kgの人が、氷と接する面積が$3.0 times 10^(-4)$~m²のスケート靴で立つと、刃の下の圧力はおよそどれだけ増えますか（重力加速度は9.8~m/s²）。それで融点はどれだけ下がりますか。],
    [(3)　気温$-5$~°Cの屋外のリンクでも、スケートはよくすべります。(2)の結果から、刃の下の氷が圧力だけで融けていると言えるかを答えなさい。],
  )
]

#exercise("s7.3", [7.3])[
  水の蒸気圧は、20~°C（293.15~K）で$2.34 times 10^3$~Pa、30~°C（303.15~K）で$4.25 times 10^3$~Paです。

  ステップ3の式を使って、この温度範囲での水の蒸発熱$L$を求めなさい。また、100~°Cでの値$4.07 times 10^4$~J/molと比べなさい。
]

#deepdive[
  ステップ3では$L$を一定としましたが、蒸発熱は温度とともに小さくなり、臨界点では、液体と気体の区別がなくなるので、$L$も$Delta v$も0になります。

  また、潜熱をともなわない相転移もあります。潜熱のある転移とない転移のちがいは、第37巻第8節「1次転移と2次転移」で調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([クラウジウス-クラペイロンの式を、ギブス-デュエムの関係式から導ける], [ステップ1、図7.1、定理、式を読む、よくある誤解、確認問題7.1(1)(2)・7.2]),
  ([潜熱を定義し、エントロピーの差やエンタルピーの差と結びつけられる], [ステップ2、定義（潜熱）、手が止まりやすいところ、確認問題7.1(4)]),
  ([蒸気圧の温度変化と、沸点の圧力変化を求められる], [ステップ3、図7.2、#study-ref("read-13")[解説例「山の上の沸点」]、確認問題7.1(3)・7.3]),
)

#nextsec([第8節　ファン・デル・ワールス気体])[
  引き合う気体の状態方程式に、それ以上は押し縮められない体積を入れ、液体と気体の相転移と臨界点を、1つの式から導きます。
]
]
