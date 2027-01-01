#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：右へ進む山 u = f(x − vt)（上）と、そのエネルギー密度 e = S f'²（下）。エネルギーは傾きのあるところにあり、山と一緒に右へ運ばれる
#let fig71 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 0.8
  let F(X) = 1.0 * calc.exp(-calc.pow((X - 3.0) / b, 2))
  let dF(X) = -2 * (X - 3.0) / (b * b) * F(X)
  let y0 = 1.9
  line((-0.2, y0), (7.4, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.45, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(X => (X, y0 + F(X)), 0, 7.0, n: 200, stroke: (paint: c.blue, thickness: 1.0pt))
  content((3.0, y0 + 1.05), anchor: "south", lab(size: 8pt, fill: c.blue)[$u = f(x - v t)$])
  line((4.5, y0 + 0.75), (5.6, y0 + 0.75), stroke: (paint: c.red, thickness: 0.7pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((5.65, y0 + 0.75), anchor: "west", lab(size: 8pt, fill: c.red)[$v$])
  line((-0.2, 0), (7.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(X => (X, 0.55 * dF(X) * dF(X)), 0, 7.0, n: 300, stroke: (paint: c.orange, thickness: 1.0pt))
  content((5.0, 0.95), anchor: "west", lab(size: 8pt, fill: c.orange)[エネルギー密度 $e$])
})

// 図7.2：定在波 2a sin kx cos ωt のエネルギー密度。ωt = 0（ポテンシャルだけ、節のまわり。青）と、ωt = π/2（運動だけ、腹のまわり。橙の破線）
#let fig72 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let lam = 3.2
  line((-0.2, 0), (2 * lam + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * lam + 0.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(X => (X, 1.2 * calc.pow(calc.cos(2 * calc.pi * X / lam), 2)), 0, 2 * lam, n: 200, stroke: (paint: c.blue, thickness: 1.0pt))
  curve(X => (X, 1.2 * calc.pow(calc.sin(2 * calc.pi * X / lam), 2)), 0, 2 * lam, n: 200, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  for m in range(0, 5) {
    circle((m * lam / 2, 0), radius: 0.07, fill: c.red, stroke: none)
  }
  content((lam / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.red)[節])
  content((lam / 4, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[腹])
  content((lam, 1.28), anchor: "south", lab(size: 8pt, fill: c.blue)[$omega t = 0$])
  content((1.75 * lam, 1.28), anchor: "south", lab(size: 8pt, fill: c.orange)[$omega t = pi \/ 2$])
})

#opener(no: 7, title: [波のエネルギー], subtitle: [弦のエネルギーは、場所ごとに分かれ、波とともに運ばれる])

#goals(time: [80〜100分],
  [弦の運動エネルギーとポテンシャルエネルギーを、長さ1あたりの量（#strong[波のエネルギー密度]）で書ける],
  [ある点を通って運ばれるエネルギーの割合（#strong[波のエネルギーの流れ]）を張力と速度で書き、エネルギーの保存を、密度と流れの式で確かめられる],
  [進行波・正弦波・定在波・モードのエネルギーを求め、正弦波が運ぶ仕事率を計算できる],
)

#prereq[第2節（弦の運動方程式）、第3節（進行波）、第4節（正弦波）、第5節（定在波）、第6節（モード展開）、第3巻第10節（時間平均）、第1巻第9節（運動エネルギー、仕事）、第1巻第10節（ポテンシャルエネルギー）、第4巻第6節（偏微分の順序交換）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ロープの端を手でゆすると、離れたところにあるロープも動き出します。手がした仕事が、ロープを伝わって遠くへ運ばれたのです。音が耳に届き、日光が地面を温めるのも、波がエネルギーを運ぶからです。

1つの物体なら、エネルギーは運動エネルギーとポテンシャルエネルギーの和でした。弦では、エネルギーは弦の上に広がって分布し、時間とともに場所を移していきます。

この節では、エネルギーが弦の「どこに」「どれだけ」あるか（密度）と、ある点を通って「どれだけの割合で」運ばれるか（流れ）を求めます。

密度と流れで保存則を書く考え方は、電磁場や量子力学まで、この先ずっと使います。

#recall(src: [第2・3・6節、第1巻第9・10節、第10巻第2節])[
  - 弦の運動方程式（第2節）：$rho partial^2 u \/ partial t^2 = S partial^2 u \/ partial x^2$、$v = sqrt(S \/ rho)$ です。傾きが小さいとき、長さ $Delta x$ の部分の弦の長さは $Delta x sqrt(1 + (partial u \/ partial x)^2) approx Delta x (1 + (partial u \/ partial x)^2 \/ 2)$ でした。
  - 進行波（第3節）：$u = f(x - v t)$ は右へ速さ $v$ で進みます。$partial u \/ partial t = -v f'$、$partial u \/ partial x = f'$ です（$f'$ は、$f$ をその1つの変数で微分した関数）。
  - モード展開（第6節）：$u = sum q_n (t) sin(n pi x \/ L)$ で、$q''_n = -omega_n^2 q_n$ です。$sin(n pi x \/ L)$ どうし、$cos(n pi x \/ L)$ どうしは、$0 <= x <= L$ で直交し（$cos$ は第10巻第2節）、同じものの積の積分は $L \/ 2$ です。
  - 仕事と運動エネルギー（第1巻第9節）：運動エネルギーは $m v^2 \/ 2$ で、仕事率は（力）×（速度）です。
  - ポテンシャルエネルギー（第1巻第10節）：保存力に逆らって物体をゆっくり動かすのに必要な仕事が、ポテンシャルエネルギーの増えた分です。
]

#part[エネルギー密度]

#step(1, [運動エネルギーは、速度の2乗])[
  $x$ から $x + Delta x$ までの部分は、質量 $rho Delta x$ で、縦の速度 $partial u \/ partial t$ で動いています。その運動エネルギーは $(1 \/ 2) rho Delta x (partial u \/ partial t)^2$ で、長さ1あたりでは
  $ e_"K" = 1 / 2 rho ((partial u) / (partial t))^2 $
  です。
]

#step(2, [ポテンシャルエネルギーは、傾きの2乗])[
  まっすぐな弦を曲げると、弦は少し長くなります。$x$ から $x + Delta x$ までの部分では、長さが $(1 \/ 2)(partial u \/ partial x)^2 Delta x$ だけ増えます。

  張力 $S$ に逆らって弦をこの分だけ引き出すには、$S times (1 \/ 2)(partial u \/ partial x)^2 Delta x$ の仕事が必要です。弦が伸びると張力も少し増えますが、その増え方は傾きの2乗の小ささなので、仕事の違いは（張力の増え）×（伸び）で、傾きの4乗の小ささです。

  傾きの2乗の範囲では、張力は $S$ のままとしてかまいません。これが、その部分にたくわえられたポテンシャルエネルギーで、長さ1あたりでは
  $ e_"U" = 1 / 2 S ((partial u) / (partial x))^2 $
  です。
]

#definition(title: [定義　波のエネルギー密度])[
  張力 $S$、線密度 $rho$ の弦の、長さ1あたりのエネルギー
  $ e = 1 / 2 rho ((partial u) / (partial t))^2 + 1 / 2 S ((partial u) / (partial x))^2 $
  を、#strong[波のエネルギー密度]（energy density）と呼びます。1つ目の項が運動エネルギー、2つ目がポテンシャルエネルギーの密度です。

  $x = a$ から $b$ までの弦のエネルギーは $integral_a^b e dif x$ です。
]

#stuck[
  #qa(
    [ポテンシャルエネルギーは、なぜずれ $u$ ではなく、傾きの2乗で決まるのですか。],
    [弦全体を上へ平行にずらしても（$u$ が一定）、弦は伸びないので、張力は仕事をしません。エネルギーがたまるのは、弦が伸びるとき、つまり傾きがあるときだけです。伸びは傾きの2乗に比例するので（第2節）、エネルギーも傾きの2乗に比例します。ばねと違って張力ははじめから $S$ なので、エネルギーは弦の伸びの2乗ではなく、伸びそのもの（傾きの2乗）に比例します。],
  )
]

#part[エネルギーの流れ]

#step(3, [左の部分が右の部分にする仕事])[
  場所 $x$ で、弦を左右に分けて考えます。左の部分は、右の部分の左端を、張力 $S$ で接線の向きに左へ引いています。

  その縦の成分は、第2節ステップ2と同じく $-S partial u \/ partial x$ です。この力が、縦の速度 $partial u \/ partial t$ で動く点にする仕事率は
  $ P = -S (partial u) / (partial x) (partial u) / (partial t) $
  です。これは、1秒あたりに、点 $x$ を通って左から右へ運ばれるエネルギーです。
]

