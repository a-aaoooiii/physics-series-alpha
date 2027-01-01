#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：共鳴の近くの屈折率と吸収（薄い気体、1つの共鳴）。横軸は x = (ω − ω0)/(γ/2)（−6〜6）、
// n − 1 = −x/(x² + 1)（青）、κ = 1/(x² + 1)（橙）。縦軸の単位は ωp²/(2ω0γ)。中央の幅 γ が吸収の強いところ。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 1.4
  // 共鳴の幅（先に塗る）
  rect((-1 * sx, -0.88 * sy), (1 * sx, 1.1 * sy), fill: c.orange-l, stroke: none)
  line((-6.3 * sx, 0), (6.6 * sx, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((6.7 * sx, 0), anchor: "west", lab(size: 8pt)[$omega$])
  line((-6.3 * sx, -0.75 * sy), (-6.3 * sx, 1.15 * sy), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, -0.06), (0, 0.06), stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.08, -0.1), anchor: "north-east", lab(size: 8pt)[$omega_0$])
  fplot(x => -x / (x * x + 1), -6, 6, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.0pt))
  fplot(x => 1 / (x * x + 1), -6, 6, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((-2.2 * sx, 0.55 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$n - 1$])
  content((1.3 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$kappa$])
  content((-4.6 * sx, -0.35 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[正常分散])
  content((4.6 * sx, -0.35 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[正常分散])
  content((0, -0.62 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[異常分散])
})

#opener(no: 6, title: [分散と吸収], subtitle: [ばねにつながれた電子の模型で、色による屈折率の違いと吸収を説明する])

#goals(time: [80〜100分],
  [原子の中の電子を、ばねにつながれて抵抗を受ける粒子とみる#strong[ローレンツ模型]で、光の電場による強制振動から分極を求め、#strong[複素誘電率] $epsilon_"r" (omega)$ を導ける],
  [複素屈折率の実部と虚部が、それぞれ波の位相の進み方と振幅の減り方（吸収）を表すことを説明し、強度が $1 \/ ee$ になる距離を求められる],
  [共鳴から離れた振動数で、屈折率が振動数とともに増えること（#strong[光の分散]のうちの正常分散）を示し、プリズムで光が色に分かれることと、水の光に対する比誘電率が小さいことを説明できる],
)

#prereq[第3巻第7・9節（複素表示、強制振動と共鳴）、第5節（屈折率、誘電体中の電磁波）、第22巻第1・3節（分極率、分極、電気感受率）、第2巻第1・7節（1次の近似、オイラーの公式）、第11巻第4節（位相速度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

プリズムに白い光を通すと、虹の色に分かれます。ガラスの屈折率が色（振動数）によって少しずつ違い、青い光のほうが大きく曲がるからです。

また、第5節で、水の比誘電率は、時間によらない場では 80 なのに、光の振動数では屈折率 1.33 の2乗の 1.77 しかないことを見ました。

この節では、原子の中の電子の運動の簡単な模型から、比誘電率が振動数によって変わるようすを求めます。同じ模型が、物質が光を吸収するしくみも説明します。

#recall(src: [第3巻第7・9節、第5節、第22巻第1・3節、第2巻第1・7節、第11巻第4節])[
  - 強制振動（第3巻第9節）：$dot.double(x) + gamma dot(x) + omega_0^2 x = f_0 cos omega t$ の、時間がたったあとの解は $x = op("Re")[A ee^(-ii omega t)]$、$A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$ です。抵抗が弱いと振幅 $abs(A)$ は $omega approx omega_0$ で大きくなり（共鳴）、位相の遅れは、$omega$ とともに0から $pi$ に近づきます。$omega=omega_0$ では $pi \/ 2$ です。複素表示では、時刻での微分は $-ii omega$ をかけることです。
  - 分極（第22巻第1・3節）：電場 $bold(E)$ の中の原子の双極子モーメントを $bold(p) = alpha bold(E)$（$alpha$ は分極率）、1 m³ あたりの原子の数を $N$ とすると、分極は $bold(P) = N bold(p)$ です。$bold(P) = epsilon_0 chi_"e" bold(E)$ の $chi_"e"$ が電気感受率、$epsilon_"r" = 1 + chi_"e"$ が比誘電率です。一様な球の電子雲の模型では、ずれ $d$ の電子雲を引きもどす力が $d$ に比例しました。
  - 誘電体中の電磁波（第5節）：屈折率は $n = sqrt(epsilon_"r")$（$mu_"r" = 1$）で、物質の中の平面電磁波は $ee^(ii (n k_0 z - omega t))$（$k_0 = omega \/ c$）の形です。
  - 1次の近似とオイラーの公式（第2巻第1・7節）：小さな $x$ で $sqrt(1 + x) approx 1 + x \/ 2$ です。$ee^(ii theta) = cos theta + ii sin theta$ です。
  - 位相速度（第11巻第4節）：正弦波の位相が同じ点（山の目印）が進む速さ $omega \/ k$ です。エネルギーや信号が伝わる速さとは限りません。
]

#part[ローレンツ模型]

#block(breakable:false)[
#step(1, [電子をばねにつながれた粒子とみる])[
  第22巻第1節の一様な球の電子雲の模型では、原子の中の電子が原子核から $x$ だけずれると、ずれに比例する力で引きもどされました。

  電子の質量を $m$ として、この力を $-m omega_0^2 x$ と書きます。$omega_0$ は、抵抗がないときに電子をはなすと振動する角振動数です。

  水素原子の大きさ $a = 0.53 times 10^(-10)$~m の模型では、$m omega_0^2 = e^2 \/ (4 pi epsilon_0 a^3)$ から $omega_0 approx 4 times 10^16$~rad/s で、これに対応する波長 $2 pi c \/ omega_0$ は約 50 nm、紫外線の領域です。

  振動する電子は、電磁波を出したり、まわりの原子とぶつかったりしてエネルギーを失います。これを、速度に比例する抵抗 $-m gamma dot(x)$ で表します。

  光の電場 $E(t)$（波長は原子よりずっと長いので、原子の中では一様）を受けると、電子（電荷 $-e$）の運動方程式は
  $ m dot.double(x) = -m omega_0^2 x - m gamma dot(x) - e E(t) $
  です。光の磁場からの力は、電子の速さを $v$ として電場からの力の $v \/ c$ 倍ほどしかないので、無視しました。
]
]

