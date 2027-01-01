#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let xmark(p, col) = {
  import cetz.draw: *
  let d = 0.09
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 1.4pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 1.4pt))
}

#let fig51 = cetz.canvas(length: 1.12cm, {
  import cetz.draw: *
  axes2(r: 1.8, pad: 0.15, xl: [実軸], yl: [虚軸])
  circle((0, 0), radius: 1, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  line((-1, 0), (1, 0), stroke: (paint: c.blue, thickness: 2.2pt))
  xmark((0, 1), c.red)
  xmark((0, -1), c.red)
  content((0.14, 1.08), anchor: "south-west", lab(fill: c.red)[$z = upright(i)$])
  content((0.14, -1.08), anchor: "north-west", lab(fill: c.red)[$z = -upright(i)$])
  content((-0.75, 0.72), anchor: "south-east", lab(fill: c.blue)[収束円 $|z| = 1$])
  content((-1.1, -0.1), anchor: "north-east", lab(size: 8pt)[$-1$])
  content((1.1, -0.1), anchor: "north-west", lab(size: 8pt)[$1$])
})

#let fig52 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  axes2(r: 2.0, pad: 0.15, xl: [実軸], yl: [虚軸])
  line((-1.95, 0), (0, 0), stroke: (paint: c.red, thickness: 2.4pt))
  circle((0, 0), radius: 0.06, fill: c.red, stroke: none)
  let pa = (-1.0, 0.16)
  let pb = (-1.0, -0.16)
  line((0, 0), pa, stroke: (paint: c.blue, thickness: 0.7pt))
  line((0, 0), pb, stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  circle(pa, radius: 0.06, fill: c.blue, stroke: none)
  circle(pb, radius: 0.06, fill: c.orange, stroke: none)
  let ta = calc.atan2(pa.at(0), pa.at(1))
  let tb = calc.atan2(pb.at(0), pb.at(1))
  arc((0, 0), start: 0deg, stop: ta, radius: 0.42, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  arc((0, 0), start: 0deg, stop: tb, radius: 0.62, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((-1.2, 0.55), anchor: "south", lab(fill: c.blue)[$op("Arg") z$ は $pi$ に近い])
  content((-1.2, -0.72), anchor: "north", lab(fill: c.orange)[$op("Arg") z$ は $-pi$ に近い])
  content((-1.95, -0.08), anchor: "north-west", lab(fill: c.red, size: 8pt)[切れ目])
})

#opener(no: 5, title: [べき級数と初等関数], subtitle: [級数で定義し、複素数へ広げる])

#goals(time: [70〜90分],
  [複素べき級数の収束半径を求め、収束する範囲が円の内側になる理由、項ごとに微分してよい理由、関数が無限大になる点を収束円が越えられない理由を説明できる],
  [$upright(e)^z$、$cos z$、$sin z$ を複素数で計算し、$|cos z|$ が1を超えることがあるなど、実数のときと違う性質を説明できる],
  [$log z$ のすべての値と主値 $op("Log") z$、複素数のべき乗 $z^a$ を求め、主値が負の実軸で不連続になる理由を説明できる],
)

#prereq[第2巻第4節「テイラー展開」、第2巻第5節「収束半径」、第2巻第7節「複素指数関数」、第2節「多価関数」、第3節「正則関数」（5つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2巻では、$upright(e)^x$、$cos x$、$sin x$ をテイラー展開（べき級数）で表し、そこに $x = upright(i) theta$ を入れてオイラーの公式を得ました。

べき級数は、足し算とかけ算だけでできているので、$x$ に複素数を入れても意味をもちます。この節では、この考えを押し進めて、おなじみの関数を複素数全体へ広げます。

そうすると、実数だけを見ていたときの謎も解けます。$1 \/ (1 + x^2)$ は、実数の範囲ではどこでもなめらかなのに、$x = 0$ のまわりのテイラー展開は $|x| < 1$ でしか収束しません。

$x = 2$ に何も起きていないのに、なぜでしょうか。答えは、複素平面の上にあります。

