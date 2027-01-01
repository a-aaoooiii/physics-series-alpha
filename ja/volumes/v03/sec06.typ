#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：x'' + 3x' + 2x = 0 の解 2e^(-t) − e^(-2t)（青）と、2つの指数関数（破線）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 1.35)
  xy-axes(x0: 0, x1: 5.2, y0: -1.1, y1: 2.1, sx: sx, sy: sy, xt: (), yt: (-1, 1, 2), xl: [$t$], yl: [$x$])
  // 横軸の目盛りの数字は、緑の点線（−e^(−2t)）にかからないよう、軸から少し下げて置く
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.34), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(tt => 2 * calc.exp(-tt), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(tt => -calc.exp(-2 * tt), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 0.9pt, dash: "dotted"))
  fplot(tt => 2 * calc.exp(-tt) - calc.exp(-2 * tt), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.86 * sx, 2 * calc.exp(-0.62) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$2 upright(e)^(-t)$])
  content((0.32 * sx, -0.8 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$-upright(e)^(-2 t)$])
  content((2.3 * sx, (2 * calc.exp(-2.3) - calc.exp(-4.6)) * sy + 0.16), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$x = 2 upright(e)^(-t) - upright(e)^(-2 t)$])
})

// 図6.2：上向きに立てた振り子。θ は真上から測る。重力の、円に沿った向きの成分は、θ を大きくする向き
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.0
  let th = 28deg
  let P = (L * calc.sin(th), L * calc.cos(th))
  // 支点
  line((-0.5, 0), (0.5, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  for k in range(5) { line((-0.5 + k * 0.25, 0), (-0.5 + k * 0.25 - 0.16, -0.16), stroke: (paint: c.sub, thickness: 0.5pt)) }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  line((0, 0), (0, L + 0.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.4pt))
  content((P.at(0) / 2 + 0.1, P.at(1) / 2), anchor: "west", lab(size: 8pt)[$ell$])
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: 1.1, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((1.3 * calc.sin(th / 2), 1.3 * calc.cos(th / 2)), anchor: "south", lab(size: 8pt, fill: c.red)[$theta$])
  circle(P, radius: 0.15, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  let G = 1.6
  line(P, (P.at(0), P.at(1) - G), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((P.at(0) + 0.08, P.at(1) - G), anchor: "west", lab(size: 8pt, fill: c.red)[$m g$])
  let F = G * calc.sin(th)
  let Q = (P.at(0) + F * calc.cos(th), P.at(1) - F * calc.sin(th))
  line(P, Q, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((Q.at(0) + 0.05, Q.at(1) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.green)[$m g sin theta$])
})

#opener(no: 6, title: [2階線形微分方程式], subtitle: [指数関数を代入して、2次方程式に直す])

#goals(time: [70〜90分],
  [$x'' + a x' + b x = 0$（$a$、$b$ は定数）が#strong[線形同次方程式]で、解をたし合わせても解になる（#strong[重ね合わせの原理]）ことを説明できる],
  [$upright(e)^(lambda t)$ を代入して#strong[特性方程式]を作り、2つの実数の解がある場合と重解の場合の一般解を求められる],
  [一般解がすべての解を表すことを、1階の方程式2つに分けて示し、上向きに立てた振り子のように、ずれが増えていく運動を読める],
)

#prereq[第1節（一般解）、第3節（抵抗力、時間の目安）、第4節（積分因子）、第5節（単振動）、第2巻第2節（指数関数）、第2巻第7節（双曲線関数）、第2巻第8節（小角近似）、高校の数学「2次方程式の解と係数の関係」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ばねにつながれた物体に、速さに比例する抵抗力（第3節）もはたらくとします。抵抗力を $-m gamma v$（$gamma$ は正の定数）と書くと、運動方程式は
$ m x'' = -k x - m gamma x' $
です。両辺を $m$ で割り、$omega_0 = sqrt(k \/ m)$ とおくと
$ x'' + gamma x' + omega_0^2 x = 0 $
になります。第5節との違いは、速度 $x'$ の項です。試しに $x=cos omega t$ を代入しましょう。$x$ と $x''$ はどちらも $cos omega t$ に比例します。ところが $x'$ にだけ $sin omega t$ が現れるので、この項が残ってしまいます。

もう1つ、違う形の式を見てみましょう。軽い棒の先におもりをつけ、棒を真上に立てます。少し傾けて手を離すと、おもりはさらに倒れていきます。

真上からの傾き $theta$ が小さいうちは、$theta'' approx (g \/ ell) theta$ です。単振動の式と符号が逆です。速度の項が加わっても、符号が変わっても使える解き方を探します。

#recall(src: [第1・3・4・5節、第2巻第2・7・8節、高校の数学])[
  - 一般解（第1節）：2階の方程式なら、定数を2つ含み、どんな初期条件 $x(0)$、$x'(0)$ にも合わせられる解です。
  - 1階線形の方程式（第4節）：$y' + p y = q$ は、積分因子 $mu = upright(e)^(integral p dif t)$ をかけると $(mu y)' = mu q$ になり、積分で解けます。$y' - lambda y = 0$（$lambda$ は定数）の解は $C upright(e)^(lambda t)$ に限られます。
  - 単振動（第5節）：$x'' = -omega^2 x$ の解は $a cos (omega t - phi)$ で、同じ振れ幅でいつまでも往復します。
  - 小角近似（第2巻第8節）：$theta$ が小さいとき $sin theta approx theta$ です。
  - 指数関数（第2巻第2節）：$(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$。$upright(e)^(lambda t)$ はいつも正で、0になりません。
  - 双曲線関数（第2巻第7節）：$cosh x = (upright(e)^x + upright(e)^(-x)) \/ 2$、$sinh x = (upright(e)^x - upright(e)^(-x)) \/ 2$。
  - 2次方程式の解と係数の関係（高校の数学）：$lambda^2 + a lambda + b = 0$ の2つの解を $lambda_1$、$lambda_2$ とすると、$lambda^2 + a lambda + b = (lambda - lambda_1)(lambda - lambda_2)$ で、$lambda_1 + lambda_2 = -a$、$lambda_1 lambda_2 = b$ です。
]

#part[線形と重ね合わせ]

#definition(title: [定義　線形同次方程式])[
  $a$、$b$ を定数か時刻の関数として
  $ (dif^2 x) / (dif t^2) + a (dif x) / (dif t) + b x = 0 $
  の形の方程式を、2階の#strong[線形同次方程式]（linear homogeneous equation）と呼びます。

  「線形」は、$x$、$x'$、$x''$ が1次の形でしか入らないこと、「同次」は、$x$ を含まない項（右辺の、時刻だけの関数）がないことを表します。

  この節では $a$ と $b$ が定数のときを扱います。冒頭で見た抵抗のあるばねなら、$a = gamma$、$b = omega_0^2$ です。
]

#theorem(title: [重ね合わせの原理])[
  $x_1(t)$ と $x_2(t)$ が線形同次方程式の解なら、$C_1$、$C_2$ を定数として、$C_1 x_1 + C_2 x_2$ も解です。これを#strong[重ね合わせの原理]（principle of superposition）と呼びます。
]

理由は、代入すればわかります。$x = C_1 x_1 + C_2 x_2$ とおくと、導関数は
$ x' = C_1 x'_1 + C_2 x'_2, quad x'' = C_1 x''_1 + C_2 x''_2 $
です。したがって
$ x'' + a x' + b x = C_1 (x''_1 + a x'_1 + b x_1) + C_2 (x''_2 + a x'_2 + b x_2) = C_1 dot 0 + C_2 dot 0 = 0 $
です。第1節のばねの解 $A cos omega t + B sin omega t$ は、$cos omega t$ と $sin omega t$ を重ね合わせたものでした。

#misread[
  「解どうしなら、かけ合わせても解」は誤りです。重ね合わせの原理が言っているのは、定数をかけて足すことだけです。

  たとえば $upright(e)^(2 t)$ と $upright(e)^(-2 t)$ はどちらも $x'' - 4 x = 0$ の解ですが、積の $upright(e)^(2 t) upright(e)^(-2 t) = 1$ は定数で、$x'' - 4 x = 0 - 4 = -4$ なので解ではありません。

  同じように、解に定数を足したもの（$upright(e)^(2 t) + 1$ など）も解ではありません。
]

#part[特性方程式]

#step(1, [指数関数を代入する])[
  指数関数 $upright(e)^(lambda t)$ は、微分しても $lambda$ 倍になるだけです。そこで $x = upright(e)^(lambda t)$ を代入すると、$x' = lambda upright(e)^(lambda t)$、$x'' = lambda^2 upright(e)^(lambda t)$ なので
  $ x'' + a x' + b x = (lambda^2 + a lambda + b) upright(e)^(lambda t) $
  です。$upright(e)^(lambda t)$ は0にならないので、$upright(e)^(lambda t)$ が解になるのは、$lambda^2 + a lambda + b = 0$ のときに限られます。微分方程式が、$lambda$ についての2次方程式に変わりました。
]

