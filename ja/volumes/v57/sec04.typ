#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：π中間子と陽子の全断面積（模式図）。Δ(1232)（Γ = 117~MeV）の共鳴だけを描く。山の高さの比は 3:1。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.022
  let sy = 0.0165
  let M = 1232.0
  let G = 117.0
  let bw(w) = 1 / (1 + 4 * (w - M) * (w - M) / (G * G))
  let X(w) = (w - 1080) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(1430), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 230 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(1430) + 0.05, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[全エネルギー（MeV）])
  content((0, 230 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[全断面積（mb）])
  for w in (1100, 1200, 1300, 1400) {
    line((X(w), -0.05), (X(w), 0.05), stroke: st)
    content((X(w), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#w])
  }
  for v in (50, 100, 150, 200) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  let p1 = range(0, 201).map(i => { let w = 1085 + 340 * i / 200; (X(w), 200 * bw(w) * sy) })
  let p2 = range(0, 201).map(i => { let w = 1085 + 340 * i / 200; (X(w), 200 / 3 * bw(w) * sy) })
  line(..p1, stroke: 1.0pt + c.blue)
  line(..p2, stroke: 1.0pt + c.orange)
  line((X(M), 0), (X(M), 200 / 3 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((X(M), 200 * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$pi^+ p$（$I = 3 slash 2$だけ）：約 200 mb])
  content((X(M), 200 / 3 * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[$pi^- p$：約 70 mb])
  content((X(M), -0.47), anchor: "north", lab(size: 8pt, fill: c.sub)[Δ(1232)])
})

// 図4.2：スピン 1/2 のバリオン8~重項の質量（MeV）。横はアイソスピンの第3~成分 I3。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 0.0105
  let Y(m) = (m - 900) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.25 * sx, 0), (1.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-1.25 * sx, 0), (-1.25 * sx, Y(1370)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.4 * sx, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$I_3$])
  content((-1.25 * sx, Y(1370) + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[質量（MeV）])
  for (v, s) in ((-1, [$-1$]), (-0.5, [$-1 slash 2$]), (0, [$0$]), (0.5, [$1 slash 2$]), (1, [$1$])) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  for m in (1000, 1100, 1200, 1300) {
    line((-1.25 * sx - 0.05, Y(m)), (-1.25 * sx + 0.05, Y(m)), stroke: st)
    content((-1.25 * sx - 0.1, Y(m)), anchor: "east", lab(size: 8pt, fill: c.sub)[#m])
  }
  let pts = (
    (0.5, 938.27, [$p$], c.blue), (-0.5, 939.57, [$n$], c.blue),
    (0, 1115.68, [$Lambda$], c.green),
    (1, 1189.37, [$Sigma^+$], c.orange), (0, 1192.64, [$Sigma^0$], c.orange), (-1, 1197.45, [$Sigma^-$], c.orange),
    (0.5, 1314.86, [$Xi^0$], c.purple), (-0.5, 1321.71, [$Xi^-$], c.purple),
  )
  for (x, m, l, col) in pts {
    circle((x * sx, Y(m)), radius: 0.07, fill: col, stroke: none)
    content((x * sx + 0.12, Y(m) + 0.02), anchor: "west", lab(size: 7pt, fill: col, l))
  }
  content((1.55 * sx, Y(939)), anchor: "west", lab(size: 8pt, fill: c.blue)[$I = 1 slash 2$、s なし])
  content((1.55 * sx, Y(1116)), anchor: "west", lab(size: 8pt, fill: c.green)[$I = 0$、s 1つ])
  content((1.55 * sx, Y(1193)), anchor: "west", lab(size: 8pt, fill: c.orange)[$I = 1$、s 1つ])
  content((1.55 * sx, Y(1318)), anchor: "west", lab(size: 8pt, fill: c.purple)[$I = 1 slash 2$、s 2つ])
})

#opener(no: 4, title: [アイソスピンとフレーバー], subtitle: [陽子と中性子を1~つの粒子の2~つの状態とみて、反応の比を対称性で決める])

#goals(time: [80〜100分],
  [陽子と中性子を#strong[アイソスピン] $1 slash 2$の2~重項、π中間子を3~重項とみなし、核子2~つの状態を$I = 1$と$I = 0$に分けて、重陽子が$I = 0$になる理由を説明できる],
  [角運動量の合成と同じ計算でπ中間子と核子の状態を分け、Δ 共鳴での断面積の比を導ける],
  [u・d・sの#strong[フレーバー対称性]と、その破れ方を、電荷の式$Q = I_3 + Y slash 2$と質量の並びで説明できる],
)

#prereq[#box[第46巻第5・8節]のSU（2）、SU（3）と多重項、#box[第42巻第5・6節]（角運動量の合成、3~重項と1~重項、クレブシュ-ゴルダン係数）、#box[第41巻第3節]（昇降演算子）、#box[第44巻第4節]（同種粒子）、#box[第56巻第3・4節]（核力、重陽子）、#box[第1・2節]（クォーク、共鳴）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

陽子（938.27~MeV）と中性子（939.57~MeV）の質量は、0.14%しかちがいません。

また、#box[第56巻第3節]で見たように、核力は陽子と中性子をほとんど区別しません。1932~年、ハイゼンベルクは、陽子と中性子を「核子」という1~つの粒子の2~つの状態と考えました。

電子のスピンの上向きと下向きのようなものです。そう考えると、強い力は、その2~つの状態を混ぜる回転で変わらないことになり、角運動量で学んだ計算がそのまま使えます。

この節では、この対称性（アイソスピン）から、ちがう反応の起こりやすさの比を導き、それをsクォークをふくむSU（3）の対称性に広げます。

#recall(src: [#box[第46巻第5・8節]、#box[第42巻第5・6節]、#box[第41巻第3節]、#box[第44巻第4節]、#box[第56巻第3・4節]])[
  - SU（2）（#box[第46巻第5節]）：行列式が1の$2 times 2$のユニタリ行列の群で、生成子は$sigma_a slash 2$です。リー代数は空間の回転と同じで、スピン$1 slash 2$の2~つの状態は、SU（2）の2~つの成分として変わります。
  - 昇降演算子（#box[第41巻第3節]）：$ℏ = 1$で$hat(J)_- |j, m chevron.r = sqrt((j + m)(j - m + 1)) |j, m - 1 chevron.r$です。
  - 角運動量の合成（#box[第42巻第5節]）：スピン$1 slash 2$の2~つを合わせると、入れかえで対称な3~重項$|1, 1 chevron.r = lr(|arrow.t arrow.t chevron.r)$、#h(1.2pt)$|1, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$、#h(1.2pt)$|1, -1 chevron.r = lr(|arrow.b arrow.b chevron.r)$と、反対称な1~重項$|0, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$になります。
  - クレブシュ-ゴルダン係数（#box[第42巻第6節]）：合成した状態$|J, M chevron.r$を、積の基底で展開した係数です。$l = 1$とスピン$1 slash 2$の合成では、いちばん上の状態に下降演算子をかけて$|3 slash 2, 1 slash 2 chevron.r = sqrt(2 slash 3) |0 chevron.r lr(|arrow.t chevron.r) + sqrt(1 slash 3) |1 chevron.r lr(|arrow.b chevron.r)$を求め、それに直交する$|1 slash 2, 1 slash 2 chevron.r$は、$m_l = 1$の項を正に選ぶ約束で決めました。
  - SU（3）と多重項（#box[第46巻第8節]）：3~つのクォークを、2~つの数の組$(I_3, Y)$で表すと、uが$(1 slash 2, 1 slash 3)$、dが$(-1 slash 2, 1 slash 3)$、sが$(0, -2 slash 3)$で、電荷は$Q = I_3 + Y slash 2$です。中間子は$bold(3) times.o overline(bold(3)) = bold(8) plus.o bold(1)$、バリオンは$bold(3) times.o bold(3) times.o bold(3) = bold(10) plus.o bold(8) plus.o bold(8) plus.o bold(1)$の多重項に並びます。
  - 同種粒子（#box[第44巻第4節]）：同じフェルミ粒子2~つの状態は、入れかえについて全体で反対称です。
  - 核力と重陽子（#box[第56巻第3・4節]）：核力は電荷にほとんどよらず、スピンによります。重陽子はスピン1（$l = 0$がほとんど）で、陽子どうし・中性子どうしの結合した状態はありません。
]

#part[アイソスピン]

#step(1, [陽子と中性子を1~つの粒子とみる])[
  陽子と中性子を、2~つの成分をもつ「核子」の状態
  $ p = mat(1; 0), quad n = mat(0; 1) $
  と書きます。強い力のハミルトニアンが、この2~つの成分を混ぜるSU（2）の変換$U$で変わらないとします。

  スピンと同じ数学なので、核子はアイソスピン$I = 1 slash 2$の2~重項で、第3~成分は陽子が$I_3 = +1 slash 2$、中性子が$I_3 = -1 slash 2$です。

  電荷は$Q = I_3 + 1 slash 2$と書けます。クォークでは、uとdが同じ2~重項（$I_3 = plus.minus 1 slash 2$）です。

  電磁気の力は電荷で区別するので、この対称性を破ります。また、dクォークはuクォークより数MeV重いことも、対称性を破ります。

  どちらも強い力にくらべて小さいので、アイソスピンは、1%ほどの精度で成り立つ近似の対称性です。
]

#definition(title: [定義　アイソスピン])[
  陽子と中性子（uとd）を2~つの成分とみて、それを混ぜるSU（2）の変換で強い相互作用が変わらないとき、その対称性の量子数を#strong[アイソスピン]（isospin）と呼びます。

  大きさ$I$と第3~成分$I_3$をもち、陽子とuは$I_3 = +1 slash 2$、中性子とdは$I_3 = -1 slash 2$です。
]

#step(2, [核子2~つの状態])[
  核子2~つのアイソスピンは、スピンの合成と同じく
  $ I = 1 : quad p p, quad (p n + n p) / sqrt(2), quad n n, quad quad I = 0 : quad (p n - n p) / sqrt(2) $
  に分かれます（$p n$は、1~つめが陽子、2~つめが中性子の意味です）。強い力がアイソスピンの回転で変わらないなら、その強さは$I$だけで決まり、$I_3$にはよりません。

  $p p$、$n n$、$p n$の$I = 1$の状態が同じ力を受けることが、核力が電荷によらないことの意味です。

  陽子と中性子をアイソスピンのちがう状態とみると、核子2~つは「同じフェルミ粒子」で、空間・スピン・アイソスピンの積が、入れかえについて反対称でなければなりません。

  重陽子は$l = 0$（空間は対称）、$S = 1$（スピンは対称）なので、アイソスピンは反対称の$I = 0$です。$I = 0$には$p p$や$n n$がないので、陽子どうし・中性子どうしの同じ状態はありません。
]

