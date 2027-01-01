#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：z 軸のまわりの回転を、SU(2) の元 U(α) = e^{−iασ_z/2}（0 ≤ α < 4π、左の円）と、
// SO(3) の元 R_z (α)（0 ≤ α < 2π、右の円）で表す。U(0) = I と U(2π) = −I が、どちらも R = I（何もしない回転）に移る。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r1 = 1.3
  let r2 = 0.9
  let cx2 = 4.9
  circle((0, 0), radius: r1, stroke: 1pt + c.blue)
  circle((cx2, 0), radius: r2, stroke: 1pt + c.green)
  content((0, r1 + 0.2), anchor: "south", lab(size: 8pt, fill: c.blue)[SU(2)：$U(alpha)$、$0 <= alpha < 4 pi$])
  content((cx2, r2 + 0.2), anchor: "south", lab(size: 8pt, fill: c.green)[SO(3)：$R_z (alpha)$、$0 <= alpha < 2 pi$])
  // SU(2)：右が I（α = 0）、左が −I（α = 2π）、上が α = π、下が α = 3π
  circle((r1, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((r1 - 0.14, 0), anchor: "east", lab(size: 8pt)[$I$])
  circle((-r1, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-r1 + 0.14, 0), anchor: "west", lab(size: 8pt)[$-I$])
  content((-r1 - 0.12, 0), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$alpha = 2 pi$])
  circle((0, r1), radius: 0.05, fill: c.sub, stroke: none)
  content((0, r1 - 0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$alpha = pi$])
  circle((0, -r1), radius: 0.05, fill: c.sub, stroke: none)
  content((0, -r1 + 0.14), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$alpha = 3 pi$])
  // SO(3)：左が I（α = 0 と 2π）、右が α = π
  circle((cx2 - r2, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((cx2 - r2 + 0.14, 0), anchor: "west", lab(size: 8pt)[$I$])
  circle((cx2 + r2, 0), radius: 0.05, fill: c.sub, stroke: none)
  content((cx2 + r2 + 0.12, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$alpha = pi$])
  // 対応の矢印
  line((r1 + 0.12, 0), (cx2 - r2 - 0.12, 0), stroke: 0.8pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.4))
  bezier((-r1 - 0.02, -0.14), (cx2 - r2 - 0.05, -0.12), (-2.6, -1.4), (2.0, -2.5), stroke: 0.8pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content((1.9, -1.75), anchor: "north", lab(size: 7.5pt, fill: c.orange)[$I$と$-I$は、どちらも何もしない回転に移る])
})

