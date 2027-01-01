#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：時刻 t1 に x1、t2 に x2 を通る、考えられるいくつかの動き方（破線）と、実際の動き（青）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.45
  let sy = 1.15
  let t1 = 0.4
  let t2 = 4.4
  let xa = 0.6
  let xb = 1.5
  let tru(T) = xa + (xb - xa) * (T - t1) / (t2 - t1) + 1.15 * calc.sin(calc.pi * (T - t1) / (t2 - t1))
  let bump(T, k) = calc.sin(k * calc.pi * (T - t1) / (t2 - t1))
  line((-0.2, 0), ((t2 + 0.6) * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(((t2 + 0.65) * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 3.05 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  for (a, k, col) in ((0.55, 2, c.orange), (-0.45, 1, c.green), (0.35, 3, c.purple)) {
    curve(T => (T * sx, (tru(T) + a * bump(T, k)) * sy), t1, t2, n: 120, stroke: (paint: col, thickness: 0.7pt, dash: "dashed"))
  }
  curve(T => (T * sx, tru(T) * sy), t1, t2, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  for (T, X, tx) in ((t1, xa, [$(t_1, x_1)$]), (t2, xb, [$(t_2, x_2)$])) {
    circle((T * sx, X * sy), radius: 0.07, fill: c.sub.darken(40%), stroke: none)
    line((T * sx, -0.05), (T * sx, 0.05), stroke: st)
  }
  content((t1 * sx + 0.08, xa * sy - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$(t_1, x_1)$])
  content((t2 * sx + 0.1, xb * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$(t_2, x_2)$])
  content((2.75 * sx, tru(2.75) * sy + 0.14), anchor: "south", lab(size: 8pt, fill: c.blue)[実際の動き])
  content((2.4 * sx, 1.45), anchor: "north", lab(size: 8pt, fill: c.green)[考えられる動き方])
})

// 図5.2：単振動の x = 0 を、εη（η = sin(πt/t2)）でずらしたときの作用 S(ε)。
// t2 < π/ω（青）では下に凸で最小、t2 > π/ω（橙）では上に凸で最大になる。どちらも ε = 0 で傾き0（停留）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.5
  let sy = 1.0
  line((-1.7 * sx, 0), (1.95 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6 * sy), (0, 1.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.0 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$epsilon$])
  content((0, 1.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$S$])
  curve(E => (E * sx, 0.55 * E * E * sy), -1.6, 1.6, n: 80, stroke: (paint: c.blue, thickness: 1.1pt))
  curve(E => (E * sx, -0.5 * E * E * sy), -1.6, 1.6, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  circle((0, 0), radius: 0.07, fill: c.red, stroke: none)
  content((1.62 * sx, 0.55 * 1.62 * 1.62 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$t_2 < pi \/ omega$])
  content((1.62 * sx, -0.5 * 1.62 * 1.62 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$t_2 > pi \/ omega$])
  content((0.1, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.red)[停留])
})

#opener(no: 5, title: [作用とラグランジアン], subtitle: [運動は、作用を停留させるように起こる])

#goals(time: [80〜100分],
  [運動エネルギーとポテンシャルエネルギーから#strong[ラグランジアン] $L = T - U$ を作り、#strong[作用] $S$ を時刻の積分で書ける],
  [作用を停留させる条件（オイラー-ラグランジュ方程式）から、運動方程式が出てくることを示せる],
  [#strong[最小作用の原理]が、作用を最小ではなく停留させる原理であることを、単振動の例で説明できる],
)

#prereq[第3節（オイラー-ラグランジュ方程式）、第1節（点の記号、運動エネルギー $T$）、第4巻第10節（3次元のポテンシャル）、第3巻第5節（単振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2〜4節では、曲線の長さや、すべり下りる時間のように、形全体で決まる量を停留させて、針金や膜の形を決めました。

では、物体の「動き方」も、動き方全体で決まるある量を停留させる、という形で決まらないでしょうか。

ボールを投げると、ボールは決まった道を通って、決まった時刻に地面に落ちます。第1巻では、これを運動方程式で、時刻ごとの加速度を力から決めることで説明しました。

この節では、まったく別の見方を作ります。はじめの時刻の位置と、終わりの時刻の位置を決めて、そのあいだの「考えられるすべての動き方」を思い浮かべます。

その中から、ある1つの量（作用）を停留させる動き方を選ぶと、それが実際の動きになっている、という見方です。

この見方は、力のベクトルを使わず、1つの関数（ラグランジアン）だけで運動を決めます。第6節では、この見方が、どんな一般化座標でもそのまま使えることを見ます。

弦や電磁場の方程式も、量子力学も、この見方の上に立っています（深追い注意）。

#recall(src: [第3節、第1節、第4巻第10節、第3巻第5節])[
  - オイラー-ラグランジュ方程式（第3節）：$J[y] = integral_a^b f(y, y', x) dif x$（$y' = upright(d) y \/ upright(d) x$）が、両端を決めた $y$ で停留する条件は、$upright(d) \/ upright(d) x (partial f \/ partial y') - partial f \/ partial y = 0$ です。関数がいくつもあれば、関数ごとに1本ずつ立ちます。
  - 点の記号と運動エネルギー（第1節）：$dot(x) = upright(d) x \/ upright(d) t$、$dot.double(x) = upright(d)^2 x \/ upright(d) t^2$ です。運動エネルギーを $T$ と書き、1次元では $T = (1 \/ 2) m dot(x)^2$ です。
  - ポテンシャル（第4巻第10節）：保存力 $bold(F)$ は、ポテンシャルエネルギー $U(bold(r))$ を使って $bold(F) = -nabla U$ と書けます。1次元では $F = -upright(d) U \/ upright(d) x$ です。
  - 単振動（第3巻第5節）：ばね定数 $k$ のばねにつながれた物体の運動方程式 $m dot.double(x) = -k x$ の解は、$omega = sqrt(k \/ m)$ として、次の形です（$A$、$B$ は定数）。ばねのポテンシャルエネルギーは $(1 \/ 2) k x^2$ です。
    $ x = A cos omega t + B sin omega t $
]

#part[作用]

#step(1, [時刻を変数にした汎関数])[
  直線の上を動く質量 $m$ の物体に、ポテンシャルエネルギー $U(x)$ の保存力がはたらくとします。時刻 $t_1$ に位置 $x_1$、時刻 $t_2$ に位置 $x_2$ を通ることだけを決めて、そのあいだの動き方 $x(t)$ を、いろいろ思い浮かべます（図5.1）。

  実際に起こる動きはその中の1つですが、それがどれかは、まだわからないとします。

  1つの動き方 $x(t)$ を決めると、各時刻の運動エネルギー $(1 \/ 2) m dot(x)^2$ とポテンシャルエネルギー $U(x)$ が決まります。

  その差を、$t_1$ から $t_2$ まで積分した数
  $ S[x] = integral_(t_1)^(t_2) (1 / 2 m dot(x)^2 - U(x)) dif t $
  を考えます。第2節の汎関数で、変数 $x$ を時刻 $t$ に、関数 $y(x)$ を位置 $x(t)$ に、$y'$ を $dot(x)$ に置きかえた形です。
]

#zu("5.1", fig51, [時刻 $t_1$ に $x_1$、$t_2$ に $x_2$ を通る、考えられるいくつかの動き方（破線）と、実際の動き（青）。どの動き方にも作用 $S$ が1つずつ決まり、実際の動きは $S$ を停留させる。])

#definition(title: [定義　ラグランジアンと作用])[
  運動エネルギー $T$ からポテンシャルエネルギー $U$ を引いた
  $ L = T - U $
  を、#strong[ラグランジアン]（Lagrangian）と呼びます（第6巻で角運動量に使った $L$ とは別のものです）。

  動き方 $x(t)$ に対して、ラグランジアンを時刻 $t_1$ から $t_2$ まで積分した
  $ S[x] = integral_(t_1)^(t_2) L dif t $
  を、その動き方の#strong[作用]（action）と呼びます。直線の上を動く1つの物体では、ラグランジアンは $L(x, dot(x)) = (1 \/ 2) m dot(x)^2 - U(x)$ です。
]

#readeq[
  - #strong[意味]：$L$ は、ある時刻の位置と速度から決まる数です。$S$ は、動き方全体（$t_1$ から $t_2$ までのすべての時刻の位置）で決まる、ただ1つの数です。
  - #strong[符号]：$L$ は、運動エネルギーとポテンシャルエネルギーの#strong[差]です。和 $T + U$（力学的エネルギー）とは違います。
  - #strong[単位]：$L$ はエネルギーなので J、$S$ はそれに時間をかけて $"J" dot "s"$ です。
  - #strong[確かめ]：力がはたらかない（$U = 0$）とき、$L = T$ で、作用は運動エネルギーを時間で積分したものです。
]

#step(2, [作用を停留させると、運動方程式が出る])[
  作用 $S[x]$ は、第3節の汎関数で $f(y, y', x)$ を $L(x, dot(x))$ にしたものなので、両端 $x(t_1)$、$x(t_2)$ を決めて停留させる条件は、オイラー-ラグランジュ方程式
  $ upright(d) / (upright(d) t) (partial L) / (partial dot(x)) - (partial L) / (partial x) = 0 $
  です。第3節と同じく、$partial L \/ partial dot(x)$ は、$L$ を $x$ と $dot(x)$ の2つの数の関数と見て、$dot(x)$ で偏微分したものです。

  $L = (1 \/ 2) m dot(x)^2 - U(x)$ では
  $ (partial L) / (partial dot(x)) = m dot(x), quad (partial L) / (partial x) = -(dif U) / (dif x) $
  なので、方程式は
  $ upright(d) / (upright(d) t) (m dot(x)) + (dif U) / (dif x) = 0, quad "つまり" quad m dot.double(x) = -(dif U) / (dif x) $
  です。右辺は保存力 $F = -upright(d) U \/ upright(d) x$ なので、これは運動方程式 $m dot.double(x) = F$ そのものです。
]

#theorem(title: [定理　最小作用の原理])[
  保存力だけがはたらく物体の運動 $x(t)$ は、両端の時刻の位置 $x(t_1)$、$x(t_2)$ を決めた動き方の中で、作用 $S = integral_(t_1)^(t_2) L dif t$（$L = T - U$）を停留させる動き方です。

  停留の条件（オイラー-ラグランジュ方程式）は、運動方程式と同じ式です。
]