#part[π中間子と核子の散乱]

#step(3, [π中間子は3~重項])[
  π中間子$pi^+$、$pi^0$、$pi^-$の質量は139.57、134.98、139.57~MeVで、ほぼ等しく、$I = 1$の3~重項（$I_3 = +1, 0, -1$）です。

  π中間子と核子の状態は、$1$と$1 slash 2$の合成で$I = 3 slash 2$と$1 slash 2$に分かれます。#box[第42巻第6節]の$l = 1$とスピン$1 slash 2$の合成と同じ計算で、係数はクレブシュ-ゴルダン係数です。

  いちばん上は$|3 slash 2, 3 slash 2 chevron.r = |pi^+ p chevron.r$です。下降演算子$hat(I)_- = hat(I)_-^((pi)) + hat(I)_-^((N))$をかけると、昇降演算子の係数から
  $ sqrt(3) |3 slash 2, 1 slash 2 chevron.r = sqrt(2) |pi^0 p chevron.r + |pi^+ n chevron.r, quad |3 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) |pi^0 p chevron.r + sqrt(1 / 3) |pi^+ n chevron.r $
  です（$hat(I)_- |pi^+ chevron.r = sqrt(2) |pi^0 chevron.r$、$hat(I)_- |p chevron.r = |n chevron.r$）。もう1回かけると、左辺の係数は2、右辺は$hat(I)_- |pi^0 chevron.r = sqrt(2) |pi^- chevron.r$から
  $ 2 |3 slash 2, -1 slash 2 chevron.r = 2 / sqrt(3) |pi^- p chevron.r + 2 sqrt(2 / 3) |pi^0 n chevron.r, quad |3 slash 2, -1 slash 2 chevron.r = sqrt(1 / 3) |pi^- p chevron.r + sqrt(2 / 3) |pi^0 n chevron.r $
  です。#h(1.2pt)$|3 slash 2, 1 slash 2 chevron.r$に直交する$I = 1 slash 2$の状態$|1 slash 2, 1 slash 2 chevron.r$を、#box[第42巻]と同じ符号の約束（#h(1.2pt)$|pi^+ n chevron.r$の係数を正にする）で決め、下げると
  $ |1 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) |pi^+ n chevron.r - sqrt(1 / 3) |pi^0 p chevron.r, quad |1 slash 2, -1 slash 2 chevron.r = sqrt(1 / 3) |pi^0 n chevron.r - sqrt(2 / 3) |pi^- p chevron.r $
  です。2~つを組み合わせると
  $ |pi^- p chevron.r = sqrt(1 / 3) |3 slash 2, -1 slash 2 chevron.r - sqrt(2 / 3) |1 slash 2, -1 slash 2 chevron.r $
  です。
]

