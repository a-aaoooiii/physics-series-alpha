#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：面積1のガウス関数 g_σ(x)。σ = 0.5（橙）、1（青）、2（緑）
#let gs(x, s) = calc.exp(-x * x / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.3 * sx, 0), (4.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 0.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.92 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$g_sigma (x)$])
  for k in (-4, -2, 2, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (s, col, d) in ((0.5, c.orange, "dashed"), (1, c.blue, none), (2, c.green, "dotted")) {
    fplot(x => gs(x, s), -4.2, 4.2, sx: sx, sy: sy, n: 240, stroke: (paint: col, thickness: 1.1pt, dash: d))
  }
  // σ = 1 の幅の印
  let h = calc.exp(-0.5) / calc.sqrt(2 * calc.pi)
  line((-1 * sx, h * sy), (1 * sx, h * sy), stroke: (paint: c.blue, thickness: 0.6pt),
    mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  content((1 * sx + 0.2, h * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$2 sigma$])
  content((0.62 * sx, 0.78 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$sigma = 0.5$])
  content((1.55 * sx, 0.33 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma = 1$])
  content((2.6 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$sigma = 2$])
})

// 図7.2：ガウス関数 e^{−x²/(2σ²)}（左）とそのフーリエ変換 σ√(2π) e^{−σ²k²/2}（右）。σ = 0.5（橙の破線）と σ = 2（青）
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.48
  let sy = 1.25
  line((-4.3 * sx, 0), (4.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.37 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  fplot(x => calc.exp(-x * x / (2 * 0.25)), -4.2, 4.2, sx: sx, sy: sy, n: 240, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(x => calc.exp(-x * x / (2 * 4)), -4.2, 4.2, sx: sx, sy: sy, n: 240, stroke: (paint: c.blue, thickness: 1.1pt))
  content((-0.06, sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$1$])
  let ox = 6.4
  let kx = 0.48
  let ky = 0.24
  line((ox - 4.3 * kx, 0), (ox + 4.6 * kx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.1), (ox, 6.6 * ky), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 4.65 * kx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((ox, 6.65 * ky), anchor: "south", lab(size: 8pt, fill: c.sub)[$tilde(f)(k)$])
  let r2p = calc.sqrt(2 * calc.pi)
  curve(k => (ox + kx * k, ky * 0.5 * r2p * calc.exp(-0.25 * k * k / 2)), -4.2, 4.2, n: 240, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  curve(k => (ox + kx * k, ky * 2 * r2p * calc.exp(-4 * k * k / 2)), -4.2, 4.2, n: 300, stroke: (paint: c.blue, thickness: 1.1pt))
  content((ox - 0.08, 2 * r2p * ky + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$5.0$])
  line((ox - 0.05, 2 * r2p * ky), (ox + 0.05, 2 * r2p * ky), stroke: st)
  for k in (-4, -2, 2, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    line((ox + k * kx, -0.06), (ox + k * kx, 0.06), stroke: st)
    content((ox + k * kx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
})

#opener(no: 7, title: [ガウス関数と幅], subtitle: [$x$ で狭いほど、$k$ で広い])

#goals(time: [90〜100分],
  [#strong[ガウス積分] $integral upright(e)^(-a x^2) dif x = sqrt(pi \/ a)$ を、平面の重積分に直して導ける],
  [ガウス関数のフーリエ変換がガウス関数になることを示し、$x$ と $k$ の#strong[幅の反比例関係]を説明できる],
  [#strong[ガンマ関数]の性質 $Gamma(n + 1) = n!$、$Gamma(1 \/ 2) = sqrt(pi)$ を導き、積分の計算に使える],
)

#prereq[第5節（フーリエ変換）、第6節（フーリエ変換の性質、積分記号下の微分）、第5巻第6節・第7節（重積分、極座標、球座標）、第3巻第2節・第4節（変数分離、積分因子）、第1巻第6節（置換積分、部分積分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

$upright(e)^(-a x^2)$ の形の関数（ガウス関数、Gaussian function）は、物理のあちこちに現れます。

くり返し測ったときの測定値のばらつき、気体の分子の速度の $x$ 成分の分布、レーザー光の断面の明るさ、量子力学の調和振動子のいちばん低いエネルギーの状態は、どれもこの形です。

こうした量を計算するには、ガウス関数の積分と、そのフーリエ変換が欠かせません。

ところが、$upright(e)^(-x^2)$ の原始関数は、これまでに知っている関数の組み合わせでは書けません。この節では、1次元の積分を2乗して平面の重積分に直すという方法で、積分の値を求めます。

次に、第6節の $k$ での微分を使って、ガウス関数のフーリエ変換がまたガウス関数になることを示します。

第5・6節で見た「狭い形ほど、広い範囲の波数を含む」という関係が、ガウス関数では、幅の積が一定という、正確な形になります。

最後に、ガウス積分の仲間として、階乗を広げたガンマ関数を作ります。

#recall(src: [第5節・第6節、第5巻第6節、第3巻第2節、第1巻第6節])[
  - 重積分と極座標（第5巻第6節）：平面の領域の上の重積分 $integral.double f dif A$ は、極座標 $(r, phi)$ では、面積の小片が $dif A = r dif r dif phi$ になります。$f$ が $r$ だけで決まるなら、$integral.double f dif A = integral_0^(2 pi) integral f(r) r dif r dif phi$ です。
  - 置換積分と部分積分（第1巻第6節）：置換すると、$dif x$ も積分区間も書き直します。部分積分は $integral F' G dif x = [F G] - integral F G' dif x$ です。
  - 変数分離（第3巻第2節）：$dif y \/ upright(d) x = g(x) y$ の形の微分方程式は、変数を左右に分けて積分して解きます。
  - フーリエ変換と、その性質（第5節・第6節）：$tilde(f)(k) = integral f upright(e)^(-ii k x) dif x$ です。$f(c x)$ の変換は $(1 \/ abs(c)) tilde(f)(k \/ c)$ でした。積分記号下の微分は、$|partial g \/ partial k|$ を $k$ によらない積分できる関数でおさえられれば使えました。また、$lambda > 0$ で $integral_0^infinity x^n upright(e)^(-lambda x) dif x = n! \/ lambda^(n + 1)$ でした。
]

#part[ガウス積分]

#step(1, [2乗して、平面の積分にする])[
  次の積分 $I$ を求めます。
  $ I = integral_(-infinity)^infinity upright(e)^(-x^2) dif x $
  被積分関数は正なので、$I > 0$ です。積分の変数の名前は何でもよいので、同じ積分を $y$ で書いたものとかけ合わせると
  $ I^2 = integral_(-infinity)^infinity upright(e)^(-x^2) dif x integral_(-infinity)^infinity upright(e)^(-y^2) dif y = integral.double upright(e)^(-(x^2 + y^2)) dif A $
  で、平面全体の上の重積分になります（$upright(e)^(-x^2) upright(e)^(-y^2) = upright(e)^(-(x^2 + y^2))$ です）。被積分関数は、原点からの距離 $r$ だけで決まるので、極座標が使えます。
  $ I^2 = integral_0^(2 pi) dif phi integral_0^infinity upright(e)^(-r^2) r dif r = 2 pi [- upright(e)^(-r^2) / 2]_0^infinity = 2 pi times 1 / 2 = pi $
  です。$r$ が1つかかったおかげで、$-upright(e)^(-r^2) \/ 2$ という原始関数が見つかりました。したがって、$I = sqrt(pi)$ です。
]

#step(2, [平面全体の積分を、極限で確かめる])[
  ステップ1の「平面全体の上の重積分」は、範囲を広げていった極限の意味です。範囲を正方形で広げても円で広げても同じ値になることを確かめます。

  被積分関数は正なので、範囲が広いほど積分は大きくなります。1辺 $2 R$ の正方形の上の積分は、ステップ1と同じように2つの積分の積に分かれます。

  この正方形は、半径 $R$ の円を含み、半径 $sqrt(2) R$ の円に含まれるので
  $ integral_0^(2 pi) integral_0^R upright(e)^(-r^2) r dif r dif phi <= (integral_(-R)^R upright(e)^(-x^2) dif x)^2 <= integral_0^(2 pi) integral_0^(sqrt(2) R) upright(e)^(-r^2) r dif r dif phi $
  です。左端は $pi (1 - upright(e)^(-R^2))$、右端は $pi (1 - upright(e)^(-2 R^2))$ で、$R -> infinity$ でどちらも $pi$ に近づきます。はさまれた真ん中も $pi$ に近づき、真ん中は $R -> infinity$ で $I^2$ になるので、$I^2 = pi$ です。
]

#theorem(title: [定理　ガウス積分])[
  $a > 0$ について
  $ integral_(-infinity)^infinity upright(e)^(-a x^2) dif x = sqrt(pi / a) $
  です。$u = sqrt(a) x$ と置換すると、$dif x$ は $dif u \/ sqrt(a)$ に変わり、ステップ1の $I = sqrt(pi)$ を $sqrt(a)$ で割ったものになります。

  この積分を、#strong[ガウス積分]（Gaussian integral）と呼びます。
]

#readeq[
  - #strong[意味]：高さ1の山 $upright(e)^(-a x^2)$ の面積です。$a$ が大きいほど山は細く、面積は $1 \/ sqrt(a)$ に比例して小さくなります。
  - #strong[単位]：$x$ が m なら、指数が単位のない数になるように、$a$ の単位は 1/m² です。$sqrt(pi \/ a)$ の単位は m で、面積（高さ1 × 長さ）の単位と合います。
  - #strong[確かめ]：$a = 1$ では $sqrt(pi) approx 1.77$ です。$upright(e)^(-x^2)$ は $|x| = 1$ で $0.37$ まで下がる山なので、高さ1、幅2の長方形の面積2より少し小さい値は、グラフの見た目と合います。
]

#step(3, [面積1のガウス関数と、その幅])[
  正の数 $sigma$ について、ガウス積分で $a = 1 \/ (2 sigma^2)$ とすると、面積は $sqrt(2 pi sigma^2) = sigma sqrt(2 pi)$ なので
  $ g_sigma (x) = 1 / (sigma sqrt(2 pi)) upright(e)^(-x^2 \/ (2 sigma^2)) $
  は、面積が1のガウス関数です（図7.1）。$x = plus.minus sigma$ で、高さはまん中の $upright(e)^(-1 \/ 2) approx 0.61$ 倍になります。この節では、$upright(e)^(-x^2 \/ (2 sigma^2))$ の形の山の#strong[幅]を、中心からこの高さまでの片側の距離 $sigma$ で表します。

  $sigma$ を2倍にすると、山の横幅は2倍、高さは半分になり、面積は1のままです。

  $x^2$ をかけた積分も求めておきます。$integral upright(e)^(-a x^2) dif x = sqrt(pi) a^(-1 \/ 2)$ の両辺を $a$ で微分すると（積分記号下の微分。$|partial \/ partial a space upright(e)^(-a x^2)| = x^2 upright(e)^(-a x^2)$ は、$a >= a_0 > 0$ の範囲で $x^2 upright(e)^(-a_0 x^2)$ でおさえられます）
  $ integral_(-infinity)^infinity x^2 upright(e)^(-a x^2) dif x = sqrt(pi) / 2 a^(-3 \/ 2) = 1 / (2 a) sqrt(pi / a) $
  です。$a = 1 \/ (2 sigma^2)$ では、$integral x^2 g_sigma dif x = sigma^2$ です。$g_sigma$ を重みにした $x^2$ の平均が $sigma^2$ になることも、$sigma$ が山の広がりを表すことを示しています。
]

#zu("7.1", fig71, [面積1のガウス関数 $g_sigma (x)$。$sigma = 0.5$（橙の破線）、$1$（青）、$2$（緑の点線）。$x = plus.minus sigma$ で高さはまん中の約0.61倍になる（青の矢印は $sigma = 1$ のときの左右の間隔 $2 sigma$。中心から片側までが $sigma$）。])

#part[ガウス関数のフーリエ変換]

#step(4, [$k$ で微分して、微分方程式を作る])[
  $a > 0$ として、$f(x) = upright(e)^(-a x^2)$ のフーリエ変換
  $ tilde(f)(k) = integral_(-infinity)^infinity upright(e)^(-a x^2) upright(e)^(-ii k x) dif x $
  を求めます。$integral |x| upright(e)^(-a x^2) dif x$ は有限なので、第6節の積分記号下の微分が使えて
  $ (dif tilde(f)) / (dif k) = integral_(-infinity)^infinity (-ii x) upright(e)^(-a x^2) upright(e)^(-ii k x) dif x $
  です。$dif \/ upright(d) x space upright(e)^(-a x^2) = -2 a x upright(e)^(-a x^2)$ なので、$-ii x upright(e)^(-a x^2) = (ii \/ 2 a) dif \/ upright(d) x space upright(e)^(-a x^2)$ と書けます。部分積分すると、両端の項は $upright(e)^(-a x^2) -> 0$ で0なので
  $ (dif tilde(f)) / (dif k) = ii / (2 a) [- integral_(-infinity)^infinity upright(e)^(-a x^2) (-ii k) upright(e)^(-ii k x) dif x] = ii / (2 a) times ii k tilde(f)(k) = - k / (2 a) tilde(f)(k) $
  です。
]

#step(5, [微分方程式を解く])[
  $dif tilde(f) \/ upright(d) k = -(k \/ 2 a) tilde(f)$ は変数分離の形なので、両辺を $tilde(f)$ で割って積分すれば、答えは $tilde(f) = C upright(e)^(-k^2 \/ (4 a))$（$C$ は定数）の形になりそうです。

  ただ、割るには $tilde(f) != 0$ が必要で、それはまだわかりません。そこで、第3巻第4節の積分因子と同じように、$G(k) = tilde(f)(k) upright(e)^(k^2 \/ (4 a))$ が一定であることを、割らずに確かめます。微分すると
  $ (dif G) / (dif k) = ((dif tilde(f)) / (dif k) + k / (2 a) tilde(f)) upright(e)^(k^2 \/ (4 a)) = 0 $
  なので、$G$ は一定で、$G(k) = G(0) = tilde(f)(0)$ です。$tilde(f)(0) = integral upright(e)^(-a x^2) dif x = sqrt(pi \/ a)$ はガウス積分なので
  $ tilde(f)(k) = sqrt(pi / a) upright(e)^(-k^2 \/ (4 a)) $
  です。
]

