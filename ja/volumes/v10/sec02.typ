#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：のこぎりの歯の波 f(x) = x（−π < x < π）をくり返したもの（灰）と、フーリエ級数の n = 10 までの和（青）
#let saw10(x) = {
  let s = 0
  for n in range(1, 11) { s += calc.pow(-1, n + 1) * calc.sin(n * x) / n }
  2 * s
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.36
  let sy = 0.36
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  let X = 3 * calc.pi
  line(P(-X - 0.5, 0), P(X + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -calc.pi - 0.9), P(0, calc.pi + 1.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(X + 1.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(0, calc.pi + 1.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  for (k, t) in ((-3, [$-3 pi$]), (-1, [$-pi$]), (1, [$pi$]), (3, [$3 pi$])) {
    line(P(k * calc.pi, -0.15), P(k * calc.pi, 0.15), stroke: st)
    content(P(k * calc.pi + 0.25, -0.3), anchor: "north-west", lab(size: 8pt, fill: c.sub, t))
  }
  content(P(-0.25, calc.pi), anchor: "east", lab(size: 8pt, fill: c.sub)[$pi$])
  line(P(-0.15, calc.pi), P(0.15, calc.pi), stroke: st)
  // のこぎりの歯
  for k in (-1, 0, 1) {
    line(P(2 * calc.pi * k - calc.pi, -calc.pi), P(2 * calc.pi * k + calc.pi, calc.pi), stroke: (paint: c.sub, thickness: 1.6pt))
  }
  fplot(saw10, -X, X, sx: sx, sy: sy, n: 500, stroke: (paint: c.blue, thickness: 0.9pt))
  for k in (-3, -1, 1, 3) {
    circle(P(k * calc.pi, 0), radius: 0.07, fill: c.red, stroke: none)
  }
})

// 図2.2：区間 0 ≤ x ≤ L の弦の形（青）を、奇関数になるように −L ≤ x ≤ 0 へ折り返し（橙の破線）、周期 2L でくり返す
#let tri(x) = if x < 0.5 { 2 * x } else { 2 * (1 - x) }
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 0.85
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-1.25, 0), P(2.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -1.35), P(0, 1.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(2.33, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(0, 1.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  for (k, t) in ((-1, [$-L$]), (1, [$L$]), (2, [$2 L$])) {
    line(P(k, -0.07), P(k, 0.07), stroke: st)
  }
  content(P(-1, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$-L$])
  content(P(1, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$L$])
  content(P(2, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$2 L$])
  // 原点の 0 は、折り返した形（橙の破線）の通らない右下に置く
  content(P(0.05, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0$])
  // もとの形
  fplot(tri, 0, 1, sx: sx, sy: sy, n: 40, stroke: (paint: c.blue, thickness: 1.3pt))
  // 奇関数の折り返し
  fplot(x => -tri(-x), -1, 0, sx: sx, sy: sy, n: 40, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  // 周期 2L のくり返し
  fplot(x => -tri(2 - x), 1, 2, sx: sx, sy: sy, n: 40, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  circle(P(0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle(P(1, 0), radius: 0.06, fill: c.ink, stroke: none)
  content(P(0.5, 1.05), anchor: "south", lab(size: 8pt, fill: c.blue)[弦の形])
  content(P(-0.5, -1.05), anchor: "north", lab(size: 8pt, fill: c.orange)[折り返した形])
})

// 図2.3：中央をつまんだ弦の形（灰）と、sin の級数の n = 1 まで（橙の破線）、n = 3 まで（青）の和
#let pl(x, nmax) = {
  let s = 0
  for n in range(1, nmax + 1, step: 2) {
    s += 8 / (n * n * calc.pi * calc.pi) * calc.sin(n * calc.pi / 2) * calc.sin(n * calc.pi * x)
  }
  s
}
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.4
  let sy = 2.3
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-0.05, 0), P(1.12, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -0.1), P(0, 1.22), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(1.13, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(0, 1.25), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  for (k, t) in ((0.5, [$L \/ 2$]), (1, [$L$])) {
    line(P(k, -0.04), P(k, 0.04), stroke: st)
    content(P(k, -0.07), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line(P(-0.015, 1), P(0.015, 1), stroke: st)
  content(P(-0.03, 1), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  fplot(tri, 0, 1, sx: sx, sy: sy, n: 40, stroke: (paint: c.sub, thickness: 1.6pt))
  fplot(x => pl(x, 1), 0, 1, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(x => pl(x, 3), 0, 1, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
  content(P(0.72, 0.95), anchor: "west", lab(size: 8pt, fill: c.orange)[$n = 1$ まで])
  content(P(0.72, 0.82), anchor: "west", lab(size: 8pt, fill: c.blue)[$n = 3$ まで])
})

#opener(no: 2, title: [フーリエ級数], subtitle: [限りなく多くの部品で、くり返す形を表す])

#goals(time: [80〜100分],
  [周期 $2 L$ の関数の#strong[フーリエ級数]を書き、#strong[フーリエ係数]を積分で求められる],
  [関数の偶奇（偶関数・奇関数）を使って、$cos$ だけ、または $sin$ だけの級数になることを見抜き、計算を減らせる],
  [区間 $0 <= x <= L$ で決まった関数（両端を固定した弦の形）を、$sin$ だけの級数で表せる],
)

#prereq[第1節（周期関数、三角関数の直交関係、係数を内積で取り出す）、第8巻第10節（弦の形 $sin(n pi x \/ L)$ の直交）、第1巻第6節（置換積分、部分積分）、第2巻第5節（級数と部分和）、高校の数学（偶関数と奇関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、周期 $2 pi$ の関数の係数を、内積で取り出しました。四角い波は、有限個の部品の和では書けませんでしたが、係数を計算して部品を足していくと、四角い形に近づいていきました。

物理で出会うくり返しの形は、周期が $2 pi$ とは限りません。音なら周期は数ミリ秒、結晶の原子の並びなら周期は 0.3 nm ほどです。

また、ギターの弦を指でつまんで離すときの形のように、両端を固定した長さ $L$ の弦の上でだけ決まっている形も、部品に分けたくなります。

第8巻第10節では、弦の形を $sin(n pi x \/ L)$ に分ける式を作りましたが、どんな形でも分けられるのかは、まだわかっていませんでした。

この節では、限りなく多くの部品を使った和（フーリエ級数）で、これらの形を表します。

#recall(src: [第1節、第8巻第10節、第1巻第6節、第2巻第5節、高校の数学])[
  - 係数を内積で取り出す（第1節）：周期 $2 pi$ の関数を、定数の項 $a_0 \/ 2$ と、$a_n cos n x$、$b_n sin n x$ の和で書くと、係数は次の式でした。$cos n pi = (-1)^n$、$sin n pi = 0$ です。
    $ a_n = 1 / pi integral_(-pi)^pi f(x) cos n x dif x, quad b_n = 1 / pi integral_(-pi)^pi f(x) sin n x dif x $
  - 弦の形（第8巻第10節）：区間 $0 <= x <= L$ の関数 $s_n (x) = sin(n pi x \/ L)$ は直交し、大きさの2乗は $L \/ 2$ でした。有限個の $s_n$ の和で $f = sum b_n s_n$ と書けていれば、係数は次の式です。
    $ b_m = 2 / L integral_0^L f(x) sin (m pi x) / L dif x $
  - 置換積分と部分積分（第1巻第6節）：置換積分では、$dif x$ も積分区間も新しい変数で書き直します。部分積分は次の式です。
    $ integral_a^b (dif F) / (dif x) G dif x = [F G]_a^b - integral_a^b F (dif G) / (dif x) dif x $
  - 級数と部分和（第2巻第5節）：限りなく続く和 $sum_(n = 1)^infinity c_n$ を級数と呼び、はじめの $N$ 項の和を部分和と呼びます。部分和が、$N$ を大きくすると1つの値に限りなく近づくとき、級数は収束すると言い、その値を級数の和とします。
  - 偶関数と奇関数（高校の数学）：$f(-x) = f(x)$ なら偶関数、$f(-x) = -f(x)$ なら奇関数です。$cos$ は偶関数、$sin$ は奇関数です。奇関数の $-L$ から $L$ までの積分は0、偶関数の積分は $0$ から $L$ までの積分の2倍です。
]

#part[周期 $2 L$ の関数]

#step(1, [変数を取り替えて、周期を $2 pi$ にする])[
  周期 $2 L$ の関数 $f(x)$ を考えます（周期を $2 L$ と書くのは、あとで、長さ $L$ の弦の式とそろえるためです）。新しい変数を
  $ theta = (pi x) / L $
  とおくと、$x$ が $-L$ から $L$ まで進むあいだに、$theta$ は $-pi$ から $pi$ まで進みます。$theta$ の関数 $g(theta) = f(L theta \/ pi)$ は
  $ g(theta + 2 pi) = f((L theta) / pi + 2 L) = f((L theta) / pi) = g(theta) $
  を満たすので、周期 $2 pi$ の関数です。第1節の式を $g$ に使うと、係数は
  $ a_n = 1 / pi integral_(-pi)^pi g(theta) cos n theta dif theta $
  です。これを $x$ の積分に置換します。$dif theta = (pi \/ L) dif x$ で、区間は $-L <= x <= L$ になるので
  $ a_n = 1 / pi integral_(-L)^L f(x) cos (n pi x) / L dot pi / L dif x = 1 / L integral_(-L)^L f(x) cos (n pi x) / L dif x $
  です。$b_n$ も同じです。部品の $cos n theta$ は、$x$ で書くと $cos(n pi x \/ L)$ です。
]

#step(2, [部品の波長と波数])[
  $x$ を位置とすると、部品 $cos(n pi x \/ L)$ は、$x$ が $2 L \/ n$ 進むごとに同じ形をくり返す波の形です。このくり返しの長さが波長で、$lambda_n = 2 L \/ n$ です。

  $cos$ の中身は、$x$ が1進むと $n pi \/ L$ だけ進みます。この量を
  $ k_n = (2 pi) / lambda_n = (n pi) / L $
  と書きます。時刻 $t$ の振動 $cos omega t$ で、角振動数 $omega = 2 pi \/ T$ が「1秒あたりに中身が何 rad 進むか」を表したのと同じように、$k$ は「1 m あたりに中身が何 rad 進むか」を表す量で、#strong[波数]（wavenumber）と呼びます。

  単位は rad/m で、rad を省いて 1/m とも書きます。波長が短い（細かい形の）部品ほど、波数が大きくなります。
]

#definition(title: [定義　フーリエ級数とフーリエ係数])[
  周期 $2 L$ の関数 $f(x)$ について
  $ a_n = 1 / L integral_(-L)^L f(x) cos (n pi x) / L dif x quad (n = 0, 1, 2, dots) $
  $ b_n = 1 / L integral_(-L)^L f(x) sin (n pi x) / L dif x quad (n = 1, 2, dots) $
  を#strong[フーリエ係数]（Fourier coefficients）と呼び、それを使った限りなく続く和
  $ a_0 / 2 + sum_(n = 1)^infinity (a_n cos (n pi x) / L + b_n sin (n pi x) / L) $
  を、$f$ の#strong[フーリエ級数]（Fourier series）と呼びます。
]

#readeq[
  - #strong[意味]：$a_n$ と $b_n$ は、$f$ の中に、波数 $k_n = n pi \/ L$（波長 $2 L \/ n$）の部品がどれだけ含まれているかを表します。$a_0 \/ 2$ は、$f$ の1周期の平均です。
  - #strong[単位]：$a_n$、$b_n$ の単位は $f$ と同じです。$1 \/ L$ と $dif x$ の単位が打ち消し合うからです。
  - #strong[確かめ]：$L = pi$ とおくと、$n pi x \/ L = n x$、$1 \/ L = 1 \/ pi$ で、第1節の式に戻ります。
]

フーリエ級数は限りなく続く和なので、本当に $f$ に一致するかは、級数が収束するか、収束した和が $f(x)$ に等しいかの問題です。

係数は積分で決まるので、$f$ の値を1点だけ変えても、係数も級数も変わりません。物理で出会うほとんどの関数について、次のことが知られています（この巻では証明しません。第4節で、部分和がどんな意味で $f$ に近づくかを調べます）。

#theorem(title: [定理　フーリエ級数の収束])[
  周期 $2 L$ の関数 $f$ が、1周期の中で、有限個の点を除いてなめらか（微分でき、導関数が連続）で、除いた点でも、$f$ と導関数が左右から有限の値に近づくとします。

  このような関数を#strong[区分的になめらか]（piecewise smooth）と言います。

  このとき、$f$ のフーリエ級数は、すべての $x$ で収束し、その和は次のとおりです。
  - $f$ が連続な点では、$f(x)$ に等しい。
  - 値が飛ぶ点では、右から近づいたときの値と、左から近づいたときの値の平均に等しい（その点での $f$ の値にはよらない）。
]

#step(3, [例：のこぎりの歯の波])[
  $-pi < x < pi$ で $f(x) = x$ とし、これを周期 $2 pi$ でくり返した関数（のこぎりの歯の波、図2.1の灰色）のフーリエ係数を求めます（$L = pi$ です）。

  $f$ は奇関数なので、$f(x) cos n x$ は奇関数で $a_n = 0$、$f(x) sin n x$ は偶関数なので
  $ b_n = 2 / pi integral_0^pi x sin n x dif x $
  です。部分積分で、$sin n x$ を $-(cos n x) \/ n$ の導関数と見ると
  $ integral_0^pi x sin n x dif x = [- (x cos n x) / n]_0^pi + 1 / n integral_0^pi cos n x dif x = - (pi cos n pi) / n + 0 = (-1)^(n + 1) pi / n $
  なので、$b_n = 2 (-1)^(n + 1) \/ n$ です。フーリエ級数は
  $ f(x) = 2 (sin x - (sin 2 x) / 2 + (sin 3 x) / 3 - (sin 4 x) / 4 + dots.c) $
  です（図2.1の青は $n = 10$ までの和）。

  定理で確かめます。値が飛ぶ $x = pi$ では、左から近づくと $pi$、右から近づくと $-pi$ で、平均は0です。

  級数は、$sin n pi = 0$ なのですべての項が0で、確かに平均に一致します。連続な $x = pi \/ 2$ では、$sin(n pi \/ 2)$ が $1, 0, -1, 0, dots$ と並ぶので
  $ pi / 2 = 2 (1 - 1 / 3 + 1 / 5 - 1 / 7 + dots.c), quad "つまり" quad 1 - 1 / 3 + 1 / 5 - 1 / 7 + dots.c = pi / 4 $
  という、奇数の逆数を符号を変えながら足した和が出ます。
]

#zu("2.1", fig21, [$-pi < x < pi$ の $f(x) = x$ を周期 $2 pi$ でくり返したのこぎりの歯の波（灰色）と、そのフーリエ級数の $n = 10$ までの和（青）。値が飛ぶ点では、級数は左右の値の平均0になる（赤の点）。])

#misread[
  「$x = 2 (sin x - (sin 2 x) \/ 2 + dots.c)$ は、すべての $x$ で成り立つ」は誤りです。右辺のどの項も周期 $2 pi$ なので、右辺は周期 $2 pi$ の関数です。

  成り立つのは $-pi < x < pi$ だけで、その外では、右辺は $x$ ではなく、くり返したのこぎりの歯の形を表します。

  フーリエ級数は、いつも「1周期の形をくり返した関数」を表します。
]

