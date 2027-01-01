#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：z の向きの磁場 B の中のスピンの歳差。期待値 ⟨S⟩（橙）は z 軸から角 θ = 40° 傾いたまま、
// 先端が z 軸のまわりの円（斜めから見て楕円）をえがいて、角振動数 ω_0 で回る（ω_0 > 0 で、+z から見て反時計回り）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.2
  let th = 40deg
  let rx = L * calc.sin(th)
  let ry = 0.32 * rx
  let h = L * calc.cos(th)
  line((0, -0.4), (0, 2.9), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0.08, 2.95), anchor: "south-west", lab(size: 8pt)[$z$])
  line((-1.9, -0.25), (-1.9, 2.4), stroke: 1.2pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.6))
  content((-1.82, 1.2), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(B)$])
  curve(t => (rx * calc.cos(t), h + ry * calc.sin(t)), 0, 2 * calc.pi, n: 80, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let a0 = -0.6
  line((0, 0), (rx * calc.cos(a0), h + ry * calc.sin(a0)), stroke: 1.4pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  content((rx * calc.cos(a0) + 0.1, h + ry * calc.sin(a0) - 0.16), anchor: "west", lab(size: 8pt, fill: c.orange)[$chevron.l bold(S) chevron.r$])
  line((0, 0), (rx * calc.cos(2.2), h + ry * calc.sin(2.2)), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  curve(t => (rx * calc.cos(t), h + ry * calc.sin(t)), 0.05, 0.75, n: 20, stroke: 0.9pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.4))
  content((rx * calc.cos(0.45) + 0.12, h + ry * calc.sin(0.45) + 0.12), anchor: "south-west", lab(size: 8pt)[$omega_0$])
  arc((0, 0.75), start: 90deg, stop: 90deg - 39deg, radius: 0.75, stroke: 0.6pt + c.ink)
  content((0.22, 0.95), anchor: "south-west", lab(size: 8pt)[$theta$])
})

