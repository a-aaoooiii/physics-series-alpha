#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let gs8(x, s) = calc.exp(-x * x / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
// 誤差関数の近似（なめらかな階段）：数値積分で作る
#let step-s(x, s) = {
  let n = 200
  let a = -6 * s
  if x <= a { return 0 }
  let h = (x - a) / n
  let tot = 0
  for i in range(n) {
    let u = a + (i + 0.5) * h
    tot += gs8(u, s) * h
  }
  tot
}

// 図8.1：面積1のガウス関数 g_σ（σ = 1：緑の点線、0.5：青、0.2：橙の破線）。σ → 0 の極限がデルタ関数（赤の矢印、面積1）
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 1.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.3 * sx, 0), (3.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-3.2 * sx, -0.1), (-3.2 * sx, 2.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (k, t) in ((-2, [$-2$]), (0, [$0$]), (2, [$2$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (s, col, d) in ((1, c.green, "dotted"), (0.5, c.blue, none), (0.2, c.orange, "dashed")) {
    fplot(x => gs8(x, s), -3.1, 3.1, sx: sx, sy: sy, n: 300, stroke: (paint: col, thickness: 1.0pt, dash: d))
  }
  content((1.25 * sx, 0.42 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$sigma = 1$])
  content((0.7 * sx, 0.85 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma = 0.5$])
  content((0.32 * sx, 1.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$sigma = 0.2$])
  for (y, t) in ((1, [$1$]), (2, [$2$])) {
    line((-3.25 * sx, y * sy), (-3.15 * sx, y * sy), stroke: st)
    content((-3.3 * sx, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
})

// 図8.2：なめらかな階段（橙の破線、σ = 0.3）と階段関数 θ(x)（青）（上）。その導関数 g_σ（橙の破線）とデルタ関数（赤の矢印）（下）
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.1
  let st = (paint: c.sub, thickness: 0.5pt)
  // 上
  let y0 = 2.3
  let sy = 1.0
  line((-2.6 * sx, y0), (2.9 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 - 0.1), (0, y0 + 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.95 * sx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, y0 + 1.38 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta(x)$])
  line((-2.5 * sx, y0), (0, y0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((0, y0 + sy), (2.5 * sx, y0 + sy), stroke: (paint: c.blue, thickness: 1.3pt))
  curve(x => (sx * x, y0 + sy * step-s(x, 0.3)), -2.5, 2.5, n: 80, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((-0.1, y0 + sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  // 下
  let sy2 = 0.75
  line((-2.6 * sx, 0), (2.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.95 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(x => gs8(x, 0.3), -2.5, 2.5, sx: sx, sy: sy2, n: 200, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  arr((0, 0), (0, 1.5), color: c.red, w: 1.3pt)
  content((0.12, 1.4), anchor: "west", lab(size: 8pt, fill: c.red)[$delta(x)$（面積1）])
  content((1.0 * sx, 0.45), anchor: "west", lab(size: 8pt, fill: c.orange)[$g_sigma (x)$])
  content((-1.75 * sx, 1.5), anchor: "center", lab(size: 10pt, fill: c.sub)[微分 $arrow.b$])
})

#opener(no: 8, title: [デルタ関数], subtitle: [1点に集中した量を、積分の中で扱う])

#goals(time: [80〜100分],
  [面積1の細く高い山の極限として#strong[デルタ関数]を作り、積分の中で関数の値を取り出す性質を使える],
  [#strong[階段関数]とデルタ関数の関係（微分と積分）を説明し、値が飛ぶ関数の導関数を求められる],
  [#strong[デルタ関数の変数変換]を使える。また、デルタ関数のフーリエ変換が1であることと、その逆変換の意味を説明できる],
)

#prereq[第7節（面積1のガウス関数、ガウス関数のフーリエ変換）、第5節（フーリエ変換、逆変換）、第6節（微分の変換）、第5巻第1節（力積）、第5巻第3節（重心）、第1巻第5節・第6節（微積分の基本定理、置換積分、部分積分）、第2巻第1節（1次の近似）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

バットでボールを打つと、ごく短い時間に大きな力がはたらき、ボールの運動量が変わります。力が何秒続いたか、そのあいだに力の大きさがどう変わったかの細かいことはわからなくても、運動量の変化は力積（力を時間で積分したもの）だけで決まります。

この「短い時間に集中した力」を、時間の幅0の極限として、式で書けると便利です。点とみなせる質量や電荷の密度も同じで、1点に集中しているのに、積分すると決まった質量や電荷になります。

第5節の「よくある誤解」では、いつまでもくり返す波（たとえば $cos k_0 x$）の波数の分布が、決まった波数の点（$plus.minus k_0$）だけに集まった、ふつうの関数では書けないものになると書きました。

この節では、第7節の面積1のガウス関数を細くしていった極限として、1点に集中した「関数」であるデルタ関数を作り、その使い方を整えます。

#recall(src: [第5節・第6節・第7節、第5巻第1節・第3節、第1巻第5節・第6節])[
  - 面積1のガウス関数（第7節）：$g_sigma (x) = upright(e)^(-x^2 \/ (2 sigma^2)) \/ (sigma sqrt(2 pi))$ は、どんな $sigma > 0$ でも面積が1で、幅が $sigma$ の山です。$upright(e)^(-x^2 \/ (2 sigma^2))$ のフーリエ変換は $sigma sqrt(2 pi) upright(e)^(-sigma^2 k^2 \/ 2)$ でした。
  - フーリエ変換（第5節・第6節）：変換と逆変換は次の式です。$f'$ の変換は $ii k tilde(f)$ でした（$f$ が連続で、遠くで0になるとき）。
    $ tilde(f)(k) = integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) dif x, quad f(x) = integral_(-infinity)^infinity tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) $
  - 力積と重心（第5巻第1節・第3節）：質量 $m$ の物体の運動量の変化は、力積 $integral F dif t$ に等しくなります。質点の重心は、$sum m_i x_i \/ sum m_i$ です。
  - 微積分の基本定理と積分の計算（第1巻第5節・第6節）：導関数の積分は、もとの関数の両端の値の差です。置換積分では、$dif x$ も積分区間も、新しい変数で書き直します。部分積分は次の式です。
    $ integral_a^b F'(x) G(x) dif x = [F G]_a^b - integral_a^b F(x) G'(x) dif x $
]

#part[細く高い山の極限]

#step(1, [瞬間の力を、細い山で表す])[
  時刻 $t_0$ のまわりの短い時間だけはたらく力を、面積1のガウス関数を使って
  $ F(t) = J g_sigma (t - t_0) $
  と表します。$sigma$ は力がはたらく時間の長さの目安で、力積は $integral F dif t = J$ で、$sigma$ によりません。$sigma$ を小さくすると、力は短く強くなりますが、運動量の変化 $J$ は同じです。

  運動を数秒の時間で見るなら、$sigma = 0.001$~s でも $0.0001$~s でも違いはわからないので、$sigma -> 0$ の極限で考えてよいはずです。

  図8.1は、$sigma$ を小さくしていったときの $g_sigma$ です。山はどんどん高く細くなりますが、面積はいつも1です。
]

#zu("8.1", fig81, [面積1のガウス関数 $g_sigma (x)$。$sigma = 1$（緑の点線）、$0.5$（青）、$0.2$（橙の破線）。$sigma$ を小さくすると、山は高く細くなるが、面積はいつも1。])

#step(2, [積分の中で、1点の値を取り出す])[
  連続な関数 $f$ に $g_sigma (x - a)$ をかけて積分すると、どうなるかを調べます。面積が1なので
  $ integral_(-infinity)^infinity f(x) g_sigma (x - a) dif x - f(a) = integral_(-infinity)^infinity [f(x) - f(a)] g_sigma (x - a) dif x $
  です。$f$ が連続なので、どんなに小さな正の数 $epsilon$ を選んでも、$a$ の十分近く（$|x - a| < d$ とします）では $|f(x) - f(a)| < epsilon$ です。

  右辺の積分を、この近くの部分と遠くの部分に分けます。
  - 近くの部分：$|f(x) - f(a)| < epsilon$ で、$g_sigma$ の面積は1以下なので、大きさは $epsilon$ より小さくなります。
  - 遠くの部分：$f$ の大きさがある数 $M$ をこえないとすると、$|f(x) - f(a)| <= 2 M$ です。$g_sigma$ の山は $sigma$ を小さくするほど $a$ に集まるので、$|x - a| >= d$ の部分の面積は、$sigma -> 0$ で0に近づきます。
  したがって、$sigma -> 0$ で、差は $epsilon$ より小さくなり、$epsilon$ はいくらでも小さく選べるので、差は0に近づきます。
  $ integral_(-infinity)^infinity f(x) g_sigma (x - a) dif x -> f(a) quad (sigma -> 0) $
  細い山は、$f$ の $x = a$ での値だけを取り出します。$f(x) = x$ や $upright(e)^x$ のように遠くで大きくなる $f$ でも、$g_sigma$ の裾はそれよりずっと速く小さくなるので、遠くの部分は同じように0に近づきます。
]

#definition(title: [定義　デルタ関数])[
  連続な関数 $f$ について
  $ integral_(-infinity)^infinity f(x) delta(x - a) dif x = f(a) $
  となるものを、#strong[デルタ関数]（delta function）$delta(x)$ と呼びます。左辺は、$delta$ を面積1の細く高い山（たとえば $g_sigma$）に置きかえて積分し、山の幅を0に近づけた極限の意味です。
]

#readeq[
  - #strong[意味]：$delta(x - a)$ は、$x = a$ に集中した、面積1の山です。$x != a$ では0で、全体の積分は1です（$f = 1$ とおく）。このような性質をもつふつうの関数はありません（$x != a$ で0のふつうの関数の積分は0です）。デルタ関数は、いつも積分の中で、細い山の極限として使います。
  - #strong[単位]：$integral delta(x) dif x = 1$ には単位がないので、$x$ が m なら、$delta(x)$ の単位は 1/m です。$J delta(t - t_0)$ は、$J$（N·s）に 1/s がかかって、力の単位 N になります。
  - #strong[山の形によらない]：ステップ2の考え方は、ガウス関数でなくても、面積1で幅が0に近づく山なら何でも使えます。たとえば、幅 $w$、高さ $1 \/ w$ の長方形でも、$w -> 0$ で同じ極限になります。
  - #strong[確かめ]：$f(x) = x$、$a = 2$ なら、$integral x delta(x - 2) dif x = 2$ です。$g_sigma (x - 2)$ は $x = 2$ について左右対称なので、$integral x g_sigma (x - 2) dif x = 2$ は、どんな $sigma$ でも成り立っています。
]

#example("read-15",title: [点の質量の密度])[
  $x$ 軸の上の $x_1$ に質量 $m_1$、$x_2$ に質量 $m_2$ の小さな玉があるとき、1 m あたりの質量（線密度）は
  $ lambda(x) = m_1 delta(x - x_1) + m_2 delta(x - x_2) $
  と書けます。全体の質量は、$f = 1$ の場合で $integral lambda dif x = m_1 + m_2$ です。重心は、$f(x) = x$ の場合を使って
  $ (integral x lambda(x) dif x) / (integral lambda(x) dif x) = (m_1 x_1 + m_2 x_2) / (m_1 + m_2) $
  で、第5巻第3節の質点の重心の式に一致します。連続体の積分の式が、点の質量にもそのまま使えます。
]

#part[階段関数]

#step(3, [デルタ関数を積分すると、階段になる])[
  デルタ関数を $-infinity$ から $x$ まで積分すると、$x < 0$ なら山が区間に入らないので0、$x > 0$ なら山全体が入るので1です。この関数を名づけます。
]

#definition(title: [定義　階段関数])[
  $ theta(x) = cases(1 & quad (x > 0), 0 & quad (x < 0)) $
  を、#strong[階段関数]（step function）と呼びます。$x = 0$ での値は決めません（1点の値は、積分に影響しないからです）。
]

#step(4, [階段関数の導関数はデルタ関数])[
  ステップ3から、$theta(x) = integral_(-infinity)^x delta(s) dif s$ です。微積分の基本定理を思い出すと、これは「$theta$ を微分すると $delta$」と読めます。

  $theta$ は $x = 0$ で値が飛ぶので、ふつうの意味では微分できません。そこで、$theta'$ を含む積分は、部分積分で $theta$ の積分に直したもので決める、と約束します。遠くで0になるなめらかな $f$ について
  $ integral_(-infinity)^infinity f(x) theta'(x) dif x = [f theta]_(-infinity)^infinity - integral_(-infinity)^infinity f'(x) theta(x) dif x = 0 - integral_0^infinity f'(x) dif x = f(0) $
  です（最後は、$integral_0^infinity f' dif x = f(infinity) - f(0) = -f(0)$）。これは $integral f delta dif x = f(0)$ と同じなので、$theta'(x) = delta(x)$ です。この約束は、なめらかな階段（$g_sigma$ の積分、図8.2）ではふつうの部分積分で、階段とその傾き $g_sigma$ は、$sigma -> 0$ でそれぞれ $theta$ と $delta$ になります。

  一般に、関数が $x = a$ で値を $J$ だけ飛ばす（右の値から左の値を引くと $J$）なら、その導関数には $J delta(x - a)$ が含まれます。

  たとえば、$t > 0$ で $upright(e)^(-gamma t)$、$t < 0$ で0の関数 $f(t) = theta(t) upright(e)^(-gamma t)$ は、$t = 0$ で値が1だけ飛ぶので
  $ f'(t) = delta(t) - gamma theta(t) upright(e)^(-gamma t) $
  です。
]

#zu("8.2", fig82, [上は、なめらかな階段（橙の破線、$g_sigma$ を積分したもの、$sigma = 0.3$）と階段関数 $theta(x)$（青）。下は、それぞれの導関数で、なめらかな階段の傾きの $g_sigma$（橙の破線）は、$sigma -> 0$ でデルタ関数（赤の矢印、面積1）になる。])

#example("read-16",title: [瞬間の力で動き出す玉])[
  なめらかな水平面に静止している質量 $m$ の玉に、時刻 $t_0$ に力積 $J$ を与えます。力は $F(t) = J delta(t - t_0)$ です。

  運動方程式 $m dif v \/ upright(d) t = F$ を、静止している時刻から $t$ まで積分すると
  $ m v(t) = J integral_(-infinity)^t delta(s - t_0) dif s = J theta(t - t_0) $
  なので、$v(t) = (J \/ m) theta(t - t_0)$ です。速さは、時刻 $t_0$ に0から $J \/ m$ に飛び、そのあと一定です。力のはたらき方の細かいことによらず、力積だけで運動が決まることが、式の形にそのまま表れています。
]

#part[デルタ関数の変数変換]

#step(5, [中身を数倍したデルタ関数])[
  $c != 0$ について、$delta(c x)$ を積分の中で調べます。$u = c x$ と置換すると、$c > 0$ なら
  $ integral_(-infinity)^infinity f(x) delta(c x) dif x = 1 / c integral_(-infinity)^infinity f(u / c) delta(u) dif u = 1 / c f(0) $
  です。$c < 0$ なら、置換で積分の上端と下端が入れかわるので、$c$ の代わりに $|c|$ が出ます。したがって、$delta(c x) = delta(x) \/ abs(c)$ です。

  $c = -1$ とおくと、$delta(-x) = delta(x)$ で、デルタ関数は偶関数です。山を横に $c$ 分の1に縮めると、面積も $c$ 分の1です。
]