#definition(title: [定義　特性方程式])[
  $a$、$b$ が定数の線形同次方程式 $x'' + a x' + b x = 0$ に対して、2次方程式
  $ lambda^2 + a lambda + b = 0 $
  を、その#strong[特性方程式]（characteristic equation）と呼びます。
]

特性方程式が異なる2つの実数の解 $lambda_1$、$lambda_2$ をもつとき（$a^2 > 4 b$）、$upright(e)^(lambda_1 t)$ と $upright(e)^(lambda_2 t)$ が解なので、重ね合わせの原理から
$ x(t) = C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t) $
も解です。この形でどんな初期条件にも合わせられるか、調べましょう。$x(0) = x_0$、$x'(0) = v_0$ を使うと、連立方程式
$ C_1 + C_2 = x_0, quad lambda_1 C_1 + lambda_2 C_2 = v_0 $
が出ます。2つ目の式から1つ目の式の $lambda_2$ 倍を引くと $(lambda_1 - lambda_2) C_1 = v_0 - lambda_2 x_0$ で、$lambda_1 != lambda_2$ なので両辺を $lambda_1 - lambda_2$ で割れます。

$C_1$ が決まれば $C_2 = x_0 - C_1$ も決まるので、どんな $x_0$、$v_0$ にも $C_1$、$C_2$ がただ1組決まります。ほかの形の解がないことはステップ3で確かめます。