// 図5.2：z 軸のまわりに角 α だけ回したときの変わり方。スピン 1/2 の状態 |↑⟩ の係数 e^{−iα/2} の実部 cos(α/2)（青、周期 4π）と、
// x の向きの単位ベクトルの x 成分 cos α（橙の破線、周期 2π）。点線は 2π と 4π。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 1.1
  let P(x, y) = (x * sx, y * sy)
  let n = 120
  let spin = range(0, n + 1).map(i => { let x = i * 4 * calc.pi / n; (x, calc.cos(x / 2)) })
  let vec = range(0, n + 1).map(i => { let x = i * 4 * calc.pi / n; (x, calc.cos(x)) })
  for k in (2, 4) {
    line(P(k * calc.pi, -1.15), P(k * calc.pi, 1.15), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  line(P(0, 0), P(4 * calc.pi, 0), stroke: 0.4pt + c.line)
  line(..vec.map(((a, b)) => P(a, b)), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  line(..spin.map(((a, b)) => P(a, b)), stroke: 1.3pt + c.blue)
  line(P(0, -1.25), P(13.6, -1.25), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -1.25), P(0, 1.35), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(13.7, -1.25), anchor: "west", lab(size: 8pt, fill: c.sub)[$alpha$])
  for (k, t) in ((1, $pi$), (2, $2 pi$), (3, $3 pi$), (4, $4 pi$)) {
    line(P(k * calc.pi, -1.25), (k * calc.pi * sx, -1.25 * sy - 0.07), stroke: 0.5pt + c.sub)
    content((k * calc.pi * sx, -1.25 * sy - 0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  for (y, t) in ((1, "1"), (0, "0"), (-1, "−1")) {
    line(P(0, y), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  line((7.6, 1.75), (8.2, 1.75), stroke: 1.3pt + c.blue)
  content((8.3, 1.75), anchor: "west", lab(size: 7.5pt, fill: c.blue)[スピン$1 slash 2$の係数の実部$cos(alpha slash 2)$])
  line((7.6, 1.4), (8.2, 1.4), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((8.3, 1.4), anchor: "west", lab(size: 7.5pt, fill: c.orange)[ベクトルの成分$cos alpha$])
})

#opener(no: 5, title: [SO(3)とSU(2)], subtitle: [空間の回転とスピンの回転は、同じリー代数をもつ])

#goals(time: [80〜100分],
  [#strong[回転群SO(3)]を、長さを変えない行列の群として定義し、パラメーターの数を数えられる],
  [#strong[特殊ユニタリ群SU(2)]の元を指数関数で書き、生成子が回転と同じリー代数をもつことを示せる],
  [SU(2)の元から空間の回転を作り、$U$と$-U$が同じ回転を表すことと、スピンの符号の変わり方を説明できる],
)

#prereq[#box[第4節]（リー代数、回転の生成子）、#box[第8巻]#sym.wj;#box[第8・9節]（直交行列、ユニタリ行列）、#box[第42巻]#sym.wj;#box[第2節]（パウリ行列）、#box[第41巻]#sym.wj;#box[第10節]（回転演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第4節]で、回転の生成子の交換関係が、角運動量の交換関係と同じ形になることを見ました。ところが、#box[第42巻]のスピン$1 slash 2$の状態は、1~回転（$2 pi$）で符号が変わり、2~回転でやっと元に戻ります（#box[第42巻]#sym.wj;#box[第2節]の深追い注意）。

空間の回転は、1~回転でかならず元に戻るはずです。この食い違いは、同じリー代数をもつ2~つの群、空間の回転の群SO(3)と、2~行2~列のユニタリ行列の群SU(2)のちがいとして理解できます。

#recall(src: [#box[第4節]、#box[第8巻]#sym.wj;#box[第8・9節]、#box[第42巻]#sym.wj;#box[第2節]、#box[第41巻]#sym.wj;#box[第10節]])[
  - 回転の生成子（#box[第4節]）：$[J_x, J_y] = J_z$などで、軸$bold(n)$のまわりの角$alpha$の回転は$R_(bold(n)) (alpha) = ee^(alpha bold(n) dot bold(J))$です。
  - 直交行列とユニタリ行列（#box[第8巻]#sym.wj;#box[第8・9節]）：$R^upright(T) R = I$の実行列が直交行列、$U^dagger U = I$の複素行列がユニタリ行列です（$U^dagger$は転置して複素共役をとったもの）。
  - パウリ行列（#box[第42巻]#sym.wj;#box[第2節]）：$sigma_x$、$sigma_y$、$sigma_z$は、どれも2~乗が$I$です。ベクトル$bold(a)$、$bold(b)$について、次の積の公式が成り立ちます。
    $ (bold(a) dot bold(sigma))(bold(b) dot bold(sigma)) = (bold(a) dot bold(b)) I + ii (bold(a) times bold(b)) dot bold(sigma) $
  - 回転演算子（#box[第41巻]#sym.wj;#box[第10節]、#box[第42巻]#sym.wj;#box[第2節]）：状態を回す演算子は$ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)$で、スピン$1 slash 2$では$hat(bold(J)) = (ℏ slash 2) bold(sigma)$です。
]

#part[空間の回転の群SO(3)]

#step(1, [長さを変えない行列])[
  回転は、ベクトルの長さを変えません。行列$R$で$bold(v)$を移したときの長さの2~乗は$(R bold(v))^upright(T) (R bold(v)) = bold(v)^upright(T) R^upright(T) R bold(v)$なので、どんな$bold(v)$でも長さが変わらないのは、$R^upright(T) R = I$（直交行列）のときです。

  このとき$det(R^upright(T) R) = (det R)^2 = 1$なので、$det R = 1$か$-1$です。$det R = -1$の例は、$z$#sym.wj;成分の符号だけを変える鏡映です。単位行列から少しずつ回していくと、行列式は連続に変わり、$1$から$-1$へとびうつれないので、回転はすべて$det R = 1$です。
]

#definition(title: [定義　回転群SO(3)])[
  $R^upright(T) R = I$、$det R = 1$を満たす3~行3~列の実行列の群を、#strong[回転群 SO(3)]（rotation group）と呼びます。

  Sは行列式が1（special）、Oは直交（orthogonal）を表します。
]

#step(2, [パラメーターと生成子を数える])[
  $R$の成分は9~つですが、$R^upright(T) R = I$は対称な行列の式なので、独立な条件は6~つです。残る自由度は3~つで、回転の軸の向き（2~つ）と角（1~つ）にあたります。

  単位元の近くで$R approx I + X$とおくと、$R^upright(T) R approx I + X^upright(T) + X = I$から$X^upright(T) = -X$です。反対称な3~行3~列の行列は、対角が0で、残りが3~つの数で決まるので、#box[第4節]の$J_x$、$J_y$、$J_z$の1~次結合で書けます。
]

#part[2~行2~列のユニタリ行列の群SU(2)]

#step(3, [元の形を決める])[
  $U^dagger U = I$、$det U = 1$を満たす2~行2~列の複素行列$U$を考えます。$U^dagger U = I$なら、$U$の2つの列は互いに直交し、長さはどちらも1です。

  1~列めを$(a, b)$（#h(1.2pt)$abs(a)^2 + abs(b)^2 = 1$）とすると、それに直交する長さ1の列は、$(-b^*, a^*)$に絶対値1の数をかけたものだけです。行列式が1になるのは、その数が1のときで
  $ U = mat(a, -b^*; b, a^*), quad abs(a)^2 + abs(b)^2 = 1 $
  です。実数$u_0$、$u_1$、$u_2$、$u_3$で$a = u_0 - ii u_3$、$b = u_2 - ii u_1$と書くと
  $ U = u_0 I - ii (u_1 sigma_x + u_2 sigma_y + u_3 sigma_z), quad u_0^2 + u_1^2 + u_2^2 + u_3^2 = 1 $
  です。4~つの実数が1~つの条件を満たすので、パラメーターは3~つで、SO(3)と同じです。
]

#definition(title: [定義　特殊ユニタリ群SU(2)])[
  $U^dagger U = I$、$det U = 1$を満たす2~行2~列の複素行列の群を、#strong[特殊ユニタリ群 SU(2)]（special unitary group）と呼びます。
]

#step(4, [生成子と、同じリー代数])[
  単位元の近くで$U approx I - ii epsilon X$とおくと、$U^dagger U approx I + ii epsilon (X^dagger - X)$なので$X^dagger = X$（エルミート）、$det U approx 1 - ii epsilon op("tr") X$（$epsilon$の1~次は対角の積からだけ出る）なので$op("tr") X = 0$です。

  トレースが0の2~行2~列のエルミート行列は、パウリ行列の1~次結合です。物理では、このエルミートな$X$を生成子と呼びます（#box[第4節]の、微分した行列としての生成子は$-ii X$）。

  生成子を$sigma_a slash 2$にとると、$(bold(n) dot bold(sigma))^2 = I$から
  $ U_(bold(n)) (alpha) = ee^(-ii alpha bold(n) dot bold(sigma) slash 2) = cos(alpha / 2) I - ii sin(alpha / 2) bold(n) dot bold(sigma) $
  です（偶数乗と奇数乗に分けると、#box[第4節]の$ee^(theta G)$と同じ計算です）。パウリ行列の積の公式から$[sigma_x slash 2, sigma_y slash 2] = ii sigma_z slash 2$などで、#h(1.2pt)$-ii sigma_a slash 2$が$J_a$と同じ交換関係を満たします。

  SU(2)とSO(3)は、同じリー代数をもちます。
]

