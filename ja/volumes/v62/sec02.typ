#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"
#import "qcirc.typ": *

// ── 図 ──────────────────────────────────────────────
// 図2.1：(a) H・Z・H を続けた回路と、途中の状態（|0⟩ → |+⟩ → |−⟩ → |1⟩）。全体は X と同じ。
// (b) x の向きで測ること（|+⟩ か |−⟩ か）は、H をかけてから 0・1 を測ることと同じ。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  let y = 0
  qwire(0, 4.6, y)
  inlabel(0, y, [$ket(0)$])
  gate(0.8, y, [$H$])
  gate(2.3, y, [$Z$])
  gate(3.8, y, [$H$])
  outlabel(4.6, y, [$ket(1)$])
  for (x, t) in ((1.55, [$ket(+)$]), (3.05, [$ket(-)$])) {
    content((x, y + 0.2), anchor: "south", text(size: 7.5pt, fill: c.blue, t))
  }
  content((5.4, y), text(size: 9pt)[$=$])
  qwire(6.4, 8.0, y)
  inlabel(6.4, y, [$ket(0)$])
  gate(7.2, y, [$X$])
  outlabel(8.0, y, [$ket(1)$])
  content((3.85, -0.75), lab(size: 8.5pt)[(a)])
  // (b)
  let y2 = -1.75
  qwire(0, 1.8, y2)
  inlabel(0, y2, [$ket(psi)$])
  gate(0.8, y2, [$H$])
  meter(1.8, y2)
  content((2.45, y2), anchor: "west", text(size: 8pt)[0 が出る確率$= |mel(0, H, psi)|^2 = |braket(+, psi)|^2$])
  content((3.85, y2 - 0.75), lab(size: 8.5pt)[(b)])
})

// 図2.2：ブロッホ球の上のゲート。(a) H は軸 (x+z)/√2（緑の破線）のまわりの π の回転で、|0⟩ を |+⟩ へ運ぶ。
// (b) R_x (α) は x 軸のまわりの回転。|0⟩ は y z 面の中を −y の向きへ倒れ、α = π/2 で |−i⟩、α = π で |1⟩。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  group({
    bsphere(R: R)
    let a = 1 / calc.sqrt(2)
    line(bP((-0.95 * a, 0, -0.95 * a), R: R), bP((1.2 * a, 0, 1.2 * a), R: R), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
    content(bP((1.28 * a, 0, 1.28 * a), R: R), anchor: "south-east", lab(size: 7.5pt, fill: c.green)[軸])
    let path = range(0, 41).map(i => {
      let t = calc.pi * i / 40
      bP((0.5 - calc.cos(t) / 2, -calc.sin(t) * a, 0.5 + calc.cos(t) / 2), R: R)
    })
    line(..path, stroke: 1.1pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.45))
    bdot((0, 0, 1), R: R)
    bdot((1, 0, 0), R: R)
    content((-0.1, R + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$ket(0)$])
    content(bP((1, 0, 0), R: R), anchor: "north-west", padding: 0.12, lab(size: 8pt, fill: c.blue)[$ket(+)$])
    content((0, -R - 0.6), lab(size: 8.5pt)[(a) $H$])
  })
  group({
    translate((4.4, 0))
    bsphere(R: R, axis-labels: false)
    for (v, t, a) in (((1.0, 0, 0), [$x$], "north"), ((0, 1.469, 0), [$y$], "center"), ((0, 0, 1.469), [$z$], "center")) {
      content(bP(v, R: R), anchor: a, padding: if a == "north" { 0.14 } else { 0 }, text(size: 8pt, fill: c.sub, t))
    }
    let path1 = range(0, 31).map(i => bP((0, -calc.sin(calc.pi / 2 * i / 30), calc.cos(calc.pi / 2 * i / 30)), R: R))
    line(..path1, stroke: 1.1pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.45))
    let path2 = range(0, 31).map(i => bP((0, -calc.sin(calc.pi / 2 + calc.pi / 2 * i / 30), calc.cos(calc.pi / 2 + calc.pi / 2 * i / 30)), R: R))
    line(..path2, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"), mark: (end: ">", fill: c.orange, scale: 0.4))
    bdot((0, 0, 1), R: R)
    bdot((0, -1, 0), R: R)
    bdot((0, 0, -1), R: R)
    content((0.1, R + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$ket(0)$])
    content((-R - 0.1, bP((0, -1, 0), R: R).at(1)), anchor: "east", lab(size: 8pt, fill: c.blue)[$ket(-ii)$])
    content((0.1, -R - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$ket(1)$])
    content(bP((0, -0.78, 0.78), R: R), anchor: "south-east", padding: 0.05, lab(size: 7.5pt, fill: c.orange)[$alpha = pi slash 2$])
    content((0, -R - 0.6), lab(size: 8.5pt)[(b) $R_x (alpha)$])
  })
})

