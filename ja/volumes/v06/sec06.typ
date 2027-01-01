#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：同じ p（= 1）で、離心率 e の違う4つの円錐曲線。焦点 F は原点
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let xmin = -2.9
  let xmax = 1.5
  let ymax = 2.3
  line((xmin * s, 0), (xmax * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  let conic(e) = {
    let lim = if e < 1 { 180deg } else if e == 1.0 { 179.5deg } else { calc.acos(-1 / e) - 0.5deg }
    let pts = ()
    for i in range(0, 361) {
      let ph = -lim + 2 * lim * i / 360
      let r = 1 / (1 + e * calc.cos(ph))
      let x = r * calc.cos(ph)
      let y = r * calc.sin(ph)
      if x >= xmin and x <= xmax and y >= -ymax and y <= ymax { pts.push((x * s, y * s)) }
    }
    pts
  }
  line(..conic(0.0), stroke: (paint: c.green, thickness: 1.1pt))
  line(..conic(0.5), stroke: (paint: c.blue, thickness: 1.1pt))
  line(..conic(1.0), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line(..conic(1.5), stroke: (paint: c.red, thickness: 1.1pt))
  // p の線分と、すべての曲線が通る点 (0, ±p)
  line((0, 0), (0, s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.07, 0.5 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$p$])
  circle((0, s), radius: 0.045, fill: c.ink, stroke: none)
  circle((0, -s), radius: 0.045, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.08, -0.08), anchor: "north-west", lab(size: 8pt)[F])
  content((0.8 * s, 0.8 * s), anchor: "south-west", lab(size: 8pt, fill: c.green)[円（$e = 0$）])
  content((-2.1 * s, 0.12 * s), anchor: "south-east", lab(size: 8pt, fill: c.blue)[楕円（$e = 0.5$）])
  content((-2.145 * s, 2.32 * s), anchor: "south", lab(size: 8pt, fill: c.orange)[放物線（$e = 1$）])
  content((-1.007 * s, -2.32 * s), anchor: "north", lab(size: 8pt, fill: c.red)[双曲線（$e = 1.5$）])
})

