#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：3~次元調和振動子のエネルギー準位(N + 3/2)ℏω（N = 0〜3）を、lの列に分けて描く。
// 同じNにはl = N, N − 2, … が現れる。右の数は状態の数(N + 1)(N + 2)/2 = 1, 3, 6, 10と、そのlごとの内訳。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.75
  let cols = (1.2, 2.3, 3.4, 4.5)
  let lv = ((0, (0,), [1]), (1, (1,), [3]), (2, (0, 2), [$1 + 5 = 6$]), (3, (1, 3), [$3 + 7 = 10$]))
  line((0.2, 0), (0.2, 5.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0.2, 5.25 * sy), anchor: "south", lab(size: 8pt)[$E slash (ℏ omega)$])
  for (nn, ls, t) in lv {
    let y = (nn + 1.5) * sy
    line((0.2, y), (0.12, y), stroke: 0.6pt + c.sub)
    content((0.08, y), anchor: "east", lab(size: 8pt)[$#nn + 3 slash 2$])
    for l in ls {
      let x = cols.at(l)
      line((x - 0.38, y), (x + 0.38, y), stroke: 1.3pt + c.blue)
    }
    content((5.15, y), anchor: "west", lab(size: 8pt)[$N = #nn$：#t])
  }
  let heads = ([$l = 0$], [$l = 1$], [$l = 2$], [$l = 3$])
  for i in range(4) {
    content((cols.at(i), 0.9 * sy), anchor: "north", lab(size: 8pt)[#heads.at(i)])
  }
})

// 図8.2：N = 2の2~つの状態の動径の確率密度 |u|²（ℓ = √(ℏ/(mω))を単位、それぞれ規格化）。
// n_r = 1、l = 0（青）：u ∝ ρ(1 − 2ρ²/3)e^{−ρ²/2}、ρ = √(3/2)に節。n_r = 0、l = 2（橙）：u ∝ ρ³e^{−ρ²/2}、山は ρ = √3。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.1
  let sy = 2.6
  line((0, 0), (4.0 * sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.9 * sy + 0.3), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.0 * sx + 0.35, 0), anchor: "west", lab(size: 8pt)[$r slash ell$])
  content((0, 0.9 * sy + 0.32), anchor: "south", lab(size: 8pt)[$ell |u|^2$])
  for t in (1, 2, 3, 4) {
    line((t * sx, 0), (t * sx, -0.07), stroke: 0.6pt + c.sub)
    content((t * sx, -0.1), anchor: "north", lab(size: 8pt)[$#t$])
  }
  for v in (0.4, 0.8) {
    line((0, v * sy), (-0.07, v * sy), stroke: 0.6pt + c.sub)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt)[$#v$])
  }
  fplot(p => 6 / calc.sqrt(calc.pi) * calc.pow(p * (1 - 2 * p * p / 3), 2) * calc.exp(-p * p), 0, 4, sx: sx, sy: sy, n: 160, stroke: 1.0pt + c.blue)
  fplot(p => 16 / (15 * calc.sqrt(calc.pi)) * calc.pow(p, 6) * calc.exp(-p * p), 0, 4, sx: sx, sy: sy, n: 160, stroke: 1.0pt + c.orange)
  content((2.62 * sx, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$l = 0$（節が1~つ）])
  content((2.15 * sx, 0.78 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$l = 2$（節なし）])
})

#opener(no: 8, title: [3~次元の調和振動子], subtitle: [直交座標と球座標の2~通りで解き、縮退の数をそろえる])

#goals(time: [70〜90分],
  [#strong[3~次元調和振動子]を直交座標で解き、エネルギーと縮退の数を求められる],
  [動径方程式を級数で解き、$E = (2 n_r + l + 3 slash 2) ℏ omega$と、同じ$N$に現れる$l$の値を説明できる],
  [2~つの解き方の状態が、重ね合わせで移り合うことを、$N = 1$、$2$で確かめられる],
)

#prereq[第1節（積の形の解）、第4節（球面調和関数）、第5節（動径方程式）、第6節（級数が終わる条件）、第39巻第5節（量子調和振動子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ばねのように、ずれに比例して原点へ引きもどされる力は、固体の中で、つり合いの位置のまわりを3~つの向きに振動する原子など、3~次元でもあちこちに現れます。

どの向きにも同じ強さのばねなら、ポテンシャルは$r$だけで決まる中心力でもあります。この節では、同じ問題を、第1節のように直交座標で分けて解く方法と、第5・#box[6節]のように球座標の動径方程式で解く方法の2~通りで解きます。

答えがどのようにそろうかを見ると、縮退と角運動量の関係がよくわかります。

#recall(src: [第1節、第5・#box[6節]、第39巻第5節])[
  - 積の形の解（第1節）：ポテンシャルが$x$、$y$、$z$の項の和なら、固有関数は3~つの1~次元の解の積で、エネルギーはその和です。
  - 量子調和振動子（第39巻第5節）：$V = m omega^2 x^2 slash 2$のエネルギーは$(n + 1 slash 2) ℏ omega$です。$ell = sqrt(ℏ slash (m omega))$として、固有関数は次の形です。
    $ phi_0 prop ee^(-x^2 slash (2 ell^2)), quad phi_1 prop x ee^(-x^2 slash (2 ell^2)), quad phi_2 prop (2 x^2 / ell^2 - 1) ee^(-x^2 slash (2 ell^2)) $
  - 動径方程式（第5・#box[6節]）：$u = r R$は次の式を満たし、原点の近くで$u prop r^(l + 1)$です。第6節では級数で解き、級数が終わる条件からエネルギーを決めました。
    $ -ℏ^2 / (2 m) (dif^2 u) / (dif r^2) + (V + (ℏ^2 l (l + 1)) / (2 m r^2)) u = E u $
]

#part[直交座標で解く]

#definition(title: [定義　3~次元調和振動子])[
  ポテンシャルが
  $ V(bold(r)) = 1 / 2 m omega^2 (x^2 + y^2 + z^2) = 1 / 2 m omega^2 r^2 $
  の粒子を、#strong[3~次元調和振動子]（three-dimensional harmonic oscillator）と呼びます。

  どの向きにも同じ角振動数$omega$のばねがついている形です。
]

#step(1, [3~つの1~次元の振動子に分ける])[
  $V$は$x$、$y$、$z$の項の和なので、第1節と同じく、固有関数は$phi_(n_x) (x) phi_(n_y) (y) phi_(n_z) (z)$の積で、エネルギーは
  $ E = (n_x + 1 / 2) ℏ omega + (n_y + 1 / 2) ℏ omega + (n_z + 1 / 2) ℏ omega = (N + 3 / 2) ℏ omega, quad N = n_x + n_y + n_z $
  です（$n_x$、$n_y$、$n_z$は0以上の整数）。いちばん低いエネルギーは$3 ℏ omega slash 2$で、3~つの向きの零点エネルギーの和です。
]

