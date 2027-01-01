#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：複素平面の上の e^{iθ}（青）と e^{−iθ}（橙）。2つの和は実軸の上の 2 cos θ（赤）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.9, 0), (3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.95), (0, 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実部])
  content((0, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[虚部])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let th = 0.75
  let A = (R * calc.cos(th), R * calc.sin(th))
  let B = (R * calc.cos(th), -R * calc.sin(th))
  arr((0, 0), A, color: c.blue, w: 1.1pt)
  arr((0, 0), B, color: c.orange, w: 1.1pt)
  // 平行四辺形
  line(A, (2 * R * calc.cos(th), 0), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  line(B, (2 * R * calc.cos(th), 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  arr((0, 0), (2 * R * calc.cos(th), 0), color: c.red, w: 1.3pt)
  content((A.at(0) + 0.08, A.at(1) + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$upright(e)^(ii theta)$])
  content((B.at(0) + 0.08, B.at(1) - 0.05), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$upright(e)^(-ii theta)$])
  content((2 * R * calc.cos(th) + 0.05, 0.12), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$2 cos theta$])
  // 角の印
  arc((0.55, 0), start: 0deg, stop: th * 180deg / calc.pi, radius: 0.55, stroke: (paint: c.blue, thickness: 0.6pt))
  content((0.72 * calc.cos(th / 2), 0.72 * calc.sin(th / 2)), anchor: "west", lab(size: 8pt, fill: c.blue)[$theta$])
  arc((0.55, 0), start: 0deg, stop: -th * 180deg / calc.pi, radius: 0.55, stroke: (paint: c.orange, thickness: 0.6pt))
  content((0.72 * calc.cos(th / 2), -0.72 * calc.sin(th / 2)), anchor: "west", lab(size: 8pt, fill: c.orange)[$-theta$])
  content((-R * 0.72, R * 0.95), anchor: "south-east", lab(size: 8pt, fill: c.sub)[半径1の円])
})