#step(2, [重解のとき])[
  $a^2 = 4 b$ のとき、特性方程式は重解 $lambda_1 = -a \/ 2$ だけをもち、指数関数の解は $upright(e)^(lambda_1 t)$ の1つしか見つかりません。

  そこで、$x = u(t) upright(e)^(lambda_1 t)$ とおいて、$u$ を探します。積の微分から
  $ x' = (u' + lambda_1 u) upright(e)^(lambda_1 t), quad x'' = (u'' + 2 lambda_1 u' + lambda_1^2 u) upright(e)^(lambda_1 t) $
  なので
  $ x'' + a x' + b x = (u'' + (2 lambda_1 + a) u' + (lambda_1^2 + a lambda_1 + b) u) upright(e)^(lambda_1 t) = u'' upright(e)^(lambda_1 t) $
  です（$2 lambda_1 + a = 0$、$lambda_1^2 + a lambda_1 + b = 0$）。$u'' = 0$ から $u = C_1 + C_2 t$ で
  $ x(t) = (C_1 + C_2 t) upright(e)^(lambda_1 t) $
  です。$x(0) = C_1$、$x'(0) = C_2 + lambda_1 C_1$ なので、どんな初期条件にも合わせられます。
]

特性方程式の解が実数でない（$a^2 < 4 b$）ときは、$upright(e)^(lambda t)$ の $lambda$ が実数になりません。単振動の式 $x'' + omega^2 x = 0$（特性方程式 $lambda^2 + omega^2 = 0$）がその例です。

この場合の扱いは、この節では保留し、実数の解がある場合を先に仕上げます。

#part[すべての解がこの形であること]

#step(3, [1階の方程式2つに分ける])[
  特性方程式の解を $lambda_1$、$lambda_2$（重解なら同じ値）とすると、$a = -(lambda_1 + lambda_2)$、$b = lambda_1 lambda_2$ です。ねらいは、特性方程式の左辺が $(lambda - lambda_1)(lambda - lambda_2)$ と2つのかっこの積に分かれるのに合わせて、2階の方程式を1階の方程式2つに分けることです。

  $x = upright(e)^(lambda t)$ なら $x' - lambda_2 x = (lambda - lambda_2) upright(e)^(lambda t)$ となり、かっこの1つが現れます。そこで、$x(t)$ を、どれでもよい1つの解とし、$y = x' - lambda_2 x$ とおきます。$y$ を微分すると
  $ y' - lambda_1 y = x'' - lambda_2 x' - lambda_1 x' + lambda_1 lambda_2 x = x'' + a x' + b x = 0 $
  なので、$y$ は $C upright(e)^(lambda_1 t)$ の形に限られます（第4節）。すると $x$ は、1階線形の方程式 $x' - lambda_2 x = C upright(e)^(lambda_1 t)$ を満たします。

  積分因子 $upright(e)^(-lambda_2 t)$ をかけると
  $ (upright(e)^(-lambda_2 t) x)' = C upright(e)^((lambda_1 - lambda_2) t) $
  です。$lambda_1 != lambda_2$ なら、積分して $upright(e)^(-lambda_2 t) x = C upright(e)^((lambda_1 - lambda_2) t) \/ (lambda_1 - lambda_2) + D$ なので、$x$ は $upright(e)^(lambda_1 t)$ と $upright(e)^(lambda_2 t)$ の重ね合わせです。$lambda_1 = lambda_2$ なら、右辺は定数 $C$ で、$x = (C t + D) upright(e)^(lambda_1 t)$ です。
]

