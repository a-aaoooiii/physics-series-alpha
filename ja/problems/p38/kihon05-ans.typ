#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上 |ψ|² = e^(−u²/2)、下 j ∝ u e^(−u²/2)（u = x/σ、β > 0）。j の山と谷は u = ±1、値は ±e^(−1/2) = ±0.607
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let y2 = -1.75
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-1 * sx, y2 - 0.85), (1 * sx, 1.75), fill: c.gray-l, stroke: none)
  for v in (-1, 1) { line((v * sx, y2 - 0.85), (v * sx, 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  line((-3.3 * sx, 0), (3.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-3.3 * sx, y2), (3.4 * sx, y2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.45 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((3.45 * sx, y2), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(u => (u * sx, 1.4 * calc.exp(-u * u / 2)), -3.2, 3.2, n: 120, stroke: 1.5pt + c.blue)
  curve(u => (u * sx, y2 + 1.15 * u * calc.exp(-u * u / 2)), -3.2, 3.2, n: 120, stroke: 1.5pt + c.orange)
  content((-3.3 * sx, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$abs(psi)^2$])
  content((-3.3 * sx, y2 + 0.5), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$j$])
  for (v, t) in ((-1, [$-sigma$]), (0, [0]), (1, [$sigma$])) {
    content((v * sx, y2 - 0.95), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for sg in (-1, 1) {
    circle((sg * sx, y2 + sg * 1.15 * 0.6065), radius: 0.055, fill: c.orange, stroke: none)
    arr((sg * 1.05 * sx, 0.3), (sg * 1.95 * sx, 0.3), color: c.orange, w: 1.4pt, s: 0.6)
  }
  content((0, 1.8), anchor: "south", lab(size: 8pt)[減る])
  content((2.0 * sx, 1.8), anchor: "south", lab(size: 8pt)[増える])
  content((-2.0 * sx, 1.8), anchor: "south", lab(size: 8pt)[増える])
})

#solution([5], level: "kihon", title: [位相の曲がり方で、流れの向きが決まる], aim: [確率の流れは位相の傾きで決まることと、流れが0の瞬間でも、そのあとの変化は位相の動きで決まることをつかむこと。], fuda: "38-5", back: [第5節の確率流と確率の連続の式])[
  #plan[$psi$ を $x$ で微分し、$psi^*$ をかけて虚部をとります。$abs(psi)^2$ の形にかかわる因子は実数なので、虚部に残るのは、位相 $beta x^2$ の傾き $2 beta x$ だけです。増えるか減るかは $-partial j \/ partial x$ の符号で読みます。(3) は、$beta = 0$ の $psi$ をシュレディンガー方程式に入れて、つぎの瞬間の位相を調べます。]
  #solve[
    #strong[(1)]　2つの指数をまとめて微分すると、$-x^2 \/ (4 sigma^2) + ii beta x^2$ の微分が前に出て
    $ (partial psi) / (partial x) = (-x / (2 sigma^2) + 2 ii beta x) psi $
    です。$psi^*$ をかけると $psi^* psi = abs(psi)^2$ で、かっこの中の虚部は $2 beta x$ です。
    $ j = ℏ / m dot 2 beta x abs(psi)^2 = (2 ℏ beta x) / m abs(psi)^2 $
    流れる速さは、これを $abs(psi)^2$ で割った $2 ℏ beta x \/ m$ です。中心で0、中心からの距離に比例して速くなり、中心の左右で向きが逆です。
    #kotae[$j = (2 ℏ beta x \/ m) abs(psi)^2$。流れる速さは $2 ℏ beta x \/ m$ で、中心からの距離に比例する。]

    #strong[(2)]　$beta > 0$ では、$x > 0$ で右向き（$j > 0$）、$x < 0$ で左向き（$j < 0$）です。$j$ を微分すると、$abs(psi)^2$ の微分が $-(x \/ sigma^2) abs(psi)^2$ なので
    $ (partial j) / (partial x) = (2 ℏ beta) / m (1 - x^2 / sigma^2) abs(psi)^2 $
    です。これが0になる $x = sigma$ で $j$ は最大、$x = -sigma$ で最小です（図1）。

    #zu([1], fig-k05, [$beta > 0$ のときの確率密度（上）と確率流（下）。矢印は、確率が流れる向き。灰色の範囲（$abs(x) < sigma$）では確率密度が減り、その外では増える。])

    連続の式から、確率密度の変わり方は
    $ (partial abs(psi)^2) / (partial t) = (2 ℏ beta) / m (x^2 / sigma^2 - 1) abs(psi)^2 $
    です。$abs(x) > sigma$ で増え、$abs(x) < sigma$ で減ります。中心の近くから外へ、確率が移っていきます。

    区間 $-a <= x <= a$ の確率は、左端から入る流れと、右端から出る流れの差 $j(-a) - j(a)$ の割合で変わります。$j$ は左右で符号が逆の関数なので $j(-a) = -j(a)$ で、差は $-2 j(a)$ です。両端から同じ量ずつ、外へ出ていきます。
    #kotae[グラフは図1。$j$ は $x = sigma$ で最大、$x = -sigma$ で最小。確率密度は $abs(x) > sigma$ で増え、$abs(x) < sigma$ で減る。\ $-a <= x <= a$ の確率は、1秒あたり $2 j(a)$ の割合で減る。]

    #strong[(3)]　$beta < 0$ では、流れの向きがどこでも逆になり、両側から中心へ向かいます。確率密度は $abs(x) < sigma$ で増え、外で減るので、波束はすぼまり始めます。

    $beta = 0$ では、どこでも $j = 0$ なので、$partial abs(psi)^2 \/ partial t = 0$ です。けれども、これは「この瞬間の、変わる割合が0」という意味だけです。真上に投げたボールも、いちばん高いところで速さが0になりますが、そのあと落ち始めます。つぎの瞬間にも流れが0かどうかは、別に調べます。

    $beta = 0$ の $psi$ を2回微分すると
    $ (partial^2 psi) / (partial x^2) = (x^2 / (4 sigma^4) - 1 / (2 sigma^2)) psi $
    です。シュレディンガー方程式を $ii ℏ$ で割ると $partial psi \/ partial t = (ii ℏ \/ (2 m)) partial^2 psi \/ partial x^2$ なので、短い時間 $Delta t$ のあとの波動関数は
    $ psi + (partial psi) / (partial t) Delta t = [1 + ii (ℏ Delta t) / (2 m) (x^2 / (4 sigma^4) - 1 / (2 sigma^2))] psi $
    です。$theta$ が小さいとき $1 + ii theta approx ee^(ii theta)$ なので、これは、位相が少し変わったことを表します。

    その位相には、$x^2$ に比例する項 $(ℏ Delta t \/ (8 m sigma^4)) x^2$ があります。つまり、つぎの瞬間には $beta = ℏ Delta t \/ (8 m sigma^4) > 0$ になっています。(2) から、流れは外向きに始まり、波束は広がっていきます。
    #kotae[$beta < 0$ では、すぼまり始める。\ $beta = 0$ では、その瞬間の変わる割合が0なだけ。$Delta t$ のあとには $beta = ℏ Delta t \/ (8 m sigma^4) > 0$ の位相がつき、外向きの流れが生まれて広がり始める。]
  ]
  #verify(
    unit: [$beta x^2$ は位相（単位なし）なので、$beta$ の単位は 1/m² です。$ℏ beta x \/ m$ の単位は J·s ÷ (kg·m) で、J = kg·m²/s² を入れると m/s になります。],
    limit: [$a$ を大きくすると、$j(a)$ は $abs(psi)^2$ とともに0に近づきます。全体の確率は変わらず、1のままです。],
    number: [$x^2$ の期待値は $sigma^2$ なので、(2) の $x^2 \/ sigma^2 - 1$ の期待値は $1 - 1 = 0$ です。増える分と減る分は、ちょうど同じです。],
  )
  #pitfall[
    #slip([$beta > 0$ なら、波束は右へ動くとする], [位相の傾き $2 beta x$ は、右側では正、左側では負です。], [右へ動くなら、左側でも $j > 0$ のはずですが、(1) の $j$ は左側で負です。])
    #slip([$abs(psi)^2$ がいちばん大きい $x = 0$ で、流れもいちばん大きいとする], [流れは、密度と速さの積です。中心では、速さが0です。], [$j = (2 ℏ beta x \/ m) abs(psi)^2$ に $x = 0$ を入れると0です。])
  ]
  #further[$beta$ の符号と大きさは、波束の幅がどちら向きに、どれだけ速く変わっているかを表します。広がっている途中なら $beta > 0$、すぼまっている途中なら $beta < 0$ です。]
]
