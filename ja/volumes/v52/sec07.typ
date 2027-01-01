#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：1~次元の同じ原子の列の状態密度 g(ω) = 2N/(π√(ωmax² − ω²))（青）と、同じ数 N の振動を ωD = (π/2)ωmax まで
// 一様に並べた1~次元のデバイ模型 g = N/ωD = (2/π)N/ωmax（橙の破線）。単位：横 ωmax、縦 N/ωmax。ω → 0 では両者は同じ。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 0.95
  xy-axes(x0: 0, x1: 1.75, y0: 0, y1: 2.7, sx: sx, sy: sy, xt: (1,), yt: (1, 2), xl: [$omega slash omega_"max"$], yl: [$g slash (N slash omega_"max")$])
  let gch = x => 2 / (calc.pi * calc.sqrt(1 - x * x))
  fplot(gch, 0, 0.972, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
  let gD = 2 / calc.pi
  line((0, gD * sy), (calc.pi / 2 * sx, gD * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((calc.pi / 2 * sx, 0), (calc.pi / 2 * sx, gD * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((1 * sx, 0), (1 * sx, 2.7 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((calc.pi / 2 * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.orange)[$omega_"D"$])
  content((0.93 * sx, 2.35 * sy), anchor: "east", lab(size: 7.5pt, fill: c.blue)[原子の列])
  content((1.2 * sx, gD * sy + 0.08), anchor: "south-west", lab(size: 7.5pt, fill: c.orange)[デバイ模型])
})

// 図7.2：ウムクラップ過程（2~次元の正方格子、単位 π/a、ゾーンは |kx|, |ky| ≤ 1）。q1 = (0.8, 0.1)、q2 = (0.5, 0.3)、
// 和 (1.3, 0.4) はゾーンの外。ステップ5の q1 + q2 = q3 + G で G = (2, 0)。緑の矢印は q3 から q1 + q2 へ向かう G。
// G だけずらした q3 = (−0.7, 0.4) がゾーンの中のフォノンで、x 成分の向きが逆になる。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.6
  rect((-s, -s), (s, s), fill: c.blue.lighten(86%), stroke: 0.6pt + c.sub)
  line((-1.3 * s, 0), (1.75 * s, 0), stroke: 0.4pt + c.sub)
  line((0, -1.1 * s), (0, 1.1 * s), stroke: 0.4pt + c.sub)
  let O = (0, 0)
  let q1 = (0.8 * s, 0.1 * s)
  let sum = (1.3 * s, 0.4 * s)
  let q3 = (-0.7 * s, 0.4 * s)
  arr(O, q1, color: c.blue, w: 1.0pt, s: 0.45)
  arr(q1, sum, color: c.blue, w: 1.0pt, s: 0.45)
  arr(q3, sum, color: c.green, w: 0.8pt, s: 0.45)
  arr(O, q3, color: c.orange, w: 1.2pt, s: 0.45)
  circle(sum, radius: 0.04, fill: c.ink, stroke: none)
  content((0.4 * s, 0.05 * s + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.blue)[$bold(q)_1$])
  content((1.05 * s + 0.12, 0.25 * s - 0.12), anchor: "north-west", lab(size: 7.5pt, fill: c.blue)[$bold(q)_2$])
  content((sum.at(0) + 0.08, sum.at(1) + 0.04), anchor: "south-west", lab(size: 7.5pt)[$bold(q)_1 + bold(q)_2$])
  content((-0.25 * s, 0.4 * s + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.green)[$bold(G)$])
  content((-0.35 * s - 0.06, 0.2 * s - 0.04), anchor: "north-east", lab(size: 7.5pt, fill: c.orange)[$bold(q)_3$])
  content((-0.97 * s, -0.95 * s), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[ゾーン])
})

#opener(no: 7, title: [格子比熱と熱伝導], subtitle: [フォノンの気体が熱をたくわえ、ぶつかり合いながら熱を運ぶ])

#goals(time: [80〜100分],
  [フォノンの状態密度とプランク分布から格子振動のエネルギーを求め、1~次元で状態密度が群速度の大きさに反比例する理由を説明し、原子列の状態密度を求められる],
  [低温の格子比熱が、音速だけで決まる$T^3$の形になることを、フォノンの気体として導き、デバイ模型の低温の式と同じになることを示せる],
  [#strong[格子熱伝導]の熱伝導率$kappa approx C v ell slash 3$から平均自由行程を見積もり、ウムクラップ過程が熱の流れの抵抗になることと、熱伝導率の温度による変化を説明できる],
)

#prereq[#box[第4節]（ゾーン）、#box[第5節]（分散関係と群速度）、#box[第6節]（フォノンとプランク分布）、#box[第36巻]#sym.wj;#box[第8節]（平均自由行程と輸送係数）、#box[第45巻]#sym.wj;#box[第3節]（波数の数え方）、#box[第45巻]#sym.wj;#box[第9節]（$pi^4 slash 15$の積分）、#box[第45巻]#sym.wj;#box[第11節]（デバイ模型）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第45巻]#sym.wj;#box[第11節]のデバイ模型は、固体の比熱をよく説明しましたが、分散関係を直線とみなす近似でした。

#box[第6節]で格子振動をフォノンの気体と見たので、比熱のどの部分が近似によらずに正しく、どの部分が模型に頼っているのかを、はっきりさせられます。

絶縁体で熱を運ぶのは主にフォノンです。衝突までに進む距離が温度とともにどう変わるかを調べると、熱伝導率が低温で極大になる理由もわかります。

#recall(src: [#box[第5節]、#box[第6節]、#box[第36巻]#sym.wj;#box[第8節]、#box[第45巻]#sym.wj;#box[第3節]、#box[第45巻]#sym.wj;#box[第9節]、#box[第45巻]#sym.wj;#box[第11節]])[
  - 分散関係と群速度（#box[第5節]）：同じ原子の列の分散関係は$omega_k = omega_"max" abs(sin(k a slash 2))$で（$omega_"max"$は最大の角振動数）、$k > 0$の群速度は$(a omega_"max" slash 2) cos(k a slash 2)$です。
  - フォノン（#box[第6節]）：波数$k$のフォノンはエネルギー$ℏ omega_k$をもち、熱平衡の平均の数は$1 slash (ee^(ℏ omega_k slash (k_"B" T)) - 1)$です。散乱では、エネルギーと、$ℏ G$の分だけゆるい$ℏ k$の和が保存されます（$G$とゾーンは#box[第4節]）。
  - 平均自由行程と熱伝導率（#box[第36巻]#sym.wj;#box[第8節]）：気体の分子がぶつかるまでに進む距離の平均を$ell$とすると、熱伝導率は$kappa approx n c chevron.l v chevron.r ell slash 3$（$c$は分子1~つあたりの熱容量）です。
  - 波数の数え方（#box[第45巻]#sym.wj;#box[第3節]）：長さ$L$の周期的な境界条件では、波数は間隔$2 pi slash L$で並び、幅$dif k$の中に$L dif k slash (2 pi)$~個あります。3~次元では、1~つの波数が$(2 pi)^3 slash V$の体積を占めます。
  - 積分（#box[第45巻]#sym.wj;#box[第9節]）：$integral_0^oo x^3 slash (ee^x - 1) dif x = pi^4 slash 15$です。
  - デバイ模型（#box[第45巻]#sym.wj;#box[第11節]）：状態密度を$g(omega) = 9 N omega^2 slash omega_"D"^3$（$omega < omega_"D"$）とし、$omega_"D" = v (6 pi^2 n)^(1 slash 3)$、$3 slash v^3 = 1 slash v_"L"^3 + 2 slash v_"T"^3$です。低温では、体積$V$の結晶の熱容量が$(12 pi^4 slash 5) N k_"B" (T slash theta_"D")^3$（$theta_"D" = ℏ omega_"D" slash k_"B"$）です。
]

#part[フォノンの気体の比熱]

#step(1, [格子振動のエネルギー])[
  #box[第6節]から、格子振動のエネルギーの熱平衡での平均は、すべての波数と枝の振動子についての和
  $ E = sum_(bold(k), s) ℏ omega_(bold(k) s) (1 / (ee^(ℏ omega_(bold(k) s) slash (k_"B" T)) - 1) + 1 / 2) $
  です。角振動数が$omega$と$omega + dif omega$のあいだにある振動子の数を$g(omega) dif omega$（フォノンの状態密度）とすると、零点エネルギーの和$E_0$を除いて
  $ E = E_0 + integral_0^oo (ℏ omega g(omega)) / (ee^(ℏ omega slash (k_"B" T)) - 1) dif omega $
  です。比熱は、$g(omega)$だけで決まります。
]

#step(2, [状態密度は群速度に反比例する])[
  1~次元の列（$N$~個、長さ$L = N a$）では、波数$k$と$-k$の2~つが同じ$omega$をもち、幅$dif k$に$L dif k slash (2 pi)$~個の波数があるので
  $ g(omega) dif omega = 2 times L / (2 pi) dif k, quad "つまり" quad g(omega) = L / (pi abs(dif omega slash upright(d) k)) $
  です。#strong[状態密度は群速度に反比例し]、群速度が0になるゾーンの境目で大きくなります。

  同じ原子の列では$abs(dif omega slash upright(d) k) = (a slash 2) sqrt(omega_"max"^2 - omega^2)$なので（確認問題7.1(1)）
  $ g(omega) = (2 N) / (pi sqrt(omega_"max"^2 - omega^2)) quad (0 < omega < omega_"max") $
  です（図7.1）。$omega -> 0$では、音速$v = a omega_"max" slash 2$の直線の分散関係の値$L slash (pi v)$に近づきます。
]