#definition(title: [定義　ローレンツ模型])[
  物質の中の電子を、角振動数 $omega_0$ のばねにつながれ、速度に比例する抵抗（係数 $gamma$）を受ける粒子とみて、電場の中の運動方程式
  $ dot.double(x) + gamma dot(x) + omega_0^2 x = -e / m E(t) $
  で表す模型を、#strong[ローレンツ模型]（Lorentz model）と呼びます。
]

#block(breakable:false)[
#step(2, [強制振動として解く])[
  光の電場を $E(t) = op("Re")[tilde(E) ee^(-ii omega t)]$（$tilde(E)$ は複素振幅）とします。運動方程式は、第3巻第9節の強制振動で、$f_0$ を $-(e \/ m) tilde(E)$ に置きかえた形です。ずれの複素振幅は
  $ tilde(x) = (-(e \/ m) tilde(E)) / (omega_0^2 - omega^2 - ii gamma omega) $
  です。双極子モーメント $p = -e x$ の複素振幅は
  $ tilde(p) = -e tilde(x) = (e^2 \/ m) / (omega_0^2 - omega^2 - ii gamma omega) tilde(E) $
  です。$omega -> 0$ では $e^2 tilde(E) \/ (m omega_0^2)$ で、$m omega_0^2 = e^2 \/ (4 pi epsilon_0 a^3)$ を入れると、第22巻第1節の分極率 $4 pi epsilon_0 a^3$ に戻ります。
]
]

#step(3, [複素誘電率])[
  1 m³ あたり $N$ 個の電子（原子1個に電子1個なら、$N$ は原子の数と同じ）がこのように振動するとし、原子がまばらで、それぞれの電子が感じる電場は $E$ そのものとします。

  分極の複素振幅は $N tilde(p)$ なので、電気感受率と比誘電率は
  $ chi_"e" = (N tilde(p)) / (epsilon_0 tilde(E)) = omega_"p"^2 / (omega_0^2 - omega^2 - ii gamma omega), quad epsilon_"r" (omega) = 1 + omega_"p"^2 / (omega_0^2 - omega^2 - ii gamma omega) $
  です。ここで $omega_"p"^2 = N e^2 \/ (epsilon_0 m)$ とおきました（$omega_"p"$ は角振動数の単位をもつ定数です）。
]

