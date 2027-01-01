#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：p = 0.9（γ = 0.8）の ⟨X_N²⟩/a²（青）、まっすぐ進むときの N²（緑の点線）、直線 9N − 40（橙の破線）、記憶のないときの N（灰色）
#let fig-msd = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.25
  let sy = 0.017
  let g = 0.8
  let F(n) = n * (1 + g) / (1 - g) - 2 * g * (1 - calc.pow(g, n)) / ((1 - g) * (1 - g))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (30 * sx + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 240 * sy + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((30 * sx + 0.52, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$N$])
  content((0, 240 * sy + 0.46), anchor: "south", lab(size: 8pt, fill: c.sub)[$chevron.l X_N^2 chevron.r \/ a^2$])
  for k in (5, 10, 20, 30) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  for k in (100, 200) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  fplot(n => n, 0, 30, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 1.0pt))
  fplot(n => 9 * n - 40, 40 / 9, 30, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(n => n * n, 0, 15.2, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt, dash: "dotted"))
  fplot(F, 0, 30, sx: sx, sy: sy, n: 120, stroke: 1.4pt + c.blue)
  content((14.3 * sx, 215 * sy), anchor: "east", lab(fill: c.green)[まっすぐ：$N^2$])
  content((21.6 * sx, 182 * sy), anchor: "east", lab(fill: c.blue)[$p = 0.9$])
  content((21.5 * sx, 128 * sy), anchor: "west", lab(fill: c.orange)[直線 $9 N - 40$])
  content((23 * sx, 34 * sy), anchor: "south", lab(fill: c.sub)[$p = 1 \/ 2$：$N$])
})

