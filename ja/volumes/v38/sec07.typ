#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：無限井戸（0 < x < L）のエネルギー固有値E_n = n²E₁（n = 1〜4、灰色の横線）と、固有関数 φ_n = √(2/L) sin(nπx/L)（青）。
// φ_nはE_nの線を0として、振れ幅1.2（エネルギーの目盛りでE₁ の1.2~倍）で描く。縦はE₁ を単位に0〜17.5。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lx = 4.0
  let sy = 0.25
  line((0, 0), (0, 18 * sy), stroke: 2.0pt + c.sub)
  line((lx, 0), (lx, 18 * sy), stroke: 2.0pt + c.sub)
  line((0, 0), (lx, 0), stroke: 0.8pt + c.sub)
  for k in range(0, 9) {
    line((-0.18 - 0.0, k * 0.5), (0, k * 0.5 + 0.18), stroke: 0.4pt + c.sub)
    line((lx, k * 0.5), (lx + 0.18, k * 0.5 + 0.18), stroke: 0.4pt + c.sub)
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  content((lx, -0.12), anchor: "north", lab(size: 8pt)[$L$])
  for n in (1, 2, 3, 4) {
    let e = n * n
    line((0, e * sy), (lx, e * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line(..range(0, 121).map(i => { let x = i / 120; (x * lx, (e + 1.2 * calc.sin(n * calc.pi * x)) * sy) }), stroke: 1.2pt + c.blue)
    content((lx + 0.3, e * sy), anchor: "west", lab(size: 8pt)[#if n == 1 [$E_1$] else [$E_#n = #e E_1$]])
  }
  content((-0.35, 18 * sy), anchor: "east", lab(size: 8pt)[$V = infinity$])
  content((lx + 0.35, 18 * sy), anchor: "west", lab(size: 8pt)[$V = infinity$])
})

// 図7.2：確率密度 |φ_n|² = (2/L) sin²(nπx/L)。n = 1（青）とn = 10（緑）。橙の破線は、壁のあいだを一定の速さで往復する
// 古典的な粒子の確率密度1/L。縦は1/Lを単位に0〜2.2。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 1.0
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((0, 0), (0, 2.45 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 2.5 * sy), anchor: "south", lab(size: 8pt)[$|phi_n|^2$])
  for (v, t) in ((1, [$1 slash L$]), (2, [$2 slash L$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (v, t) in ((0.5, [$L slash 2$]), (1, [$L$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  fplot(x => 2 * calc.pow(calc.sin(10 * calc.pi * x), 2), 0, 1, sx: sx, sy: sy, n: 600, stroke: 0.9pt + c.green)
  fplot(x => 2 * calc.pow(calc.sin(calc.pi * x), 2), 0, 1, sx: sx, sy: sy, n: 200, stroke: 1.4pt + c.blue)
  line((0, 1 * sy), (1 * sx, 1 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  let lx = 1.18 * sx
  for (k, col, txt, dsh) in ((0, c.blue, [$n = 1$], false), (1, c.green, [$n = 10$], false), (2, c.orange, [古典的な粒子], true)) {
    let y = 2.1 - k * 0.42
    line((lx, y), (lx + 0.45, y), stroke: if dsh { (paint: col, thickness: 1.0pt, dash: "dashed") } else { 1.3pt + col })
    content((lx + 0.55, y), anchor: "west", lab(size: 8pt, fill: col, txt))
  }
})

#opener(no: 7, title: [無限に深い井戸], subtitle: [壁にはさまれた粒子の、とびとびのエネルギーと定在波])

#goals(time: [70〜90分],
  [#strong[無限井戸]の境界条件を説明し、エネルギー固有値$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$と、規格化した固有関数を導ける],
  [固有関数を弦の定在波とくらべ、節の数や、いちばん低いエネルギーが0にならないことを説明できる],
  [固有関数どうしが直交することを示し、原子や原子核の大きさの井戸でエネルギーを見積もれる],
)

#prereq[第11巻第5節（弦の定在波）、第6節（定常状態）、第2節（規格化）、第2巻第7節（双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節で、閉じこめられた粒子のエネルギーはとびとびの値に限られることを見ました。けれども、どんな値になるかは、図6.2のように数値で探すしかありませんでした。

この節では、いちばん簡単な閉じこめ方、つまり越えられない2~つの壁のあいだに粒子を入れた場合を、正確に解きます。

両端を固定した弦の定在波とそっくり同じ形が現れ、エネルギーが整数の2乗に比例して並びます。分子の中を動く電子や、半導体の薄い層に閉じこめた電子のエネルギーを見積もるときの、出発点になる模型です。

#recall(src: [第11巻第5節、第6節、第2節、第2巻第7節])[
  - 弦の定在波（第11巻第5節）：両端$x = 0$、$L$を固定した弦の基準振動は$sin(n pi x slash L)$（$n = 1, 2, 3, dots$）の形で、波長は$lambda_n = 2 L slash n$、隣り合う節の間隔は$lambda slash 2$です。
  - 定常状態（第6節）：定常状態$phi(x) ee^(-ii E t slash ℏ)$の$phi$は、時間に依存しない方程式$-(ℏ^2 slash (2 m)) phi'' + V phi = E phi$を満たします。$E < V$の一定の$V$の場所では、$phi$は$kappa = sqrt(2 m (V - E)) slash ℏ$として$ee^(-kappa x)$のように減ります。
  - 規格化（第2節）：$integral |phi|^2 dif x = 1$となるように定数を決めます。
  - 双曲線関数（第2巻第7節）：$cosh u = (ee^u + ee^(-u)) slash 2$、$sinh u = (ee^u - ee^(-u)) slash 2$は2~回微分すると元に戻り、$sinh u$の符号は$u$の符号と同じです。
]

#part[壁にはさまれた粒子]

#step(1, [壁の中には入れない])[
  $0 < x < L$では$V = 0$、その外では$V = V_0$とし、$V_0$を限りなく大きくした井戸を考えます。壁の中（たとえば$x > L$）では、$phi$は$ee^(-kappa (x - L))$のように減り、しみ出す深さ$1 slash kappa = ℏ slash sqrt(2 m (V_0 - E))$は、$V_0 -> infinity$で0になります。

  したがって、壁の中では$phi = 0$です。$V$が有限なら、方程式$phi'' = (2 m slash ℏ^2)(V - E) phi$の右辺が有限なので、$phi$も$phi'$もとばずにつながります。$phi$がつながっていることから
  $ phi(0) = 0, quad phi(L) = 0 $
  です。両端を固定した弦と同じ境界条件です。
]

#step(2, [井戸の中の解])[
  井戸の中では$V = 0$なので、$-(ℏ^2 slash (2 m)) phi'' = E phi$です。$E > 0$として$k = sqrt(2 m E) slash ℏ$とおくと$phi'' = -k^2 phi$で、解は
  $ phi = A sin k x + B cos k x $
  です。$phi(0) = 0$から$B = 0$です。$phi(L) = A sin k L = 0$で、$A = 0$では粒子がいなくなるので、$sin k L = 0$、つまり
  $ k L = n pi quad (n = 1, 2, 3, dots) $
  です。$n = 0$では$phi$がどこでも0になり、負の$n$は$phi$の符号を変えるだけなので、正の$n$だけで十分です。

  $E <= 0$では、両端で0になる解がありません（確認問題7.1）。
]

#step(3, [エネルギーと規格化])[
  $k_n = n pi slash L$から、エネルギーは
  $ E_n = (ℏ^2 k_n^2) / (2 m) = (n^2 pi^2 ℏ^2) / (2 m L^2) = (n^2 h^2) / (8 m L^2) $
  です。規格化は、$sin^2 theta = (1 - cos 2 theta) slash 2$を使うと、$cos$の項は$0$から$L$の積分で消えるので
  $ integral_0^L A^2 sin^2(n pi x slash L) dif x = A^2 L / 2 = 1 $
  から$A = sqrt(2 slash L)$です。
]

#definition(title: [定義　無限井戸])[
  $0 < x < L$で$V = 0$、その外で$V = infinity$のポテンシャルを、#strong[無限井戸]（infinite square well）と呼びます。エネルギー固有値と、規格化したエネルギー固有関数は
  $ E_n = (n^2 pi^2 ℏ^2) / (2 m L^2), quad phi_n (x) = sqrt(2 / L) sin(n pi x slash L) quad (n = 1, 2, 3, dots) $
  です（井戸の外では$phi_n = 0$）。
]

#readeq[
  - #strong[大きさ]：$E_n$は$n^2$に比例し、井戸の幅の2乗と質量に反比例します。せまく、軽いほど、エネルギーの間隔が大きくなります。
  - #strong[節と波長]：$phi_n$は井戸の中に$n - 1$~個の節をもちます（図7.1）。波長は$lambda_n = 2 L slash n$で、ド・ブロイの関係$p = h slash lambda_n = n h slash (2 L)$から$E = p^2 slash (2 m)$を計算しても$E_n$になります。
  - #strong[いちばん低いエネルギー]：$E_1 > 0$です。井戸の中では、波長は$2 L$より長くなれないので、運動エネルギーは$(h slash (2 L))^2 slash (2 m) = E_1$より小さくなれません。粒子は、井戸の中で止まっていられないのです。いちばん低いエネルギーの状態を、#strong[基底状態]（ground state）と呼びます。
]

#zu("7.1", fig71, [無限井戸のエネルギー固有値（破線）と固有関数（青）。それぞれの$phi_n$は、$E_n$の線を0として描いた。$phi_n$の節は$n - 1$~個で、両端を固定した弦の定在波と同じ形。])

#example("read-7",split:false,title: [原子の大きさと原子核の大きさの井戸])[
  電子を幅$L = 0.30$~nm（原子くらい）の井戸に入れると
  $ E_1 = h^2 / (8 m L^2) = (6.63 times 10^(-34))^2 / (8 times 9.11 times 10^(-31) times (0.30 times 10^(-9))^2) "J" approx 6.7 times 10^(-19) "J" $
  で、約4.2~eVです。原子の中の電子のエネルギーが数eVになるのは、このためです。

  陽子を幅$L = 1.0 times 10^(-14)$~m（原子核くらい）の井戸に入れると、質量が電子の1836~倍、幅が$1 slash (3.0 times 10^4)$~倍なので
  $ E_1 = (6.63 times 10^(-34))^2 / (8 times 1.673 times 10^(-27) times (1.0 times 10^(-14))^2) "J" approx 3.3 times 10^(-13) "J" $
  で、約2.1~MeVです。原子核のエネルギーがMeVの大きさになるのも、同じ見積もりで分かります。
]

#part[固有関数の性質]

#step(4, [確率密度と古典的な粒子])[
  確率密度$|phi_n|^2 = (2 slash L) sin^2 (n pi x slash L)$は、$n = 1$では井戸の中央でいちばん大きく、壁の近くでは0に近づきます（図7.2）。

  一方、壁のあいだを一定の速さで往復する古典的な粒子は、どこにも同じ時間だけいるので、確率密度は$1 slash L$で一定です。

  $n$を大きくすると、$|phi_n|^2$の山と谷は細かくなり、少しの幅でならすと$1 slash L$に近づきます。エネルギーが大きく、波長が短いほど、量子力学の結果は古典的な粒子の結果に近づくのです。
]

#zu("7.2", fig72, [無限井戸の確率密度。$n = 1$（青）は中央に集まり、$n = 10$（緑）は細かく振動して、少しの幅でならすと古典的な粒子の値$1 slash L$（橙の破線）に近づく。])

#step(5, [固有関数は直交する])[
  ちがう番号$m$、$n$（この$m$は質量ではありません）の固有関数の積を積分すると、$2 sin a sin b = cos(a - b) - cos(a + b)$から
  $ integral_0^L phi_m phi_n dif x = 1 / L integral_0^L (cos ((m - n) pi x) / L - cos ((m + n) pi x) / L) dif x = 0 quad (m != n) $
  です。$m - n$と$m + n$はどちらも0でない整数なので、どちらの$cos$も$0$から$L$までの積分で0になります。

  規格化と合わせて、$integral_0^L phi_m phi_n dif x$は$m = n$で1、$m != n$で0です。この性質（直交性）は、第8節で、どんな波動関数も固有関数の重ね合わせで表すときに使います。
]