#part[偶関数と奇関数]

#step(4, [偶奇を使って、計算を半分にする])[
  2つの関数の積の偶奇は、偶関数どうし・奇関数どうしの積なら偶関数、偶関数と奇関数の積なら奇関数です（$f$ が奇関数、$g$ が偶関数なら、$f(-x) g(-x) = -f(x) g(x)$ だからです）。

  $cos(n pi x \/ L)$ は偶関数、$sin(n pi x \/ L)$ は奇関数なので
  - $f$ が偶関数なら、$f sin(n pi x \/ L)$ は奇関数で、$b_n = 0$ です。$cos$ だけの級数になり、係数は $a_n = (2 \/ L) integral_0^L f cos(n pi x \/ L) dif x$ です。
  - $f$ が奇関数なら、$f cos(n pi x \/ L)$ は奇関数で、$a_n = 0$ です（$a_0$ も0です）。$sin$ だけの級数になり、係数は $b_n = (2 \/ L) integral_0^L f sin(n pi x \/ L) dif x$ です。
  ステップ3ののこぎりの歯の波と、第1節の四角い波は、どちらも奇関数なので、$sin$ だけの級数でした。

  グラフが縦軸について左右対称（偶関数）なら $cos$ だけ、原点について点対称（奇関数）なら $sin$ だけ、と、計算の前に見抜けます。
]