#step(6, [中身が関数のデルタ関数])[
  $g(x)$ が $x = x_1, x_2, dots$ で0になり、そこでの傾き $g'(x_i)$ が0でないとします。$delta(g(x))$は、$g(x) = 0$となる点から離れたところでは0です。したがって、積分は各$x_i$のごく近くで積分した値の和です。

  $x_i$ の近くでは、1次の近似で $g(x) approx g'(x_i)(x - x_i)$ なので、ステップ5から
  $ delta(g(x)) approx delta(g'(x_i)(x - x_i)) = (delta(x - x_i)) / (|g'(x_i)|) $
  です。山の幅を0に近づけるにつれて、積分する範囲を各$x_i$のすぐ近くに絞れます。そこでは1次近似の誤差が$|x - x_i|$よりずっと小さいので、極限では近似の前後で積分の値が一致します。
]

#theorem(title: [定理　デルタ関数の変数変換])[
  $g(x)$ が0になる点 $x_i$ で、どれも $g'(x_i) != 0$ なら
  $ delta(g(x)) = sum_i (delta(x - x_i)) / (|g'(x_i)|) $
  です。特に、$delta(c x) = delta(x) \/ abs(c)$（$c != 0$）です。
]

#example("read-17",title: [$delta(x^2 - a^2)$])[
  $a > 0$ として、$g(x) = x^2 - a^2$ は $x = plus.minus a$ で0になり、$g'(x) = 2 x$ なので、$|g'(plus.minus a)| = 2 a$ です。定理から
  $ delta(x^2 - a^2) = (delta(x - a) + delta(x + a)) / (2 a) $
  です。たとえば、$integral_(-infinity)^infinity x^2 delta(x^2 - a^2) dif x = (a^2 + a^2) \/ (2 a) = a$ です。
]

