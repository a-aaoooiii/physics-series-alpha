#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：一定の摂動を時刻0に入れたときの遷移確率 P を |V_fi|²/ℏ² で割ったもの sin²(Δt/2)/(Δ/2)²（Δ = ω_fi）。
// t = 2（橙）と t = 4（青）。山の高さは t²、幅（最初の0まで）は 2π/t。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 0.22
  let P(d, y) = (d * sx, y * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-10.5, 0), P(10.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(10.8, 0).at(0) + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta$])
  line(P(0, 0), P(0, 18.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(0, 18.7), anchor: "south", lab(size: 8pt, fill: c.sub)[$P slash (abs(V_(f i))^2 slash ℏ^2)$])
  let f(d, t) = if calc.abs(d) < 1e-6 { t * t } else { calc.pow(calc.sin(d * t / 2), 2) / calc.pow(d / 2, 2) }
  curve(d => P(d, f(d, 2)), -10, 10, n: 300, stroke: 1.1pt + c.orange)
  curve(d => P(d, f(d, 4)), -10, 10, n: 400, stroke: 1.2pt + c.blue)
  for y in (4, 16) {
    line((-0.06, P(0, y).at(1)), (0.06, P(0, y).at(1)), stroke: st)
  }
  for (d, t) in ((-6.283, [$-2 pi$]), (-3.1416, [$-pi$]), (3.1416, [$pi$]), (6.283, [$2 pi$])) {
    line((P(d, 0).at(0), -0.06), (P(d, 0).at(0), 0.06), stroke: st)
    content((P(d, 0).at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  content(P(1.2, 15.5), anchor: "west", lab(size: 8pt, fill: c.blue)[$t = 4$：高さ16、最初の0は$2 pi slash 4$])
  content(P(3.2, 4.6), anchor: "west", lab(size: 8pt, fill: c.orange)[$t = 2$：高さ4、最初の0は$2 pi slash 2$])
})

// 図1.2：ガウス型の電場のパルス（幅 τ）による調和振動子の 0 → 1 の遷移確率を、(πq²ℰ₀²/(2mℏω³)) で割ったもの u² e^{−u²/2}（u = ωτ）。
// u = √2 で最大 2/e。u が大きい（ゆっくり）と指数関数的に小さい。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 3.6
  let P(u, y) = (u * sx, y * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(0, 0), P(5.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(5.4, 0).at(0) + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega tau$])
  line(P(0, 0), P(0, 0.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (u, t) in ((1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5")) {
    line((P(u, 0).at(0), -0.06), (P(u, 0).at(0), 0.06), stroke: st)
    content((P(u, 0).at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
  }
  curve(u => P(u, u * u * calc.exp(-u * u / 2)), 0, 5.2, n: 200, stroke: 1.3pt + c.blue)
  let um = calc.sqrt(2)
  circle(P(um, 2 / calc.e), radius: 0.06, fill: c.orange, stroke: none)
  content((P(um, 2 / calc.e).at(0) + 0.1, P(um, 2 / calc.e).at(1) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[最大$2 slash ee$（$omega tau = sqrt(2)$）])
  line(P(um, 0), P(um, 2 / calc.e), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  content(P(4.0, 0.22), anchor: "south", lab(size: 8pt, fill: c.sub)[ゆっくり：ほとんど移らない])
})

#opener(no: 1, title: [時間に依存する摂動論], subtitle: [時間で変わる摂動による、状態の移り変わりの確率])

#goals(time: [70〜90分],
  [状態を無摂動の固有状態で展開し、係数の時間変化の式を導いて、摂動の1~次で解ける（#strong[時間に依存する摂動論]）],
  [はじめ$|i chevron.r$にあった系が、時刻$t$に$|f chevron.r$に見つかる確率（#strong[遷移確率]）を求められる],
  [一定の摂動と振動する摂動で、遷移確率の時間変化と共鳴の条件を説明できる],
)

#prereq[#box[第40巻]#box[第8節]（時間発展演算子）、#box[第43巻]#box[第1節]（1~次の摂動）、#box[第42巻]#box[第3節]（磁気共鳴）、#box[第10巻]#box[第7節]（ガウス関数のフーリエ変換）、#box[第40巻]#box[第9節]（生成消滅演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第43巻]の摂動論では、ハミルトニアンは時刻によらず、エネルギーの準位がどれだけずれるかを求めました。

けれども、原子に光を当てると、原子は光の振動する電場を受けて、下の準位から上の準位へ移ります。

このように、摂動が時刻とともに変わるときに大事なのは、準位のずれよりも、「状態がどの状態へ、どんな確率で移るか」です。

この節では、そのための近似（時間に依存する摂動論）を作ります。次の節で、移り変わりの速さを表す公式（フェルミの黄金律）を導き、#box[第3節]で光の吸収と放出に使います。

#recall(src: [#box[第40巻]#box[第8節]、#box[第43巻]#box[第1節]、#box[第42巻]#box[第3節]、#box[第10巻]#box[第7節]、#box[第40巻]#box[第9節]])[
  - 時間発展（#box[第40巻]#box[第8節]）：状態は$ii ℏ upright(d) |psi chevron.r slash upright(d) t = hat(H) |psi chevron.r$に従います。$hat(H)_0$の固有状態$|n chevron.r$（エネルギー$E_n$）は、$ee^(-ii E_n t slash ℏ)$の位相がつくだけです。
  - 1~次の摂動（#box[第43巻]#box[第1節]）：行列要素$chevron.l m|hat(H)'|n chevron.r$が状態のまざり方を決めます。
  - 磁気共鳴（#box[第42巻]#box[第3節]）：$hat(H)_0 = omega_0 hat(S)_z$（電子のように$omega_0 > 0$で、上向きが上の準位）のスピンに、角振動数$omega$で回る磁場（強さ$omega_1$）を加えると、上向きから下向きに移る確率は$P_arrow.b = (omega_1^2 slash Omega^2) sin^2 (Omega t slash 2)$（$Delta = omega_0 - omega$、$Omega = sqrt(Delta^2 + omega_1^2)$）です。
  - ガウス関数の変換（#box[第10巻]#box[第7節]）：$integral ee^(-a t^2) ee^(ii omega t) dif t = sqrt(pi slash a) ee^(-omega^2 slash (4 a))$です。
  - 生成消滅演算子（#box[第40巻]#box[第9節]）：調和振動子では$hat(x) = sqrt(ℏ slash (2 m omega)) (hat(a) + hat(a)^dagger)$で、$hat(a) |0 chevron.r = 0$、$hat(a)^dagger |0 chevron.r = |1 chevron.r$です。
]

#part[係数の式と、その1~次の近似]

#step(1, [無摂動の固有状態で展開する])[
  ハミルトニアン演算子を$hat(H) = hat(H)_0 + hat(V)(t)$とし、$hat(H)_0$の固有状態$|n chevron.r$は分かっているとします。状態を
  $ |psi(t) chevron.r = sum_n c_n (t) ee^(-ii E_n t slash ℏ) |n chevron.r $
  と展開します。$hat(V) = 0$なら$c_n$は一定なので、$c_n$の変化は、摂動による移り変わりだけを表します。

  シュレディンガー方程式に入れると、$ee^(-ii E_n t slash ℏ)$を微分した項は$hat(H)_0$の項と打ち消しあい
  $ sum_n ii ℏ dot(c)_n ee^(-ii E_n t slash ℏ) |n chevron.r = sum_n c_n ee^(-ii E_n t slash ℏ) hat(V) |n chevron.r $
  が残ります。
]

#step(2, [係数の式])[
  左から$chevron.l m|$をかけ、$ee^(ii E_m t slash ℏ)$をかけると
  $ ii ℏ dot(c)_m = sum_n V_(m n) (t) ee^(ii omega_(m n) t) c_n, quad V_(m n) (t) = chevron.l m|hat(V)(t)|n chevron.r, quad omega_(m n) = (E_m - E_n) / ℏ $
  です。ここまでは近似をしていません。
]

#definition(title: [定義　時間に依存する摂動論])[
  時刻によって変わる摂動$hat(V)(t)$があるとき、ステップ2の式の係数$c_n (t)$を、$hat(V)$の次数ごとに順に求める方法を、#strong[時間に依存する摂動論]（time-dependent perturbation theory）と呼びます。
]

#step(3, [1~次の近似])[
  時刻0に系は$|i chevron.r$にあり（$c_i (0) = 1$、ほかは0）、摂動が小さいとします。右辺の$c_n$に0~次の値を入れると、$f != i$では
  $ c_f (t) approx 1 / (ii ℏ) integral_0^t V_(f i) (t') ee^(ii omega_(f i) t') dif t' $
  です。$c_f$は、摂動の行列要素$V_(f i)$に、角振動数$omega_(f i)$の位相をかけて積分したものです。
]

#definition(title: [定義　遷移確率])[
  はじめ$|i chevron.r$にあった系が、時刻$t$に$|f chevron.r$に見つかる確率$P_(i -> f) (t) = abs(c_f (t))^2$を、#strong[遷移確率]（transition probability）と呼びます。状態が移ることを#emph[遷移]と呼びます。
]

#readeq[
  - #strong[行列要素]：$V_(f i) = 0$なら、1~次では遷移は起きません。どの状態のあいだを移れるかは、行列要素で決まります（#box[第3節]の選択則）。
  - #strong[使える範囲]：1~次の近似は、$c_i$がほとんど1のままのとき、つまり$P_(i -> f) << 1$のときに使えます。
]

#part[一定の摂動と、振動する摂動]

#step(4, [一定の摂動を入れる])[
  時刻0から一定の摂動$hat(V)$を入れると、積分ができて（$omega = omega_(f i)$）
  $ c_f = V_(f i) / (ii ℏ) (ee^(ii omega t) - 1) / (ii omega), quad P_(i -> f) = abs(V_(f i))^2 / ℏ^2 (sin^2 (omega t slash 2)) / (omega slash 2)^2 $
  です（#h(1.2pt)$abs(ee^(ii omega t) - 1)^2 = 4 sin^2 (omega t slash 2)$#h(1.2pt)）。$omega$の関数として見ると、$omega = 0$の高さ$t^2$の山で、最初に0になるのは$omega = plus.minus 2 pi slash t$です（図1.1。図では、ステップ5に合わせて横軸を$Delta$と書きます）。
]