#recall(src: [第2巻第4節・第2巻第5節・第2巻第7節・第2節・第3節])[
  - 等比級数：$|r| < 1$ なら、複素数でも $|r|^(N + 1) -> 0$ です。部分和 $(1-r^(N+1)) \/ (1-r)$ の極限をとると、$1+r+r^2+dots=1 \/ (1-r)$ です。
  - 収束半径：べき級数 $sum a_n x^n$ は、$|x| < R$ で収束し、$|x| > R$ で収束しません。極限 $lim |a_n \/ a_(n + 1)|$ があれば、それが $R$ です（比の判定）。
  - テイラー展開：
    $ upright(e)^x = sum_(n = 0)^infinity x^n/n!, quad cos x = 1 - x^2/2! + x^4/4! - dots, quad sin x = x - x^3/3! + x^5/5! - dots $
  - 複素指数関数：$upright(e)^(x + upright(i) y) = upright(e)^x (cos y + upright(i) sin y)$。双曲線関数
    $ cosh y = (upright(e)^y + upright(e)^(-y))/2, quad sinh y = (upright(e)^y - upright(e)^(-y))/2 $
    を、$cos(upright(i) y) = cosh y$ と並べて見ました。
  - 正則：$(f(z + h) - f(z)) \/ h$ が、$h$ をどの向きから0に近づけても同じ値に近づくとき微分可能で、領域のすべての点で微分可能なとき正則でした。
  - $log z$ は多価で、$z = r upright(e)^(upright(i) theta)$ なら $log z = ln r + upright(i) (theta + 2 pi n)$（$n$ は整数）でした。
]

#part[複素べき級数と収束円]

$z_0$ を中心とする#strong[複素べき級数]（complex power series）は、複素数の係数 $a_n$ を使って
$ sum_(n = 0)^infinity a_n (z - z_0)^n = a_0 + a_1 (z - z_0) + a_2 (z - z_0)^2 + dots $
と書ける級数です。複素数の級数が収束するとは、実部の級数と虚部の級数が両方とも収束することです。

収束を調べるには、各項の絶対値を並べた実数の級数 $sum |a_n| |z - z_0|^n$ を使います。この級数が収束することを#strong[絶対収束]（absolute convergence）と呼びます。

絶対収束すれば、もとの級数も収束します。第 $n$ 項の実部 $x_n$ は、0以上の2つの数 $(|x_n| + x_n) \/ 2$ と $(|x_n| - x_n) \/ 2$ の差で、どちらも第 $n$ 項の絶対値以下です。

0以上の項の級数は、部分和が単調に増加し、絶対値の級数の和を超えないので収束し、その差である実部の級数も収束します。虚部も同じです。

絶対値の級数は $|z - z_0|$ だけで決まるので、第2巻の比の判定がそのまま使えます。$R = lim |a_n \/ a_(n + 1)|$ とすると、隣どうしの項の絶対値の比は次の値に近づきます。
$ (|a_(n + 1)| |z - z_0|^(n + 1))/(|a_n| |z - z_0|^n) = abs(a_(n + 1)/a_n) |z - z_0| -> (|z - z_0|)/R $
$|z - z_0| < R$ ならこの極限は1より小さく、絶対値の級数が収束し、もとの級数も収束します。$|z - z_0| > R$ なら1より大きく、項の絶対値 $|a_n| |z - z_0|^n$ は大きくなっていき、0に近づきません。

級数が収束するなら、部分和の差である項は0に近づくはずなので、もとの級数は収束しません。

#theorem(title: [定理　収束円])[
  べき級数 $sum a_n (z - z_0)^n$ の収束半径を $R$ とすると、級数は円の内側 $|z - z_0| < R$ で絶対収束し、円の外側 $|z - z_0| > R$ で収束しません。

  この円 $|z - z_0| = R$ を#strong[収束円]（circle of convergence）と呼びます。

  $R$ は、極限があれば $R = lim_(n -> infinity) |a_n \/ a_(n + 1)|$ です（極限がないときも、定理は成り立ちます）。
]

