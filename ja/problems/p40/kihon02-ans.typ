#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：B と C の確率密度（1/L を単位）。横は x/L。まんなかの3分の1を灰色で塗る
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (7.2, 0.62)
  let a = calc.sqrt(5 / 8)
  let b = calc.sqrt(3 / 8)
  let dens(s, sg) = 2 * calc.pow(a * calc.sin(calc.pi * s) + sg * b * calc.sin(3 * calc.pi * s), 2)
  rect((sx / 3, 0), (2 * sx / 3, 4.25 * sy), fill: c.gray-l, stroke: none)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 4.55 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.62 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$|psi|^2$（単位 $1 \/ L$）])
  for (k, t) in ((0, [$0$]), (1 / 3, [$L \/ 3$]), (2 / 3, [$2 L \/ 3$]), (1, [$L$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for k in (2, 4) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(s => dens(s, 1), 0, 1, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(s => dens(s, -1), 0, 1, sx: sx, sy: sy, n: 180, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((0.13 * sx, 2.45 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[B])
  content((0.87 * sx, 2.45 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[B])
  content((0.585 * sx, 3.55 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[C])
})

#solution([2], level: "kihon", title: [期待値は同じ、でも違う状態], aim: [「平均が同じ」「確率が同じ」「状態が同じ」を区別し、どの測定なら2つの状態を見分けられるかを判断すること。], fuda: "40-2, 38-7", back: [第2節の測定の公理、第38巻第7節の無限井戸の固有関数])[
  #plan[エネルギーを測ったときに出る値と確率は、固有関数の係数の2乗だけで決まります。B と C は係数の符号しか違わないので、エネルギーでは区別がつきません。位置の確率は $|psi|^2$ の積分なので、$phi_1$ と $phi_3$ をかけた項が残り、そこに符号が現れます。(4) では、2つの項の位相が、違う速さで回ることを使います。]
  #solve[
    #strong[(1)]　A は $phi_2$ そのものなので、いつも $E_2 = 4 E_1$ が出ます。期待値は $4 E_1$、標準偏差は0です。B では、$E_1$ が確率 $5 \/ 8$、$E_3 = 9 E_1$ が確率 $3 \/ 8$ で出るので
    $ chevron.l E chevron.r = 5 / 8 E_1 + 3 / 8 dot 9 E_1 = 32 / 8 E_1 = 4 E_1 $
    です。標準偏差の2乗は、平均からのずれの2乗を、確率で重みをつけて平均したものです。
    $ sigma_E^2 = 5 / 8 (E_1 - 4 E_1)^2 + 3 / 8 (9 E_1 - 4 E_1)^2 = (45 + 75) / 8 E_1^2 = 15 E_1^2 $
    C も、係数の2乗は B と同じなので、同じ値になります。

    B で出るのは $E_1$ と $9 E_1$ だけです。$4 E_1$ は、たくさんの粒子で平均した値で、1個の粒子を測って出る値ではありません。
    #kotae[期待値はどれも $4 E_1$。標準偏差は A が0、B と C が $sqrt(15) E_1 approx 3.9 E_1$。\ B の粒子で $4 E_1$ が出ることはない。]

    #strong[(2)]　A の粒子なら、必ず $4 E_1$ が出ます。B と C には $phi_2$ の成分がない（どちらも $phi_2$ と直交する）ので、$4 E_1$ が出る確率は0です。だから、1回測って $4 E_1$ が出れば A、$E_1$ か $9 E_1$ が出れば A ではない、と確実に言えます。

    一方、B と C では、出る値も確率も同じです（$E_1$ が $5 \/ 8$、$9 E_1$ が $3 \/ 8$）。エネルギーの測定からわかるのは $|c_n|^2$ だけで、係数の符号は消えています。いくら個数を増やしても、2つの集まりの記録は同じ割合になるので、見分けられません。
    #kotae[$4 E_1$ が出る確率は A で1、B と C で0だから、1回で A かどうかがわかる。\ B と C は、出る値の確率 $|c_n|^2$ がすべて同じなので、何個測っても見分けられない。]

    #strong[(3)]　B と C の確率密度を、複号（上が B、下が C）でまとめて展開します。
    $ |psi|^2 = 5 / 8 phi_1^2 + 3 / 8 phi_3^2 plus.minus 2 sqrt(5 / 8 dot 3 / 8) thin phi_1 phi_3 $
    最後の項の係数は、$2 sqrt(15) \/ 8 = sqrt(15) \/ 4$ です。まんなかの3分の1で積分すると
    $ P = 5 / 8 (1 / 3 + sqrt(3) / (2 pi)) + 3 / 8 dot 1 / 3 minus.plus sqrt(15) / 4 dot (3 sqrt(3)) / (4 pi) approx 0.506 minus.plus 0.400 $
    です（複号は、やはり上が B、下が C）。$integral phi_1 phi_3 dif x$ が負なので、B では減り、C では増えます。確率は、B が 0.11、C が 0.91 です（図1）。

    取り出した1個が B である確率も C である確率も $1 \/ 2$ です。B なら、まんなか以外に見つかったときに当たり、C なら、まんなかに見つかったときに当たります。
    $ 1 / 2 (1 - 0.105) + 1 / 2 times 0.906 approx 0.90 $
    #zu([1], fig-k02, [B（青の実線）と C（橙の破線）の確率密度。灰色はまんなかの3分の1。])
    #kotae[まんなかに見つかる確率は、B が 0.11、C が 0.91。当たる確率は 0.90。]

    #strong[(4)]　時間 $t$ がたつと、$phi_n$ の項には $ee^(-ii E_n t \/ ℏ)$ がかかります。共通の因子 $ee^(-ii E_1 t \/ ℏ)$ をくくり出すと
    $ psi(x, t) = ee^(-ii E_1 t \/ ℏ) (sqrt(5 / 8) phi_1 + ee^(-ii (E_3 - E_1) t \/ ℏ) sqrt(3 / 8) phi_3) $
    です。前の因子は全体の位相なので、区別しません。かっこの中が C になるのは、$phi_3$ の前の因子が $-1$ になるとき、つまり $(E_3 - E_1) t \/ ℏ = pi$ のときです。$E_3 - E_1 = 8 E_1$ なので、最初の時刻は $t = pi ℏ \/ (8 E_1)$ です。

    エネルギーの期待値も、標準偏差も、出る値の確率も、B と C で同じでした。それでも、まんなかに見つかる確率は 0.11 と 0.91 で、まるで違います。しかも、B は放っておくだけで C に変わるので、位相の差は、書き方だけの違いではなく、時間とともに実際に進む量です。重ね合わせの中の位相の差は、$phi_1$ と $phi_3$ の干渉が現れる量（ここでは位置）を測ると、確率の違いとして現れます。
    #kotae[$t = pi ℏ \/ (8 E_1)$。\ エネルギーの確率は同じでも、位置の確率に違いが出るので、位相の差は測れる違い。]
  ]
  #verify(
    limit: [もし重みが $phi_1$ だけ（$1$ と $0$）なら、B と C は同じ $phi_1$ になり、まんなかに見つかる確率はどちらも $1 \/ 3 + sqrt(3) \/ (2 pi) approx 0.61$ です。違いが出るのは、2つの項がどちらもあるときだけです。],
    number: [図1で、$x = L \/ 2$ の値を確かめます。$phi_1$ は $sqrt(2 \/ L)$、$phi_3$ は $-sqrt(2 \/ L)$ なので、B では $(2 \/ L) (sqrt(5 \/ 8) - sqrt(3 \/ 8))^2 approx 0.06 \/ L$、C では $(2 \/ L) (sqrt(5 \/ 8) + sqrt(3 \/ 8))^2 approx 3.94 \/ L$ です。まんなかで、B は打ち消し合い、C は強め合っています。],
  )
  #pitfall[
    #slip([(3) で、確率を足して $(5 \/ 8) times 0.609 + (3 \/ 8) times 0.333 approx 0.51$ とする], [足すのは波動関数で、そのあとで2乗します。確率を足してよいのは、エネルギーを先に測って $phi_1$ か $phi_3$ のどちらかに決まったあとです。], [B も C も 0.51 になり、「B と C の違いが見えます」という問題文と合いません。])
    #slip([(4) で、$phi_3$ の位相 $E_3 t \/ ℏ$ だけを見て、$t = pi ℏ \/ (9 E_1)$ とする], [そのあいだに $phi_1$ の位相も $pi \/ 9$ だけ進んでいます。状態を決めるのは、2つの位相の差です。], [この時刻の位相の差は $8 pi \/ 9$ で、まだ $pi$ になっていません。])
  ]
  #further[放っておいた B で、まんなかに見つかる確率は $0.506 - 0.400 cos (8 E_1 t \/ ℏ)$ と変わり、0.11 と 0.91 のあいだを往復します。このあいだ、エネルギーを測ったときの確率は、ずっと $5 \/ 8$ と $3 \/ 8$ のままです。]
]