#zu("7.1", fig71, [1~次元の同じ原子の列の状態密度（青）と、同じ数$N$の振動を$omega_"D" = (pi slash 2) omega_"max"$まで一様に並べた1~次元のデバイ模型（橙の破線）。どちらも面積は$N$で、$omega -> 0$では同じ値。列の状態密度は、群速度が0になる$omega_"max"$で大きくなる。])

#step(3, [低温の比熱は音速だけで決まる])[
  低温（$k_"B" T << ℏ omega_"max"$）では、$ℏ omega lt.tilde k_"B" T$の振動子しかフォノンをもちません。それは音響モードの長い波長の振動で、3~つの音響モード（縦波の音速$v_"L"$、横波の音速$v_"T"$が2~つ）の分散関係は$omega = v_s k$です。

  3~次元では、音速が進む向きによらないとすると、各モードの状態密度は、半径$k = omega slash v_s$の球の中の波数の数$V k^3 slash (6 pi^2)$を$omega$で微分して$V omega^2 slash (2 pi^2 v_s^3)$なので
  $ g(omega) = (V omega^2) / (2 pi^2) (1 / v_"L"^3 + 2 / v_"T"^3) $
  です。この形が使えなくなる$omega_"max"$の近くでは、$x = ℏ omega slash (k_"B" T)$が大きく、被積分関数が$ee^(-x)$で小さいので、この形のまま$oo$まで積分してかまいません。
  $ E - E_0 = V / (2 pi^2) (1 / v_"L"^3 + 2 / v_"T"^3) ((k_"B" T)^4) / ℏ^3 integral_0^oo x^3 / (ee^x - 1) dif x = (pi^2 V) / 30 (1 / v_"L"^3 + 2 / v_"T"^3) ((k_"B" T)^4) / ℏ^3 $
  です。これを$T$で微分し、体積$V$で割ると、次の定理になります。
]