#part[デルタ関数のフーリエ変換]

#step(7, [デルタ関数は、すべての波数を同じだけ含む])[
  デルタ関数のフーリエ変換は、値を取り出す性質から
  $ integral_(-infinity)^infinity delta(x) upright(e)^(-ii k x) dif x = upright(e)^0 = 1 $
  です。$delta(x - a)$ なら $upright(e)^(-ii k a)$ です。すべての波数が、同じ大きさで含まれています。幅0の山は、幅の反比例関係（第7節）の行きつく先で、$k$ での幅は限りなく広くなります。

  逆変換で戻すと $delta(x) = integral upright(e)^(ii k x) dif k \/ 2 pi$ となりそうですが、この積分は、ふつうの意味では収束しません。そこで、$1$ を、$sigma -> 0$ で1に近づく $upright(e)^(-sigma^2 k^2 \/ 2)$ に置きかえます。

  思い出そうの変換で両辺を $sigma sqrt(2 pi)$ で割ると、$g_sigma$ の変換が $upright(e)^(-sigma^2 k^2 \/ 2)$ なので、逆変換は
  $ integral_(-infinity)^infinity upright(e)^(-sigma^2 k^2 \/ 2) upright(e)^(ii k x) (dif k) / (2 pi) = g_sigma (x) $
  です。$sigma -> 0$ で、左辺の $upright(e)^(-sigma^2 k^2 \/ 2)$ は1に、右辺は $delta(x)$ に近づきます。収束しない積分 $integral upright(e)^(ii k x) dif k$ は、この極限の意味だと約束して
  $ integral_(-infinity)^infinity upright(e)^(ii k x) dif k = 2 pi delta(x) $
  と書きます。$x$ と $k$ の役を入れかえると、$integral upright(e)^(-ii (k - k') x) dif x = 2 pi delta(k - k')$ です（$k'$ は $k$ とは別の波数で、微分の印ではありません）。

  波数の違う波 $upright(e)^(ii k x)$ と $upright(e)^(ii k' x)$ の内積が、同じ極限の意味で、$k != k'$ では0（直交）で、$k = k'$ に集中した形になっています。クロネッカーのデルタの、連続な場合にあたります。
]

#misread[
  「$delta(x)$ は、$x = 0$ で値が無限大の関数」と覚えるだけでは不十分です。$2 delta(x)$ も $delta(2 x)$ も「$x = 0$ で無限大」ですが、$integral 2 delta(x) dif x = 2$、$integral delta(2 x) dif x = 1 \/ 2$ で、別のものです。

  デルタ関数で意味があるのは、山の面積（積分したときの値）です。
]