#definition(title: [定義　最小作用の原理])[
  定理の内容を、#strong[最小作用の原理]（principle of least action）と呼びます。ハミルトンの原理とも呼ばれます。
]

ステップ2では、運動方程式から出発しても、作用の停留から出発しても、同じ式にたどり着くことを示しました。

2つは同じ内容の、別の言い方です。この巻のこれからの節では、作用の停留のほうを出発点にします。

#misread[
  「最小作用の原理を使うには、終わりの時刻の位置を前もって知っていなければならない」は誤りです。

  作用の停留から出てくるのは、各時刻で成り立つ微分方程式（オイラー-ラグランジュ方程式）です。

  実際に動きを求めるときは、この方程式を、はじめの位置と速度から解けば十分です。両端を決めるのは、停留の条件を導くための考え方の道具です。
]

#part[空間の運動と、いくつもの物体]

#step(3, [関数が3つ、物体がいくつも])[
  空間を動く物体では、位置 $bold(r)(t) = (x(t), y(t), z(t))$ の3つの関数があります。ラグランジアンは
  $ L = 1 / 2 m (dot(x)^2 + dot(y)^2 + dot(z)^2) - U(x, y, z) $
  です。第3節ステップ6のとおり、関数ごとにオイラー-ラグランジュ方程式が1本ずつ立ちます。

  $x$ については、$partial L \/ partial dot(x) = m dot(x)$、$partial L \/ partial x = -partial U \/ partial x$ なので、$m dot.double(x) = -partial U \/ partial x$ です。$y$、$z$ も同じで、3本まとめると
  $ m dot.double(bold(r)) = -nabla U $
  です。3次元の運動方程式に、保存力 $bold(F) = -nabla U$ を入れた形と同じです。

  物体が $N$ 個あるときは、ラグランジアンを $L = sum_i (1 \/ 2) m_i |dot(bold(r))_i|^2 - U(bold(r)_1, dots, bold(r)_N)$ とします。物体どうしの力（ばねの力など）も、$U$ の中に入れておきます。

  各物体の座標ごとに方程式が立ち、$m_i dot.double(bold(r))_i$ が、$U$ を $bold(r)_i$ の成分で偏微分したものの $-1$ 倍に等しい、という $N$ 個の運動方程式が出ます。
]

