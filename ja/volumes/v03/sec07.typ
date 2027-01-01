#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：A e^(-iωt) は、複素平面で時計回りに回る。実部（実軸への影）が x(t)
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.7
  let ph = 55deg
  let wt = 45deg
  axes2(r: R + 0.15, xl: [実軸], yl: [虚軸])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // t = 0 の A
  let A0 = (R * calc.cos(ph), R * calc.sin(ph))
  line((0, 0), A0, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((A0.at(0) + 0.05, A0.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$A$（$t = 0$）])
  // 時刻 t の A e^(-iωt)
  let At = (R * calc.cos(ph - wt), R * calc.sin(ph - wt))
  line((0, 0), At, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((At.at(0) + 0.1, At.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[$A upright(e)^(-ii omega t)$])
  line(At, (At.at(0), 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((At.at(0), 0), radius: 0.07, fill: c.orange, stroke: none)
  content((At.at(0) - 0.04, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$x(t)$])
  arc((0, 0), start: 0deg, stop: ph, radius: 0.5, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.62 * calc.cos(ph / 2), 0.62 * calc.sin(ph / 2)), anchor: "west", lab(size: 8pt, fill: c.red)[$phi$])
  // 回る向き（時計回り）
  arc((0, 0), start: 240deg, stop: 205deg, radius: R + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content(((R + 0.35) * calc.cos(235deg), (R + 0.35) * calc.sin(235deg)), anchor: "north-east", lab(size: 8pt, fill: c.blue)[時計回りに回る])
})

// 図7.2：同じ角振動数の振動の和は、複素振幅の和。3 cos ωt + 4 sin ωt の複素振幅は 3 + 4i
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.6, 0), (2.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.06, 0), anchor: "west", text(size: 8pt, fill: c.sub)[実軸])
  content((0, 2.31), anchor: "south", text(size: 8pt, fill: c.sub)[虚軸])
  line((0, 0), (3 * s, 0), stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((3 * s, 0), (3 * s, 4 * s), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.45))
  line((0, 0), (3 * s, 4 * s), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((1.5 * s, -0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[$A_1 = 3$])
  content((3 * s + 0.1, 2 * s), anchor: "west", lab(size: 8pt, fill: c.green)[$A_2 = 4 ii$])
  content((3 * s, 4 * s + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$A = 3 + 4 ii$])
  arc((0, 0), start: 0deg, stop: calc.atan(4 / 3), radius: 0.45, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.55, 0.22), anchor: "west", lab(size: 8pt, fill: c.red)[$phi$])
})

#opener(no: 7, title: [複素数で解く振動], subtitle: [微分が、かけ算になる])

#goals(time: [70〜90分],
  [特性方程式の解が複素数のとき、複素指数関数の解から実数の解を取り出し、一般解を書ける],
  [振動を $x(t) = op("Re") [A upright(e)^(-ii omega t)]$ と表す#strong[複素表示]を使い、複素振幅 $A$ の絶対値と偏角から、振幅と位相の遅れを読める],
  [複素表示で、時刻での微分が $-ii omega$ をかけることになるのを使い、振動の足し算や微分を、複素数の計算に直せる。かけ算では先に実部をとることを説明できる],
)

#prereq[第5節（単振動 $a cos (omega t - phi)$）、第6節（特性方程式、一般解）、第2巻第6節（複素数、極形式、実部と虚部）、第2巻第7節（オイラーの公式、複素指数関数の微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ばねが振動することは、もう知っています。ところが第6節の方法を $x'' + omega^2 x = 0$ に使うと、$lambda^2 = -omega^2$ で手が止まります。$omega>0$ のとき、これを満たす実数はありません。

数の範囲を複素数まで広げると、$lambda = plus.minus ii omega$ です。第2巻で学んだオイラーの公式を使うと、
$ upright(e)^(plus.minus ii omega t) = cos omega t plus.minus ii sin omega t $
と、見慣れた三角関数が戻ってきます。

指数関数のままなら、時刻で微分するたびに $plus.minus ii omega$ をかけるだけです。

さらに、2つの振動を足す計算は、平面上で2本の矢印を足す作図に置き換えられます。まず複素数の解から実数の一般解を取り出し、次に、1つの振動を1つの複素数で表す約束を決めましょう。