#step(4, [Δ 共鳴での断面積の比])[
  散乱を起こす演算子$hat(T)$が、アイソスピンの演算子と交換するとします。すると、$hat(T)$は$I$と$I_3$を変えず、#h(1.2pt)$|I, m chevron.r$にはたらいて定数倍$A_I$になり、その値は$m$によりません。

  実際、#h(1.2pt)$|I, m - 1 chevron.r = hat(I)_- |I, m chevron.r slash c$（$c^2 = chevron.l I, m|hat(I)_+ hat(I)_-|I, m chevron.r$）と書くと
  $ chevron.l I, m - 1|hat(T)|I, m - 1 chevron.r = (chevron.l I, m|hat(I)_+ hat(T) hat(I)_-|I, m chevron.r) / c^2 = (chevron.l I, m|hat(T) hat(I)_+ hat(I)_-|I, m chevron.r) / c^2 = chevron.l I, m|hat(T)|I, m chevron.r $
  です（$hat(I)_+ hat(I)_- |I, m chevron.r = c^2 |I, m chevron.r$）。ステップ3の分け方から、振幅は
  $ chevron.l pi^+ p|hat(T)|pi^+ p chevron.r &= A_(3 slash 2), quad chevron.l pi^- p|hat(T)|pi^- p chevron.r = 1 / 3 A_(3 slash 2) + 2 / 3 A_(1 slash 2) \
  chevron.l pi^0 n|hat(T)|pi^- p chevron.r &= sqrt(2) / 3 (A_(3 slash 2) - A_(1 slash 2)) $
  です。3~つめは、#h(1.2pt)$|pi^- p chevron.r$の分け方で$hat(T) |pi^- p chevron.r$を2~つの$I$の状態の和にし、左から$chevron.l pi^0 n|$をかけて、ステップ3の式の$|pi^0 n chevron.r$の係数$sqrt(2 slash 3)$、#h(1.2pt)$sqrt(1 slash 3)$を使いました。

  重心系の全エネルギーが1232~MeVの近くでは、$I = 3 slash 2$、スピン$3 slash 2$の共鳴#box[Δ（1232）]ができ、$A_(3 slash 2)$が$A_(1 slash 2)$よりずっと大きくなります。

  $A_(1 slash 2) = 0$とすると、断面積は振幅の2#sym.wj;乗に比例するので
  $ sigma(pi^+ p -> pi^+ p) : sigma(pi^- p -> pi^- p) : sigma(pi^- p -> pi^0 n) = 1 : 1 / 9 : 2 / 9 $
  で、$pi^- p$の全断面積は$pi^+ p$の$1 slash 9 + 2 slash 9 = 1 slash 3$です（図4.1）。実際の山の高さは約200~mbと約70~mb（1~mb = 0.1~fm²）で、比はほぼ3です。
]