#definition(title: [定義　波のエネルギーの流れ])[
  $P = -S (partial u \/ partial x)(partial u \/ partial t)$ を、点 $x$ での#strong[波のエネルギーの流れ]（energy flux）と呼びます。

  点 $x$ を通って、1秒あたりに左から右へ運ばれるエネルギーで、単位は W です。
]

#step(4, [エネルギーの保存を、密度と流れで書く])[
  エネルギー密度を時刻で微分します。弦の運動方程式 $rho partial^2 u \/ partial t^2 = S partial^2 u \/ partial x^2$ と、偏微分の順序を入れかえてよいこと（第4巻第6節）を使うと
  $ (partial e) / (partial t) &= rho (partial u) / (partial t) (partial^2 u) / (partial t^2) + S (partial u) / (partial x) (partial^2 u) / (partial t partial x) = S ((partial u) / (partial t) (partial^2 u) / (partial x^2) + (partial u) / (partial x) (partial^2 u) / (partial x partial t)) \
  &= partial / (partial x) (S (partial u) / (partial x) (partial u) / (partial t)) = -(partial P) / (partial x) $
  です（2行目は、積の微分を逆に読みました）。つまり
  $ (partial e) / (partial t) + (partial P) / (partial x) = 0 $
  です。両辺を $a$ から $b$ まで積分すると
  $ upright(d) / (upright(d) t) integral_a^b e dif x = P(a) - P(b) $
  で、区間の中のエネルギーは、左端から入る流れと右端から出る流れの差だけ変わります。エネルギーは、どこかで急に消えたり生まれたりせず、となりへ流れることでしか移りません。
]

