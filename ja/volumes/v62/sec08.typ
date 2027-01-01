#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"
#import "qcirc.typ": *

// ── 図 ──────────────────────────────────────────────
// 図8.1：グローバーのアルゴリズムの1回の手順（N = 8）。
// (a) |w⟩ と |s′⟩ の面。|s⟩ は |s′⟩ から角 θ（sin θ = 1/√N）。O_w で |s′⟩ について折り返して −θ、
//     D で |s⟩ について折り返して 3θ へ。2回の折り返しで 2θ の回転。
// (b) 確率振幅の棒グラフ。はじめ全部 1/√8 ≈ 0.354、O_w で w だけ負、D で平均 0.265 のまわりに折り返すと w が 0.884、ほかが 0.177。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = calc.asin(1 / calc.sqrt(8))
  let L = 2.0
  group({
    line((-0.2, 0), (L + 0.3, 0), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
    line((0, -0.9), (0, L + 0.3), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
    content((L + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$ket(s')$])
    content((0, L + 0.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$ket(w)$])
    let P(a) = (L * calc.cos(a), L * calc.sin(a))
    line((0, 0), P(th), stroke: 1.2pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.5))
    content(P(th), anchor: "west", padding: 0.06, lab(size: 8pt, fill: c.blue)[$ket(s)$])
    line((0, 0), P(-th), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"), mark: (end: ">", fill: c.orange, scale: 0.45))
    content(P(-th), anchor: "west", padding: 0.06, lab(size: 7.5pt, fill: c.orange)[$O_w ket(s)$])
    line((0, 0), P(3 * th), stroke: 1.2pt + c.red, mark: (end: ">", fill: c.red, scale: 0.5))
    content(P(3 * th), anchor: "south-west", padding: 0.06, lab(size: 7.5pt, fill: c.red)[$D O_w ket(s)$])
    let arcp = range(0, 21).map(i => (0.62 * calc.cos(th * i / 20), 0.62 * calc.sin(th * i / 20)))
    line(..arcp, stroke: 0.6pt + c.ink)
    content((0.78 * calc.cos(th / 2), 0.78 * calc.sin(th / 2)), lab(size: 7.5pt)[$theta$])
    let arc2 = range(0, 31).map(i => (1.05 * calc.cos(th + 2 * th * i / 30), 1.05 * calc.sin(th + 2 * th * i / 30)))
    line(..arc2, stroke: 0.6pt + c.red, mark: (end: ">", fill: c.red, scale: 0.35))
    content((1.25 * calc.cos(2 * th), 1.25 * calc.sin(2 * th)), anchor: "west", lab(size: 7.5pt, fill: c.red)[$2 theta$])
    content((1.0, -1.6), lab(size: 8.5pt)[(a)])
  })
  group({
    translate((4.4, -0.2))
    let sy = 1.9
    let bw = 0.14
    let stages = (
      ([はじめ], (0.354, 0.354, 0.354, 0.354, 0.354, 0.354, 0.354, 0.354)),
      ([$O_w$のあと], (0.354, 0.354, 0.354, 0.354, 0.354, -0.354, 0.354, 0.354)),
      ([$D$のあと], (0.177, 0.177, 0.177, 0.177, 0.177, 0.884, 0.177, 0.177)),
    )
    let sp = 1.9
    let gw = 8 * bw * 1.3
    for (k, (title, amps)) in stages.enumerate() {
      let x0 = k * sp
      line((x0 - 0.1, 0), (x0 + 8 * bw * 1.3 + 0.05, 0), stroke: 0.5pt + c.sub)
      for (j, a) in amps.enumerate() {
        let xc = x0 + j * bw * 1.3 + bw / 2
        let col = if j == 5 { c.red } else { c.blue }
        rect((xc - bw / 2, 0), (xc + bw / 2, a * sy), fill: col.transparentize(55%), stroke: 0.5pt + col)
      }
      content((x0 + gw / 2, -0.95), lab(size: 7.5pt, title))
    }
    line((2 * sp - 0.1, 0.265 * sy), (2 * sp + gw + 0.05, 0.265 * sy), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
    content((2 * sp + gw + 0.16, 0.265 * sy), anchor: "west", lab(size: 7pt, fill: c.green)[平均])
    content((sp + gw / 2, -1.4), lab(size: 8.5pt)[(b)])
  })
})

// 図8.2：N = 64 で、k 回くり返したあとに目印 w が出る確率 sin²((2k+1)θ)。k = 6 でいちばん大きく（約 0.997）、
// くり返しすぎると下がる（回りすぎ）。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = calc.asin(1 / 8)
  let sx = 0.36
  let sy = 2.0
  xy-axes(x0: 0, x1: 16, y0: 0, y1: 1, sx: sx, sy: sy, xt: (0, 6, 12), yt: (0.5, 1), xl: [$k$], yl: [確率])
  fplot(k => calc.pow(calc.sin((2 * k + 1) * th), 2), 0, 16, sx: sx, sy: sy, n: 160, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  for k in range(0, 17) {
    let p = calc.pow(calc.sin((2 * k + 1) * th), 2)
    circle((k * sx, p * sy), radius: 0.05, fill: if k == 6 { c.red } else { c.blue }, stroke: none)
  }
  content((6 * sx, calc.pow(calc.sin(13 * th), 2) * sy), anchor: "south", padding: 0.1, lab(size: 7.5pt, fill: c.red)[$k = 6$])
})

#opener(no: 8, title: [量子アルゴリズム], subtitle: [重ね合わせと干渉で、答えの確率を大きくする])

#goals(time: [80〜100分],
  [関数を量子回路で呼び出す方法と位相のキックバックを説明し、ドイチュの問題を1~回の呼び出しで解く#strong[量子アルゴリズム]をたどれる],
  [#strong[グローバーのアルゴリズム]を2~次元の面の中の回転として表し、1~回ごとに角$2 theta$だけ回ることを示せる],
  [$N$~個の中から目印の1~つを見つけるのに約$(pi slash 4) sqrt(N)$~回で足りることを導き、ふつうの探し方と比べられる],
)

#prereq[#box[第62巻第1節]〜#box[第3節]（量子ビットの測定、量子ゲート、CNOTゲート）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

$n$~個の量子ビットは、$2^n$~個の基底の重ね合わせをとれます。そこで、すべての入力を重ね合わせて一度に計算すれば、何でも速く解けそうに思えます。

けれども、最後に測って得られるのは、確率で選ばれた1~つの結果だけです（#box[第1節]）。重ね合わせをつくるだけでは、でたらめに1~つを試すのと変わりません。

量子計算の鍵は、確率振幅を干渉させて、ほしい答えの確率振幅を強め、ほかを弱めてから測ることです。

この節では、そのしくみを、2~つの代表的な例でたどります。

#recall(src: [#box[第62巻第1節]〜#box[第3節]])[
  - 測定（#box[第1節]）：状態$sum_x a_x ket(x)$を0・1で測ると、$x$が確率$|a_x|^2$で出ます。
  - 量子ゲート（#box[第2節]）：$H ket(0) = ket(+)$、$H ket(1) = ket(-)$、$H^2 = I$です。$Z$は$ket(1)$の成分の符号を変え、$H Z H = X$です。
  - CNOT（#box[第3節]）：$ket(a) ket(b) -> ket(a) ket(a plus.o b)$です。#study-ref("read-3")[解説例「標的ビットが$ket(-)$のときのCNOT」]で、標的ビットが$ket(-)$のとき、$X ket(-) = -ket(-)$のために、制御ビットが$ket(1)$の項に$-1$がかかることを見ました（$ket(+) ket(-) -> ket(-) ket(-)$）。
]

#part[関数を、量子回路で呼び出す]

#step(1, [すべての入力の重ね合わせ])[
  $n$~個の量子ビットをすべて$ket(0)$にしてから、それぞれに$H$をかけると（この操作を、$n$~個の$H$のテンソル積として$H^(times.o n)$と書きます）、どれも$ket(+) = (ket(0) + ket(1)) slash sqrt(2)$になります。

  展開すると、0と1を$n$~個並べたすべての並びが、同じ係数で出ます。並びを2進法の数$x = 0, 1, dots, N - 1$（$N = 2^n$）と読むと
  $ ket(s) = H^(times.o n) ket(0 dots 0) = 1 / sqrt(N) sum_(x = 0)^(N - 1) ket(x) $
  です。たとえば$n = 2$では、$ket(+ +) = (ket(00) + ket(01) + ket(10) + ket(11)) slash 2$です。
]

#step(2, [オラクルと、位相のキックバック])[
  入力$x$に0か1を返す関数$f(x)$を、量子回路で呼び出すことを考えます。入力の$n$~個の量子ビットと、答えを書く1~個の量子ビットを用意し
  $ U_f ket(x) ket(y) = ket(x) ket(y plus.o f(x)) $
  とはたらく操作をつくります（$y = 0, 1$）。基底を並べかえるだけなので、ユニタリです。この操作を、関数の中身を知らなくても呼び出せる箱とみなして、オラクル（神託）と呼びます。

  答えを書く量子ビットを$ket(-)$にしておくと、$f(x) = 0$なら何も起きず、$f(x) = 1$なら$X ket(-) = -ket(-)$なので
  $ U_f ket(x) ket(-) = (-1)^(f(x)) ket(x) ket(-) $
  です。答えの量子ビットは変わらず、入力の側に、符号$(-1)^(f(x))$が移ります。これを、位相のキックバックと呼びます（#box[第3節]の#study-ref("read-3")[解説例「標的ビットが$ket(-)$のときのCNOT」]は、$f(x) = x$の場合です）。

  以下では、入力の側だけを見て、$O_f ket(x) = (-1)^(f(x)) ket(x)$と書きます。
]

#definition(title: [定義　量子アルゴリズム])[
  量子ビットを用意し、オラクルの呼び出しをふくむ量子ゲートを決まった順にかけ、最後に測って、問題の答えを高い確率で得る手順を、#strong[量子アルゴリズム]（quantum algorithm）と呼びます。

  速さは、オラクルを呼ぶ回数やゲートの数で、ふつうの計算と比べます。
]