収束する範囲が円の内側になるのは、比の極限 $|z - z_0| \/ R$ が、中心からの距離 $|z - z_0|$ だけで決まるからです。

円の内側ならどの向きでも収束し、外側ならどの向きでも収束しません。ただし、円の上（$|z - z_0| = R$）では極限がちょうど1で、比の判定では決まらず、点によって収束したりしなかったりすることがあります。

たとえば $sum_(n = 1)^infinity z^n \/ n$ は、$|a_n \/ a_(n + 1)| = (n + 1) \/ n -> 1$ で $R = 1$ です。$z = 1$ では $1 + 1 \/ 2 + 1 \/ 3 + dots$ で、$1 \/ 3 + 1 \/ 4 > 1 \/ 2$、$1 \/ 5 + dots + 1 \/ 8 > 1 \/ 2$ とまとめるたびに $1 \/ 2$ を超えるので、収束しません。

$z = -1$ では $-1 + 1 \/ 2 - 1 \/ 3 + dots$ で、符号が交互に変わりながら項が0に近づくので、部分和は振れ幅を縮めて1つの値に近づき、収束します。

円の上でどうなるかは級数ごと、点ごとに調べる必要があり、この節では扱いません。中心が原点のとき、実数の直線の上で見ていた区間 $-R < x < R$ は、この円の内側と実軸が重なる部分でした。

#part[べき級数は正則]

収束円の内側では、べき級数は正則関数で、項ごとに微分してよいことが示せます（中心を $z_0 = 0$ とします）。
$ f(z) = sum_(n = 0)^infinity a_n z^n quad => quad f'(z) = sum_(n = 1)^infinity n a_n z^(n - 1) $
右辺の $z^(n - 1)$ の係数は $n a_n$ で、$|n a_n| \/ abs((n + 1) a_(n + 1)) = n \/ (n + 1) dot |a_n \/ a_(n + 1)| -> R$ なので、右辺の級数の収束半径も $R$ です（比の極限があるとき）。

#step(1, [差を式で書く])[
  差の比と右辺の級数との差を、「$h$ によらない1つの数 $times$ $|h|$」で押さえるのが目標です。そのために、$z$ と $z + h$ がどちらも入る、収束円より少し小さな円を用意します。

  $|z| < rho < R$ となる $rho$ を選び、$|z| + |h| <= rho$ となる小さな $h$ を考えます（このとき $|z + h| <= rho$）。$rho$ を $R$ より小さくとるのは、ステップ3の級数を収束させるためです。差は次のとおりです。
  $ (f(z + h) - f(z))/h - sum_(n = 1)^infinity n a_n z^(n - 1) = sum_(n = 2)^infinity a_n ((z + h)^n - z^n - n z^(n - 1) h)/h $
  $n = 0$ と $n = 1$ の項は、分子が0になるので消えています。たとえば $n = 1$ なら、分子は $(z + h) - z - h = 0$ です。
]

#step(2, [1つの項を押さえる])[
  分子を二項展開すると、$attach(upright(C), bl: n, br: 2) z^(n - 2) h^2 + attach(upright(C), bl: n, br: 3) z^(n - 3) h^3 + dots + h^n$ です。$k >= 2$ では、階乗の式から $n (n - 1)$ と $k (k - 1)$ をくくり出すと $attach(upright(C), bl: n, br: k) = (n (n - 1)) \/ (k (k - 1)) dot attach(upright(C), bl: n - 2, br: k - 2)$ で、$k (k - 1) >= 2$ なので $attach(upright(C), bl: n, br: k) <= n (n - 1) \/ 2 dot attach(upright(C), bl: n - 2, br: k - 2)$ です。

  各項を絶対値に置きかえてこれを使い、二項展開を逆向きに使うと、$|z| + |h| <= rho$ から次が成り立ちます。
  $ |(z + h)^n - z^n - n z^(n - 1) h| & <= (n (n - 1))/2 |h|^2 sum_(k = 2)^n attach(upright(C), bl: n - 2, br: k - 2) |z|^(n - k) |h|^(k - 2) \
    & = (n (n - 1))/2 |h|^2 (|z| + |h|)^(n - 2) <= (n (n - 1))/2 rho^(n - 2) |h|^2 $
]

