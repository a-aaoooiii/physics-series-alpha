#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：4次の係数が負のランダウの自由エネルギーf − f_0 = a m² + b m⁴ + g m⁶（b = −1、g = 1、T_0でa = 0）。
// a = 0.40（青、T > T_1）、0.30（紫、T_t < T < T_1）、0.25（緑、T = T_t）、0.15（橙、T_0 < T < T_t）。
// 緑ではm = 0とm = ±m_1（m_1² = 1/2）の3~つの谷が同じ高さ0に並ぶ。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 22.0
  line((-1.08 * sx, 0), (1.15 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -0.068 * sy), (0, 0.104 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.18 * sx, 0), anchor: "west", lab(size: 8pt)[$m$])
  content((0.06, 0.105 * sy), anchor: "south-west", lab(size: 8pt)[$f - f_0$])
  let F(a) = m => a * m * m - calc.pow(m, 4) + calc.pow(m, 6)
  fplot(F(0.40), -0.7596, 0.7596, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dotted"))
  fplot(F(0.30), -0.8724, 0.8724, sx: sx, sy: sy, n: 140, stroke: (paint: c.purple, thickness: 1.2pt, dash: "dashed"))
  fplot(F(0.25), -0.9107, 0.9107, sx: sx, sy: sy, n: 140, stroke: 1.2pt + c.green)
  fplot(F(0.15), -0.9706, 0.9706, sx: sx, sy: sy, n: 160, stroke: 1.2pt + c.orange)
  let m1 = calc.sqrt(0.5)
  for sg in (1, -1) {
    circle((sg * m1 * sx, 0), radius: 0.055, fill: c.green, stroke: none)
  }
  circle((0, 0), radius: 0.055, fill: c.green, stroke: none)
  content((m1 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.green)[$m_1$])
  content((-m1 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.green)[$-m_1$])
  for (k, (col, t)) in ((c.blue, [$T > T_1$]), (c.purple, [$T_"t" < T < T_1$]), (c.green, [$T = T_"t"$]), (c.orange, [$T_0 < T < T_"t"$])).enumerate() {
    let y = (0.085 - 0.021 * k) * sy
    line((1.32 * sx, y), (1.5 * sx, y), stroke: (paint: col, thickness: 1.2pt, dash: ("dotted", "dashed", none, none).at(k)))
    content((1.54 * sx, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
})

// 図8.2：秩序変数と温度。(a) 2次転移（b > 0）：mはT_cで0から続けて立ち上がる。
// (b) 1次転移（b = −1、g = 1、a_0 = 1、T_0 = 0の目盛り）：秩序のある枝m² = (1 + √(1 − 3T))/3、T_t = 1/4、T_1 = 1/3。
// 平衡（青）はT_tでm_1 = √(1/2)からとぶ（点線）。破線は準安定な部分で、温める（橙）と秩序のある枝をT_1までたどり、
// m = √(1/3)から0へとぶ。冷やす（緑）とm = 0をT_0までたどり、0から √(2/3)へとぶ。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 3.4
  let hh = 1.8
  let ax(x0, ylab) = {
    line((x0, 0), (x0 + w + 0.15, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    line((x0, 0), (x0, hh + 0.2), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    content((x0 + 0.06, hh + 0.22), anchor: "south-west", lab(size: 8pt)[#ylab])
    content((x0 + w + 0.18, 0), anchor: "west", lab(size: 8pt)[$T$])
  }
  let tick(x, t) = {
    line((x, 0), (x, -0.08), stroke: 0.5pt + c.sub)
    content((x, -0.1), anchor: "north", lab(size: 8pt)[#t])
  }
  // (a) 2次転移
  ax(0, [(a) 2~次転移　$m$])
  line(..range(0, 41).map(k => {
    let t = 0.5 + k * 0.0125
    (w * (t - 0.5) * 1.2, hh * 0.85 * calc.sqrt(calc.max(0, 1 - t) / 0.5))
  }), stroke: 1.2pt + c.blue)
  line((w * 0.6, 0), (w, 0), stroke: 1.2pt + c.blue)
  tick(w * 0.6, [$T_"c"$])
  // (b) 1次転移
  let x1 = w + 1.4
  ax(x1, [(b) 1~次転移　$m$])
  let X(t) = x1 + (t + 0.12) / 0.57 * w
  let Y(m) = m / 0.9 * hh
  let mo(t) = calc.sqrt((1 + calc.sqrt(1 - 3 * t)) / 3)
  let br(t0, t1, n) = range(0, n + 1).map(k => {
    let t = t0 + (t1 - t0) * k / n
    (X(t), Y(mo(t)))
  })
  line(..br(-0.12, 0.25, 40), stroke: 1.2pt + c.blue)
  line(..br(0.25, 1 / 3 - 0.0004, 40), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((X(0.25), 0), (X(0.45), 0), stroke: 1.2pt + c.blue)
  line((X(0), 0.05), (X(0.25), 0.05), stroke: (paint: c.green, thickness: 1.0pt, dash: "dashed"))
  line((X(0.25), Y(calc.sqrt(0.5))), (X(0.25), 0), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line((X(1 / 3), Y(calc.sqrt(1 / 3)) - 0.05), (X(1 / 3), 0.06), stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.45))
  line((X(0), 0.05), (X(0), Y(calc.sqrt(2 / 3)) - 0.06), stroke: 0.9pt + c.green, mark: (end: ">", fill: c.green, scale: 0.45))
  content((X(1 / 3) + 0.08, Y(0.3)), anchor: "west", lab(size: 8pt, fill: c.orange)[温める])
  content((X(0) + 0.08, Y(0.3)), anchor: "west", lab(size: 8pt, fill: c.green)[冷やす])
  tick(X(0), [$T_0$])
  line((X(0.25), 0), (X(0.25), -0.08), stroke: 0.5pt + c.sub)
  content((X(0.25) - 0.03, -0.1), anchor: "north-east", lab(size: 8pt)[$T_"t"$])
  line((X(1 / 3), 0), (X(1 / 3), -0.08), stroke: 0.5pt + c.sub)
  content((X(1 / 3) + 0.03, -0.1), anchor: "north-west", lab(size: 8pt)[$T_1$])
})

// 図8.3：1次転移の線と、その終わりの点。(a)磁石：T < T_cでh = 0の線をまたぐとmが ±m_0のあいだでとぶ。線はT_cで終わる。
// (b)液体と気体（模式図）：共存曲線をまたぐと密度がとぶ。曲線は臨界点で終わる。
#let fig83 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 3.0
  let hh = 2.0
  let ax(x0, xl, yl) = {
    line((x0, 0), (x0 + w + 0.15, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    line((x0, 0), (x0, hh + 0.15), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    content((x0 + w + 0.18, 0), anchor: "west", lab(size: 8pt)[#xl])
    content((x0 + 0.06, hh + 0.17), anchor: "south-west", lab(size: 8pt)[#yl])
  }
  // (a)磁石
  ax(0, [$T$], [(a)磁石　$h$])
  let tc = 0.72 * w
  line((0, hh / 2), (tc, hh / 2), stroke: 2pt + c.orange)
  circle((tc, hh / 2), radius: 0.07, fill: c.red, stroke: none)
  content((tc + 0.1, hh / 2 + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[臨界点])
  line((0, hh / 2), (-0.08, hh / 2), stroke: 0.5pt + c.sub)
  content((-0.1, hh / 2), anchor: "east", lab(size: 8pt)[0])
  line((tc, 0), (tc, -0.08), stroke: 0.5pt + c.sub)
  content((tc, -0.1), anchor: "north", lab(size: 8pt)[$T_"c"$])
  content((0.38 * w, hh * 0.78), anchor: "center", lab(size: 8pt, fill: c.sub)[$m > 0$])
  content((0.38 * w, hh * 0.22), anchor: "center", lab(size: 8pt, fill: c.sub)[$m < 0$])
  // (b)液体と気体
  let x1 = w + 1.3
  ax(x1, [$T$], [(b)液体と気体　$P$])
  let P(u) = 0.1 + 0.75 * calc.pow(u, 1.8)
  line(..range(0, 31).map(k => {
    let u = k / 30
    (x1 + (0.25 + 0.5 * u) * w, P(u) * hh)
  }), stroke: 2pt + c.orange)
  circle((x1 + 0.75 * w, 0.85 * hh), radius: 0.07, fill: c.red, stroke: none)
  content((x1 + 0.75 * w + 0.1, 0.85 * hh + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[臨界点])
  content((x1 + 0.3 * w, hh * 0.62), anchor: "center", lab(size: 8pt, fill: c.sub)[液体])
  content((x1 + 0.72 * w, hh * 0.25), anchor: "center", lab(size: 8pt, fill: c.sub)[気体])
})

#opener(no: 8, title: [1~次転移と2~次転移], subtitle: [秩序変数がとぶ転移と、続けて変わる転移を分ける])

#goals(time: [80〜100分],
  [自由エネルギーの微分のとびで、#strong[1~次転移]と#strong[2~次転移]を区別し、潜熱のある・なしと結びつけられる],
  [4次の係数が負のランダウ理論から、1~次転移の温度、秩序変数のとび、潜熱を求められる],
  [過冷却・過熱とヒステリシスを、自由エネルギーの谷の形から説明できる],
)

#prereq[第7節（ランダウ理論）、第6節（磁場と秩序の向き）、第33巻第2・5〜#box[7節]（ギブス-デュエムの関係式、平衡条件、相平衡と相図、潜熱）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第33巻では、水が沸騰するとき、温度が変わらないまま潜熱を吸うことを見ました。一方、第7節のランダウ理論では、秩序変数が$T_"c"$で0から続けて立ち上がり、潜熱はありませんでした。相転移には、少なくとも2~つの種類があるようです。

この節では、自由エネルギーのどの微分がとぶかで相転移を分けます。そのうえで、ランダウ理論で、とびのある転移がどう起こるかを調べます。

#recall(src: [第7節、第6節、第33巻第2・5〜#box[7節]])[
  - ランダウ理論（第7節）：$f = f_0 + a m^2 + b m^4 - h m$、$a = a_0 (T - T_"c")$、$b > 0$で、$T < T_"c"$の谷は$m_0^2 = -a slash (2 b)$でした。$m$とエントロピーは続いていて、熱容量がとびました。
  - 平衡と相の共存（第33巻第5・#box[6節]）：温度と圧力を保つと、ギブスの自由エネルギーが最小の状態が平衡です。2~つの相は、温度・圧力・化学ポテンシャルが等しいときに共存し、液体と気体の共存曲線は臨界点で終わります。
  - 潜熱と化学ポテンシャル（第33巻第2・#box[7節]）：1~molを相1から相2へ移すのに要る熱が潜熱$L = T (s_2 - s_1)$です。1~molあたりのエントロピー$s$と体積$v$は、$dif mu = -s dif T + v dif P$のとおり、化学ポテンシャル$mu$の偏微分から求められます。
  - 磁場と秩序の向き（第6節）：$T < T_"c"$で、$h -> +0$では$+m_0$が、$h -> -0$では$-m_0$が選ばれました。
]

#part[転移を2~つに分ける]

#step(1, [転移の点で、何がとぶか])[
  相転移の点では、2~つの相の自由エネルギーが等しくなっています（第33巻第6節で、化学ポテンシャルが等しいとしたのと同じです）。

  温度や磁場を少し変えると、どちらが低いかが入れかわり、平衡はいつも低いほうです。そのため、平衡の自由エネルギー$f$は転移の点でも続いていますが、傾きは2~つの相でちがうことがあります。

  1つあたりのエントロピーと秩序変数は、$f$の1~階の微分
  $ s = -(partial f) / (partial T), quad m = -(partial f) / (partial h) $
  です。水の沸騰では、エントロピーと体積がとびます。第7節の例では$s$と$m$が連続で、自由エネルギーを温度で2回微分して求める熱容量がとびました。
]

#definition(title: [定義　1~次転移と2~次転移])[
  相転移の点で、平衡の自由エネルギーの1~階の微分（エントロピー、体積、秩序変数など）のどれかがとぶ転移を、#strong[1~次転移]（first-order transition）と呼びます。

  1~階の微分はすべて続いていて、2~階の微分（熱容量、圧縮率、磁化率など）がとぶか発散する転移を、#strong[2~次転移]（second-order transition）と呼びます。
]

#readeq[
  - #strong[名前]：はじめてとぶ微分の階数で呼ぶ分け方で、エーレンフェストが1933年に考えました。2~階の微分が発散するものも2~次転移に入れ、連続転移（continuous transition）とも呼びます。
  - #strong[潜熱]：エントロピーがとぶと、$T Delta s$の潜熱が出入りします。2~次転移では、エントロピーが続いているので、潜熱はありません。
]

#step(2, [身近な転移を分ける])[
  よく知られた転移を分けると、次のようになります（$v$は1~molあたりの体積、$L$は潜熱）。
  #align(center, table(columns: (auto, auto, auto), align: (left, left, center), inset: (x: 7pt, y: 3.5pt), stroke: 0.5pt + c.sub,
    [転移], [1~階の微分], [種類],
    [水の沸騰（1~気圧）], [$s$、$v$がとぶ（$L = 4.07 times 10^4$~J/#sym.wj;mol）], [1次],
    [氷の融解（1~気圧）], [$s$、$v$がとぶ（$L = 6.0 times 10^3$~J/#sym.wj;mol）], [1次],
    [鉄の強磁性（磁場0、1043~K）], [続く（熱容量が鋭い山）], [2次],
    [液体と気体の臨界点], [続く（圧縮率が発散）], [2次],
  ))
  液体と気体の転移は、臨界点を通るときだけ2~次転移になります。
]

#part[4次の係数が負のとき]

#step(3, [$m^6$の項を加える])[
  第7節では$b > 0$としました。物質によっては$b < 0$のこともあり、そのときは$m$が大きいところで$f$が下がりすぎないように、$m^6$の項を加えます。$h = 0$で
  $ f(m) = f_0 + a m^2 + b m^4 + g m^6 quad (b < 0, space g > 0) $
  とし、$a = a_0 (T - T_0)$とします。$T_0$は$a$の符号が変わる温度です。$x = m^2$とおき、かっこの中を平方完成すると
  $ f - f_0 = x (a + b x + g x^2) = x (g (x - x_1)^2 + a - b^2 / (4 g)), quad x_1 = (abs(b)) / (2 g) $
  です。$a > b^2 slash (4 g)$なら、かっこの中はいつも正で、$m = 0$が最小です。$a < b^2 slash (4 g)$になると、$x_1$の近くでかっこの中が負になり、$m != 0$の谷のほうが低くなります。
]

#step(4, [とびの起こる温度])[
  入れかわるのは$a = b^2 slash (4 g)$のときで、このとき$f - f_0 = g m^2 (m^2 - x_1)^2$です。$m = 0$と$m = plus.minus m_1$（$m_1 = sqrt(x_1)$）の3~つの谷が、同じ高さ0に並びます（図8.1の緑）。転移の温度は
  $ T_"t" = T_0 + b^2 / (4 a_0 g) $
  で、秩序変数は0から$m_1 = sqrt(abs(b) slash (2 g))$へとびます。1~次転移で、$a$が0になる$T_0$より高い温度で起こります。

  $b^2 slash (a_0 g)$は、温度の単位Kをもちます。
]

#zu("8.1", fig81, [4次の係数が負のときの自由エネルギー$f - f_0 = a m^2 + b m^4 + g m^6$。温度を下げると、$T_1$（ステップ6）で横の谷が現れ（紫）、$T_"t"$で3~つの谷が同じ高さになり（緑）、その下では横の谷のほうが低くなる（橙）。])

#step(5, [潜熱])[
  谷の底の値$f(m(T), T)$を$T$で微分すると
  $ (dif f) / (dif T) = (partial f) / (partial m) (dif m) / (dif T) + (partial f) / (partial T) = (partial f) / (partial T) $
  です。谷の底では$partial f slash partial m = 0$だからです。$T$を含むのは$f_0$と$a$だけなので、$s_0 = -upright(d) f_0 slash upright(d) T$として$s = s_0 (T) - a_0 m^2$です。

  $T_"t"$では、秩序のない側が$s_0$、ある側が$s_0 - a_0 m_1^2$なので、エントロピーは
  $ Delta s = a_0 m_1^2 = (a_0 abs(b)) / (2 g) $
  だけとびます。温めて$T_"t"$を通るとき、1~つあたり$T_"t" Delta s$の潜熱を吸います。$b > 0$の第7節では、$m$が0から続けて立ち上がるので、$Delta s = 0$でした。
]

#step(6, [過冷却と過熱])[
  谷の底にいる状態は、少しずれても元に戻るので、もっと低い谷があっても、すぐには移りません。このような状態を#emph[準安定]（metastable）な状態と呼びます。

  $m = 0$が谷になるのは、$f''(0) = 2 a > 0$、つまり$T > T_0$の間です。$m != 0$の谷は
  $ f'(m) = 2 m (a + 2 b x + 3 g x^2) = 0 $
  が$x > 0$の解をもつ間、判別式から$b^2 >= 3 a g$の間あります。その上の限界は
  $ T_1 = T_0 + b^2 / (3 a_0 g) $
  です。$T_0 < T_"t" < T_1$なので、上から冷やすと$T_0$まで$m = 0$にとどまれ（#emph[過冷却]、supercooling）、下から温めると$T_1$まで秩序が残れます（#emph[過熱]）。

  行きと帰りで道がちがうヒステリシスです（図8.2 (b)）。実際には、不純物や表面から新しい相ができ始めるので、ふつうは限界の手前で移ります。

  きれいな水を静かに冷やすと、0 °Cより下でも凍らないことがあるのは、過冷却の例です。
]

#zu("8.2", fig82, [秩序変数と温度。(a) 2~次転移では、$m$は$T_"c"$で0から続けて立ち上がる。(b) 1~次転移では、平衡の$m$（青）は$T_"t"$でとぶ（点線）。温めると$T_1$まで（橙）、冷やすと$T_0$まで（緑）、もとの谷にとどまれる。破線は準安定な部分。])

#example("read-8",title: [1~次転移の温度と潜熱])[
  ある物質で、$a_0 = 1.0 times 10^(-23)$~J/K、$T_0 = 390$~K、$b = -1.0 times 10^(-21)$~J、$g = 2.5 times 10^(-21)$~Jとします。ステップ4から
  $ T_"t" = 390 "K" + (1.0 times 10^(-21))^2 / (4 times 1.0 times 10^(-23) times 2.5 times 10^(-21)) "K" = 400 "K" $
  です。秩序変数は、0から$m_1 = sqrt(0.20) approx 0.45$へとびます。エントロピーのとびは、ステップ5から
  $ Delta s = a_0 m_1^2 = 1.0 times 10^(-23) times 0.20 "J/K" = 2.0 times 10^(-24) "J/K" $
  です。

  #block(width: 100%, sticky:true)[1~molあたりの潜熱は]
  $ L = N_"A" T_"t" Delta s = 6.02 times 10^23 times 400 times 2.0 times 10^(-24) "J/mol" approx 4.8 times 10^2 "J/mol" $
  で、氷の融解熱の12~分の1ほどです。ステップ6から$T_1 = 390 "K" + 13 "K" = 403$~Kで、ヒステリシスは390〜403~Kの間で起こりえます。
]

#part[磁場で起こる1~次転移]

#step(7, [1~次転移の線と、その終わりの点])[
  $b > 0$に戻り、$T < T_"c"$で磁場$h$を変えます。$h > 0$では$+m_0$の側の谷が、$h < 0$では$-m_0$の側の谷が低いので、$h$が0を横切ると、$m$は$-m_0$から$+m_0$へ$2 m_0$だけとびます。

  $m = -partial f slash partial h$がとぶので、1~次転移です。

  $T$と$h$の平面では、$h = 0$、$T < T_"c"$の線をまたぐと1~次転移が起こります（図8.3 (a)）。とび$2 m_0$は$T_"c"$に近づくと小さくなり、線は$T_"c"$で終わります。

  終わりの点を通る転移は、$m$が続けて変わる2~次転移です。液体と気体では、密度が秩序変数の役をし（第6節確認問題6.3）、共存曲線をまたぐと密度がとびます。

  曲線の終わりの臨界点では、密度のとびも潜熱も0です（図8.3 (b)）。
]

#zu("8.3", fig83, [1~次転移の線（橙）と、その終わりの臨界点。(a)磁石では、$h = 0$の線をまたぐと$m$が$plus.minus m_0$のあいだでとぶ。(b)液体と気体では、共存曲線をまたぐと密度がとぶ（模式図）。])

#stuck[
  #qa(
    [$T_0$と$T_"t"$は、どうちがうのですか。],
    [$T_0$は、$m = 0$が谷から山に変わる温度（$a = 0$）です。$T_"t"$は、谷の高さの順が入れかわる温度で、平衡の状態が変わるのはこちらです。$b > 0$では、どちらも同じ$T_"c"$でした。],
  )
  #qa(
    [どうして、谷の高さが等しい温度で転移が起こるのですか。],
    [平衡は、自由エネルギーがいちばん低い状態だからです（第33巻第5節）。谷の高さの順が入れかわる温度で、平衡の状態が変わります。2~つの相の化学ポテンシャルが等しいところを共存曲線とした、第33巻第6節と同じ考えです。],
  )
]

#misread[
  「1~次転移では、必ず潜熱が出入りする」は誤りです。$T < T_"c"$で磁場の向きを変えるとき、$m$はとびますが、$f(m) = f(-m)$の対称性から$+m_0$と$-m_0$のエントロピーは等しく、潜熱はありません。潜熱があるのは、エントロピーがとぶ1~次転移です。
]