#opener(no: 2, title: [量子ゲート], subtitle: [量子ビットの状態を、ブロッホ球の回転として動かす])

#goals(time: [70〜90分],
  [量子ビットにはたらかせる操作がユニタリ行列で表されることを説明し、$X$・$Z$・アダマールなどの#strong[量子ゲート]の行列と、$ket(0)$・$ket(1)$への作用を書ける],
  [1~量子ビットのゲートがブロッホ球の回転に対応することを、回転のゲート$R_(bold(n)) (alpha)$の式から説明できる],
  [ゲートを並べた回路を行列の積として計算でき、磁気共鳴のパルスでゲートをつくるしくみを説明できる],
)

#prereq[#box[第8巻第9節]（ユニタリ行列）、#box[第40巻第8節]（時間発展演算子）、#box[第42巻第2節]・#box[第3節]（パウリ行列、スピンの歳差、磁気共鳴）、#box[第62巻第1節]（量子ビット、ブロッホ球）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ふつうのコンピュータは、NOTやANDなどの論理ゲートを組み合わせて計算します。量子ビットで計算するにも、状態を思いどおりに動かす部品が必要です。

この節では、操作がユニタリ行列で表されることから出発し、計算の部品になる量子ゲートを、ブロッホ球の回転として組み立てます。

#recall(src: [#box[第8巻第9節]、#box[第40巻第8節]、#box[第42巻第2節]・#box[第3節]、#box[第62巻第1節]])[
  - ユニタリ行列（#box[第8巻第9節]）：$U^dagger U = I$（$U^dagger$は、転置して成分の共役をとった行列）を満たす行列で、内積とベクトルの大きさを変えず、列は正規直交です。
  - 時間発展演算子（#box[第40巻第8節]）：$ket(psi(t)) = hat(U)(t) ket(psi(0))$の$hat(U)$はユニタリで、$hat(H)$が時刻によらなければ$ee^(-ii hat(H) t slash ℏ)$です。
  - パウリ行列（#box[第42巻第2節]）：$sigma_x^2 = sigma_y^2 = sigma_z^2 = I$、$sigma_x sigma_y = ii sigma_z = -sigma_y sigma_x$で、添字を$x -> y -> z -> x$とずらした式も成り立ちます。
  - スピンの歳差と磁気共鳴（#box[第42巻第3節]）：$z$の向きの磁場の中では、向き$(theta, phi)$の$phi$が角振動数$omega_0$で増えます。強さの角振動数$omega_1$の回る磁場で共鳴させると、はじめ上向きのスピンが下向きに見つかる確率は$sin^2 (omega_1 t slash 2)$でした。
  - ブロッホ球（#box[第1節]）：$cos (theta slash 2) ket(0) + ee^(ii phi) sin (theta slash 2) ket(1)$を、向き$(theta, phi)$の点で表します。$ket(plus.minus) = (ket(0) plus.minus ket(1)) slash sqrt(2)$が$plus.minus x$の向き、$ket(plus.minus ii) = (ket(0) plus.minus ii ket(1)) slash sqrt(2)$が$plus.minus y$の向きです。
]

#part[操作は、ユニタリ行列]