#recall(src: [第2巻第6・7節、第5・6節])[
  - 複素数（第2巻第6節）：$z = x + ii y$ の $x$ を実部 $op("Re") z$、$y$ を虚部 $op("Im") z$ と呼びます。極形式は $z = r (cos theta + ii sin theta)$（$r = |z|$、$theta = arg z$）です。
  - オイラーの公式と複素指数関数（第2巻第7節）：$upright(e)^(ii theta) = cos theta + ii sin theta$ で、極形式は $z = r upright(e)^(ii theta)$ とも書けます。複素数の定数 $lambda$ について $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$ です。複素数の値をとる関数の微分は、実部と虚部をそれぞれ微分したものです。
  - 単振動（第5節）：$x = a cos (omega t - phi)$。$a$ は振幅、$omega$ は角振動数、$omega t - phi$ は位相です。
  - 特性方程式（第6節）：$x'' + a x' + b x = 0$ に $upright(e)^(lambda t)$ を入れると $lambda^2 + a lambda + b = 0$ になります。第6節のステップ3の証明（1階の方程式2つに分ける）は、$lambda$ が複素数でもそのまま成り立ちます。
]

#part[複素数の解から、実数の解へ]

#step(1, [実部と虚部は、それぞれ解])[
  $a$、$b$ を実数として、方程式 $x'' + a x' + b x = 0$ を考えます。複素数の値をとる関数を $z(t) = x(t) + ii y(t)$ と書き（$x$、$y$ は実数の値をとる関数）、$z$ がこの方程式を満たすとします。

  $z' = x' + ii y'$、$z'' = x'' + ii y''$ なので
  $ z'' + a z' + b z = (x'' + a x' + b x) + ii (y'' + a y' + b y) = 0 $
  です。$a$、$b$ が実数なので、かっこの中はどちらも実数です。複素数が0なら実部も虚部も0なので、$x$ も $y$ も、もとの方程式の解です。
]

#step(2, [単振動の式に使う])[
  $x'' + omega^2 x = 0$ の特性方程式 $lambda^2 + omega^2 = 0$ の解は、$lambda = plus.minus ii omega$ です。$lambda = -ii omega$ をとると、$z = upright(e)^(-ii omega t) = cos omega t - ii sin omega t$ が複素数の解で、ステップ1から、実部 $cos omega t$ と虚部 $-sin omega t$ が実数の解です。

  実部に $A$、虚部に $-B$ をかけて足します。$(-B)(-sin omega t)=B sin omega t$ なので、第1節・第5節と同じ一般解 $A cos omega t + B sin omega t$ が得られます。
]

特性方程式の解が一般に $lambda = -alpha plus.minus ii beta$（$alpha$、$beta$ は実数、$beta > 0$）のときも同じです。$upright(e)^((-alpha + ii beta) t) = upright(e)^(-alpha t) (cos beta t + ii sin beta t)$ の実部と虚部はどちらも解なので、重ね合わせた
$ x(t) = upright(e)^(-alpha t) (C_1 cos beta t + C_2 sin beta t) $
も解です。$x(0) = C_1$、$x'(0) = -alpha C_1 + beta C_2$ なので、$beta > 0$ なら、どんな初期条件にも $C_1$、$C_2$ がただ1組決まります。これが一般解です。

たとえば $x'' + 2 x' + 5 x = 0$ では、特性方程式 $lambda^2 + 2 lambda + 5 = 0$ の解が $lambda = -1 plus.minus 2 ii$ なので
$ x = upright(e)^(-t) (C_1 cos 2 t + C_2 sin 2 t) $
です。振動しながら小さくなっていく運動で、次の節でくわしく調べます。

#part[振動を複素数で表す約束]

#definition(title: [定義　複素表示（振動）])[
  角振動数 $omega$ で振動する量 $x(t) = a cos (omega t - phi)$ を、複素数 $A = a upright(e)^(ii phi)$ を使って
  $ x(t) = op("Re") [A upright(e)^(-ii omega t)] $
  と表すことを、振動の#strong[複素表示]（complex representation）と呼びます。

  $A$ を複素振幅（complex amplitude）と呼びます。複素振幅の絶対値 $|A| = a$ が振幅、偏角 $arg A = phi$ が位相の遅れです。

  このシリーズでは、時間の変化をいつも $upright(e)^(-ii omega t)$ で表します。
]

定義のとおりになっていることを確かめます。$A upright(e)^(-ii omega t) = a upright(e)^(ii phi) upright(e)^(-ii omega t) = a upright(e)^(-ii (omega t - phi))$ なので、オイラーの公式から
$ op("Re") [A upright(e)^(-ii omega t)] = a cos (-(omega t - phi)) = a cos (omega t - phi) $
です（$cos$ は $cos (-theta) = cos theta$ です）。複素数 $A upright(e)^(-ii omega t)$ は、複素平面で、原点のまわりを時計回りに、1秒あたり角 $omega$ ずつ回る矢印です。その実軸への影が $x(t)$ です（図7.1）。

#zu("7.1", fig71, [複素表示。複素振幅 $A = a upright(e)^(ii phi)$（灰色の破線、$t = 0$）に $upright(e)^(-ii omega t)$ をかけた $A upright(e)^(-ii omega t)$（青）は、時計回りに回る。その実軸への影（橙）が振動 $x(t) = a cos (omega t - phi)$。])

