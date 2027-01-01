#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：単位円の上の e^{iθ} と、その共役 e^{-iθ}
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.0
  let th = 50
  xy-axes(x0: -1.25, x1: 1.35, y0: -1.25, y1: 1.3, sx: R, sy: R, xt: (), yt: (), xl: [実軸], yl: [虚軸])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  let P = (R * calc.cos(th * 1deg), R * calc.sin(th * 1deg))
  let Q = (R * calc.cos(th * 1deg), -R * calc.sin(th * 1deg))
  line((0, 0), P, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line((0, 0), Q, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((P.at(0), 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, P.at(1)), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((P.at(0) + 0.08, P.at(1) + 0.05), anchor: "south-west", lab(fill: c.blue)[$upright(e)^(ii theta) = cos theta + ii sin theta$])
  content((Q.at(0) + 0.08, Q.at(1) - 0.05), anchor: "north-west", lab(fill: c.orange)[$upright(e)^(-ii theta)$])
  content((P.at(0), -0.12), anchor: "north-west", lab(size: 8pt)[$cos theta$])
  content((-0.12, P.at(1)), anchor: "east", lab(size: 8pt)[$sin theta$])
  content((P.at(0) / 2 - 0.08, P.at(1) / 2 + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$1$])
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.7, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.8, 0.32), anchor: "west", lab(size: 8pt, fill: c.red)[$theta$])
})