#step(1, [測らない操作は、ユニタリ])[
  量子ビットに磁場やレーザーの光を当てて、状態を$ket(psi)$から$ket(psi')$に変えるとします。そのあいだ量子ビットを測らず、ほかのものとのやりとりもなければ、変化は時間発展演算子で$ket(psi') = hat(U) ket(psi)$と表され、$hat(U)$はユニタリです（磁場や光が時刻で変わるときも、短い時間ごとのユニタリの積なので同じです）。

  $ket(0)$、$ket(1)$を基底にとると、$hat(U)$は2#sym.wj;行2#sym.wj;列のユニタリ行列$U$で、1#sym.wj;列目が$U ket(0)$の成分、2#sym.wj;列目が$U ket(1)$の成分です。

  列が正規直交なので、$U ket(0)$と$U ket(1)$はまた正規直交な組で、どんな状態も、確率の和が1のまま移ります。
]

#definition(title: [定義　量子ゲート])[
  量子ビットにはたらかせる、決まったユニタリ行列の操作を、#strong[量子ゲート]（quantum gate）と呼びます。

  1~つの量子ビットのゲートは、2#sym.wj;行2#sym.wj;列のユニタリ行列です。ゲートを並べたものを量子回路（quantum circuit）と呼び、量子ビットを横の線、ゲートを線の上の四角で描きます（図2.1）。時間は左から右へ進みます。
]

#readeq[
  - #strong[もとに戻せる]：ユニタリ行列には逆行列$U^(-1) = U^dagger$があるので、量子ゲートの操作は、必ずもとに戻せます。2~つのビットから1~つの値をつくるANDのように、入力の情報が失われるゲートとはちがいます。
  - #strong[順番]：ゲート$A$のあとにゲート$B$をはたらかせると、状態は$B (A ket(psi)) = (B A) ket(psi)$です。回路の図では左から$A$、$B$の順に並びますが、行列では、あとのゲートを左に書きます。
]

#zu("2.1", fig21, [(a) $H$、$Z$、$H$を続けた回路と、途中の状態（青）。全体は$X$と同じはたらきをする。(b) $H$をかけてから$0$・$1$を測ると、0が出る確率は$|braket(+, psi)|^2$で、$ket(+)$と$ket(-)$のどちらにあるかを測ることと同じになる。])

#part[よく使うゲート]

#step(2, [パウリのゲート])[
  パウリ行列そのものも、ユニタリ行列です（$sigma_x^dagger = sigma_x$で、$sigma_x^2 = I$）。量子情報では、これらを
  $ X = mat(0, 1; 1, 0), quad Y = mat(0, -ii; ii, 0), quad Z = mat(1, 0; 0, -1) $
  と書きます。$X ket(0) = ket(1)$、$X ket(1) = ket(0)$なので、$X$は0と1を入れかえるNOTのゲートです。$Z ket(0) = ket(0)$、$Z ket(1) = -ket(1)$なので、$Z$は$ket(1)$の成分の符号だけを変えます。

  これは相対的な位相を$pi$だけ変えることで、$Z ket(+) = ket(-)$、$Z ket(-) = ket(+)$です。$Y$は、行列の積から$Y = ii X Z$で（確認問題2.1）、$Y ket(0) = ii ket(1)$、$Y ket(1) = -ii ket(0)$です。
]

#step(3, [アダマールゲート])[
  次の行列を、アダマールゲート（Hadamard gate）と呼びます（ハミルトニアン$hat(H)$とは、ハットの有無で区別します）。
  $ H = 1 / sqrt(2) mat(1, 1; 1, -1) = 1 / sqrt(2) (X + Z) $
  列を読むと、$H ket(0) = ket(+)$、$H ket(1) = ket(-)$です。$X Z = -Z X$なので
  $ H^2 = 1 / 2 (X^2 + X Z + Z X + Z^2) = 1 / 2 (I + I) = I $
  で、2~回かけるともとに戻ります。したがって$H ket(+) = ket(0)$、$H ket(-) = ket(1)$です。$H$は、計算基底$ket(0)$、$ket(1)$と、$x$の向きの基底$ket(plus.minus)$を入れかえます。行列の積を計算すると（確認問題2.1）
  $ H X H = Z, quad H Z H = X $
  です。
]