#theorem(title: [定理　ガウス関数のフーリエ変換])[
  $a > 0$ について、$upright(e)^(-a x^2)$ のフーリエ変換は $sqrt(pi \/ a) upright(e)^(-k^2 \/ (4 a))$ です。$a = 1 \/ (2 sigma^2)$ とおくと
  $ upright(e)^(-x^2 \/ (2 sigma^2)) quad "の変換は" quad sigma sqrt(2 pi) upright(e)^(-sigma^2 k^2 \/ 2) $
  で、ガウス関数のフーリエ変換は、またガウス関数です。
]

#part[幅の反比例関係]

#step(6, [幅の積は一定])[
  定理の右側を $upright(e)^(-k^2 \/ (2 (1 \/ sigma)^2))$ と書き直すと、$k$ の世界でのガウス関数の幅は $1 \/ sigma$ です。$x$ での幅 $sigma$ と、$k$ での幅 $1 \/ sigma$ の積は
  $ sigma times 1 / sigma = 1 $
  で、$sigma$ によりません（図7.2）。$x$ で狭い山ほど、$k$ では広い山になり、その積は一定です。

  ガウス関数でない形でも、第6節ののばす・縮める性質から、形を横に $c$ 分の1に縮めると変換は横に $c$ 倍に広がるので、幅の積は形を縮めても変わりません。積の値は、形と幅の決め方で決まります。
]