#zu("1.1", fig11, [一定の摂動による遷移確率を$abs(V_(f i))^2 slash ℏ^2$で割ったものを、$Delta = omega_(f i)$の関数として描いたもの。時間が2~倍になると、山は4~倍高く、幅は半分になる。])

#step(5, [振動する摂動])[
  摂動が$hat(V)(t) = hat(W) ee^(-ii omega t) + hat(W)^dagger ee^(ii omega t)$（$omega > 0$）のように振動するとき、ステップ3の積分は
  $ c_f = W_(f i) / (ii ℏ) (ee^(ii (omega_(f i) - omega) t) - 1) / (ii (omega_(f i) - omega)) + W_(f i)^dagger / (ii ℏ) (ee^(ii (omega_(f i) + omega) t) - 1) / (ii (omega_(f i) + omega)) $
  です（$W_(f i)^dagger = chevron.l f|hat(W)^dagger|i chevron.r$）。$omega_(f i) > 0$で、$omega$がそれに近いと、第1項の分母が小さくなります。$Delta = omega_(f i) - omega$として、第1項だけを残すと
  $ P_(i -> f) approx abs(W_(f i))^2 / ℏ^2 (sin^2 (Delta t slash 2)) / (Delta slash 2)^2 $
  です。$omega$が$-omega_(f i)$に近い（$E_f < E_i$）ときは、第2項が同じ形の山になります。
]

