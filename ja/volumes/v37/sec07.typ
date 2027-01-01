#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：ランダウの自由エネルギーf(m) − f_0 = a m² + b m⁴（b = 1）。a > 0（青、T > T_c）、a = 0（緑の破線、T = T_c）、
// a < 0（橙、T < T_c）。a < 0では、谷がm = ±√(−a/(2b))に分かれる。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 3.2
  line((-1.2 * sx, 0), (1.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -0.33 * sy), (0, 0.62 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.34 * sx, 0), anchor: "west", lab(size: 8pt)[$m$])
  content((0.06, 0.63 * sy), anchor: "south-west", lab(size: 8pt)[$f - f_0$])
  fplot(m => 0.3 * m * m + calc.pow(m, 4), -0.82, 0.82, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
  fplot(m => calc.pow(m, 4), -0.88, 0.88, sx: sx, sy: sy, n: 120, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  fplot(m => -0.6 * m * m + calc.pow(m, 4), -1.08, 1.08, sx: sx, sy: sy, n: 160, stroke: 1.2pt + c.orange)
  let m0 = calc.sqrt(0.3)
  for sg in (1, -1) {
    circle((sg * m0 * sx, -0.09 * sy), radius: 0.05, fill: c.orange, stroke: none)
    line((sg * m0 * sx, -0.09 * sy), (sg * m0 * sx, 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dashed"))
  }
  content((m0 * sx, -0.11 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$m_0$])
  content((-m0 * sx, -0.11 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$-m_0$])
  for (k, (col, t)) in ((c.blue, [$a > 0$]), (c.green, [$a = 0$]), (c.orange, [$a < 0$])).enumerate() {
    let y = (0.5 - 0.11 * k) * sy
    line((1.3 * sx, y), (1.48 * sx, y), stroke: (paint: col, thickness: 1.2pt, dash: if k == 1 { "dashed" } else { none }))
    content((1.52 * sx, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
})

// 図7.2：ランダウ理論の予言。(a)秩序変数m（T_cの下で(T_c − T)^(1/2)）。(b)磁化率の逆数1/χ（T_cの両側で直線、傾きの大きさの比が2）。
// (c) 1~つあたりの熱容量の、秩序による分（T_cでとびがある）。横はどれもT/T_c。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 3.0
  let hh = 1.6
  let ax(x0, ylab) = {
    line((x0, 0), (x0 + w + 0.15, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    line((x0, 0), (x0, hh + 0.2), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    content((x0 + 0.06, hh + 0.22), anchor: "south-west", lab(size: 8pt)[#ylab])
    line((x0 + w / 2, 0), (x0 + w / 2, -0.08), stroke: 0.5pt + c.sub)
    content((x0 + w / 2, -0.1), anchor: "north", lab(size: 8pt)[$T_"c"$])
    content((x0 + w + 0.18, 0), anchor: "west", lab(size: 8pt)[$T$])
  }
  // (a) m
  ax(0, [(a) $m$])
  line(..range(0, 41).map(k => {
    let t = 0.5 + k * 0.0125
    (w * (t - 0.5), hh * 0.95 * calc.sqrt(calc.max(0, 1 - t) / 0.5))
  }), stroke: 1.2pt + c.blue)
  line((w / 2, 0), (w, 0), stroke: 1.2pt + c.blue)
  // (b) 1/χ
  let x1 = 4.3
  ax(x1, [(b) $1 slash chi$])
  line((x1 + w / 2, 0), (x1 + w, hh * 0.5), stroke: 1.2pt + c.blue)
  line((x1 + w / 2, 0), (x1, hh * 1.0), stroke: 1.2pt + c.orange)
  content((x1 + w, hh * 0.58), anchor: "south-east", lab(size: 8pt, fill: c.blue)[傾き$s$])
  content((x1 + 0.45, hh * 0.95), anchor: "west", lab(size: 8pt, fill: c.orange)[傾き$-2 s$])
  // (c) c
  let x2 = 8.6
  ax(x2, [(c)熱容量の秩序の分])
  line((x2, hh * 0.45), (x2 + w / 2, hh * 0.8), stroke: 1.2pt + c.blue)
  line((x2 + w / 2, hh * 0.8), (x2 + w / 2, 0), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line((x2 + w / 2, 0), (x2 + w, 0), stroke: 1.2pt + c.blue)
  content((x2 + w / 2 + 0.08, hh * 0.45), anchor: "west", lab(size: 8pt, fill: c.blue)[とび$Delta c$])
})

#opener(no: 7, title: [ランダウ理論], subtitle: [秩序変数のべきで自由エネルギーを書くと、相転移の形が見える])

#goals(time: [80〜100分],
  [対称性から、秩序変数の自由エネルギーが偶数のべきで書けることを説明し、#strong[ランダウ理論]の自由エネルギーを書ける],
  [自由エネルギーが最小になる条件から、秩序変数とその温度による変化を求められる],
  [$T_"c"$のまわりの磁化率と熱容量のふるまいを導ける],
)

#prereq[第6節（磁化を決めたときの自由エネルギー$f(m)$、秩序変数）、第5節（平均場近似の結果）、第33巻第2・4・#box[5節]（エントロピー、熱容量、平衡条件、安定性）、第2巻第4節（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5・#box[6節]では、イジング模型の平均場近似から、自発磁化や自由エネルギーの形を求めました。けれども、相転移は磁石だけでなく、合金の原子の並び方、液体と気体、強誘電体など、いろいろな系で起こります。

それぞれの系で、細かい模型から計算し直すのは大変です。

ランダウは1937年に、細かい模型によらず、秩序変数が小さい$T_"c"$の近くで、自由エネルギーを秩序変数のべきで展開する方法を考えました。

どの項が現れるかは、対称性だけで決まります。この節では、その方法を使って、相転移のまわりのふるまいを一般的に調べます。

#recall(src: [第6節、第5節、第33巻第2・4・#box[5節]、第2巻第4節])[
  - エントロピーと熱容量（第33巻第2・#box[4節]）は、外場と体積を固定して$s=-partial f slash partial T$、$c=T partial s slash partial T$で求めます。
  - 磁化を決めたときの自由エネルギー（第6節）：平均場近似では、次の式でした。$T < T_"c"$では、$plus.minus m_0$に2~つの谷がありました。
    $ f(m) = -(z J) / 2 m^2 - k_"B" T s((1 + m) / 2), quad s(x) = -x ln x - (1 - x) ln (1 - x) $
  - 平均場近似の結果（第5節）：$m_0 approx sqrt(3 (T_"c" - T) slash T_"c")$、$T > T_"c"$で$m = h slash (k_"B" (T - T_"c"))$でした。
  - 平衡と安定性（第33巻第5節）：温度と体積、粒子数を固定すると、自由エネルギーが最小の状態が平衡です。極小点では1階微分は0です。2階微分も0なら、さらに高い次数の項を調べます。
  - テイラー展開（第2巻第4節）：$ln (1 + x) = x - x^2 slash 2 + x^3 slash 3 - x^4 slash 4 + dots$です。
]

#part[自由エネルギーをべきで書く]

#step(1, [対称性で、偶数のべきだけが残る])[
  秩序変数$m$が小さいとき、1つあたりの自由エネルギーを$m$のべきで展開します。$h = 0$のイジング模型は上下の反転で変わらないので、$f(m) = f(-m)$です。

  したがって、$m$や$m^3$のような奇数のべきの項はなく
  $ f(m) = f_0 + a m^2 + b m^4 + dots $
  です。磁場があるときは、そろえる向きのエネルギー$-h m$を足します。$T_"c"$より上では$m = 0$が最小なので$a > 0$、下では$m = 0$が山の頂上になるので$a < 0$です。

  $a$は$T_"c"$で符号を変えます。
]

#definition(title: [定義　ランダウ理論])[
  相転移の近くで、1つあたりの自由エネルギーを、秩序変数$m$のべきで
  $ f(m) = f_0 (T) + a_0 (T - T_"c") m^2 + b m^4 - h m $
  と書き、その最小から秩序変数などを求める方法を、#strong[ランダウ理論]（Landau theory）と呼びます。

  $a_0 > 0$、$b > 0$は、$T_"c"$の近くで一定とみなす定数です。
]

#readeq[
  - #strong[記号]：$f_0 (T)$は、秩序がないときの自由エネルギーで、$T_"c"$をなめらかに通ります。
  - #strong[意味]：$m^2$の係数が$T_"c"$で符号を変えることだけが、相転移を起こします。$b > 0$は、$m$が大きくなりすぎないように押さえる役です。
  - #strong[符号]：$b < 0$だと、$m$が大きいところで$f$がいくらでも下がってしまいます。そのときは$m^6$の項が必要になります（第8節）。
]

#step(2, [平均場近似の自由エネルギーと比べる])[
  第6節の$f(m)$を展開します。$s((1 + m) slash 2)$に$ln (1 plus.minus m)$のテイラー展開を入れて整理すると
  $ s((1 + m) / 2) = ln 2 - m^2 / 2 - m^4 / 12 - dots $
  です（確認問題7.3）。したがって
  $ f(m) = -k_"B" T ln 2 + (k_"B" T - z J) / 2 m^2 + (k_"B" T) / 12 m^4 + dots $
  で、$k_"B" T_"c" = z J$として$a_0 = k_"B" slash 2$、$b = k_"B" T_"c" slash 12$（$T_"c"$の近く）です。ランダウ理論の形になっています。
]

#zu("7.1", fig71, [ランダウの自由エネルギー$f - f_0 = a m^2 + b m^4$。$a > 0$（青）では谷は$m = 0$。$a = 0$（緑の破線）では底が平ら。$a < 0$（橙）では谷が$plus.minus m_0$に分かれる。])

#part[ランダウ理論の予言]

#step(3, [秩序変数])[
  $h = 0$で、$f$が最小になる$m$を求めます。$f'(m) = 2 a m + 4 b m^3 = 0$から、$m = 0$か$m^2 = -a slash (2 b)$です。$T < T_"c"$では$a < 0$で、$f''(m) = 2 a + 12 b m^2$は$m = 0$で負（山）、$m^2 = -a slash (2 b)$で$-4 a > 0$（谷）です。したがって
  $ m = plus.minus m_0, quad m_0 = sqrt((a_0 (T_"c" - T)) / (2 b)) $
  です（図7.1）。平均場近似の値を入れると$m_0^2 = 3 (T_"c" - T) slash T_"c"$で、第5節と一致します。
]

#step(4, [熱容量のとび])[
  $T < T_"c"$で$m_0$を入れると、$f = f_0 + a m_0^2 + b m_0^4 = f_0 - a^2 slash (4 b)$で
  $ f = f_0 (T) - (a_0^2 (T_"c" - T)^2) / (4 b) $
  です。エントロピーは$-partial f slash partial T$、熱容量はエントロピーの温度での微分に$T$をかけたものなので（第33巻第2・#box[4節]）、1つあたりの熱容量は$c = -T partial^2 f slash partial T^2$です。

  $T > T_"c"$では$f_0$だけですが、$T < T_"c"$では2~つめの項から$T a_0^2 slash (2 b)$が加わります。$T_"c"$では、熱容量が
  $ Delta c = (T_"c" a_0^2) / (2 b) $
  だけとびます（図7.2 (c)）。秩序変数とエントロピーは連続で、とぶのは熱容量です。
]

#step(5, [磁化率])[
  磁場$h$をかけると、最小の条件は$2 a m + 4 b m^3 = h$です。$h$を少し変えたときの$m$の変化$delta m$は
  $ (2 a + 12 b m^2) delta m = delta h $
  から求まります。磁化率にあたる量$chi = delta m slash delta h$（第2節の$chi_"m"$に比例します）は、$m = 0$（$T > T_"c"$）と$m^2 = -a slash (2 b)$（$T < T_"c"$）を入れて
  $ chi = 1 / (2 a_0 (T - T_"c")) quad (T > T_"c"), quad chi = 1 / (4 a_0 (T_"c" - T)) quad (T < T_"c") $
  です。どちらも$T_"c"$で発散し、$1 slash chi$は両側で直線で、傾きは低温側で$-4a_0$、高温側で$2a_0$です（図7.2 (b)）。
]

#zu("7.2", fig72, [ランダウ理論の予言。(a)秩序変数は$T_"c"$の下で$(T_"c" - T)^(1 slash 2)$に比例して立ち上がる。(b)磁化率の逆数は両側で直線で、傾きの大きさは低温側が高温側の2~倍。$s=2a_0$。(c)熱容量の秩序による分は、$T_"c"$でとぶ。])

#example("read-7",split:false,title: [平均場近似の熱容量のとび])[
  ステップ2の$a_0 = k_"B" slash 2$、$b = k_"B" T_"c" slash 12$を入れると
  $ Delta c = (T_"c" (k_"B" slash 2)^2) / (2 k_"B" T_"c" slash 12) = 3 / 2 k_"B" $
  です。1~molあたりでは$(3 slash 2) R approx 12.5$~#box[J/(mol·K)]です。磁化率は、$T > T_"c"$で
  $ chi = 1 / (k_"B" (T - T_"c")) $
  となり、第5節のキュリー-ワイスの法則と一致します。
]