// 図7.2：円の上を回る点。速度は接線の向き、加速度は中心の向き
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.8
  let th = 35
  xy-axes(x0: -1.3, x1: 1.45, y0: -1.3, y1: 1.35, sx: R, sy: R, xt: (), yt: (), xl: [実軸], yl: [虚軸])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  let (cs, sn) = (calc.cos(th * 1deg), calc.sin(th * 1deg))
  let P = (R * cs, R * sn)
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.55, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((0.62, 0.17), anchor: "west", lab(size: 8pt)[$omega t$])
  // 速度：接線の向き（i ω z の向き）
  let L1 = 1.1
  line(P, (P.at(0) - L1 * sn, P.at(1) + L1 * cs), stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((P.at(0) - L1 * sn - 0.05, P.at(1) + L1 * cs), anchor: "east", lab(size: 8pt, fill: c.green)[$ii omega z$])
  // 加速度：中心の向き
  let L2 = 0.8
  line(P, (P.at(0) - L2 * cs, P.at(1) - L2 * sn), stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((P.at(0) - L2 * cs, P.at(1) - L2 * sn + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.red)[$-omega^2 z$])
  circle(P, radius: 0.07, fill: c.blue, stroke: none)
  content((P.at(0) + 0.12, P.at(1)), anchor: "west", lab(fill: c.blue)[$z = A upright(e)^(ii omega t)$])
  // 実軸への影
  line(P, (P.at(0), 0), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  circle((P.at(0), 0), radius: 0.06, fill: c.orange, stroke: none)
  content((P.at(0) - 0.05, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$A cos omega t$])
})

// 図7.3：双曲線関数のグラフ
#let fig73 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.1, 0.55)
  let ch(x) = (calc.exp(x) + calc.exp(-x)) / 2
  let sh(x) = (calc.exp(x) - calc.exp(-x)) / 2
  let tn(x) = sh(x) / ch(x)
  xy-axes(x0: -2.3, x1: 2.4, y0: -4.0, y1: 4.2, sx: sx, sy: sy, xt: (-2, -1, 1, 2), yt: (-3, -1, 1, 3), xl: [$x$], yl: [$y$])
  line((0, 1 * sy), (2.3 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-2.3 * sx, -1 * sy), (-0.45, -1 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  fplot(ch, -2.05, 2.05, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(sh, -2.1, 2.1, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(tn, -2.3, 2.3, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt, dash: "dash-dotted"))
  content((-1.6 * sx - 0.1, ch(-1.6) * sy), anchor: "east", lab(fill: c.blue)[$cosh x$])
  content((-1.5 * sx - 0.12, sh(-1.5) * sy), anchor: "east", lab(fill: c.orange)[$sinh x$])
  content((-2.3 * sx - 0.08, tn(-2.3) * sy), anchor: "east", lab(fill: c.green)[$tanh x$])
})

#opener(no: 7, title: [オイラーの公式], subtitle: [指数関数と三角関数は、同じ関数だった])

#goals(time: [80〜100分],
  [指数関数と三角関数の級数から#strong[オイラーの公式] $upright(e)^(ii theta) = cos theta + ii sin theta$ を導き、複素平面の単位円で読める],
  [#strong[複素指数関数] $upright(e)^z$ を定義し、指数法則と $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$ を確かめ、回転や振動の計算に使える],
  [#strong[双曲線関数]を指数関数で定義し、その性質を三角関数と比べながら導ける],
)

#prereq[第1巻第3節（積の微分、商の微分、合成関数の微分）、第2節（指数関数、指数法則）、第3節（三角関数の微分）、第4節（よく使う展開）、第5節（級数の収束、テイラー級数との一致）、第6節（極形式、かけ算と偏角）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節の指数関数 $upright(e)^(k t)$ は、微分しても形が変わらず、$k$ 倍になるだけでした。第3節の三角関数は、2回微分すると $-1$ 倍になって、もとの形に戻りました。

物理では、振動は三角関数で、増えたり減ったりする量は指数関数で書きます。この2つは、まったく別の関数に見えます。

ところが、第5節の級数を見比べると、$upright(e)^x$ の項を1つおきに取り出し、符号を交互に変えたものが、$cos x$ と $sin x$ になっています。

符号を交互に変える役をするのが、第6節の $ii$ です。この節では、指数関数に $ii theta$ を入れると $cos theta + ii sin theta$ になること（オイラーの公式）を導きます。

第6節の「かけ算で偏角が足し合わさる」ことは、じつは指数法則でした。振動や回転の計算が、指数関数の計算になります。

#recall(src: [第4〜6節])[
  - よく使う展開：すべての実数 $x$ で、次の3つの級数が成り立ちます（第4節で展開し、第5節でもとの関数に一致することを確かめました）。
    $ upright(e)^x = sum_(k=0)^infinity x^k / k!, quad cos x = sum_(m=0)^infinity (-1)^m x^(2 m) / (2 m)!, quad sin x = sum_(m=0)^infinity (-1)^m x^(2 m + 1) / (2 m + 1)! $
  - $ii$ のべき：$ii^2 = -1$、$ii^3 = -ii$、$ii^4 = 1$ で、そのあとは4つごとにくり返します。
]

#part[オイラーの公式]

#step(1, [指数関数の級数に $ii theta$ を入れる])[
  実数 $x$ では $upright(e)^x = sum x^k \/ k!$ でした。この級数の $x$ に、実数 $theta$ を使った $ii theta$ を入れてみます。項は複素数になりますが、部分和の実部と虚部を別々に見れば、実数の級数と同じように扱えます。

  そこで、複素数を項とする級数は、部分和の実部と虚部がそれぞれ収束するとき収束すると言い、その和を「実部の和 $+ ii times$ 虚部の和」と決めます。

  $ii$ のべきは4つごとにくり返すので、項を $k$ の偶数と奇数に分けると、$k = 2 m$ の項と $k = 2 m + 1$ の項の分子は
  $ (ii theta)^(2 m) = (ii^2)^m theta^(2 m) = (-1)^m theta^(2 m), quad (ii theta)^(2 m + 1) = ii (ii^2)^m theta^(2 m + 1) = ii (-1)^m theta^(2 m + 1) $
  です。$k$ が偶数の項は実数で、奇数の項は $ii$ と実数の積です。したがって、部分和の実部は $cos theta$ の級数を途中まで足したもの、虚部は $sin theta$ の級数を途中まで足したものです。たとえば $k = 2 n + 1$ まで足すと
  $ sum_(k=0)^(2 n + 1) (ii theta)^k / k! = sum_(m=0)^n (-1)^m theta^(2 m) / (2 m)! + ii sum_(m=0)^n (-1)^m theta^(2 m + 1) / (2 m + 1)! $
  です。部分和をどこで止めても、実部と虚部はそれぞれの級数を途中まで足したものになっています。

  第5節で見たとおり、この2つの級数は、それぞれ $cos theta$ と $sin theta$ に収束します。
]

#theorem(title: [オイラーの公式])[
  実数 $theta$ について、級数 $sum_(k=0)^infinity (ii theta)^k \/ k!$ は収束します。その和を $upright(e)^(ii theta)$ と書くと
  $ upright(e)^(ii theta) = cos theta + ii sin theta $
  です。これを#strong[オイラーの公式]（Euler's formula）と呼びます。
]

#readeq[
  - #strong[意味]：$upright(e)^(ii theta)$ は、複素平面の単位円（原点を中心とする半径1の円）の上で、実軸から角 $theta$ だけ回った点です（図7.1）。
  - #strong[符号]：$theta > 0$ なら反時計回りに、$theta < 0$ なら時計回りに回った点です。$theta$ を $-theta$ にかえた $upright(e)^(-ii theta) = cos theta - ii sin theta$ は、$upright(e)^(ii theta)$ と共役な複素数です。
  - #strong[単位]：$theta$ は弧度法の角（単位のない数）です。指数に入るものは、単位をもたない数でなければなりません。
  - #strong[確かめ]：$theta = 0$ で $upright(e)^0 = 1$ です。$theta$ が小さいとき、左辺の級数はおよそ $1 + ii theta$、右辺は $cos theta approx 1$、$sin theta approx theta$ で、一致します。
]

