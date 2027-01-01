#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：f(x) = 0.3x² + 0.25 と直線 y = 1.2x。すきまは x = 2 で最大（1.2·2 − 1.45 = 0.95）。そこの接線は y = 1.2x − 0.95 で、直線と平行
#let fig-gap = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (sx, sy) = (1.35, 0.85)
  let f(x) = 0.3 * x * x + 0.25
  let p = 1.2
  line((-0.3, 0), (3.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15 * sy), (0, 4.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.35 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // すきま
  for x in (0.6, 1.0, 1.5, 2.5, 3.0, 3.4) {
    line((x * sx, f(x) * sy), (x * sx, p * x * sy), stroke: (paint: c.green, thickness: 0.7pt, dash: "dotted"))
  }
  line((2 * sx, f(2) * sy), (2 * sx, p * 2 * sy), stroke: (paint: c.green, thickness: 1.6pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.35))
  // 直線と接線とグラフ
  line((0, 0), (3.5 * sx, p * 3.5 * sy), stroke: (paint: c.orange, thickness: 1.1pt))
  line((-0.1 * sx, (-0.12 - 0.95) * sy), (3.5 * sx, (p * 3.5 - 0.95) * sy), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  fplot(f, -0.2, 3.62, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((2 * sx, f(2) * sy), radius: 0.055, fill: c.blue, stroke: none)
  line((2 * sx, 0), (2 * sx, f(2) * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((2 * sx, -0.08), anchor: "north", lab(size: 8pt)[$x(p)$])
  content((2 * sx - 0.12, 2.62 * sy), anchor: "south-east", lab(fill: c.green)[いちばん大きい \ すきま $g(p)$])
  content((3.5 * sx + 0.08, 4.28 * sy), anchor: "west", lab(fill: c.orange)[$y = p x$])
  content((3.62 * sx + 0.06, 3.72 * sy), anchor: "west", lab(fill: c.blue)[$y = f(x)$])
  content((3.5 * sx + 0.08, 3.1 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[傾き $p$ の接線])
  circle((0, -0.95 * sy), radius: 0.045, fill: c.orange, stroke: none)
  content((-0.22, -0.95 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$-g(p)$])
})

// 図2：f = x³/3（p = x²）。(a) x = 2, y = 1、(b) x = 2, y = 4、(c) x = 1, y = 3。青が f(x)、橙が g(y)
#let fig-area = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 0.62)
  let panel(ox, X, Y, name) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    let n = 40
    // f(x)：曲線の下、0〜X
    let lo = range(n + 1).map(i => { let x = X * i / n; (ox + x * sx, x * x * sy) })
    line((ox, 0), ..lo, (ox + X * sx, 0), close: true, fill: c.blue-l, stroke: none)
    // g(y)：曲線の左、0〜Y
    let hi = range(n + 1).map(i => { let y = Y * i / n; (ox + calc.sqrt(y) * sx, y * sy) })
    line((ox, 0), ..hi, (ox, Y * sy), close: true, fill: c.orange-l, stroke: none)
    line((ox - 0.15, 0), (ox + 2.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.15), (ox, 5.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2.75 * sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[横 $x$])
    content((ox, 5.0 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[縦 $p$])
    curve(x => (ox + x * sx, x * x * sy), 0, 2.16, stroke: (paint: c.ink, thickness: 1.1pt))
    rect((ox, 0), (ox + X * sx, Y * sy), fill: none, stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"))
    content((ox + X * sx, -0.08), anchor: "north", lab(size: 8pt)[$#X$])
    content((ox - 0.08, Y * sy), anchor: "east", lab(size: 8pt)[$#Y$])
    content((ox + 1.2 * sx, -0.62), anchor: "north", lab(size: 8.5pt, name))
  }
  panel(0, 2, 1, [(a) $x = 2$、$p = 1$])
  panel(4.5, 2, 4, [(b) $x = 2$、$p = 4$])
  panel(9.0, 1, 3, [(c) $x = 1$、$p = 3$])
  content((1.62 * sx, 0.72 * sy), lab(fill: c.blue)[$f$])
  content((0.3 * sx, 0.66 * sy), lab(fill: c.orange)[$g$])
  content((4.5 + 1.55 * sx, 1.0 * sy), lab(fill: c.blue)[$f$])
  content((4.5 + 0.6 * sx, 2.4 * sy), lab(fill: c.orange)[$g$])
  content((9.0 + 0.8 * sx, 0.28 * sy), lab(fill: c.blue)[$f$])
  content((9.0 + 0.5 * sx, 1.7 * sy), lab(fill: c.orange)[$g$])
  content((4.5 + 2.2 * sx, 4.75 * sy), anchor: "west", lab(size: 8pt)[$p = f'(x)$])
})

#solution([1], level: "hyojun", title: [ルジャンドル変換は「いちばん大きいすきま」], aim: [ルジャンドル変換を、最大値として言い直すこと。そこから出る不等式を、計算と面積の図の両方で読むこと。], fuda: "14-1, 14-2", back: [第1節のルジャンドル変換の定義と $g'(p) = x$、第2節のハミルトニアンの定義])[
  #plan[
    本編では、$g(p)$ を「接線が縦軸と交わる点」で読みました。ここでは、同じ $g(p)$ を「直線 $y = p x$ と、グラフとのすきまの最大値」として読みます。すきま $D(x)$ を $x$ で微分し、符号の変わり方を調べれば、最大になる場所が決まります。

    最大値は、ほかのどの $x$ での値よりも小さくありません。このことを式に書くと、そのまま不等式になります。(3) では、$g'(p) = x$ を使って $g$ を積分で書き、面積にします。
  ]
  #solve[
    #strong[(1)]　$p$ を止めて、$D(x) = p x - f(x)$ を $x$ で微分すると
    $ D'(x) = p - f'(x) $
    となります。$f'' > 0$ なので、$f'(x)$ は $x$ とともに増え続けます。そこで、$f'(x) = p$ となる $x$ を $x(p)$ と書くと、その左側では $f'(x) < p$ で $D' > 0$、右側では $f'(x) > p$ で $D' < 0$ です。

    つまり、$D(x)$ は $x(p)$ まで増え続け、そこから先は減り続けます。最大になるのは $x = x(p)$ の1か所だけで、最大値は
    $ D(x(p)) = p x(p) - f(x(p)) = g(p) $
    です。図1のように、すきまがいちばん大きいところでは、グラフの接線が直線 $y = p x$ と平行になっています。

    最大値はどの $x$ での値よりも小さくないので、どんな $x$ と $p$ を選んでも $p x - f(x) <= g(p)$ です。$f(x)$ を右辺に移すと
    $ p x <= f(x) + g(p) $
    となります。最大になる $x$ は1つだけなので、等号が成り立つのは、$x$ がその $x(p)$ のとき、つまり $p = f'(x)$ のときに限ります。
    #kotae[$D' = p - f'(x)$ が $x(p)$ で正から負に変わるので、最大値は $g(p)$。\ $p x <= f(x) + g(p)$ で、等号は $p = f'(x)$ のときだけ。]

    #zu([1], fig-gap, [直線 $y = p x$（橙の実線）とグラフ $y = f(x)$（青）のすきま（緑）。すきまは、グラフの接線（橙の破線）が直線と平行になる $x(p)$ で最大になる。接線は、直線をその分だけ下げたものなので、縦軸と $-g(p)$ で交わる。])

    #strong[(2)]　傾きは $p = f'(x) = x^(a - 1)$ です。両辺を $1 \/ (a - 1)$ 乗すると、$x = p^(1 \/ (a - 1))$ となります。$x^a = x dot x^(a - 1) = x p$ と書けるので、ルジャンドル変換は
    $ g(p) = p x - x^a / a = p x - (p x) / a = (1 - 1 / a) p x $
    とまとまります。ここに $x = p^(1 \/ (a - 1))$ を入れると、$p$ の指数は $1 + 1 \/ (a - 1) = a \/ (a - 1)$ です。この指数を $b$ とおくと
    $ 1 / b = (a - 1) / a = 1 - 1 / a, quad g(p) = (1 - 1 / a) p^b = p^b / b $
    となって、問題文の形になりました。1つめの式を移項すると、$1 \/ a + 1 \/ b = 1$ です。

    $a = 3$ では $1 \/ b = 2 \/ 3$ なので $b = 3 \/ 2$、$g(y) = (2 \/ 3) y^(3 \/ 2)$ です。(1) の不等式は、正の数 $x$、$y$ について
    $ x y <= x^3 / 3 + 2 / 3 y^(3 \/ 2) $
    となります。等号は $y = f'(x) = x^2$ のときです。2組の値を入れて比べます。
    - $(2, 1)$：左辺は2、右辺は $8 \/ 3 + 2 \/ 3 = 10 \/ 3 approx 3.3$ で、右辺のほうが大きくなります。
    - $(2, 4)$：左辺は8、右辺は $8 \/ 3 + (2 \/ 3) times 8 = 8$ で、等しくなります。$4 = 2^2$ なので、等号の条件を満たしています。
    #kotae[$b = a \/ (a - 1)$ で、$1 \/ a + 1 \/ b = 1$。$a = 3$ なら $x y <= x^3 \/ 3 + (2 \/ 3) y^(3 \/ 2)$。\ $(2, 1)$ では $2 < 10 \/ 3$、$(2, 4)$ では $8 = 8$。]

    #strong[(3)]　まず $f$ です。$f(0) = 0$ なので、$f$ は、導関数 $f'$ を0から $x$ まで積分したものです。積分の変数を $u$ と書くと
    $ f(x) = integral_0^x f'(u) dif u $
    で、これは曲線 $p = f'(x)$ の#strong[下]の、0から $x$ までの面積です。

    次に $g$ です。ルジャンドル変換では $g'(p) = x(p)$ が成り立ちます。また、$f'(0) = 0$ なので、傾き0になるのは $x = 0$ のところで、$g(0) = 0 times 0 - f(0) = 0$ です。したがって
    $ g(p) = integral_0^p x(s) dif s $
    と書けます（積分の変数を $s$ としました）。$x(s)$ は、高さ $s$ のところで、縦軸から曲線までの横の長さです。それを高さ0から $p$ まで足し合わせるので、$g(p)$ は曲線の#strong[左]の、高さ $p$ までの面積です。

    横が $x$、縦が $p$ の長方形と比べます（図2）。
    - 長方形の角がちょうど曲線の上にあるとき（$p = f'(x)$）：曲線が長方形を2つに分け、下の部分が $f$、左の部分が $g$ です。余りも重なりもないので、$p x = f(x) + g(p)$ です。
    - $p < f'(x)$ のとき：$f$ の面積が長方形の上へはみ出します。
    - $p > f'(x)$ のとき：$g$ の面積が長方形の右へはみ出します。
    どの場合も、2つの面積を合わせると長方形をすべておおい、はみ出した分だけ大きくなります。これが $p x <= f(x) + g(p)$ です。
    #kotae[$f(x)$ は曲線の下、$g(p)$ は曲線の左の面積。合わせると長方形をおおい、\ 余りが出ないのは、長方形の角が曲線の上にあるときだけ。]

    #zu([2], fig-area, [曲線 $p = f'(x)$ と、2つの面積（$f = x^3 \/ 3$ の場合）。青は $f(x)$、橙は $g(p)$、赤の破線は横 $x$、縦 $p$ の長方形。(a) では青が上へ、(c) では橙が右へはみ出す。(b) では、ちょうど長方形になる。])

    #strong[(4)]　$q$ を止めると、$U(q)$ は $v$ によらない数です。$p v - L$ を $v$ について平方完成します。
    $ p v - L = p v - 1 / 2 m v^2 + U(q) = p^2 / (2 m) + U(q) - 1 / 2 m (v - p / m)^2 $
    （右辺の2乗を展開すると、$-(1 \/ 2) m v^2 + p v - p^2 \/ (2 m)$ となって、もとに戻ります。）最後の項は0以下で、0になるのは $v = p \/ m$ のときだけです。したがって、最大値は $p^2 \/ (2 m) + U(q)$、つまりハミルトニアン $H$ です。最大になる条件 $v = p \/ m$ は、運動量の定義 $p = partial L \/ partial v = m v$ そのものです。

    $v = 1.1 p \/ m$ を入れると、最後の項は
    $ -1 / 2 m (0.1 times p / m)^2 = -0.01 times p^2 / (2 m) $
    です。速度を 10% まちがえても、結果は運動エネルギーの 1% しかずれません。最大のところではグラフが平らなので、1次のずれが消えて、ずれの2乗だけが残るからです。
    #kotae[$p v - L = H - (1 \/ 2) m (v - p \/ m)^2$ なので、最大値は $H$。\ 10% ずれた $v$ では、$H$ より $0.01 times p^2 \/ (2 m)$ だけ（運動エネルギーの 1%）小さい。]
  ]
  #verify(
    unit: [(4) の $p v$ は（kg·m/s）×（m/s）で J、$p^2 \/ (2 m)$ は、運動量の2乗（kg²·m²/s²）を kg で割るので、やはり J です。$p v - L$ と $H$ は、どちらもエネルギーの単位です。],
    limit: [(2) で $a = 2$ とすると $b = 2$ で、不等式は $x y <= x^2 \/ 2 + y^2 \/ 2$ になります。右辺から左辺を引くと $(x - y)^2 \/ 2 >= 0$ なので、たしかに成り立ち、等号は $y = x = f'(x)$ のときです。],
    number: [$a = 3$、$p = 1$ のすきまは $D(x) = x - x^3 \/ 3$ です。$x = 0.9$、1、1.1 で、値は 0.657、0.667、0.656 となり、$x = 1$ で最大です。最大値 $2 \/ 3$ は、$g(1) = (2 \/ 3) times 1$ と一致します。],
  )
  #pitfall[
    - (2) で、$f(x)$ に $x = p^(1 \/ (a - 1))$ を代入しただけの式を、ルジャンドル変換としてしまう誤りです。$a = 3$ なら $g(y)$ が $y^(3 \/ 2) \/ 3$ となり、$(2, 4)$ での右辺は $16 \/ 3 approx 5.3$ です。これは左辺の8より小さく、不等式が破れるので気づけます。$(2, 1)$ では右辺が3で不等式は成り立ってしまうので、こちらでは気づけません。
    - (1) の不等式で、$p$ はいつも $f'(x)$ のことだと思いこむ誤りです。それでは、いつも等号になってしまいます。不等式では、$x$ と $p$ は別々に選んだ2つの数です。(2) の $(2, 1)$ のように、$p != f'(x)$ の組を入れると違いが見えます。
    - (3) で、$g$ も曲線の下の面積だと思う誤りです。$f = x^2 \/ 2$ なら、下も左も同じ形の三角形で気づけませんが、$f = x^3 \/ 3$、$x = 2$ では、下が $8 \/ 3$、左が $16 \/ 3$ と違います。
  ]
  #further[
    $f'' < 0$ の関数なら、「最大」が「最小」に変わり、不等式の向きも逆になります。熱力学の自由エネルギーも、内部エネルギー $U$ から $T S$ を引いた $U - T S$ の、エントロピー $S$ を動かしたときの最小値です（第33巻第2節「自由エネルギー」）。こちらは、すきま $T S - U$ の最大値の符号を変えたので、最小値になります。$U$ のグラフは、$S$ について下に凸のままです。
  ]
]