#stuck[
  #qa(
    [$x delta(x)$ のように、積分の外でデルタ関数を含む式が出てきたら、どう考えればよいですか。],
    [なめらかな関数 $f$ をかけて積分したら何になるかで判断します。$x delta(x)$ なら、$f(x) x$ の $x = 0$ での値を取り出すので
      $ integral_(-infinity)^infinity f(x) x delta(x) dif x = f(0) times 0 = 0 $
      なので、$x delta(x)$ は0と同じです。同じように考えると、連続な関数 $h$ をかけた $h(x) delta(x - a)$ は、$h(a) delta(x - a)$ と同じです。],
  )
]

#summary[$delta(x - a)$ は積分の中で $f(a)$ を取り出す、面積1の細い山の極限で、階段関数 $theta$ の導関数です。$delta(g(x)) = sum delta(x - x_i) \/ abs(g'(x_i))$、変換は1です。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  次の積分を求めなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-infinity)^infinity cos x thin delta(x - pi \/ 3) dif x$],
    [(2)　$integral_(-infinity)^infinity x^2 delta(2 x - 1) dif x$],
    [(3)　$integral_(-infinity)^infinity upright(e)^x delta(x^2 - 4) dif x$],
    [(4)　$integral_0^infinity delta(x + 1) dif x$],
  )
]

