#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：強制振動の振幅（左）と位相の遅れ（右）。γ が小さいほど、ω = ω0 のまわりで鋭く大きくなる
#let amp(w, g) = 1 / calc.sqrt(calc.pow(1 - w * w, 2) + g * g * w * w)
#let lag(w, g) = { let v = calc.atan2(1 - w * w, g * w); v / 1deg }
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 0.55)
  xy-axes(x0: 0, x1: 2.2, y0: 0, y1: 5.6, sx: sx, sy: sy, xt: (1, 2), yt: (1, 5), xl: [$omega \/ omega_0$], yl: [振幅（$f_0 \/ omega_0^2$ を1）])
  for (g, col, d) in ((0.2, c.red, none), (0.5, c.blue, "dashed"), (1.0, c.green, "dotted")) {
    fplot(w => calc.min(amp(w, g), 5.6), 0, 2.2, sx: sx, sy: sy, n: 220, stroke: (paint: col, thickness: 1.2pt, dash: d))
  }
  for (i, (txt, col, d)) in (([$gamma = 0.2 omega_0$], c.red, none), ([$gamma = 0.5 omega_0$], c.blue, "dashed"), ([$gamma = omega_0$], c.green, "dotted")).enumerate() {
    let yy = (4.9 - 0.8 * i) * sy
    line((1.3 * sx, yy), (1.5 * sx, yy), stroke: (paint: col, thickness: 1.2pt, dash: d))
    content((1.54 * sx, yy), anchor: "west", lab(size: 8pt, fill: col, txt))
  }
  let ox = 5.8
  group({
    translate((ox, 0))
    let sy2 = 3.0 / 180
    xy-axes(x0: 0, x1: 2.2, y0: 0, y1: 190, sx: sx, sy: sy2, xt: (1, 2), yt: (90, 180), xl: [$omega \/ omega_0$], yl: [遅れの角 $phi$（度）])
    line((0, 90 * sy2), (sx, 90 * sy2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((sx, 0), (sx, 90 * sy2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    for (g, col, d) in ((0.2, c.red, none), (0.5, c.blue, "dashed"), (1.0, c.green, "dotted")) {
      fplot(w => lag(w, g), 0.001, 2.2, sx: sx, sy: sy2, n: 220, stroke: (paint: col, thickness: 1.2pt, dash: d))
    }
  })
})

#opener(no: 9, title: [強制振動と共鳴], subtitle: [押す振動数が合うと、振れ幅が大きくなる])

#goals(time: [70〜90分],
  [周期的な力で押されるばねの方程式が#strong[非同次方程式]で、一般解が「右辺を0にした方程式の一般解」と「1つの解」の和になることを説明できる],
  [複素表示を使って、#strong[強制振動]の振幅と位相の遅れを求められる],
  [押す角振動数が $omega_0$ に近いと振幅が大きくなる#strong[共鳴]を、振幅と位相の遅れのグラフで説明できる],
)

#prereq[第4節（一般解の組み立て）、第6節（重ね合わせの原理）、第7節（複素表示）、第8節（減衰振動）、第2巻第3節（逆三角関数）、第2巻第6節（共役な複素数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ブランコが戻ってくるたびに、同じタイミングで背中を押してみましょう。小さな力でも、振れ幅を大きくできます。

押す間隔が少しずれたらどうなるでしょうか。何回か押すうちに、ブランコの動きを妨げることもあります。

洗濯機が脱水を始めたとき、ある速さで本体が大きく揺れるのも、揺れやすい周期と外から力が加わる周期が近づくためです。

第8節では、手を離したあとの揺れを調べました。今度は、周期的に変わる力で押し続けます。

第4節で学んだ解の組み立て方と、第7節の複素表示を使いましょう。押す力の振動数を変えると、振れ幅がどう変わるかを、1つの式にまとめます。

#recall(src: [第4・6・7・8節、第2巻第3・6節])[
  - 解の組み立て（第4節）：線形の方程式では、2つの解の差は、右辺を0にした方程式の解です。そのため、一般解は「右辺を0にした方程式の一般解」と「もとの方程式の解の1つ」の和です。
  - 重ね合わせの原理（第6節）：右辺が0の線形の方程式では、解を定数倍して足したものも解です。
  - 複素表示（第7節）：振動を $x = op("Re") [A upright(e)^(-ii omega t)]$ と表し、$|A|$ が振幅、$arg A = phi$ が位相の遅れで、$x = |A| cos (omega t - phi)$ です。時刻での微分は、$A$ に $-ii omega$ をかけることです。
  - 減衰振動（第8節）：$x'' + gamma x' + omega_0^2 x = 0$ の解は、3つの場合のどれでも、時間とともに0に近づきます。
  - 逆三角関数（第2巻第3節）：$arctan y$ は、$tan x = y$ となる $-pi \/ 2 < x < pi \/ 2$ の $x$ です。
  - 共役な複素数（第2巻第6節）：$z = x + ii y$ の共役は $overline(z) = x - ii y$ で、$z overline(z) = |z|^2$ は実数です。分母と分子に分母の共役をかけると、分母が実数になります。
]

#part[非同次方程式と、解の組み立て]

#step(1, [周期的な力で押す])[
  ばね定数 $k$ のばねにつながれ、抵抗力 $-b v$ を受ける質量 $m$ の物体を、力 $F_0 cos omega t$ で押します。

  運動方程式は $m x'' = -k x - b x' + F_0 cos omega t$ で、$m$ で割ると
  $ (dif^2 x) / (dif t^2) + gamma (dif x) / (dif t) + omega_0^2 x = f_0 cos omega t $
  です（$gamma = b \/ m$、$omega_0 = sqrt(k \/ m)$、$f_0 = F_0 \/ m$）。$f_0$ は押す力の大きさを質量で割った量（単位 m/s²）で、第5節の振動数 $f$ とは別の量です。

  右辺に、$x$ を含まない時刻の関数が入りました。$omega_0$ は抵抗がないときにばねが自分で振動する角振動数（第5節）、$omega$ は押す力の角振動数で、2つは別の量です。
]

#definition(title: [定義　非同次方程式])[
  線形の微分方程式で、$x$ を含まない項（時刻だけの関数）があるものを、#strong[非同次方程式]（inhomogeneous equation）と呼びます。

  その項を0にした方程式を、もとの方程式に対応する同次方程式と呼びます。
]

#theorem(title: [非同次方程式の一般解])[
  非同次方程式の一般解は、対応する同次方程式の一般解に、非同次方程式の解を1つ足したものです。
]

