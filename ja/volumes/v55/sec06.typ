#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：2~準位原子と光。下の準位 |g⟩、上の準位 |e⟩、間隔 ℏω0。光のエネルギー ℏω、離調 δ = ω − ω0（ここでは δ < 0、赤い側）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, 0), (2.2, 0), stroke: 1.3pt + c.ink)
  line((0, 2.4), (2.2, 2.4), stroke: 1.3pt + c.ink)
  content((2.3, 0), anchor: "west", lab(size: 7pt, fill: c.ink)[$lr(|g chevron.r)$])
  content((2.3, 2.4), anchor: "west", lab(size: 7pt, fill: c.ink)[$lr(|e chevron.r)$])
  line((0.5, 0.05), (0.5, 2.35), stroke: 0.7pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.45, 1.2), anchor: "east", lab(size: 7pt, fill: c.sub)[$ℏ omega_0$])
  line((1.4, 0.05), (1.4, 2.0), stroke: 1.0pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content((1.45, 1.0), anchor: "west", lab(size: 7pt, fill: c.orange)[$ℏ omega$])
  line((1.1, 2.0), (2.0, 2.0), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line((1.85, 2.03), (1.85, 2.37), stroke: 0.6pt + c.blue, mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.3))
  content((2.08, 2.0), anchor: "west", lab(size: 7pt, fill: c.blue)[$ℏ abs(delta)$])
})

// 図6.2：ラビ振動。上の準位にいる確率 P_e (t) = Ω²/(Ω²+δ²) sin²(√(Ω²+δ²) t/2)。横は Ωt。δ = 0（青）、δ = Ω（橙）、δ = 2Ω（緑）。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.32
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (20.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((20.5 * sx + 0.06, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$Omega t$])
  content((0, 1.15 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[$P_e (t)$])
  for (x, l) in ((calc.pi, [$pi$]), (2 * calc.pi, [$2 pi$]), (3 * calc.pi, [$3 pi$]), (4 * calc.pi, [$4 pi$]), (5 * calc.pi, [$5 pi$]), (6 * calc.pi, [$6 pi$])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub, l))
  }
  for (y, l) in ((0.5, [0.5]), (1.0, [1])) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 7pt, fill: c.sub, l))
  }
  let P(x, d) = 1 / (1 + d * d) * calc.pow(calc.sin(calc.sqrt(1 + d * d) * x / 2), 2)
  for (d, col) in ((0, c.blue), (1, c.orange), (2, c.green)) {
    line(..range(0, 241).map(i => { let x = 20 * i / 240; (x * sx, P(x, d) * sy) }), stroke: 1.0pt + col)
  }
  for (i, col, l) in ((0, c.blue, [$delta = 0$]), (1, c.orange, [$delta = Omega$]), (2, c.green, [$delta = 2 Omega$])) {
    let y = (1.0 - 0.2 * i) * sy
    line((21.3 * sx, y), (21.3 * sx + 0.35, y), stroke: 1.0pt + col)
    content((21.3 * sx + 0.42, y), anchor: "west", lab(size: 7pt, fill: col, l))
  }
})

#opener(no: 6, title: [2~準位原子と光], subtitle: [共鳴する光の中で、原子は2~つの準位を行き来する])

#goals(time: [80〜100分],
  [光と相互作用する2~つの準位の原子の係数の方程式を立て、回転波近似で、時間によらない形に直せる],
  [原子が2~つの準位のあいだを周期的に行き来する#strong[ラビ振動]を導き、離調で振れ幅がどう変わるかを説明できる],
  [$pi$パルスと$pi slash 2$パルスの意味を説明し、ラビ角振動数の大きさを光の強度から見積もれる],
)

#prereq[#box[第42巻第2・3節]（パウリ行列、磁気共鳴）、#box[第44巻第1〜3節]（時間に依存する摂動論、寿命、双極子遷移）、#box[第40巻第8節]（時間発展）、#box[第23巻第4節]（電磁波の強度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第44巻]では、弱い光による遷移を摂動論で扱い、遷移の確率が時間に比例して増えることを導きました。