#step(3, [微分は $-ii omega$ をかけること])[
  $op("Re")$ をとることと、時刻で微分することは、順番を入れかえてかまいません（複素数の値をとる関数の微分は、実部と虚部をそれぞれ微分したものだからです。$omega$ が複素数でも同じです）。

  $(A upright(e)^(-ii omega t))' = -ii omega A upright(e)^(-ii omega t)$ なので
  $ (dif x) / (dif t) = op("Re") [(-ii omega A) upright(e)^(-ii omega t)], quad (dif^2 x) / (dif t^2) = op("Re") [(-ii omega)^2 A upright(e)^(-ii omega t)] = op("Re") [-omega^2 A upright(e)^(-ii omega t)] $
  です。複素表示では、時刻で1回微分することは、複素振幅に $-ii omega$ をかけることです。
]

#readeq[
  - #strong[意味]：速度の複素振幅は $-ii omega A$ です。$-ii = upright(e)^(-ii pi \/ 2)$ なので、絶対値は $omega a$、偏角は $phi - pi \/ 2$ です。速度は $a omega cos (omega t - phi + pi \/ 2)$ で、位置より位相が $pi \/ 2$ 進んでいます。
  - #strong[符号]：位相は $omega t - phi$ です。偏角 $phi$ を $pi \/ 2$ だけ小さくすると、引く量が減り、位相は $pi \/ 2$ だけ進みます。逆に、偏角を増やすと位相は遅れます。
  - #strong[単位]：$omega$ は 1/s なので、$-ii omega A$ の単位は（$A$ の単位）/s で、速度の単位になります。
  - #strong[確かめ]：第5節では、$v = -a omega sin (omega t - phi)$ でした。$-sin theta = cos (theta + pi \/ 2)$ を使うと、これは $a omega cos (omega t - phi + pi \/ 2)$ と書けて、一致します。
]

#stuck[
  #qa(
    [$upright(e)^(ii omega t)$ でも実部は $cos omega t$ です。なぜわざわざマイナスをつけるのですか。],
    [どちらを使っても、実部をとれば同じ振動が表せるので、物理の結果は変わりません。ただし、途中の複素数の式は、符号の約束によって $ii$ の符号が入れかわります。本ごとに約束が違うと、式を比べるたびに符号を直す手間がかかります。このシリーズでは、波や量子力学まで含めて、全巻で $upright(e)^(-ii omega t)$ にそろえます（理由は深追い注意）。],
  )
]

#example("read-11",title: [振動の足し算は、矢印の足し算])[
  角振動数が同じ2つの振動
  $ x_1 = op("Re") [A_1 upright(e)^(-ii omega t)], quad x_2 = op("Re") [A_2 upright(e)^(-ii omega t)] $
  を足します。$op("Re")$ は足し算と入れかえられるので、和は
  $ x_1 + x_2 = op("Re") [(A_1 + A_2) upright(e)^(-ii omega t)] $
  で、複素振幅を足すだけです。たとえば $3 cos omega t + 4 sin omega t$ では、$3 cos omega t$ の複素振幅は 3 です。また、$sin omega t = cos (omega t - pi \/ 2)$ の複素振幅は $upright(e)^(ii pi \/ 2) = ii$ なので、$4 sin omega t$ の複素振幅は $4 ii$ で、和の複素振幅は $A = 3 + 4 ii$ です（図7.2）。

  $|A| = 5$、$arg A = arctan (4 \/ 3)$ で、第2巻第7節の解説例「同じ $omega$ の2つの振動を足す」と同じ $5 cos (omega t - phi)$ になります。
]

#zu("7.2", fig72, [同じ角振動数の振動の足し算は、複素振幅の足し算。$3 cos omega t$（橙、$A_1 = 3$）と $4 sin omega t$（緑の破線、$A_2 = 4 ii$）の和の複素振幅は $A = 3 + 4 ii$（青）で、振幅 5、位相の遅れ $phi = arctan (4 \/ 3)$。])

#misread[
  「振動どうしのかけ算も、複素表示のかけ算でよい」は誤りです。実部をとることは、足し算や、実数をかけることとは入れかえられますが、かけ算とは入れかえられません。

  たとえば $z = upright(e)^(-ii omega t)$ では、$(op("Re") z)^2 = cos^2 omega t$ ですが、$op("Re") (z^2) = cos 2 omega t$ で、別の関数です。運動エネルギーのように振動する量の2乗が出てくるときは、先に実部をとってから計算します。
]

#part[方程式を、複素数の代数に]