#part[弦の形を $sin$ で表す]

#step(5, [半分の区間の関数を、奇関数として広げる])[
  両端を固定した長さ $L$ の弦の形は、区間 $0 <= x <= L$ でだけ決まった関数 $f(x)$ で、両端で $f(0) = f(L) = 0$ です。

  これを $sin$ の和で書くために、次のように、周期 $2 L$ の奇関数に広げます（図2.2）。
  + $-L <= x <= 0$ では、$f(x) = -f(-x)$ と決めます（原点について点対称に折り返す）。
  + それを、周期 $2 L$ でくり返します。
  広げた関数は奇関数なので、ステップ4から $sin$ だけの級数になり
  $ f(x) = sum_(n = 1)^infinity b_n sin (n pi x) / L, quad b_n = 2 / L integral_0^L f(x) sin (n pi x) / L dif x $
  です。係数の式は、第8巻第10節で、有限個の $s_n$ の和について作った式と同じです。連続で区分的になめらかな弦の形なら、フーリエ級数の収束の定理から、この級数は $0 <= x <= L$ で $f(x)$ に等しくなります（$f(0) = f(L) = 0$ なので、両端でも値は飛びません。値が飛ぶ形では、その点で左右の平均になります）。
]

#zu("2.2", fig22, [$0 <= x <= L$ の弦の形（青）を、$-L <= x <= 0$ へ原点について点対称に折り返し（橙の破線）、周期 $2 L$ でくり返す。広げた関数は奇関数なので、$sin$ だけの級数になる。])