#definition(title: [定義　幅の反比例関係])[
  関数 $f(x)$ の $x$ での幅 $Delta x$ と、フーリエ変換 $tilde(f)(k)$ の $k$ での幅 $Delta k$ の積が、$f$ を縮めたりのばしたりしても変わらず、形と幅の決め方だけで決まる一定の値になることを、#strong[幅の反比例関係]と呼びます。

  $upright(e)^(-x^2 \/ (2 sigma^2))$ の形で、幅を $sigma$ で表すと、$Delta x Delta k = 1$ です。
]

#zu("7.2", fig72, [ガウス関数 $upright(e)^(-x^2 \/ (2 sigma^2))$（左）と、そのフーリエ変換 $sigma sqrt(2 pi) upright(e)^(-sigma^2 k^2 \/ 2)$（右）。$sigma = 0.5$（橙の破線）は $x$ で狭く $k$ で広い。$sigma = 2$（青）は $x$ で広く $k$ で狭い。])

#example("read-12",title: [ガウス関数の形で区切られた波])[
  波数 $k_0$ の波に、幅 $sigma$ のガウス関数の形のふくらみをかけた、長さの限られた波の列
  $ f(x) = upright(e)^(-x^2 \/ (2 sigma^2)) upright(e)^(ii k_0 x) $
  を考えます。第6節の、$upright(e)^(ii k_0 x)$ をかけると変換が $k_0$ だけずれる性質から
  $ tilde(f)(k) = sigma sqrt(2 pi) upright(e)^(-sigma^2 (k - k_0)^2 \/ 2) $
  で、波数の分布は $k_0$ を中心とする幅 $1 \/ sigma$ のガウス関数です。波長 $lambda_0 = 2 pi \/ k_0$ がはっきり決まった波（$Delta k = 1 \/ sigma$ が $k_0$ に比べて小さい波）を作るには
  $ (Delta k) / k_0 = 1 / (sigma k_0) = lambda_0 / (2 pi sigma) $
  を小さくする、つまり、ふくらみの幅 $sigma$ を、波長より十分長くしなければなりません。短く区切られた波ほど、波長（波数）はぼやけます。
]