// 図3.2：共鳴の近くで、はじめ |↑⟩ のスピンが |↓⟩ に見つかる確率 P_↓(t) = (ω_1²/Ω²) sin²(Ωt/2)、Ω = √(Δ² + ω_1²)。
// 横軸は ω_1 t（0〜4π）。Δ = 0（青）、Δ = ω_1（橙）、Δ = 2ω_1（緑）。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.48
  let sy = 2.2
  let T = 4 * calc.pi
  line((0, 0), (T * sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.12 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((T * sx + 0.35, 0), anchor: "west", lab(size: 8pt)[$omega_1 t$])
  content((0, 1.14 * sy), anchor: "south", lab(size: 8pt)[$P_arrow.b$])
  for (v, t) in ((calc.pi, [$pi$]), (2 * calc.pi, [$2 pi$]), (3 * calc.pi, [$3 pi$]), (4 * calc.pi, [$4 pi$])) {
    line((v * sx, 0), (v * sx, -0.07), stroke: 0.6pt + c.sub)
    content((v * sx, -0.1), anchor: "north", lab(size: 8pt)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((0, v * sy), (-0.07, v * sy), stroke: 0.6pt + c.sub)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (d, col) in ((0, c.blue), (1, c.orange), (2, c.green)) {
    let W = calc.sqrt(1 + d * d)
    fplot(t => calc.pow(calc.sin(W * t / 2), 2) / (W * W), 0, T, sx: sx, sy: sy, n: 200, stroke: 1.0pt + col)
  }
  for (i, col, t) in ((0, c.blue, [$Delta = 0$]), (1, c.orange, [$Delta = omega_1$]), (2, c.green, [$Delta = 2 omega_1$])) {
    let yy = (0.95 - 0.2 * i) * sy
    line((T * sx + 0.45, yy), (T * sx + 0.85, yy), stroke: 1.0pt + col)
    content((T * sx + 0.9, yy), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
})

// 図3.3：共鳴の曲線。|↓⟩ に見つかる確率のいちばん大きな値 ω_1²/(Δ² + ω_1²) を、Δ/ω_1 の関数として描く。
// 半分になるのは Δ = ±ω_1 で、共鳴の幅は ω_1 の程度。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 2.2
  let x0 = -4.4 * sx
  line((x0, 0), (4.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((x0, 0), (x0, 1.15 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.05 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((4.65 * sx, 0), anchor: "west", lab(size: 8pt)[$Delta slash omega_1$])
  content((x0, 1.17 * sy), anchor: "south-west", lab(size: 8pt)[いちばん大きな$P_arrow.b$])
  for v in (-4, -2, 0, 2, 4) {
    line((v * sx, 0), (v * sx, -0.07), stroke: 0.6pt + c.sub)
    content((v * sx, -0.1), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((x0, v * sy), (x0 - 0.07, v * sy), stroke: 0.6pt + c.sub)
    content((x0 - 0.1, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(d => 1 / (1 + d * d), -4.2, 4.2, sx: sx, sy: sy, n: 200, stroke: 1.1pt + c.blue)
  line((-1 * sx, 0.5 * sy), (1 * sx, 0.5 * sy), stroke: 0.6pt + c.ink, mark: (start: ">", end: ">", fill: c.ink, scale: 0.35))
  content((1.32 * sx, 0.5 * sy), anchor: "west", lab(size: 8pt)[$2 omega_1$])
})

#opener(no: 3, title: [磁場中のスピン], subtitle: [スピンは磁場のまわりを回り、回る磁場で向きをひっくり返せる])

#goals(time: [70〜90分],
  [ハイゼンベルク描像で、磁場の中の#strong[スピンの歳差]を導ける],
  [回る磁場を、回る座標系に移って時間によらない形にできる],
  [#strong[磁気共鳴]の条件と、向きが入れかわる確率を説明できる],
)

#prereq[第1・#box[2節]（スピン、パウリ行列）、第40巻第8節（時間発展演算子、ハイゼンベルク描像）、第41巻第10節（回転演算子）、第7巻第4節（こまの歳差運動）、第19巻第10節（磁気双極子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節で、$z$の向きの磁場の中で、スピンのエネルギーが2~つに分かれることを見ました。では、$x$の向きにそろえたスピンを$z$の向きの磁場に入れると、どうなるでしょう。

古典的には、磁気モーメントはトルクを受けて、こまのように磁場のまわりを回ります。この節では、スピンの演算子の動きをハイゼンベルク描像で求め、期待値がちょうど古典と同じに回ることを見ます。

さらに、回る磁場を加えると、スピンの向きを思いどおりにひっくり返せることを導きます。原子核や電子のスピンを調べる方法や、病院のMRI（磁気共鳴画像法）に使われているしくみです。

#recall(src: [第1・#box[2節]、第7巻第4節、第19巻第10節、第40巻第8節、第41巻第10節])[
  - スピン（第1・#box[2節]）：$hat(bold(S)) = (ℏ slash 2) bold(sigma)$で、$[hat(S)_x, hat(S)_y] = ii ℏ hat(S)_z$などを満たします。スピン状態$cos (theta slash 2) lr(|arrow.t chevron.r) + ee^(ii phi) sin (theta slash 2) lr(|arrow.b chevron.r)$は向き$(theta, phi)$をそろえた状態です。
  - ハイゼンベルク描像（第40巻第8節）：時刻をじかに含まない演算子は$upright(d) hat(A)_"H" slash upright(d) t = [hat(A)_"H", hat(H)] slash (ii ℏ)$にしたがって動きます。$hat(H)$が時刻によらなければ、時間発展演算子は$ee^(-ii hat(H) t slash ℏ)$です。
  - 回転演算子（第41巻第10節）：状態を$z$軸のまわりに角$alpha$だけ回す演算子は$ee^(-ii alpha hat(L)_z slash ℏ)$で、スピンでは$ee^(-ii alpha hat(S)_z slash ℏ) = ee^(-ii alpha sigma_z slash 2)$です。
  - こまの歳差運動（第7巻第4節）：$upright(d) bold(L) slash upright(d) t = bold(Omega) times bold(L)$（$bold(Omega)$は一定）なら、$bold(L)$は大きさと$bold(Omega)$となす角を変えずに、$bold(Omega)$のまわりを角速度$|bold(Omega)|$で回ります。
  - 磁気モーメントのトルク（第19巻第10節）：磁場$bold(B)$の中では$bold(mu) times bold(B)$です。
]

#part[スピンの歳差]

#step(1, [磁場の中のハミルトニアン])[
  スピンの磁気モーメントを$hat(bold(mu)) = gamma hat(bold(S))$と書き、$gamma$を磁気回転比（gyromagnetic ratio）と呼びます。

  陽子もスピンは$1 slash 2$です。陽子では$gamma = 2.675 times 10^8$~#box[rad/(s·T)]で、電子では第1節から$gamma = -g e slash (2 m_e)$です。一様な磁場$bold(B) = B bold(e)_z$の中のハミルトニアン演算子は
  $ hat(H) = -hat(bold(mu)) dot bold(B) = omega_0 hat(S)_z, quad omega_0 = -gamma B $
  です。電子では$omega_0 = g mu_"B" B slash ℏ > 0$で、第1節のエネルギー$g mu_"B" B m_s$と同じです。
]

#step(2, [スピンの演算子の動き])[
  ハイゼンベルクの運動方程式に$hat(H) = omega_0 hat(S)_z$を入れます。交換関係$[hat(S)_x, hat(S)_z] = -ii ℏ hat(S)_y$、$[hat(S)_y, hat(S)_z] = ii ℏ hat(S)_x$から
  $ (dif hat(S)_x) / (dif t) = -omega_0 hat(S)_y, quad (dif hat(S)_y) / (dif t) = omega_0 hat(S)_x, quad (dif hat(S)_z) / (dif t) = 0 $
  です（ハイゼンベルク描像の添字Hは省きました）。はじめの値を$hat(S)_x (0)$、$hat(S)_y (0)$とすると、解は
  $ hat(S)_x (t) = hat(S)_x (0) cos omega_0 t - hat(S)_y (0) sin omega_0 t, quad hat(S)_y (t) = hat(S)_x (0) sin omega_0 t + hat(S)_y (0) cos omega_0 t $
  です。期待値$chevron.l bold(S) chevron.r$は、$z$成分を変えずに、$z$軸のまわりを角振動数$omega_0$で回ります。
]

#definition(title: [定義　スピンの歳差])[
  一様な磁場の中で、スピンの期待値が、磁場の向きを軸として、傾きを変えずに角振動数$|omega_0| = |gamma| B$で回ることを、#strong[スピンの歳差]（spin precession）と呼びます。
]

#readeq[
  - #strong[古典との一致]：ステップ2の式は、まとめると$upright(d) hat(bold(S)) slash upright(d) t = gamma hat(bold(S)) times bold(B) = hat(bold(mu)) times bold(B)$です。角運動量の変わり方がトルク$bold(mu) times bold(B)$に等しく、$bold(Omega) = -gamma bold(B) = omega_0 bold(e)_z$とおくと、こまの歳差運動と同じ$upright(d) hat(bold(S)) slash upright(d) t = bold(Omega) times hat(bold(S))$です（図3.1）。
  - #strong[状態で見る]：はじめの状態が向き$(theta, phi)$なら、$ee^(-ii omega_0 hat(S)_z t slash ℏ)$をかけると、$lr(|arrow.t chevron.r)$と$lr(|arrow.b chevron.r)$の成分に$ee^(minus.plus ii omega_0 t slash 2)$がかかり、全体の位相を除いて$phi$が$phi + omega_0 t$に変わります。$theta$は変わりません。
  - #strong[大きさ]：電子では$omega_0 slash (2 pi) = g mu_"B" B slash h$で、1~Tで約28~GHzです。陽子では$gamma slash (2 pi) = 42.58$~MHz/Tです。
]

#zu("3.1", fig31, [$z$の向きの磁場$bold(B)$（青）の中のスピンの歳差。期待値$chevron.l bold(S) chevron.r$（橙）は、$z$軸からの傾き$theta$を変えずに、先端が円をえがいて角振動数$omega_0$で回る（$omega_0 > 0$では、$+z$の側から見て反時計回り）。])

#part[回る磁場と磁気共鳴]

#step(3, [回る磁場を加える])[
  強い磁場$B_0 bold(e)_z$に、$x y$面の中で角振動数$omega$で回る弱い磁場$B_1 (cos omega t, sin omega t, 0)$を加えます。$omega_0 = -gamma B_0$、$omega_1 = -gamma B_1$とおくと
  $ hat(H)(t) = omega_0 hat(S)_z + omega_1 (cos omega t thin hat(S)_x + sin omega t thin hat(S)_y) $
  で、時刻によって変わります（以下では、電子のように$omega_0 > 0$、$omega_1 > 0$とします）。そこで、時刻$t$のスピン状態$chi$（$ii ℏ upright(d) chi slash upright(d) t = hat(H)(t) chi$にしたがう）を、磁場といっしょに回る座標系で見て、$chi' = ee^(ii omega t hat(S)_z slash ℏ) chi$とおきます。

  $chi$を$z$軸のまわりに$-omega t$だけ回したもので、$lr(|arrow.t chevron.r)$と$lr(|arrow.b chevron.r)$の成分の大きさは変わりません。
]

#step(4, [回る座標系のハミルトニアン])[
  $hat(U) = ee^(ii omega t hat(S)_z slash ℏ)$とすると、第41巻第10節の回転演算子で角$-omega t$だけ回したものなので、$hat(U) (cos omega t thin hat(S)_x + sin omega t thin hat(S)_y) hat(U)^dagger = hat(S)_x$です（回る磁場の向きが、$x$軸に止まって見える。確認問題3.2）。

  $ii ℏ upright(d) chi' slash upright(d) t$を積の微分で計算すると、$hat(U)$の微分から$-omega hat(S)_z chi'$、$hat(H)(t) chi$から$hat(U) hat(H)(t) hat(U)^dagger chi' = (omega_0 hat(S)_z + omega_1 hat(S)_x) chi'$が出て
  $ ii ℏ (dif chi') / (dif t) = hat(H)' chi', quad hat(H)' = (omega_0 - omega) hat(S)_z + omega_1 hat(S)_x $
  です。$hat(H)'$は時刻によらないので、回る座標系では、スピンは向き$(omega_1, 0, omega_0 - omega)$のまわりを、角振動数$Omega = sqrt((omega_0 - omega)^2 + omega_1^2)$で歳差運動します。
]

#step(5, [向きが入れかわる確率])[
  $Delta = omega_0 - omega$とし、$hat(H)' = (ℏ Omega slash 2) bold(m) dot bold(sigma)$（$bold(m) = (omega_1, 0, Delta) slash Omega$）と書きます。$(bold(m) dot bold(sigma))^2 = I$なので、指数関数の級数を偶数と奇数の項に分けて
  $ ee^(-ii hat(H)' t slash ℏ) = cos (Omega t) / 2 I - ii sin (Omega t) / 2 bold(m) dot bold(sigma) $
  です。はじめ$lr(|arrow.t chevron.r)$なら、$lr(|arrow.b chevron.r)$の成分は$-ii (omega_1 slash Omega) sin (Omega t slash 2)$なので、$lr(|arrow.b chevron.r)$に見つかる確率は
  $ P_arrow.b (t) = omega_1^2 / (Delta^2 + omega_1^2) sin^2 (Omega t) / 2 $
  です（図3.2）。回る座標系に移しても、成分の大きさは変わらないので、もとの座標系でも同じ確率です。
]

#definition(title: [定義　磁気共鳴])[
  強い磁場の中のスピンに、垂直な面の中で回る弱い磁場を加え、その角振動数$omega$を歳差の角振動数$omega_0$に合わせると、スピンの向きが上下に大きく入れかわります。

  これを#strong[磁気共鳴]（magnetic resonance）と呼びます。
]

#readeq[
  - #strong[共鳴]：$omega = omega_0$（$Delta = 0$）では、$P_arrow.b = sin^2 (omega_1 t slash 2)$で、$t = pi slash omega_1$でスピンが完全に下を向きます。弱い磁場でも、時間をかければ向きをひっくり返せます。
  - #strong[ずれ]：$|Delta|$が$omega_1$より大きいと、いちばん大きな確率$omega_1^2 slash (Delta^2 + omega_1^2)$は$1 slash 2$未満です。確率が半分になるのは$Delta = plus.minus omega_1$で、共鳴の幅は$omega_1$の程度です（図3.3）。
  - #strong[測るもの]：共鳴の角振動数$|omega_0| = |gamma| B_0$を測ると、$gamma$や、スピンのまわりの磁場の強さがわかります。
]

#zu("3.2", fig32, [はじめ$lr(|arrow.t chevron.r)$のスピンが、$lr(|arrow.b chevron.r)$に見つかる確率$P_arrow.b (t)$。共鳴（$Delta = 0$、青）では0と1の間を行き来し、ずれ$Delta = omega_1$（橙）、$Delta = 2 omega_1$（緑）では、いちばん大きな値が$1 slash 2$、$1 slash 5$に下がり、速く振動する。])

#example("read-3",split:false,title: [MRIと陽子の磁気共鳴])[
  MRIでは、体の中の水素原子核（陽子）の磁気共鳴を使います。$B_0 = 1.5$~Tでは、共鳴の振動数は
  $ f_0 = gamma / (2 pi) B_0 = 42.58 "MHz/T" times 1.5 "T" approx 63.9 "MHz" $
  です。陽子は$gamma > 0$なので、回る磁場は電子と逆の向きに回します。$B_1 = 1.0 times 10^(-5)$~Tとすると、$|omega_1| = gamma B_1 = 2.675 times 10^8 times 1.0 times 10^(-5)$~rad/s $approx 2.7 times 10^3$~rad/sで、スピンを真下に向けるまでの時間は$pi slash abs(omega_1) approx 1.2 times 10^(-3)$~sです。

  共鳴の振動数は$B_0$に比例するので、場所によって$B_0$を少しずつ変えておくと、共鳴した場所がわかり、体の中の像が作れます。
]

#zu("3.3", fig33, [共鳴の曲線。$lr(|arrow.b chevron.r)$に見つかる確率のいちばん大きな値$omega_1^2 slash (Delta^2 + omega_1^2)$を、ずれ$Delta = omega_0 - omega$の関数として描いた。半分になる幅は$2 omega_1$。])

#stuck[
  #qa(
    [回る座標系に移ると、磁場の$z$成分にあたる量が$omega_0$から$omega_0 - omega$に減るのはなぜですか。],
    [スピンは$omega_0$で歳差運動しています。同じ向きに$omega$で回りながら見ると、スピンは$omega_0 - omega$でしか回っていないように見えます。歳差の角振動数は磁場の強さに比例するので、回る座標系では、磁場が弱くなったように見えるのです。$omega = omega_0$なら$z$の向きの磁場は見えなくなり、残った$omega_1 hat(S)_x$のまわりの歳差で、スピンが上下に回ります。],
  )
]