#definition(title: [定義　複素誘電率])[
  角振動数 $omega$ で振動する場の複素振幅のあいだに、$tilde(D) = epsilon_0 epsilon_"r" (omega) tilde(E)$ の関係があるとき、複素数の $epsilon_"r" (omega)$ を#strong[複素誘電率]（complex permittivity）と呼びます（正確には、複素比誘電率です）。
]

#readeq[
  - #strong[意味]：分極を決めるのは $chi_"e"=epsilon_"r"-1$ です。その実部は電場と同位相か逆位相の成分を、虚部は電場から位相が $pi \/ 2$ 遅れた成分を表します。
  - #strong[符号]：分母を実数にすると、虚部は $omega_"p"^2 gamma omega \/ ((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$ で、正です。虚部が正のとき、分極電流 $partial bold(P) \/ partial t$ が電場と同じ向きの成分をもち、電場は電子に正の仕事をして、エネルギーが物質に吸収されます。
  - #strong[単位]：$omega_"p"^2 = N e^2 \/ (epsilon_0 m)$ の単位は、$"m"^(-3) space "C"^2 \/ ("C"^2 space "N"^(-1) space "m"^(-2) "kg") = "N/(m·kg)" = "s"^(-2)$ で、角振動数の2乗です。
  - #strong[確かめ]：$omega -> 0$ では、時間によらない場の比誘電率 $1 + omega_"p"^2 \/ omega_0^2$ に戻ります。$omega -> infinity$ では $epsilon_"r" -> 1$ で、電子が速い振動についていけず、物質は真空と同じになります。
]

#part[複素屈折率と吸収]

#block(breakable:false)[
#step(4, [屈折率の虚部は、振幅の減衰])[
  第5節の波動方程式は、角振動数 $omega$ の1つの成分について、$epsilon_"r"$ を $epsilon_"r" (omega)$ に置きかえれば、そのまま成り立ちます。

  平面電磁波 $ee^(ii (k z - omega t))$ を入れると $k^2 = epsilon_"r" (omega) omega^2 \/ c^2$ です。$epsilon_"r"$ が複素数なので、$k = tilde(n) k_0$ も複素数で
  $ tilde(n) = sqrt(epsilon_"r" (omega)) = n + ii kappa quad (kappa >= 0) $
  とおきます。$tilde(n)$ を#strong[複素屈折率]（complex refractive index）と呼びます。すると
  $ ee^(ii (tilde(n) k_0 z - omega t)) = ee^(-kappa k_0 z) ee^(ii (n k_0 z - omega t)) $
  です。$n>0$ なら位相速度は $c \/ n$ です。$kappa>0$ なら振幅は距離 $z$ とともに $ee^(-kappa k_0 z)$ 倍に減ります。

  物質の奥へ進む波の強度は振幅の2乗に比例するので、$ee^(-2 kappa k_0 z)$ で減り、$1 \/ ee$ になる距離は
  $ L = 1 / (2 kappa k_0) = lambda_0 / (4 pi kappa) $
  です。$lambda_0$ は真空波長です。抵抗があると、進む波は物質にエネルギーを渡します。抵抗がなくても振幅が奥ほど小さくなる例を確認問題6.3で扱います。
]
]

#part[光の分散]

#step(5, [共鳴から離れたところ])[
  薄い気体のように $abs(chi_"e")$ が1よりずっと小さいとき、1次の近似 $sqrt(1 + chi) approx 1 + chi \/ 2$ から
  $ n - 1 approx 1 / 2 op("Re") chi_"e", quad kappa approx 1 / 2 op("Im") chi_"e" $
  です。$omega$ が $omega_0$ から $gamma$ よりずっと離れているときは、分母の $ii gamma omega$ を無視できて
  $ n - 1 approx omega_"p"^2 / (2 (omega_0^2 - omega^2)), quad kappa approx 0 $
  です。$omega < omega_0$ では、$omega$ が $omega_0$ に近づくほど $n - 1$ は大きくなります。共鳴が紫外線の領域にある物質では、目に見える光の範囲で、振動数の高い（青い）光ほど屈折率が大きくなります。
]