#stuck[
  #qa(
    [$a$を$a_0 (T - T_"c")$と、温度の1次式にしてよいのはなぜですか。],
    [$a(T)$は$T_"c"$をなめらかに通り、そこで0になる関数です。$T_"c"$の近くだけを考えるので、テイラー展開の1~次の項だけを残しました。$b$も同じ理由で、$T_"c"$での値で一定とみなします。],
  )
]

#misread[
  「ランダウ理論には、平均場近似の欠点がない」は誤りです。ランダウ理論も、秩序変数を場所によらない一定の値とみて、ゆらぎを無視しています。

  $T_"c"$のごく近くでは、予言がずれます（第9・#box[10節]）。
]

#summary[対称性から$f = f_0 + a_0 (T - T_"c") m^2 + b m^4 - h m$と書け、その最小が平衡です。\ $m_0 prop (T_"c" - T)^(1 slash 2)$、$chi prop abs(T - T_"c")^(-1)$で、熱容量は$T_"c"$でとびます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  ある物質で、$a_0 = 2.0 times 10^(-24)$~J/K、$b = 1.0 times 10^(-21)$~J、$T_"c" = 500$~Kとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　490~Kでの秩序変数$m_0$を求めなさい。],
    [(2)　1つあたりの熱容量のとびを求め、1~molあたり（$N_"A" = 6.02 times 10^23$~個）に直しなさい。],
    [(3)　490~Kと510~Kの磁化率$chi$を求め、どちらが何#sym.wj;倍大きいかを答えなさい。],
  )
]

