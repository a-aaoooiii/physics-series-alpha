#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：両端を固定した弦の形 s_n(x) = sin(nπx/L)（n = 1, 2, 3）
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.0
  let H = 0.75
  let n = 100
  let cols = (c.blue, c.orange, c.green)
  for (k, col) in cols.enumerate() {
    let m = k + 1
    let ox = k * (W + 0.9)
    line((ox - 0.1, 0), (ox + W + 0.25, 0), stroke: (paint: c.sub, thickness: 0.5pt))
    line(..range(n + 1).map(j => (ox + W * j / n, H * calc.sin(m * calc.pi * j / n))), stroke: (paint: col, thickness: 1.2pt))
    circle((ox, 0), radius: 0.05, fill: c.ink, stroke: none)
    circle((ox + W, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((ox, -0.1), anchor: "north", lab(size: 8pt)[$0$])
    content((ox + W + 0.04, -0.1), anchor: "north-west", lab(size: 8pt)[$L$])
    content((ox + W / 2, -H - 0.2), anchor: "north", lab(size: 8.5pt, fill: col)[$s_#str(m) (x) = sin(#if m > 1 [#str(m)] pi x \/ L)$])
  }
})

// 図10.2：s1(x) s2(x) のグラフ。0 から L/2 では正（青）、L/2 から L では負（赤）で、2つの面積が等しく、積分は0
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.0
  let H = 1.6
  let n = 120
  let f(u) = calc.sin(calc.pi * u) * calc.sin(2 * calc.pi * u)
  let half(u0, u1, col) = {
    let pts = ((W * u0, 0),)
    for j in range(n + 1) {
      let u = u0 + (u1 - u0) * j / n
      pts.push((W * u, H * f(u)))
    }
    pts.push((W * u1, 0))
    line(..pts, close: true, fill: col, stroke: none)
  }
  half(0, 0.5, c.blue-l)
  half(0.5, 1, c.red-l)
  line((-0.2, 0), (W + 0.4, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  line(..range(n + 1).map(j => (W * j / n, H * f(j / n))), stroke: (paint: c.ink, thickness: 1.2pt))
  content((0, -0.1), anchor: "north", lab(size: 8pt)[$0$])
  content((W / 2 - 0.06, -0.1), anchor: "north-east", lab(size: 8pt)[$L \/ 2$])
  content((W, -0.1), anchor: "north", lab(size: 8pt)[$L$])
  content((W + 0.45, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((W * 0.25, 0.3), lab(size: 9pt, fill: c.blue)[$+$])
  content((W * 0.75, -0.3), lab(size: 9pt, fill: c.red)[$-$])
  content((W * 0.62, H * 0.72), anchor: "west", lab(size: 8.5pt)[$s_1 (x) s_2 (x)$])
})

#opener(no: 10, title: [関数のベクトル空間], subtitle: [関数をベクトルと見て、積分で内積を作る])

#goals(time: [80〜100分],
  [#strong[関数の内積]を積分で決め、内積の決まりを満たすことを説明できる],
  [$sin(n pi x \/ L)$ の関数が#strong[直交関数]であることを、積分で確かめられる],
  [直交関数の線形結合で表された関数の係数を、内積で取り出せる],
)

#prereq[第3節（関数のベクトル空間）、第7節（内積空間、直交、成分を内積で取り出す、グラム-シュミットの直交化、クロネッカーのデルタ）、第9節（エルミート内積）、第1巻第5節（定積分）、第1巻第6節（置換積分、部分積分）、高校の数学（加法定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、両端を固定した弦の形のような関数も、足し算と数倍ができるベクトルだと見ました。第7節では、ベクトル空間に内積を入れると、直交する基底を使って、成分を内積1回で取り出せることを見ました。

この2つを合わせると、弦の形をいくつかの決まった形に分けられるはずです。

そのためには、関数どうしの内積が必要です。この節では、成分の積の和を積分に置きかえて、関数の内積を作ります。

そして、$sin(pi x \/ L)$、$sin(2 pi x \/ L)$、… の形がたがいに直交することを確かめ、弦の形からそれぞれの形の「量」を取り出します。関数を「成分に分けて」扱う考え方の土台です。

#recall(src: [第3節、第7節、第1巻第5節・第6節、高校の数学])[
  - 関数のベクトル空間（第3節）：関数の和と数倍を、各点での値の和と数倍で決めます。両端で0になる関数の全体（両端を固定した弦の形）は、ベクトル空間です。
  - 内積と成分（第7節）：内積は、入れかえ・足し算と数倍・正であることの3つの決まりを満たします。直交する基底 $bold(w)_n$ で $bold(x) = sum_n c_n bold(w)_n$ と書けるとき、係数は $c_m = chevron.l bold(w)_m, bold(x) chevron.r \/ chevron.l bold(w)_m, bold(w)_m chevron.r$ です。クロネッカーのデルタ $delta_(m n)$ は、$m = n$ のとき1、ほかは0です。
  - 定積分（第1巻第5節）：$integral_a^b (alpha f + beta g) dif x = alpha integral_a^b f dif x + beta integral_a^b g dif x$ です。$a < b$ で、区間でいつも $f(x) >= 0$ なら、$integral_a^b f dif x >= 0$ です。
  - 置換積分と部分積分（第1巻第6節）：置換積分では、$dif x$ も積分区間も、新しい変数で書き直します。部分積分は、次の式です。
    $ integral_a^b (dif F) / (dif x) G dif x = [F G]_a^b - integral_a^b F (dif G) / (dif x) dif x $
  - 積を和に直す（高校の数学）：加法定理 $cos(A minus.plus B) = cos A cos B plus.minus sin A sin B$ の2つの式を引くと、次の式になります。
    $ sin A sin B = 1 / 2 [cos(A - B) - cos(A + B)] $
]

#part[関数の内積]

#step(1, [成分の積の和から、積分へ])[
  $0 <= x <= L$ で決まった関数 $f$ を、区間を $N$ 等分した点 $x_k = k Delta x$（$Delta x = L \/ N$、$k = 1, dots, N$）での値の組
  $ (f(x_1), f(x_2), dots, f(x_N)) $
  で近似すると、$f$ は $RR^N$ のベクトルになります。$g$ も同じようにして、ふつうの内積に $Delta x$ をかけると
  $ sum_(k = 1)^N f(x_k) g(x_k) Delta x $
  です（$Delta x$ をかけるのは、点を増やしたときに和が限りなく大きくならないようにするためです）。$N$ を限りなく大きくすると、この和は定積分 $integral_0^L f(x) g(x) dif x$ に近づきます。そこで、関数どうしの内積を、この積分で決めます。
]

#definition(title: [定義　関数の内積])[
  区間 $a <= x <= b$ で決まった連続な実数の関数 $f$、$g$ について
  $ chevron.l f, g chevron.r = integral_a^b f(x) g(x) dif x $
  を、$f$ と $g$ の#strong[関数の内積]（inner product of functions）と呼びます。

  $|f| = sqrt(chevron.l f\, f chevron.r)$ を $f$ の大きさとします（値の絶対値 $|f(x)|$ とは別のものです）。複素数の値をとる関数では、第9節と同じように、左の関数の共役をとって $chevron.l f, g chevron.r = integral_a^b overline(f(x)) g(x) dif x$ とします（実部と虚部を、それぞれ積分します）。
]

#step(2, [内積の決まりを確かめる])[
  第7節の3つの決まりを確かめます。

  + 入れかえ：$f(x) g(x) = g(x) f(x)$ なので、$chevron.l f, g chevron.r = chevron.l g, f chevron.r$ です。
  + 足し算と数倍：定積分は、足し算と数倍がそのまま外に出るので、次のとおりです。
    $ chevron.l alpha f + beta g, h chevron.r = alpha chevron.l f, h chevron.r + beta chevron.l g, h chevron.r $
  + 正であること：$chevron.l f, f chevron.r = integral_a^b f(x)^2 dif x$ で、$f(x)^2 >= 0$ なので0以上です。$f$ が連続で、どこか1点で0でなければ、そのまわりの小さな区間で $f(x)^2$ が正なので、積分は正になります。したがって、$chevron.l f, f chevron.r = 0$ になるのは、どこでも値が0の関数（零ベクトル）だけです。

  たとえば、$0 <= x <= 1$ で、$f(x) = 1$ と $g(x) = x$ の内積は
  $ chevron.l f, g chevron.r = integral_0^1 x dif x = 1 / 2 $
  で、直交しません。そこで、第7節のグラム-シュミットの直交化と同じように、$g$ から $f$ の向きの部分 $chevron.l f, g chevron.r f = 1 \/ 2$ を引きます（$chevron.l f, f chevron.r = 1$ なので、大きさで割る必要はありません）。残りの $x - 1 \/ 2$ は
  $ chevron.l f, x - 1 / 2 chevron.r = integral_0^1 (x - 1 / 2) dif x = 1 / 2 - 1 / 2 = 0 $
  で、$f$ に直交します。
]

#part[直交関数]

#step(3, [弦の形 $sin(n pi x \/ L)$ は直交する])[
  両端を固定した長さ $L$ の弦の形として、次の関数を考えます（図10.1）。
  $ s_n (x) = sin (n pi x) / L quad (n = 1, 2, 3, dots) $
  どれも $x = 0$ と $x = L$ で0です。$m != n$ のとき、積を和に直すと
  $ chevron.l s_m, s_n chevron.r = integral_0^L sin (m pi x) / L sin (n pi x) / L dif x = 1 / 2 integral_0^L [cos ((m - n) pi x) / L - cos ((m + n) pi x) / L] dif x $
  です。0でない整数 $k$ について
  $ integral_0^L cos (k pi x) / L dif x = [L / (k pi) sin (k pi x) / L]_0^L = L / (k pi) (sin k pi - sin 0) = 0 $
  です。$m != n$ なら $m - n$ も $m + n$ も0でない整数なので、$chevron.l s_m, s_n chevron.r = 0$ です。$m = n$ のときは、$cos 0 = 1$ なので
  $ chevron.l s_n, s_n chevron.r = 1 / 2 integral_0^L [1 - cos (2 n pi x) / L] dif x = 1 / 2 (L - 0) = L / 2 $
  です。まとめると、クロネッカーのデルタを使って $chevron.l s_m, s_n chevron.r = (L \/ 2) delta_(m n)$ です。
]

