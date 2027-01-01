#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：定在波 2a sin kx cos ωt のいくつかの時刻の形。節（赤の点）は動かず、腹で振れ幅が最大
#let fig51 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let lam = 3.4
  let A = 1.0
  line((-0.2, 0), (2 * lam + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * lam + 0.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  let phases = ((0, c.blue, 1.0pt, none), (0.25, c.blue, 0.6pt, "dashed"), (0.5, c.blue, 0.6pt, none), (0.75, c.orange, 0.6pt, "dashed"), (1, c.orange, 1.0pt, none))
  for (p, col, th, ds) in phases {
    let f = calc.cos(p * calc.pi)
    curve(X => (X, A * f * calc.sin(2 * calc.pi * X / lam)), 0, 2 * lam, n: 200, stroke: (paint: col, thickness: th, dash: ds))
  }
  for m in range(0, 5) {
    circle((m * lam / 2, 0), radius: 0.08, fill: c.red, stroke: none)
  }
  content((-0.1, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.red)[節])
  content((lam / 4, A + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[腹])
  line((lam, A + 0.14), (1.5 * lam, A + 0.14), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((1.25 * lam, A + 0.17), anchor: "south", lab(size: 8pt, fill: c.sub)[$lambda \/ 2$])
})

// 図5.2：両端を固定した弦の基準振動 n = 1, 2, 3（実線と破線は、半周期ずれた時刻の形）。
// 点は、同じ長さに9つのおもりを並べた列（第9巻第9節）の基準振動の形
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let Lx = 7.2
  let A = 0.6
  for (i, n) in (1, 2, 3).enumerate() {
    let y0 = -1.65 * i
    line((0, y0), (Lx, y0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    rect((-0.18, y0 - 0.45), (0, y0 + 0.45), fill: c.sub.lighten(60%), stroke: none)
    rect((Lx, y0 - 0.45), (Lx + 0.18, y0 + 0.45), fill: c.sub.lighten(60%), stroke: none)
    curve(X => (X, y0 + A * calc.sin(n * calc.pi * X / Lx)), 0, Lx, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
    curve(X => (X, y0 - A * calc.sin(n * calc.pi * X / Lx)), 0, Lx, n: 160, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    for j in range(1, 10) {
      let X = j * Lx / 10
      circle((X, y0 + A * calc.sin(n * calc.pi * j / 10)), radius: 0.07, fill: c.orange, stroke: none)
    }
    content((Lx + 0.3, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$n = #n$])
  }
  content((0, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 0$])
  content((Lx, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = L$])
})

// 図5.3：左端を固定し、右端を自由端（軽い輪が、なめらかな棒に沿って動く）にした弦の基準振動 n = 1, 2
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let Lx = 6.0
  let A = 0.6
  for (i, n) in (1, 2).enumerate() {
    let y0 = -1.7 * i
    line((0, y0), (Lx, y0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    rect((-0.18, y0 - 0.45), (0, y0 + 0.45), fill: c.sub.lighten(60%), stroke: none)
    line((Lx, y0 - 0.8), (Lx, y0 + 0.8), stroke: (paint: c.sub, thickness: 1.2pt))
    let kk = (n - 0.5) * calc.pi / Lx
    curve(X => (X, y0 + A * calc.sin(kk * X)), 0, Lx, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
    curve(X => (X, y0 - A * calc.sin(kk * X)), 0, Lx, n: 160, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    circle((Lx, y0 + A * calc.sin(kk * Lx)), radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 0.8pt))
    content((Lx + 0.3, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$n = #n$])
  }
  content((Lx + 0.2, 0.75), anchor: "west", lab(size: 8pt, fill: c.red)[軽い輪])
})

#opener(no: 5, title: [定在波と境界条件], subtitle: [端の条件が、許される波長を決める])

#goals(time: [80〜100分],
  [逆向きに進む2つの正弦波の和として#strong[定在波]を書き、節と腹の位置を求められる],
  [固定端と自由端の#strong[境界条件]を式で書き、両端を固定した弦の基準振動の波長と振動数を求められる],
  [弦の基準振動が、第9巻のおもりの列の基準振動で、おもりの数を増やした極限であることを確かめられる],
)

#prereq[第4節（正弦波）、第2節（弦の運動方程式）、第9巻第7節（基準振動）、第9巻第9節（格子振動の基準振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ギターの弦は、両端がしっかり固定されています。弦をはじくと、波は端で折り返し、右へ進む波と左へ進む波が重なります。

すると、弦は波が進んでいくようには見えず、その場で上下にふるえて見えます。そして、1本の弦が出す音の振動数は、でたらめではなく、いくつかの決まった値（基本の音と、その整数倍の倍音）だけです。

第9巻では、ばねでつながったおもりの列が、決まった角振動数の基準振動をもつことを見ました。この節では、弦の両端の条件が、許される波長を決めることを示します。

その結果は、第9巻のおもりの列の基準振動で、おもりの数を限りなく増やしたものになっています。

#recall(src: [第4節、第2節、第1節、第9巻第7・9節])[
  - 逆向きの正弦波の和（第4節確認問題4.3）：右へ進む正弦波と左へ進む正弦波を足すと、次のように、場所の関数と時刻の関数の積になります。
    $ a cos(k x - omega t) + a cos(k x + omega t) = 2 a cos k x cos omega t $
  - 弦の運動方程式（第2節）：張力 $S$、線密度 $rho$ の弦のずれ $u$ は、波動方程式に従い、波の速さは $v = sqrt(S \/ rho)$ です。$sin k x cos omega t$ が解になるのは、$omega = v k$ のときです。
  - 基準振動（第9巻第7節）：系のすべての部分が、同じ角振動数で、決まった形を保ったまま振動する動きです。
  - 格子振動の基準振動（第9巻第9節）：両端を壁に固定した $N$ 個のおもり（間隔 $a$）の $j$ 番目の基準振動は、$n$ 番目のおもりのずれが $sin(n j pi \/ (N + 1))$ に比例する形で、角振動数は $omega_j = 2 Omega sin(theta_j \/ 2)$、$theta_j = j pi \/ (N + 1)$ でした。$Omega$ は、ばね定数をおもりの質量で割った値の平方根です（第1節）。
]

#part[定在波]

#step(1, [その場で振動する波])[
  同じ振幅、同じ波数、同じ角振動数で、逆向きに進む2つの正弦波を、今度は差をとって重ねます。$cos(alpha - beta) - cos(alpha + beta) = 2 sin alpha sin beta$ から
  $ a cos(k x - omega t) - a cos(k x + omega t) = 2 a sin k x sin omega t $
  です。右辺は、$x$ だけの関数 $2 a sin k x$ と、$t$ だけの関数 $sin omega t$ の積です。弦のすべての点が、同じ角振動数 $omega$ で、そろって振動し、形 $sin k x$ は変わりません（図5.1）。波は右へも左へも進まず、その場で振動するだけです。

  $sin k x = 0$ の点、つまり $x = 0$、$lambda \/ 2$、$lambda$、…はいつも動かず、その中間の点は、いちばん大きく振動します。隣り合う動かない点の間隔は、波長の半分です。
]

#definition(title: [定義　定在波・節・腹])[
  $u(x, t) = X(x) cos(omega t - phi)$ のように、場所の関数と時刻の関数の積で表され、形を保ったまま、その場で振動する波を、#strong[定在波]（standing wave）と呼びます。

  いつも動かない点を#strong[節]（node）、振動がいちばん大きい点を#strong[腹]（antinode）と呼びます。

  正弦関数の形の定在波では、隣り合う節の間隔は $lambda \/ 2$ です。
]

#zu("5.1", fig51, [定在波 $2 a sin k x sin omega t$ のいくつかの時刻の形（青から橙へ、半周期分）。節（赤の点）はいつも動かず、腹で振れ幅が最大になる。隣り合う節の間隔は $lambda \/ 2$。])

#misread[
  「定在波は、波が止まっているので、弦は動いていない」は誤りです。節以外の点は振動しています。

  止まっているのは形の「場所」で、山の位置が右へも左へも動かないのです。どの点も同じ角振動数でそろって動くので、全体の形は、振幅が変わるだけで保たれます。
]

#part[端の条件]

#step(2, [固定端と自由端])[
  弦の端が、どんな動きを許されるかを式で書きます。

  - #strong[固定端]：端 $x = 0$ が動かないように留めてあれば、すべての時刻で $u(0, t) = 0$ です。
  - #strong[自由端]：端 $x = L$ に、質量の無視できる輪をつけ、その輪が、$u$ の向きのなめらかな棒に沿って動けるようにします（図5.3）。輪にはたらく縦の力は、弦の張力の縦の成分 $-S (partial u \/ partial x)(L, t)$ だけです（第2節ステップ2と同じく、傾きが小さいとします。輪を左へ引くので負の符号）。質量0の輪に0でない力がはたらくと、加速度が限りなく大きくなるので、この力は0でなければなりません。つまり、すべての時刻で $(partial u \/ partial x)(L, t) = 0$ です。弦は、端で傾き0（棒に垂直）になります。
]

#definition(title: [定義　境界条件])[
  波動方程式の解が、物体の端（境界）で、すべての時刻に満たさなければならない条件を、#strong[境界条件]（boundary condition）と呼びます。

  弦では、固定端の条件は $u = 0$、自由端の条件は $partial u \/ partial x = 0$ です。
]

#part[両端を固定した弦]

#step(3, [許される波長は、とびとびになる])[
  長さ $L$ の弦の、両端 $x = 0$ と $x = L$ を固定します。その場で振動する解を、次の形で探します。
  $ u = X(x) cos(omega t - phi) $
  波動方程式に入れると、$X$ は $X'' = -(omega \/ v)^2 X$ を満たします（ここでの $X''$ は、$x$ で2回微分したもの）。

  第3巻の単振動の方程式と同じ形なので、$k = omega \/ v$ として
  $ X(x) = A sin k x + B cos k x $
  です。固定端の条件 $X(0) = 0$ から $B = 0$ です。もう一方の条件 $X(L) = A sin k L = 0$ で、$A = 0$ では弦が動かないので、$sin k L = 0$、つまり
  $ k_n = (n pi) / L, quad lambda_n = (2 L) / n, quad omega_n = v k_n = (n pi v) / L quad (n = 1, 2, 3, dots) $
  です。弦の長さが、半波長の整数倍になる波だけが許されます。振動数は
  $ f_n = omega_n / (2 pi) = (n v) / (2 L) = n / (2 L) sqrt(S / rho) $
  で、$f_1$ の整数倍だけが並びます。
]

#definition(title: [定義　弦の基準振動])[
  両端を固定した長さ $L$ の弦の
  $ u_n (x, t) = sin (n pi x) / L cos(omega_n t - phi_n), quad omega_n = (n pi v) / L quad (n = 1, 2, 3, dots) $
  の形（とその定数倍）の振動を、#strong[弦の基準振動]と呼びます。弦のすべての点が同じ角振動数 $omega_n$ で、決まった形を保って振動するので、第9巻の基準振動の定義に当てはまります。

  $n = 1$ を基本振動（fundamental）、$n >= 2$ を $n$ 倍振動（harmonic）と呼びます。
]

#readeq[
  - #strong[意味]：$n$ 番目の基準振動は、両端のほかに $n - 1$ 個の節をもち、弦が $n$ 個の山と谷に分かれて振動します（図5.2）。
  - #strong[単位]：$v \/ L$ は（m/s）/m で 1/s、$f_n$ は Hz です。
  - #strong[確かめ]：$f_1 = (1 \/ (2 L)) sqrt(S \/ rho)$ は、弦が短いほど、張力が強いほど高く、重い弦ほど低くなります。ギターのフレットを押さえると音が高くなるのと同じです。
]

#zu("5.2", fig52, [両端を固定した弦の基準振動 $n = 1, 2, 3$（実線と破線は、半周期ずれた時刻の形）。橙の点は、同じ長さに9つのおもりを等間隔に並べた列の、$j = n$ の基準振動の形（第9巻第9節。列の向きのずれを縦に描いた）。おもりの位置で、弦の形とちょうど同じ値をとる。])

#example("read-8",title: [ギターの弦の音])[
  第2節の#study-ref("read-3")[解説例「ギターの弦」]の弦（$v = 300$~m/s）を、長さ $L = 0.65$~m で張ると、基本振動の振動数は
  $ f_1 = v / (2 L) = 300 / (2 times 0.65) "Hz" approx 231 "Hz" $
  で、倍振動は $2 f_1 approx 462$~Hz、$3 f_1 approx 692$~Hz、…です。この弦で 440~Hz の基本振動を出すには、$L = v \/ (2 f) = 300 \/ 880 approx 0.34$~m まで短くします。
]