#step(3, [ドイチュの問題])[
  0と1に0か1を返す関数$f$が、定数（$f(0) = f(1)$）か、つり合い（$f(0) != f(1)$）かを見分けます。ふつうの計算では、$f(0)$と$f(1)$を両方呼ぶ必要があります。

  量子回路では、$ket(0)$に$H$をかけて$ket(+)$にし、オラクルを1~回呼ぶと
  $ O_f ket(+) = 1 / sqrt(2) ((-1)^(f(0)) ket(0) + (-1)^(f(1)) ket(1)) $
  です。定数なら2~つの符号が同じで、全体の符号を除いて$ket(+)$、つり合いなら符号がちがって$ket(-)$です。

  もう1回$H$をかけると、$ket(+) -> ket(0)$、$ket(-) -> ket(1)$なので、測って0なら定数、1ならつり合いです。オラクルを1~回呼ぶだけで、2~つの値の関係が分かります。
]

#readeq[
  - #strong[何が起きたか]：$f(0)$と$f(1)$を別々に知ったわけではありません。わかったのは、2~つが同じかどうか（$f(0) plus.o f(1)$）だけです。2~つの項の符号の関係が、干渉を通して、1回の測定の結果に変わりました。
  - #strong[例]：$f(x) = x$なら$O_f = Z$で、回路は$H Z H = X$なので、$ket(0)$は$ket(1)$になり、つり合いと出ます。
]