#zu("10.1", fig101, [両端を固定した弦の形 $s_1$、$s_2$、$s_3$。どれも両端で0で、たがいに直交する。])

#definition(title: [定義　直交関数])[
  関数の組 $phi_1$、$phi_2$、… のどの2つも、関数の内積で直交するとき、つまり
  $ chevron.l phi_m, phi_n chevron.r = 0 quad (m != n) $
  のとき、これらを#strong[直交関数]（orthogonal functions）と呼びます。

  $0 <= x <= L$ での $s_n (x) = sin(n pi x \/ L)$ は直交関数で、$sqrt(2 \/ L) thin s_n$ とすると、大きさも1になります。
]

#readeq[
  - #strong[意味]：「直交する」は、グラフが直角に交わることではありません。2つの関数の積のグラフ（図10.2）で、正の部分と負の部分の面積が、ちょうど打ち消し合うことです。
  - #strong[単位]：$x$ が m なら、$chevron.l f, g chevron.r$ の単位は（$f$ の単位）×（$g$ の単位）× m です。$s_n$ は単位のない数なので、$chevron.l s_n, s_n chevron.r = L \/ 2$ は m です。
  - #strong[確かめ]：$s_1 s_2$ は、$x = L \/ 2$ について点対称（$x$ を $L - x$ に変えると符号が変わる）なので、左右の面積が打ち消し合います。
]