#readeq[
  - #strong[共鳴]：振動の角振動数が準位の差$abs(E_f - E_i) slash ℏ$に合うと、遷移確率が時間の2~乗に比例して増えます。$E_f > E_i$は、エネルギー$ℏ omega$を受け取って上の準位へ移ること（吸収）、$E_f < E_i$は、摂動に$ℏ omega$を渡して下の準位へ移ること（誘導放出、#box[第3節]）に当たります。
  - #strong[磁気共鳴との比べ]：#box[第42巻]のスピンで、上の準位の上向きから下向きへ移るのは第2項の山（誘導放出）で、#h(1.2pt)$abs(W_(f i)^dagger) slash ℏ = omega_1 slash 2$です。共鳴での正確な式$sin^2 (omega_1 t slash 2)$を$t$が小さいところで展開すると、第2項の山の$(omega_1 t slash 2)^2$になります（確認問題1.2）。
]

#example("read-1",split:false,title: [電場のパルスを受けた調和振動子])[
  電荷$q$、質量$m$、角振動数$omega$の調和振動子の基底状態に、時刻$-infinity$から$infinity$まで、電場のパルス$cal(E)(t) = cal(E)_0 ee^(-t^2 slash tau^2)$を$x$の向きにかけます。

  摂動は$hat(V) = -q cal(E)(t) hat(x)$で、$hat(x) = sqrt(ℏ slash (2 m omega)) (hat(a) + hat(a)^dagger)$は$|0 chevron.r$を$|1 chevron.r$にだけつなぐので、1~次で移れるのは$|1 chevron.r$だけです。$V_(1 0) = -q cal(E)(t) sqrt(ℏ slash (2 m omega))$を入れ、ステップ3の積分の範囲を$-infinity$から$infinity$にして、ガウス関数のフーリエ変換を使うと
  $ c_1 = -q / (ii ℏ) sqrt(ℏ / (2 m omega)) cal(E)_0 integral_(-infinity)^infinity ee^(-t^2 slash tau^2) ee^(ii omega t) dif t = -q / (ii ℏ) sqrt(ℏ / (2 m omega)) cal(E)_0 sqrt(pi) tau ee^(-omega^2 tau^2 slash 4) $
  なので
  $ P_(0 -> 1) = (pi q^2 cal(E)_0^2 tau^2) / (2 m ℏ omega) ee^(-omega^2 tau^2 slash 2) $
  です。パルスが振動の周期に比べてずっと長い（$omega tau >> 1$）と、遷移確率は指数関数的に小さくなります（図1.2）。

  ゆっくりした変化では状態が移らないという、断熱定理（#box[第43巻]#box[第11節]）と同じことです。
]