#part[グローバーのアルゴリズム]

#step(4, [探しものの問題])[
  $N$~個の候補$x = 0, 1, dots, N - 1$の中に、目印のついたものが1~つだけあり（$w$とします）、オラクルは$f(w) = 1$、ほかは$f(x) = 0$を返します。

  中身に手がかりのない探しものなので、ふつうは1つずつ試すしかなく、平均で$N slash 2$~回ほど呼ぶ必要があります。

  量子回路では、ステップ1の$ket(s)$から出発して、次の2~つの操作をくり返します。
  $ O_w = I - 2 ketbra(w, w), quad D = 2 ketbra(s, s) - I $
  $O_w$は位相のキックバックで$ket(w)$の符号だけを変えるオラクルです。$D$は、$H^(times.o n)$と、$ket(0 dots 0)$以外の符号を変える操作でつくれます（$D = H^(times.o n) (2 ketbra(0 dots 0, 0 dots 0) - I) H^(times.o n)$）。
]

#step(5, [平均のまわりの折り返し])[
  状態$sum_x a_x ket(x)$に$D$をかけます。$braket(s, x) = 1 slash sqrt(N)$なので、$ketbra(s, s)$をかけた状態の係数は、どの$x$でも$(1 slash N) sum_x a_x = overline(a)$（係数の平均）です。したがって、$D$は係数を
  $ a_x -> 2 overline(a) - a_x $
  に変えます。平均のまわりに折り返す操作です。はじめはすべて$1 slash sqrt(N)$で、$O_w$で$w$の係数だけが負になると、平均は少し下がります。

  平均のまわりに折り返すと、平均より下にいた$w$の係数だけが大きく上に跳ね上がり、ほかは少し小さくなります（図8.1 (b)）。
]