#readeq[
  - #strong[意味]：$partial e \/ partial t + partial P \/ partial x = 0$ は、エネルギーが「その場で」保存されることを表します。ある場所のエネルギーが増えるのは、流れが出ていくより多く入ってくる（$partial P \/ partial x < 0$）ときだけです。
  - #strong[符号]：$P > 0$ ならエネルギーは右へ、$P < 0$ なら左へ流れます。
  - #strong[単位]：$e$ は J/m、$P$ は W です。$partial e \/ partial t$ も $partial P \/ partial x$ も W/m です。
  - #strong[確かめ]：両端を固定した弦では、端で $partial u \/ partial t = 0$ なので $P = 0$ です。弦全体のエネルギー $integral_0^L e dif x$ は一定で、エネルギーは外へ逃げません。
]

#part[進行波と正弦波]

#step(5, [進行波は、エネルギーを速さ $v$ で運ぶ])[
  右へ進む進行波 $u = f(x - v t)$ では、$partial u \/ partial t = -v f'$、$partial u \/ partial x = f'$ なので
  $ e_"K" = 1 / 2 rho v^2 f'^2 = 1 / 2 S f'^2 = e_"U" $
  です（$rho v^2 = S$）。#strong[運動エネルギーとポテンシャルエネルギーは、どこでも等しく]、$e = S f'^2$ です。流れは
  $ P = -S f' (-v f') = v S f'^2 = v e $
  で、エネルギーが、密度 $e$ のまま速さ $v$ で右へ運ばれていることを表します（図7.1）。エネルギーは傾きのあるところにあり、山といっしょに進みます。
]

#zu("7.1", fig71, [右へ進む山 $u = f(x - v t)$（上、青）と、そのエネルギー密度 $e = S f'^2$（下、橙）。エネルギーは山の斜面にあり、山といっしょに速さ $v$ で右へ運ばれる。])