#example("read-7",title: [真上に投げたボールの作用])[
  ボール（質量 $m$）を、時刻0に高さ0から真上に投げ、時刻 $tau$ に高さ0に戻ってくる動きを考えます。

  $z$ を鉛直上向きにとると、$L = (1 \/ 2) m dot(z)^2 - m g z$ で、方程式は $dot.double(z) = -g$ です。両端の条件を満たす解は
  $ z(t) = g / 2 t (tau - t) $
  です。この動きを、$eta(t) = sin(pi t \/ tau)$（$t = 0$、$tau$ で0）で $z + epsilon eta$ にずらします。$L$ に入れて $epsilon$ の項を集めると、1次の項は
  $ epsilon integral_0^tau m (dot(z) dot(eta) - g eta) dif t $
  です。1つ目の項を部分積分すると、$eta$ が両端で0なので $integral dot(z) dot(eta) dif t = -integral dot.double(z) eta dif t = integral g eta dif t$ となり、1次の項は0です。残る2次の項は $(1 \/ 2) m epsilon^2 integral_0^tau dot(eta)^2 dif t$ で、$dot(eta) = (pi \/ tau) cos (pi t \/ tau)$、$integral_0^tau cos^2 (pi t \/ tau) dif t = tau \/ 2$ から
  $ S[z + epsilon eta] = S[z] + (m pi^2) / (4 tau) epsilon^2 $
  です。どちらへずらしても作用は増えるので、この方向には、実際の動きで作用が最小です。
]