#part[ガンマ関数]

#step(7, [階乗を、整数でない数へ広げる])[
  第6節で、$integral_0^infinity x^n upright(e)^(-x) dif x = n!$ でした（$lambda = 1$）。この積分の $n$ を、整数でない数に置きかえたものを考えます。
]

#definition(title: [定義　ガンマ関数])[
  $s > 0$ について
  $ Gamma(s) = integral_0^infinity x^(s - 1) upright(e)^(-x) dif x $
  を、#strong[ガンマ関数]（gamma function）と呼びます。
]

#step(8, [ガンマ関数の性質])[
  $s > 0$ なら、$x -> 0$ の近くで $x^(s - 1)$ の積分は有限で、$x -> infinity$ では $upright(e)^(-x)$ が速く小さくなるので、積分は収束します。

  + $Gamma(1) = integral_0^infinity upright(e)^(-x) dif x = 1$ です。
  + 部分積分で、$upright(e)^(-x)$ を $-upright(e)^(-x)$ の導関数と見ると
    $ Gamma(s + 1) = integral_0^infinity x^s upright(e)^(-x) dif x = [-x^s upright(e)^(-x)]_0^infinity + s integral_0^infinity x^(s - 1) upright(e)^(-x) dif x = s Gamma(s) $
    です（$s > 0$ なので、$x = 0$ でも $x -> infinity$ でも、$x^s upright(e)^(-x)$ は0です）。
  + 2をくり返すと、正の整数 $n$ で $Gamma(n + 1) = n Gamma(n) = n (n - 1) dots.c 1 dot Gamma(1) = n!$ です。$n = 0$ では $Gamma(1) = 1$ で、$0! = 1$ の約束と合います。
  + $Gamma(1 \/ 2)$ は、$x = u^2$（$dif x = 2 u dif u$）と置換すると、$x^(-1 \/ 2) = 1 \/ u$ なので
    $ Gamma(1 / 2) = integral_0^infinity 1 / u upright(e)^(-u^2) 2 u dif u = 2 integral_0^infinity upright(e)^(-u^2) dif u = sqrt(pi) $
    です（$0$ から $infinity$ までの積分は、ガウス積分の半分です）。2の性質を使うと、次の値も求まります。
    $ Gamma(3 / 2) = 1 / 2 Gamma(1 / 2) = sqrt(pi) / 2, quad Gamma(5 / 2) = 3 / 2 Gamma(3 / 2) = (3 sqrt(pi)) / 4 $
]