// 図3.2：N = 8 の点の上では、cos(2πn/8)（青）と cos(2π·9n/8)（橙）は同じ値になる
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.9
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-0.3, 0), P(8.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -1.3), P(0, 1.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(8.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$n$])
  for k in range(1, 9) {
    line(P(k, -0.06), P(k, 0.06), stroke: st)
    line(P(k, -1.12), P(k, -1.18), stroke: st)
    content(P(k, -1.22), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line(P(0, -1.15), P(8.2, -1.15), stroke: (paint: c.sub, thickness: 0.4pt))
  content(P(0, -1.22), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content(P(-0.12, 1), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content(P(-0.12, -1), anchor: "east", lab(size: 8pt, fill: c.sub)[$-1$])
  fplot(x => calc.cos(2 * calc.pi * 9 * x / 8), 0, 8, sx: sx, sy: sy, n: 700, stroke: (paint: c.orange, thickness: 0.5pt))
  fplot(x => calc.cos(2 * calc.pi * x / 8), 0, 8, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  for k in range(0, 9) {
    circle(P(k, calc.cos(2 * calc.pi * k / 8)), radius: 0.08, fill: c.red, stroke: none)
  }
})

#opener(no: 3, title: [複素フーリエ級数], subtitle: [$cos$ と $sin$ を、ひとつの $upright(e)^(ii k x)$ にまとめる])

#goals(time: [80〜100分],
  [#strong[複素フーリエ級数]の係数 $c_n$ を積分で求め、$a_n$、$b_n$ との関係を説明できる],
  [関数の微分と平行移動が、係数のかけ算になることを示せる],
  [輪のようにつながった $N$ 個の点の値を、#strong[離散フーリエ変換]で成分に分け、もとに戻せる],
)

#prereq[第2節（フーリエ級数、波数）、第2巻第7節（オイラーの公式）、第8巻第10節（複素数の値の関数の内積）、第9巻第9節（輪の列の基準振動と、その直交）、第2巻第5節（等比級数）、第1巻第6節（部分積分、置換積分）、第8巻第4節・第7節（基底、直交するベクトルは1次独立）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

フーリエ級数は、$cos$ と $sin$ の2種類の部品を使います。ところが、この2つは扱いにくいところがあります。

$cos$ を微分すると $-sin$ に、$sin$ を微分すると $cos$ に入れかわります。形を $a$ だけずらすと、$cos k(x - a) = cos k a cos k x + sin k a sin k x$ のように、2つが混ざります。

第3巻第7節では、振動を複素数 $upright(e)^(-ii omega t)$ で表すと、微分がかけ算になり、計算がずっと楽になりました。

この節では、同じように、$cos$ と $sin$ をオイラーの公式で $upright(e)^(ii k x)$ にまとめた級数（複素フーリエ級数）を作ります。

部品が1種類になり、微分も平行移動も、係数に数をかけるだけになります。さらに、第9巻第9節の、輪のようにつながったおもりの列のずれを基準振動に分ける計算が、点の数が有限個のときの同じ形の式（離散フーリエ変換）であることを見ます。

#recall(src: [第2節、第2巻第5節・第7節、第8巻第10節、第9巻第9節])[
  - オイラーの公式（第2巻第7節）：$upright(e)^(ii theta) = cos theta + ii sin theta$ です。$theta$ を $-theta$ に変えた式と足し引きすると、$cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) \/ 2$、$sin theta = (upright(e)^(ii theta) - upright(e)^(-ii theta)) \/ (2 ii)$ です。$upright(e)^(ii theta)$ の共役は $upright(e)^(-ii theta)$、大きさは1で、$k$ が定数なら $dif \/ upright(d) x space upright(e)^(ii k x) = ii k upright(e)^(ii k x)$ です。
  - 複素数の値の関数の内積（第8巻第10節）：左の関数の共役をとって、次のように決めました。
    $ chevron.l f, g chevron.r = integral overline(f(x)) g(x) dif x $
  - フーリエ級数（第2節）：周期 $2 L$ の関数を、定数の項 $a_0 \/ 2$ と、波数 $k_n = n pi \/ L$ の部品 $a_n cos k_n x$、$b_n sin k_n x$ の和で書きました。係数は次の式です。
    $ a_n = 1 / L integral_(-L)^L f(x) cos k_n x dif x, quad b_n = 1 / L integral_(-L)^L f(x) sin k_n x dif x $
  - 輪の列の基準振動（第9巻第9節）：輪のようにつながった $N$ 個の同じおもりの基準振動は、$n$ 番目のおもりのずれが $upright(e)^(ii n theta_j)$ に比例する形で、$theta_j = 2 pi j \/ N$（$j = 0, 1, dots, N - 1$）です。$N$ 個の形は、エルミート内積で直交し、同じ形どうしの内積は $N$ でした。角振動数は $omega_j = 2 Omega sin(theta_j \/ 2)$ です。$Omega$ は第9巻の $sqrt(k \/ m)$（$k$ はばね定数）で、この巻では $k$ を波数に使うので $Omega$ と書きます。
  - 等比級数（第2巻第5節）：$r != 1$ なら、$1 + r + r^2 + dots.c + r^(N - 1) = (1 - r^N) \/ (1 - r)$ です。
]

#part[複素フーリエ級数]

#step(1, [$cos$ と $sin$ を、$upright(e)^(ii k x)$ に書き直す])[
  フーリエ級数の $n$ 番目の部品を、オイラーの公式で書き直します。
  $ a_n cos k_n x + b_n sin k_n x = a_n (upright(e)^(ii k_n x) + upright(e)^(-ii k_n x)) / 2 + b_n (upright(e)^(ii k_n x) - upright(e)^(-ii k_n x)) / (2 ii) $
  $1 \/ ii = -ii$ を使って、$upright(e)^(ii k_n x)$ と $upright(e)^(-ii k_n x)$ でまとめると
  $ = (a_n - ii b_n) / 2 upright(e)^(ii k_n x) + (a_n + ii b_n) / 2 upright(e)^(-ii k_n x) $
  です。そこで、$n >= 1$ について
  $ c_n = (a_n - ii b_n) / 2, quad c_(-n) = (a_n + ii b_n) / 2, quad c_0 = a_0 / 2 $
  とおき、$k_(-n) = -n pi \/ L = -k_n$ と決めると、$upright(e)^(-ii k_n x) = upright(e)^(ii k_(-n) x)$ なので、フーリエ級数は、$n$ を負の整数まで広げた1種類の和になります（$n$ と $-n$ を組にして足します）。
  $ f(x) = sum_(n = -infinity)^infinity c_n upright(e)^(ii k_n x) $
]

#step(2, [係数を、1つの積分で求める])[
  $c_n$ を、$a_n$ と $b_n$ の式から直接書きます。$n >= 1$ では
  $ c_n = (a_n - ii b_n) / 2 = 1 / (2 L) integral_(-L)^L f(x) (cos k_n x - ii sin k_n x) dif x = 1 / (2 L) integral_(-L)^L f(x) upright(e)^(-ii k_n x) dif x $
  です。$c_(-n) = (a_n + ii b_n) \/ 2$ では、$cos k_n x + ii sin k_n x = upright(e)^(ii k_n x) = upright(e)^(-ii k_(-n) x)$ なので、同じ形の式になります。$c_0 = a_0 \/ 2$ も、$upright(e)^0 = 1$ なので同じ形です。

  この式は、内積で係数を取り出す式そのものです。部品 $e_n (x) = upright(e)^(ii k_n x)$ どうしの内積は、$m != n$ なら
  $ chevron.l e_m, e_n chevron.r = integral_(-L)^L upright(e)^(-ii k_m x) upright(e)^(ii k_n x) dif x = [L / (ii (n - m) pi) upright(e)^(ii (n - m) pi x \/ L)]_(-L)^L = (2 L sin (n - m) pi) / ((n - m) pi) = 0 $
  で、$m = n$ なら被積分関数が1なので $2 L$ です。左の関数の共役をとる内積で $chevron.l e_n, f chevron.r \/ chevron.l e_n, e_n chevron.r$ を計算すると、上の $c_n$ の式になります。
]