// 図6.2：楕円の大きさ。a = 2、e = 0.6（b = 1.6、ae = 1.2）。焦点 F は原点
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.0
  let e = 0.6
  let b = a * calc.sqrt(1 - e * e)
  let cc = a * e
  line((-cc - a - 0.35, 0), (-cc + a + 0.35, 0), stroke: (paint: c.line, thickness: 0.6pt))
  let pts = range(0, 181).map(i => { let t = 360deg * i / 180; (-cc + a * calc.cos(t), b * calc.sin(t)) })
  line(..pts, stroke: (paint: c.blue, thickness: 1.3pt))
  // 短半径
  line((-cc, 0), (-cc, b), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((-cc + 0.08, 0.55 * b), anchor: "west", lab(size: 8.5pt)[$b$])
  // 中心 C と焦点 F、F′
  circle((-cc, 0), radius: 0.04, fill: c.sub, stroke: none)
  content((-cc - 0.06, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[C])
  circle((-2 * cc, 0), radius: 0.06, fill: white, stroke: 0.8pt + c.ink)
  content((-2 * cc, -0.1), anchor: "north", lab(size: 8pt)[F′])
  // 長半径 a（楕円の下に寸法線）
  let yd = -b - 0.3
  line((-cc, yd), (-cc - a, yd), stroke: 0.6pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((-cc, -0.08), (-cc, yd - 0.1), stroke: (paint: c.line, thickness: 0.5pt))
  line((-cc - a, -0.08), (-cc - a, yd - 0.1), stroke: (paint: c.line, thickness: 0.5pt))
  content((-cc - a / 2, yd - 0.06), anchor: "north", lab(size: 8.5pt)[$a$])
  // C から F までの ae（軸の下）
  let ye = -0.5
  line((-cc, ye), (0, ye), stroke: 0.6pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((0, -0.08), (0, ye - 0.1), stroke: (paint: c.line, thickness: 0.5pt))
  content((-cc / 2, ye - 0.06), anchor: "north", lab(size: 8pt)[$a e$])
  // 近点・遠点
  circle((a - cc, 0), radius: 0.045, fill: c.blue, stroke: none)
  content((a - cc + 0.06, 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[近点])
  circle((-cc - a, 0), radius: 0.045, fill: c.blue, stroke: none)
  content((-cc - a - 0.06, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[遠点])
  // 点 P と r、φ
  let P = (-cc + a * calc.cos(60deg), b * calc.sin(60deg))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.8pt))
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  content((P.at(0) + 0.06, P.at(1) + 0.04), anchor: "south-west", lab(size: 8pt)[P])
  content((P.at(0) / 2 - 0.08, P.at(1) / 2), anchor: "east", lab(size: 8.5pt)[$r$])
  let ang = calc.atan2(P.at(0), P.at(1))
  arc((0, 0), start: 0deg, stop: ang, radius: 0.36, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.42 * calc.cos(ang / 2), 0.42 * calc.sin(ang / 2)), anchor: "south-west", lab(size: 8pt)[$phi$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.08, -0.08), anchor: "north-west", lab(size: 8pt)[F])
})

#opener(no: 6, title: [軌道の方程式], subtitle: [距離を角の関数として求め、軌道の形を決める])

#goals(time: [80〜100分],
  [時刻のかわりに角 $phi$ を使い、距離の逆数 $u = 1 \/ r$ が満たす式を、運動方程式から導ける],
  [逆2乗の引力のもとで#strong[軌道の方程式] $r = p \/ (1 + e cos phi)$ を導き、離心率 $e$ を全エネルギーで表せる],
  [軌道が#strong[円錐曲線]（円・楕円・放物線・双曲線）になることを示し、楕円の大きさを求められる],
)

#prereq[第5節（有効ポテンシャル）、第4節（中心力と極座標）、第3巻第5節（単振動）、第1巻第3節（合成関数の微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節では、有効ポテンシャルのグラフから、全エネルギーが負の物体は、中心からの距離が2つの値のあいだを行き来することがわかりました。

けれども、グラフからわかるのは、距離 $r$ がどの範囲で変わるかだけです。物体が平面の上にどんな曲線を描くのか、行き来しながら回る軌道が1周でもとの点に戻る閉じた曲線になるのかは、まだわかりません。

この節では、$r$ を時刻ではなく角 $phi$ の関数として求めます。逆2乗の引力では、うまい変数を選ぶと、運動方程式が第3巻の単振動と同じ形になります。

その結果、軌道は楕円・放物線・双曲線のどれかになることが、最後まで計算で示せます。

#recall(src: [第5・4節、第3巻第5節、第1巻第3節])[
  - 有効ポテンシャル（第5節）：中心力のもとで $E = (1 \/ 2) m r'^2 + U_"eff" (r)$ です。万有引力（$k = G M m$）では $U_"eff" = -k \/ r + L^2 \/ (2 m r^2)$ で、最小になるのは $r_0 = L^2 \/ (m k)$ です。
  - 中心力と極座標（第4節）：中心力 $f(r) bold(e)_r$ のもとで、$m r^2 phi' = L$ は一定で、$m (r'' - r phi'^2) = f(r)$ です。
  - 単振動（第3巻第5節）：$x'' = -omega^2 x$ を満たす $x$ は、定数 $C >= 0$ と $delta$ を使って $x = C cos (omega t - delta)$ と書けます（第3巻では、振幅を $a$、位相 $omega t - phi$ の中の定数を $phi$ と書きましたが、この節では $a$ と $phi$ をほかのものに使うので、$C$ と $delta$ と書きます）。
  - 合成関数の微分（第1巻第3節）：$r$ が $phi$ の関数で、$phi$ が $t$ の関数なら、$upright(d) r \/ upright(d) t = (upright(d) r \/ upright(d) phi)(upright(d) phi \/ upright(d) t)$ です。
]

#part[角の関数としての軌道]

#step(1, [時刻のかわりに角で調べる])[
  角運動量 $L$ は0でなく、正とします（負のときは、角 $phi$ を測る向きを逆にすれば正になります。$L = 0$ は、中心に向かってまっすぐ動く運動です）。

  すると $phi' = L \/ (m r^2)$ はいつも正で、$phi$ は時刻とともに増え続けます。$phi$ が決まれば時刻が1つに決まり、時刻が決まれば $r$ が決まるので、$r$ を $phi$ の関数とみなせます。合成関数の微分から
  $ r' = (dif r) / (dif phi) phi' = L / (m r^2) (dif r) / (dif phi) $
  です。
]

#step(2, [距離の逆数 $u = 1 \/ r$ を使う])[
  距離の逆数 $u = 1 \/ r$ を使います。$u$ を $phi$ で微分すると、合成関数の微分から
  $ (dif u) / (dif phi) = -1 / r^2 (dif r) / (dif phi) $
  です。これをステップ1の式と比べると、$r^2$ がちょうど消えて
  $ r' = -L / m (dif u) / (dif phi) $
  となります。
]