#misread[
  「共鳴の角振動数で回る磁場を加え続ければ、スピンは下を向いて止まる」は誤りです。$P_arrow.b = sin^2 (omega_1 t slash 2)$のとおり、下を向いたあとも回り続け、また上を向きます。

  下に向けたまま止めるには、ちょうど$t = pi slash omega_1$で回る磁場を切ります。
]

#summary[磁場の中のスピンは、磁場のまわりを回ります（スピンの歳差）。\ 回る磁場を歳差の角振動数に合わせると、向きが入れかわります（磁気共鳴）。]

#exercise("E3-0", [最初の山から磁場のずれを読む],kind:[例題])[
回る座標系でスピン$1 slash 2$のハミルトニアンが$Delta hat(S)_z+omega_1 hat(S)_x$で一定です。$omega_1>0$とします。初めに上を向いたスピンを$z$軸で測ると、下が出る確率は0.50~ms後に初めて最大の0.36になりました。

$omega_1$と$abs(Delta)$を求め、ずれの符号まで分かるか考えてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  磁場の中のスピンの動きを確かめます（$hat(H) = omega_0 hat(S)_z$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ハイゼンベルクの運動方程式から、スピンの3成分それぞれの時間微分を表す式を導きなさい。],
    [(2)　はじめ$+x$の向きにそろえた状態$(lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) slash sqrt(2)$から、時刻$t$の状態を求め、$chevron.l S_x chevron.r$、$chevron.l S_y chevron.r$、$chevron.l S_z chevron.r$を求めなさい。],
    [(3)　$B = 0.50$~Tの中の電子（$g = 2.00$）の歳差の振動数と、1~周する時間を求めなさい（$mu_"B" = 9.27 times 10^(-24)$~J/T、$h = 6.63 times 10^(-34)$~J·s）。],
  )
]