#step(3, [誤差が0に近づく])[
  ステップ2をステップ1の右辺の各項に使うと、差の絶対値は次の値以下です。
  $ |h| dot 1/2 sum_(n = 2)^infinity n (n - 1) |a_n| rho^(n - 2) $この級数の隣どうしの項の比は
  $ ((n + 1) n |a_(n + 1)| rho^(n - 1))/(n (n - 1) |a_n| rho^(n - 2)) = (n + 1)/(n - 1) abs(a_(n + 1)/a_n) rho -> rho/R < 1 $
  なので、比の判定で級数は収束し、$h$ によらない有限の数です。だから $h -> 0$ で差は0に近づき、近づく向きによりません。

  $f$ は $|z| < R$ のどの点でも微分可能で、収束円の内側で正則です。
]

#example("read-9",split:false,title: [$1 \/ (1 + z^2)$ の展開と、収束円を押さえる点])[
  等比級数の式で $r = -z^2$ とおくと
  $ 1/(1 + z^2) = 1 - z^2 + z^4 - z^6 + dots $
  です。$|z^2| < 1$、つまり $|z| < 1$ で収束し、$|z| > 1$ では収束しないので、収束半径は1です。一方、関数 $1 \/ (1 + z^2)$ は、分母が0になる $z = plus.minus upright(i)$ で無限大になります。

  この2点は、ちょうど収束円の上にあります（図5.1）。

  この半径1を押さえているのが $plus.minus upright(i)$ です。べき級数の和 $f$ は、収束円の内側で微分できるので連続です（$f(z + h) - f(z) = h dot (f(z + h) - f(z)) \/ h -> 0 dot f'(z) = 0$）。

  もし半径が1より大きければ、$upright(i)$ は円の内側に入り、$z$ を $upright(i)$ に近づけると、$f(z)$ は有限の値 $f(upright(i))$ に近づくはずです。

  ところが $|z| < 1$ では $f(z) = 1 \/ (1 + z^2)$ で、$z = upright(i) t$（$0 < t < 1$）を $upright(i)$ に近づけると、$1 \/ (1 - t^2)$ は限りなく大きくなり、食い違います。

  だから収束円は $upright(i)$ を越えられず、$-upright(i)$ も同じです。実軸の上の $x = 2$ に何も起きていなくても、収束する範囲は円の内側なので、虚軸の上の $plus.minus upright(i)$ が実軸の上の範囲まで決めてしまうのです。
]

#zu("5.1", fig51, [$1 \/ (1+z^2)$ を原点のまわりに展開すると、収束円は関数が無限大になる $z = plus.minus upright(i)$ を通ります。実軸上では太線の区間 $-1<x<1$ で収束します。])

#part[指数関数と三角関数]

#strong[指数関数]は、べき級数で
$ upright(e)^z = sum_(n = 0)^infinity z^n/n! $
と定義します。比の判定で $|a_n \/ a_(n + 1)| = (n + 1)! \/ n! = n + 1 -> infinity$ なので、収束半径は無限大で、平面全体で正則です。項ごとに微分すると、$n z^(n - 1) \/ n! = z^(n - 1) \/ (n - 1)!$ なので、$(upright(e)^z)' = upright(e)^z$ です。

2つの級数 $upright(e)^(z_1)$、$upright(e)^(z_2)$ をかけて、$z_1$ と $z_2$ の次数の和が $n$ になる項 $z_1^k z_2^(n - k) \/ (k! (n - k)!)$ をまとめると、二項展開から $(z_1 + z_2)^n \/ n!$ になり、指数法則 $upright(e)^(z_1) upright(e)^(z_2) = upright(e)^(z_1 + z_2)$ が成り立ちます（どちらの級数も絶対収束しているので、まとめ直してかまいません）。