特性方程式に異なる2実数解があるときも、重解のときも、すべての解がステップ1・2で求めた形に収まりました。いずれも定数を2つ選べば、どんな初期条件にも合わせられます。これで一般解だとわかりました。

#readeq[
  - #strong[意味]：$x'' + a x' + b x = 0$ の解は、特性方程式の解 $lambda$ ごとの指数関数 $upright(e)^(lambda t)$ を重ね合わせたもの（重解なら $t upright(e)^(lambda t)$ も加える）です。
  - #strong[符号]：$lambda < 0$ の項は時間とともに減り、$lambda > 0$ の項は増えます。2つの $lambda$ がどちらも負なら、どんな初期条件でも $x -> 0$ です。
  - #strong[単位]：$lambda t$ が単位のない数なので、$lambda$ の単位は 1/s です。$a$ も 1/s、$b$ は 1/s² です。
  - #strong[確かめ]：$a = 0$、$b = -kappa^2$（$kappa > 0$）なら $lambda = plus.minus kappa$ で、一般解は
    $ x = C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t) $
    です。$C_1 = C_2 = 1 \/ 2$ とすると $cosh kappa t$ で、確かに $(cosh kappa t)'' = kappa^2 cosh kappa t$ です。
]

#part[例：戻ってくる運動と、倒れていく運動]

#example("read-9",title: [振れずに戻る])[
  次の方程式を、初期条件 $x(0) = 1$、$x'(0) = 0$ のもとで解きます。
  $ x'' + 3 x' + 2 x = 0 $
  特性方程式は
  $ lambda^2 + 3 lambda + 2 = (lambda + 1)(lambda + 2) = 0 $
  で、$lambda = -1$、$-2$ です。一般解 $x = C_1 upright(e)^(-t) + C_2 upright(e)^(-2 t)$ に初期条件を入れると
  $ C_1 + C_2 = 1, quad -C_1 - 2 C_2 = 0 $
  なので、$C_1 = 2$、$C_2 = -1$ で
  $ x(t) = 2 upright(e)^(-t) - upright(e)^(-2 t) $
  です。$x$ は、1回も0を横切らずに、0に近づいていきます（図6.1）。
]

#zu("6.1", fig61, [$x'' + 3 x' + 2 x = 0$、$x(0) = 1$、$x'(0) = 0$ の解（青）は、$2 upright(e)^(-t)$（橙の破線）と $-upright(e)^(-2 t)$（緑の点線）の重ね合わせ。振動せずに0に近づく。])

#example("read-10",title: [上向きに立てた振り子])[
  長さ $ell$ の軽い棒の先におもりをつけ、支点の真上に立てます。真上から測った傾きを $theta$ とすると、重力の、円に沿った向きの成分 $m g sin theta$ は、$theta$ を大きくする向きにはたらきます（図6.2）。

  円に沿った位置は $ell theta$ なので、$m ell theta'' = m g sin theta$ です。傾きが小さいとき、小角近似で
  $ theta'' = g / ell theta $
  です。$kappa = sqrt(g \/ ell)$ とおくと、特性方程式 $lambda^2 - kappa^2 = 0$ の解は $lambda = plus.minus kappa$ なので、一般解は
  $ theta = C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t) $
  です。傾き $theta_0$ で静かに離すと、$C_1 + C_2 = theta_0$、$kappa (C_1 - C_2) = 0$ から $C_1 = C_2 = theta_0 \/ 2$ で
  $ theta(t) = theta_0 cosh kappa t $
  です。はじめはゆっくりですが、$kappa t$ が2を超えるころから $cosh kappa t approx upright(e)^(kappa t) \/ 2$ となり、傾きは時間の目安 $1 \/ kappa$ ごとに約 $upright(e)$ 倍に増えます。どんなに小さな傾きからでも倒れていきます。
]