#exercise("s3.2", [3.2])[
  回る座標系と共鳴を調べます。(2)と(3)では最初に上を向いたスピンに、回る座標系で$hat(H)'=Delta hat(S)_z+omega_1 hat(S)_x$がはたらきます。$omega_1>0$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R(alpha) = ee^(-ii alpha sigma_z slash 2)$とします。$sigma_z sigma_x = -sigma_x sigma_z$、$sigma_z sigma_y = -sigma_y sigma_z$を使って次の2~つの式を示し、$hat(U) = R(-omega t)$から、$hat(U) (cos omega t thin hat(S)_x + sin omega t thin hat(S)_y) hat(U)^dagger = hat(S)_x$を確かめなさい。
      $ R(alpha) sigma_x R(alpha)^dagger = cos alpha thin sigma_x + sin alpha thin sigma_y, quad R(alpha) sigma_y R(alpha)^dagger = cos alpha thin sigma_y - sin alpha thin sigma_x $],
    [(2)　共鳴で、$omega_1 = 2 pi times 10^5$~rad/sのとき、スピンを真下に向けるまでの時間と、$x y$面に倒すまでの時間を求めなさい。],
    [(3)　$Delta = omega_1$のとき、$P_arrow.b$のいちばん大きな値と、それが最初に現れる時刻を、$omega_1$で表しなさい。],
  )
]