#stuck[
  #qa(
    [壁のところで$phi'$がつながっていなくてもよいのですか。],
    [無限の高さの壁では、かまいません。$phi'$がつながる必要があるのは、ポテンシャルが有限のときです。$V_0$が有限の壁では、壁の中の$phi(L) ee^(-kappa (x - L))$と傾きがそろうので$phi(L) = -phi'(L) slash kappa$です。井戸の中の傾き$phi'(L)$は有限のまま$kappa -> infinity$となるので、条件は$phi(L) = 0$だけが残ります。],
  )
]

#misread[
  「いちばん低いエネルギーの状態では、粒子は止まっている」は誤りです。井戸の中では$V = 0$なので、$E_1 = h^2 slash (8 m L^2)$はすべて運動エネルギーで、0ではありません。

  粒子を幅$L$に閉じこめると、それだけで運動エネルギーが生まれます。
]

#summary[無限井戸では$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$で、固有関数は弦の定在波と同じ形です。\ いちばん低いエネルギーも0でなく、固有関数どうしは直交します。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  無限井戸（幅$L$）について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$E = 0$と$E < 0$のそれぞれで、$phi(0) = phi(L) = 0$を満たす0でない解がないことを示しなさい。],
    [(2)　$phi_n$の節の数を答えなさい。また、中央からの座標$y = x - L slash 2$で書くと、$n$が奇数の$phi_n$は$y$の偶関数、偶数の$phi_n$は奇関数になることを示しなさい。],
    [(3)　$n = 1$の状態で、粒子が$0 <= x <= L slash 3$に見つかる確率を求め、古典的な粒子の値$1 slash 3$とくらべなさい。],
  )
]