けれども、レーザーのように、1~つの振動数の強い光を原子にあてると、確率はいつまでも増え続けるわけにはいきません（確率は1をこえられません）。

この節では、光と相互作用する原子を2~つの準位だけをもつ系とみなし、摂動論を使わずに解いて、原子が上の準位と下の準位のあいだを周期的に行き来すること（ラビ振動）を導きます。

その形は、#box[第42巻]の磁場の中のスピンの磁気共鳴とまったく同じです。この振る舞いは、原子時計や、原子の状態を光で操作する技術の基本です。

#recall(src: [#box[第42巻第2・3節]、#box[第44巻第1・3節]、#box[第40巻第8節]、#box[第23巻第4節]])[
  - パウリ行列（#box[第42巻第2節]）：長さ1のベクトル$bold(m)$について、$(bold(m) dot bold(sigma))^2 = I$です。
  - 磁気共鳴（#box[第42巻第3節]）：強い磁場の中のスピンに、角振動数$omega$で回る弱い磁場を加えると、回る座標系のハミルトニアンは、時間によらない
    $ hat(H)' = (omega_0 - omega) hat(S)_z + omega_1 hat(S)_x $
    になります。はじめ上向きのスピンが下向きに見つかる確率は
    $ omega_1^2 / ((omega_0 - omega)^2 + omega_1^2) sin^2 (Omega' t) / 2, quad Omega' = sqrt((omega_0 - omega)^2 + omega_1^2) $
    でした（#box[第42巻]では、この$Omega'$を$Omega$と書きました。この節の$Omega$は、$omega_1$にあたる別の量です）。
  - 時間に依存する摂動論（#box[第44巻第1節]）：$|psi(t) chevron.r = sum_n c_n (t) ee^(-ii E_n t slash ℏ) |n chevron.r$と書くと、係数は$ii ℏ dot(c)_f = sum_n chevron.l f|hat(V)(t)|n chevron.r ee^(ii omega_(f n) t) c_n$（$omega_(f n) = (E_f - E_n) slash ℏ$）を満たします。
  - 双極子遷移（#box[第44巻第3節]）：光の電場$bold(E) = E_0 bold(epsilon) cos omega t$の中の原子の摂動は、双極子の近似で$hat(V)(t) = -hat(bold(d)) dot bold(E)$（$hat(bold(d)) = -e hat(bold(r))$）です。
  - 時間発展（#box[第40巻第8節]）：時間によらないハミルトニアン$hat(H)$では、状態は$ee^(-ii hat(H) t slash ℏ)$で時間とともに変わります。
  - 電磁波の強度（#box[第23巻第4節]）：電場の振幅が$E_0$の平面電磁波が、単位の面積を単位の時間に運ぶエネルギーの平均は$I = c epsilon_0 E_0^2 slash 2$です。
]

#part[2~準位原子の方程式]

#step(1, [2~つの準位だけを残す])[
  原子の下の準位を$lr(|g chevron.r)$#h(1.2pt)、上の準位を$lr(|e chevron.r)$#h(1.2pt)、間隔を$ℏ omega_0 = E_e - E_g$とします（図6.1）。光の角振動数$omega$が$omega_0$に近く、ほかの準位への遷移とは振動数が大きく違うなら、その2~つの準位だけを考えれば十分です。状態を
  $ |psi(t) chevron.r = c_g (t) ee^(-ii E_g t slash ℏ) lr(|g chevron.r) + c_e (t) ee^(-ii E_e t slash ℏ) lr(|e chevron.r) $
  と書きます。#h(1.2pt)$lr(|g chevron.r)$と$lr(|e chevron.r)$がそれぞれ決まったパリティをもてば、$hat(bold(d))$は反転で符号を変えるので、$chevron.l g|hat(bold(d))|g chevron.r = chevron.l e|hat(bold(d))|e chevron.r = bold(0)$です（#box[第44巻]の選択則。$chevron.l e|hat(bold(d))|g chevron.r$が0でないのは、2~つのパリティが違うときです）。
]