#summary[1~階の微分がとぶと1~次転移、2~階の微分で初めてとぶか発散すると2~次転移です。\ $b < 0$では、$T_"t" = T_0 + b^2 slash (4 a_0 g)$で秩序変数がとびます。]

#exercise("E8-0", [3つの谷が並ぶ温度を求める],kind:[例題])[
無次元の秩序変数$m$に対し、粒子1つの自由エネルギーが
$ f(m)-f(0)=epsilon (a m^2-2m^4+4m^6), quad a=frac(T-280 "K",40 "K") $
です。$epsilon>0$は一定です。外場がないとき、$m=0$と$m != 0$の状態が共存する温度と、そのときの$abs(m)$の差を求めてください。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  $m$と$-m$が別の状態を表す系では、3~次の項が残ることがあります。そのような系で
  $ f = f_0 + a m^2 - w m^3 + b m^4 quad (w > 0, space b > 0, space a = a_0 (T - T_0)) $
  とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁場のないイジング模型では、$m^3$の項がないのはなぜですか。],
    [(2)　$f - f_0 = m^2 (a - w m + b m^2)$と書き、$m > 0$の谷が$m = 0$と同じ高さになる$a$と、そのときの$m$を求めなさい。],
    [(3)　この転移は、1~次転移と2~次転移のどちらですか。理由をつけて答えなさい。],
  )
]

