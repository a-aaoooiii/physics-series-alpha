#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：e^(−t) cos bt のグラフと面積（a = 1。左 b = 0.2、右 b = 10）
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.98, 1.65)
  let T = 4.6
  let panel(b, n, cap) = {
    let f(t) = calc.exp(-t) * calc.cos(b * t * 1rad)
    let ts = range(n + 1).map(i => T * i / n)
    line((0, 0), ..ts.map(t => (t * sx, calc.max(f(t), 0) * sy)), (T * sx, 0), close: true, fill: c.blue.lighten(72%), stroke: none)
    line((0, 0), ..ts.map(t => (t * sx, calc.min(f(t), 0) * sy)), (T * sx, 0), close: true, fill: c.orange.lighten(55%), stroke: none)
    xy-axes(x1: T, y0: -0.75, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [])
    for k in (1, 2, 3, 4) {
      line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
      content((k * sx, -0.78 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
    line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
    // つつむ曲線 ±e^(−t)
    for g in (1, -1) { fplot(t => g * calc.exp(-t), 0, T, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
    line(..ts.map(t => (t * sx, f(t) * sy)), stroke: (paint: c.blue, thickness: 1.1pt))
    content((2.9 * sx, 0.85 * sy), lab(cap))
  }
  panel(0.2, 100, [$b = 0.2$])
  group({
    translate((6.4, 0))
    panel(10, 460, [$b = 10$])
  })
})

#solution([8], level: "kihon", title: [部分積分2回か、割り算1回か], aim: [複素指数関数の微分を積分に使い、三角関数の入った積分を複素数の割り算に直すこと。答えの両端のふるまいを、面積で説明すること。], fuda: "2-7, 1-6", back: [第7節の複素指数関数の微分と、第1巻の部分積分])[
  #plan[(1) では、どちらも $ee^(-a t)$ を積分する側にとると、$cos$ から $sin$ が、$sin$ から $cos$ が出てきて、$I$ と $J$ の関係が2本できます。(2) では、$ee^(lambda t)$ の実部が $ee^(-a t) cos b t$、虚部が $ee^(-a t) sin b t$ であることに注目します。複素数のまま1回積分すれば、$I$ と $J$ が実部と虚部として同時に出ます。]
  #solve[
    #strong[(1)]　部分積分 $integral_0^X F' G dif t = [F G]_0^X - integral_0^X F G' dif t$ で、$F' = ee^(-a t)$、$F = -ee^(-a t) \/ a$ とします。$G = cos b t$ なら $G' = -b sin b t$ なので
    $ integral_0^X ee^(-a t) cos b t dif t = [-(ee^(-a t) cos b t) / a]_0^X - b / a integral_0^X ee^(-a t) sin b t dif t $
    です。境界の項は $1 \/ a - ee^(-a X) cos b X \/ a$ です。$abs(cos b X) <= 1$ で $ee^(-a X) -> 0$ なので、$X -> infinity$ で $1 \/ a$ に近づきます。したがって $I = 1 \/ a - (b \/ a) J$ です。

    $G = sin b t$ なら $G' = b cos b t$ なので
    $ integral_0^X ee^(-a t) sin b t dif t = [-(ee^(-a t) sin b t) / a]_0^X + b / a integral_0^X ee^(-a t) cos b t dif t $
    です。境界の項は、$t = 0$ では $sin 0 = 0$、$t = X$ では $X -> infinity$ で0に近づくので、残りません。したがって $J = (b \/ a) I$ です。

    2つ目の式を1つ目に入れると $I = 1 \/ a - (b^2 \/ a^2) I$ です。$I$ を左辺に集め、両辺に $a^2$ をかけると、$(a^2 + b^2) I = a$ となります。
    $ I = a / (a^2 + b^2) $
    #kotae[$I = 1 \/ a - (b \/ a) J$、$J = (b \/ a) I$ から、$I = a \/ (a^2 + b^2)$。]

    #strong[(2)]　$(ee^(lambda t))' = lambda ee^(lambda t)$ の両辺を $lambda$ で割ると、$(ee^(lambda t) \/ lambda)' = ee^(lambda t)$ です。複素数の値の関数の微分も積分も、実部と虚部を別々に行うと決めたので、基本定理がそのまま使えます。
    $ integral_0^X ee^(lambda t) dif t = [ee^(lambda t) / lambda]_0^X = (ee^(lambda X) - 1) / lambda $

    $ee^(lambda X)$ の絶対値は $abs(ee^(-a X) ee^(ii b X)) = ee^(-a X)$ で、$X -> infinity$ で0に近づきます。絶対値が0に近づけば、複素数そのものも0に近づくので、積分は $-1 \/ lambda = 1 \/ (a - ii b)$ に近づきます。

    分母の共役 $a + ii b$ を分子と分母にかけて、実部と虚部に分けます。
    $ 1 / (a - ii b) = (a + ii b) / ((a - ii b)(a + ii b)) = a / (a^2 + b^2) + ii b / (a^2 + b^2) $
    $ee^(lambda t) = ee^(-a t) cos b t + ii ee^(-a t) sin b t$ なので、実部が $I$、虚部が $J$ です。実部は (1) の結果と一致します。虚部も、(1) の $J = (b \/ a) I$ と合っています。
    #kotae[積分は $(ee^(lambda X) - 1) \/ lambda$ で、$X -> infinity$ で $1 \/ (a - ii b)$ に近づく。\ 実部から $I = a \/ (a^2 + b^2)$、虚部から $J = b \/ (a^2 + b^2)$。]

    #strong[(3)]　$I = a \/ (a^2 + b^2)$ から、$b -> 0$ では $I -> 1 \/ a$、$b -> infinity$ では $I -> 0$ です。

    $b$ がとても小さいと、$ee^(-a t)$ がほとんどなくなるまでのあいだ、$cos b t$ はほとんど1のままです（図1の左）。グラフは $ee^(-a t)$ とほとんど重なるので、面積は $integral_0^infinity ee^(-a t) dif t = 1 \/ a$ に近づきます。

    $b$ がとても大きいと、グラフは細かく上下に振れます（図1の右）。$cos b t$ の1周期、つまり幅 $2 pi \/ b$ ずつに区切ると、1周期のあいだに $ee^(-a t)$ はほとんど変わりません。$cos b t$ の1周期では、横軸の上の面積と下の面積が等しいので、どの1周期でも、上と下がほとんど打ち消し合います。$b$ が大きいほど1周期が短く、打ち消し合いが完全に近づくので、合計は0に近づきます。
    #kotae[$b -> 0$ で $1 \/ a$（$cos b t$ がほぼ1のままで、$ee^(-a t)$ の面積になる）。\ $b -> infinity$ で0（どの1周期でも、正と負の面積が打ち消し合う）。]

    #zu([1], fig-k08a, [$ee^(-a t) cos b t$ のグラフ（$a = 1$）。破線は $plus.minus ee^(-t)$。左は面積が約 0.96 で、$1 \/ a = 1$ に近い。右は正の面積（青）と負の面積（橙）が打ち消し合い、合計は約 0.01 しかない。])
  ]
  #verify(
    unit: [$t$ の単位を s とすると、指数 $a t$ と角 $b t$ は単位のない数なので、$a$ と $b$ の単位は 1/s です。$a \/ (a^2 + b^2)$ の単位は $(1\/"s") \/ (1\/"s"^2) = "s"$ で、単位のない関数を時間で積分した $I$ の単位と合います。],
    number: [$a = b = 1$ とすると $I = J = 1 \/ 2$ です。(1) の1本目の式に入れると、$1 \/ a - (b \/ a) J = 1 - 1 \/ 2 = 1 \/ 2$ で、たしかに成り立ちます。],
    other-label: [上限],
    other: [$abs(cos b t) <= 1$ なので、$abs(I)$ は $integral_0^infinity ee^(-a t) dif t = 1 \/ a$ をこえないはずです。$a^2 + b^2 > a^2$ なので $a \/ (a^2 + b^2) < 1 \/ a$ で、どの $b$ でもこの上限の中に入っています。],
  )
  #pitfall[
    #slip([$G = cos b t$ の導関数の負の符号を落として、$I = 1 \/ a + (b \/ a) J$ とする], [負の符号は、$G'$ と $F$ と部分積分のマイナスの、合わせて3つです。], [$J = (b \/ a) I$ と合わせると $I = a \/ (a^2 - b^2)$ となり、$a = b$ で限りなく大きくなります。$I$ は $1 \/ a$ をこえないはずなので、気づけます。])
    #slip([$1 \/ (a - ii b)$ の実部を、分母の実部だけを見て $1 \/ a$ とする], [実部と虚部に分けられるのは、分母を実数に直したあとです。], [$1 \/ a$ は、$b$ を大きくしても0に近づかず、(3) の面積の考えと合いません。])
  ]
  #further[$t ee^(lambda t)$ の積分も、部分積分1回で $1 \/ lambda^2$ とわかります。その実部から
    $ integral_0^infinity t ee^(-a t) cos b t dif t = (a^2 - b^2) / (a^2 + b^2)^2 $
    です。時刻とともに変わる量に、$ee^(ii b t)$ のような回る数をかけて積分することは、第10巻第5節「フーリエ変換」の中心になる計算です。]
]