#theorem(title: [定理　低温の格子比熱])[
  十分に低い温度では、結晶の格子振動の単位体積あたりの熱容量は
  $ C = (2 pi^2) / 15 k_"B" ((k_"B" T) / ℏ)^3 (1 / v_"L"^3 + 2 / v_"T"^3) $
  で、$T^3$に比例します。係数は、長い波長の音速だけで決まります。
]

#readeq[
  - #strong[デバイ模型と同じ]：$3 slash v^3 = 1 slash v_"L"^3 + 2 slash v_"T"^3$と$theta_"D" = ℏ v (6 pi^2 n)^(1 slash 3) slash k_"B"$を入れると、$C = (12 pi^4 slash 5) n k_"B" (T slash theta_"D")^3$（$n = N slash V$）になります（確認問題7.1(3)）。デバイ模型の低温の式は、模型によらず正しい結果です。
  - #strong[模型に頼る部分]：中ぐらいの温度の比熱は、状態密度の全体の形で決まり、デバイ模型の$omega^2$のままでは合いません（1~次元の例が図7.1）。高温（$k_"B" T >> ℏ omega_"max"$）では、どの振動子も平均のエネルギーが$k_"B" T$になり、比熱は振動子の数だけで決まります（デュロン-プティの法則）。
  - #strong[光子と同じ形]：#box[第45巻]#sym.wj;#box[第9節]の黒体放射のエネルギー密度と同じ形で、光の速さ$c$と2~つの偏光の向きが、音速と3~つのモードに変わっただけです。
]

