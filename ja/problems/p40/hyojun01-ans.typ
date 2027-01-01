#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 = 測る前の φ1（灰色の破線）と「左」が出た直後（青、左で √2 倍・右で 0）。右 = 直後にエネルギーを測ったときの確率（n = 1〜8）
#let fig-half = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左：波動関数（縦は √(2/L) を単位に 1.25 cm）
  let W = 4.6
  let H = 1.25
  line((-0.2, 0), (W + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0), (0, 2.15), stroke: 0.9pt + c.sub)
  line((W, 0), (W, 2.15), stroke: 0.9pt + c.sub)
  for (x, t) in ((0, [$0$]), (W / 2, [$L \/ 2$]), (W, [$L$])) { content((x, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  curve(s => (s * W, H * calc.sin(calc.pi * s)), 0, 1, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  curve(s => (s * W, calc.sqrt(2) * H * calc.sin(calc.pi * s)), 0, 0.5, stroke: 1.5pt + c.blue)
  line((W / 2, calc.sqrt(2) * H), (W / 2, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
  line((W / 2, 0), (W, 0), stroke: 1.5pt + c.blue)
  content((W / 2 + 0.1, calc.sqrt(2) * H + 0.02), anchor: "west", lab(fill: c.blue)[直後（$sqrt(2) phi_1$）])
  content((W * 0.8, H * 0.72 + 0.03), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi_1$])
  content((W / 2, -0.62), lab(size: 8pt)[(a) 波動関数])
  // 右：確率の棒（1 = 3.6 cm）
  let ox = 7.0
  let S = 3.6
  line((ox - 0.1, 0), (ox + 4.3, 0), stroke: st)
  line((ox, 0), (ox, 2.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 2.2), anchor: "south", lab(size: 8pt, fill: c.sub)[確率])
  for (y, t) in ((0.25, [$0.25$]), (0.5, [$0.5$])) {
    line((ox - 0.06, y * S), (ox + 0.06, y * S), stroke: st)
    content((ox - 0.12, y * S), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  for n in range(1, 9) {
    let pr = if n == 1 { 0.5 } else if calc.rem(n, 2) == 1 { 0 } else { 8 * n * n / (calc.pi * calc.pi * calc.pow(n * n - 1, 2)) }
    let x = ox + 0.5 * n
    if pr > 0 { rect((x - 0.15, 0), (x + 0.15, pr * S), fill: if n == 1 { c.gray-l } else { c.blue-l }, stroke: 0.8pt + (if n == 1 { c.sub } else { c.blue })) }
    content((x, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#n$])
  }
  content((ox + 1.22, 0.36 * S), anchor: "west", lab(size: 8pt, fill: c.blue)[$0.360$])
  content((ox + 2.0, 0.0576 * S + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$0.058$])
  content((ox + 2.2, -0.62), lab(size: 8pt)[(b) 直後にエネルギーを測ると出る $n$])
})

#solution([1], level: "hyojun", title: [左半分にいるとわかった粒子のエネルギー], aim: [位置を測ったあとの状態を射影で作り、エネルギー固有関数で展開し直すこと。期待値の和が限りなく大きくなる原因を波動関数の形から見つけ、現実的な見積もりに直すこと。], fuda: "40-2, 40-5, 2-5", back: [第5節の射影演算子で書いた測定の公理、第2節の測定の公理、第2巻第5節の級数の発散])[
  #plan[
    「左」が出た直後の状態は、もとの波動関数から左半分だけを切り取り、大きさ1にそろえたものです。これを $phi_n$ で展開し直せば、エネルギーの確率が出ます。

    期待値の和は、項が小さくなっていくかどうかを調べます。(4) では級数を使わず、エネルギーを「波動関数の傾きの2乗の積分」に書き直します。切り口の坂の傾きが、そのままエネルギーになるからです。
  ]
  #solve[
    #strong[(1)]　$hat(Q)$ がかける数を $q(x)$ と書きます（左で1、右で0）。$q(x)$ は実数なので、どんな $f$、$g$ でも
    $ integral_0^L f^* (q g) dif x = integral_0^L (q f)^* g dif x $
    で、$hat(Q)$ はエルミートです。また、$1^2 = 1$、$0^2 = 0$ なので、2回かけても1回かけたのと同じで、$hat(Q)^2 = hat(Q)$ です。$hat(Q)$ は、値1（左）への射影演算子です。

    値1が出る確率は、射影演算子の期待値です。$phi_1^2$ は井戸のまんなかについて左右対称で、全体の積分が1なので、左半分の積分は $1 \/ 2$ です。
    $ chevron.l phi_1|hat(Q)|phi_1 chevron.r = integral_0^(L \/ 2) phi_1^2 dif x = 1 / 2 $

    直後の状態は、$hat(Q) phi_1$ を $sqrt(1 \/ 2)$ で割って、大きさ1にそろえたものです。したがって、左では $sqrt(2) phi_1$、右では0です（図1の (a)）。
    #kotae[「左」の確率は $1 \/ 2$。直後の波動関数は、$x < L \/ 2$ で $sqrt(2) phi_1$、$x > L \/ 2$ で0。]

    #strong[(2)]　直後の状態を $psi$ とします。$E_n$ が出る確率は $c_n^2$ で、係数は
    $ c_n = integral_0^L phi_n psi dif x = (2 sqrt(2)) / L integral_0^(L \/ 2) sin (pi x) / L sin (n pi x) / L dif x = (2 sqrt(2)) / pi integral_0^(pi \/ 2) sin u sin n u dif u $
    です（$u = pi x \/ L$ とおきました）。

    $n = 1$ では、$sin^2 u$ の積分が $pi \/ 4$ なので、$c_1 = 1 \/ sqrt(2)$、確率は $1 \/ 2$ です。$n >= 2$ では、積を和に直して積分します。
    $ integral_0^(pi \/ 2) sin u sin n u dif u &= 1 / 2 integral_0^(pi \/ 2) [cos (n - 1) u - cos (n + 1) u] dif u \
      &= 1 / 2 [(sin ((n - 1) pi \/ 2)) / (n - 1) - (sin ((n + 1) pi \/ 2)) / (n + 1)] $

    $n$ が3以上の奇数なら、$(n plus.minus 1) pi \/ 2$ は $pi$ の整数倍なので、どちらの正弦も0です。$n$ が偶数なら、$sin ((n - 1) pi \/ 2)$ は $1$ か $-1$ です。これを $s$ と書くと、角が $pi$ だけ大きい $sin ((n + 1) pi \/ 2)$ は $-s$ です。したがって
    $ 1 / 2 (s / (n - 1) + s / (n + 1)) = (s n) / (n^2 - 1), quad c_n^2 = 8 / pi^2 dot n^2 / (n^2 - 1)^2 $
    です。$n = 2$ では $32 \/ (9 pi^2) approx 0.360$、$n = 4$ では $128 \/ (225 pi^2) approx 0.058$ です（図1の (b)）。
    #zu([1], fig-half, [(a) 測る前の $phi_1$（破線）と、「左」が出た直後の波動関数（青）。(b) 直後にエネルギーを測ったとき、$n$ 番目の準位が出る確率。3以上の奇数は出ない。])
    #kotae[$E_1$ が $1 \/ 2$、$n$ が3以上の奇数では0、偶数では $8 n^2 \/ [pi^2 (n^2 - 1)^2]$。\ $E_2$ は 0.360、$E_4$ は 0.058。]

    #strong[(3)]　偶数の $n$ の項は、値 $n^2 E_1$ と確率の積で
    $ n^2 E_1 dot 8 / pi^2 dot n^2 / (n^2 - 1)^2 = 8 / pi^2 (n^2 / (n^2 - 1))^2 E_1 > 8 / pi^2 E_1 $
    です。$n$ がどんなに大きくても、1つの項は $0.81 E_1$ より大きいままです。偶数の項を $M$ 個足した和は $0.81 M E_1$ より大きく、$M$ とともに限りなく大きくなります。級数は発散します。

    1回の測定で出るのは、どれか1つの $E_n$ なので、いつも有限です。ところが、値が $n^2$ で大きくなるのに、確率は $1 \/ n^2$ でしか小さくなりません。

    期待値は、「左」が出た直後の粒子をたくさん用意し、1個につき1回ずつ測ったときの平均です（同じ粒子を続けて測っても、1回目と同じ値が出るだけです）。まれに出るとても大きな値が、そのたびに平均を押し上げるので、個数を増やしても平均は落ち着かず、いくらでも大きくなります。限りなく大きいのは、この平均の行き先であって、1回ごとの値ではありません。だから、矛盾しません。

    原因は、$x = L \/ 2$ で波動関数が $2 \/ sqrt(L)$ から0へとんでいることです。境目を完全に見分ける、という理想化が、限りなく急な傾きを作りました。運動エネルギーは傾きの2乗で決まるので（(4)）、とびがあると有限になりません。
    #kotae[偶数の項がどれも $8 E_1 \/ pi^2$ より大きいので発散する。\ 1回の値は有限で、発散するのは平均の行き先。原因は、$x = L \/ 2$ のとび。]

    #strong[(4)]　波動関数につながらないところがなければ、エネルギーを傾きで書けます。井戸の中では $hat(H) = hat(p)^2 \/ (2 m)$ で、$hat(p)$ はエルミートなので、1つを左へ移して
    $ chevron.l E chevron.r = 1 / (2 m) chevron.l psi|hat(p)^2|psi chevron.r = 1 / (2 m) integral_0^L abs(hat(p) psi)^2 dif x = ℏ^2 / (2 m) integral_0^L abs((dif psi) / (dif x))^2 dif x $
    です。両端で $psi = 0$ なので、端の項は残りません。

    坂の高さは、$x = L \/ 2$ での値 $sqrt(2) phi_1 (L \/ 2) = 2 \/ sqrt(L)$ とみます。幅 $delta$ で0まで下がるので、傾きの大きさは $2 \/ (sqrt(L) delta)$ です。坂の部分の積分は、（傾きの2乗）×（幅）で
    $ (2 / (sqrt(L) delta))^2 times delta = 4 / (L delta) $
    です。$ℏ^2 \/ (2 m) = L^2 E_1 \/ pi^2$ をかけると
    $ chevron.l E chevron.r approx (L^2 E_1) / pi^2 dot 4 / (L delta) = 4 / pi^2 dot L / delta E_1 $
    です。坂でない部分の分は $E_1$ くらいなので、$delta << L$ では無視できます。$delta = L \/ 100$ なら、$400 \/ pi^2 approx 41$ で、約 $40 E_1$ です。

    測る前のエネルギーは、確実に $E_1$ でした。粒子だけを見ると、エネルギーは保存されていません。増えた分は、粒子とやりとりをした測定の装置からもらったものです。境目を細かく見分ける装置ほど、平均で大きなエネルギーを粒子に渡します。
    #kotae[$chevron.l E chevron.r approx (4 \/ pi^2)(L \/ delta) E_1$。$delta = L \/ 100$ で約 $40 E_1$。増えた分は、測定の装置から来る。]
  ]
  #verify(
    unit: [$L \/ delta$ は長さの比で単位がなく、(4) の答えは $E_1$ と同じエネルギーです。坂の積分 $4 \/ (L delta)$ の単位は $1 \/ "m"^2$ で、$ℏ^2 \/ (2 m)$（J·m²）をかけると J になります。],
    limit: [$delta -> 0$ では (4) の答えが限りなく大きくなり、(3) の発散に戻ります。ぼやけが小さいほど、(3) の理想化に近づくことと合っています。],
    number: [(2) の確率を全部足すと1です（偶数の項の和が $1 \/ 2$）。また、(3) の和を $n = L \/ delta = 100$ までで止めると約 $42 E_1$ で、(4) の見積もりとほぼ同じです。幅 $delta$ のぼやけは、$delta$ より細かい波（$n$ がおよそ $L \/ delta$ より大きい波）を消しているのです。],
  )
  #pitfall[
    #slip([(2) で、切り取った $phi_1$ を大きさ1にそろえずに展開する], [「左」とわかったあとの状態は、測定の公理のとおり、大きさ1にそろえ直したものです。], [$E_1$ の確率が $1 \/ 4$ になり、全部の確率の和が $1 \/ 2$ にしかなりません。和が1かどうかで気づけます。])
    #slip([左にいるとわかっただけなので、エネルギーは $E_1$ のままだと考える], [$hat(Q)$ と $hat(H)$ は交換しません。左か右かを測ると、エネルギーの決まった状態がこわれます。], [直後の波動関数は、右半分で0です。$phi_1$ とは違う形なので、もう $E_1$ の固有状態ではありません。])
    #slip([(3) の和を $E_1$、$E_2$、$E_4$ の3項で止め、$2.9 E_1$ と答える], [確率は小さくなっても、値をかけた項は小さくなりません。], [$n = 2$ の項は $1.44 E_1$、$n = 4$ の項は $0.92 E_1$ です。次の $n = 6$ の項も $0.86 E_1$ で、減り方が止まっています。])
  ]
  #further[
    「右」が出た場合も、波動関数が左右逆になるだけで、エネルギーの確率は同じです。だから、結果を見ずに測っただけでも、エネルギーの平均は増えます。測ることは、値を読みとるだけの操作ではありません。
  ]
]