#definition(title: [定義　複素フーリエ級数])[
  周期 $2 L$ の関数 $f(x)$ を、波数 $k_n = n pi \/ L$（$n$ はすべての整数）の部品で
  $ f(x) = sum_(n = -infinity)^infinity c_n upright(e)^(ii k_n x), quad c_n = 1 / (2 L) integral_(-L)^L f(x) upright(e)^(-ii k_n x) dif x $
  と表したものを、$f$ の#strong[複素フーリエ級数]（complex Fourier series）と呼びます。
]

#readeq[
  - #strong[意味]：$upright(e)^(ii k_n x)$ は、$x$ が進むと複素平面の半径1の円の上を回る数です。$k_n > 0$ なら反時計回り、$k_n < 0$ なら時計回りに回ります。逆向きに回る2つを足すと、図3.1のように、虚部が打ち消し合って、実数の $cos$ の波になります。負の波数は、この「逆回り」の部品です。
  - #strong[符号]：係数の積分には、$upright(e)^(-ii k_n x)$（マイナス）が入ります。内積で、左の部品の共役をとるからです。
  - #strong[実数の関数]：$f$ が実数の値なら、$c_n$ の式の共役をとると、指数の符号だけが変わって $c_(-n)$ の式になります。つまり $overline(c_n) = c_(-n)$ で、$c_n upright(e)^(ii k_n x)$ と $c_(-n) upright(e)^(-ii k_n x)$ はたがいに共役なので、その和は実数です。
  - #strong[単位]：$c_n$ の単位は $f$ と同じです。
  - #strong[確かめ]：$f(x) = cos(pi x \/ L) = (upright(e)^(ii k_1 x) + upright(e)^(-ii k_1 x)) \/ 2$ なら、$c_1 = c_(-1) = 1 \/ 2$ で、ほかは0です。$a_1 = 1$、$b_1 = 0$ を $c_1 = (a_1 - ii b_1) \/ 2$ に入れても $1 \/ 2$ です。
]

#zu("3.1", fig31, [複素平面の上の $upright(e)^(ii theta)$（青）と $upright(e)^(-ii theta)$（橙）。$theta = k x$ が増えると、青は反時計回り、橙は時計回りに回る。2つの和は、いつも実軸の上の $2 cos theta$（赤）になる。])