#step(6, [2~回の折り返しは、回転])[
  $w$以外の状態を同じ係数で足した$ket(s') = (1 slash sqrt(N - 1)) sum_(x != w) ket(x)$を考えます。$ket(s)$は、$ket(w)$と$ket(s')$の面の中にあり、$sin theta = 1 slash sqrt(N)$の角$theta$を使って
  $ ket(s) = sin theta ket(w) + cos theta ket(s') $
  と書けます。$O_w$は$ket(w)$の成分の符号を変えるので、この面の中で$ket(s')$の向きの直線について折り返す操作です。

  $D$は、$ket(s)$の成分を残し、それに直交する成分の符号を変えるので、$ket(s)$の向きの直線について折り返す操作です。

  角$theta$をなす2~本の直線について続けて折り返すと、角$2 theta$の回転になります。$ket(s')$から測って角$alpha$の向きは、$O_w$で$-alpha$に、$D$で$2 theta - (-alpha) = alpha + 2 theta$に移るからです（図8.1 (a)）。

  $G = D O_w$を$k$~回かけると、角$theta$の$ket(s)$は角$(2 k + 1) theta$まで回ります。
  $ G^k ket(s) = sin((2 k + 1) theta) ket(w) + cos((2 k + 1) theta) ket(s') $
]

#theorem(title: [定理　グローバーのアルゴリズム])[
  $N$~個の中の目印$w$を探すとき、$ket(s)$に$G = D O_w$を$k$~回かけてから測ると、$w$が次の確率で出ます（$sin theta = 1 slash sqrt(N)$）。
  $ P_w = sin^2((2 k + 1) theta) $$(2 k + 1) theta approx pi slash 2$となる$k approx pi slash (4 theta) - 1 slash 2 approx (pi slash 4) sqrt(N)$~回で、確率はほぼ1になります。この手順を、#strong[グローバーのアルゴリズム]（Grover's algorithm）と呼びます。
]

#zu("8.1", fig81, [グローバーのアルゴリズムの1~回の手順（$N = 8$）。(a) $ket(w)$と$ket(s')$の面。$ket(s)$（青）を$O_w$で$ket(s')$について折り返し（橙の破線）、$D$で$ket(s)$について折り返すと（赤）、合わせて$2 theta$だけ$ket(w)$に近づく。(b)確率振幅。$O_w$で目印（赤）だけが負になり、$D$で平均（緑の破線）のまわりに折り返すと、目印が0.884、ほかが0.177になる。])

#example("read-6",split:false,title: [4~つの中から探す])[
  $N = 4$（量子ビット2~個）では、$sin theta = 1 slash 2$なので$theta = 30 degree$です。1~回くり返すと$(2 + 1) theta = 90 degree$で、目印が確率1で出ます。

  係数で確かめます。はじめは4~つとも$1 slash 2$で、$O_w$で目印だけ$-1 slash 2$になります。平均は$(3 times 1 slash 2 - 1 slash 2) slash 4 = 1 slash 4$なので、$D$で$a -> 2 times 1 slash 4 - a$と折り返すと、目印は$1 slash 2 + 1 slash 2 = 1$、ほかは$1 slash 2 - 1 slash 2 = 0$です。

  ふつうなら、4~つのうち3~つまで試さないと確実には分かりません。
]

#step(7, [回りすぎに気をつける])[
  回転なので、くり返しすぎると、$ket(w)$を通りすぎて確率は下がります（図8.2）。$N = 64$では$theta = arcsin (1 slash 8) approx 0.1253$で、$1 slash sqrt(N) = 0.125$とほとんど同じです（$N$が大きいと$theta approx sin theta = 1 slash sqrt(N)$で、定理の$(pi slash 4) sqrt(N)$はこれを使っています）。

  $pi slash (4 theta) - 1 slash 2 approx 5.77$から$k = 6$がよく、確率は約0.997です。$k = 12$では、ほとんど0まで下がります。くり返す回数は、$N$から前もって決めておきます。
]

#zu("8.2", fig82, [$N = 64$で、$k$~回くり返したあとに目印が出る確率$sin^2((2 k + 1) theta)$。$k = 6$（赤）でいちばん大きく、くり返しすぎると下がる。])

#step(8, [ふつうの探し方と比べる])[
  $N = 2^30 approx 10^9$なら、ふつうは平均で$5 times 10^8$~回ほど呼ぶ必要がありますが、グローバーのアルゴリズムでは、約$(pi slash 4) times 2^15 approx 2.6 times 10^4$~回で足ります。

  回数の比は$sqrt(N)$の程度で、$N$が大きいほど差が開きます。ただし、指数関数的に速くなるわけではありません。

  中身に手がかりのない探しものでは、どんな量子アルゴリズムでも$sqrt(N)$の程度の回数は必要なことが示されています（深追い注意）。
]