#zu("7.1", fig71, [単位円の上の $upright(e)^(ii theta)$。実部が $cos theta$、虚部が $sin theta$ で、原点からの距離はいつも1。共役の $upright(e)^(-ii theta)$ は、実軸について折り返した点。])

$theta = pi$ を入れると、$upright(e)^(ii pi) = cos pi + ii sin pi = -1$ です。$upright(e)$、$pi$、$ii$ という、別々のところから来た3つの数が、$upright(e)^(ii pi) + 1 = 0$ という1つの式で結ばれます。

#step(2, [かけ算は、指数の足し算])[
  第6節のステップ3では、加法定理から
  $ (cos alpha + ii sin alpha)(cos beta + ii sin beta) = cos (alpha + beta) + ii sin (alpha + beta) $
  を確かめました。オイラーの公式で書きかえると
  $ upright(e)^(ii alpha) upright(e)^(ii beta) = upright(e)^(ii (alpha + beta)) $
  です。実数の指数法則 $upright(e)^a upright(e)^b = upright(e)^(a + b)$ と同じ形です。かけ算で偏角が足し合わさるのは、指数法則によります。
]

これで、極形式は $z = r (cos theta + ii sin theta) = r upright(e)^(ii theta)$ と短く書けます。$z = r upright(e)^(ii alpha)$、$w = s upright(e)^(ii beta)$ の積は $z w = r s upright(e)^(ii (alpha + beta))$ で、ド・モアブルの定理は $(upright(e)^(ii theta))^n = upright(e)^(ii n theta)$ と表せます。自然数 $n$ ならステップ2をくり返せばよく、負の整数 $n$ では $upright(e)^(ii theta) upright(e)^(-ii theta) = upright(e)^0 = 1$ を使います。

$upright(e)^(ii theta)$ と $upright(e)^(-ii theta)$ を足したり引いたりすると、三角関数を指数関数で書けます。
$ cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) / 2, quad sin theta = (upright(e)^(ii theta) - upright(e)^(-ii theta)) / (2 ii) $

#example("read-20",title: [3倍角の公式])[
  $upright(e)^(3 ii theta) = (upright(e)^(ii theta))^3$ の右辺を、$c = cos theta$、$s = sin theta$ として展開します。
  $ (c + ii s)^3 = c^3 + 3 c^2 (ii s) + 3 c (ii s)^2 + (ii s)^3 = (c^3 - 3 c s^2) + ii (3 c^2 s - s^3) $
  左辺は $cos 3 theta + ii sin 3 theta$ なので、実部どうしを比べて
  $ cos 3 theta = c^3 - 3 c s^2 = c^3 - 3 c (1 - c^2) = 4 cos^3 theta - 3 cos theta $
  です（$s^2 = 1 - c^2$ を使いました）。加法定理を2回使うより、ずっと短く出せます。
]

#part[複素指数関数]

#definition(title: [定義　複素指数関数])[
  複素数 $z = x + ii y$（$x$、$y$ は実数）に対して
  $ upright(e)^z = upright(e)^x upright(e)^(ii y) = upright(e)^x (cos y + ii sin y) $
  と決め、これを#strong[複素指数関数]（complex exponential function）と呼びます。

  $y = 0$ なら実数の指数関数 $upright(e)^x$ に、$x = 0$ ならオイラーの公式の $upright(e)^(ii y)$ に戻ります。
]