#solution([6], level: "hyojun", title: [前の1歩を覚えている歩み], aim: [1歩ごとが独立でない歩みの広がりを、共分散を全部足して求めること。短い時間と長い時間で、広がり方が変わることを読むこと。], fuda: "34-7, 34-8, 34-9", back: [第7節の中心極限定理、第8節のランダムウォーク、第9節の共分散、第2巻第5節の等比級数])[
  #plan[
    位置の2乗を展開すると、同じ歩どうしの積と、違う歩どうしの積が出ます。ふつうのランダムウォークでは、違う歩どうしの期待値が0でした。ここでは0にならないので、まず $chevron.l s_i s_j chevron.r$ を求め、それを全部足します。

    「前と同じ向きか、逆か」を $+1$ か $-1$ の確率変数で書くと、離れた2歩の関係が、独立な確率変数の積になります。
  ]
  #solve[
    #strong[(1)]　$i$ 歩目から $i + 1$ 歩目へ、同じ向きなら $+1$、逆なら $-1$ の確率変数を $e_i$ とします。$s_(i + 1) = e_i s_i$ です。$e_i$ は互いに独立で、1歩目の $s_1$ とも独立です。期待値を計算すると、$gamma$ が出てきます。
    $ chevron.l e_i chevron.r = (+1) p + (-1) (1 - p) = 2 p - 1 = gamma $

    $s_i = e_(i - 1) dots.c e_1 s_1$ なので、期待値は $gamma^(i - 1) chevron.l s_1 chevron.r$ です。1歩目は左右に $1 \/ 2$ ずつで $chevron.l s_1 chevron.r = 0$ なので、どの歩でも $chevron.l s_i chevron.r = 0$ です。

    $j > i$ のとき、$s_j = e_(j - 1) dots.c e_i s_i$ です。両辺に $s_i$ をかけると、$s_i^2 = a^2$ は定数なので
    $ chevron.l s_i s_j chevron.r = a^2 chevron.l e_i e_(i + 1) dots.c e_(j - 1) chevron.r = gamma^(j - i) a^2 $
    です。独立な $j - i$ 個の積の期待値を、期待値の積に直しました。$j = i$ では $a^2$ で、$j < i$ なら $i$ と $j$ を入れかえるだけなので、まとめて $gamma^(abs(i - j)) a^2$ と書けます。
    #kotae[向きのつながりを、期待値 $gamma$ の独立な確率変数 $e_i$ の積で書く。$abs(i - j)$ 歩離れると、$gamma$ が $abs(i - j)$ 回かかる。]

    #strong[(2)]　$X_N^2$ を展開すると、同じ歩どうしの積が $N$ 個で、期待値はそれぞれ $a^2$ です。$l$ 歩離れた組は、$(1, 1 + l)$ から $(N - l, N)$ までの $N - l$ 組あり、順番を入れかえたものと合わせて $2 (N - l)$ 個です。したがって
    $ chevron.l X_N^2 chevron.r = a^2 (N + 2 G), quad G = sum_(l = 1)^(N - 1) (N - l) gamma^l $
    です。$G$ は、等比級数の和と同じように、$gamma$ 倍してずらして引きます。
    $ G &= (N - 1) gamma + (N - 2) gamma^2 + dots.c + gamma^(N - 1) \
      gamma G &= (N - 1) gamma^2 + dots.c + 2 gamma^(N - 1) + gamma^N $
    上から下を引くと、最初の項のほかは、どのべきも係数が $-1$ になります。
    $ (1 - gamma) G = (N - 1) gamma - (gamma^2 + dots.c + gamma^N) = N gamma - (gamma (1 - gamma^N)) / (1 - gamma) $
    最後は、$gamma$ を1つかっこの中に入れて、$gamma + gamma^2 + dots.c + gamma^N$ を等比数列の和の式でまとめました。$1 - gamma$ で割って $N + 2 G$ に入れると、$N$ に比例する項は
    $ N + (2 N gamma) / (1 - gamma) = N (1 + gamma) / (1 - gamma) $
    とまとまり、示したい式になります。
    #kotae[$l$ 歩離れた組は $2 (N - l)$ 個。$G = sum (N - l) gamma^l$ を、$gamma$ 倍してずらして引く方法で求め、$a^2 (N + 2 G)$ に入れる。]

    #strong[(3)]　$gamma$ が1に近づくと、$N^2$ 個の $chevron.l s_i s_j chevron.r$ がすべて $a^2$ に近づくので、$chevron.l X_N^2 chevron.r$ は $N^2 a^2$ に近づきます。いつも同じ向きに進めば、距離は $N a$ になるからです。

    $gamma$ を決めて $N$ を大きくすると、(2) の2つ目の項は $2 gamma \/ (1 - gamma)^2$ に近づくだけで、大きくなりません。$N$ に比例する1つ目の項だけが残ります。$1 + gamma = 2 p$、$1 - gamma = 2 (1 - p)$ なので
    $ chevron.l X_N^2 chevron.r approx N a^2 (1 + gamma) / (1 - gamma) = N a^2 p / (1 - p) $
    です。これが $2 D t = 2 D N tau$ に等しいので、$D = (a^2 \/ (2 tau)) dot p \/ (1 - p)$ です。
    #kotae[$gamma$ を1に近づけると $N^2 a^2$。$N$ が大きいと $D = (a^2 \/ (2 tau)) dot p \/ (1 - p)$。]

    #strong[(4)]　同じ向きに、ちょうど $m$ 歩続く確率は、$m - 1$ 回続けて同じ向きを選び、次に向きを変える確率 $p^(m - 1) (1 - p)$ です。等比級数 $sum_(m = 0)^infinity p^m = 1 \/ (1 - p)$ の両辺を $p$ で微分した $sum_(m = 1)^infinity m p^(m - 1) = 1 \/ (1 - p)^2$ を使って、期待値を求めます。
    $ sum_(m = 1)^infinity m p^(m - 1) (1 - p) = 1 / (1 - p) = 10 "歩" $

    $D$ は、(3) から $p \/ (1 - p) = 0.9 \/ 0.1 = 9$ 倍です。広がりは $sqrt(D)$ に比例するので3倍です。$N = 100$ では、$gamma = 0.8$、$1 - gamma = 0.2$ を (2) に入れて
    $ chevron.l X_N^2 chevron.r = a^2 (100 times 1.8 / 0.2 - (2 times 0.8) / 0.2^2) = (900 - 40) a^2 = 860 a^2 $
    です。$p = 0.1$ では、$D$ は $0.1 \/ 0.9 = 1 \/ 9$ 倍です。行っては戻るをくり返すので、ふつうのランダムウォークより広がりにくくなります。
    #kotae[同じ向きに続くのは平均10歩。$D$ は9倍、広がりは3倍。$chevron.l X_100^2 chevron.r = 860 a^2$。$p = 0.1$ では $D$ が9分の1。]
    #zu([1], fig-msd, [$p = 0.9$ の $chevron.l X_N^2 chevron.r$（青）。はじめは、まっすぐ進むときの $N^2$ に沿い、10歩を過ぎるころから、直線 $9 N - 40$ に近づく。])

    #strong[(5)]　1歩目と $l$ 歩あとの向きが同じである確率を $P_l$ とすると、$(+1) P_l + (-1) (1 - P_l) = gamma^l$ なので、$P_l = (1 + gamma^l) \/ 2$ です。$gamma = 0.8$ で $l = 20$ なら0.506で、ほとんど $1 \/ 2$ です。20歩も進むと、粒は元の向きを忘れています。

    そこで、$m$ 歩を1つの大きな1歩にまとめます。となりの大きな1歩とのつながりは、境目の近くの数歩にしか残りません。境目をはさんで $l$ 歩離れた組は $l$ 組あるので（$l <= m$）、共分散を全部足すと、(4) で使った級数から、およそ
    $ a^2 sum_(l = 1)^infinity l gamma^l = a^2 gamma / (1 - gamma)^2 $
    です。$gamma = 0.8$ では $20 a^2$ で、$m$ を大きくしても、これより増えません。一方、大きな1歩の分散は $m$ に比例して増え、$m = 100$ なら $860 a^2$ です。相関係数は $20 \/ 860 approx 0.02$ しかありません。

    つまり、$m$ を $1 \/ (1 - abs(gamma))$（$p = 0.9$ なら5歩）よりずっと大きくとれば、大きな1歩どうしは、ほとんど独立で同じ分布の確率変数になります。長い時間の位置は、それをたくさん足したものなので、分散は大きな1歩の数、つまり時間に比例し、中心極限定理からガウス分布に近づきます。
    #kotae[向きの記憶は $gamma^l$ で消える。$m$ を $1 \/ (1 - abs(gamma))$ よりずっと大きくとると、大きな1歩どうしはほぼ独立なので、分散は時間に比例し、分布はガウス分布に近づく。]
  ]
  #verify(
    unit: [(2) の角かっこの中は、歩数と $gamma$ だけで単位がなく、$a^2$ をかけて長さの2乗です。$D$ は $a^2 \/ tau$ なので m²/s です。],
    limit: [$p = 1 \/ 2$（$gamma = 0$）では、(2) は $N a^2$、(3) は $D = a^2 \/ (2 tau)$ で、ふつうのランダムウォークに戻ります。],
    number: [$p = 0.9$、$N = 2$ を直接計算します。2歩が同じ向き（確率0.9）なら $X_2^2 = 4 a^2$、逆の向きなら0なので、期待値は $3.6 a^2$ です。(2) の式では、$2 times 9 - 1.6 times (1 - 0.64) \/ 0.04 = 18 - 14.4 = 3.6$ で、一致します。],
  )
  #pitfall[
    #slip([(1) で、同じ向きの確率が $p$ だから $chevron.l s_i s_(i + 1) chevron.r = p a^2$ とする], [逆の向きに進んだときの $-a^2$ を、確率 $1 - p$ で足し忘れています。], [$p = 1 \/ 2$ で $a^2 \/ 2$ となり、独立な2歩なのに0になりません。])
    #slip([(2) で、離れた組を $(i, j)$ の片方の順番だけ数え、$N + G$ とする], [2乗を展開すると、$s_i s_j$ と $s_j s_i$ の両方が出ます。], [$gamma$ を1に近づけると $N (N + 1) \/ 2$ になり、まっすぐ進んだときの $N^2$ に届きません。])
  ]
  #further[
    $D$ が9倍になることは、続く歩数のばらつきからも分かります。続く歩数の期待値は10歩、分散は $p \/ (1 - p)^2 = 90$ です。右への続きと左への続きは交互に来るので、期待値の10歩ずつは打ち消し合い、ばらつきだけが残ります。100歩には続きがおよそ10回あるので、分散の合計は $10 times 90 a^2 = 900 a^2$ で、$9 N a^2$ と同じです。
  ]
]