#step(3, [運動方程式を $u$ で書く])[
  ステップ2の式を、もう1回時刻で微分します。$L \/ m$ は定数で、$upright(d) u \/ upright(d) phi$ は $phi$ の関数なので、合成関数の微分と $phi' = L \/ (m r^2) = L u^2 \/ m$ から
  $ r'' = -L / m (dif^2 u) / (dif phi^2) phi' = -(L^2 u^2) / m^2 (dif^2 u) / (dif phi^2) $
  です。また、$r = 1 \/ u$ なので
  $ r phi'^2 = 1 / u ((L u^2) / m)^2 = (L^2 u^3) / m^2 $
  です。2つを運動方程式 $m (r'' - r phi'^2) = f(r)$ に入れると
  $ -(L^2 u^2) / m ((dif^2 u) / (dif phi^2) + u) = f(1 / u) $
  です。中心力 $f$ が距離で決まっていれば、これは $u$ を $phi$ の関数として決める式になります。
]

#step(4, [逆2乗の引力で解く])[
  万有引力では、$k = G M m$ として $f(r) = -k \/ r^2 = -k u^2$ です。ステップ3の式の右辺に入れて、両辺を $-L^2 u^2 \/ m$ で割ると
  $ (dif^2 u) / (dif phi^2) + u = (m k) / L^2 $
  です。右辺は定数です。$w = u - m k \/ L^2$ とおくと、$upright(d)^2 w \/ upright(d) phi^2 = upright(d)^2 u \/ upright(d) phi^2$ なので
  $ (dif^2 w) / (dif phi^2) = -w $
  となります。これは、変数が時刻 $t$ ではなく角 $phi$ で、$omega = 1$ の単振動の式です。したがって、定数 $C >= 0$ と $delta$ を使って $w = C cos (phi - delta)$ と書けます。

  $u$ が最も大きく、$r$ が最も小さくなるのは $phi = delta$ の向きです。角 $phi$ を、この向きから測りなおすと $delta = 0$ になり
  $ 1 / r = (m k) / L^2 + C cos phi $
  です。$p = L^2 \/ (m k)$、$e = C p$ とおくと、$1 \/ r = (1 + e cos phi) \/ p$ なので
  $ r = p / (1 + e cos phi) $
  です。
]

#step(5, [離心率 $e$ を全エネルギーで表す])[
  $phi = 0$ の点は、中心に最も近い点 $r_"min" = p \/ (1 + e)$ で、折り返し点なので $r' = 0$ です。したがって $E = U_"eff" (r_"min")$ です。$L^2 = m k p$ を使うと $U_"eff" = -k \/ r + k p \/ (2 r^2)$ なので、$1 \/ r_"min" = (1 + e) \/ p$ を入れて
  $ E = -k (1 + e) / p + (k p) / 2 ((1 + e) / p)^2 = k / (2 p) (1 + e) (-2 + 1 + e) = k / (2 p) (e^2 - 1) $
  です。$p = L^2 \/ (m k)$ を戻すと $e^2 = 1 + 2 E L^2 \/ (m k^2)$ です。$e = C p$ は0以上なので、正の平方根をとって、次のようになります。
  $ e = sqrt(1 + (2 E L^2) / (m k^2)) $
]

#theorem(title: [軌道の方程式])[
  逆2乗の引力 $f(r) = -k \/ r^2$（$k > 0$）のもとで、角運動量 $L != 0$、全エネルギー $E$ で動く質量 $m$ の物体の軌道は、引力の中心からの距離 $r$ と、中心に最も近い点の向きから測った角 $phi$ を使って
  $ r = p / (1 + e cos phi), quad p = L^2 / (m k), quad e = sqrt(1 + (2 E L^2) / (m k^2)) $
  と書けます。これを#strong[軌道の方程式]と呼び、$e$ を離心率（eccentricity）と呼びます。

  2体問題では、$m$ を換算質量 $mu$ に、$k$ を $G m_1 m_2$ に置きかえます。
]