#v(18pt)
#zu("4.1", fig41, [π中間子と陽子の全断面積の模式図。#box[Δ（1232）]の共鳴だけを幅117~MeVの山で描いた。$pi^- p$の山は、$pi^+ p$の$1 slash 3$の高さになる。])

#example("read-4",split:false,title: [重陽子とπ中間子ができる反応の比])[
  $p p -> d pi^+$と$p n -> d pi^0$の断面積をくらべます。重陽子は$I = 0$、π中間子は$I = 1$なので、あとの状態はどちらも$I = 1$で、振幅は$I = 1$の$A_1$だけで決まります。はじめの状態は、ステップ2から
  $ |p p chevron.r = |1, 1 chevron.r, quad |p n chevron.r = (|1, 0 chevron.r + |0, 0 chevron.r) / sqrt(2) $
  なので、振幅は$A_1$と$A_1 slash sqrt(2)$で、断面積の比は
  $ sigma(p p -> d pi^+) / sigma(p n -> d pi^0) = 1 / (1 slash 2) = 2 $
  です。実験でも、同じエネルギーで比は2になっています。
]

#part[フレーバー対称性]

#step(5, [ストレンジネスと電荷の式])[
  sクォークをふくむ粒子のうち、K中間子や Λ のように、sの数を変えずにはより軽い粒子へ崩れられないものは、強い力でたくさんつくられるのに、崩れるまでに$10^(-10)$秒ほどか、それ以上かかります。

  sクォークの数は、強い力と電磁気の力では変わらず、弱い力でしか変われないからです。sクォークに$-1$、$overline(s)$に$+1$をわりあてた数を#strong[ストレンジネス]（strangeness）$S$と呼びます（ステップ2のスピンの$S$とは別のものです）。

  強い力の反応では、$pi^- + p -> K^0 + Lambda$のように、$S = +1$と$S = -1$の粒子が組でつくられます。

  バリオン数$B$と合わせたハイパーチャージ$Y = B + S$を使うと、電荷は
  $ Q = I_3 + Y / 2 $
  です。たとえば、陽子（$I_3 = 1 slash 2$、$Y = 1$）は1、Λ（$I_3 = 0$、$Y = 0$）は0、$K^+ = u overline(s)$（$I_3 = 1 slash 2$、$Y = 1$）は1、$Omega^-$（$I_3 = 0$、$Y = 1 - 3 = -2$）は$-1$です。

  これは、#box[第46巻第8節]のクォークの$Y$（u・dが$1 slash 3$、sが$-2 slash 3$）を足し合わせたものです。
]