この定義から、$|upright(e)^z| = upright(e)^x$、$arg upright(e)^z = y$ です。指数法則も成り立ちます。$w = u + ii v$ とすると、実数の指数法則とステップ2から
$ upright(e)^z upright(e)^w = upright(e)^x upright(e)^u upright(e)^(ii y) upright(e)^(ii v) = upright(e)^(x + u) upright(e)^(ii (y + v)) = upright(e)^(z + w) $
です。

#step(3, [時刻で微分する])[
  実数の時刻 $t$ の関数で、値が複素数のもの $f(t) = g(t) + ii h(t)$（$g$、$h$ は実数の値の関数）は、実部と虚部をそれぞれ微分して、$f'(t) = g'(t) + ii h'(t)$ と決めます。

  $lambda = a + ii b$（$a$、$b$ は実数）として
  $ upright(e)^(lambda t) = upright(e)^(a t) cos b t + ii upright(e)^(a t) sin b t $
  を微分します。積の微分と第3節の結果から
  $ (upright(e)^(lambda t))' = (a upright(e)^(a t) cos b t - b upright(e)^(a t) sin b t) + ii (a upright(e)^(a t) sin b t + b upright(e)^(a t) cos b t) $
  です。いっぽう、$lambda upright(e)^(lambda t)$ を展開すると
  $ (a + ii b) upright(e)^(a t) (cos b t + ii sin b t) = upright(e)^(a t) ((a cos b t - b sin b t) + ii (a sin b t + b cos b t)) $
  で、同じ式です。
]

#theorem(title: [複素指数関数の微分])[
  複素数の定数 $lambda$ について
  $ (dif) / (dif t) upright(e)^(lambda t) = lambda upright(e)^(lambda t) $
  です。
]

#readeq[
  - #strong[意味]：$upright(e)^(lambda t)$ を微分することは、$lambda$ をかけることです。$lambda$ が複素数でも、実数のときと同じ形です。
  - #strong[符号]：$lambda = a + ii b$ の実部 $a$ が負なら、$|upright(e)^(lambda t)| = upright(e)^(a t)$ は時刻とともに小さくなります。虚部 $b$ は、偏角 $b t$ が進む速さを決めます。
  - #strong[単位]：$t$ が s なら、指数 $lambda t$ が単位のない数になるように、$lambda$ の単位は 1/s です。
  - #strong[確かめ]：$lambda$ が実数なら、第2節の $(upright(e)^(k t))' = k upright(e)^(k t)$ です。$lambda = ii omega$ なら
    $ (cos omega t + ii sin omega t)' = - omega sin omega t + ii omega cos omega t = ii omega (cos omega t + ii sin omega t) $
    で、確かに $ii omega$ 倍です。
]

#example("read-21",title: [円の上を回る点])[
  $A > 0$、$omega > 0$ を定数として、複素平面の点 $z(t) = A upright(e)^(ii omega t)$ を考えます。$|z| = A$、偏角は $omega t$ なので、点は半径 $A$ の円の上を、1秒あたり角 $omega$ ずつ反時計回りに回ります。

  $dif z \/ upright(d) t$ の実部と虚部は、それぞれ点の横と縦の位置の変わる割合です。微分すると
  $ (dif z) / (dif t) = ii omega z, quad (dif^2 z) / (dif t^2) = (ii omega)^2 z = - omega^2 z $
  です。$ii$ をかけることは $90 degree$ 回すことなので、$dif z \/ upright(d) t$ は、点と原点を結ぶ線に垂直で、円の接線の向きを向き、大きさは $A omega$ です。

  $dif^2 z \/ upright(d) t^2$ は $-z$ の向き、つまり円の中心を向き、大きさは $A omega^2$ です（図7.2）。

  実部をとると、$x(t) = A cos omega t$ です。これは第3節で見た「円を回る点の影」で、2回微分すると $x'' = - omega^2 x$ になります。

  ばねの力を受ける物体の運動方程式 $m x'' = -k x$ と同じ形で、$omega^2 = k \/ m$ のときです。
]

#zu("7.2", fig72, [$z = A upright(e)^(ii omega t)$ は半径 $A$ の円の上を回る。$dif z \/ upright(d) t = ii omega z$（緑）は接線の向き、$dif^2 z \/ upright(d) t^2 = - omega^2 z$（赤）は中心の向き。実軸への影（橙）は $A cos omega t$。])