#zu("6.1", fig61, [2~準位原子と光。下の準位$lr(|g chevron.r)$と上の準位$lr(|e chevron.r)$の間隔は$ℏ omega_0$。光の角振動数$omega$と$omega_0$の差$delta = omega - omega_0$を離調と呼ぶ（図は$delta < 0$）。])

#step(2, [係数の方程式])[
  $cos omega t = (ee^(ii omega t) + ee^(-ii omega t)) slash 2$と書き、$ℏ Omega = -E_0 bold(epsilon) dot bold(d)_(e g)$とおきます（$bold(d)_(e g) = chevron.l e|hat(bold(d))|g chevron.r$。2~つの状態の位相を選べば、$Omega$は正の実数にできます）。思い出そうの式に入れると
  $ ii dot(c)_e = Omega / 2 (ee^(ii (omega_0 - omega) t) + ee^(ii (omega_0 + omega) t)) c_g, quad ii dot(c)_g = Omega / 2 (ee^(-ii (omega_0 - omega) t) + ee^(-ii (omega_0 + omega) t)) c_e $
  です。準位を2~つにしぼったことと双極子の近似のほかは、近似していません。
]

#step(3, [速く振動する項を落とす（回転波近似）])[
  $omega approx omega_0$では、$ee^(plus.minus ii (omega_0 - omega) t)$はゆっくり変わりますが、$ee^(plus.minus ii (omega_0 + omega) t)$は約$2 omega_0$の角振動数で速く振動します。$Omega$が$omega_0$よりずっと小さければ、$c_e$と$c_g$がほとんど変わらないうちに、速い項は正と負を何度もくり返して平均が0になります。

  そこで速い項を落とします。これを回転波近似（rotating-wave approximation）と呼びます。

  離調（detuning）を$delta = omega - omega_0$とすると
  $ ii dot(c)_e = Omega / 2 ee^(-ii delta t) c_g, quad ii dot(c)_g = Omega / 2 ee^(ii delta t) c_e $
  です。この$delta$は、光の振動数から原子の振動数を引いた差で、#box[第42巻]・#box[第44巻]の$omega_0 - omega$とは符号が逆です（$delta < 0$が、光の振動数が低い「赤い側」です）。
]

#step(4, [時間によらない形に直す])[
  $tilde(c)_e = c_e ee^(ii delta t slash 2)$、$tilde(c)_g = c_g ee^(-ii delta t slash 2)$とおくと、#h(1.2pt)$abs(tilde(c)_e) = abs(c_e)$#h(1.2pt)、#h(1.2pt)$abs(tilde(c)_g) = abs(c_g)$で、積の微分から
  $ ii dot(tilde(c))_e = -delta / 2 tilde(c)_e + Omega / 2 tilde(c)_g, quad ii dot(tilde(c))_g = Omega / 2 tilde(c)_e + delta / 2 tilde(c)_g $
  です。$(tilde(c)_e, tilde(c)_g)$を縦に並べると、係数は時間によらない行列
  $ ii upright(d) / (upright(d) t) mat(tilde(c)_e; tilde(c)_g) = 1 / 2 mat(-delta, Omega; Omega, delta) mat(tilde(c)_e; tilde(c)_g) $
  で、$ℏ$をかけたものが、光といっしょに回る座標系でのハミルトニアンです。#box[第42巻]の$(omega_0 - omega) hat(S)_z + omega_1 hat(S)_x$と同じ形で、#h(1.2pt)$lr(|e chevron.r)$を上向き、$omega_1$を$Omega$、$omega_0 - omega$を$-delta$にかえたものです。
]