#readeq[
  - #strong[意味]：$Gamma(s + 1)$ は、階乗 $s!$ を、整数でない $s$ にも広げたものです。たとえば、$s = 1 \/ 2$ の「階乗」にあたる $Gamma(3 \/ 2) = sqrt(pi) \/ 2 approx 0.89$ は、$0! = 1! = 1$ より少し小さい値です。
  - #strong[確かめ]：$Gamma(2) = integral_0^infinity x upright(e)^(-x) dif x = 1$ で、$1! = 1$ と一致します。
]

#example("read-13",title: [ガンマ関数で積分を求める])[
  $integral_0^infinity x^2 upright(e)^(-x^2) dif x$ を求めます。$t = x^2$ と置換すると、$x = t^(1 \/ 2)$ で、$dif x$ は $dif t \/ (2 sqrt(t))$ に変わるので
  $ integral_0^infinity x^2 upright(e)^(-x^2) dif x = integral_0^infinity t upright(e)^(-t) (dif t) / (2 sqrt(t)) = 1 / 2 integral_0^infinity t^(1 \/ 2) upright(e)^(-t) dif t = 1 / 2 Gamma(3 / 2) = sqrt(pi) / 4 $
  です。ステップ3の式で $a = 1$ とした $integral_(-infinity)^infinity x^2 upright(e)^(-x^2) dif x = sqrt(pi) \/ 2$ の半分（被積分関数は偶関数）で、一致します。
]