#example("read-22",title: [同じ $omega$ の2つの振動を足す])[
  $x(t) = 3 cos omega t + 4 sin omega t$ を1つの余弦関数にまとめます。$cos theta$ と $sin theta$ を指数関数で書いた式に $theta = omega t$ を代入します。$4 \/ (2 ii) = -2 ii$ ですが、ここでは分母の $2$ を残し、$1 \/ ii = -ii$ を使うと
  $ x(t) &= 3 dot (upright(e)^(ii omega t) + upright(e)^(-ii omega t)) / 2 + 4 dot (upright(e)^(ii omega t) - upright(e)^(-ii omega t)) / (2 ii) \
    &= ((3 - 4 ii) upright(e)^(ii omega t) + (3 + 4 ii) upright(e)^(-ii omega t)) / 2 $
  です。$3 + 4 ii$ を極形式で $5 upright(e)^(ii phi)$（$cos phi = 3 \/ 5$、$sin phi = 4 \/ 5$）と書くと、共役の $3 - 4 ii$ は $5 upright(e)^(-ii phi)$ なので
  $ x(t) = 5 dot (upright(e)^(ii (omega t - phi)) + upright(e)^(-ii (omega t - phi))) / 2 = 5 cos (omega t - phi) $
  です。$phi = arctan (4 \/ 3) approx 0.927$（約 $53 degree$）です。2つの振動の和は1つの振動で、振幅は $sqrt(3^2 + 4^2) = 5$ です。
]

#part[双曲線関数]

三角関数を指数関数で書いた式から $ii$ を取りのぞくと、物理でよく使う別の関数ができます。

#definition(title: [定義　双曲線関数])[
  実数 $x$ について
  $ cosh x = (upright(e)^x + upright(e)^(-x)) / 2, quad sinh x = (upright(e)^x - upright(e)^(-x)) / 2, quad tanh x = (sinh x) / (cosh x) $
  と決め、まとめて#strong[双曲線関数]（hyperbolic functions）と呼びます。

  $cosh$ はハイパボリックコサイン、$sinh$ はハイパボリックサイン、$tanh$ はハイパボリックタンジェントと読みます。
]

#step(4, [三角関数と比べる])[
  定義から、次の性質が出ます。
  - $(upright(e)^x + upright(e)^(-x))^2 = upright(e)^(2 x) + 2 + upright(e)^(-2 x)$、$(upright(e)^x - upright(e)^(-x))^2 = upright(e)^(2 x) - 2 + upright(e)^(-2 x)$ なので
    $ cosh^2 x - sinh^2 x = 4 / 4 = 1 $
    です。三角関数の $cos^2 x + sin^2 x = 1$ とは、符号が1か所だけ違います。$x$ を $u$ と書きかえると、点 $(X, Y) = (cosh u, sinh u)$ は、平面の双曲線 $X^2 - Y^2 = 1$ の上にあります。名前は、ここから来ています。
  - $(cosh x)' = (upright(e)^x - upright(e)^(-x)) \/ 2 = sinh x$、$(sinh x)' = (upright(e)^x + upright(e)^(-x)) \/ 2 = cosh x$ です。三角関数と違い、マイナスがつきません。
  - 級数は、$upright(e)^x$ の級数から、$x$ の偶数乗の項だけ、奇数乗の項だけを取り出したもので
    $ cosh x = 1 + x^2 / 2! + x^4 / 4! + dots.c, quad sinh x = x + x^3 / 3! + x^5 / 5! + dots.c $
    です。$cos x$、$sin x$ の級数から、符号の交代を取りのぞいた形です。
]

#readeq[
  - #strong[意味]：$cosh x$ は $upright(e)^x$ と $upright(e)^(-x)$ の平均で、$sinh x$ はその差の半分です。$x$ が大きいと、どちらも $upright(e)^x \/ 2$ に近づきます。
  - #strong[符号]：$cosh (-x) = cosh x$、$sinh (-x) = -sinh x$ です。$cosh x$ はいつも正で、$sinh x$ の符号は $x$ の符号と同じです。
  - #strong[単位]：$x$ は指数関数の指数に入るので、単位のない数です。
  - #strong[確かめ]：$x = 0$ では $cosh 0 = 1$、$sinh 0 = 0$ で、$cosh^2 x - sinh^2 x = 1$ を満たします。
]

#zu("7.3", fig73, [$cosh x$（青の実線）、$sinh x$（橙の破線）、$tanh x$（緑の一点鎖線）。$cosh x >= 1$ で左右対称、$sinh x$ は増え続ける。$tanh x$ は $-1$ と $1$ のあいだにあり、$x -> infinity$ で1に、$x -> -infinity$ で $-1$ に近づく。])