#part[おもりの列の極限]

#step(4, [おもりの列の基準振動と比べる])[
  長さ $L$ の弦の代わりに、両端の壁のあいだに $N$ 個のおもりを、間隔 $a = L \/ (N + 1)$ で並べます。$j$ 番目の基準振動の形は、おもり $n$（位置 $x_n = n a$）で
  $ sin (n j pi) / (N + 1) = sin (j pi x_n) / L $
  です。これは、弦の $j$ 番目の基準振動の形 $sin(j pi x \/ L)$ を、おもりの位置で読んだ値と、ちょうど同じです（図5.2の橙の点）。

  角振動数はどうでしょうか。第1節のように $v = a Omega$ と書きます。弦の波数を $k_j = j pi \/ L$ とすると、$theta_j = j pi \/ (N + 1) = k_j a$ なので
  $ omega_j = 2 Omega sin (k_j a) / 2 approx Omega k_j a = v k_j quad (k_j a med "が小さいとき") $
  です。$j$ を決め、第1節の連続極限のように $v = a Omega$ を変えずにおもりの数 $N$ を増やすと、$k_j a$ は0に近づき、おもりの列の角振動数は、弦の角振動数 $v k_j$ に近づきます。

  #strong[弦の基準振動は、おもりの列の基準振動の極限です]。

  違いもあります。おもりの列の基準振動は $N$ 個だけですが、弦の基準振動は限りなくたくさんあります。

  おもりの列では、$j$ が $N$ に近い基準振動（波長が間隔の数倍しかない振動）の角振動数は、弦の値から大きくずれます（第1節ステップ4）。
]

