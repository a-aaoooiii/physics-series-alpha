#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 遠くの向き n への道のりの差 D n_x。右 (1) の組（D = λ/4、δ = 90°）の xy 平面での倍率 2[1 + cos(π(cosφ − 1)/2)]。破線は1本だけのとき（1倍）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：真上（z の正の側）から見た図
  let h = 1.15
  let ang = 35deg
  let n = (calc.cos(ang), calc.sin(ang))
  let L = 2.5
  line((-1.75, 0), (2.5, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  arr((-h, 0), (-h + 3.6 * n.at(0), 3.6 * n.at(1)), color: c.orange, w: 0.9pt, s: 0.4)
  arr((h, 0), (h + 1.7 * n.at(0), 1.7 * n.at(1)), color: c.orange, w: 0.9pt, s: 0.4)
  // B から A の光の道へ下ろした垂線
  let s = 2 * h * n.at(0)
  let foot = (-h + s * n.at(0), s * n.at(1))
  line((h, 0), foot, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  // 直角の印
  let e = 0.13
  let u = n
  let v = (n.at(1), -n.at(0))
  line((foot.at(0) - e * u.at(0), foot.at(1) - e * u.at(1)), (foot.at(0) - e * u.at(0) + e * v.at(0), foot.at(1) - e * u.at(1) + e * v.at(1)), (foot.at(0) + e * v.at(0), foot.at(1) + e * v.at(1)), stroke: (paint: c.blue, thickness: 0.5pt))
  // 道のりの差
  line((-h, 0), foot, stroke: (paint: c.blue, thickness: 1.8pt))
  content((-h + 0.5 * s * n.at(0) - 0.1, 0.5 * s * n.at(1) + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$D n_x$])
  for (x, t) in ((-h, [A]), (h, [B])) {
    circle((x, 0), radius: 0.075, fill: c.ink, stroke: none)
    content((x, -0.14), anchor: "north", lab(size: 8pt, t))
  }
  line((-h, -0.62), (h, -0.62), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0, -0.68), anchor: "north", lab(size: 8pt)[$D$])
  content((-h + 3.6 * n.at(0) + 0.05, 3.6 * n.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[$hat(bold(n))$ の向き])
  // 右：極座標のグラフ
  let ox = 6.0
  let q = 0.62
  let f(p) = 2 * (1 + calc.cos(calc.pi / 2 * (calc.cos(p) - 1)))
  line((ox - 1.5, 0), (ox + 4.75 * q, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -1.95), (ox, 1.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 4.75 * q + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((ox, 0), radius: q, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  curve(p => (ox + q * f(p) * calc.cos(p), q * f(p) * calc.sin(p)), 0, 2 * calc.pi, n: 180, stroke: (paint: c.orange, thickness: 1.4pt))
  for d in (0, 60, 90, 120, 180) {
    let p = d * calc.pi / 180
    circle((ox + q * f(p) * calc.cos(p), q * f(p) * calc.sin(p)), radius: 0.05, fill: c.orange, stroke: none)
  }
  content((ox + 4 * q + 0.04, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$4$])
  content((ox + q * f(calc.pi / 3) * 0.5 + 0.06, q * f(calc.pi / 3) * 0.866 + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$3.4$（$60 degree$）])
  content((ox - 0.08, 2 * q + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$2$])
  content((ox - q * 0.75, -q * 0.75), anchor: "north-east", lab(size: 8pt, fill: c.sub)[A だけ])
})

#solution([2], level: "hatten", title: [2本のアンテナの向きと電力], aim: [2つの放射場を振幅で足して向きの分布を作り、極軸の選び方を工夫して全立体角で積分し、「向き」と「全体の電力」を分けて読むこと。], fuda: "28-3, 28-4, 28-7, 24-4", back: [第3節の放射場、第4節の向きの分布 $sin^2 theta$ と球面の積分、第7節の放射抵抗、第24巻第4節の2つの光の干渉])[
  #plan[
    遠くの1点では、2つの電場はどちらも同じ向きで、大きさもほぼ同じです。違うのは位相だけなので、2つの光の干渉と同じ計算ができます。位相の差は、道のりの差と、電流の遅れ $delta$ の2つから出ます。

    全電力は、1本の分布に (1) の倍率をかけて、全立体角で積分します。倍率は $n_x$ だけで決まるので、極軸を $z$ 軸ではなく $x$ 軸にとると、積分が1つの変数にまとまります。
  ]
  #solve[
    #strong[(1)]　#strong[位相の差]　原点から、向き $hat(bold(n))$ へ距離 $r$ の遠い点を考えます。A は原点から $-hat(bold(n))$ の側へ $(D \/ 2) n_x$ だけ下がったところにあるので、A からの道のりは $r + (D \/ 2) n_x$、B からの道のりは $r - (D \/ 2) n_x$ です（図1の左）。B の光は、道のりが $D n_x$ だけ短い分、位相が $k D n_x$ 進みます。いっぽう、電流の遅れの分、$delta$ だけ遅れます。B の光は A の光より
    $ Delta = k D n_x - delta $
    だけ、位相が進んで届きます。

    #strong[倍率]　2本とも $z$ の向きの双極子なので、遠くの同じ向きでは、電場の向きは同じ $hat(bold(theta))$ です。道のりの違いは $r$ に比べてとても小さいので、振れ幅も等しいとみなせます。

    時間の変化を $ee^(-ii omega t)$ で表すと、位相が $Delta$ だけ進んだ光は $ee^(-ii Delta)$ 倍です。A だけのときの電場の複素振幅を1とすると、合わせた電場は $1 + ee^(-ii Delta)$ です。電力は振れ幅の2乗に比例するので、倍率は次のようになります。
    $ abs(1 + ee^(-ii Delta))^2 = 2 + ee^(ii Delta) + ee^(-ii Delta) = 2 (1 + cos Delta) = 2 [1 + cos(k D n_x - delta)] $

    #strong[片側だけへ出す組]　$+x$ の向き（$n_x = 1$）で4倍になるのは、$cos$ が1のときです。$-x$ の向き（$n_x = -1$）で0になるのは、$cos$ が $-1$ のときです。$m$、$m'$ を整数として
    $ k D - delta = 2 pi m, quad -k D - delta = -(2 m' + 1) pi $
    と書けます。1つめから2つめを引くと、$delta$ が消えて $2 k D = (2 m + 2 m' + 1) pi$ です。$D > 0$ で最小なのは $k D = pi \/ 2$ のときで、$D = (pi \/ 2)(lambda \/ 2 pi) = lambda \/ 4$ です。このとき1つめの式から $delta = pi \/ 2 - 2 pi m$ で、$0 <= delta < 2 pi$ の範囲では $delta = pi \/ 2$（$90 degree$）です。

    #strong[グラフ]　$x y$ 平面の中で、$x$ 軸からの角を $phi$ とします。$n_x = cos phi$ なので、倍率は次の式です。
    $ 2 [1 + cos(pi / 2 (cos phi - 1))] $
    いくつかの角で計算すると、次のようになります。
    #align(center, table(columns: 6, align: center + horizon, inset: (x: 9pt, y: 4pt), stroke: 0.5pt + c.line,
      [$phi$], [$0 degree$], [$60 degree$], [$90 degree$], [$120 degree$], [$180 degree$],
      [倍率], [$4$], [$3.41$], [$2$], [$0.59$], [$0$],
    ))
    $n_x$ は $phi$ と $-phi$ で同じなので、グラフは $x$ 軸について対称です（図1の右）。

    #zu([1], fig1, [左：真上（$z$ の正の側）から見た図。A からの光は、B からの光より $D n_x$ だけ長い道のりを進む。右：$D = lambda \/ 4$、$delta = 90 degree$ のときの、$x y$ 平面の中の倍率（橙）。破線は A だけのとき（1倍）。])

    #kotae[倍率は $2[1 + cos(k D n_x - delta)]$。最小の間隔は $D = lambda \/ 4$、位相の差は $delta = 90 degree$。\ グラフは図1の右（$+x$ で4、$plus.minus y$ で2、$-x$ で0）。]

    #strong[(2)]　#strong[積分する量]　双極子の向きごとの電力は $sin^2 theta$ に比例し、全立体角で積分すると $8 pi \/ 3$ でした。$n_z = cos theta$ なので、$sin^2 theta = 1 - n_z^2$ です。A だけのときの単位立体角あたりの電力は
    $ (3 P_1) / (8 pi) (1 - n_z^2) $
    で、全体で $P_1$ になります。これに (1) の倍率をかけて積分します。
    $ P = (3 P_1) / (8 pi) integral (1 - n_z^2) times 2 [1 + cos(k D n_x - delta)] dif Omega $

    #strong[極軸を $x$ 軸にとる]　$x$ 軸からの角の余弦を $u = n_x$、$x$ 軸のまわりの角を $psi$ とします。$n_y$ と $n_z$ は、半径 $sqrt(1 - u^2)$ の円の上の成分なので
    $ n_z = sqrt(1 - u^2) sin psi, quad dif Omega = upright(d) u dif psi $
    です。倍率は $psi$ によらないので、先に $1 - n_z^2$ だけを $psi$ で積分できます。$sin^2 psi$ の1周の平均は $1 \/ 2$ です。
    $ integral_0^(2 pi) [1 - (1 - u^2) sin^2 psi] dif psi = 2 pi (1 - (1 - u^2) / 2) = pi (1 + u^2) $
    $x = k D$ と書くと、残るのは $u$ だけの積分です。
    $ P = (3 P_1) / 4 integral_(-1)^1 (1 + u^2) [1 + cos(x u - delta)] dif u $

    #strong[2つに分ける]　$cos(x u - delta) = cos x u cos delta + sin x u sin delta$ です。$(1 + u^2) sin x u$ は $u$ の奇関数なので、$-1$ から $1$ までの積分は0です。また $integral_(-1)^1 (1 + u^2) dif u = 2 + 2 \/ 3 = 8 \/ 3$ です。
    $ P = (3 P_1) / 4 [8 / 3 + cos delta integral_(-1)^1 (1 + u^2) cos x u dif u] = 2 P_1 [1 + F(x) cos delta] $
    ここで、$F$ は次の積分です。
    $ F(x) = 3 / 8 integral_(-1)^1 (1 + u^2) cos x u dif u $

    #strong[部分積分を2回]　$cos x u$ を積分する側にとります。
    $ integral_(-1)^1 (1 + u^2) cos x u dif u = [(1 + u^2) (sin x u) / x]_(-1)^1 - 2 / x integral_(-1)^1 u sin x u dif u $
    角かっこは $4 sin x \/ x$ です。残った積分に、もう1回部分積分を使います。
    $ integral_(-1)^1 u sin x u dif u = [-u (cos x u) / x]_(-1)^1 + 1 / x integral_(-1)^1 cos x u dif u = -(2 cos x) / x + (2 sin x) / x^2 $
    2つを合わせ、$3 \/ 8$ をかけると、$F$ が決まります。
    $ F(x) = 3 / 2 ((sin x) / x + (cos x) / x^2 - (sin x) / x^3) $

    #kotae[$P = 2 P_1 [1 + F(k D) cos delta]$、$F(x) = (3 \/ 2)(sin x \/ x + cos x \/ x^2 - sin x \/ x^3)$。]

    #strong[(3)]　#strong[同位相]　$delta = 0$ では $P = 2 P_1 [1 + F(k D)]$ です。

    $D$ が $lambda$ よりずっと短いときは、$x = k D -> 0$ です。$F$ の式のままでは、分母が0に近づいて読みにくいので、積分の形に戻ります。$cos x u -> 1$ なので $F -> (3 \/ 8) times (8 \/ 3) = 1$ で、$P = 4 P_1$ です。

    $D = lambda \/ 2$ では $x = pi$ で、$sin pi = 0$、$cos pi = -1$ です。
    $ F(pi) = -3 / (2 pi^2) approx -0.152, quad P approx 2 P_1 times 0.848 approx 1.70 P_1 $

    $D$ が $lambda$ よりずっと長いときは、$x -> infinity$ で $F$ のどの項も0に近づき、$P = 2 P_1$ です。

    #strong[放射抵抗]　同位相では、2本の役割は左右を入れかえても同じなので、2つの電源は同じ電力 $P \/ 2$ ずつを送りこみます。電流の振れ幅は $I_0$ のままなので、$P \/ 2 = R I_0^2 \/ 2$ から決まる1本あたりの放射抵抗 $R$ は、1本だけのとき（$P_1 = R_"rad" I_0^2 \/ 2$）の $1 + F(k D)$ 倍です。3つの場合で、2倍、0.85倍、1倍になります。

    増えた分のエネルギーは、電源から来ます。電源は、電流を $I_0$ に保つと決めただけで、電力を決めたわけではありません。すぐ近くにもう1本があると、その電場が電流に逆らう向きにはたらくので、同じ電流を流し続けるのに、電源は2倍の仕事をします。

    $D = lambda \/ 2$ では、もう1本の電場が電流をいくらか助ける向きになり、電源の仕事は減ります。遠くの向きで見ると、$plus.minus x$ の向きで2つの光が打ち消し合い、その分だけ全体の電力が少なくなっています。

    #strong[(1) の組]　$delta = 90 degree$ では $cos delta = 0$ なので、$P = 2 P_1$ です。2本を遠く離して別々に使ったときと、全体の電力は変わりません。

    変わったのは、向きの配り方です。向き $hat(bold(n))$ と、その反対の向き $-hat(bold(n))$ の倍率を足してみます。$delta = 90 degree$ では $cos(k D n_x - delta) = sin(k D n_x)$ で、$n_x$ の符号を変えると符号が変わるので、和はいつも $2 + 2 = 4$ です（$60 degree$ の $3.41$ と $120 degree$ の $0.59$ など）。$-x$ の側で減った分が、ちょうど $+x$ の側で増えています。

    $+x$ の「4倍」は、1本だけのときと比べた値です。2本を別々に使えば、どの向きにも2倍なので、それと比べて強くなったのは2倍です。

    #kotae[同位相で、$D << lambda$ のとき $4 P_1$（放射抵抗2倍）、$D = lambda \/ 2$ のとき $1.70 P_1$（0.85倍）、$D >> lambda$ のとき $2 P_1$（1倍）。増減した分は、電流を保つ電源の仕事が変わる分。\ (1) の組は $2 P_1$ で、全体の電力は変えずに、$-x$ の側から $+x$ の側へ配り直している。]
  ]
  #verify(
    unit: [$k D$ も $delta$ も角で、単位がありません。$F$ は単位のない数で、$P$ は $P_1$ と同じ W です。倍率 $2(1 + cos Delta)$ は0から4のあいだにあり、負になりません。],
    limit: [$x$ が小さいとき、$cos x u approx 1 - x^2 u^2 \/ 2$ から $F approx 1 - x^2 \/ 5$ です。間隔が0に近づくと、2本は電流が2倍の1本のアンテナと同じになり、電力は $2^2 = 4$ 倍です。逆位相（$delta = 180 degree$）なら $P -> 0$ で、電流が打ち消し合うことと合います。],
    number: [$D = lambda \/ 2$ の同位相では、$plus.minus x$ の向きの倍率が $2(1 + cos pi) = 0$、$plus.minus y$ の向きの倍率が4です。電力の一部が $x$ 軸のまわりで打ち消し合うので、全体が $4 P_1$ よりずっと小さい $1.70 P_1$ になることと合います。],
  )
  #pitfall[
    #slip([「1本ずつ $P_1$ を出すのだから、2本ならいつも $2 P_1$」とする], [決まっているのは電流です。もう1本がつくる電場の分だけ、電源の仕事は変わります。], [間隔が0に近いときに、電流が2倍の1本のアンテナ（$4 P_1$）と合いません。$delta = 90 degree$ の組では、たまたま正しい値が出るので、気づけません。])
    #slip([(2) で $sin^2 theta$ を忘れ、倍率だけを全立体角で平均する], [どの向きにも同じ強さで出す源の計算になっています。], [$F$ が $sin x \/ x$ になり、$D = lambda \/ 2$ の同位相で、ちょうど $2 P_1$ になります。$x -> 0$ ではどちらも $F = 1$ なので、極限だけでは気づけません。強く出る $plus.minus y$ と、弱い $plus.minus x$ の重みが違うことを思い出すと気づけます。])
    #slip([$delta$ の符号を逆にとり、「$+x$ へ出すには B を先に進める」とする], [B は $+x$ に近い側にあります。A の光が B まで進むあいだ（$D \/ c$）待ってから B が振動すると、$+x$ の向きで山がそろいます。], [B を $90 degree$ 進めると、$+x$ が0、$-x$ が4倍になります。$n_x = 1$ を入れて確かめると気づけます。])
  ]
  #further[
    (1) の組では、2本の役割が左右で違うので、2つの電源の仕事も等しくありません。近くの場まで計算すると、B の電源が $1.61 P_1$、A の電源が $0.39 P_1$ を送りこみます（合計は $2 P_1$）。アンテナの数を増やし、位相の差を電気的に変えると、アンテナを動かさずに、電波を出す向きを変えられます。
  ]
]