#part[#box[2対1]の対応]

#step(5, [SU(2)の元から、空間の回転を作る])[
  ベクトル$bold(r) = (x, y, z)$から、行列
  $ bold(r) dot bold(sigma) = mat(z, x - ii y; x + ii y, -z) $
  を作ります。これはエルミートで、トレースが0、行列式が$-(x^2 + y^2 + z^2)$です。SU(2)の元$U$で$U (bold(r) dot bold(sigma)) U^dagger$を作ると、これもエルミートで、トレースは0のまま（$op("tr")(U M U^dagger) = op("tr")(M U^dagger U)$）、行列式も同じです。

  したがって$U (bold(r) dot bold(sigma)) U^dagger = bold(r)' dot bold(sigma)$と書け、#h(1.2pt)$abs(bold(r)') = abs(bold(r))$で、$bold(r)'$は$bold(r)$の1~次式です。$bold(r)' = R(U) bold(r)$と書くと、$R(U)$は長さを変えない行列で、$U = I$から連続に変わるので$det R = 1$、つまりSO(3)の元です。

  $U_1 U_2$からは$R(U_1) R(U_2)$ができるので、これはSU(2)の表現にもなっています。
]

#example("read-5",split:false,title: [$z$#sym.wj;軸のまわりの回転])[
  $U = ee^(-ii alpha sigma_z slash 2)$は、対角に$ee^(-ii alpha slash 2)$、$ee^(ii alpha slash 2)$が並ぶ行列です。$sigma_x$を移すと、右上の成分に$ee^(-ii alpha slash 2) times 1 times ee^(-ii alpha slash 2) = ee^(-ii alpha)$、左下に$ee^(ii alpha)$が入り
  $ U sigma_x U^dagger = mat(0, ee^(-ii alpha); ee^(ii alpha), 0) = cos alpha thin sigma_x + sin alpha thin sigma_y $
  です。$sigma_z$は$U$と交換して変わらず、$x$#sym.wj;軸の向きは$(cos alpha, sin alpha, 0)$に移るので、$R(U) = R_z (alpha)$です。$U$の中の角は$alpha slash 2$ですが、回転の角は$alpha$です。
]