#stuck[
  #qa(
    [自由端で、輪の質量が0だと、なぜ傾きが0になるのですか。],
    [輪の運動方程式は（輪の質量）×（加速度）＝（縦の力）です。質量が0なら左辺は0なので、縦の力 $-S partial u \/ partial x$ は0でなければなりません。もし力が残ると、質量0の輪は一瞬で限りなく速く動いて、力が0になる向きに弦の傾きを直してしまいます。],
  )
]

#part[片方が自由端の弦]

#step(5, [固定端と自由端])[
  左端 $x = 0$ を固定し、右端 $x = L$ を自由端にします。左端の条件から、ステップ3と同じく $X = A sin k x$ です。

  右端の条件は $X'(L) = A k cos k L = 0$ なので、$cos k L = 0$、つまり
  $ k_n = ((n - 1 \/ 2) pi) / L, quad lambda_n = (4 L) / (2 n - 1), quad f_n = ((2 n - 1) v) / (4 L) quad (n = 1, 2, 3, dots) $
  です（図5.3）。基本振動の波長は弦の長さの4倍で、振動数は $f_1 = v \/ (4 L)$ の奇数倍だけが並びます。$f_1$ は、両端を固定した同じ長さの弦の半分です。
]

#zu("5.3", fig53, [左端を固定し、右端を自由端にした弦の基準振動 $n = 1$、$2$。右端の軽い輪（赤）は、なめらかな棒（灰）に沿って動き、弦は端で傾き0になる。弦の長さは、波長の4分の1の奇数倍。])