#part[フォノンが熱を運ぶ]

#step(4, [フォノンの気体の熱伝導])[
  結晶に温度の勾配があると、熱い側にはフォノンが多く、冷たい側には少なくなります。フォノンは群速度で動き回り、ほかのフォノンや結晶の乱れにぶつかって向きを変えます。

  これは、#box[第36巻]#sym.wj;#box[第8節]の気体の分子と同じ状況です。分子1~つあたりの熱容量$c$と数密度$n$の積$n c$を、フォノンの気体の単位体積あたりの熱容量$C$にかえ、平均の速さを音速の目安$v$、ぶつかるまでの距離の平均（平均自由行程）を$ell$とすると
  $ kappa approx 1 / 3 C v ell $
  です。
]

#definition(title: [定義　格子熱伝導])[
  結晶の中で、フォノンが熱を運ぶことを、#strong[格子熱伝導]（lattice thermal conduction）と呼びます。

  熱伝導率の目安は、単位体積あたりの格子振動の熱容量$C$、音速$v$、フォノンの平均自由行程$ell$で、$kappa approx C v ell slash 3$です。
]

#example("read-7",split:false,title: [シリコンのフォノンの平均自由行程])[
  室温のシリコンの熱伝導率は約$148$~#box[W/(m·K)]、単位体積あたりの熱容量は、比熱712~#box[J/(kg·K)]と密度$2.33 times 10^3$~#box[kg/m³]の積で$C approx 1.66 times 10^6$~#box[J/(m³·K)]、平均の音速は約$6.4 times 10^3$~#box[m/s]です。定義の式から
  $ ell approx (3 kappa) / (C v) = (3 times 148) / (1.66 times 10^6 times 6.4 times 10^3) "m" med approx 4.2 times 10^(-8) "m" med = 42 "nm" $
  です。結晶の格子定数（0.543~nm）の約80~倍で、室温の空気の分子の平均自由行程（#box[第36巻]#sym.wj;#box[第8節]の67~nm）と同じくらいです。

  ただし、実際のフォノンの平均自由行程は振動数で大きくちがい、ずっと長いものも熱を多く運んでいます。この値は、平均の目安です。
]