#step(6, [SU（3）と、その破れ方])[
  グルーオンは「色」とだけ結びつき、u・d・sを区別しません（#box[第9節]）。もし3~つのクォークの質量が等しければ、強い力はu・d・sを混ぜるSU（3）の変換で変わらず、#box[第46巻第8節]の多重項の粒子は、同じ質量になるはずです。

  実際には、sクォークはu・dより約90~MeV重く、多重項の中で、sの数ごとに質量がずれます。

  ずれはs 1~つあたり100〜250~MeVで（図4.2）、90~MeVより大きくなります。

  ハドロンの質量は、クォークの質量の和ではないからです（深追い注意）。それでも、ハドロンの質量（1~GeVほど）にくらべるとずれは小さく、多重項の並びはそのまま残ります。

  一方、uとdの質量の差は数MeVなので、同じアイソスピン多重項の中の質量の差は、sの数がちがう粒子の差よりずっと小さくなります。確認問題4.3の（3）でくらべます。

  c・b・tクォークは1~GeVより重いので、それらまで入れたフレーバーの対称性は、大きく破れています。
]

#definition(title: [定義　フレーバー対称性])[
  クォークの種類（フレーバー）を混ぜるユニタリな変換で、強い相互作用が変わらないことを、#strong[フレーバー対称性]（flavor symmetry）と呼びます。

  uとdのSU（2）（アイソスピン）はよい近似で成り立ち、u・d・sのSU（3）は、sクォークの質量のために少し破れています。
]

#zu("4.2", fig42, [スピン$1 slash 2$のバリオン8~重項の質量（横はアイソスピンの第3~成分$I_3$）。])

#readeq[
  - #strong[対称性で比を決める]：振幅$A_I$そのものは強い力の計算をしないとわかりませんが、ちがう反応の比は、合成の係数だけで決まります。
  - #strong[破れた対称性も役に立つ]：破れ方が小さく、決まった形（sの数に比例する質量の差など）なら、多重項の並びと比の関係は、近似としてそのまま使えます。
]

#stuck[
  #qa(
    [アイソスピンは角運動量ではないのに、なぜ合成の計算がそのまま使えるのですか。],
    [合成の計算で使ったのは、SU（2）のリー代数を表す生成子の交換関係と、そこから出る昇降演算子の性質だけだからです。アイソスピンの生成子も同じ交換関係を満たすので、同じ係数が出ます（#box[第46巻第5節]）。],
  )
]

#misread[
  「アイソスピンは、陽子と中性子の電荷のちがいを表す量」は誤りです。電荷とつながるのは第3~成分$I_3$だけで、大きさ$I$は、状態が多重項のどれに属するかを表します。

  $p p$と、$p n$の対称な組み合わせは、電荷がちがっても同じ$I = 1$で、同じ強さの力を受けます。
]