#step(4, [位相のゲート])[
  対角に$1$と$ee^(ii delta)$（$delta$は実数）が並ぶゲートを、状態$cos (theta slash 2) ket(0) + ee^(ii phi) sin (theta slash 2) ket(1)$にかけると、$ket(1)$の成分だけに$ee^(ii delta)$がかかり、$phi$が$phi + delta$になります。

  $theta$は変わらないので、ブロッホ球の$z$#sym.wj;軸のまわりに角$delta$だけ回す操作です。よく使うのは
  $ S = mat(1, 0; 0, ii), quad T = mat(1, 0; 0, ee^(ii pi slash 4)) $
  で、$S$は$90 degree$、$T$は$45 degree$の回転です。$Z$は$delta = pi$の場合で、$T^2 = S$、$S^2 = Z$です。たとえば$S ket(+) = (ket(0) + ii ket(1)) slash sqrt(2) = ket(+ii)$で、$x$の向きが$y$の向きに回ります。
]

#part[ブロッホ球の回転]

#step(5, [回転のゲート])[
  単位ベクトル$bold(n)$と角$alpha$について、指数関数の級数
  $ ee^(-ii (alpha slash 2) bold(n) dot bold(sigma)) = sum_k (-ii alpha slash 2)^k (bold(n) dot bold(sigma))^k slash k! $
  を考えます。$(bold(n) dot bold(sigma))^2$を展開すると、$sigma_i^2 = I$の項から$|bold(n)|^2 I = I$が残り、ちがう成分の積は$sigma_x sigma_y + sigma_y sigma_x = 0$のように打ち消し合うので、$(bold(n) dot bold(sigma))^2 = I$です。

  したがって、偶数の$k$の項は$I$に、奇数の項は$bold(n) dot bold(sigma)$に比例し、それぞれcosとsinの級数になって
  $ R_(bold(n)) (alpha) = ee^(-ii (alpha slash 2) bold(n) dot bold(sigma)) = cos alpha / 2 I - ii sin alpha / 2 bold(n) dot bold(sigma) $
  です。$bold(n) = (0, 0, 1)$なら、対角の成分$ee^(minus.plus ii alpha slash 2)$の行列
  $ R_z (alpha) = mat(ee^(-ii alpha slash 2), 0; 0, ee^(ii alpha slash 2)) = ee^(-ii alpha slash 2) mat(1, 0; 0, ee^(ii alpha)) $
  で、全体の位相$ee^(-ii alpha slash 2)$を除けば、ステップ4の位相のゲートと同じです。$z$#sym.wj;軸のまわりの角$alpha$の回転で、#h(1.2pt)$+z$の側から見て反時計回りです。

  $z$の向きの磁場の中で、時間$t$のあいだに$phi$が$omega_0 t$だけ増えるスピンの歳差は、$R_z (omega_0 t)$です。
]

#theorem(title: [定理　回転のゲート])[
  $R_(bold(n)) (alpha) = ee^(-ii (alpha slash 2) bold(n) dot bold(sigma))$は、ブロッホ球の上の状態の向きを、軸$bold(n)$のまわりに角$alpha$だけ回します（右ねじの向き）。

  また、1~量子ビットのどんなゲートも、全体の位相を除けば、ある軸のまわりの回転$R_(bold(n)) (alpha)$です。
]

#readeq[
  - #strong[なぜ回転か]：状態を、軸の向き$bold(n)$の状態$ket(psi_(bold(n)))$と、反対の向きの状態$ket(psi_(-bold(n)))$に分けます。2~つは$bold(n) dot bold(sigma)$の固有値$plus.minus 1$の状態なので、$R_(bold(n)) (alpha)$はそれぞれに$ee^(minus.plus ii alpha slash 2)$をかけるだけです。成分の大きさ、つまり軸$bold(n)$からの傾きは変わらず、2~つの成分の相対的な位相が$alpha$だけ変わります。これは、$z$#sym.wj;軸を$bold(n)$に取りかえたステップ5の回転と同じです。
  - #strong[パウリのゲート]：$R_x (pi) = -ii X$、$R_z (pi) = -ii Z$なので、$X$と$Z$は、全体の位相を除いて、$x$#sym.wj;軸と$z$#sym.wj;軸のまわりの$180 degree$の回転です。$H$は、$bold(n) = (1, 0, 1) slash sqrt(2)$のまわりの$180 degree$の回転で（図2.2 (a)、確認問題2.2）、$x$#sym.wj;軸と$z$#sym.wj;軸を入れかえます。
]