#example("read-3",title: [中央をつまんだ弦])[
  長さ $L$ の弦の中央を高さ $h$ までつまんだ、三角形の形（図2.3の灰色）
  $ f(x) = cases(2 h x \/ L & quad (0 <= x <= L \/ 2), 2 h (L - x) \/ L & quad (L \/ 2 <= x <= L)) $
  を、$sin$ の級数で表します。

  まず、どの $n$ が残るかを、形の対称性で見ます。$f$ は $x = L \/ 2$ について左右対称です。$sin(n pi x \/ L)$ で $x$ を $L - x$ に変えると $sin(n pi - n pi x \/ L) = (-1)^(n + 1) sin(n pi x \/ L)$ なので、$n$ が偶数の部品は $x = L \/ 2$ について左右で符号が反対です。

  偶数の $n$ では、積分の左半分と右半分が打ち消し合って、$b_n = 0$ です。

  $n$ が奇数のときは、左半分と右半分が同じ値なので、左半分の2倍です。部分積分で
  $ integral_0^(L \/ 2) x sin (n pi x) / L dif x = [- (L x) / (n pi) cos (n pi x) / L]_0^(L \/ 2) + L / (n pi) integral_0^(L \/ 2) cos (n pi x) / L dif x = 0 + L^2 / (n^2 pi^2) sin (n pi) / 2 $
  です（奇数の $n$ では $cos(n pi \/ 2) = 0$ です）。したがって
  $ b_n = 2 / L times 2 integral_0^(L \/ 2) (2 h x) / L sin (n pi x) / L dif x = (8 h) / (n^2 pi^2) sin (n pi) / 2 $
  で、$b_1 = 8 h \/ pi^2 approx 0.81 h$、$b_3 = -8 h \/ (9 pi^2) approx -0.090 h$、$b_5 approx 0.032 h$ です。図2.3のように、$n = 3$ までで、ほとんど三角形の形になります。

  物理として読むと、弦の中央をつまんで離すと、偶数番目の形（中央が節になる形）はまったく含まれません。つまむ場所で、弦の音色が変わる理由の1つです。
]