複素数に広げると、2つの関数の仲間はもっとはっきりします。三角関数を指数関数で書いた式は、$theta$ が複素数でも右辺が意味をもちます。そこで、複素数 $z$ について
$ cos z = (upright(e)^(ii z) + upright(e)^(-ii z)) / 2, quad sin z = (upright(e)^(ii z) - upright(e)^(-ii z)) / (2 ii) $
と決めます（$z$ が実数なら、もとの $cos$、$sin$ です）。$z = ii x$（$x$ は実数）を入れると、$ii z = -x$ なので
$ cos (ii x) = (upright(e)^(-x) + upright(e)^x) / 2 = cosh x, quad sin (ii x) = (upright(e)^(-x) - upright(e)^x) / (2 ii) = ii sinh x $
です（2つ目では $1 \/ ii = -ii$ を使いました）。三角関数に虚数を入れると、双曲線関数になります。

#example("read-23",title: [$sinh$ の逆関数と、積分への応用])[
  $sinh u$ の導関数 $cosh u$ はいつも正なので、$sinh u$ は増え続ける関数で、逆関数があります。$y = sinh u$ を $u$ について解きます。

  $w = upright(e)^u$（$> 0$）とおくと、$y = (w - 1 \/ w) \/ 2$ から $w^2 - 2 y w - 1 = 0$ です。2つの解の積は $-1$ なので、一方は正、もう一方は負です。$w > 0$ なので、正のほうの解をとって
  $ upright(e)^u = y + sqrt(y^2 + 1), quad u = ln (y + sqrt(y^2 + 1)) $
  です。これを $op("arsinh") y$ と書きます。微分には、合成関数の微分から出る $(ln f)' = f' \/ f$ と $(sqrt(y^2 + 1))' = y \/ sqrt(y^2 + 1)$ を使います。分子を通分すると $(sqrt(y^2 + 1) + y) \/ sqrt(y^2 + 1)$ になり、分母と約分できて
  $ (dif) / (dif y) ln (y + sqrt(y^2 + 1)) = (1 + y \/ sqrt(y^2 + 1)) / (y + sqrt(y^2 + 1)) = 1 / sqrt(y^2 + 1) $
  です。したがって
  $ integral_0^1 (dif x) / sqrt(1 + x^2) = op("arsinh") 1 = ln (1 + sqrt(2)) approx 0.881 $
  のように、第1巻では求められなかった積分が求まります。
]

#misread[
  「$upright(e)^(ii theta)$ は、$upright(e)$ を $ii theta$ 回かけたもの」と読もうとすると、意味がわからなくなります。$upright(e)^(ii theta)$ は、級数 $sum (ii theta)^k \/ k!$ の和として決めたもので、「何回かけるか」では読めません。

  実数でも、$upright(e)^(sqrt(2))$ は「何回かけるか」では読めず、第2節で、自然対数の逆関数として決めました。決め方を広げても指数法則が成り立つので、同じ記号を使ってよいのです。
]

#stuck[
  #qa(
    [オイラーの公式の $theta$ は、なぜ度ではなく弧度法でなければならないのですか。],
    [ステップ1で使った $cos theta$、$sin theta$ の級数が、弧度法の角についての展開だからです。第3節で、$sin h \/ h -> 1$ となるのは弧度法のときだけでした。角を度で測った $theta degree$ では、$sin theta degree = sin (pi theta \/ 180)$ なので、公式は $upright(e)^(ii pi theta \/ 180) = cos theta degree + ii sin theta degree$ と、余分な $pi \/ 180$ がつきます。指数に入るのは単位のない数で、弧度法の角はちょうどそうなっています。],
  )
]

#summary[$upright(e)^(ii theta) = cos theta + ii sin theta$ で、極形式は $r upright(e)^(ii theta)$、かけ算は指数の足し算です。\ $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$。$cosh x = (upright(e)^x + upright(e)^(-x)) \/ 2$ などで、$cos (ii x) = cosh x$ です。]

#exercise("E7-0", [どちら向きに動き出すか],kind:[例題])[
$x(t)$ は $C upright(e)^(ii omega t)$ の実部とし、$omega>0$ とします。$C=3+4 ii$ と $C=3-4 ii$ で、$t=0$ の位置、速度、振幅を比べましょう。