#misread[
  「$Gamma(n) = n!$」は誤りです。$Gamma(n) = (n - 1)!$ で、$n!$ になるのは $Gamma(n + 1)$ です。定義の $x^(s - 1)$ の「$- 1$」の分だけ、1つずれています。

  たとえば $Gamma(4) = 3! = 6$ です。
]

#stuck[
  #qa(
    [ステップ1で、$integral upright(e)^(-x^2) dif x$ と $integral upright(e)^(-y^2) dif y$ の積を、なぜ重積分にしてよいのですか。],
    [$x$ の積分の値は $y$ を含まない定数なので、$y$ の積分の中に入れられます。$integral (integral upright(e)^(-x^2) dif x) upright(e)^(-y^2) dif y = integral integral upright(e)^(-x^2) upright(e)^(-y^2) dif x dif y$ で、これは第5巻第6節の累次積分の形の重積分です。範囲が平面全体であることは、ステップ2の極限で確かめました。],
  )
]

#summary[$integral upright(e)^(-a x^2) dif x = sqrt(pi \/ a)$ で、ガウス関数の変換はガウス関数、$x$ と $k$ の幅の積は一定です。$Gamma(s) = integral_0^infinity x^(s - 1) upright(e)^(-x) dif x$ は、$Gamma(n + 1) = n!$、$Gamma(1 \/ 2) = sqrt(pi)$ です。]