#zu("1.2", fig12, [ガウス型の電場のパルスによる、調和振動子の$0 -> 1$の遷移確率（電場の強さを決めたとき）を、パルスの長さ$omega tau$の関数として描いたもの（縦軸は$P_(0 -> 1)$を$pi q^2 cal(E)_0^2 slash (2 m ℏ omega^3)$で割ったもの）。$omega tau = sqrt(2)$で最大で、長いパルスでは指数関数的に小さい。])

#stuck[
  #qa(
    [ステップ4の遷移確率は、時間$t$を長くすると$t^2$で増えて、1をこえてしまいませんか。],
    [$t^2$で増え続けるのは$omega = 0$の真上だけで、そこでは1~次の近似は短い時間でしか使えません。$P_(i -> f)$が1に近づくと$c_i$も減るので、ステップ2の式をそのまま解く必要があります（磁気共鳴の正確な式のように、0と1の間を行き来します）。$omega != 0$では、$P_(i -> f)$は$4 abs(V_(f i))^2 slash (ℏ omega)^2$をこえません。],
  )
]

#misread[
  「遷移は、エネルギーがちょうど保存される状態にしか起きない」は誤りです。有限の時間$t$では、図1.1の山の幅$2 pi slash t$ほどの$omega$のずれ、つまりエネルギーで$2 pi ℏ slash t$ほどのずれを許して遷移が起きます。

  エネルギーがきびしく保存されるのは、$t$が十分長いときの極限です（#box[第2節]）。
]

#summary[係数は$ii ℏ dot(c)_m = sum_n V_(m n) ee^(ii omega_(m n) t) c_n$に従い、1~次では$V_(f i)$の時間の積分で決まります。\ 振動する摂動では、準位の差に合う角振動数で遷移確率が高まります（共鳴）。]

#exercise("E1-0", [時間をずらした2つのパルス],kind:[例題])[
2準位の間隔を$ℏ omega>0$とします。下の準位から出発して弱いパルスを1つ加えると、上の準位への1~次の遷移振幅は$c$です。

同じパルスを時間$T$だけ遅らせてもう1つ加えます。2つのパルスは重ならず、途中で測定はしません。