#example("read-11",title: [正弦波が運ぶ仕事率])[
  正弦波 $u = a cos(k x - omega t)$ では、$f' = -a k sin(k x - omega t)$ なので
  $ e = S a^2 k^2 sin^2 (k x - omega t) = rho omega^2 a^2 sin^2 (k x - omega t) $
  です（$S k^2 = rho v^2 k^2 = rho omega^2$）。$sin^2$ の1周期の平均は $1 \/ 2$ なので、エネルギー密度と流れの時間平均（第3巻第10節と同じく $chevron.l space chevron.r$ で表します）は
  $ chevron.l e chevron.r = 1 / 2 rho omega^2 a^2, quad chevron.l P chevron.r = v chevron.l e chevron.r = 1 / 2 rho v omega^2 a^2 = 1 / 2 sqrt(rho S) omega^2 a^2 $
  です（$rho v = sqrt(rho S)$）。運ばれる仕事率は、振幅の2乗と振動数の2乗に比例します。

  第2節の#study-ref("read-3")[解説例「ギターの弦」]と第4節の#study-ref("read-7")[解説例「ギターの弦の正弦波」]で扱った弦（$rho = 1.0 times 10^(-3)$~kg/m、$v = 300$~m/s）で、440~Hz（$omega = 2 pi times 440 approx 2.76 times 10^3$~rad/s）、振幅 1.0~mm の正弦波なら
  $ chevron.l P chevron.r = 1 / 2 times 1.0 times 10^(-3) times 300 times (2.76 times 10^3)^2 times (1.0 times 10^(-3))^2 "W" approx 1.1 "W" $
  です。
]

#misread[
  「波は、弦の物質を運ぶ」は誤りです。弦の点は、もとの場所のまわりで縦に振動するだけで、遠くへは行きません。運ばれるのは、形とエネルギーです。
]

#part[定在波とモードのエネルギー]

#step(6, [定在波は、平均するとエネルギーを運ばない])[
  定在波 $u = 2 a sin k x cos omega t$ では
  $ P = -S (2 a k cos k x cos omega t)(-2 a omega sin k x sin omega t) = S a^2 k omega sin 2 k x sin 2 omega t $
  です。$sin 2 omega t$ の1周期の平均は0なので、平均すると、どの点でもエネルギーは運ばれません。第5節の定在波は、振幅と振動数が同じで、左右に進む2つの波の和です。

  一般に $u = f(x - v t) + g(x + v t)$ なら、流れは $P = S v (f'^2 - g'^2)$ で、2つの波をかけた項は消え、右へ運ぶ流れから左へ運ぶ流れを引いたものになります。

  定在波では、2つの流れが平均で等しく、打ち消し合います。

  エネルギーは、節と腹のあいだを行き来します。$omega t = 0$ では弦は止まっていて、エネルギーはすべてポテンシャルエネルギーで、傾きの大きい節のまわりにあります。

  $omega t = pi \/ 2$ では弦はまっすぐで、エネルギーはすべて運動エネルギーで、速さの大きい腹のまわりにあります（図7.2）。
]

#zu("7.2", fig72, [定在波のエネルギー密度。$omega t = 0$（青）では、すべてポテンシャルエネルギーで、節（赤の点）のまわりにある。$omega t = pi \/ 2$（橙の破線）では、すべて運動エネルギーで、腹のまわりにある。エネルギーは節と腹のあいだを行き来するだけで、平均すると運ばれない。])

#step(7, [モードごとのエネルギー])[
  両端を固定した弦の動きを、モード展開 $u = sum q_n (t) sin(k_n x)$（$k_n = n pi \/ L$）で書きます。$sin(k_n x)$ どうし、$cos(k_n x)$ どうしの直交から、違う $n$ の積の項は積分で消え
  $ integral_0^L ((partial u) / (partial t))^2 dif x = L / 2 sum_n q'^2_n, quad integral_0^L ((partial u) / (partial x))^2 dif x = L / 2 sum_n k_n^2 q_n^2 $
  です。$S k_n^2 = rho omega_n^2$ を使うと、弦全体のエネルギーは
  $ E = sum_n E_n, quad E_n = (rho L) / 4 (q'^2_n + omega_n^2 q_n^2) $
  です。$q''_n = -omega_n^2 q_n$ から、第9巻第8節と同じく、それぞれの $E_n$ は一定です。#strong[モードどうしは、エネルギーをやりとりしません]。

  $rho L \/ 2$ は弦の質量の半分なので、各モードは、質量が弦の半分の振動子のようにふるまいます。
]