#zu("2.2", fig22, [ブロッホ球の上のゲート。(a) $H$は、$x$#sym.wj;軸と$z$#sym.wj;軸の真ん中の軸（緑の破線）のまわりの$180 degree$の回転で、$ket(0)$を$ket(+)$へ運ぶ（橙は、回転の途中の向きがえがく道）。(b) $R_x (alpha)$は$x$#sym.wj;軸のまわりの回転で、$ket(0)$は$y z$#sym.wj;面の中を倒れていき、$alpha = pi slash 2$で$ket(-ii)$、$alpha = pi$で$ket(1)$に着く。])

#example("read-2",split:false,title: [3~つのゲートを続ける])[
  $ket(0)$に$H$、$Z$、$H$の順にゲートをかけます（図2.1 (a)）。状態は$ket(0) -> ket(+) -> ket(-) -> ket(1)$と変わります。ブロッホ球では、北極から$+x$へ、$z$#sym.wj;軸のまわりの半回転で$-x$へ、$H$で南極へ移ります。行列では、あとのゲートを左に書いて、ステップ3から
  $ H Z H = X $
  です。どんな状態に対しても、3~つのゲートを続けることは、$X$を1~つかけることと同じです。
]

#step(6, [測る向きを、ゲートで変える])[
  多くの量子ビットでは、$ket(0)$と$ket(1)$のどちらにあるかしか、じかに測れません。$x$の向きで測りたいときは、測る直前に$H$をかけます（図2.1 (b)）。

  $H$はエルミートなので$H^dagger = H$で、$bra(0) H = (H ket(0))^dagger = bra(+)$だから
  $ |mel(0, H, psi)|^2 = |braket(+, psi)|^2 $
  です。$H$をかけてから0が出る確率は、もとの状態で$ket(+)$が出る確率と同じです。同じように、測る前に回転のゲートをかければ、ブロッホ球のどの向きでも測れます。
]

#part[ゲートを実際につくる]

#step(7, [磁気共鳴のパルス])[
  強い磁場$B_0$の中の電子のスピンを、$ket(0) = lr(|arrow.t chevron.r)$、$ket(1) = lr(|arrow.b chevron.r)$の量子ビットとして使います。スピンは$z$#sym.wj;軸のまわりに歳差運動を続けるので、歳差といっしょに回る座標系で状態を見ます。

  共鳴する回る磁場を時間$tau$だけ加えると、回る座標系では$x$#sym.wj;軸のまわりの回転$R_x (omega_1 tau)$がはたらきます（#box[第42巻第3節]で、はじめ上向きのスピンが下向きに見つかる確率が$sin^2 (omega_1 t slash 2)$だったのは、$R_x (omega_1 t) ket(0)$の$ket(1)$の成分の大きさの2#sym.wj;乗です）。

  $omega_1 tau = pi$のパルスを$pi$パルス（$pi$ pulse）と呼び、$R_x (pi) = -ii X$なので、NOTのゲートになります。

  $omega_1 tau = pi slash 2$の$pi slash 2$パルスは、$ket(0)$を赤道の上の$ket(-ii)$に倒し、0と1が半分ずつ出る重ね合わせをつくります。

  回る磁場の向きをずらせば、$x y$#sym.wj;面の中のほかの軸のまわりの回転もつくれます。
]

#stuck[
  #qa(
    [回路の図では左から$H$、$Z$の順に並んでいるのに、行列では$Z H$と逆に書くのはなぜですか。],
    [行列は、右にある状態のベクトルにかかるからです。$H ket(psi)$に$Z$をかけると$Z (H ket(psi))$で、状態のすぐ左に、いちばんはじめのゲートがきます。],
  )
]

#misread[
  「$Z$は$ket(0)$を変えず、$ket(1)$に$-1$をかけるだけなので、何もしないのと同じだ」は誤りです。

  $-1$がかかるのは$ket(1)$の成分だけなので、全体の位相ではなく相対的な位相です。$ket(+)$は$ket(-)$に変わり、$x$の向きで測れば、結果がまったくちがいます。
]

