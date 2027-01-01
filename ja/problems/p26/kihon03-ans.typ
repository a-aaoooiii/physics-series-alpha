#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：x = ℓ（青の実線）と x = 2ℓ（赤の破線）の温度。横軸 s = t/t0、縦軸 u ÷ (A0/ℓ)。u = exp(−m²/(2s))/√(2πs)（m = 1, 2）
#let k03-u(m, s) = calc.exp(-m * m / (2 * s)) / calc.sqrt(2 * calc.pi * s)
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 14
  xy-axes(x0: 0, x1: 10, y0: 0, y1: 0.26, sx: sx, sy: sy, xt: (1, 4, 9), yt: (0.1, 0.2), xl: [$t \/ t_0$], yl: [$u div (A_0 \/ ell)$])
  let ds = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  line((1 * sx, 0), (1 * sx, k03-u(1, 1) * sy), stroke: ds)
  line((4 * sx, 0), (4 * sx, k03-u(2, 4) * sy), stroke: ds)
  fplot(s => k03-u(1, s), 0.03, 10, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(s => k03-u(2, s), 0.1, 10, sx: sx, sy: sy, n: 200, stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  circle((1 * sx, k03-u(1, 1) * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((4 * sx, k03-u(2, 4) * sy), radius: 0.06, fill: c.red, stroke: none)
  content((1 * sx + 0.12, k03-u(1, 1) * sy + 0.08), anchor: "south-west", lab(fill: c.blue)[$x = ell$：最高 0.242])
  content((4 * sx + 0.12, k03-u(2, 4) * sy - 0.34), anchor: "north-west", lab(fill: c.red)[$x = 2 ell$：最高 0.121])
})

#solution([3], level: "kihon", title: [離れた点がいちばん熱くなるのはいつか], aim: [熱核を、場所を止めて時刻の関数として見て、最高になる時刻と距離の関係を読むこと。], fuda: "26-3", back: [第3節の熱核と、その幅 $sqrt(2 D t)$])[
  #plan[$x$ を止めると、$u$ は $t$ だけの関数です。$t$ のべきと指数関数の積なので、そのまま微分するより、$ln u$ を微分するほうが短く済みます。$ln u$ が最大になる時刻は、$u$ が最大になる時刻と同じです。(2) は、1本描けば、もう1本は横と縦をのばすだけで描けます。]
  #solve[
    #strong[(1)]　両辺の対数をとります。
    $ ln u = ln A_0 / sqrt(4 pi D) - 1 / 2 ln t - x^2 / (4 D t) $
    $x$ を止めて $t$ で微分すると
    $ (partial) / (partial t) ln u = -1 / (2 t) + x^2 / (4 D t^2) = (x^2 - 2 D t) / (4 D t^2) $
    です。$t < x^2 \/ (2 D)$ では正で、温度は上がります。$t > x^2 \/ (2 D)$ では負で、温度は下がります。したがって、最高になる時刻は $t_upright(m) = x^2 \/ (2 D)$ です。このとき熱の山の幅は $sqrt(2 D t_upright(m)) = x$ で、ちょうど $x$ に届いたところです。

    最高の温度は、この時刻を $u$ に入れて求めます。$4 D t_upright(m) = 2 x^2$ なので、分母は $sqrt(2 pi) x$、指数は $-x^2 \/ (2 x^2) = -1 \/ 2$ です。
    $ u_upright(m) = (A_0 ee^(-1 \/ 2)) / (sqrt(2 pi) x) approx 0.607 / 2.507 dot A_0 / x approx 0.242 A_0 / x $
    #kotae[$t_upright(m) = x^2 \/ (2 D)$、$u_upright(m) = A_0 ee^(-1 \/ 2) \/ (sqrt(2 pi) x) approx 0.242 A_0 \/ x$。\ このとき熱の山の幅は $x$ の1倍（ちょうど $x$ に等しい）。]

    #strong[(2)]　$x = ell$ では、最高は $t = t_0$ で $0.242 A_0 \/ ell$ です。$x = 2 ell$ では、(1) の式で $x$ を2倍にするので、時刻は4倍の $4 t_0$、高さは半分の $0.121 A_0 \/ ell$ です。

    曲線の途中も調べます。$t = s t_0$ とおくと $4 D t = 2 s ell^2$ なので、2つの点の温度は
    $ x = ell : quad u = A_0 / ell dot ee^(-1 \/ (2 s)) / sqrt(2 pi s), quad quad x = 2 ell : quad u = A_0 / ell dot ee^(-2 \/ s) / sqrt(2 pi s) $
    です。はじめは指数関数のために、どちらもほとんど0です。時間がたつと指数関数は1に近づき、2本の曲線は、同じ $1 \/ sqrt(2 pi s)$ に近づきながらゆっくり下がります。指数の大きさから、$x = 2 ell$ の温度はいつも $x = ell$ の温度より低く、2本は交わりません（図1）。
    #kotae[図1。$x = 2 ell$ の点は、$x = ell$ の点の4倍の時刻に最高になり、高さは半分。]

    #zu([1], fig-k03, [$x = ell$（青の実線）と $x = 2 ell$（赤の破線）の温度。縦の点線は、最高になる時刻 $t_0$ と $4 t_0$。青の曲線を、横に4倍、縦に半分にすると、赤の曲線になる。])

    #strong[(3)]　$t_upright(m) = x^2 \/ (2 D)$ を $D$ について解き、$x = 0.020$~m、$t_upright(m) = 10$~s を入れます。
    $ D = x^2 / (2 t_upright(m)) = (0.020 "m")^2 / (2 times 10 "s") = 2.0 times 10^(-5) space "m"^2"/s" $
    $u$ は $A_0$ に比例します。熱の量を2倍にすると、どの時刻の温度も2倍になりますが、グラフが縦にのびるだけで、最高になる時刻は動きません。だから、要る数は、熱した点からの距離と、最高になった時刻の2つだけです。温度計は、いつ最高になったかがわかれば足りるので、熱の量も、温度の正しい値も知らずに $D$ が求められます。
    #kotae[$D = 2.0 times 10^(-5)$~m²/s。熱の量は温度を同じ割合で変えるだけで、最高になる時刻を変えないから。]
  ]
  #verify(
    unit: [$x^2 \/ (2 D)$ の単位は $"m"^2 div ("m"^2"/s") = "s"$ です。$A_0 \/ x$ は K·m ÷ m で K です。],
    limit: [$x -> 0$ では $t_upright(m) -> 0$ です。熱を与えた点そのものは、はじめがいちばん熱く、あとは冷えるだけなので、合っています。],
    number: [$x = ell$ で、$t = t_0 \/ 2$ と $t = 2 t_0$ の温度は、それぞれ $0.208 A_0 \/ ell$、$0.220 A_0 \/ ell$ です。どちらも $0.242 A_0 \/ ell$ より小さく、$t_0$ が最高であることと合います。],
  )
  #pitfall[
    #slip([$t_upright(m)$ を「熱が届く時刻」と読み、それまでは温度が変わらないとする], [拡散には、届く先端がありません。温度は $t > 0$ のどの時刻でも正で、最高になるまでなめらかに上がり続けます。], [$t = t_0 \/ 4$ を入れると、$x = ell$ の点は $0.108 A_0 \/ ell$ で、もう最高の約45%まで上がっています。])
    #slip([距離が2倍なら、最高になる時刻も2倍とする], [熱が広がる距離は $t$ ではなく $sqrt(t)$ に比例するので、2倍の距離には4倍の時間がかかります。], [$x = 2 ell$ の点の $t = 2 t_0$ の温度は $0.104 A_0 \/ ell$ です。$t = 4 t_0$ では $0.121 A_0 \/ ell$ なので、$2 t_0$ ではまだ上がっている途中です。])
  ]
  #further[棒ではなく、大きなかたまりの中の1点を熱すると、熱は3つの向きに広がり、温度は $t^(-3 \/ 2) ee^(-r^2 \/ (4 D t))$ に比例します。同じ計算で、距離 $r$ の点が最高になるのは $t = r^2 \/ (6 D)$ です。横へも逃げるので、棒の3分の1の時間で上がり終わります。]
]