#summary[弦のエネルギー密度は $rho (partial u \/ partial t)^2 \/ 2 + S (partial u \/ partial x)^2 \/ 2$、流れは $-S (partial u \/ partial x)(partial u \/ partial t)$ で、$partial e \/ partial t + partial P \/ partial x = 0$ です。進行波はエネルギーを速さ $v$ で運びます。]

#exercise("E7-0", [同じ仕事率で高い音を出す],kind:[例題])[
張力と線密度が一定の長い弦に、右向きの正弦波を送ります。振動数を3倍にして、運ぶ仕事率の平均を変えないためには振幅を何倍にしますか。そのとき弦の各点が上下する速さの最大値は何倍ですか。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  張力 40~N、線密度 $1.0 times 10^(-3)$~kg/m の長い弦に、振動数 100~Hz、振幅 2.0~mm の正弦波を送ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギー密度の平均と、運ばれる仕事率の平均を求めなさい。],
    [(2)　同じ弦と振動数で、仕事率を2倍にするには、振幅をいくらにすればよいですか。],
  )
]

#exercise("s7.2", [7.2])[
  同じ張力 $S$ で張った、線密度 $rho$ の弦と $4 rho$ の弦に、同じ振動数、同じ振幅の正弦波を送ります。運ばれる仕事率の平均の比と、波の速さの比を求めなさい。
]

#exercise("s7.3", [7.3])[
  張力 $S$、線密度 $rho$、長さ $L$ の両端固定の弦の中央を、高さ $h$ までつまんで三角形にし、静かにはなします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　はなす直前の弦のエネルギー（ポテンシャルエネルギーだけ）が $2 S h^2 \/ L$ であることを、エネルギー密度を積分して示しなさい。],
    [(2)　初めの形の $sin(n pi x \/ L)$ の係数 $A_n = 8 h sin(n pi \/ 2) \/ (n^2 pi^2)$ を使い、モードごとのエネルギー $E_n$ を求め、その和が (1) と一致することを確かめなさい。奇数の $n$ についての和 $1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c = pi^2 \/ 8$ を使ってかまいません。],
  )
]

#exercise("s7.4", [7.4])[
  定在波 $u = 2 a sin k x cos omega t$（$omega = v k$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　隣り合う2つの節のあいだ（$0 <= x <= pi \/ k$）のエネルギーを計算し、時刻によらないことを示しなさい。],
    [(2)　(1) の結果を、節では流れ $P$ がいつも0であることから説明しなさい。],
  )
]

#deepdive[
  $partial e \/ partial t + partial P \/ partial x = 0$ の形の式を、保存則の局所的な形（連続の式）と呼びます。3次元では、流れはベクトルになり、$partial \/ partial x$ は発散に変わります（第15巻第9節「連続の式と拡散方程式」）。

  電磁場のエネルギーの流れはポインティングベクトルと呼ばれ（第21巻第4節「ポインティングの定理」）、量子力学では、確率の密度と流れが、同じ形の式を満たします（第38巻第5節「確率の保存」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([弦の運動エネルギーとポテンシャルエネルギーの密度を書ける], [ステップ1・2、波のエネルギー密度の定義、手が止まりやすいところ、確認問題7.3]),
  ([エネルギーの流れを書き、密度と流れの式でエネルギーの保存を確かめられる], [ステップ3・4、波のエネルギーの流れの定義、式を読む、確認問題7.4]),
  ([進行波・正弦波・定在波・モードのエネルギーを求め、正弦波の仕事率を計算できる], [ステップ5・6・7、図7.1・7.2、#study-ref("read-11")[解説例「正弦波が運ぶ仕事率」]、よくある誤解、確認問題7.1・7.2・7.3]),
)

#nextsec([第8節　反射と透過])[
  確認問題7.2で、同じ張力でも、重い弦ほど、同じ振幅の波を送るのに大きな仕事率が要ることを見ました。

  $sqrt(rho S)$ という量は、弦の「動かしにくさ」を表しています。次の節では、2本の違う弦をつないだところで、波がどれだけ反射し、どれだけ通り抜けるかを、この量（波のインピーダンス）で求めます。
]
]
