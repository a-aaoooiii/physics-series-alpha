#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：表の値をつないだ弦の形。左＝0〜3τ、右＝3τ〜6τ
#let rows = (
  (0, 4, 8, 6, 4, 2, 0),
  (0, 4, 5, 6, 4, 2, 0),
  (0, 1, 2, 3, 4, 2, 0),
  (0, -2, -1, 0, 1, 2, 0),
  (0, -2, -4, -3, -2, -1, 0),
  (0, -2, -4, -6, -5, -4, 0),
  (0, -2, -4, -6, -8, -4, 0),
)
#let fig-shapes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.86
  let sy = 0.2
  let panel(ox, list) = {
    line((ox - 0.1, 0), (ox + 6 * sx + 0.1, 0), stroke: st)
    for i in range(1, 6) { line((ox + i * sx, -0.05), (ox + i * sx, 0.05), stroke: st) }
    for (j, sty) in list {
      line(..rows.at(j).enumerate().map(((i, y)) => (ox + i * sx, y * sy)), stroke: sty)
    }
  }
  let solid(col) = (paint: col, thickness: 1.2pt)
  let dash(col) = (paint: col, thickness: 0.8pt, dash: "dashed")
  let dots(col) = (paint: col, thickness: 0.9pt, dash: "dotted")
  panel(0, ((0, solid(c.blue)), (1, dash(c.sub)), (2, dots(c.sub)), (3, solid(c.red))))
  content((2 * sx, 8 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[$t = 0$])
  content((3 * sx + 0.12, 6 * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$tau$])
  content((2 * sx, 2 * sy + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2 tau$])
  content((1 * sx, -2 * sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.red)[$3 tau$])
  let ox = 7.3
  panel(ox, ((3, solid(c.red)), (4, dash(c.sub)), (5, dots(c.sub)), (6, solid(c.blue))))
  content((ox + 5 * sx, 2 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$3 tau$])
  content((ox + 4 * sx, -2 * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$4 tau$])
  content((ox + 5 * sx + 0.12, -4 * sy - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$5 tau$（点線）])
  content((ox + 4 * sx, -8 * sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$6 tau$])
  for o in (0, ox) {
    content((o - 0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
    content((o + 6 * sx + 0.15, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$6 a$])
  }
})

#solution([1], level: "hyojun", title: [ひし形の規則：足し算と引き算だけで弦を動かす], aim: [微分を差に置きかえると、弦の動きを足し算と引き算で追えること。置きかえが近似なしに成り立つ条件と、使えなくなる条件を見分けること。], fuda: "11-1, 11-3, 11-5, 2-4", back: [第1節の差分近似、第3節のダランベールの解、第5節の固定端の境界条件、第2巻第4節のテイラー展開])[
  #plan[
    差分の式は、「次の時刻のずれ」について解くと、いまと1つ前のずれから次が決まる規則になります。$v tau = a$ なら、波が1歩のあいだにちょうど隣の場所まで進むので、ダランベールの解をそのまま入れて確かめられます。(4) では、正弦波を差分の式に入れて、角振動数と波数の関係（分散関係）を作り、$omega = v k$ とのずれを調べます。
  ]
  #solve[
    #strong[(1)]　差分の式の両辺に $tau^2$ をかけます。$v tau = a$ なら、右辺の係数は $v^2 tau^2 \/ a^2 = 1$ なので
    $ u(x, t + tau) - 2 u(x, t) + u(x, t - tau) = u(x + a, t) - 2 u(x, t) + u(x - a, t) $
    となります。$-2 u(x, t)$ は両辺にあるので消えます。$u(x, t - tau)$ を右辺に移すと、問題文の式になります。

    次に、$u = f(x - v t)$ を入れます。$s = x - v t$ とおくと、$v tau = a$ なので、4つの点での値は次のとおりです。
    $ u(x, t + tau) = f(s - a), quad u(x, t - tau) = f(s + a) \
    u(x + a, t) = f(s + a), quad u(x - a, t) = f(s - a) $
    したがって、$u(x, t + tau) + u(x, t - tau)$ も $u(x + a, t) + u(x - a, t)$ も、同じ $f(s - a) + f(s + a)$ です。

    左へ進む $g(x + v t)$ では、$a$ の符号が入れかわるだけで、やはり両方が等しくなります。式は足し算と引き算だけでできているので、和 $f + g$ も満たします。どこにも近似を使っていないので、$a$ が小さくなくても成り立ちます。
    #kotae[$v tau = a$ なら右辺の係数が1になり、$-2 u(x, t)$ が消える。$f(x - v t) + g(x + v t)$ は、この式をちょうど満たす。]

    #strong[(2)]　静かにはなしたので、はじめの速度は0です。このとき、はじめの形 $u_0(x)$ は半分ずつ左右へ進み、$u(x, t) = [u_0(x - v t) + u_0(x + v t)] \/ 2$ です。$t = tau$ とすると $v tau = a$ なので
    $ u(x, tau) = 1 / 2 [u_0(x - a) + u_0(x + a)] $
    となり、問題文の式が得られます。$x = a$ から $x = 5 a$ までの点では、$x - a$ も $x + a$ も弦の上にあるので、端のことを考えずに使えます。

    1歩目は、両隣の平均です。たとえば $x = 2 a$ では $(4 + 6) \/ 2 = 5$~mm です。2歩目からは、(1) の式で「両隣の和から、1つ前の時刻の自分の値を引く」をくり返します。たとえば $t = 2 tau$、$x = 2 a$ では、$4 + 6 - 8 = 2$~mm です。両端はいつも0です。
    #align(center, table(
      columns: (auto, ..(34pt,) * 7), align: center + horizon, inset: (x: 5pt, y: 4.5pt), stroke: 0.5pt + c.line,
      fill: (_, y) => if y in (1, 4, 7) { c.gray-l } else { none },
      [時刻], [$0$], [$a$], [$2 a$], [$3 a$], [$4 a$], [$5 a$], [$6 a$],
      ..rows.enumerate().map(((j, r)) => (if j == 0 { [$0$] } else if j == 1 { [$tau$] } else { [$#j tau$] }, ..r.map(y => [$#y$]))).flatten(),
    ))
    （単位は mm。）はじめの形は、角が場所の目盛りの上にある折れ線です。1歩で波はちょうど1目盛り進むので、$t = tau, 2 tau, dots$ でも角は目盛りの上にあります。だから、表の点を直線で結べば、その時刻の本当の形になります（図2）。
    #kotae[はじめの速度が0なので、形が半分ずつ左右へ進むから。ずれは上の表のとおり。]

    #zu([2], fig-shapes, [表の値を結んだ弦の形。左は $t = 0$ から $3 tau$、右は $3 tau$ から $6 tau$ まで。$6 tau$ の形は、はじめの形の上下と左右を逆にしたもの。])

    #strong[(3)]　$t = 6 tau$ の値を左から読むと $-2, -4, -6, -8, -4$ で、はじめの $4, 8, 6, 4, 2$ を右から読んで符号を変えたものです。式で書くと、$u(L - x, L \/ v) = -u_0(x)$ です。

    理由を、はじめに場所 $x$ にあったずれ $u_0(x)$ のゆくえで考えます。半分は右へ、半分は左へ進みます。時刻 $L \/ v$ までに進む道のりは、どちらも $L$ です。
    - 右へ進む半分は、$L - x$ だけ進んで右端に着き、固定端なので上下が逆になってはね返ります。残りの道のりは $L - (L - x) = x$ なので、右端から $x$ だけ戻った場所 $L - x$ に着きます。
    - 左へ進む半分は、$x$ だけ進んで左端に着き、上下が逆になってはね返ります。残りの道のりは $L - x$ なので、やはり場所 $L - x$ に着きます。
    2つの半分は、どちらも上下が逆になって、同じ場所 $L - x$ で重なります。足すと、もとのずれと同じ大きさで、符号だけが逆になります。
    $ -1 / 2 u_0(x) - 1 / 2 u_0(x) = -u_0(x) $
    #kotae[はじめの形の、上下と左右を逆にした形。左右へ分かれた半分ずつが、端で1回ずつ逆さにはね返り、まん中について反対側の場所で重なるから。]

    #strong[(4)]　正弦波 $u = cos(k x - omega t)$ を、差分の式に入れます。時刻の違う2つの項は、和を積に直す式 $cos(alpha - beta) + cos(alpha + beta) = 2 cos alpha cos beta$ でまとめます。$alpha = k x - omega t$、$beta = omega tau$ とすると
    $ u(x, t + tau) + u(x, t - tau) = 2 cos omega tau dot u(x, t) $
    です。差分の式の左辺の分子は、これから $2 u$ を引いたものです。$1 - cos beta = 2 sin^2 (beta \/ 2)$ を使うと、$-4 sin^2 (omega tau \/ 2) dot u$ になります。右辺の分子も、$beta = k a$ として同じ計算をすると、$-4 sin^2 (k a \/ 2) dot u$ です。差分の式に入れて、両辺を $-4 u$ で割ると
    $ 1 / tau^2 sin^2 (omega tau) / 2 = v^2 / a^2 sin^2 (k a) / 2 $
    です。$omega tau \/ 2$ も $k a \/ 2$ も0と $pi \/ 2$ のあいだにあって、$sin$ は正なので、両辺に $tau^2$ をかけて正の平方根をとると、問題文の条件になります。

    次に、$k a$ が小さいときの $omega$ を調べます。式を短くするために、$C = v tau \/ a$、$epsilon = k a$、$y = omega tau \/ 2$ とおきます。条件は $sin y = C sin(epsilon \/ 2)$ です。両辺を $sin z approx z - z^3 \/ 6$ で3次まで展開すると
    $ y - y^3 / 6 approx C (epsilon / 2 - epsilon^3 / 48) $
    です。いちばん大きい項だけなら $y approx C epsilon \/ 2$ です。これを3次の項 $y^3 \/ 6$ に入れると、$C^3 epsilon^3 \/ 48$ になるので
    $ y approx (C epsilon) / 2 (1 - epsilon^2 / 24 + (C^2 epsilon^2) / 24) $
    です。$omega = 2 y \/ tau$ と $v k = C epsilon \/ tau$ の比は、次のとおりです。
    $ omega / (v k) = (2 y) / (C epsilon) approx 1 - [1 - ((v tau) / a)^2] (k^2 a^2) / 24 $

    最後に、$v tau > a$ とします。$k a = pi$（波長 $2 a$。となりどうしが逆向きにずれるジグザグの形）では、$sin(k a \/ 2) = 1$ なので、条件は $sin(omega tau \/ 2) = v tau \/ a > 1$ です。$sin$ は1をこえないので、これを満たす実数の $omega$ はありません。ジグザグの形は、正弦波として振動できず、このような計算は弦の動きを表しません。
    #kotae[$omega \/ (v k) approx 1 - [1 - (v tau \/ a)^2] k^2 a^2 \/ 24$。\ $v tau > a$ では、たとえば $k a = pi$ で、条件が $sin(omega tau \/ 2) > 1$ となって実数の $omega$ がない。]
  ]
  #verify(
    unit: [差分の式の両辺は、どちらも m を s² で割った加速度の単位です。(4) の $omega tau$ と $k a$ は角（rad）で、$v tau \/ a$ は m を m で割るので単位がありません。],
    limit: [(4) の比で $v tau -> 0$（時刻だけを限りなく細かくする）とすると $1 - k^2 a^2 \/ 24$ で、おもりの列の比 $sin(k a \/ 2) \/ (k a \/ 2)$ の近似と一致します。$v tau = a$ では条件が $omega tau \/ 2 = k a \/ 2$ になり、$omega = v k$ がちょうど成り立ちます。(1) で近似が要らなかったことと合います。],
    number: [表の $3 tau$ の段を、別の道で確かめます。まん中 $x = 3 a$ の点には、時刻 $3 tau$ に、左端と右端にあった波がちょうど届きます。はじめの形から $(0 + 0) \/ 2 = 0$~mm で、表の値と一致します。],
  )
  #pitfall[
    #slip([1歩目から (1) の式を使い、$u(x, -tau) = 0$ とする], [はなす前の値を0としたことになり、弦がまっすぐだった瞬間のあとに急に持ち上がった動きを表します。], [1歩目が $8, 10, 12, 8, 4$~mm と、正しい値の2倍になります。静かにはなした角の点（$x = 2 a$、はじめ 8 mm）が 10 mm へ上がるのは、張力が下へ引いていることと合いません。])
    #slip([$tau$ を小さくするほど、いつも正確になると考える], [ずれの大きさを決めるのは $1 - (v tau \/ a)^2$ です。$a$ を変えずに $tau$ だけを小さくすると、この値は0から1へ増えます。], [波長 $6 a$（$k a = pi \/ 3$）の波は、$v tau = a$ ならちょうど速さ $v$ で進みますが、$v tau = a \/ 2$ では $omega \/ (v k) approx 0.97$ で、約3%おそくなります。])
  ]
  #further[
    $v tau = 2 a$ とすると、ジグザグの形 $k a = pi$ の振れ幅は、1歩ごとに約14倍になります。はじめのわずかな丸めの誤差がふくらみ、数歩で計算が使えなくなります。コンピュータで波を計算するときに時間の間隔を選ぶ話は、第63巻第8節「偏微分方程式の数値解法」で扱います。
  ]
]