#step(6, [共鳴の近く])[
  $omega$ が $omega_0$ に近いとき、$omega_0^2 - omega^2 = (omega_0 + omega)(omega_0 - omega) approx 2 omega_0 (omega_0 - omega)$、$gamma omega approx gamma omega_0$ とおけるので
  $ chi_"e" approx omega_"p"^2 / (2 omega_0) times 1 / (omega_0 - omega - ii gamma \/ 2) = omega_"p"^2 / (2 omega_0) times (omega_0 - omega + ii gamma \/ 2) / ((omega_0 - omega)^2 + gamma^2 \/ 4) $
  です。この近似では $kappa$ は $omega=omega_0$ で最大になり、最大値の半分になる2点の間隔は $gamma$ です。

  この範囲で物質は光を強く吸収し、$n - 1$ は $omega$ とともに減ります（図6.1）。
]

#definition(title: [定義　光の分散])[
  屈折率が光の振動数（波長）によって変わることを、#strong[光の分散]（dispersion）と呼びます。

  屈折率が振動数とともに増えることを正常分散（normal dispersion）、減ることを異常分散（anomalous dispersion）と呼びます。
]

#zu("6.1", fig61, [1つの共鳴をもつ薄い気体の、共鳴の近くの $n - 1$（青）と $kappa$（橙の破線）。縦軸は2つとも同じ目盛り。色をつけた幅 $gamma$ の範囲で、光は強く吸収され、屈折率は振動数とともに減る（異常分散）。その外では、屈折率は振動数とともに増える（正常分散）。])

#example("read-13",split:false,title: [ガラスのプリズム])[
  ガラスの屈折率を、紫外線の波長 $lambda_"r"$ に共鳴が1つある模型で表します。ガラスは密なので、電気感受率は小さくなく、電子が感じる電場も $E$ と違いますが、その局所電場（第22巻第4節の深追い注意）を入れても、共鳴の位置がずれるだけで式の形は同じです。

  目に見える光では $gamma$ を無視して、$n^2 = 1 + omega_"p"^2 \/ (omega_0^2 - omega^2)$ を使います。$omega = 2 pi c \/ lambda$ なので、$omega_0^2 - omega^2$ は $1 \/ lambda_"r"^2 - 1 \/ lambda^2$ に比例し、$C$ を定数として
  $ n^2 - 1 = C / (1 \/ lambda_"r"^2 - 1 \/ lambda^2) $
  と書けます。$lambda_"r" = 100$~nm とし、波長を nm で測り、$n(589) = 1.50$ から決めると
  $ C = (1.50^2 - 1)(1 / 100^2 - 1 / 589^2) approx 1.25 times 9.71 times 10^(-5) approx 1.214 times 10^(-4) $
  です。これを使うと
  $ n(400 "nm") approx 1.515, quad n(700 "nm") approx 1.496 $
  です。屈折率は、紫の側で赤の側より 0.02 ほど大きく、プリズムを通ると、紫の光がいちばん大きく曲がります。
]

#step(7, [水の比誘電率はなぜ光で小さいか])[
  ローレンツ模型の $epsilon_"r"$ は、$omega$ が $omega_0$ よりずっと大きくなると1に近づきます。応答の速さが追いつかない振動数では、その応答はほとんど現れなくなるのです。

  水では、分子の向きがそろう応答が、マイクロ波の振動数（$10^10$~Hz ほど）までしか追いつけません。

  光の振動数（$10^15$~Hz ほど）では、この応答はなくなり、紫外線に共鳴をもつ電子の応答だけが残って、$epsilon_"r" approx 1.77$ になります。
]

#misread[
  「屈折率が1より小さいところでは、光が真空の光速より速く伝わるので、相対論に反する」は誤りです。

  $omega > omega_0$ では $n < 1$ になることがあり、たとえば X 線では、ガラスの屈折率は1よりわずかに小さくなります。

  このとき位相速度 $c \/ n$ は $c$ より大きくなりますが、位相速度は山の目印が進む速さで、信号やエネルギーが伝わる速さではありません（第11巻第4節）。
]