理由は第4節と同じです。$x_1$、$x_2$ がどちらも非同次方程式の解なら、引き算すると右辺の $f_0 cos omega t$ が消え、差 $x_1 - x_2$ は同次方程式の解です。

同次方程式の解は第8節で求めた形に限られるので、どの解も「1つの解 $x_p$」と「同次方程式の解」の和で書けます。

同次方程式の解は、第8節で見たとおり、時間とともに0に近づきます。したがって、長い時間のあとには、初期条件によらない $x_p$ だけが残ります。はじめの揺れ方の違いは、やがて消えてしまいます。

#part[複素表示で強制振動を求める]

#step(2, [右辺も複素表示にする])[
  $f_0 cos omega t = op("Re") [f_0 upright(e)^(-ii omega t)]$ なので、複素数の値の関数 $z(t)$ についての方程式
  $ z'' + gamma z' + omega_0^2 z = f_0 upright(e)^(-ii omega t) $
  を解き、実部をとります。係数 $gamma$、$omega_0^2$ が実数なので、第7節のステップ1と同じように、$z$ の実部 $x = op("Re") z$ はもとの方程式を満たします。

  まず抵抗がある場合（$gamma>0$）を考えます。$z=A upright(e)^(-ii omega t)$ とおき、微分のたびに $-ii omega$ をかけると
  $ (-omega^2 - ii gamma omega + omega_0^2) A upright(e)^(-ii omega t) = f_0 upright(e)^(-ii omega t), quad A = f_0 / (omega_0^2 - omega^2 - ii gamma omega) $
  です。微分方程式が、$A$ についての1次方程式になりました。抵抗のない $gamma=0$ でも、$omega != omega_0$ ならこの式を使えます。$gamma=0$ で $omega=omega_0$ のときだけは分母が0になるので、#study-ref("read-13")[解説例「抵抗がないときの共鳴」]で別に扱います。
]