#exercise("s8.2", [8.2])[
  なめらかな水平面で、速さ $v_0$ で動いていた質量 $m$ の玉に、時刻 $t_0$ に進む向きと反対向きの力積 $J$（$J > 0$）を与えます。

  力は $F(t) = -J delta(t - t_0)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　速度 $v(t)$（はじめに進む向きを正とする）を、階段関数を使って書きなさい。],
    [(2)　玉がちょうど止まるのは、$J$ がいくらのときですか。そのときの運動エネルギーの変化を求めなさい。],
  )
]

#exercise("s8.3", [8.3])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$delta(x - a) + delta(x + a)$ のフーリエ変換を求め、$k$ の偶関数で実数であることを確かめなさい。],
    [(2)　$integral upright(e)^(-ii (k - k') x) dif x = 2 pi delta(k - k')$ を使って、$cos k_0 x$ のフーリエ変換を求めなさい。第5節の「よくある誤解」の内容と比べなさい。],
  )
]

#exercise("s8.4", [8.4])[
  $f(x) = theta(x) - theta(x - a)$（$a > 0$）について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f$ のグラフをかき、導関数 $f'$ をデルタ関数で書きなさい。],
    [(2)　$f'$ のフーリエ変換と、$f$ のフーリエ変換を定義の積分で求め、$f'$ の変換が $ii k tilde(f)(k)$ に等しいことを確かめなさい。],
  )
]