#zu("2.3", fig23, [中央を高さ $h$ までつまんだ弦の形（灰色）と、$sin$ の級数を $n = 1$ まで（橙の破線）、$n = 3$ まで（青）足したもの。])

#stuck[
  #qa(
    [部分積分で、$(-1)^n$ や $sin(n pi \/ 2)$ のような、$n$ で値が変わる式が出てきて、整理できません。],
    [$n$ の偶奇や4で割った余りで場合分けして、表にするのが確実です。$cos n pi$ は $n$ が偶数なら1、奇数なら $-1$ なので $(-1)^n$ と書けます。$sin(n pi \/ 2)$ は $n = 1, 2, 3, 4$ で $1, 0, -1, 0$ をくり返します。$sin n pi$ は、どんな整数 $n$ でも0です。],
  )
]

#summary[周期 $2 L$ の関数は、波数 $n pi \/ L$ の $cos$ と $sin$ の限りない和（フーリエ級数）で表せます。弦の形は、奇関数に広げて $sin$ だけの級数で表します。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  周期 $2 L$ の関数 $f$ が、$0 < x < L$ で $1$、$-L < x < 0$ で $0$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　フーリエ係数 $a_0$、$a_n$、$b_n$（$n >= 1$）を求め、フーリエ級数を書きなさい。],
    [(2)　(1) の級数の $x = 0$ での値を求め、フーリエ級数の収束の定理と合っていることを確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  $-pi <= x <= pi$ で $f(x) = |x|$ とし、周期 $2 pi$ でくり返した関数（三角形の波）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　フーリエ級数を求めなさい。],
    [(2)　(1) で $x = 0$ とおいて、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c = pi^2 \/ 8$ を示しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  $-pi <= x <= pi$ で $f(x) = x^2$ とし、周期 $2 pi$ でくり返した関数を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　フーリエ係数を求め、$x^2 = pi^2 \/ 3 + 4 sum_(n = 1)^infinity (-1)^n cos n x \/ n^2$（$-pi <= x <= pi$）を示しなさい。],
    [(2)　$x = pi$ とおいて、$sum_(n = 1)^infinity 1 \/ n^2 = pi^2 \/ 6$ を示しなさい。$x = pi$ で級数を使ってよい理由も答えなさい。],
  )
]