分母と分子に、分母の共役な複素数 $omega_0^2 - omega^2 + ii gamma omega$ をかけると
$ A = (f_0 (omega_0^2 - omega^2 + ii gamma omega)) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
です。絶対値と偏角は
$ |A| = f_0 / sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2), quad cos phi = (omega_0^2 - omega^2) / D, quad sin phi = (gamma omega) / D $
です（$D = sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$）。ここでは $gamma>0$、$omega>0$ なので $sin phi > 0$ です。$phi$ は0と $pi$ のあいだにあります。$omega=omega_0$ なら $cos phi=0$、$sin phi=1$ なので $phi=pi \/ 2$ です。それ以外のとき、$tan phi = gamma omega \/ (omega_0^2 - omega^2)$ から $phi$ を求めます。$arctan$ の値が $-pi \/ 2$ と $pi \/ 2$ のあいだにあることに気をつけて、$omega$ が $omega_0$ より小さいか大きいかで分けます。
$ phi = arctan (gamma omega) / (omega_0^2 - omega^2) quad (omega < omega_0), quad phi = pi - arctan (gamma omega) / (omega^2 - omega_0^2) quad (omega > omega_0) $
強制振動は $x_p = |A| cos (omega t - phi)$ で、押す力 $F_0 cos omega t$ より位相が $phi$ だけ遅れています。

#definition(title: [定義　強制振動])[
  抵抗があると、やがて同次方程式の解は無視できるほど小さくなります。そのあとも、押す力と同じ角振動数 $omega$ で振動が続きます。この振動 $x_p = |A| cos (omega t - phi)$ を#strong[強制振動]（forced oscillation）と呼びます。
]

#readeq[
  - #strong[意味]：物体は、自分の角振動数 $omega_0$ ではなく、押す力の角振動数 $omega$ で振動します。振幅 $|A|$ と遅れ $phi$ は、$omega$ と $omega_0$ の違いと、抵抗の強さ $gamma$ で決まります。
  - #strong[符号]：$phi$ は0から $pi$ のあいだで、変位はいつも力より遅れます。$omega < omega_0$ なら遅れは $pi \/ 2$ より小さく、$omega > omega_0$ なら大きくなります。
  - #strong[単位]：$f_0 = F_0 \/ m$ は m/s²、分母は 1/s² なので、$|A|$ の単位は m です。
  - #strong[確かめ]：$omega -> 0$（ゆっくり押す）なら $|A| -> f_0 \/ omega_0^2 = F_0 \/ k$、$phi -> 0$ で、力 $F_0$ でばねを静かに引いたときの伸びと一致します。
]

#part[共鳴]

#zu("9.1", fig91, [強制振動の振幅（左。ゆっくり押したときの振幅 $f_0 \/ omega_0^2$ を1とする）と、位相の遅れ $phi$（右）。減衰係数が $gamma = 0.2 omega_0$（赤）、$0.5 omega_0$（青の破線）、$omega_0$（緑の点線）の場合。$gamma$ が小さいほど、$omega = omega_0$ のまわりで振幅が鋭く大きくなり、遅れは $omega = omega_0$ で $90 degree$ を通って急に変わる。])

図9.1のように、$gamma$ が小さいと、押す角振動数 $omega$ が $omega_0$ に近いところで、振幅がとても大きくなります。