#step(6, [$U$と$-U$は同じ回転])[
  $U (bold(r) dot bold(sigma)) U^dagger$は、$U$を$-U$にかえても、$(-1)^2 = 1$で変わりません。逆に、同じ回転を与える$U_1$、$U_2$では、$V = U_2^(-1) U_1$が何もしない回転を与え（ステップ5）、3~つのパウリ行列と交換し、$V = plus.minus I$です（$det V = 1$の$c I$）。

  つまり、1~つの回転$R$に対応するのは、SU(2)の$U$と$-U$の2~つだけです（図5.1）。

  $U_(bold(n)) (alpha)$の角を$2 pi$増やすと$-U$になり（$cos(alpha slash 2)$、$sin(alpha slash 2)$の符号が変わる）、$4 pi$で元に戻ります。
]

#theorem(title: [SU(2)とSO(3)の#box[2対1]の対応])[
  SU(2)の元$U$から、$U (bold(r) dot bold(sigma)) U^dagger = (R bold(r)) dot bold(sigma)$でSO(3)の元$R$が決まり、$U$と$-U$が同じ$R$を与えます。

  2~つの群は同じリー代数をもちますが、SU(2)では$2 pi$の回転が$-I$です。
]

#zu("5.1", fig51, [$z$#sym.wj;軸のまわりの回転を、SU(2)の$U(alpha) = ee^(-ii alpha sigma_z slash 2)$（左、角$4 pi$で1周）とSO(3)の$R_z (alpha)$（右、角$2 pi$で1周）で表す。$I$と$-I$は、どちらも何もしない回転に移る。])

#step(7, [スピンの状態は、1~回転で符号が変わる])[
  スピン$1 slash 2$の状態を回す演算子は、思い出そうの$ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)$に$hat(bold(J)) = (ℏ slash 2) bold(sigma)$を入れた$ee^(-ii alpha bold(n) dot bold(sigma) slash 2)$で、まさにSU(2)の元です。

  $z$#sym.wj;軸のまわりに回すと、#h(1.2pt)$lr(|arrow.t chevron.r)$の係数は$ee^(-ii alpha slash 2)$で、$alpha = 2 pi$で$-1$になります（図5.2）。状態全体の符号は1~つの状態だけでは測れませんが、回したものと回さないものを干渉させると見えます。

  1975~年に、中性子の干渉の実験で、片方の経路の中性子のスピンだけを磁場で回し、干渉の模様が$4 pi$ごとに元に戻ることが確かめられました。
]

#zu("5.2", fig52, [$z$#sym.wj;軸のまわりの回転。スピン$1 slash 2$の係数の実部は周期$4 pi$、ベクトルの成分は周期$2 pi$。])

#readeq[
  - #strong[意味]：$U$は、$bold(r)$を長さを変えずに回す行列$R(U)$を与えます。
  - #strong[符号]：$U$と$-U$は同じ回転で、$U$の中の角は回転の角の半分です。
  - #strong[確かめ]：$U = I$なら$R = I$、$U = ee^(-ii alpha sigma_z slash 2)$なら#study-ref("read-5")[解説例「$z$#sym.wj;軸のまわりの回転」]の$R_z (alpha)$です。
]

#stuck[
  #qa(
    [SU(2)の生成子を$sigma$ではなく$sigma slash 2$にするのはなぜですか。],
    [$sigma_a slash 2$にすると、#h(1.2pt)$-ii sigma_a slash 2$の交換関係の構造定数が回転とちょうど同じ$epsilon_(a b c)$になり、$ee^(-ii alpha bold(n) dot bold(sigma) slash 2)$の$alpha$が、#study-ref("read-5")[解説例「$z$#sym.wj;軸のまわりの回転」]のとおり空間の回転の角そのものになります。],
  )
]

