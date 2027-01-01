#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左に見つかる確率（φ = π/4）。横は Δt/ħ（0〜π/2）。操作なし cos²（橙の破線）、操作あり：τ のあとは cos²(π/2 − Δt/ħ)（青）
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.4, 2.3)
  let hp = calc.pi / 2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (hp * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((hp * sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[左に見つかる確率])
  for (v, t) in ((0.5, [$1 \/ 2$]), (1, [$1$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((hp / 2 * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$tau$])
  content((hp * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 tau$])
  line((hp / 2 * sx, 0), (hp / 2 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((hp * sx, 0), (hp * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  fplot(q => calc.pow(calc.cos(q), 2), hp / 2, hp, sx: sx, sy: sy, n: 60, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(q => calc.pow(calc.cos(q), 2), 0, hp / 2, sx: sx, sy: sy, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(q => calc.pow(calc.sin(q), 2), hp / 2, hp, sx: sx, sy: sy, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((hp / 2 * sx, 0.5 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((hp / 2 * sx, sy + 0.08), anchor: "south", lab(size: 8pt)[ここで $hat(Z)$])
  content((hp * sx + 0.15, sy), anchor: "west", lab(size: 8pt, fill: c.blue)[操作をする])
  content((hp * sx + 0.15, 0.17 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[操作をしない])
})

#solution([8], level: "kihon", title: [途中で1回だけ、符号を変える], aim: [確率に現れない位相の違いが、そのあとの時間発展を大きく変えることを、演算子の関係から読みとること。], fuda: "40-4, 40-8", back: [第4節の2つの井戸、第8節の時間発展演算子])[
  #plan[$hat(U)(t)$ は $hat(H)$ のべき級数なので、$hat(Z)$ ではさんだときに $hat(H)$ がどうなるかを調べれば、$hat(U)$ がどうなるかもわかります。$hat(H)$ の符号が変わることは、時間 $t$ の符号が変わることと同じはたらきをします。時刻 $2 tau$ の状態は、右から順に $hat(U)(tau)$、$hat(Z)$、$hat(U)(tau)$ をかけたものです。]
  #solve[
    #strong[(1)]　直前の状態は $cos phi |"L" chevron.r + ii sin phi |"R" chevron.r$、直後の状態は $cos phi |"L" chevron.r - ii sin phi |"R" chevron.r$ です。どちらも、左の確率は $cos^2 phi$、右の確率は $|plus.minus ii sin phi|^2 = sin^2 phi$ で、同じです。

    2つの状態が同じだと言えるのは、一方が他方の数倍（全体の位相の違い）のときだけです。$|"L" chevron.r$ の係数は同じなのに、$|"R" chevron.r$ の係数だけが $-1$ 倍なので、$cos phi$ も $sin phi$ も0でないかぎり、数倍にはなりません。変わったのは、重ね合わせの中の位相の差です。$|"L" chevron.r$ と $|"R" chevron.r$ の両方を混ぜる測定や、このあとの時間発展では、違いが現れます。
    #kotae[どちらも左が $cos^2 phi$、右が $sin^2 phi$。\ $|"R" chevron.r$ の係数だけが符号を変え、一方が他方の数倍にならないので、別の状態。]

    #strong[(2)]　$|"L" chevron.r$ と $|"R" chevron.r$ にかけて確かめます。
    $ hat(Z) hat(H) hat(Z) |"L" chevron.r = hat(Z) (-Delta |"R" chevron.r) = Delta |"R" chevron.r, quad hat(Z) hat(H) hat(Z) |"R" chevron.r = -hat(Z) (-Delta |"L" chevron.r) = Delta |"L" chevron.r $
    どちらも $-hat(H)$ をかけたものと同じなので、$hat(Z) hat(H) hat(Z) = -hat(H)$ です。

    $hat(Z)$ を2回かけると元に戻るので、$hat(Z)^2 = hat(1)$ です。べきのあいだに $hat(Z) hat(Z) = hat(1)$ をはさむと、$hat(Z) hat(H)^k hat(Z) = (hat(Z) hat(H) hat(Z))^k = (-hat(H))^k$ となります。指数関数の級数の各項に使うと、次のようになります。
    $ hat(Z) hat(U)(tau) hat(Z) = sum_k 1 / k! (-(ii tau) / ℏ)^k (-hat(H))^k = ee^(ii hat(H) tau \/ ℏ) = hat(U)(-tau) $

    時刻 $2 tau$ の状態は $hat(U)(tau) hat(Z) hat(U)(tau) |"L" chevron.r$ です。いちばん左に $hat(Z) hat(Z) = hat(1)$ をはさむと、左の3つが $hat(Z) hat(U)(tau) hat(Z)$ の形になります。
    $ hat(Z) (hat(Z) hat(U)(tau) hat(Z)) hat(U)(tau) |"L" chevron.r = hat(Z) hat(U)(-tau) hat(U)(tau) |"L" chevron.r = hat(Z) |"L" chevron.r = |"L" chevron.r $
    $phi$ の値を使っていないので、$tau$ がいくつでも、時刻 $2 tau$ には必ず左にいます。操作をしなければ、与えられた式に $t = 2 tau$ を入れて、左の確率は $cos^2 2 phi$ です。
    #kotae[$tau$ がいくつでも、時刻 $2 tau$ には確率1で左にいる。操作をしなければ $cos^2 2 phi$。]

    #strong[(3)]　操作をしない場合は $cos^2 (Delta t \/ ℏ)$ で、$tau$ で $1 \/ 2$、$2 tau$ で0です。操作をする場合、$tau$ までは同じです。$tau$ のあとの時刻 $t$ では、(2) と同じ計算で
    $ hat(U)(t - tau) hat(Z) hat(U)(tau) |"L" chevron.r = hat(Z) hat(U)(-(t - tau)) hat(U)(tau) |"L" chevron.r = hat(Z) hat(U)(2 tau - t) |"L" chevron.r $
    です。$hat(Z)$ は確率を変えないので、左の確率は、時刻 $2 tau - t$ のときの値と同じです。グラフは、$t = tau$ の縦線で折り返した形になります（図1）。
    #zu([1], fig-k08, [左に見つかる確率（$phi = pi \/ 4$）。青の実線は $tau$ で操作をする場合、橙の破線はしない場合。$tau$ までは重なる。])
    #kotae[図1。どちらも $tau$ で $1 \/ 2$。$2 tau$ では、操作をすると1、しなければ0。]

    #strong[(4)]　持ち上げているあいだ、$|"R" chevron.r$ のエネルギーは $V$ だけ高くなります。行き来を無視すると、時間 $s$ のあいだに、$|"R" chevron.r$ の係数だけに $ee^(-ii V s \/ ℏ)$ がかかります。これが $-1$ になるのは $V s \/ ℏ = pi$、つまり $s = pi ℏ \/ V$ のときです。
    $ s = (3.14 times 1.055 times 10^(-34)) / (0.010 times 1.60 times 10^(-19)) "s" approx 2.1 times 10^(-13) "s" $
    移りきる時間 $2.1 times 10^(-11)$~s の約 $1 \/ 100$ です。操作のあいだに進む $Delta s \/ ℏ$ は、$pi \/ 2$ の約 $1 \/ 100$ で、0.02 にもならないので、行き来を無視して「一瞬」とみてかまいません。
    #kotae[$pi ℏ \/ V$。$V = 0.010$~eV では $2.1 times 10^(-13)$~s で、移りきる時間の約 $1 \/ 100$ なので、一瞬とみてよい。]
  ]
  #verify(
    limit: [$tau -> 0$ なら、粒子はほとんど左にいるまま操作を受けるので、$hat(Z)$ は何も変えません。操作をしない場合の $cos^2 2 phi$ も1に近づき、2つの答えは一致します。$phi = pi \/ 2$ では、$tau$ に粒子は右に移りきっています。このとき $hat(Z)$ は全体の符号を変えるだけなので、操作をしてもしなくても、$2 tau$ には左にいます（$cos^2 pi = 1$）。],
    number: [$phi = pi \/ 4$ の状態を、直接追います。操作のあとの状態は $(|"L" chevron.r - ii |"R" chevron.r) \/ sqrt(2)$ です。$hat(U)(tau)$ は $|"L" chevron.r$ を $(|"L" chevron.r + ii |"R" chevron.r) \/ sqrt(2)$ に、$|"R" chevron.r$ を $(|"R" chevron.r + ii |"L" chevron.r) \/ sqrt(2)$ に移すので、$|"L" chevron.r$ の係数は $(1 - ii dot ii) \/ 2 = 1$、$|"R" chevron.r$ の係数は $(ii - ii) \/ 2 = 0$ です。],
  )
  #pitfall[
    #slip([$tau$ で左右に半分ずつなのだから、そこから先は「左から出た粒子」と「右から出た粒子」の平均で、$2 tau$ での左の確率は $1 \/ 2$ だとする], [確率を足してよいのは、$tau$ で実際に左か右かを測ったときです。測っていなければ、係数を足してから2乗します。], [操作をしない場合も $1 \/ 2$ になってしまい、与えられた式の $cos^2 2 phi = 0$ と合いません。])
    #slip([(4) で、位相が1周する $V s \/ ℏ = 2 pi$ を選び、$4.1 times 10^(-13)$~s とする], [1周すると $ee^(-2 pi ii) = 1$ で、係数は何も変わりません。符号を変えるのは半周です。], [この時間だけ持ち上げても、$2 tau$ の確率は操作をしない場合と同じ $cos^2 2 phi$ のままです。])
  ]
  #further[もどる時刻 $2 tau$ は、$Delta$ によりません。だから、$Delta$ が少しずつ違う井戸の組がたくさんあって、行き来がばらばらになっていても、$tau$ で1回だけ全部の符号を変えれば、$2 tau$ にはすべてがそろって左にもどります。この考え方は、第42巻第3節「磁場中のスピン」のような、2つの状態の行き来でも役に立ちます。]
]