#step(5, [ウムクラップ過程])[
  ポテンシャルエネルギーの、ずれの3#sym.wj;次以上の項のために、2~つのフォノン$bold(q)_1$、$bold(q)_2$がぶつかって1~つのフォノン$bold(q)_3$になる（あるいはその逆の）ことが起こります。

  #box[第6節]と同じ格子点の和から、波数の関係は$bold(q)_1 + bold(q)_2 = bold(q)_3 + bold(G)$です。
  - $bold(G) = 0$の#strong[ノーマル過程]（normal process）では、フォノン全体の$ℏ bold(q)$の和が変わりません。熱を運ぶ向きにフォノンがかたよっていると、そのかたよりは衝突のあとも残るので、熱の流れは止められません。
  - $bold(G) != 0$の#strong[ウムクラップ過程]（umklapp process）では、$bold(q)_1 + bold(q)_2$がゾーンの外に出て、$bold(G)$だけずらしたゾーンの中の$bold(q)_3$は、逆向きの成分をもちます（図7.2）。和が$ℏ bold(G)$だけ変わり、かたよりがこわされるので、熱の流れの抵抗になります。
]

#zu("7.2", fig72, [ウムクラップ過程（正方格子のゾーン）。2~つのフォノン$bold(q)_1$、$bold(q)_2$の和はゾーンの外に出る。逆格子ベクトル$bold(G)$だけずらしたゾーンの中の$bold(q)_3 = bold(q)_1 + bold(q)_2 - bold(G)$は、$x$#sym.wj;成分の向きが逆になる。])

#step(6, [熱伝導率の温度による変化])[
  - 高温（$T >> theta_"D"$）：$C$はほぼ一定です。フォノンの数は$T$に比例して増え、ぶつかる相手が増えるので$ell prop 1 slash T$、$kappa prop 1 slash T$です。
  - 低温：ウムクラップ過程には、$bold(q)_1 + bold(q)_2$がゾーンの外に出るだけの、波数の大きな（ゾーンの境目の半分ほどの）フォノンが必要です。そのエネルギーは$k_"B" theta_"D"$の数分の1（$k_"B" theta_"D" slash b$、$b$は2から3ほど）なので、その数は、温度を下げると$ee^(-theta_"D" slash (b T))$のように急に減り、$ell$は急に長くなります。
  - さらに低温：$ell$は結晶の大きさや乱れで頭打ちになり、$kappa prop C prop T^3$で小さくなります。
  熱伝導率は、中ぐらいの温度で山をもちます。
]

#stuck[
  #qa(
    [ノーマル過程でもフォノンはぶつかって向きを変えるのに、なぜ熱の流れの抵抗にならないのですか。],
    [ぶつかる前と後で、フォノン全体の$ℏ bold(q)$の和が同じだからです。熱の流れは、フォノンが流れの向きに多いという、全体のかたよりで運ばれます。ノーマル過程は、個々のフォノンをいれかえても、全体のかたよりを変えません。全体のかたよりを変えるのは、和を$ℏ bold(G)$だけ変えるウムクラップ過程と、結晶の乱れや表面での散乱です。],
  )
]

#misread[
  「熱をよく伝えるのは、電気をよく通す金属だけ」というのは誤りです。電気を通さないダイヤモンドの室温の熱伝導率は約2000~#box[W/(m·K)]で、銅（約400~#box[W/(m·K)]）の5~倍ほどあります。

  ダイヤモンドは軽い原子が強く結合していて、音速が大きく、デバイ温度が2000~Kほどと高いので、室温ではウムクラップ過程が起きにくく、フォノンが遠くまで熱を運びます。
]

#summary[低温の格子比熱は音速だけで決まる$T^3$の形で、デバイ模型の式と同じです。\ フォノンは$kappa approx C v ell slash 3$で熱を運び、ウムクラップ過程が抵抗になります。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  比熱と状態密度を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　同じ原子の列で$abs(dif omega slash upright(d) k) = (a slash 2) sqrt(omega_"max"^2 - omega^2)$を示し、状態密度の式を導きなさい。#h(1.2pt)$integral_0^(omega_"max") g(omega) dif omega = N$を確かめなさい。],
    [(2)　ステップ3の$E - E_0$の式で、#h(1.2pt)$integral_0^oo x^3 slash (ee^x - 1) dif x = pi^4 slash 15$を使ったあとの係数$pi^2 slash 30$を確かめ、$T$で微分し$V$で割って、定理の式を導きなさい。],
    [(3)　定理の式に$V$をかけると、デバイ模型の低温の熱容量$(12 pi^4 slash 5) N k_"B" (T slash theta_"D")^3$になることを示しなさい（思い出そうの$v$と$theta_"D"$の式と、$N = n V$を使う）。],
  )
]