指数法則から $upright(e)^(x + upright(i) y) = upright(e)^x upright(e)^(upright(i) y)$ で、第2巻の複素指数関数と一致します。

#strong[三角関数]は、オイラーの公式から
$ cos z = (upright(e)^(upright(i) z) + upright(e)^(-upright(i) z))/2, quad sin z = (upright(e)^(upright(i) z) - upright(e)^(-upright(i) z))/(2 upright(i)) $
と定義します。$z$ が実数なら、ふつうの $cos x$、$sin x$ です。$upright(e)^(plus.minus upright(i) z)$ のべき級数を代入して整理すると、$cos z$ と $sin z$ のべき級数は、実数のときと同じ形（$x$ を $z$ にしたもの）になります。

$cos^2 z + sin^2 z = 1$、加法定理、$(sin z)' = cos z$、$(cos z)' = -sin z$ も、指数関数の性質から、そのまま成り立ちます。

実数のときと大きく違う点もあります。第2巻第7節で見た $cos(upright(i) y) = cosh y$ が、この節の定義からも出てきます。

純虚数 $z = upright(i) y$ を入れてみます。
$ cos(upright(i) y) = (upright(e)^(-y) + upright(e)^y)/2 = cosh y $
$|y|$ を大きくすると、$cosh y$ はいくらでも大きくなります。#strong[複素数の $z$ では、$cos z$ も $sin z$ も、絶対値が1を超えることがあり、いくらでも大きくなります]（$sin z$ については、$sin(upright(i) y) = upright(i) sinh y$ からわかります）。

#stuck[
  #qa(
    [$|cos x| <= 1$ だったのに、$cos z$ の絶対値が1を超えるのは、おかしくありませんか。],
    [おかしくありません。$|cos x| <= 1$ は、実軸の上だけで成り立つ性質です。虚軸の方向へ出ると、$upright(e)^(plus.minus upright(i) z)$ の片方が指数関数的に大きくなります。たとえば $z = upright(i) y$ なら $upright(e)^(upright(i) z) = upright(e)^(-y)$、$upright(e)^(-upright(i) z) = upright(e)^y$ なので、$|cos(upright(i) y)| = cosh y$ は $upright(e)^(|y|) \/ 2$ より大きく、$|y|$ を大きくすれば、いくらでも大きくなります。どこかで絶対値がいくらでも大きくなるのは $cos z$ に限りません。定数でない、平面全体で正則な関数について一般に成り立つことを、第8節で見ます。],
  )
]

#part[対数関数と、その主値]

$upright(e)^w = z$ を満たす $w$ が $log z$ でした。$z = r upright(e)^(upright(i) theta)$ なら
$ log z = ln r + upright(i) (theta + 2 pi n) quad (n = 0, plus.minus 1, plus.minus 2, dots) $
で、無限に多くの値があります。虚部の $theta + 2 pi n$ は、$z$ の偏角としてとれる値すべてで、これを $arg z$ と書きます。

#readeq[
  - #strong[意味]：対数の実部は「大きさの対数」、虚部は「偏角」です。指数関数で、実部が大きさを、虚部が向きを受け持っていたことの裏返しです。
  - #strong[符号]：$|z| < 1$ なら $ln |z| < 0$ です。$z$ を原点のまわりに反時計回りに1周させ、$log z$ の値を連続にたどると、虚部に $2 pi$ が加わります。
  - #strong[単位]：対数の中は単位のない数です。物理で $ln r$ が出てくるとき、たとえば第4節の線電荷の静電ポテンシャル（電位）では、本当は基準の長さ $r_0$ で割った $ln (r \/ r_0)$ で、$r_0$ を変えると定数がずれるだけです。
  - #strong[確かめ]：$z$ が正の実数 $x$ なら $r = x$、$theta = 0$ で、$n = 0$ の値は実数の $ln x$ です。
]

値を1つに決めたいときは、偏角を1つに決めます。第1節では、偏角を $-pi < theta <= pi$ の範囲から選ぶと約束しました。