#stuck[
  #qa(
    [$ket(s)$にはすべての候補が入っているのに、なぜ1~回のオラクルで答えが出ないのですか。],
    [オラクルは、目印の係数の符号を変えるだけで、大きさは$1 slash sqrt(N)$のままです。測る確率は係数の大きさの2#sym.wj;乗なので、符号が変わっただけでは確率は変わりません。$D$で干渉させて、符号のちがいを大きさのちがいに変える必要があり、1~回に増やせるのは角$2 theta$の分だけです。],
  )
]

#misread[
  「量子コンピュータは、すべての答えを同時に計算するので、どんな問題もすぐに解ける」は誤りです。

  測って得られるのは1~つの結果だけで、役に立つのは、問題の形をうまく使って、干渉で答えの確率を大きくできる場合だけです。

  探しものでは、速くなるのは$sqrt(N)$の程度にとどまります。
]

#summary[オラクルの位相のキックバックと干渉で、答えの確率振幅を強めてから測ります。\ グローバーの1~回は$2 theta$の回転で、約$(pi slash 4) sqrt(N)$~回で目印が見つかります。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  ドイチュの問題を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$(f(0), f(1))$が$(0, 0)$、$(0, 1)$、$(1, 0)$、$(1, 1)$の4~つの関数について、$O_f$を2#sym.wj;行2#sym.wj;列の行列で書き、$H O_f H ket(0)$を求めて、測った結果が定数かつり合いかを正しく示すことを確かめなさい。],
    [(2)　$f(x) = 0$のときと$f(x) = 1$のときに分けて、$U_f ket(x) ket(-) = (-1)^(f(x)) ket(x) ket(-)$を確かめなさい。],
    [(3)　ふつうの計算で、$f$を1~回呼ぶだけでは定数かつり合いかを決められない理由を答えなさい。],
  )
]

#exercise("s8.2", [8.2])[
  $N = 4$で、目印が$w = 2$（$ket(10)$）の場合を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$ket(s)$に$O_w$、$D$を順にかけたときの状態を$ket(w)$と$ket(s')$で書き、$ket(s')$からの角が$30 degree -> -30 degree -> 90 degree$と動くことを確かめなさい。],
    [(2)　$D = 2 ketbra(s, s) - I$を4#sym.wj;行4#sym.wj;列の行列で書き、（1）の結果を行列の計算でも確かめなさい。],
    [(3)　続けてもう1~回$G$をかけると、目印が出る確率はいくらになりますか。],
  )
]

#exercise("s8.3", [8.3])[
  グローバーのアルゴリズムの回数を見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$N = 2^20$のとき、$theta$、いちばんよい回数$k$、そのときの確率を求めなさい。],
    [(2)　目印が$M$~個あるときは、$ket(s')$を目印でない状態、$ket(w)$を目印の状態を同じ係数で足したものにとると、$sin theta = sqrt(M slash N)$になります。$N = 2^20$、$M = 4$のときの回数を見積もりなさい。],
    [(3)　ふつうの方法で、目印が1~つの$N = 2^20$~個から1つずつでたらめな順に試すとき、見つかるまでの回数の平均を求め、（1）と比べなさい。],
  )
]

#deepdive[
  探しもののアルゴリズムは、1996~年にグローバーが示しました。1997~年に発表されたベネット、バーンスタイン、ブラサール、ヴァジラニの結果によると、中身に手がかりのない探しものでは、どんな量子アルゴリズムでもオラクルを$sqrt(N)$の程度の回数は呼ぶ必要があり、グローバーのアルゴリズムはこの限界に届いています。

  同じ考え方は、ほかのアルゴリズムで答えの確率を大きくする方法（振幅増幅）として広く使われています。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([オラクルと位相のキックバックを説明し、ドイチュの問題を1~回の呼び出しで解く手順をたどれる], [ステップ1〜3、定義（量子アルゴリズム）、式を読む、確認問題8.1]),
  ([グローバーのアルゴリズムを面の中の回転として表し、1~回に$2 theta$~回ることを示せる], [ステップ4〜6、定理、図8.1、#study-ref("read-6")[解説例「4~つの中から探す」]、手が止まりやすいところ、確認問題8.2]),
  ([約$(pi slash 4) sqrt(N)$~回で足りることを導き、ふつうの探し方と比べられる], [ステップ7・8、図8.2、よくある誤解、確認問題8.3]),
)

#nextsec([第9節　量子フーリエ変換])[
  グローバーのアルゴリズムの速さは$sqrt(N)$の程度でした。問題にくり返しの構造があると、もっと大きな差が出ます。

  次の節では、確率振幅を離散フーリエ変換する量子回路をつくり、周期を見つけるのに使います。
]
]