$omega T=pi$と$2pi$で、1~次の振幅から求めた遷移確率を比べてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  無摂動の固有状態$|n chevron.r$と固有値$E_n$を使います。$hat(H)=hat(H)_0+hat(V)(t)$とし、$omega_(m n)=(E_m-E_n) slash ℏ$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　展開$|psi(t) chevron.r=sum_n c_n (t) ee^(-ii E_n t slash ℏ)|n chevron.r$をシュレディンガー方程式に入れて、$dot(c)_m$を行列要素$V_(m n)$と$c_n$で表しなさい。],
    [(2)　$abs(ee^(ii omega t) - 1)^2 = 4 sin^2 (omega t slash 2)$を示し、時刻0から一定の摂動を加えたときの$P_(i -> f)$を1~次の振幅から導きなさい。$i != f$で$omega=omega_(f i)$とします。],
    [(3)　$t$が$1 slash abs(omega)$よりずっと小さいとき、$P_(i -> f) approx abs(V_(f i))^2 t^2 slash ℏ^2$になることを示しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  振動する摂動を、2~準位のスピンと比べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻0から$hat(V)(t)=hat(W) ee^(-ii omega t)+hat(W)^dagger ee^(ii omega t)$を加えます。#h(1.2pt)$|i chevron.r$から別の状態$|f chevron.r$への1~次の遷移振幅$c_f$を積分し、2つの振動数の項に分けなさい。],
    [(2)　#box[第42巻]の回る磁場では、上の準位の$lr(|arrow.t chevron.r)$から$lr(|arrow.b chevron.r)$へは第2項の山で、行列要素は$abs(W_(f i)^dagger) = ℏ omega_1 slash 2$です。共鳴（$omega = omega_0$）で、1~次の近似の$P$と正確な式$sin^2 (omega_1 t slash 2)$を比べ、1~次の近似が使える時間の範囲を答えなさい。],
    [(3)　共鳴から$Delta = omega_0 - omega$だけずれると、1~次の近似の$P$のいちばん大きな値はいくらですか。正確な式のいちばん大きな値$omega_1^2 slash (Delta^2 + omega_1^2)$と、$Delta >> omega_1$で比べなさい。],
  )
]

#exercise("s1.3", [1.3])[
  質量$m$、電荷$q$、角振動数$omega$の調和振動子が基底状態にあります。弱い電場$cal(E)(t)=cal(E)_0 ee^(-t^2 slash tau^2)$を加えます。摂動は$-q x cal(E)(t)$です。1~次の遷移振幅を使って、パルスが過ぎたあとの確率を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-infinity)^infinity ee^(-t^2 slash tau^2) ee^(ii omega t) dif t = sqrt(pi) tau ee^(-omega^2 tau^2 slash 4)$を、ガウス関数のフーリエ変換の式から導きなさい。],
    [(2)　$cal(E)_0$と$omega$を決めたとき、$P_(0 -> 1)$を最大にする$tau$を求めなさい。],
    [(3)　(2)と同じく$cal(E)_0$と$omega$を決めたとき、$omega tau = 10$のときの$P_(0 -> 1)$は、$omega tau = 1$のときの何倍ですか。],
    [(4)　1~次の近似で、#h(1.2pt)$|0 chevron.r$から$|2 chevron.r$へ移る確率はいくらですか。理由も答えなさい。],
  )
]

#deepdive[
  ステップ2の式を2~次まで解くと、#h(1.2pt)$|i chevron.r$からいったん別の状態$|n chevron.r$を通って$|f chevron.r$へ移る道すじの和が出てきます。

  高い次数まで足し合わせたものは、時間発展演算子を摂動の積分の級数で表す形（ダイソン級数）にまとめられ、場の量子論で粒子が生まれたり消えたりする確率を計算する出発点になります（#box[第57巻]#box[第8節]「ファインマン図」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([無摂動の固有状態で展開し、係数の式を導いて、1~次の近似で解ける], [ステップ1〜3、定義（時間に依存する摂動論）、確認問題1.1]),
  ([遷移確率を求め、行列要素と使える範囲を説明できる], [定義（遷移確率）、式を読む（最初）、手が止まりやすいところ、#study-ref("read-1")[解説例「電場のパルスを受けた調和振動子」]、図1.2、確認問題1.2(2)・1.3]),
  ([一定の摂動と振動する摂動で、遷移確率の時間変化と共鳴の条件を説明できる], [ステップ4・5、図1.1、式を読む（2~つめ）、よくある誤解、確認問題1.2]),
)

#nextsec([第2節　フェルミの黄金律])[
  連続的に並んだたくさんの状態へ移るとき、図1.1の山は時間とともにデルタ関数に近づき、遷移確率は時間に比例して増えます。

  その比例の係数（単位時間あたりの遷移の確率）を表すフェルミの黄金律を導き、状態の寿命を求めます。
]
]