#zu("10.2", fig102, [$s_1 (x) s_2 (x)$ のグラフ。$0$ から $L \/ 2$ までは正（青）、$L \/ 2$ から $L$ までは負（赤）で、2つの面積は等しい。積分は0で、$s_1$ と $s_2$ は直交する。])

#step(4, [係数を、内積で取り出す])[
  弦の形 $f$ が、有限個の $s_n$ の線形結合で
  $ f(x) = b_1 s_1 (x) + b_2 s_2 (x) + dots.c + b_K s_K (x) $
  と書けているとします。両辺と $s_m$ の内積をとると、直交するので $n = m$ の項だけが残り
  $ chevron.l s_m, f chevron.r = sum_n b_n chevron.l s_m, s_n chevron.r = b_m L / 2 $
  です。したがって、それぞれの形の係数は
  $ b_m = 2 / L integral_0^L f(x) sin (m pi x) / L dif x $
  で、連立方程式を解かずに、1つずつ取り出せます。$f$ が有限個の $s_n$ で書けないときも、$b_m s_m$ は $f$ の $s_m$ の向きの部分です。

  第7節の「よくある誤解」で見たように、$s_m$ の大きさの2乗 $L \/ 2$ で割ることを忘れないようにします。

  同じ計算で、$f$ の大きさの2乗は $chevron.l f, f chevron.r = sum_m sum_n b_m b_n chevron.l s_m, s_n chevron.r = (L \/ 2) sum_n b_n^2$ で、関数の三平方の定理になります。
]

#example("read-21",title: [弦の形から、それぞれの形の量を取り出す])[
  弦の形が $f(x) = 2 s_1 (x) + 0.5 s_3 (x)$ だとします。$s_3$ の係数を、内積の式で取り出してみます。
  $ chevron.l s_3, f chevron.r = 2 chevron.l s_3, s_1 chevron.r + 0.5 chevron.l s_3, s_3 chevron.r = 2 times 0 + 0.5 times L / 2 = L / 4 $
  なので、$b_3 = (2 \/ L) times L \/ 4 = 0.5$ で、もとの係数に戻ります。同じように $s_2$ との内積は $2 times 0 + 0.5 times 0 = 0$ で、$b_2 = 0$ です。$f$ の形には、$s_2$ の形がまったく含まれていないことが、内積1回でわかります。大きさの2乗は、三平方の定理から
  $ |f|^2 = L / 2 (2^2 + 0.5^2) = 2.125 L $
  です。
]