#stuck[
  #qa(
    [なぜ $T - U$ なのですか。$T + U$（力学的エネルギー）ではいけないのですか。],
    [$L = T + U$ で同じ計算をすると、方程式は $m dot.double(x) = +upright(d) U \/ upright(d) x$ になり、力の向きが反対の、まちがった運動方程式が出ます。$T - U$ を選ぶのは、その停留の条件が、実験で確かめられた運動方程式と一致するからです。なぜ自然がこの量を選ぶのかは、量子力学までさかのぼると理由が見えてきます（深追い注意）。],
  )
]

#part[停留であって、最小とは限らない]

#step(4, [単振動で、作用が最小にならない場合])[
  ばね（ばね定数 $k$）につながれた物体のラグランジアンは $L = (1 \/ 2) m dot(x)^2 - (1 \/ 2) k x^2$ です。$omega = sqrt(k \/ m)$ とします。時刻0と時刻 $t_2$ にどちらも $x = 0$ という両端の条件で、止まったままの動き $x(t) = 0$ を考えます。

  これは方程式 $m dot.double(x) = -k x$ を満たす、実際の動きの1つです。

  これを $epsilon eta$（$eta = sin(pi t \/ t_2)$）にずらすと、$x = 0$ の作用は0なので
  $ S[epsilon eta] = epsilon^2 integral_0^(t_2) (1 / 2 m dot(eta)^2 - 1 / 2 k eta^2) dif t = (m epsilon^2) / 2 ((pi / t_2)^2 - omega^2) t_2 / 2 $
  です（$integral_0^(t_2) cos^2 (pi t \/ t_2) dif t = integral_0^(t_2) sin^2 (pi t \/ t_2) dif t = t_2 \/ 2$ を使いました）。$epsilon$ の1次の項はなく、作用は停留しています。

  ところが、2次の項の符号は $t_2$ で変わります。$t_2 < pi \/ omega$（半周期より短い）なら $pi \/ t_2 > omega$ で、このずらし方では作用は増えます。

  $t_2 > pi \/ omega$（半周期より長い）なら、このずらし方で作用は減り、$x = 0$ は作用を最小にしていません（図5.2）。

  減るずらし方が1つでもあれば最小ではないと言えますが、増えるずらし方が1つあるだけでは、最小とまでは言えません。
]