$omega = omega_0$ では、$|A| = f_0 \/ (gamma omega_0)$ で、ゆっくり押したときの振幅 $f_0 \/ omega_0^2$ の $omega_0 \/ gamma$ 倍です。

#definition(title: [定義　共鳴])[
  周期的な力の角振動数 $omega$ が、抵抗がないときの物体自身の角振動数 $omega_0$ に近いとき、強制振動の振幅が大きくなることを、#strong[共鳴]（resonance）と呼びます。
]

#step(3, [振幅がいちばん大きくなるところ])[
  $|A|$ がいちばん大きくなるのは、分母の根号の中 $(omega_0^2 - omega^2)^2 + gamma^2 omega^2$ がいちばん小さくなるときです。$u = omega^2$ とおくと、これは $(u - omega_0^2)^2 + gamma^2 u$ で、$u$ について微分すると $2 (u - omega_0^2) + gamma^2$ です。

  これが0になる $u = omega_0^2 - gamma^2 \/ 2$ で最小になるので（$gamma^2 < 2 omega_0^2$ のとき）、振幅がいちばん大きくなるのは
  $ omega = sqrt(omega_0^2 - gamma^2 / 2) $
  のときです。$gamma$ が小さければ、ほぼ $omega_0$ です。
]

位相の遅れも大きく変わります。$omega_0$ よりずっとゆっくり押すと、物体は力といっしょに動き（$phi approx 0$）、ずっと速く押すと、力と逆向きに動きます（$phi approx pi$）。

ちょうど $omega = omega_0$ では、$cos phi = 0$ から $phi = pi \/ 2$ です。このとき速度 $x'_p$ は変位より $pi \/ 2$ 進んでいるので、速度は押す力とちょうど同じ位相で変わります。

力がいつも動く向きに押すので、物体はいちばん効率よくエネルギーを受け取ります。ブランコは、いちばん速く動く真ん中で、動く向きに押すのがこつです。

#example("read-13",title: [抵抗がないときの共鳴])[
  抵抗がなく（$gamma = 0$）、ちょうど $omega = omega_0$ で押すと、$A$ の分母が0になり、$A upright(e)^(-ii omega t)$ の形の解は見つかりません。

  そこで、第6節の重解のときに $t upright(e)^(lambda t)$ が現れたのにならって、$t (B cos omega_0 t + C sin omega_0 t)$ の形で解を探します。代入して $cos omega_0 t$ と $sin omega_0 t$ の係数を比べると、$B = 0$、$C = f_0 \/ (2 omega_0)$ となり、次の関数が解です。
  $ x_p = f_0 / (2 omega_0) t sin omega_0 t $
  実際、$x'_p = (f_0 \/ (2 omega_0)) (sin omega_0 t + omega_0 t cos omega_0 t)$ と
  $ x''_p = f_0 / (2 omega_0) (2 omega_0 cos omega_0 t - omega_0^2 t sin omega_0 t) = f_0 cos omega_0 t - omega_0^2 x_p $
  から、$x''_p + omega_0^2 x_p = f_0 cos omega_0 t$ です。振幅が時間に比例して、限りなく大きくなっていきます。実際には、抵抗や、ばねが伸びすぎて式が成り立たなくなることで、どこかで止まります。
]

#misread[
  「共鳴すると、物体は自分の角振動数 $omega_0$ で振動する」は誤りです。強制振動の角振動数は、いつも押す力の $omega$ です。

  共鳴は、$omega$ を $omega_0$ に近づけると、その振動の振幅が大きくなる、ということです。また、振幅がいちばん大きくなる $omega$ は、$gamma$ があると $omega_0$ から少しずれます（ステップ3）。
]