#readeq[
  - #strong[意味]：$cos phi$ は $phi = 0$ で最大の1なので、$r$ はそこで最小の $p \/ (1 + e)$ です。$cos (-phi) = cos phi$ なので、軌道は、中心と最も近い点を結ぶ直線について対称です。
  - #strong[符号]：$E < 0$ なら $e < 1$、$E = 0$ なら $e = 1$、$E > 0$ なら $e > 1$ です。
  - #strong[単位]：$k = G M m$ の単位は $"N" dot "m"^2 = "kg" dot "m"^3"/s"^2$ です。$L$ の単位は $"kg" dot "m"^2"/s"$ なので、$p = L^2 \/ (m k)$ の単位は $"kg"^2 "m"^4 "s"^(-2) \/ ("kg"^2 "m"^3 "s"^(-2)) = "m"$ で、長さです。$e$ は単位のない数です。
  - #strong[確かめ]：$E$ が $U_"eff"$ の最小値 $-m k^2 \/ (2 L^2)$ に等しいとき、$e = 0$ で $r = p = L^2 \/ (m k)$ です。第5節の円軌道の半径 $r_0$ と一致します。
]

#part[円錐曲線]

#step(6, [直交座標に直す])[
  引力の中心を原点に、$phi = 0$ の向きを $x$ 軸にとると、$x = r cos phi$ です。軌道の方程式の分母を払うと $r + e r cos phi = p$ なので
  $ r = p - e x $
  です。両辺を2乗して $r^2 = x^2 + y^2$ を使うと、$x^2 + y^2 = (p - e x)^2$ で、整理すると次の式になります。
  $ (1 - e^2) x^2 + 2 p e x + y^2 = p^2 $
  $e$ の値で、曲線の形は次のように分かれます（図6.1）。
  - $e = 0$：$x^2 + y^2 = p^2$ で、半径 $p$ の円です。
  - $0 < e < 1$：$x^2$ の係数 $1 - e^2$ が正で、楕円です（ステップ7で形を調べます）。
  - $e = 1$：$x^2$ の項が消えて $x = (p^2 - y^2) \/ (2 p)$ となり、放物線です。
  - $e > 1$：$x^2$ の係数が負で、双曲線です。$r > 0$ なので $1 + e cos phi > 0$、つまり $cos phi > -1 \/ e$ の向きだけを通り、物体は遠くからやってきて、遠くへ去ります。2乗したので、式には双曲線のもう1つの枝（$p - e x < 0$ のほう）も含まれますが、軌道になるのは片方の枝だけです。
]

#zu("6.1", fig61, [同じ $p$ で離心率 $e$ の違う4つの軌道。引力の中心 F は、どれにとっても焦点で、4つとも中心の真上と真下で距離 $p$ の点（黒）を通る。$e$ が大きいほど、最も近い点は F に近づく。])

#definition(title: [定義　円錐曲線])[
  円・楕円・放物線・双曲線をまとめて、#strong[円錐曲線]（conic section）と呼びます。

  円錐の面を平面で切った切り口に現れる曲線だからです。どれも（双曲線は片方の枝が）、ある点 F からの距離 $r$ と角 $phi$ を使って、$r = p \/ (1 + e cos phi)$（$p > 0$、$e >= 0$）と書けます。点 F を焦点と呼びます。
]

軌道の方程式から、逆2乗の引力を受ける物体の軌道は、引力の中心を焦点とする円錐曲線です。全エネルギーが負なら楕円（$e = 0$ のときは円）、0なら放物線、正なら双曲線です。

#step(7, [楕円の大きさ])[
  $0 < e < 1$ のとき、$(1 - e^2) x^2 + 2 p e x + y^2 = p^2$ の $x$ の項を平方完成します。
  $ (1 - e^2) (x + (p e) / (1 - e^2))^2 + y^2 = p^2 + (p^2 e^2) / (1 - e^2) = p^2 / (1 - e^2) $
  両辺を $p^2 \/ (1 - e^2)$ で割ります。
  $ a = p / (1 - e^2), quad b = p / sqrt(1 - e^2) $
  とおくと、割ったあとの2つの係数は $(1 - e^2)^2 \/ p^2 = 1 \/ a^2$ と $(1 - e^2) \/ p^2 = 1 \/ b^2$ です。また、$p e \/ (1 - e^2) = a e$ なので
  $ (x + a e)^2 / a^2 + y^2 / b^2 = 1 $
  です。中心 C が $(-a e, 0)$ にあり、$x$ 方向の半分の長さが $a$、$y$ 方向の半分の長さが $b$ の楕円です（図6.2）。

  $a$ を長半径（semimajor axis）、$b$ を短半径（semiminor axis）と呼びます。

  $b = a sqrt(1 - e^2)$ なので、$e$ が0に近いほど円に近く、1に近いほど細長くなります。中心に最も近い点を近点（periapsis）、最も遠い点を遠点（apoapsis）と呼びます。

  そこまでの距離は、$p = a (1 - e^2) = a (1 - e)(1 + e)$ を使って
  $ r_"min" = p / (1 + e) = a (1 - e), quad r_"max" = p / (1 - e) = a (1 + e) $
  です。楕円の中心 C について F と対称な点 F′（C から F と反対の向きに $a e$ の点）も焦点で、楕円の上のどの点でも、F と F′ からの距離の和は $2 a$ です（確認問題6.2）。
]