#example("read-4",title: [四角い波の複素フーリエ係数])[
  第1節の四角い波（周期 $2 pi$、$0 < x < pi$ で $1$、$-pi < x < 0$ で $-1$）の $c_n$ を求めます。$L = pi$、$k_n = n$ です。$n != 0$ では
  $ integral_0^pi upright(e)^(-ii n x) dif x = [upright(e)^(-ii n x) / (-ii n)]_0^pi = (1 - (-1)^n) / (ii n), quad integral_(-pi)^0 upright(e)^(-ii n x) dif x = ((-1)^n - 1) / (ii n) $
  です（$upright(e)^(plus.minus ii n pi) = (-1)^n$ です）。右半分から左半分を引いて $2 pi$ で割ると
  $ c_n = 1 / (2 pi) dot (2 (1 - (-1)^n)) / (ii n) = (1 - (-1)^n) / (ii pi n) $
  で、偶数の $n$ では0、奇数の $n$ では $c_n = 2 \/ (ii pi n) = -2 ii \/ (pi n)$ です。$c_0$ は $f$ の平均で0です。$c_n = (a_n - ii b_n) \/ 2$ と比べると、$a_n = 0$、$b_n = 4 \/ (pi n)$ で、第1節の結果に戻ります。

  また、$c_(-n) = 2 ii \/ (pi n) = overline(c_n)$ で、実数の関数の性質も満たしています。
]

#part[微分と平行移動は、係数のかけ算]

#step(3, [微分すると、係数に $ii k_n$ がかかる])[
  周期 $2 L$ の関数 $f$ が連続で、導関数 $f'$ が区分的になめらかだとします。$f'$ の係数を、部分積分で $f$ の係数に結びつけます。
  $ 1 / (2 L) integral_(-L)^L f'(x) upright(e)^(-ii k_n x) dif x = 1 / (2 L) [f(x) upright(e)^(-ii k_n x)]_(-L)^L + (ii k_n) / (2 L) integral_(-L)^L f(x) upright(e)^(-ii k_n x) dif x $
  右辺の1つ目は、$f(L) = f(-L)$（連続で周期 $2 L$）と $upright(e)^(-ii k_n L) = upright(e)^(ii k_n L) = (-1)^n$ から0です。したがって、$f'$ の係数は $ii k_n c_n$ で、収束の定理を $f'$ に使うと
  $ f'(x) = sum_(n = -infinity)^infinity ii k_n c_n upright(e)^(ii k_n x) $
  です。$f$ の級数を項ごとに微分した形で、微分が部品ごとのかけ算になりました。$f'$ も連続なら、$f''$ の係数は $(ii k_n)^2 c_n = -k_n^2 c_n$ です。

  例で確かめます。周期 $2 pi$ の三角形の波 $|x|$ は偶関数で、奇数の $n$ の $cos n x$ の係数が $a_n = -4 \/ (pi n^2)$、偶数の $n$（0を除く）では0でした（第2節確認問題2.2）。$b_n = 0$ なので、奇数の $n$ では
  $ c_n = c_(-n) = a_n / 2 = - 2 / (pi n^2) $
  です。$|x|$ の傾きは、$0 < x < pi$ で $1$、$-pi < x < 0$ で $-1$ の四角い波です。$|x|$ の係数に $ii k_n = ii n$ をかけると
  $ ii n times (-2) / (pi n^2) = - (2 ii) / (pi n) $
  で、#study-ref("read-4")[解説例「四角い波の複素フーリエ係数」]の四角い波の係数に一致します。
]

#step(4, [平行移動すると、係数の位相が変わる])[
  $f$ を $a$ だけ右へずらした関数 $g(x) = f(x - a)$ の係数を求めます。$u = x - a$ と置換すると
  $ 1 / (2 L) integral_(-L)^L f(x - a) upright(e)^(-ii k_n x) dif x = upright(e)^(-ii k_n a) dot 1 / (2 L) integral_(-L - a)^(L - a) f(u) upright(e)^(-ii k_n u) dif u = upright(e)^(-ii k_n a) c_n $
  です（被積分関数は周期 $2 L$ なので、ずれた区間の積分も1周期の積分で、$c_n$ と同じ値です。第1節ステップ3）。

  ずらすと、係数に大きさ1の数 $upright(e)^(-ii k_n a)$ がかかり、$|c_n|$ は変わりません。音で言えば、どの振動数がどれだけ含まれているか（$|c_n|$）は、音が鳴り始める時刻をずらしても変わらない、ということです。
]

