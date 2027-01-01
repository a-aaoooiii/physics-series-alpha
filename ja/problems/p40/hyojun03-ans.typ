#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左に見つかる確率。横は、測らないときに移りきる時間 T0 を単位にした時間（0〜3）。灰色 = 測らないとき cos²(πt/2T0)、青い点 = T0/10 ごとに測ったときの P_N = [1 + cos^N 18°]/2
#let fig-watch = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.7
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (3 * sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3 * sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t \/ T_0$])
  content((0, sy + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[左に見つかる確率])
  for k in (1, 2, 3) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (y, t) in ((0.5, [$1 \/ 2$]), (1, [$1$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, 0.5 * sy), (3 * sx, 0.5 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  curve(s => (s * sx, sy * calc.pow(calc.cos(calc.pi * s / 2), 2)), 0, 3, n: 150, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  for k in range(31) {
    circle((k / 10 * sx, sy * (1 + calc.pow(calc.cos(18deg), k)) / 2), radius: 0.055, fill: c.blue, stroke: none)
  }
  content((1.32 * sx, 0.98 * sy), anchor: "center", lab(fill: c.blue)[$T_0 \/ 10$ ごとに測る])
  content((1.62 * sx, 0.14 * sy), anchor: "center", lab(size: 8pt, fill: c.sub)[測らない])
})

#solution([3], level: "hyojun", title: [何度も見張られる粒子], aim: [測るたびに状態が選び直されることを、確率の漸化式に書くこと。確率を足す場合と、係数を足してから2乗する場合を見分けること。], fuda: "40-2, 40-5, 40-8, 34-1", back: [第8節の2つの井戸の行き来、第2節の測ったあとの状態、第5節の測定の公理、第34巻第1節の条件付き確率])[
  #plan[
    測って「左」が出た瞬間に、粒子は左の井戸にいる状態にもどります。だから、測るたびに、同じ問題を時間 $tau$ だけやり直すことになります。

    (1) は、毎回「左」が出る確率のかけ算です。(2) は、1回前に左にいた場合と右にいた場合に分けて、漸化式を作ります。あいだで実際に測っているので、2つの場合の確率をそのまま足せます。
  ]
  #solve[
    #strong[(1)]　1区間の時間は $tau = pi ℏ \/ (2 Delta N)$ なので、$phi = Delta tau \/ ℏ = pi \/ (2 N)$ です。左にいた粒子が、1区間のあとにまた左に見つかる確率は $cos^2 phi$ です。左が出た直後の状態は、また「左の井戸にいる状態」なので、次の区間でも同じ確率です。$N$ 回続く確率は
    $ (cos^2 pi / (2 N))^N $
    です。値を計算します。
    - $N = 1$：$cos^2 90 degree = 0$ です。測らないときと同じで、右に移りきっています。
    - $N = 2$：$(cos^2 45 degree)^2 = (1 \/ 2)^2 = 0.25$ です。
    - $N = 4$：$(cos^2 22.5 degree)^4 approx 0.854^4 approx 0.53$ です。
    - $N = 10$：$(cos^2 9 degree)^10 approx 0.9755^10 approx 0.78$ です。

    $N$ が大きいと、角 $pi \/ (2 N)$ は小さいので、$cos^2 phi = 1 - sin^2 phi approx 1 - phi^2$ です。$N phi^2 << 1$ のとき $(1 - phi^2)^N approx 1 - N phi^2$ なので
    $ (cos^2 pi / (2 N))^N approx 1 - N (pi / (2 N))^2 = 1 - pi^2 / (4 N) $
    です。$N$ を大きくすると1に近づきます。測る回数を増やすほど、粒子は左にとどまります。
    #kotae[$[cos^2 (pi \/ (2 N))]^N$。順に 0、0.25、0.53、0.78。$N$ が大きいと約 $1 - pi^2 \/ (4 N)$。]

    #strong[(2)]　$N$ 回目に左に見つかる確率が $P_N$、右に見つかる確率が $1 - P_N$ です。左にいた粒子が次に左に見つかる確率は $cos^2 phi$、右にいた粒子が次に左に見つかる確率は $sin^2 phi$ です。$N$ 回目に実際に測っているので、「左にいた」と「右にいた」は、同時には起こらない2つのできごとです。確率を足して
    $ P_(N + 1) = P_N cos^2 phi + (1 - P_N) sin^2 phi $
    です。$P = 1 \/ 2$ を右辺に入れると $1 \/ 2$ になります。そこで、$1 \/ 2$ からのずれを見ます。両辺から $1 \/ 2 = (1 \/ 2) cos^2 phi + (1 \/ 2) sin^2 phi$ を引くと
    $ P_(N + 1) - 1 / 2 = (P_N - 1 / 2) (cos^2 phi - sin^2 phi) = (P_N - 1 / 2) cos 2 phi $
    です。ずれは、1回ごとに $cos 2 phi$ 倍になります。はじめは $P_0 = 1$ で、ずれは $1 \/ 2$ なので、$N$ 回目は次のようになります。
    $ P_N = 1 / 2 (1 + cos^N 2 phi) $

    もし途中で測らなければ、確率を足すことはできません。左を通る道と右を通る道の、係数を足してから2乗します。たとえば2区間では、左の係数が $cos^2 phi - sin^2 phi = cos 2 phi$ となり、確率は $cos^2 2 phi$ です。途中で測ったときの $cos^4 phi + sin^4 phi$ とは違います。
    #kotae[$P_(N + 1) = P_N cos^2 phi + (1 - P_N) sin^2 phi$ から、$P_N = (1 + cos^N 2 phi) \/ 2$。]

    #strong[(3)]　$phi << 1$ では $cos 2 phi approx 1 - 2 phi^2 approx ee^(-2 phi^2)$ です。時刻 $t$ までに測る回数は $N = t \/ tau$ なので
    $ P_N - 1 / 2 approx 1 / 2 ee^(-2 phi^2 t \/ tau) $
    です。指数が $-1$ になる時間が、求める時間です。$phi = Delta tau \/ ℏ$ を入れて、$phi$ を消します。
    $ t = tau / (2 phi^2) = ℏ^2 / (2 Delta^2 tau) $

    数を入れます。$Delta = 4.9 times 10^(-5) times 1.60 times 10^(-19) = 7.84 times 10^(-24)$~J なので
    $ phi = (7.84 times 10^(-24) times 1.0 times 10^(-13)) / (1.055 times 10^(-34)) approx 7.4 times 10^(-3), quad t = tau / (2 phi^2) approx 9.1 times 10^(-10) "s" $
    です。測らないときに移りきる時間は $pi ℏ \/ (2 Delta) approx 2.1 times 10^(-11)$~s なので、約43倍です。行ったり来たりは消えて、確率はゆっくり $1 \/ 2$ に近づきます。図1は、変化が見えるように、測る間隔を長くとった例です。
    #zu([1], fig-watch, [左に見つかる確率。$T_0$ は、測らないときに右へ移りきる時間。灰色の破線は測らないとき。青い点は、$T_0 \/ 10$ ごとに測ったとき（$phi = 9 degree$）で、行ったり来たりせずに $1 \/ 2$ に近づく。])
    #kotae[$ℏ^2 \/ (2 Delta^2 tau)$。$phi approx 7.4 times 10^(-3)$、時間は約 $9.1 times 10^(-10)$~s で、約43倍。]

    #strong[(4)]　左にいる粒子が、短い時間 $tau$ のあとに右に見つかる確率は $sin^2 phi approx phi^2 = (Delta tau \/ ℏ)^2$ で、$tau$ の2乗に比例します。一方、時間 $t$ のあいだに測る回数は $t \/ tau$ です。移る確率を全部の回で足すと、およそ
    $ ((Delta tau) / ℏ)^2 times t / tau = (Delta^2 tau) / ℏ^2 t $
    で、$tau$ に比例します。間隔を半分にすると、回数は2倍になりますが、1回で移る確率は $1 \/ 4$ になるので、全体では半分しか移りません。測らなければ、右の井戸の係数が時間とともに育ち、その2乗が確率になります。測ると、育ちかけた係数が、そのたびに0へもどされるのです。

    1秒あたり決まった確率 $r$ で跳ぶ粒子では、短い時間 $tau$ に移る確率は $r tau$ で、$tau$ の1乗に比例します。回数 $t \/ tau$ をかけると $r t$ となり、$tau$ が消えます。どんな間隔で見張っても、遅くなりません。
    #kotae[1回に移る確率は $tau^2$ に比例し、回数は $1 \/ tau$ に比例するので、全体は $tau$ に比例して減る。\ 決まった確率 $r$ で跳ぶ粒子では $r t$ で、見張っても遅くならない。]
  ]
  #verify(
    unit: [$phi = Delta tau \/ ℏ$ は J × s ÷ (J·s) で単位がありません。$ℏ^2 \/ (2 Delta^2 tau)$ は (J·s)² ÷ (J²·s) で s です。],
    limit: [$tau -> 0$ では、(3) の時間が限りなく長くなり、粒子は左から動けません。(1) で $N -> infinity$ とすると確率が1になることと合います。],
    number: [(1) と (2) を $N = 2$、$phi = 45 degree$ で比べます。(2) は $cos 90 degree = 0$ から $1 \/ 2$ です。左、左と続く確率が $1 \/ 4$、右を通って左へもどる確率も $1 \/ 2 times 1 \/ 2 = 1 \/ 4$ で、和は $1 \/ 2$ です。],
  )
  #pitfall[
    #slip([途中で測っていても、$N$ 回目に左に見つかる確率を $cos^2 N phi$ とする], [それは、1度も測らないときの式です。測ると、係数ではなく確率が受けつがれます。], [$N = 2$、$phi = 45 degree$ では0になり、上の「確かめ」で数えた $1 \/ 2$ と合いません。])
    #slip([(1) と (2) を同じ確率だと考える], [(1) は「毎回ずっと左」、(2) は「途中はどちらでもよく、最後に左」の確率です。], [(2) は (1) を含むので、必ず (1) 以上になります。$N = 10$ では、(1) が 0.78、(2) が 0.80 です。])
    #slip([たくさん測るほど、移る機会が増えて速く移ると考える], [機会の数は増えますが、1回で移る確率が、それより速く小さくなります。], [間隔を半分にして数えます。回数2倍、1回の確率 $1 \/ 4$ で、かけると $1 \/ 2$ です。])
  ]
  #further[
    だれかが測らなくても、まわりの空気や光が粒子の左右をたえず記録していれば、同じことが起こります。行ったり来たりは見えなくなり、反対側へ移るのも遅くなります（第62巻第10節「デコヒーレンス」）。
  ]
]