#misread[
  「関数の内積が0なら、どちらかの関数が0」は誤りです。$s_1$ も $s_2$ も0でない関数ですが、内積は0です。

  内積が0は「直交する」ことで、平面の $(1, 0)$ と $(0, 1)$ がどちらも0でないのに内積が0なのと同じです。
]

#stuck[
  #qa(
    [区間を $0 <= x <= L$ から変えても、$s_1$ と $s_2$ は直交しますか。],
    [直交するとは限りません。たとえば $0 <= x <= L \/ 2$ では、積を和に直して
      $ integral_0^(L \/ 2) s_1 s_2 dif x = 1 / 2 [L / pi sin (pi x) / L - L / (3 pi) sin (3 pi x) / L]_0^(L \/ 2) = 1 / 2 (L / pi + L / (3 pi)) = (2 L) / (3 pi) $
      で、0ではありません。直交は、関数の組と、内積（区間）の両方で決まります。],
  )
]

#summary[関数の内積は $chevron.l f, g chevron.r = integral_a^b f g dif x$ です。$sin(n pi x \/ L)$ は $0 <= x <= L$ で直交し、係数は $b_m = (2 \/ L) chevron.l s_m, f chevron.r$ で取り出せます。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  $0 <= x <= 1$ の関数の内積を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l 1, x chevron.r$ と、関数 $1$、$x$ の大きさを求めなさい。],
    [(2)　$x - c$ が $1$ に直交するように、定数 $c$ を決めなさい。また、$x - c$ の大きさを求め、$1$ と組にして、大きさ1の直交する2つの関数を作りなさい。],
  )
]

#exercise("s10.2", [10.2])[
  $0 <= x <= L$ で、$s_1 (x) = sin(pi x \/ L)$ と $s_3 (x) = sin(3 pi x \/ L)$ が直交することと、$|s_3|^2 = L \/ 2$ を、積を和に直す式を使って確かめなさい。
]

#exercise("s10.3", [10.3])[
  $-1 <= x <= 1$ の関数の内積を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$1$ と $x$ は直交することを確かめなさい。また、積分 $integral_(-1)^1 x f(x) g(x) dif x$ は内積の決まりのどれを満たさないかを、$f = g = 1$ の例で答えなさい。],
    [(2)　$x^2$ から、$1$ の向きの部分と $x$ の向きの部分を引いて、$1$ にも $x$ にも直交する関数を作りなさい。],
  )
]

#exercise("s10.4", [10.4])[
  両端を固定した長さ $L$ の弦が、放物線の形 $f(x) = x (L - x)$ になっています。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$b_2 = 0$（$f$ の $s_2$ の向きの部分が0）を、グラフの対称性から説明しなさい。],
    [(2)　$b_1 = (2 \/ L) integral_0^L x (L - x) sin(pi x \/ L) dif x$ を、置換積分と部分積分で計算しなさい。また、$b_1$ を $f$ の最大値 $L^2 \/ 4$ と比べなさい。],
  )
]

#deepdive[
  この節では、有限個の $s_n$ の線形結合だけを考えました。ふつうの弦の形は、#box[有限個]では書けず、$s_1$、$s_2$、… を限りなく多く使った和で表します。

  ふつうの弦の形がこのような和で書けることを、収束の定理として（証明はせずに）述べるのが第10巻第2節「フーリエ級数」で、限りなく多い項の和がどんな意味で $f$ に近づくのかは、第10巻第4節「収束とパーセバルの等式」で扱います。

  また、$s_n$ の形は、両端を固定した弦が、その形を保ったまま振動できる特別な形で、第11巻第5節「定在波と境界条件」で扱います。

  量子力学では、波動関数どうしの内積を、ここで決めた関数の内積（共役をとる形）で計算します（第40巻第3節「ディラック記法」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([関数の内積を積分で決め、内積の決まりを満たすことを説明できる], [ステップ1・2、関数の内積の定義、確認問題10.1・10.3]),
  ([$sin(n pi x \/ L)$ の関数が直交関数であることを、積分で確かめられる], [ステップ3、直交関数の定義、式を読む、図10.1・10.2、よくある誤解、手が止まりやすいところ、確認問題10.2]),
  ([直交関数の線形結合で表された関数の係数を、内積で取り出せる], [ステップ4、#study-ref("read-21")[解説例「弦の形から、それぞれの形の量を取り出す」]、確認問題10.4]),
)

#nextsec([第9巻　線形代数Ⅱ：固有値・対角化と基準振動])[
  この巻では、ベクトル空間と行列の基本を作りました。第9巻では、行列をかけても同じ直線の上にとどまる特別なベクトル（固有ベクトル）を探し、第8節で見た「からみ合った振動をばらばらにする基底」を、固有値の計算で見つけます。

  この節の弦の形 $s_n$ も、第9巻の基準振動で質点の数を増やしていった先に、第11巻第5節で現れます。
]
]