#zu("5.2", fig52, [単振動の止まった動き $x = 0$ を $epsilon sin(pi t \/ t_2)$ にずらしたときの作用 $S$。時間 $t_2$ が半周期 $pi \/ omega$ より短いと、ずらすと作用は増え（青）、長いと、このずらし方では作用が減る（橙）。どちらでも $epsilon = 0$（赤い点）で傾きは0で、作用は停留している。])

#misread[
  「物体は、いつも作用が最小になるように動く」は誤りです。運動を決めるのは、作用が#strong[停留]すること（1次の変わり方が0）で、最小になることではありません。

  ステップ4のように、長い時間をとると、実際の動きが作用を最小にしないことがあります。「最小作用の原理」という名前は、歴史的に、最小だと考えられていたことから来ています。
]

#summary[ラグランジアン $L = T - U$ の時間積分が作用 $S$ です。\ 実際の運動は $S$ を停留させ、停留の条件は運動方程式と同じ式です。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  鉛直につるしたばね（ばね定数 $k$）の下に、質量 $m$ のおもりをつけます。$x$ を鉛直上向きにとり、ばねが自然の長さのときのおもりの位置を $x = 0$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ラグランジアンを書き、運動方程式を導きなさい。],
    [(2)　つり合いの位置を求め、つり合いの位置からのずれが、単振動することを示しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  なめらかな水平の直線の上で、質量 $m_1$、$m_2$ の2つの物体を、ばね定数 $k$、自然の長さ $ell_0$ のばねでつなぎます。位置を $x_1 < x_2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ラグランジアンを書き、2つの運動方程式を導きなさい。],
    [(2)　2つの運動方程式を足して、運動量の和 $m_1 dot(x)_1 + m_2 dot(x)_2$ が一定であることを示しなさい。],
  )
]

#exercise("s5.3", [5.3])[
  ばねにつないだ物体の $L=m(dot(x)^2-omega^2 x^2) \/ 2$ で、$m=1.0$~kg、$omega=2.0$~rad/s とします。$x(0)=x(t_2)=0$ を保ち、$x=0$ を $x=epsilon eta$、$eta=sin(pi t \/ t_2)$ にずらします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　作用を $S[epsilon eta] = C epsilon^2$ と書きます。$t_2 = 1.0$~s と $t_2 = 2.0$~s のそれぞれで、係数 $C$ を求めなさい（$pi^2 approx 9.87$）。],
    [(2)　このずらし方だけで $x = 0$ が作用を最小にしていないと示せるのはどちらかを答え、半周期 $pi \/ omega$ と比べて説明しなさい。],
  )
]

#deepdive[
  量子力学では、粒子の考えられるすべての動き方が、作用で決まる位相をもって重なり合い、作用が停留する動き方の近くだけが打ち消し合わずに残る、という見方があります。

  これが、古い力学で作用が停留する理由になっています（第51巻第7節「経路積分」）。弦や電磁場のように、場所ごとに値をもつ量（場）の方程式も、作用の停留から導きます（第31巻第8節「場のラグランジアン密度」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ラグランジアン $L = T - U$ と作用 $S$ を書ける], [ステップ1、図5.1、ラグランジアンと作用の定義、式を読む、手が止まりやすいところ、確認問題5.1・5.2]),
  ([作用の停留から運動方程式を導ける], [ステップ2・3、定理と定義（最小作用の原理）、#study-ref("read-7")[解説例「真上に投げたボールの作用」]、よくある誤解（終わりの位置）、確認問題5.1・5.2]),
  ([最小作用の原理が、停留の原理であることを単振動の例で説明できる], [ステップ4、図5.2、よくある誤解（最小）、確認問題5.3]),
)

#nextsec([第6節　ラグランジュ方程式を使う])[
  この節では、ふつうの座標 $x$、$y$、$z$ で作用を書きました。作用は、動き方全体に1つの数を対応させる量で、その数は、動き方をどんな座標で表しても変わりません。

  次の節では、このことと拘束の力の向きから、一般化座標でも同じ形の方程式（ラグランジュ方程式）が成り立つことを示し、振り子や中心力の問題を、力を考えずに解きます。
]
]