#misread[
  「負の波数 $k_(-n)$ の部品は、物理では意味がないので捨ててよい」は誤りです。実数の関数では、$c_(-n) = overline(c_n)$ の組がそろって初めて、虚部が打ち消し合い、実数の波になります（図3.1）。

  どちらか一方だけでは、複素数の値の関数になってしまいます。
]

#part[離散フーリエ変換]

#step(5, [輪の上の $N$ 個の値を、基準振動の形に分ける])[
  輪のようにつながった $N$ 個の点に、値 $u_0, u_1, dots, u_(N - 1)$ が並んでいるとします。第9巻第9節のおもりのずれなら、$u_n$ は $n$ 番目のおもりのずれです。

  輪なので、番号は $N$ ごとに戻ります（$u_(n + N) = u_n$）。点の番号を $n$、基準振動の番号を $j$ と書き、$j$ 番目の基準振動の形を
  $ bold(e)_j = (1, upright(e)^(ii theta_j), upright(e)^(2 ii theta_j), dots, upright(e)^((N - 1) ii theta_j)), quad theta_j = (2 pi j) / N $
  とします（第9巻第9節では番号を $1$ から $N$ にとりましたが、$upright(e)^(ii N theta_j) = 1$ なので、$N$ 番目は0番目と同じです）。

  $j != l$ のとき、$r = upright(e)^(ii (theta_l - theta_j))$ とおくと、エルミート内積は等比級数の和で
  $ chevron.l bold(e)_j, bold(e)_l chevron.r = sum_(n = 0)^(N - 1) upright(e)^(-ii n theta_j) upright(e)^(ii n theta_l) = sum_(n = 0)^(N - 1) r^n = (1 - r^N) / (1 - r) = 0 $
  です（$r^N = upright(e)^(2 pi ii (l - j)) = 1$、$r != 1$）。$j = l$ なら $N$ です。直交する0でないベクトルは1次独立で（第8巻第7節）、$N$ 次元の空間の $N$ 個の1次独立なベクトルは基底なので（第8巻第4節）、$bold(e)_0$、…、$bold(e)_(N - 1)$ は $N$ 次元の複素ベクトルの基底です。

  したがって、どんな値の並び $bold(u) = (u_0, dots, u_(N - 1))$ も、$bold(e)_j$ の線形結合で書け、係数は内積で取り出せます。
  $ bold(u) = sum_(j = 0)^(N - 1) (chevron.l bold(e)_j, bold(u) chevron.r) / N bold(e)_j, quad chevron.l bold(e)_j, bold(u) chevron.r = sum_(n = 0)^(N - 1) u_n upright(e)^(-ii n theta_j) $
]

#definition(title: [定義　離散フーリエ変換])[
  $N$ 個の値 $u_0, u_1, dots, u_(N - 1)$ から
  $ U_j = sum_(n = 0)^(N - 1) u_n upright(e)^(-2 pi ii j n \/ N) quad (j = 0, 1, dots, N - 1) $
  を作ることを、#strong[離散フーリエ変換]（discrete Fourier transform）と呼びます。もとの値は、次の式で戻ります。
  $ u_n = 1 / N sum_(j = 0)^(N - 1) U_j upright(e)^(2 pi ii j n \/ N) $
]

#readeq[
  - #strong[意味]：$U_j$ は、値の並びの中に、隣どうしで位相が $theta_j = 2 pi j \/ N$ ずつずれる形（$j$ 番目の基準振動の形）が、どれだけ含まれているかを表します。
  - #strong[符号・単位と $1 \/ N$]：分けるときは $upright(e)^(-ii ...)$（共役をとる内積）、戻すときは $upright(e)^(+ii ...)$ で、$bold(e)_j$ の大きさの2乗 $N$ で割る分を、戻す式に入れています。指数の符号は複素フーリエ級数と同じです。ただし級数では、分けるときに区間の長さ $2 L$ で割りました。$U_j$ の単位は $u_n$ と同じです。
  - #strong[同じ形]：$upright(e)^(-2 pi ii (j + N) n \/ N) = upright(e)^(-2 pi ii j n \/ N)$ なので、$U_(j + N) = U_j$ です。$j$ と $N - j$ は、正と負の波数の組にあたり、$u_n$ が実数なら $U_(N - j) = overline(U_j)$ です。
  - #strong[確かめ]：すべての $u_n$ が1なら、$U_0 = N$ で、ほかの $U_j$ は、ステップ5の等比級数で0です。戻す式は $u_n = (1 \/ N) times N = 1$ です。
]