#stuck[
  #qa(
    [抵抗の係数 $gamma$ は、何を表しているのですか。],
    [電子の運動を弱める抵抗の強さを表します。電子は周囲の原子との衝突や電磁波の放出によってエネルギーを失います。ほかの向きに電磁波を出す場合、進む光が弱くなっても、その分が熱になるとは限りません。$gamma>0$ なら共鳴での振幅は有限です。抵抗がないと、共鳴では一定の振幅で振動する解がありません。],
  )
]

#summary[ローレンツ模型では $epsilon_"r" = 1 + omega_"p"^2 \/ (omega_0^2 - omega^2 - ii gamma omega)$ です。\ 屈折率の虚部は振幅の減衰を表し、共鳴から離れると屈折率は振動数とともに増えます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  0 ℃、1気圧のアルゴンの気体には、1 m³ あたり $2.7 times 10^25$ 個の原子があり、分極率は $alpha \/ (4 pi epsilon_0) = 1.64 times 10^(-30)$~$"m"^3$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　共鳴から離れた振動数で、$n - 1 approx chi_"e" \/ 2$ を使い、$n - 1$ を見積もりなさい。分極率は光の振動数でも同じとします。],
    [(2)　測った値（波長 589 nm で $n - 1 = 2.8 times 10^(-4)$）と比べなさい。],
    [(3)　アルゴンの共鳴は紫外線の領域にあります。真空波長 400 nm での $n-1$ は 589 nm での値より大きくなりますか。],
  )
]

#exercise("s6.2", [6.2])[
  真空の中で波長 600 nm の光が、ある色ガラスに垂直に入ります。この光に対する、ガラスの複素屈折率の虚部は $kappa = 1.0 times 10^(-5)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　強度が $1 \/ ee$ になる距離を求めなさい。],
    [(2)　厚さ $1.0$~cm の板を通ったあと、強度ははじめの何倍ですか（板の面での反射は考えません）。],
  )
]

#exercise("s6.3", [6.3])[
  自由に動く電子が一様に分布する電離層を考えます。$omega_0=gamma=0$、比透磁率は1です。真空から平らな境目に垂直に $+z$ 向きの電波を当てます。電場は $x$ 成分だけで、時間因子は $ee^(-ii omega t)$ です。層は十分厚いとします。$e=1.60 times 10^(-19)$~C、$m=9.11 times 10^(-31)$~kg、$epsilon_0=8.85 times 10^(-12)$~F/m とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　比誘電率を $omega$ と $omega_"p"$ で表しなさい。],
    [(2)　$omega < omega_"p"$ では、物質の中の波の振幅が、境目から奥へ行くほど指数関数で減ることを示しなさい。],
    [(3)　電離層の電子が 1 m³ あたり $1.0 times 10^12$ 個のとき、$omega_"p" \/ (2 pi)$ を求めなさい。1 MHz の AM 放送と 80 MHz の FM 放送の電波は、それぞれ電離層の中を進めますか。],
  )
]

#deepdive[
  電場をかける前に分極が現れることはない、という性質（因果律）から、複素誘電率の実部と虚部は互いに結びつき、一方がわかれば他方が決まります（クラマース-クローニッヒの関係）。

  第25巻第12節「振動とフーリエ積分」で、因果律と応答関数の極の位置を学び、この関係にも触れます。

  また、確認問題6.3 の、束縛されていない電子の集まりの角振動数 $omega_"p"$ は、第60巻第2節「プラズマ振動」で、電子の集まりが自分で振動する角振動数として現れます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ローレンツ模型で強制振動から分極を求め、複素誘電率を導ける], [ステップ1〜3、定義（2つ）、式を読む、手が止まりやすいところ、確認問題6.3]),
  ([複素屈折率の実部と虚部の意味を説明し、強度が $1 \/ ee$ になる距離を求められる], [ステップ4、確認問題6.2・6.3]),
  ([正常分散を示し、プリズムと水の比誘電率を説明できる], [ステップ5〜7、定義、図6.1、#study-ref("read-13")[解説例「ガラスのプリズム」]、よくある誤解、確認問題6.1]),
)

#nextsec([第7節　光のパルス])[
  光に分散があると、振動数の少しずつ違う波を重ねたかたまり（パルス）は、位相速度とは違う速さで進みます。

  次の節では、物質の中の光のパルスの速さ（群速度）を、屈折率の振動数による変わり方から求めます。
]
]