#summary[アイソスピンのSU（2）では、合成の係数が反応の比を決めます。\ u・d・sのSU（3）は、sの質量のために少し破れた対称性です。]

#exercise("E4-0", [2つの振幅が打ち消し合うとき],kind:[例題])[
π中間子と核子の散乱で、ある角度の振幅が$A_(3 slash 2)=-2 A_(1 slash 2)$を満たし、どちらも0でないとします。質量の差を無視し、$pi^- p$から$pi^- p$と$pi^0 n$に出る微分断面積を、それぞれ同じ角度の$pi^+ p$の弾性散乱の値で割ってください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  核子のアイソスピンを使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　核子2~つの$I = 1$、$I_3 = 0$の状態に、$hat(I)_+ = hat(I)_+^((1)) + hat(I)_+^((2))$をかけると$p p$に比例することを確かめなさい（$hat(I)_+ n = p$、$hat(I)_+ p = 0$）。],
    [(2)　$l = 0$、$S = 0$の陽子と中性子の状態のアイソスピン$I$を、重陽子が$I = 0$になるのと同じ考え方で求めなさい。#box[第56巻第4節]で、この状態が結合しないことから、陽子どうし・中性子どうしについて何がわかりますか。],
    [(3)　π中間子の電荷が$Q = I_3$、核子の電荷が$Q = I_3 + 1 slash 2$になることを、$Q = I_3 + Y slash 2$から確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  π中間子と核子の散乱を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$|1 slash 2, -1 slash 2 chevron.r = sqrt(1 slash 3) |pi^0 n chevron.r - sqrt(2 slash 3) |pi^- p chevron.r$が、#h(1.2pt)$|3 slash 2, -1 slash 2 chevron.r$に直交し、規格化されていることを確かめなさい。],
    [(2)　$|pi^0 n chevron.r$を、#h(1.2pt)$|3 slash 2, -1 slash 2 chevron.r$と$|1 slash 2, -1 slash 2 chevron.r$の和で表しなさい。],
    [(3)　$A_(3 slash 2) = 0$で$A_(1 slash 2)$だけがはたらくとき、$pi^- p -> pi^- p$と$pi^- p -> pi^0 n$の断面積の比を求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  ストレンジネスとフレーバー対称性を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　Ξ（$I = 1 slash 2$、$S = -2$）の2~つの状態の電荷を、$Q = I_3 + Y slash 2$から求めなさい。],
    [(2)　次の反応のうち、強い力で起こりうるものを、ストレンジネスで判定しなさい（$K^+ = u overline(s)$、$K^- = s overline(u)$、$Sigma^plus.minus$はsを1~つふくむ）。\ (a) $pi^- + p -> K^+ + Sigma^-$　(b) $pi^- + p -> K^- + Sigma^+$　(c) $p + p -> p + Lambda + K^+$],
    [(3)　図4.2の数値で、$Sigma^-$と$Sigma^+$の質量の差と、$Sigma^0$と陽子の質量の差を、それぞれ平均の質量に対する割合で求め、2~つの対称性の破れの大きさをくらべなさい。],
  )
]

#deepdive[
  陽子の質量938~MeVのうち、u・dクォークの質量の和は10~MeVほどにすぎず、残りのほとんどは、クォークとグルーオンの運動と、強い相互作用のエネルギーから来ています。

  ステップ4で使った「振幅は$I$だけで決まる」という性質は、ウィグナー-エッカルトの定理（#box[第46巻第7節]「対称性と選択則」）の一例です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([アイソスピンで核子2~つの状態を分け、重陽子が$I = 0$になる理由を説明できる], [ステップ1・2、定義（アイソスピン）、確認問題4.1]),
  ([合成の計算で、Δ 共鳴での断面積の比を導ける], [ステップ3・4、図4.1、#study-ref("read-4")[解説例「重陽子とπ中間子ができる反応の比」]、確認問題4.2]),
  ([フレーバー対称性とその破れ方を、電荷の式と質量の並びで説明できる], [ステップ5・6、定義（フレーバー対称性）、図4.2、確認問題4.3]),
)

#nextsec([第5節　ゲージ原理])[
  波動関数の位相を場所ごとに変えても法則が変わらないことを要求すると、電磁場が必要になり、その結合のしかたが決まることを学びます。
]
]
