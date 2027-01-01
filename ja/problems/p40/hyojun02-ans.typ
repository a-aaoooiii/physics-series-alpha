#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：θ = 30° のときの向き。(a) いちばんよい測り方（β = 30°。u = −30°、ψ1 = 0°、ψ2 = 30°、v = 60°）、(b) β = 0（u = ψ1、v = 90°）
#let fig-dir = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.3
  let pt(ox, oy, r, a) = (ox + r * calc.cos(a * 1deg), oy + r * calc.sin(a * 1deg))
  let ang(ox, oy, r, a, b, col) = curve(t => pt(ox, oy, r, t), a, b, n: 30, stroke: 0.6pt + col)
  let ray(ox, oy, a, col, dash, w) = line((ox, oy), pt(ox, oy, R, a), stroke: (paint: col, thickness: w, dash: dash), mark: (end: "stealth", fill: col, scale: 0.55))
  // (a)
  let (ax, ay) = (0, 0)
  ray(ax, ay, -30, c.blue, "dashed", 1.2pt)
  ray(ax, ay, 60, c.blue, "dashed", 1.2pt)
  ray(ax, ay, 0, c.orange, "solid", 1.4pt)
  ray(ax, ay, 30, c.red, "solid", 1.4pt)
  content(pt(ax, ay, R + 0.12, -30), anchor: "west", lab(fill: c.blue)[$|u chevron.r$])
  content(pt(ax, ay, R + 0.12, 60), anchor: "south-west", lab(fill: c.blue)[$|v chevron.r$])
  content(pt(ax, ay, R + 0.12, 0), anchor: "west", lab(fill: c.orange)[$|psi_1 chevron.r$])
  content(pt(ax, ay, R + 0.12, 30), anchor: "west", lab(fill: c.red)[$|psi_2 chevron.r$])
  ang(ax, ay, 0.95, -30, 0, c.ink)
  content(pt(ax, ay, 1.35, -15), lab(size: 8pt)[$30 degree$])
  ang(ax, ay, 1.05, 0, 30, c.ink)
  content(pt(ax, ay, 1.45, 15), lab(size: 8pt)[$30 degree$])
  ang(ax, ay, 0.95, 30, 60, c.ink)
  content(pt(ax, ay, 1.35, 45), lab(size: 8pt)[$30 degree$])
  content((1.3, -1.75), lab(size: 8pt)[(a) いちばんよい測り方（$beta = 30 degree$）])
  // (b)
  let (bx, by) = (6.6, -0.6)
  ray(bx, by, 0, c.orange, "solid", 1.4pt)
  line((bx, by - 0.07), (bx + R - 0.12, by - 0.07), stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  ray(bx, by, 30, c.red, "solid", 1.4pt)
  ray(bx, by, 90, c.blue, "dashed", 1.2pt)
  content(pt(bx, by, R + 0.12, 0), anchor: "west", lab(fill: c.orange)[$|psi_1 chevron.r = |u chevron.r$])
  content(pt(bx, by, R + 0.12, 30), anchor: "west", lab(fill: c.red)[$|psi_2 chevron.r$])
  content(pt(bx, by, R + 0.1, 90), anchor: "south", lab(fill: c.blue)[$|v chevron.r$])
  ang(bx, by, 1.05, 0, 30, c.ink)
  content(pt(bx, by, 1.45, 15), lab(size: 8pt)[$30 degree$])
  // ψ2 の v 成分 sin30° = 1/2
  line(pt(bx, by, R, 30), (bx, by + R / 2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((bx - 0.1, by + R / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$sin 30 degree = 1 \/ 2$])
  content((bx + 1.1, -1.75), lab(size: 8pt)[(b) $|psi_1 chevron.r$ かどうかを測る（$beta = 0$）])
})

#solution([2], level: "hyojun", title: [1回の測定で、どちらの状態かを当てる], aim: [測定の公理を使って、直交しない2つの状態は必ず見分けられないと示すこと。目的に合わせて、測る基底を選ぶこと。], fuda: "40-2, 40-3, 40-5, 40-10", back: [第5節の射影演算子と確率の式、第3節の重なりと基底の取りかえ、第10節のコヒーレント状態の展開])[
  #plan[
    測り方を決めることは、答えごとの射影演算子を決めることです。「必ず当たる」を、射影演算子の期待値が1か0になる条件に書き直すと、(1) が出ます。

    (2) は、平面の上の矢印の図で考えます。当たる確率は、$|psi_1 chevron.r$ の $|u chevron.r$ への影の2乗と、$|psi_2 chevron.r$ の $|v chevron.r$ への影の2乗の平均です。$beta$ の入った三角関数が1つになるまで、式をまとめます。
  ]
  #solve[
    #strong[(1)]　$|psi_1 chevron.r$ のとき必ず「1」と答えるので、$chevron.l psi_1|hat(Q)|psi_1 chevron.r = 1$ です。$|psi_2 chevron.r$ のときは決して「1」と答えないので、$chevron.l psi_2|hat(Q)|psi_2 chevron.r = 0$ です。$hat(Q)$ はエルミートで $hat(Q)^2 = hat(Q)$ なので、2つめの式の左辺は、ケット $hat(Q) |psi_2 chevron.r$ の大きさの2乗です。大きさが0のケットは0なので
    $ hat(Q) |psi_2 chevron.r = 0 $
    です。残りの値への射影演算子は $hat(1) - hat(Q)$ です。1つめの式から $chevron.l psi_1|(hat(1) - hat(Q))|psi_1 chevron.r = 0$ なので、同じ理由で $(hat(1) - hat(Q)) |psi_1 chevron.r = 0$、つまり $hat(Q) |psi_1 chevron.r = |psi_1 chevron.r$ です。このブラは $chevron.l psi_1|hat(Q) = chevron.l psi_1|$ なので
    $ chevron.l psi_1|psi_2 chevron.r = chevron.l psi_1|hat(Q)|psi_2 chevron.r = 0 $
    となります。重なりが0でなければ、どんな観測量を選んでも、必ず当てることはできません。
    #kotae[必ず当たるなら $hat(Q) |psi_1 chevron.r = |psi_1 chevron.r$、$hat(Q) |psi_2 chevron.r = 0$ で、重なりは0。]

    #strong[(2)]　$|u chevron.r$ と $|psi_1 chevron.r$ のあいだの角は $beta$、$|u chevron.r$ と $|psi_2 chevron.r$ のあいだの角は $theta + beta$ です。$|v chevron.r$ は $|u chevron.r$ に垂直なので、$|psi_2 chevron.r$ の $|v chevron.r$ の向きの成分は $sin (theta + beta)$ です。どちらが用意されたかは半々なので、当たる確率 $P$ は
    $ P = 1 / 2 [chevron.l u|psi_1 chevron.r^2 + chevron.l v|psi_2 chevron.r^2] = 1 / 2 [cos^2 beta + sin^2 (theta + beta)] $
    です。2乗を、2倍の角の余弦に直します。
    $ P = 1 / 2 [(1 + cos 2 beta) / 2 + (1 - cos (2 theta + 2 beta)) / 2] = 1 / 2 [1 + (cos 2 beta - cos (2 theta + 2 beta)) / 2] $
    余弦の差は、積に直せます。
    $ cos a - cos b = 2 sin (a + b) / 2 sin (b - a) / 2 $
    $a = 2 beta$、$b = 2 theta + 2 beta$ とすると、$(a + b) \/ 2 = theta + 2 beta$、$(b - a) \/ 2 = theta$ なので
    $ P = 1 / 2 [1 + sin theta sin (theta + 2 beta)] $
    です。$beta$ は1か所だけになりました。$sin theta > 0$ なので、最大になるのは $theta + 2 beta = 90 degree$ のときです。
    $ beta = (90 degree - theta) / 2, quad P_"max" = (1 + sin theta) / 2 $

    $theta = 30 degree$ では $beta = 30 degree$ です（図1の (a)）。$|u chevron.r$ と $|v chevron.r$ は、2つの状態を、同じ角だけ外側から対称にはさみます。だから、どちらが用意されていても、当たる確率は同じです。
    #zu([1], fig-dir, [$theta = 30 degree$ のときのケットの向き（係数が実数の平面）。(a) では、$|u chevron.r$ と $|psi_1 chevron.r$、$|v chevron.r$ と $|psi_2 chevron.r$ が、どちらも $30 degree$ ずつ離れている。(b) では、$|psi_1 chevron.r$ に $|v chevron.r$ の成分がない。])
    #kotae[$P = [1 + sin theta sin (theta + 2 beta)] \/ 2$。\ $beta = (90 degree - theta) \/ 2$ で最大の $(1 + sin theta) \/ 2$。図1の (a)。]

    #strong[(3)]　$theta = 30 degree$ では $sin theta = 1 \/ 2$ なので、いちばんよい測り方で当たる確率は $3 \/ 4$ です。$beta = 0$ では
    $ P = 1 / 2 (1 + sin^2 theta) = 1 / 2 (1 + 1 / 4) = 5 / 8 $
    で、いちばんよい測り方より小さくなります。

    ただし、$beta = 0$ では $|u chevron.r = |psi_1 chevron.r$ なので、$|psi_1 chevron.r$ から $v$ が出る確率は0です。だから、$v$ が出たら、用意されていたのは $|psi_2 chevron.r$ だと言い切れます。その割合は、$|psi_2 chevron.r$ が用意される確率 $1 \/ 2$ と、そこから $v$ が出る確率 $sin^2 theta = 1 \/ 4$ の積で、$1 \/ 8$ です。

    1個ごとに必ず答え、当たる回数を多くしたいなら、(2) の測り方を使います。まちがいが許されず、「わからない」と答えてもよいなら、$beta = 0$ で測り、$v$ が出たときだけ「2」と答えます。(2) の測り方では、どちらの値が出ても、まちがいの確率が $1 \/ 4$ 残ります。
    #kotae[$beta = 0$ では $5 \/ 8$ で、いちばんよい $3 \/ 4$ より小さい。\ $v$ が出たとき（全体の $1 \/ 8$）は、$|psi_2 chevron.r$ だと言い切れる。\ 当たる回数なら (2)、まちがいを許さないなら $beta = 0$。]

    #strong[(4)]　$chevron.l m|n chevron.r = delta_(m n)$ なので、重なりは、同じ $n$ の係数の積の和です。$alpha = 1$ と $alpha = -1$ では、どちらも $ee^(-|alpha|^2 \/ 2) = ee^(-1 \/ 2)$ なので
    $ chevron.l psi_1|psi_2 chevron.r = ee^(-1) sum_n (1^n (-1)^n) / n! = ee^(-1) ee^(-1) = ee^(-2) approx 0.135 $
    です（指数関数の級数に $-1$ を入れました）。$cos theta = ee^(-2)$ なので、$sin theta = sqrt(1 - ee^(-4)) approx 0.991$ です。いちばんよい測り方で当たる確率は、次のとおりです。
    $ P_"max" = 1 / 2 (1 + sqrt(1 - ee^(-4))) approx 0.995 $

    位置の分布の中心は $plus.minus sqrt(2) ell$、標準偏差は $ell \/ sqrt(2)$ なので、中心は、境目 $x = 0$ から標準偏差のちょうど2倍だけ離れています。境目の反対側に見つかる確率は 0.023 なので、当たる確率は $1 - 0.023 = 0.977$ です。位置を測るだけでもよく当たりますが、まちがいは約 2.3% で、いちばんよい測り方の約 0.5% の5倍ほどあります。
    #kotae[重なりは $ee^(-2) approx 0.135$。いちばんよい測り方で 0.995、位置を測る方法で 0.977。]
  ]
  #verify(
    unit: [重なりも確率も、単位のない数です。(4) の位置の判定は、$ell$ がいくつでも、中心と標準偏差の比 $sqrt(2) ell \/ (ell \/ sqrt(2)) = 2$ だけで決まります。],
    limit: [$theta -> 90 degree$ では $P_"max" -> 1$ で、直交する2つの状態は必ず見分けられます。$theta -> 0$ では $P_"max" -> 1 \/ 2$ で、同じ状態なら、測らずに答えるのと変わりません。],
    number: [$theta = beta = 30 degree$ をはじめの式に入れると、$cos^2 30 degree = 3 \/ 4$、$sin^2 60 degree = 3 \/ 4$ で、平均は $3 \/ 4$ です。まとめたあとの式と一致します。],
  )
  #pitfall[
    #slip([当たる確率を、重なりの2乗 $cos^2 theta$ だと考える], [$cos^2 theta$ は、$beta = 0$ で測ったときに、$|psi_2 chevron.r$ を「1」とまちがえる確率です。重なりが大きいほど、見分けにくくなります。], [$theta = 30 degree$ では $cos^2 theta$ も $3 \/ 4$ なので、(3) だけでは気づけません。$theta -> 0$ にすると、同じ状態を必ず見分けられることになり、おかしいとわかります。])
    #slip([$|psi_1 chevron.r$ を必ず当てられる $beta = 0$ が、いちばんよいと考える], [$|psi_1 chevron.r$ を当てる確率は1ですが、$|psi_2 chevron.r$ を当てる確率は $1 \/ 4$ しかありません。], [2つの場合の平均をとると $5 \/ 8$ で、図1の (a) の $3 \/ 4$ に届きません。])
    #slip([当たる確率を上げるために、同じ粒子をもう1回測る], [1回目の測定のあと、状態は $|u chevron.r$ か $|v chevron.r$ に移っています。], [2回目の前の状態は、出た値だけで決まります。どちらに用意されたかの手がかりは、もう残っていません。])
  ]
  #further[
    (2) は、平面の中の基底で測る場合の最大です。もっと一般の測り方でも $(1 + sin theta) \/ 2$ をこえられないことが知られています。直交しない状態を必ずは見分けられないことは、盗み聞きに気づける通信に使われます（第62巻第7節「複製不可能定理と量子鍵配送」）。
  ]
]