#step(6, [フーリエ級数との関係])[
  周期 $2 L$ の関数 $f$ を、1周期 $0 <= x < 2 L$ の中の等間隔の $N$ 個の点 $x_n = 2 L n \/ N$ で読み取り、$u_n = f(x_n)$ とします。

  複素フーリエ級数の係数の積分（1周期ならどこから始めてもよいので、$0$ から $2 L$ まで）を、幅 $Delta x = 2 L \/ N$ の長方形の和で近づけると、$k_j x_n = (j pi \/ L)(2 L n \/ N) = 2 pi j n \/ N$ なので
  $ c_j = 1 / (2 L) integral_0^(2 L) f(x) upright(e)^(-ii k_j x) dif x approx 1 / (2 L) sum_(n = 0)^(N - 1) u_n upright(e)^(-2 pi ii j n \/ N) (2 L) / N = U_j / N $
  です。離散フーリエ変換は、値が有限個の点にしかない場合の複素フーリエ級数です。ただし、$N$ 個の点では、$j$ と $j + N$ の形が区別できない（図3.2）ので、この近似が使えるのは、$|j|$ が $N \/ 2$ より十分小さいときです。
]

#zu("3.2", fig32, [$N = 8$ の点（赤。右端の $n = 8$ は $n = 0$ と同じ点）の上では、$cos(2 pi n \/ 8)$（青）と、波長の短い $cos(2 pi dot 9 n \/ 8)$（橙）が同じ値をとる。$N$ 個の点では、$j$ 番目と $j + N$ 番目の形は区別できない。])

#example("read-5",title: [4つの点の離散フーリエ変換])[
  $N = 4$ では、$upright(e)^(-2 pi ii j n \/ 4) = (-ii)^(j n)$ です。値の並び $(u_0, u_1, u_2, u_3) = (1, 0, -1, 0)$ では、$u_0$ と $u_2$ だけが残り
  $ U_j = 1 - (-ii)^(2 j) = 1 - (-1)^j $
  なので、$j = 0, 1, 2, 3$ の順に $U_j = 0, 2, 0, 2$ です。戻す式で確かめます。$j = 3$ の形は $upright(e)^(2 pi ii dot 3 n \/ 4) = upright(e)^(-2 pi ii n \/ 4)$ なので
  $ u_n = 1 / 4 (2 upright(e)^(ii pi n \/ 2) + 2 upright(e)^(-ii pi n \/ 2)) = cos (pi n) / 2 $
  で、$n = 0, 1, 2, 3$ で $1, 0, -1, 0$ に戻ります。$j = 1$ と $j = 3$ は、同じ波長で逆向きに回る組で、実数の $cos$ の形を作っています。
]

#stuck[
  #qa(
    [離散フーリエ変換の $1 \/ N$ を、分ける式に入れている本もあります。どちらが正しいのですか。],
    [どちらも正しく、約束の違いです。分ける式と戻す式の $1 \/ N$ の置き場所を入れかえても、両方を続けて使えば必ずもとに戻ります。両方に $1 \/ sqrt(N)$ を入れる約束もあります。この巻では、分ける式は和をそのまま使い、戻す式で $N$ で割ります。第5節のフーリエ変換でも、係数を戻す式につけます。別の本の式を使うときは、どの約束かを確かめてから使います。],
  )
]

#summary[複素フーリエ級数は $f = sum c_n upright(e)^(ii k_n x)$、$c_n = (1 \/ 2 L) integral f upright(e)^(-ii k_n x) dif x$ で、微分は $ii k_n$ のかけ算です。$N$ 個の点の値では、同じ形の離散フーリエ変換になります。]