#exercise("s7.2", [7.2])[
  $T = T_"c"$で磁場$h$をかけます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　最小の条件から、$m = (h slash (4 b))^(1 slash 3)$を導きなさい。],
    [(2)　平均場近似の$b$を入れ、第5節の確認問題5.3の結果と一致することを確かめなさい。],
  )
]

#exercise("s7.3", [7.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$s(x) = -x ln x - (1 - x) ln (1 - x)$に$x = (1 + m) slash 2$を入れ、$ln (1 plus.minus m)$を$m^4$の項まで展開して、ステップ2の展開を確かめなさい。$m$の奇数のべきが出てこないのはなぜですか。],
    [(2)　$T < T_"c"$の1つあたりのエントロピー$-partial f slash partial T$を求め、$T_"c"$で連続になることを確かめなさい（潜熱がないこと）。],
  )
]

#deepdive[
  秩序変数が場所によって変わることを許すと、自由エネルギーに、場所による変化を表す$(nabla m)^2$の項が加わります。

  第10節では、これにあたる$nabla^2 m$の項を、平均場近似の隣の和から出して使います。この形を超伝導に使ったのが、第54巻第6節「ギンツブルグ-ランダウ理論」です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([対称性から偶数のべきの自由エネルギーを書ける], [ステップ1・2、定義、式を読む、手が止まりやすいところ、確認問題7.3]),
  ([最小の条件から秩序変数と温度による変化を求められる], [ステップ3、図7.1、確認問題7.1]),
  ([磁化率と熱容量のふるまいを導ける], [ステップ4・5、図7.2、#study-ref("read-7")[解説例「平均場近似の熱容量のとび」]、よくある誤解、確認問題5.3・7.1・7.2]),
)

#nextsec([第8節　1~次転移と2~次転移])[
  秩序変数がとびを起こす相転移と、連続に変わる相転移を区別します。
]
]