#part[ラビ振動]

#step(5, [上の準位にいる確率])[
  行列は$(Omega' slash 2)(bold(m) dot bold(sigma))$（$Omega' = sqrt(Omega^2 + delta^2)$、$bold(m) = (Omega, 0, -delta) slash Omega'$）の形です。$(bold(m) dot bold(sigma))^2 = I$なので、指数関数の級数を偶数の項と奇数の項に分けると、#box[第42巻]と同じく
  $ exp(-ii t / 2 Omega' bold(m) dot bold(sigma)) = cos (Omega' t) / 2 I - ii sin (Omega' t) / 2 bold(m) dot bold(sigma) $
  です。はじめに下の準位にあった（$tilde(c)_g = 1$、$tilde(c)_e = 0$）とすると
  $ tilde(c)_e (t) = -ii Omega / (Omega') sin (Omega' t) / 2 $
  なので
  $ P_e (t) = abs(c_e (t))^2 = Omega^2 / (Omega^2 + delta^2) sin^2 (sqrt(Omega^2 + delta^2) thin t) / 2 $
  です（図6.2）。
]

#definition(title: [定義　ラビ振動])[
  共鳴に近い振動数の光（電磁波）の中で、2~準位の系が、下の準位と上の準位のあいだを周期的に行き来することを、#strong[ラビ振動]（Rabi oscillation）と呼びます。

  $Omega = abs(E_0 bold(epsilon) dot bold(d)_(e g)) slash ℏ$をラビ角振動数（Rabi frequency）と呼び、共鳴（$delta = 0$）では、上の準位にいる確率は$sin^2 (Omega t slash 2)$です。
]

#zu("6.2", fig62, [ラビ振動。はじめ下の準位にあった原子が、上の準位に見つかる確率。共鳴（$delta = 0$、青）では、$Omega t = pi$で確実に上の準位にある。離調があると（$delta = Omega$、$2 Omega$）、振れ幅は$Omega^2 slash (Omega^2 + delta^2)$に下がり、行き来は速くなる。])

#readeq[
  - #strong[共鳴]：$delta = 0$では$P_e = sin^2 (Omega t slash 2)$で、時間$pi slash Omega$でちょうど上の準位に移り、$2 pi slash Omega$でもとにもどります。
  - #strong[離調]：$abs(delta)$が大きいほど、振れ幅は$Omega^2 slash (Omega^2 + delta^2)$に下がります。振れ幅が半分になるのは$abs(delta) = Omega$のときで、共鳴の幅は$Omega$で決まります。
  - #strong[摂動論との関係]：$t$が小さいと$P_e approx (Omega t slash 2)^2$で、#box[第44巻]の1#sym.wj;次の摂動の結果$abs(W_(e g))^2 t^2 slash ℏ^2$（$hat(V)(t) = hat(W) ee^(-ii omega t) + hat(W)^dagger ee^(ii omega t)$の$W_(e g) = chevron.l e|hat(W)|g chevron.r$で、#h(1.2pt)$abs(W_(e g)) = ℏ Omega slash 2$）と同じです（確認問題6.3）。摂動論は、$P_e$が小さいうちだけ使えます。
]

#step(6, [$pi$パルスと$pi slash 2$パルス])[
  共鳴の光を、時間$T$だけあてて切ります。$Omega T = pi$にすると、下の準位の原子は確実に上の準位へ移り、上の準位の原子は下へ移ります（$pi$パルス）。

  $Omega T = pi slash 2$にすると、下の準位の原子は、2~つの準位を同じ割合で重ね合わせた状態になります（$pi slash 2$パルス、確認問題6.3）。

  光の強度とあてる時間で、2~準位の状態を思いどおりに動かせます。
]