#step(2, [縮退の数])[
  $N$を決めたとき、$n_x + n_y + n_z = N$を満たす0以上の整数の組の数を数えます。$n_x = k$と決めると、残りの$n_y + n_z = N - k$の組は$N - k + 1$~通りあります。

  $k = 0, 1, dots, N$について足すと
  $ sum_(k = 0)^N (N - k + 1) = (N + 1) + N + dots.c + 1 = ((N + 1)(N + 2)) / 2 $
  です。$N = 0, 1, 2, 3$で、縮退の数は$1, 3, 6, 10$です。
]

#part[球座標で解く]

#step(3, [動径方程式を単位のない形にする])[
  $V = m omega^2 r^2 slash 2$は$r$だけで決まるので、思い出そうの動径方程式が使えます。$rho = r slash ell$、$epsilon = 2 E slash (ℏ omega)$とおき、$r = ell rho$を入れて（$ℏ^2 slash (m ell^2) = ℏ omega$、$m omega^2 ell^2 = ℏ omega$）両辺を$ℏ omega slash 2$で割ると
  $ (dif^2 u) / (dif rho^2) = (rho^2 + (l (l + 1)) / rho^2 - epsilon) u $
  です。遠くでは$u'' approx rho^2 u$で、$u approx ee^(-rho^2 slash 2)$のようにふるまい、原点の近くでは$u prop rho^(l + 1)$です。そこで$u = rho^(l + 1) ee^(-rho^2 slash 2) g(rho)$とおきます。
]

#step(4, [$g$の方程式と漸化式])[
  $h = rho^(l + 1) ee^(-rho^2 slash 2)$とおくと、$h' = ((l + 1) slash rho - rho) h$、$h'' = (l (l + 1) slash rho^2 + rho^2 - (2 l + 3)) h$です。$u = h g$を入れて$h$で割ると
  $ g'' + 2 ((l + 1) / rho - rho) g' + (epsilon - 2 l - 3) g = 0 $
  です。$g = sum b_k rho^k$とおいて$rho^k$の係数をまとめると
  $ b_(k + 2) = (2 k + 2 l + 3 - epsilon) / ((k + 2)(k + 2 l + 3)) b_k $
  で、$rho^(-1)$の係数から$b_1 = 0$です。$g$は$rho$の偶数乗だけの級数です。
]