#summary[同じ振幅・振動数で逆向きに進む正弦波の和は定在波です。両端固定の弦では、波長 $2 L \/ n$、振動数 $n v \/ (2 L)$ の基準振動だけが許され、それはおもりの列の極限です。]

#exercise("E5-0", [1つの音で長さを決める],kind:[例題])[
両端を固定した弦で、波の速さは 120~m/s です。定在波の振動数を1つ測ると 300~Hz でした。弦の長さは1つに決まるでしょうか。可能な長さのうち短いほうから2つを求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  長さ 0.50~m の弦を張り、両端を固定します。張力は 100~N、線密度は $2.5 times 10^(-3)$~kg/m です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波の速さと、$n = 1$、$2$、$3$ の基準振動の波長と振動数を求めなさい。],
    [(2)　基本振動の振動数を 220~Hz にするには、張力をいくらにすればよいですか。],
  )
]

#exercise("s5.2", [5.2])[
  弦の定在波が $u = 0.010 sin(5.0 x) cos(300 t)$（$u$、$x$ は m、$t$ は s）と表されます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$0 <= x <= 1.5$~m にある節と腹の位置を求めなさい。],
    [(2)　この定在波を、右へ進む正弦波と左へ進む正弦波の和で書き、波の速さを求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  左端を固定し、右端を自由端にした長さ 1.0~m の弦で、波の速さは 100~m/s です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動数の小さいほうから3つの基準振動の振動数を求めなさい。],
    [(2)　$n = 2$ の基準振動の節の位置を、すべて求めなさい。],
  )
]

