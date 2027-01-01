#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：k_n² L²（縦は π² を単位）を α の関数として描く。横は α/π
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy, top) = (3.1, 0.47, 10.0)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (2 * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, top * sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$alpha$])
  content((0, top * sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$k_n^2 L^2$])
  for (a, t) in ((0.5, [$pi \/ 2$]), (1, [$pi$]), (1.5, [$3 pi \/ 2$]), (2, [$2 pi$])) {
    line((a * sx, -0.06), (a * sx, 0.06), stroke: st)
    content((a * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((1, [$pi^2$]), (4, [$4 pi^2$]), (9, [$9 pi^2$])) {
    line((0, k * sy), (2 * sx, k * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  fplot(a => a * a, 0, 2, sx: sx, sy: sy, n: 80, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(a => (a - 2) * (a - 2), 0, 2, sx: sx, sy: sy, n: 80, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  fplot(a => (a + 2) * (a + 2), 0, calc.sqrt(top) - 2, sx: sx, sy: sy, n: 60, stroke: (paint: c.green, thickness: 1.4pt, dash: "dash-dotted"))
  circle((sx, sy), radius: 0.075, fill: c.ink, stroke: none)
  circle((0, 4 * sy), radius: 0.075, fill: c.ink, stroke: none)
  content((1.72 * sx, 2.7 * sy), anchor: "west", lab(fill: c.blue)[$n = 0$])
  content((0.42 * sx, 3.35 * sy), anchor: "west", lab(fill: c.orange)[$n = -1$])
  content((0.72 * sx, 6.9 * sy), anchor: "west", lab(fill: c.green)[$n = 1$])
})

#solution([2], level: "kihon", title: [1周すると位相がずれる条件], aim: [端の項が消える例と残る例を比べ、演算子がエルミートかどうかは、端の条件とセットで決まるとわかること。], fuda: "27-2, 2-7", back: [第2節の、端の項をまとめた式と固有関数の直交性])[
  #plan[端の項には、右端の値と左端の値の差が入っています。端の条件で、右端の値を左端の値で書き直すと、残る数が見えます。内積の左の関数は共役になるので、$ee^(ii alpha)$ は $ee^(-ii alpha)$ に変わります。(2)(3) は、$ee^(ii k x)$ を端の条件に入れて、$ee^(ii k L)$ の値を決めます。]
  #solve[
    #strong[(1)]　端の条件で $g'(L) = ee^(ii alpha) g'(0)$ です。$f$ の条件は、両辺の共役をとると $overline(f(L)) = ee^(-ii alpha) overline(f(0))$ です（$alpha$ は実数）。かけると、位相が打ち消し合います。
    $ overline(f(L)) thin g'(L) = ee^(-ii alpha) ee^(ii alpha) thin overline(f(0)) thin g'(0) = overline(f(0)) thin g'(0) $
    $overline(f)' g$ も、同じ理由で、右端の値と左端の値が等しくなります。右端の値から左端の値を引いた端の項は0で、$chevron.l f, -g'' chevron.r = chevron.l -f'', g chevron.r$ です。
    #kotae[位相 $ee^(-ii alpha)$ と $ee^(ii alpha)$ が打ち消し合い、端の項は0。だからエルミート演算子。]

    #strong[(2)]　$y = ee^(ii k x)$ なら $-y'' = k^2 y$ なので、固有値は $k^2$ です。$y(L) = ee^(ii alpha) y(0)$ から $ee^(ii k L) = ee^(ii alpha)$ で、位相は $2 pi$ の整数倍だけ違ってもよいので
    $ k_n = (2 pi n + alpha) / L, quad k_n^2 = ((2 pi n + alpha) / L)^2 quad (n = 0, plus.minus 1, plus.minus 2, dots) $
    です。このとき $y'(L) = ii k ee^(ii k L) = ee^(ii alpha) y'(0)$ で、傾きの条件も満たします。

    グラフは、$n = 0$ が $alpha^2$、$n = 1$ が $(alpha + 2 pi)^2$、$n = -1$ が $(alpha - 2 pi)^2$ です。どれも同じ放物線を、横へ $2 pi$ ずつずらしたものです（図1）。

    #zu([1], fig-k02, [$k_n^2 L^2$ を $alpha$ の関数として描いた。黒丸は、2つの固有値が重なるところ。$n = 1$ の線は、図の上で切ってある（$alpha = 2 pi$ で $16 pi^2$ になる）。])

    違う $n$ と $n'$ で固有値が重なるのは、$k_n$ と $k_(n')$ が、大きさが同じで符号だけ違うときです。
    $ 2 pi n + alpha = -(2 pi n' + alpha) quad "より" quad alpha = -pi (n + n') $
    $0 <= alpha < 2 pi$ に入るのは、$n + n' = 0$ の $alpha = 0$ と、$n + n' = -1$ の $alpha = pi$ だけです。$alpha = 0$ では $n$ と $-n$（$n != 0$）が、$alpha = pi$ では $n$ と $-n - 1$ が重なります。図1 の黒丸は、$alpha = 0$ の $n = plus.minus 1$（どちらも $4 pi^2$）と、$alpha = pi$ の $n = 0$ と $-1$（どちらも $pi^2$）です。

    それ以外の $alpha$ では、違う $n$ の固有値はすべて違います。(1) でエルミート演算子だとわかっているので、違う固有値の固有関数は直交する、という定理がそのまま使えます。
    #kotae[$k_n = (2 pi n + alpha) \/ L$、固有値は $k_n^2$。グラフは図1。重なるのは $alpha = 0$ と $pi$ だけ。\ ほかの $alpha$ では固有値がすべて違い、エルミート演算子の定理だけで直交が言える。]

    #strong[(3)]　端の条件に出てくる2は実数なので、共役をとっても2のままです。右端の値はどちらの積でも $2 times 2 = 4$ 倍になり、次のようになります。
    $ -[overline(f) g' - overline(f)' g]_0^L = -(4 - 1) (overline(f(0)) thin g'(0) - overline(f'(0)) thin g(0)) $
    たとえば、$f(0) = 1$、$f'(0) = 0$、$g(0) = 0$、$g'(0) = 1$ の関数を選ぶと $-3$ で、0になりません。

    $ee^(ii k x)$ を端の条件に入れると、$ee^(ii k L) = 2$ です。$k$ が実数なら左辺の大きさは1なので、$k$ は実数ではありません。$2 = ee^(ln 2)$ と書き、$2 pi$ の整数倍の違いも入れます。
    $ ii k L = ln 2 + 2 pi ii n quad "より" quad k L = 2 pi n - ii ln 2 $
    2乗すると、次の値になります。
    $ k^2 L^2 = 4 pi^2 n^2 - (ln 2)^2 - 4 pi ii thin n ln 2 $
    $n = 0$ では実数の $-(ln 2)^2$ ですが、$n != 0$ では虚部が残り、実数ではありません。

    (1) と (3) で、演算子は同じ $-upright(d)^2 \/ upright(d) x^2$ で、違うのは端の条件です。$ee^(ii alpha)$ は大きさが1なので、共役と打ち消し合って端の項が消えました。2では端の項が残り、固有値が実数だという保証がなくなります。エルミートかどうかは、演算子と端の条件のセットで決まります。
    #kotae[$k^2 L^2 = 4 pi^2 n^2 - (ln 2)^2 - 4 pi ii n ln 2$ で、$n != 0$ では実数でない。\ 端の条件が変わって端の項が残り、エルミートでなくなったから。]
  ]
  #verify(
    limit: [$alpha = 0$ とすると、固有値は $(2 pi n \/ L)^2$ で、周期の条件の結果に戻ります。このときは $n$ と $-n$ が重なり、図1 の左端で、$n = plus.minus 1$ が同じ点から始まることと合います。],
    other: [(2) の直交を直接計算すると、$overline(ee^(ii k_n x)) thin ee^(ii k_(n') x) = ee^(2 pi ii (n' - n) x \/ L)$ で、$alpha$ が消えます。$n' != n$ なら積分は0です。重なる $alpha$ でも直交しますが、それは定理からは出ず、計算してわかることです。],
  )
  #pitfall[
    #slip([(1) で共役を忘れ、端の項に $ee^(2 ii alpha) - 1$ が残るとする], [内積の左の関数は共役になるので、端の条件の位相も $ee^(-ii alpha)$ に変わります。], [$alpha = pi \/ 2$ では $-2$ が残り、固有値 $k_n^2$ が実数であることと合いません。$alpha = pi$ では $ee^(2 ii alpha) = 1$ なので、たまたま正しい結論になります。])
    #slip([(3) でも、固有関数は直交すると思う], [エルミートでないので、定理は使えません。], [積 $overline(ee^(ii k_n x)) thin ee^(ii k_(n') x)$ には $4^(x \/ L)$ が残り、積分は $3 L \/ (ln 4 + 2 pi ii (n' - n))$ で、0になりません。])
  ]
  #further[原子が間隔 $L$ で規則正しく並んだ結晶の中では、電子の波は、間隔 $L$ だけ進むごとに、ちょうどこの条件で位相がずれます。$alpha$ をなめらかに動かしたときの固有値の曲線（図1 のような図）が、そこでは主役になります（第53巻第2節「ブロッホの定理」）。]
]