#exercise("s7.2", [7.2])[
  幅$L$の無限井戸の中の電子が、$n = 2$の状態から$n = 1$の状態に移るとき、差のエネルギーをもつ光子を1~つ出すとします（$h = 6.63 times 10^(-34)$~J·s、$m = 9.11 times 10^(-31)$~kg、$c = 3.00 times 10^8$~m/s）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　出る光の波長が600~nmになる$L$を求めなさい。],
    [(2)　$L$を2~倍にすると、波長は何#sym.wj;倍になりますか。],
    [(3)　(1)の$L$で、$n = 3$から$n = 2$に移るときの波長を求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  幅$L$の無限井戸で、ある時刻の波動関数が$psi = A (phi_1 + 2 phi_2)$だとします（$A > 0$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　直交性を使って規格化し、$A$を求めなさい。],
    [(2)　$integral_0^(L slash 2) phi_1 phi_2 dif x = 4 slash (3 pi)$を示しなさい。],
    [(3)　粒子が左半分$0 <= x <= L slash 2$に見つかる確率を求めなさい。],
  )
]

#deepdive[
  壁の高さが有限の井戸は第39巻第3節「有限の深さの井戸」で、3~次元の箱は第41巻第1節「3次元の箱」で扱います。

  閉じこめるとエネルギーの下限が生まれることは、第39巻第8節「不確定性関係」でまとめます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([無限井戸の境界条件を説明し、エネルギー固有値と規格化した固有関数を導ける], [ステップ1〜3、定義（無限井戸）、手が止まりやすいところ、確認問題7.1]),
  ([固有関数を定在波とくらべ、節の数と、いちばん低いエネルギーが0でないことを説明できる], [式を読む、図7.1・7.2、ステップ4、よくある誤解、確認問題7.1]),
  ([直交性を示し、いろいろな大きさの井戸でエネルギーを見積もれる], [ステップ5、#study-ref("read-7")[解説例「原子の大きさと原子核の大きさの井戸」]、確認問題7.2・7.3]),
)

#nextsec([第8節　重ね合わせと時間発展])[
  エネルギーのちがう定常状態を重ね合わせて、時間とともに動く波動関数を作ります。
]
]