この偏角が、第2巻第6節で見た偏角の主値 $op("Arg") z$ です。

#definition(title: [定義　対数関数の主値])[
  $z != 0$ に対して
  $ op("Log") z = ln |z| + upright(i) op("Arg") z quad (-pi < op("Arg") z <= pi) $
  を、対数関数の#strong[主値]（principal value）と呼びます。
]

主値は、負の実軸の上でとびます。負の実軸の上の点 $-x$（$x > 0$）のすぐ上の点は偏角が $pi$ に近く、すぐ下の点は偏角が $-pi$ に近いからです（図5.2）。

上と下で $op("Log") z$ の虚部が $2 pi$ ずれて、不連続になります。この線を#strong[切れ目]（branch cut）と呼びます。切れ目は、第2節の分岐点（原点）から出ています。

#zu("5.2", fig52, [赤い太線が対数の主値の切れ目です。負の実軸に上から近づくと $op("Arg") z$ は $pi$ に、下から近づくと $-pi$ に近づきます。])

切れ目と原点を除いたところでは、$op("Log") z$ は正則で、導関数は $1 \/ z$ です。$w = op("Log") z$ なら $z = upright(e)^w$ で、切れ目の外では $op("Log") z$ は連続なので、$z$ の変化 $Delta z$ が0に近づけば、$w$ の変化 $Delta w$ も0に近づきます。

だから $Delta w \/ Delta z = 1 \/ (Delta z \/ Delta w)$ は $1 \/ upright(e)^w = 1 \/ z$ に近づきます。

複素数のべき乗も、対数で定義します。$z != 0$、$a$ を複素数として、$z^a = upright(e)^(a log z)$ とします。右辺の $upright(e)^((dots))$ は級数で定義した指数関数なので、底が $upright(e)$ のときだけは例外で、$upright(e)^a$ はいつも級数の値1つを表すと約束します（$z = upright(e)$ とおくと $upright(e)^(a (1 + 2 pi upright(i) n))$ となり、ほかの値まで出てくるからです）。

$z^a$ の値は $upright(e)^(a (ln r + upright(i) theta))$ に $upright(e)^(2 pi upright(i) n a)$ をかけたもので、一般には多価ですが、$a$ が整数なら値は1つで、ふつうの累乗と同じです。

$upright(e)^(a op("Log") z)$ を $z^a$ の主値と呼びます。たとえば $log upright(i) = upright(i) (pi \/ 2 + 2 pi n)$ なので、$upright(i)^upright(i) = upright(e)^(upright(i) log upright(i)) = upright(e)^(-pi \/ 2 - 2 pi n)$ で、すべての値が実数です。主値（$n = 0$、つまり $upright(e)^(upright(i) op("Log") upright(i))$）は $upright(e)^(-pi \/ 2) approx 0.208$ です。

#misread[
  「$op("Log")(z_1 z_2) = op("Log") z_1 + op("Log") z_2$ はいつも成り立つ」は誤りです。$z_1 = z_2 = -1$ なら、左辺は $op("Log") 1 = 0$、右辺は $upright(i) pi + upright(i) pi = 2 pi upright(i)$ です。偏角の和が $-pi < theta <= pi$ の範囲からはみ出すと、主値どうしの和は主値になりません。

  すべての値を考える $log$ なら、両辺は「$2 pi upright(i)$ の整数倍のずれを除いて」等しくなります。
]

#summary[べき級数は収束円の内側で正則で、円は関数が無限大になる点を越えません。\ $log z$ は多価で、主値 $op("Log") z$ は負の実軸（切れ目）でとびます。]

#exercise("E5-0", [同じ積に2通りの対数],kind:[例題])[
$z=-sqrt(3)-upright(i)$ とします。偏角の主値は $-pi < op("Arg") z <= pi$ とし、対数の主値を $op("Log")$ と書きます。$op("Log")(z^2)$ と $2 op("Log") z$ は等しいですか。