#zu("6.2", fig62, [離心率 $e = 0.6$ の楕円の軌道。引力の中心は焦点 F にあり、楕円の中心 C から $a e$ だけずれている。近点までの距離は $a (1 - e)$、遠点までは $a (1 + e)$。点 P の位置は、F からの距離 $r$ と、近点の向きから測った角 $phi$ で表す。])

#example("read-14",title: [第5節の人工衛星の軌道])[
  第5節の#study-ref("read-13")[解説例「人工衛星の最も遠い点」]の人工衛星は、地球の中心から $r_1 = 7.0 times 10^6$~m の点を、中心向きと垂直に速さ $v_1 = 8.0 times 10^3$~m/s で通ります（$G M = 3.98 times 10^14 space "m"^3"/s"^2$）。

  $k = G M m$、$L = m r_1 v_1$ なので
  $ p = L^2 / (m k) = (r_1 v_1)^2 / (G M) = (7.0 times 10^6 times 8.0 times 10^3)^2 / (3.98 times 10^14) approx 7.88 times 10^6 "m" $
  です。$r_1$ では $r' = 0$ なので、$r_1$ は近点か遠点です。遠点だとすると $r_1 = p \/ (1 - e)$ から $e = 1 - p \/ r_1 < 0$ となり、$e >= 0$ に合いません。

  したがって $r_1$ は近点で、$r_1 = p \/ (1 + e)$ から $e = p \/ r_1 - 1 approx 0.126$ です。遠点までの距離は
  $ r_"max" = p / (1 - e) approx (7.88 times 10^6) / 0.874 approx 9.0 times 10^6 "m" $
  で、第5節で有効ポテンシャルから求めた値と一致します。長半径は、近点と遠点の距離の平均で、$a approx 8.0 times 10^6$~m です。$e$ が小さいので、軌道は円に近い楕円です。
]

#misread[
  「楕円の軌道では、太陽は楕円の中心にある」は誤りです。引力の中心は楕円の焦点 F にあり、楕円の中心 C から $a e$ だけずれています。

  そのため、惑星は太陽に近づいたり遠ざかったりします（距離は $a (1 - e)$ から $a (1 + e)$ まで）。地球の軌道は $e approx 0.017$ で、ずれは長半径の 2% にもなりません。

  けれども、彗星の軌道のように $e$ が1に近いと、太陽は楕円の端のほうにあります。
]

#stuck[
  #qa(
    [なぜ $u = 1 \/ r$ という変数を使うのですか。$r$ のままではいけないのですか。],
    [$r$ のままで $phi$ の関数として書くと、運動方程式は $(upright(d) r \/ upright(d) phi)^2$ を含む込み入った式になります。$u = 1 \/ r$ にすると、時刻から角に直すときに出てくる $u^2$ と、逆2乗の力の $u^2$ がちょうど打ち消し合い、右辺が定数の、単振動と同じ形の式になります。逆2乗の引力にぴったり合った変数です。],
  )
]

#summary[角 $phi$ と $u = 1 \/ r$ を使うと、逆2乗の引力の軌道は $r = p \/ (1 + e cos phi)$ と求まります。これは引力の中心を焦点とする円錐曲線で、$E < 0$ なら楕円です。]

#exercise("E6-0", [長半径と離心率を別々に読む],kind:[例題])[
固定した質量 $M$ の中心天体の万有引力だけを受ける、質量 $m$ の衛星を考えます。楕円軌道で中心天体からの最短距離が $2R$、最長距離が $6R$ です。