#exercise("s7.2", [7.2])[
  熱伝導率と平均自由行程を見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ダイヤモンドの室温の熱伝導率を2000~#box[W/(m·K)]、単位体積あたりの熱容量を$1.8 times 10^6$~#box[J/(m³·K)]、平均の音速を$1.4 times 10^4$~#box[m/s]として、平均自由行程を見積もり、室温のシリコンの値42~nmとくらべなさい。],
    [(2)　$T >> theta_"D"$で、熱容量が一定、平均自由行程がフォノンの数に反比例するとき、熱伝導率が温度とともにどう変わるかを答えなさい。],
    [(3)　シリコン（平均の音速$6.35 times 10^3$~#box[m/s]）を1.0~Kに冷やすと、平均自由行程は結晶の大きさ$L = 1.0$~mmになります。定理の式（$v_"L" = v_"T" = 6.35 times 10^3$~#box[m/s]とみなす）で$C$を求め、熱伝導率を見積もりなさい（$ℏ = 1.055 times 10^(-34)$~#box[J·s]、$k_"B" = 1.381 times 10^(-23)$~#box[J/K]）。],
  )
]

#exercise("s7.3", [7.3])[
  ノーマル過程とウムクラップ過程を、波数の関係だけで調べます（エネルギーの保存は、ここでは考えません）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次元の格子（間隔$a$）で、$q_1 = 0.7 pi slash a$と$q_2 = 0.6 pi slash a$のフォノンがぶつかって1~つのフォノンになるとき、ゾーンの中の$q_3$を求めなさい。ノーマル過程とウムクラップ過程のどちらですか。],
    [(2)　(1)で$q_1 = 0.3 pi slash a$、$q_2 = 0.4 pi slash a$ならどうなりますか。],
    [(3)　(1)の$q_3$のフォノンの群速度の向きは、$q_1$、$q_2$のフォノンの群速度の向きとくらべて、どうなっていますか（#box[第5節]の分散関係を使う）。],
  )
]

#deepdive[
  金属では、伝導電子も熱を運び、ふつうはフォノンより多くを運びます（#box[第53巻]#sym.wj;#box[第1節]「自由電子模型と電気伝導」）。

  ノーマル過程とウムクラップ過程の区別は、パイエルスが1929~年に示しました。ダイヤモンドの熱伝導率は、炭素12と炭素13の割合でも変わり、炭素13を減らした結晶では、さらに大きくなります。

  フォノンは、質量のちがう同位体の原子でも散乱されるからです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([格子振動のエネルギーを状態密度で書き、1~次元の列の状態密度を群速度から求められる], [ステップ1・2、図7.1、確認問題7.1(1)]),
  ([低温の格子比熱が音速だけで決まる$T^3$の形になることを導き、デバイ模型と同じことを示せる], [ステップ3、定理、式を読む、確認問題7.1(2)(3)]),
  ([格子熱伝導の熱伝導率から平均自由行程を見積もり、ウムクラップ過程と温度による変化を説明できる], [ステップ4〜6、定義、#study-ref("read-7")[解説例「シリコンのフォノンの平均自由行程」]、図7.2、手が止まりやすいところ、よくある誤解、確認問題7.2・7.3]),
)

#nextsec([第8節　結晶の結合])[
  結晶をばらばらの原子にするのに必要なエネルギー（凝集エネルギー）を見積もります。イオン結晶ではクーロンのエネルギーの和（マーデルング定数）、希ガスの結晶ではファン・デル・ワールス力と交換による反発が、結合を決めます。
]
]