#exercise("s2.4", [2.4])[
  両端を固定した長さ $L$ の弦が、$f(x) = x (L - x)$ の形になっています。$sin$ の級数の係数が、$n$ が偶数なら $b_n = 0$、奇数なら $b_n = 8 L^2 \/ (n^3 pi^3)$ であることを示しなさい。

  偶数の $n$ で0になる理由を、形の対称性で説明しなさい。
]

#deepdive[
  弦の形を $sin$ の級数で表すと、それぞれの部品は、形を保ったまま、決まった角振動数で振動します。

  弦の運動を、部品ごとの単振動の重ね合わせとして解くのが、第11巻第6節「弦の振動をモードに分ける」です。

  $cos$ だけの級数（偶関数に広げる）は、端で傾きが0になる問題、たとえば、端から熱が出入りしない棒の温度の分布に使います（第26巻第2節「拡散方程式を解く」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([周期 $2 L$ の関数のフーリエ級数を書き、フーリエ係数を積分で求められる], [ステップ1〜3、フーリエ級数の定義、定理「フーリエ級数の収束」、式を読む、図2.1、よくある誤解、確認問題2.1〜2.3]),
  ([偶奇を使って、$cos$ だけ、または $sin$ だけの級数になることを見抜ける], [ステップ4、確認問題2.2・2.3]),
  ([区間 $0 <= x <= L$ の関数を、$sin$ だけの級数で表せる], [ステップ5、図2.2・2.3、#study-ref("read-3")[解説例「中央をつまんだ弦」]、手が止まりやすいところ、確認問題2.4]),
)

#nextsec([第3節　複素フーリエ級数])[
  この節では、$cos$ と $sin$ を部品にしました。次の節では、オイラーの公式で $cos$ と $sin$ を $upright(e)^(ii k x)$ の形にまとめた複素フーリエ級数を作ります。

  微分や平行移動がかけ算になる便利な形で、第9巻第9節の輪の上の質点の列のずれを分ける式（離散フーリエ変換）も、同じ形で書けます。
]
]