#exercise("s5.4", [5.4])[
  長さ $L$ の両端のあいだに、4つのおもりを等間隔に並べた列（$N = 4$、$a = L \/ 5$）を考えます。$v = a Omega$ とし、$sin 18 degree = 0.309$、$sin 72 degree = 0.951$ を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$j = 1$ の基準振動について、おもりの列の角振動数と、弦の角振動数 $v k_1 = v pi \/ L$ の比を求めなさい。],
    [(2)　$j = 4$ でも、弦の角振動数 $v k_4$ との比を求め、$j$ が大きいほど、弦との違いが大きいことを確かめなさい。],
  )
]

#deepdive[
  一方の端を閉じた管の中の空気の振動も、閉じた端が固定端、開いた端が（ほぼ）自由端の役をして、振動数が奇数倍だけ並びます（音の波は第59巻第12節「音波」）。

  量子力学では、箱に閉じこめた粒子の波が、両端を固定した弦と同じ形の定在波になり、とびとびのエネルギーが現れます（第38巻第7節「無限に深い井戸」）。

  円い太鼓の膜の振動では、基準振動の形が正弦関数でなくなり、ベッセル関数で表されます（第27巻第3節「ベッセル関数」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([定在波を、逆向きに進む正弦波の和として書き、節と腹の位置を求められる], [ステップ1、図5.1、定在波の定義、よくある誤解、確認問題5.2]),
  ([固定端と自由端の境界条件を書き、許される波長と振動数を求められる], [ステップ2・3・5、境界条件と弦の基準振動の定義、式を読む、#study-ref("read-8")[解説例「ギターの弦の音」]、手が止まりやすいところ、確認問題5.1・5.3]),
  ([弦の基準振動が、おもりの列の基準振動の極限であることを確かめられる], [ステップ4、図5.2、確認問題5.4]),
)

#nextsec([第6節　弦の振動をモードに分ける])[
  弦は、1つの基準振動だけで振動するとは限りません。はじいた弦の形は、たくさんの基準振動の重ね合わせです。

  次の節では、弦のどんな動きも、基準振動の和に分けられることを示します。第9巻の基準座標を弦に広げ、第10巻のフーリエ級数で、はじめの形から各基準振動の大きさを求めます。
]
]