複素表示を使うと、微分方程式が、複素振幅についての代数の式になります。単振動の式 $x'' + omega_0^2 x = 0$（$omega_0$ は正の定数）に、$x = op("Re") [A upright(e)^(-ii omega t)]$ の形の振動を入れると、ステップ3から
$ op("Re") [(-omega^2 + omega_0^2) A upright(e)^(-ii omega t)] = 0 $
です。$C=(-omega^2 + omega_0^2) A$ とおきましょう。$t=0$ で実部が0なので、$op("Re") C=0$ です。さらに4分の1周期後、$t=pi \/ (2 omega)$ では $upright(e)^(-ii omega t)=-ii$ なので、$op("Re")(-ii C)=op("Im") C=0$ です。実部も虚部も0なら、$C=0$ です。

$A != 0$ なら $omega^2 = omega_0^2$ で、角振動数は正の数なので $omega = omega_0$ です。この方程式が許す振動の角振動数は $omega_0$ だけです。

特性方程式の $lambda$ と、複素表示の $omega$ は、$upright(e)^(lambda t) = upright(e)^(-ii omega t)$ から $lambda = -ii omega$ の関係にあります。

#summary[実数の係数の線形同次方程式では、複素数の解の実部も虚部も解です。\ 振動は $op("Re") [A upright(e)^(-ii omega t)]$ と表し、微分は $-ii omega$ をかけることです。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  次の方程式の、実数の値の一般解を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x'' + 9 x = 0$　　(2)　$x'' + 2 x' + 10 x = 0$　　(3)　$x'' - 2 x' + 5 x = 0$],
  )
]

#exercise("s7.2", [7.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = 2 cos (omega t - pi \/ 3)$ の複素振幅 $A$ を、$a upright(e)^(ii phi)$ と $p + ii q$ の両方の形で書きなさい。],
    [(2)　$x = -3 sin omega t$ の複素振幅を求め、$op("Re") \[A upright(e)^(-ii omega t)\]$ を計算して確かめなさい。],
    [(3)　(1) の振動の速度の複素振幅を求め、速度を $cos$ の形で書きなさい。],
  )
]

#exercise("s7.3", [7.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$2 cos omega t + 2 sin omega t$ を、複素振幅の和を使って $a cos (omega t - phi)$ の形にしなさい。],
    [(2)　$cos omega t + cos (omega t - 2 pi \/ 3) + cos (omega t + 2 pi \/ 3)$ が、いつも0であることを、複素振幅の和で示しなさい。],
  )
]

#exercise("s7.4", [7.4])[
  質量 $m$ の物体が、$x = op("Re") [A upright(e)^(-ii omega t)]$（$A = a upright(e)^(ii phi)$、$a > 0$）で振動しています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　速度 $v$ を $cos$ の形で書き、運動エネルギー $(1 \/ 2) m v^2$ の1周期 $2 pi \/ omega$ の平均を求めなさい。],
    [(2)　速度の複素表示 $V = -ii omega A upright(e)^(-ii omega t)$ を使い、まちがえて $(1 \/ 2) m op("Re") (V^2)$ を計算すると、1周期の平均はいくつになりますか。],
  )
]

#deepdive[
  時間の変化を $upright(e)^(-ii omega t)$ で表すのは、空間を進む波を $upright(e)^(ii (k x - omega t))$ と書くためです。この形だと、$k > 0$ の波が $x$ の正の向きに進み、空間の部分 $upright(e)^(ii k x)$ の符号が素直になります。

  波の複素表示は、第11巻第4節「正弦波」で使います。量子力学でも、エネルギー $E$ の状態は $upright(e)^(-ii E t \/ ℏ)$ と時間変化するので、同じ約束がそのまま使えます。
]

#part[要点・関連節]

#clear-check(
  ([複素数の解の実部と虚部が実数の解になることを使い、一般解を書ける], [ステップ1・2、そのあとの段落、確認問題7.1]),
  ([複素表示の約束を使い、複素振幅から振幅と位相の遅れを読める], [複素表示の定義、図7.1、手が止まりやすいところ、確認問題7.2(1)(2)]),
  ([微分が $-ii omega$ をかけることになるのを使い、速度や振動の和を求められる], [ステップ3、式を読む、#study-ref("read-11")[解説例「振動の足し算は、矢印の足し算」]、図7.2、確認問題7.2(3)・7.3]),
  ([振動どうしのかけ算では、先に実部をとることを説明できる], [よくある誤解、確認問題7.4]),
)

#nextsec([第8節　減衰振動])[
  ステップ2のあとの例 $x = upright(e)^(-t) (C_1 cos 2 t + C_2 sin 2 t)$ は、振動しながら小さくなる運動でした。次の節では、ばねにつながれた物体に速さに比例する抵抗力がはたらく場合を、$x'' + gamma x' + omega_0^2 x = 0$ の形で書き、抵抗の強さによって、振動しながら止まる・振動せずに止まる、という違いが生まれることを調べます。
]