長半径と離心率を求め、同じ長半径の円軌道と全エネルギーを比べましょう。天体と衛星の質量は変えません。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  全エネルギーが0の物体は、$e = 1$ の軌道 $r = p \/ (1 + cos phi)$ を描きます。中心の天体の質量を $M$ とし、$k = G M m$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この式を直交座標に直し、$y^2 = p^2 - 2 p x$ となることを示しなさい。また、中心に最も近い点までの距離を求めなさい。],
    [(2)　中心に最も近い点での速さを、$G$、$M$、$p$ で表しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  楕円の軌道について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　近点と遠点までの距離 $r_"min"$、$r_"max"$ から、長半径と離心率が $a = (r_"min" + r_"max") \/ 2$、$e = (r_"max" - r_"min") \/ (r_"max" + r_"min")$ で求まることを示しなさい。],
    [(2)　地球の公転軌道は $r_"min" = 1.47 times 10^11$~m、$r_"max" = 1.52 times 10^11$~m、ハレー彗星の軌道は $r_"min" = 8.8 times 10^10$~m、$r_"max" = 5.3 times 10^12$~m です。それぞれの離心率を求めなさい。],
    [(3)　楕円の上の点の、焦点 F、F′ からの距離を $r_"F"$、$r_"F′"$ とします。楕円の中心から測った $x$ 座標を $X$ とすると、$r_"F" = a - e X$ となることを、ステップ6の $r = p - e x$ を使って示しなさい。これと、楕円が中心を通る縦の線について左右対称であることから、$r_"F" + r_"F′" = 2 a$ を示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  楕円の軌道（$E < 0$）の全エネルギーを考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$p = L^2 \/ (m k)$、$e^2 = 1 + 2 E L^2 \/ (m k^2)$、$a = p \/ (1 - e^2)$ を使って、全エネルギーが $E = -k \/ (2 a)$ と、長半径だけで決まることを示しなさい。],
    [(2)　地球の中心から $7.0 times 10^6$~m の点を半径に垂直に速さ $8.0 times 10^3$~m/s で通る衛星を考えます。長半径は約 $8.0 times 10^6$~m です。この衛星の、質量 1 kg あたりの全エネルギーを、この式で求めなさい。また、最初の点の速さと距離から直接求めた値と比べなさい（$G M = 3.98 times 10^14 space "m"^3"/s"^2$）。],
  )
]

#exercise("s6.4", [6.4])[
  中心からの距離の3乗に反比例する引力 $f(r) = -c \/ r^3$（$c > 0$ は定数）を受ける物体を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ3の式を使って、$u = 1 \/ r$ が $upright(d)^2 u \/ upright(d) phi^2 + (1 - m c \/ L^2) u = 0$ を満たすことを示しなさい。],
    [(2)　$m c > L^2$ のとき、$beta = sqrt(m c \/ L^2 - 1)$ とおくと、$u = u_0 upright(e)^(beta phi)$（$u_0 > 0$ は定数）がこの式を満たすことを確かめなさい。このとき、$phi$ が増えるにつれて $r$ はどう変わりますか。],
  )
]

#deepdive[
  力が逆2乗からわずかにずれると、ステップ4のように右辺が定数の式にはならず、軌道は一般には閉じなくなります。

  近点の向きが1周ごとに少しずつ回り、花びらのような形になります。水星の軌道では、ほかの惑星の引力と一般相対論の効果で、近点の向きがわずかに回っていることが観測されています（第8節「円軌道の安定性」、第48巻第7節「近日点移動」）。

  また、ステップ6で軌道にならないとした双曲線のもう1つの枝は、反発する力（$k < 0$）のもとでの軌道で、原子核による α 粒子の散乱を調べるときに使います（第7巻第10節「ラザフォード散乱」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([時刻のかわりに角を使い、$u = 1 \/ r$ が満たす式を導ける], [ステップ1〜3、手が止まりやすいところ、確認問題6.4]),
  ([逆2乗の引力のもとで軌道の方程式を導き、離心率を全エネルギーで表せる], [ステップ4・5、定理「軌道の方程式」、式を読む、#study-ref("read-14")[解説例「第5節の人工衛星の軌道」]、確認問題6.3]),
  ([軌道が円錐曲線になることを示し、楕円の大きさを求められる], [ステップ6・7、図6.1・6.2、円錐曲線の定義、よくある誤解、確認問題6.1・6.2]),
)

#nextsec([第7節　ケプラーの法則])[
  惑星の軌道が、太陽を焦点とする楕円になることがわかりました。次の節では、これがケプラーが観測から見つけた第1法則そのものであることを確かめます。

  そして、面積速度が一定であることと合わせて、公転の周期と長半径の関係を導きます。
]
]