#example("read-9",split:false,title: [レーザー光のラビ角振動数])[
  強度が$I = 1.0$~W/cm#super[2]#h(3pt)$= 1.0 times 10^4$~#box[W/m]#super[2]のレーザー光をあてます。

  電場の振幅は、$I = c epsilon_0 E_0^2 slash 2$から
  $ E_0 = sqrt((2 I) / (epsilon_0 c)) = sqrt((2 times 1.0 times 10^4) / (8.854 times 10^(-12) times 2.998 times 10^8)) "V/m" med approx 2.7 times 10^3 "V/m" $
  です。双極子の行列要素の大きさを$e a_0 approx 8.5 times 10^(-30)$~C·mとすると
  $ Omega = (e a_0 E_0) / ℏ approx (8.5 times 10^(-30) times 2.7 times 10^3) / (1.055 times 10^(-34)) space "s"^(-1) med approx 2.2 times 10^8 space "s"^(-1) $
  で、$Omega slash (2 pi) approx 35$~MHz、$pi$パルスの長さは$pi slash Omega approx 14$~nsです。可視光の$omega_0$（$10^(15)$~s#super[−1]の程度）よりずっと小さいので、回転波近似がよく成り立ちます。

  ただし、上の準位の寿命（ナトリウムの3pで約16~ns）と同じ程度の時間なので、実際の行き来は自然放出で乱され、だんだん弱まります（#box[第7・9節]）。
]

#stuck[
  #qa(
    [光のエネルギーは$ℏ omega$ずつなのに、なぜ原子は、上と下の準位の重ね合わせという「途中の」状態をとれるのですか。],
    [重ね合わせの状態は、エネルギーを測ると、$E_g$か$E_e$のどちらかの値が、#h(1.2pt)$abs(c_g)^2$と$abs(c_e)^2$の確率で出る状態です。「エネルギーが途中の値」の状態ではありません。この節では、光を古典的な波として扱っていますが、光も量子として扱うと、原子が上の準位に移る分だけ、光子が1~つ減る状態との重ね合わせになります（#box[第11節]）。],
  )
  #qa(
    [回転波近似で落とした項は、本当に無視できるのですか。],
    [$Omega slash omega_0$の程度の小さな効果は残ります。たとえば、準位がわずかにずれます（ブロッホ-ジーゲルトのずれ）。可視光と、ふつうのレーザーの強度では$Omega slash omega_0$は$10^(-7)$ほどなので、無視できます。],
  )
]

#misread[
  「強い光をあて続けるほど、上の準位の原子が増えていく」というのは誤りです。共鳴の光でも、上の準位にいる確率は$sin^2 (Omega t slash 2)$で増えたり減ったりします。

  光の中では、上の準位の原子が、光に誘われて下へもどる誘導放出も同じ強さで起きるからです。2~つの準位だけで、1~つの状態あたりの原子の数を、上の準位で下より多い状態に保ち続けることはできません（#box[第8節]）。
]

#summary[2~準位原子は、共鳴光を当てるとラビ角振動数$Omega$で2つの準位を行き来します。離調があると振動の角振動数は$sqrt(Omega^2+delta^2)$になります。\ 上にいる確率は$Omega^2 slash (Omega^2 + delta^2) times sin^2 (sqrt(Omega^2 + delta^2) thin t slash 2)$です。]

#exercise("E6-0", [パルスの途中で光を弱める],kind:[例題])[
下の準位にある原子に共鳴光を当てます。一定の強度なら80~nsで初めて上の準位に移る確率が1になります。