#step(5, [級数が終わる条件])[
  級数が終わらないと、$k$が大きいところで$b_(k + 2) slash b_k approx 2 slash k$になります。これは$ee^(rho^2) = sum rho^(2 j) slash j!$の係数の比（$k = 2 j$とおくと$1 slash (j + 1) approx 2 slash k$）と同じなので、$u$は$ee^(rho^2 slash 2)$のように大きくなり、規格化できません。

  したがって、ある偶数$k = 2 n_r$で$2 k + 2 l + 3 = epsilon$となる必要があり
  $ epsilon = 4 n_r + 2 l + 3, quad E = (2 n_r + l + 3 / 2) ℏ omega quad (n_r = 0, 1, 2, dots) $
  です。
]

#theorem(title: [3~次元調和振動子のエネルギー])[
  3~次元調和振動子のエネルギーは$E = (N + 3 slash 2) ℏ omega$（$N = 0, 1, 2, dots$）で、$N = 2 n_r + l$です。$N$を決めると、$l$は$N, N - 2, dots$で、最後は$N$の偶奇に応じて0か1です。縮退の数は
  $ sum_(l = N, N - 2, dots) (2 l + 1) = ((N + 1)(N + 2)) / 2 $
  で、直交座標で数えた数と一致します。
]

#readeq[
  - #strong[意味]：同じ$N$に、$l$のちがう状態がいくつも現れます（図8.1）。たとえば$N = 2$では、$l = 0$の1~個と$l = 2$の5~個で、合わせて6~個です。
  - #strong[記号]：$ell = sqrt(ℏ slash (m omega))$は長さの目安で、角運動量の量子数$l$とは別のものです。
  - #strong[パリティ]：$Y_(l m)$のパリティは$(-1)^l$（第4節ステップ7）で、$N$と$l$の偶奇は同じなので、$N$の準位の状態はどれもパリティ$(-1)^N$です。直交座標の$phi_(n_x) phi_(n_y) phi_(n_z)$のパリティ$(-1)^(n_x + n_y + n_z)$と合います。
]

#zu("8.1", fig81, [3~次元調和振動子のエネルギー準位を、$l$の列に分けて描いたもの。同じ$N$に$l = N, N - 2, dots$が現れ、状態の数は$1, 3, 6, 10$になる。])

#part[2~つの解き方をつなぐ]

#example("read-8",split:false,title: [$N = 1$の3~つの状態])[
  直交座標では、$N = 1$の状態は$(1, 0, 0)$、$(0, 1, 0)$、$(0, 0, 1)$の3~つで、$phi_1 prop x ee^(-x^2 slash (2 ell^2))$から
  $ x ee^(-r^2 slash (2 ell^2)), quad y ee^(-r^2 slash (2 ell^2)), quad z ee^(-r^2 slash (2 ell^2)) $
  に比例します（3~つの指数関数の積は$ee^(-r^2 slash (2 ell^2))$）。球座標では、$N = 1$は$n_r = 0$、$l = 1$で、$u = rho^2 ee^(-rho^2 slash 2)$から$R prop r ee^(-r^2 slash (2 ell^2))$です。

  $r Y_(1 0) prop z$、$r Y_(1, plus.minus 1) prop minus.plus (x plus.minus ii y)$（第4節）なので、球座標の3~つの状態は
  $ z ee^(-r^2 slash (2 ell^2)), quad (x plus.minus ii y) ee^(-r^2 slash (2 ell^2)) $
  に比例します。2~つの組は、重ね合わせで移り合います。直交座標の$x$の状態は、$m = 1$と$m = -1$を半分ずつ重ね合わせたもので、$L_z$の値は決まっていません。
]

#step(6, [$N = 2$の$l = 0$の状態])[
  $N = 2$、$l = 0$は$n_r = 1$で、$epsilon = 7$です。漸化式で$k = 0$とおくと
  $ b_2 = (3 - 7) / (2 times 3) b_0 = -2 / 3 b_0 $
  で、$g = 1 - 2 rho^2 slash 3$です。$rho = sqrt(3 slash 2)$に、動径方向の節が1~つあります（図8.2）。同じ$N = 2$の$l = 2$の状態は$u = rho^3 ee^(-rho^2 slash 2)$で、節はありません。

  直交座標の$N = 2$の6~つの状態から、この$l = 0$の状態を組み立てられることは、確認問題8.3で確かめます。
]

#zu("8.2", fig82, [$N = 2$の2~つの状態の$|u|^2$（$ell$を単位、それぞれ規格化）。$l = 0$の状態は$r = sqrt(3 slash 2) ell$に節があり、$l = 2$の状態は節がなく、遠心力ポテンシャルで原点から遠ざけられている。どちらも同じエネルギー$7 ℏ omega slash 2$。])