#deepdive[
  3次元のデルタ関数 $delta(bold(r)) = delta(x) delta(y) delta(z)$ は、点電荷の電荷の密度を表し、クーロンの法則の電場の発散を、原点まで含めて書くのに使います（第15巻第7節「逆2乗の場と点の湧き出し」）。

  量子力学では、デルタ関数の形のポテンシャルの問題（第39巻第6節「デルタ関数ポテンシャル」）や、運動量の決まった状態の大きさをそろえる約束（第40巻第6節「位置表示と運動量表示」）に、この節の $integral upright(e)^(ii k x) dif k = 2 pi delta(x)$ が現れます。

  変数変換の式は、動く点電荷のポテンシャルを求めるときに使います（第28巻第9節「動く点電荷のポテンシャル」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([デルタ関数を細く高い山の極限として作り、積分の中で値を取り出す性質を使える], [ステップ1・2、図8.1、デルタ関数の定義、式を読む、#study-ref("read-15")[解説例「点の質量の密度」]、よくある誤解、手が止まりやすいところ、確認問題8.1]),
  ([階段関数とデルタ関数の関係を説明し、値が飛ぶ関数の導関数を求められる], [ステップ3・4、階段関数の定義、図8.2、#study-ref("read-16")[解説例「瞬間の力で動き出す玉」]、確認問題8.2・8.4]),
  ([デルタ関数の変数変換を使え、デルタ関数のフーリエ変換とその逆変換の意味を説明できる], [ステップ5〜7、定理「デルタ関数の変数変換」、#study-ref("read-17")[解説例「$delta(x^2 - a^2)$」]、確認問題8.1・8.3]),
)

#nextsec([第9節　畳み込み])[
  この節で、デルタ関数を使うと、1点に集中した入力を式で書けるようになりました。次の節では、点の入力への応答（ぼやけ方）を、入力の各点について重ね合わせる計算（畳み込み）を作り、そのフーリエ変換が、ただのかけ算になることを示します。
]
]