#exercise("E3-0", [同じ4つの点を通る波],kind:[例題])[
$x=0,pi \/ 2,pi,3 pi \/ 2$ の4点で測った値が順に $1,0,-1,0$ でした。候補は $cos x$ と $cos 3x$ です。4点だけで選べますか。もう1点だけ測れるなら、どこでどんな値を比べますか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  周期 $2 pi$ の関数 $f(x) = cos^2 x$ について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　オイラーの公式を使って、$f$ を $upright(e)^(ii n x)$ の和で書き、0でない $c_n$ をすべて答えなさい。],
    [(2)　$f' = -sin 2 x$ と、$f$ を $pi \/ 2$ だけ右へずらした $sin^2 x$ の0でない係数を、(1) の $c_n$ からステップ3・4で求め、直接書き直した式と比べなさい。],
  )
]

#exercise("s3.2", [3.2])[
  $-pi < x < pi$ で $f(x) = x$ とし、周期 $2 pi$ でくり返した関数（のこぎりの歯の波）の $c_n$ を積分の式から求め、第2節ステップ3の $b_n = 2 (-1)^(n + 1) \/ n$ と合うことを確かめなさい。
]

#exercise("s3.3", [3.3])[
  $N = 4$ の値の並び $(u_0, u_1, u_2, u_3) = (1, 1, 0, 0)$ の離散フーリエ変換 $U_0$、…、$U_3$ を求めなさい。$U_3 = overline(U_1)$ であることと、戻す式で $u_0 = 1$ に戻ることを確かめなさい。
]

#exercise("s3.4", [3.4])[
  輪のようにつながった4つの同じおもりで、時刻0に0番目のおもりだけを1だけずらし、すべてのおもりを静かに離します。

  ずれを $(u_0, u_1, u_2, u_3)$ とし、ばね定数をおもりの質量で割った値の平方根を $Omega$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻0のずれの離散フーリエ変換 $U_j$ と、$j = 0, 1, 2, 3$ の基準振動の角振動数 $omega_j = 2 Omega sin(theta_j \/ 2)$ を求めなさい。ここで $theta_j = 2 pi j \/ 4$ です。],
    [(2)　それぞれの基準振動の成分は、時刻 $t$ で $U_j cos omega_j t$ になります（静かに離したので）。$u_0 (t)$ と $u_2 (t)$ を求め、$t = 0$ でもとのずれに戻ることを確かめなさい。],
  )
]

#deepdive[
  離散フーリエ変換をそのまま計算すると、$N$ 個の $U_j$ のそれぞれに $N$ 回のかけ算が要り、全部で $N^2$ 回です。

  $N$ を2つに分けることをくり返すと、$N log_2 N$ 回ほどで済む計算法（高速フーリエ変換）があり、音や画像の処理、数値計算で使われています（第63巻第12節「高速フーリエ変換」）。

  量子コンピュータの上で同じ変換を行う量子フーリエ変換は、第62巻第9節「量子フーリエ変換」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([複素フーリエ級数の係数 $c_n$ を積分で求め、$a_n$、$b_n$ との関係を説明できる], [ステップ1・2、複素フーリエ級数の定義、式を読む、図3.1、#study-ref("read-4")[解説例「四角い波の複素フーリエ係数」]、よくある誤解、確認問題3.1(1)・3.2]),
  ([微分と平行移動が、係数のかけ算になることを示せる], [ステップ3・4、確認問題3.1(2)]),
  ([$N$ 個の点の値を、離散フーリエ変換で成分に分け、もとに戻せる], [ステップ5・6、離散フーリエ変換の定義、式を読む、図3.2、#study-ref("read-5")[解説例「4つの点の離散フーリエ変換」]、手が止まりやすいところ、確認問題3.3・3.4]),
)

#nextsec([第4節　収束とパーセバルの等式])[
  ここまで、フーリエ級数がもとの関数に一致することを、収束の定理として認めて使ってきました。次の節では、部分和がもとの関数にどんな意味で近づくのかを、関数の大きさ（内積）を使って調べ、値の飛ぶ点の近くで起こる、部分和の飛び出し（ギブス現象）を見ます。
]
]