#exercise("s3.3", [3.3])[
  共鳴の振動数を見積もります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　3.0~TのMRIで、陽子の共鳴の振動数を求めなさい。$gamma slash (2 pi)=42.58$~MHz/Tとします。],
    [(2)　電子スピン共鳴の装置で、9.5~GHzのマイクロ波を使います。$g = 2.00$の電子が共鳴する磁場の強さを求めなさい（$mu_"B" = 9.27 times 10^(-24)$~J/T、$h = 6.63 times 10^(-34)$~J·s）。],
    [(3)　$x$の向きに振動する磁場$2 B_1 cos omega t thin bold(e)_x$を、逆向きに回る2~つの磁場の和に分けなさい。],
  )
]

#deepdive[
  確認問題3.3の振動磁場を、逆向きに回る2つの磁場に分けてみましょう。共鳴時に一方とともに回ると、他方は角振動数$2 omega$で回って見えます。

  共鳴のあとでスピンが元にもどる時間（緩和時間）は、まわりの物質のようすで変わり、MRIの像の明るさの違いになります。

  ここで求めた反転確率は、回る磁場を加えたときの式です。振動する磁場にそのまま当てはめないようにしましょう。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ハイゼンベルク描像で、磁場の中のスピンの歳差を導ける], [ステップ1・2、定義（スピンの歳差）、式を読む、図3.1、確認問題3.1]),
  ([回る磁場を、回る座標系に移って時間によらない形にできる], [ステップ3・4、手が止まりやすいところ、確認問題3.2]),
  ([磁気共鳴の条件と、向きが入れかわる確率を説明できる], [ステップ5、定義（磁気共鳴）、式を読む、図3.2・3.3、#study-ref("read-3")[解説例「MRIと陽子の磁気共鳴」]、よくある誤解、確認問題3.2・3.3]),
)

#nextsec([第4節　2粒子の状態])[
  2~つのスピンをいっしょに扱う状態空間を作ります。2~つのベクトル空間から、テンソル積という大きなベクトル空間を作る方法を学びます。
]
]