#summary[量子ビットの操作はユニタリ行列で、量子ゲートがその部品です。\ 1~量子ビットのゲートはブロッホ球の回転で、回路は行列の積で計算します。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  パウリのゲートとアダマールゲートの関係を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　行列の積を計算して、$H X H = Z$と$H Z H = X$を確かめ、$H Y H$を求めなさい。],
    [(2)　$X Z = -Z X$と$Y = ii X Z$を確かめなさい。],
    [(3)　$S ket(+)$と$S ket(+ii)$を求め、$z$#sym.wj;軸のまわりに$90 degree$ずつ回ることを確かめなさい。],
    [(4)　$ket(0)$と$ket(1)$をどちらも$ket(0)$に移す操作が、ゲートでない理由を答えなさい。],
  )
]

#exercise("s2.2", [2.2])[
  回転のゲートを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$R_x (pi slash 2) ket(0)$を計算し、そのブロッホ球の上の向きを求めなさい。$z$の向きが、$x$#sym.wj;軸のまわりに右ねじの向きに$90 degree$~回った向きと一致することを確かめなさい。],
    [(2)　$R_y (pi)$を計算し、全体の位相を除いて$Y$と一致することを示しなさい。],
    [(3)　$bold(n) = (1, 0, 1) slash sqrt(2)$のとき、$H = ii R_(bold(n)) (pi)$を示しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  回路と、ゲートのつくり方を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$ket(0)$に$H$、$T$、$H$の順にゲートをかけてから$0$・$1$を測ります。0が出る確率を、状態の計算とブロッホ球の両方から求めなさい（$H$は、ブロッホ球の上の点$(x, y, z)$を$(z, -y, x)$に移します）。],
    [(2)　電子のスピンの量子ビットで、共鳴する回る磁場の$omega_1$が$2 pi times 5.0$~MHzです。$pi$パルスと$pi slash 2$パルスの長さを求めなさい。],
    [(3)　$pi slash 2$パルスを2~回続けると、どんなゲートになりますか。$ket(0)$に$pi slash 2$パルスを1~回かけたあとで0・1を測ると、1が出る確率はいくらですか。],
  )
]

#deepdive[
  2#sym.wj;行2#sym.wj;列のユニタリ行列$U$は大きさを変えないので、固有値の絶対値は1です（#box[第9巻]確認問題4.4）。

  固有ベクトル$ket(u)$を1~つとり、$U ket(u) = ee^(ii lambda_1) ket(u)$とします。$U$は内積も変えないので、$ket(u)$に直交する$ket(v)$を移した$U ket(v)$は$ket(u)$に直交し、$ket(v)$の数倍です。

  つまり$ket(v)$も固有ベクトルで、固有値を$ee^(ii lambda_2)$とします。直交する2~つの状態はブロッホ球の反対の向き$plus.minus bold(n)$の状態なので（$bold(n)$は$ket(u)$の向き）、行列は$ee^(ii (lambda_1 + lambda_2) slash 2) R_(bold(n)) (lambda_2 - lambda_1)$と書けます。これが定理の後半の理由です。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([測定を伴わない閉じた系の操作をユニタリ行列で表す理由を説明し、$X$・$Z$・$H$などの行列と作用を書ける], [ステップ1〜4、定義（量子ゲート）、よくある誤解、確認問題2.1]),
  ([1~量子ビットのゲートがブロッホ球の回転に対応することを、$R_(bold(n)) (alpha)$の式から説明できる], [ステップ5、定理、図2.2、確認問題2.2]),
  ([回路を行列の積として計算し、磁気共鳴のパルスでゲートをつくるしくみを説明できる], [ステップ6・7、#study-ref("read-2")[解説例「3~つのゲートを続ける」]、図2.1、手が止まりやすいところ、確認問題2.3]),
)

#nextsec([第3節　もつれと2~量子ビット])[
  1~つの量子ビットの操作は、ブロッホ球の回転でした。けれども、回転をいくら組み合わせても、2~つの量子ビットのあいだに相関はつくれません。

  次の節では、一方の量子ビットの値によって他方を反転させるゲートを使って、もつれた2~量子ビットの状態をつくります。
]
]