差をこの順に求め、複素平面で偏角がどう変わるか説明してください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  (1)〜(3) のべき級数の収束半径を求めてください。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$sum_(n = 0)^infinity z^n \/ 2^n$。$z = 3$ で収束しない理由も、項の大きさで説明してください。],
    [(2)　$sum_(n = 1)^infinity n z^n$。これは $sum_(n = 0)^infinity z^n = 1 \/ (1 - z)$ を項ごとに微分して $z$ をかけたものです。和を $z$ の式で表してください。],
    [(3)　$sum_(n = 0)^infinity n! thin z^n$],
    [(4)　$1 \/ (4 + z^2)$ を $z = 0$ のまわりで展開して収束半径を求め、収束円が $z = plus.minus 2 upright(i)$ を越えられない理由を説明してください。],
  )
]

#exercise("s5.2", [5.2])[
  次の値を $x + upright(i) y$ の形で求めてください（(2)(3) は $upright(e)$ を使った式のままでよい）。また、(2) の値が1を超えることが、$|cos x| <= 1$（$x$ は実数）と矛盾しない理由を説明してください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$upright(e)^(1 + upright(i) pi)$],
    [(2)　$cos upright(i)$],
    [(3)　$sin(pi \/ 2 + upright(i))$],
  )
]

#exercise("s5.3", [5.3])[
  偏角の主値は $-pi<op("Arg") z<=pi$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$log(-1)$ のすべての値と、主値 $op("Log")(-1)$ を求めてください。],
    [(2)　$op("Log")(-1 + upright(i))$ を求めてください。],
    [(3)　$z = -1 + upright(i) epsilon$ と $z = -1 - upright(i) epsilon$（$epsilon$ は小さな正の数）の主値 $op("Log") z$ の虚部は、それぞれ何に近いですか。図5.2を使って説明してください。],
    [(4)　$z^a = upright(e)^(a log z)$ を使って、$(-1)^(1 \/ 2)$ のすべての値を求めてください。値はいくつありますか。第2節の $sqrt(z)$ と比べてください。],
  )
]

#deepdive[
  この節で確かめたのは、「収束円は、関数が無限大になる点を越えられない」という向きだけです。逆向きの「収束円は、中心から最も近い、正則でなくなる点までは広がる」ことは、第8節で示します。

  切れ目は値を1つに決めるために自分で引いた線なので、収束円はそこで止まるとは限りません（$op("Log") z$ を $-1 + upright(i)$ のまわりで展開すると、切れ目の上の点 $-1$ までは距離1ですが、収束半径は原点までの $sqrt(2)$ です）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([べき級数の収束半径を求め、円の内側で収束し外側で収束しない理由と、円の上は点によって違うことを言える], [複素べき級数と収束円、確認問題5.1]),
  ([べき級数を項ごとに微分してよい理由を、ステップ1〜3の筋で言える], [べき級数は正則、確認問題5.1(2)]),
  ([$1 \/ (1 + x^2)$ の展開の収束円が $plus.minus upright(i)$ を越えられない理由を、べき級数の和の連続性から言える], [#study-ref("read-9")[解説例「$1 \/ (1 + z^2)$ の展開と、収束円を押さえる点」]、確認問題5.1(4)]),
  ([$upright(e)^z$、$cos z$、$sin z$ を計算し、$cos(upright(i) y) = cosh y$ から $|cos z|$ が1を超えうることを言える], [指数関数と三角関数、確認問題5.2]),
  ([$log z$ のすべての値と主値、$z^a$ を求め、主値が切れ目でとぶ理由を説明できる], [対数関数と、その主値、確認問題5.3]),
)

#nextsec([第6節　複素積分])[
  次の節では、複素平面の曲線に沿って $f(z) dif z$ を足し合わせる#strong[積分]を定義し、実数の線積分（第4巻）とのつながりを見ます。

  $log z$ の導関数 $1 \/ z$ を原点のまわりで1周積分すると、$log z$ が1周でずれる $2 pi upright(i)$ が、ちょうど出てきます。
]
]