最初の位置と振幅だけを測れば、どちらの $C$ か決められるでしょうか。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$upright(e)^(ii pi \/ 3)$、$upright(e)^(-ii pi \/ 2)$、$2 upright(e)^(3 ii pi \/ 4)$ を、$x + ii y$ の形で表しなさい。],
    [(2)　$1 + ii$ と $-sqrt(3) + ii$ を $r upright(e)^(ii theta)$ の形で表しなさい（$theta$ は主値）。また、$(1 + ii)^10$ を求めなさい。],
    [(3)　級数 $sum_(k=0)^infinity (-ii theta)^k \/ k!$ の $k = 0$ から5までの項を書き、実部と虚部が、それぞれ $cos theta$ と $-sin theta$ の級数の5次までと一致することを確かめなさい。このことから、$upright(e)^(-ii theta) = cos theta - ii sin theta$ となる理由を説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) \/ 2$ を2乗して、$cos^2 theta = (1 + cos 2 theta) \/ 2$ を導きなさい。],
    [(2)　オイラーの公式を使って、$sin 3 theta = 3 sin theta - 4 sin^3 theta$ を導きなさい。],
  )
]

#exercise("s7.3", [7.3])[
  $z(t) = upright(e)^((-0.5 + 2 ii) t)$（$t >= 0$、$t$ は s）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|z(t)|$ と偏角を求め、点 $z(t)$ が複素平面でどう動くか説明しなさい。],
    [(2)　$z(t)$ の実部 $x(t) = upright(e)^(-0.5 t) cos 2 t$ が、$x'' + x' + 4.25 x = 0$ を満たすことを、$z$ を2回微分して示しなさい。],
  )
]

#exercise("s7.4", [7.4])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$tanh x$ の導関数が $1 \/ cosh^2 x$ になることを、商の微分で示しなさい。また、$x -> infinity$ で $tanh x$ がどんな値に近づくかを答えなさい。],
    [(2)　$sinh x$ の逆関数 $op("arsinh") x$ を使い、$integral_0^(3 \/ 4) 1 \/ sqrt(1 + x^2) dif x$ を求めなさい。],
    [(3)　複素数 $z$ について、$cos z$ と $sin z$ の定義から $cos^2 z + sin^2 z = 1$ を示しなさい。そこに $z = ii x$ を入れると、何が得られますか。],
  )
]

#deepdive[
  この節では、複素指数関数を $upright(e)^x (cos y + ii sin y)$ と決めました。じつは、級数 $sum z^k \/ k!$ はどんな複素数 $z$ でも収束し、その和はこの定義と一致します。

  級数どうしのかけ算を使って示すもので、第25巻第5節「べき級数と初等関数」で扱います。オイラーの公式は、第3巻第7節「複素数で解く振動」で、振動を解く道具として本格的に使います。

  振動を複素数の実部として書くときに $upright(e)^(-ii omega t)$ を使う約束も、そこで決めます。双曲線関数は、ぶら下がった鎖の形（第12巻第8節「拘束と未定乗数」）や、量子力学のトンネル効果（第39巻第2節「トンネル効果」）に出てきます。
]

#part[要点・関連節]

#clear-check(
  ([オイラーの公式を級数から導き、単位円の上の点として読める], [ステップ1、オイラーの公式、図7.1、確認問題7.1(1)(3)]),
  ([かけ算が指数の足し算になることを使って、$n$ 乗や三角関数の公式を導ける], [ステップ2、#study-ref("read-20")[解説例「3倍角の公式」]、確認問題7.1(2)・7.2]),
  ([複素指数関数の微分を確かめ、回転や振動の計算に使える], [ステップ3、複素指数関数の微分、#study-ref("read-21")[解説例「円の上を回る点」]、#study-ref("read-22")[解説例「同じ $omega$ の2つの振動を足す」]、図7.2、確認問題7.3]),
  ([双曲線関数を定義し、三角関数と比べて性質を導ける], [ステップ4、#study-ref("read-23")[解説例「$sinh$ の逆関数と、積分への応用」]、図7.3、確認問題7.4]),
)

#nextsec([第8節　物理の近似と見積もり])[
  この巻で、関数を多項式で近似する方法と、指数関数・三角関数・複素数の道具がそろいました。最後の節では、これらを物理の問題に使います。

  振れ角の小さい振り子の運動方程式を近似で簡単にし、単位から答えの形を見抜く方法と、桁で答えの見当をつける方法を身につけます。
]