#misread[
  「スピン$1 slash 2$の粒子は、$720 degree$~回らないと空間の向きが元に戻らない」は誤りです。スピンの向き（#h(1.2pt)$chevron.l bold(sigma) chevron.r$の向き）は、ステップ5の$R(U)$で回るので、$360 degree$で元に戻ります。

  $2 pi$で変わるのは状態の符号だけで、それは回した部分と回さない部分を干渉させたときにだけ見えます（状態全体の符号は測れません）。
]

#summary[SO(3)とSU(2)は同じリー代数をもち、SU(2)の$plus.minus U$が同じ回転を表します。\ スピン$1 slash 2$の状態はSU(2)で回り、$2 pi$の回転で符号が変わります。]

#exercise("E5-0", [斜めの軸のまわりの半回転],kind:[例題])[
$z$#sym.wj;方向で上向きのスピン$1 slash 2$を、単位ベクトル$bold(n)=(3,0,4) slash 5$のまわりに$pi$だけ回します。直後に$z$#sym.wj;方向で下向きとなる確率を求めてください。

途中で測らずに同じ回転をもう1回加えた場合の状態も求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  SO(3)を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R^upright(T) R = I$なら、2~つのベクトルの内積$bold(u) dot bold(v)$も変わらないことを示しなさい。],
    [(2)　$z$#sym.wj;成分の符号だけを変える行列がSO(3)に入らないことを確かめなさい。],
    [(3)　反対称な3~行3~列の行列を、成分を使って$J_x$、$J_y$、$J_z$の1~次結合で書きなさい。],
  )
]

#exercise("s5.2", [5.2])[
  実単位ベクトル$bold(n)$と実数$alpha$を使ってSU(2)の元を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$U = cos(alpha slash 2) I - ii sin(alpha slash 2) bold(n) dot bold(sigma)$が$U^dagger U = I$と$det U = 1$を満たすことを示しなさい。],
    [(2)　$U = ee^(-ii alpha sigma_z slash 2)$のとき、$U sigma_y U^dagger$を求め、$y$#sym.wj;軸の向きのベクトルが$R_z (alpha)$で移る先と合うことを確かめなさい。],
    [(3)　パウリ行列の積の公式から、$[sigma_x slash 2, sigma_y slash 2] = ii sigma_z slash 2$を示しなさい。],
  )
]

#exercise("s5.3", [5.3])[
  #box[2対1]の対応と、スピンの回転を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$U_x = ee^(-ii pi sigma_x slash 2)$、$U_y = ee^(-ii pi sigma_y slash 2)$、$U_z = ee^(-ii pi sigma_z slash 2)$を求め、$U_y U_x = -U_z$を示しなさい。$R_y (pi) R_x (pi) = R_z (pi)$とくらべて、何がわかりますか。],
    [(2)　$U_(bold(n)) (alpha + 2 pi) = -U_(bold(n)) (alpha)$を示しなさい。],
    [(3)　$lr(|arrow.t chevron.r)$を$x$#sym.wj;軸のまわりに$pi$だけ回した状態を求め、$z$#sym.wj;方向で測って上向きが出る確率を答えなさい。],
  )
]

#deepdive[
  SO(3)の中で、$2 pi$~回して元に戻る道すじは、少しずつ変形しても「回さない」道すじに縮められませんが、$4 pi$~回す道すじは縮められます。

  ひもをつけた物体を2~回転させると、ひもを動かすだけでからまりがほどけることが、その目に見える例です。

  相対論的な電子の状態（スピノル）の回転での変わり方は、#box[第50巻]#sym.wj;#box[第3節]「ディラック方程式」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([SO(3)を定義し、パラメーターと生成子を数えられる], [ステップ1・2、定義（回転群SO(3)）、確認問題5.1]),
  ([SU(2)の元を指数関数で書き、同じリー代数をもつことを示せる], [ステップ3・4、定義（特殊ユニタリ群SU(2)）、手が止まりやすいところ、確認問題5.2]),
  ([SU(2)から回転を作り、#box[2対1]の対応とスピンの符号を説明できる], [ステップ5〜7、#study-ref("read-5")[解説例「$z$#sym.wj;軸のまわりの回転」]、定理（#box[2対1]の対応）、図5.1・5.2、よくある誤解、確認問題5.3]),
)

#nextsec([第6節　回転群の既約表現])[
  角運動量の固有状態$|j, m chevron.r$が、回転の群の既約表現をつくることを見ます。その指標を求め、角運動量の合成の規則を指標で確かめ、原子のまわりの対称性が下がったときに準位がどう分かれるかを数えます。
]
]