最初の20~nsのあとに強度を4分の1に落とし、位相は保ちます。緩和を無視すると、あと何ナノ秒で初めて確率が1になりますか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  2~準位原子の方程式を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ2の式で、回転波近似で落とす項と、その近似がよく成り立つ条件を答えなさい。また、ステップ3の式から、ステップ4の$tilde(c)_e$、$tilde(c)_g$の式を導きなさい。],
    [(2)　ステップ4の式から、#h(1.2pt)$abs(tilde(c)_e)^2 + abs(tilde(c)_g)^2$が時間によらないことを示しなさい。],
    [(3)　ステップ4の行列の固有値を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  ラビ振動の大きさを見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　強度1.0~W/cm#super[2]で$Omega approx 2.21 times 10^8$~s#super[−1]となる光を、強度100~W/cm#super[2]にすると、$Omega$と$pi$パルスの長さはそれぞれ何倍になりますか。],
    [(2)　変更前の強度で、上の準位にいる確率のいちばん大きな値が$1 slash 2$になる離調$abs(delta) slash (2 pi)$を求めなさい。そのとき、最初に最大になるまでの時間はいくらですか。],
    [(3)　ラビ振動が見えるためには、$Omega$が、上の準位の寿命の逆数よりずっと大きいことが必要です。寿命16~nsの準位で、$Omega$を寿命の逆数の10~倍にするには、強度をいくらにすればよいですか（行列要素は変わりません）。],
  )
]

#exercise("s6.3", [6.3])[
  パルスと摂動論を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　共鳴で、はじめ下の準位にあった原子の$tilde(c)_e (t)$、$tilde(c)_g (t)$をステップ5の式から求め、$pi slash 2$パルスのあと、#h(1.2pt)$abs(c_e)^2$と$abs(c_g)^2$がどちらも$1 slash 2$になることを示しなさい。],
    [(2)　共鳴で、$t$が小さいとき$P_e approx (Omega t slash 2)^2$であることを示し、#box[第44巻]の1#sym.wj;次の摂動の結果$abs(W_(e g))^2 t^2 slash ℏ^2$（$W_(e g) = -E_0 bold(epsilon) dot bold(d)_(e g) slash 2$）と一致することを確かめなさい。],
    [(3)　$abs(delta) >> Omega$のとき、ほとんど下の準位にある固有状態のエネルギーが、光がないとき（回る座標系で$ℏ delta slash 2$）より$ℏ Omega^2 slash (4 delta)$だけずれることを示しなさい。$delta < 0$（赤い側）では、上と下のどちらにずれますか。],
  )
]

#deepdive[
  ラビは1937~年に、振動する磁場の中のスピンが向きを変える確率（この節の式と同じ形）を求め、翌年、原子や分子のビームでその共鳴を使って、原子核の磁気モーメントを精密に測りました（1944~年のノーベル賞）。

  光と原子でラビ振動がはっきり見えるようになったのは、レーザーが登場してからです。確認問題6.3(3)の準位のずれ（光によるシュタルク効果）は、光の強度に比例し、赤い側の光では下の準位が下がるので、原子は光の強いところへ引き寄せられます。

  強く絞ったレーザー光で、原子や小さな粒子をつかむ光ピンセット（2018~年のノーベル賞）や、原子を格子の形に並べる光格子は、このしくみを使っています。

  $pi$パルスや$pi slash 2$パルスで2~準位の状態を動かす方法は、量子コンピュータの量子ビットの操作にも使われます（#box[第62巻第1節]「量子ビット」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([係数の方程式を立て、回転波近似で時間によらない形に直せる], [ステップ1〜4、図6.1、手が止まりやすいところ、確認問題6.1]),
  ([ラビ振動を導き、離調で振れ幅がどう変わるかを説明できる], [ステップ5、定義（ラビ振動）、図6.2、式を読む、よくある誤解、確認問題6.2(2)・6.3(2)(3)]),
  ([$pi$パルスと$pi slash 2$パルスを説明し、ラビ角振動数を見積もれる], [ステップ6、#study-ref("read-9")[解説例「レーザー光のラビ角振動数」]、確認問題6.2(1)(3)・6.3(1)]),
)

#nextsec([第7節　アインシュタイン係数])[
  いろいろな振動数をふくむ光の中では、行き来は見えず、遷移が一定の速さで起きます。吸収・誘導放出・自然放出の速さの関係を、熱平衡とプランクの放射の式から導きます。
]
]