#exercise("s8.2", [8.2])[
  $T < T_"c"$で、$f = f_0 + a m^2 + b m^4 - h m$（$a < 0$、$b > 0$）を考えます。$m = -m_0$の谷にいて、$h$を0から増やします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この谷がなくなるのは、$f'(m) = 0$と$f''(m) = 0$が同時に成り立つときです。そのときの$m$を求め、谷がなくなる磁場が$h_1 = 4 abs(a) m_0 slash (3 sqrt(3))$となることを示しなさい。],
    [(2)　平均場近似の$a_0 = k_"B" slash 2$、$b = k_"B" T_"c" slash 12$で、$T = 0.90 T_"c"$のときの$m_0$と$h_1 slash (k_"B" T_"c")$を求めなさい。],
    [(3)　$h$を正と負のあいだで行き来させると、$m$と$h$のグラフはどんな形になりますか。],
  )
]

#exercise("s8.3", [8.3])[
  ステップ3〜5で、$b < 0$のまま$b$を0に近づけます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$T_"t" - T_0$と、1つあたりの潜熱$T_"t" Delta s$を$b$で表し、$b -> 0$でどちらも0になることを示しなさい。],
    [(2)　$b = 0$のとき、$T < T_0$の秩序変数が$m_0 = (a_0 (T_0 - T) slash (3 g))^(1 slash 4)$になることを示しなさい。],
    [(3)　$b > 0$（第7節）と$b = 0$で、$T_0$の下での$m_0$の立ち上がり方を比べなさい。],
  )
]

#deepdive[
  2~次元のイジング模型の熱容量は、$T_"c"$でとぶのではなく発散します（第9節）。そのため今は、1~階の微分がとぶかどうかを主に見て、とばないものを連続転移と呼ぶことが多くなっています。

  磁場のないときの超伝導の転移は、熱容量がとぶ2~次転移で、第7節の形がよく合う例です（第54巻第4節「超伝導の現象」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([1~次転移と2~次転移を区別し、潜熱と結びつけられる], [ステップ1・2、第7節ステップ1、定義、式を読む、確認問題8.1]),
  ([$b < 0$のランダウ理論から、転移の温度・とび・潜熱を求められる], [ステップ3〜5、図8.1、#study-ref("read-8")[解説例「1~次転移の温度と潜熱」]、手が止まりやすいところ、確認問題8.1・8.3]),
  ([過冷却・過熱とヒステリシスを説明できる], [第7節ステップ5、この節のステップ6・7、図8.2・8.3、確認問題8.2]),
)

#nextsec([第9節　臨界指数])[
  臨界点のまわりで、量がべきの形で変わるときの指数を調べ、平均場近似の値と実験の値を比べます。
]
]