#zu("6.2", fig62, [上向きに立てた振り子。真上から測った傾き $theta$ が正のとき、重力 $m g$（赤）の、円に沿った向きの成分 $m g sin theta$（緑）は、$theta$ をさらに大きくする向き。])

小さな傾きがどれほどの時間で100倍になるか、確認問題6.4で確かめましょう。

棒を手のひらの上に立て続けるのが難しいのは、このためです。

#summary[$x'' + a x' + b x = 0$ は、$upright(e)^(lambda t)$ の代入で特性方程式 $lambda^2 + a lambda + b = 0$ になります。\ 一般解は $C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t)$、重解なら $(C_1 + C_2 t) upright(e)^(lambda_1 t)$ です。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  次の方程式の一般解を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x'' - 5 x' + 6 x = 0$],
    [(2)　$x'' - 4 x = 0$（双曲線関数を使った形でも表しなさい）],
    [(3)　$x'' + 4 x' + 4 x = 0$（$y = x' + 2 x$ とおいて1階の方程式2つに分け、解がこの形に限られることも示しなさい）],
  )
]

#exercise("s6.2", [6.2])[
  $x'' + 5 x' + 4 x = 0$、$x(0) = 0$、$x'(0) = 3$ を解きなさい。また、$x$ がいちばん大きくなる時刻と、そのときの $x$ の値を求めなさい。
]

#exercise("s6.3", [6.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x_1 = upright(e)^(2 t)$ と $x_2 = upright(e)^(-2 t)$ が $x'' - 4 x = 0$ の解であることを確かめ、$3 x_1 - x_2$ も解であることを、重ね合わせの原理を使わずに、代入して確かめなさい。],
    [(2)　$x'' + x' - 2 x = 4$ のように右辺が0でない方程式では、解を2倍したものは解になりません。$x = -2$ が解であることを確かめ、$x = -4$ が解でないことを示しなさい。],
  )
]

#exercise("s6.4", [6.4])[
  上向きに立てた振り子の、真上から測った傾きを $theta$ とします。傾きが小さいときは $theta''=(g\/ell) theta$ に従います。棒の長さ $ell=0.98$~m、$g=9.8 space "m/s"^2$ です。傾き $1.0 times 10^(-3)$~rad で静かに離したとき、0.10 rad に達するまでの時間を求めなさい。

  $cosh x approx upright(e)^x \/ 2$（$x$ が大きいとき）と、$ln 200 = 5.30$ を使ってかまいません。
]

#deepdive[
  特性方程式の解が実数でない場合（たとえば $lambda^2 + omega^2 = 0$）は、次の第7節「複素数で解く振動」で、複素数の指数関数を使って扱います。

  ステップ3の「1階の方程式2つに分ける」証明は、$lambda_1$、$lambda_2$ が複素数でも、第2巻第7節「オイラーの公式」の複素指数関数の微分を使えば、そのまま成り立ちます。

  係数 $a$、$b$ が時刻（変数）によって変わる方程式は、指数関数の代入では解けません。そうした方程式を級数で解く方法は、第26巻第7節「ルジャンドル多項式」で扱います。
]

#part[要点・関連節]

#clear-check(
  ([線形同次方程式と重ね合わせの原理を説明できる], [線形同次方程式の定義、重ね合わせの原理、よくある誤解、確認問題6.3]),
  ([特性方程式を作り、異なる2つの実数の解の場合の一般解を求められる], [ステップ1、特性方程式の定義、#study-ref("read-9")[解説例「振れずに戻る」]、確認問題6.1(1)(2)・6.2]),
  ([重解の場合の一般解を求められる], [ステップ2、確認問題6.1(3)]),
  ([一般解がすべての解を表すことを示し、増えていく解を読める], [ステップ3、式を読む、#study-ref("read-10")[解説例「上向きに立てた振り子」]、図6.2、確認問題6.1(3)・6.4]),
)

#nextsec([第7節　複素数で解く振動])[
  単振動の式 $x'' + omega^2 x = 0$ の特性方程式 $lambda^2 + omega^2 = 0$ には、実数の解がありません。けれども、第2巻第6・7節の複素数と複素指数関数を使えば、$lambda = plus.minus ii omega$ として同じ方法が使えます。

  次の節では、振動を複素数で表し、微分をかけ算に置き換えて計算します。
]