#stuck[
  #qa(
    [直交座標の状態と球座標の状態は、数は同じでも別の状態です。どちらが正しいのですか。],
    [どちらも正しい固有状態です。同じエネルギーの状態は縮退しているので、その重ね合わせもすべて固有状態です（第1節）。直交座標の状態は、$hat(H)$を3~つの向きの振動のエネルギー$hat(H)_x = hat(p)_x^2 slash (2 m) + m omega^2 hat(x)^2 slash 2$、$hat(H)_y$、$hat(H)_z$の和に分けたときの、それぞれの値が決まった組、球座標の状態は$hat(L)^2$、$hat(L)_z$の値が決まった組で、どの観測量の値を決めるかがちがうだけです。],
  )
]

#misread[
  「$N = 2$の準位には、$l = 1$の状態もある」は、3~次元調和振動子では誤りです。$N = 2 n_r + l$なので、$l$は$N$と同じ偶奇で、$N = 2$には$l = 0$と$l = 2$だけが現れます。
]

#summary[3~次元調和振動子のエネルギーは$(N + 3 slash 2) ℏ omega$で、$N = 2 n_r + l$です。\ 直交座標と球座標で状態の数はそろい、2~つの組は重ね合わせで移り合います。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  縮退の数と、現れる$l$を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$N = 3$の状態を、直交座標の$(n_x, n_y, n_z)$で数えなさい。],
    [(2)　$N = 3$に現れる$l$を答え、$2 l + 1$の和が(1)と一致することを確かめなさい。],
    [(3)　$N = 4$の縮退の数を、2~通りの方法で求めなさい。],
  )
]

#exercise("s8.2", [8.2])[
  動径方程式の級数を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$g''+2((l+1) slash rho-rho)g'+(epsilon-2 l-3)g=0$に$g=sum_(k=0)^infinity b_k rho^k$を入れ、漸化式と$b_1=0$を導きなさい。$epsilon=2 E slash (ℏ omega)$です。],
    [(2)　$N = 3$、$l = 1$の状態の$g$を求めなさい。],
    [(3)　いちばん低い状態（$N = 0$）で、$chevron.l r^2 chevron.r = 3 ell^2 slash 2$を示し、ポテンシャルエネルギーの期待値がエネルギーの半分になることを確かめなさい。積分は$integral_0^infinity rho^2 ee^(-rho^2) dif rho = sqrt(pi) slash 4$と$integral_0^infinity rho^4 ee^(-rho^2) dif rho = 3 sqrt(pi) slash 8$を使ってよい。],
  )
]

#exercise("s8.3", [8.3])[
  直交座標の状態から、球座標の状態を組み立てます（$ell = 1$とする）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$N = 2$の直交座標の状態のうち、$(2, 0, 0) + (0, 2, 0) + (0, 0, 2)$の重ね合わせが、$(2 r^2 - 3) ee^(-r^2 slash 2)$に比例することを示しなさい。],
    [(2)　(1)の動径関数が$l=0$の解$(1-2 r^2 slash 3)ee^(-r^2 slash 2)$に比例することを確かめなさい。],
    [(3)　$(1, 1, 0)$の状態$x y ee^(-r^2 slash 2)$は、$l$がいくつの状態ですか。方位角への依存性と$Y_(2,plus.minus 2) prop sin^2 theta thin ee^(plus.minus 2 ii phi)$を使って答えなさい。],
  )
]

#deepdive[
  箱と振動子では、どちらも3つの整数で状態を指定できます。箱の量子数は1から、振動子の量子数は0から始まります。箱のエネルギーは量子数の2乗の和で決まり、等方振動子では量子数の和で決まります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([3~次元調和振動子を直交座標で解き、エネルギーと縮退の数を求められる], [定義（3~次元調和振動子）、ステップ1・2、確認問題8.1]),
  ([動径方程式を級数で解き、同じ$N$に現れる$l$を説明できる], [ステップ3〜5、定理、式を読む、図8.1、よくある誤解、確認問題8.1・8.2]),
  ([2~つの解き方の状態が重ね合わせで移り合うことを確かめられる], [#study-ref("read-8")[解説例「$N = 1$の3~つの状態」]、ステップ6、図8.2、手が止まりやすいところ、確認問題8.3]),
)

#nextsec([第9節　磁場中の荷電粒子])[
  電荷をもった粒子を磁場の中に置きます。古典力学のラグランジアンから、磁場の中のシュレディンガー方程式を作り、粒子が円を描く運動のエネルギーがとびとびになることを見ます。
]
]