#summary[$x'' + gamma x' + omega_0^2 x = f_0 cos omega t$ の強制振動は、$A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$ から求まります。\ 減衰が弱いと $omega approx omega_0$ で振幅が大きくなり（共鳴）、遅れの角は $omega = omega_0$ で $pi \/ 2$ です。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  ばね（$omega_0 = 2$~rad/s）につながれた物体に、$t = 0$ から一定の力を加えました。方程式は $x'' + 4 x = 8$（$x$ は m、$t$ は s。抵抗はない）です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　定数の解を1つ見つけ、一般解を書きなさい。],
    [(2)　$x(0) = 0$、$x'(0) = 0$ のときの解を求め、物体の動く範囲を答えなさい。],
  )
]

#exercise("s9.2", [9.2])[
  $gamma = 2.0$~1/s、$omega_0 = 10$~rad/s、$f_0 = 0.50 space "m/s"^2$ の強制振動について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　押す角振動数が $omega = 5$、10、20 rad/s のときの振幅と、位相の遅れ $phi$ を求めなさい。],
    [(2)　$omega = 10$~rad/s のとき、物体の速度と押す力の位相は、どんな関係にありますか。それが振幅を大きくすることと、どう結びつくかを説明しなさい。],
  )
]

#exercise("s9.3", [9.3])[
  抵抗のない共鳴 $x''+omega_0^2 x=f_0 cos omega_0 t$ の一般解を次の形に書きます。
  $ x=x_p+C_1 cos omega_0 t+C_2 sin omega_0 t, quad x_p=f_0/(2 omega_0) t sin omega_0 t $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x(0) = 0$、$x'(0) = 0$ を満たすように $C_1$、$C_2$ を決めなさい。],
    [(2)　$omega_0 = 10$~rad/s、$f_0 = 0.20 space "m/s"^2$ のとき、振幅が 0.10 m を超えるのは、およそ何秒後からですか。],
  )
]

#exercise("s9.4", [9.4])[
  $gamma$ が $omega_0$ よりずっと小さいとき、共鳴での振幅は、ゆっくり押したときの振幅の約 $omega_0 \/ gamma$ 倍です。

  小さく振れる振り子（$omega_0 = 3.0$~rad/s）を、$gamma = 0.030$~1/s の抵抗下で共鳴させると、ゆっくり押したときの何倍の振幅になりますか。

  また、振幅がいちばん大きくなる $omega$ は、$omega_0$ とどれだけ違いますか。
]

#deepdive[
  押す力の角振動数を少しずつ変えながら振幅を測ると、物体自身の $omega_0$ と $gamma$ がわかります。こうした「押して、応答を調べる」考え方は、第10巻第11節「線形応答」で、いろいろな振動数の力が混ざった場合に広げます。

  光の電場に押されて原子の中の電子が強制振動することから、ガラスの屈折率が光の色で変わることを説明できます。それは第23巻第6節「分散と吸収」で扱います。
]

#part[要点・関連節]

#clear-check(
  ([非同次方程式の一般解の組み立てを説明し、使える], [ステップ1、非同次方程式の定義、定理、確認問題9.1・9.3(1)]),
  ([複素表示で、強制振動の振幅と位相の遅れを求められる], [ステップ2、強制振動の定義、式を読む、確認問題9.2(1)]),
  ([共鳴を、振幅と遅れのグラフで説明できる], [図9.1、共鳴の定義、ステップ3、位相の遅れの段落、よくある誤解、確認問題9.2(2)・9.4]),
  ([抵抗がないときの共鳴で、振幅が時間とともに増えることを示せる], [#study-ref("read-13")[解説例「抵抗がないときの共鳴」]、確認問題9.3]),
)

#nextsec([第10節　共鳴の鋭さ])[
  共鳴の山は、$gamma$ が小さいほど高く、細くなりました。次の節では、押す力が物体にする仕事の平均を複素表示で計算し、その平均が最大の半分以上になる角振動数の範囲の幅が、ちょうど $gamma$ になることを示します。

  山の鋭さを表す Q値が、第8節の減衰振動で、エネルギーが何周期で失われるかとも結びついていることを見ます。
]