#exercise("E7-0", [波数の幅から長さを読む],kind:[例題])[
$f(x)=upright(e)^(-x^2 \/ (2 sigma^2))$、$sigma>0$ です。変換の大きさが中心の値の $upright(e)^(-1 \/ 2)$ 倍になる正の波数は $4$~$"mm"^(-1)$ でした。$sigma$ を求め、$f$ を横に2倍にのばしたとき、この波数がどうなるか答えましょう。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  次の積分を求めなさい（$b$ は実数、$c > 0$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-infinity)^infinity upright(e)^(-(x - b)^2 \/ c) dif x$],
    [(2)　$integral_(-infinity)^infinity x^2 upright(e)^(-x^2 \/ 2) dif x$],
    [(3)　$integral_(-infinity)^infinity upright(e)^(-x^2 + 2 x) dif x$（指数を、$(x - 1)^2$ を使った形に直す）],
  )
]

#exercise("s7.2", [7.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$upright(e)^(-x^2 \/ 2)$ のフーリエ変換を求め、変換も同じ形のガウス関数（定数倍を除く）であることを確かめなさい。],
    [(2)　波 $upright(e)^(-x^2 \/ (2 sigma^2)) upright(e)^(ii k_0 x)$ で、$k_0 = 2 pi \/ lambda_0$ とします。$sigma = 2.0$~μm、波長 $lambda_0 = 0.50$~μm のとき、$k_0$、$Delta k = 1 \/ sigma$、$Delta k \/ k_0$ を求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  ガンマ関数を使って、次の値を求めなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Gamma(5)$],
    [(2)　$Gamma(7 \/ 2)$],
    [(3)　$integral_0^infinity sqrt(x) upright(e)^(-x) dif x$],
    [(4)　$integral_0^infinity x^4 upright(e)^(-x^2) dif x$],
  )
]

#exercise("s7.4", [7.4])[
  3次元の空間全体の積分 $integral.triple upright(e)^(-(x^2 + y^2 + z^2)) dif V$ を、次の2つの方法で求め、一致することを確かめなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$x$、$y$、$z$ の3つのガウス積分の積として。],
    [(2)　球座標で、半径 $r$ と $r + dif r$ の球殻の体積 $4 pi r^2 dif r$ を使って（$Gamma(3 \/ 2) = sqrt(pi) \/ 2$ を使ってよい）。],
  )
]

#deepdive[
  ガウス積分とガンマ関数は、統計力学で気体の分子の運動を数えるとき（第36巻第3節「理想気体の分配関数」）や、多くの次元の球の体積を求めるとき（第35巻第6節「理想気体を数える」）に使います。

  幅の反比例関係は、量子力学では、位置の広がりと運動量の広がりの積に下限があるという不確定性関係になり、この節の#study-ref("read-12")[解説例「ガウス関数の形で区切られた波」]のようにガウス関数の形で区切られた波が、その下限の積をもちます（第39巻第8節「不確定性関係」）。

  このとき、幅は、ここでの $sigma$ とは少し違う決め方（2乗した $|f|^2$ のばらつき）で測ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ガウス積分を、平面の重積分に直して導ける], [ステップ1〜3、定理「ガウス積分」、式を読む、図7.1、手が止まりやすいところ、確認問題7.1・7.4]),
  ([ガウス関数のフーリエ変換がガウス関数になることを示し、幅の反比例関係を説明できる], [ステップ4〜6、定理「ガウス関数のフーリエ変換」、幅の反比例関係の定義、図7.2、#study-ref("read-12")[解説例「ガウス関数の形で区切られた波」]、確認問題7.2]),
  ([ガンマ関数の性質を導き、積分の計算に使える], [ステップ7・8、ガンマ関数の定義、式を読む、#study-ref("read-13")[解説例「ガンマ関数で積分を求める」]、よくある誤解、確認問題7.3・7.4]),
)

#nextsec([第8節　デルタ関数])[
  この節で、面積1のガウス関数 $g_sigma$ は、$sigma$ を小さくすると、高く細い山になりました。次の節では、$sigma -> 0$ の極限を考えて、1点に集中した「関数」であるデルタ関数を作ります。

  点の質量、瞬間の力、ただ1つの波数をもつ波を扱うための道具です。
]
]
