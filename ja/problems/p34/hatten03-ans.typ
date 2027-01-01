#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：残りの数の減り方（N = 6 の例）。待ち時間 S6, …, S1 を、期待値 τ/6, …, τ/1 の長さで描く
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.4
  let sy = 0.36
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (2.62 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 6 * sy + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.62 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 6 * sy + 0.46), anchor: "south", lab(size: 8pt, fill: c.sub)[残りの数])
  for k in (1, 2, 3, 4, 5, 6) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  let t = 0.0
  let pts = ((0, 6 * sy),)
  for j in (6, 5, 4, 3, 2, 1) {
    let t2 = t + 1 / j
    pts.push((t2 * sx, j * sy))
    pts.push((t2 * sx, (j - 1) * sy))
    if j <= 3 { content(((t + t2) / 2 * sx, j * sy + 0.07), anchor: "south", lab(size: 8pt, fill: c.blue)[#if j == 1 [$S_1$] else if j == 2 [$S_2$] else [$S_3$]]) }
    t = t2
  }
  line(..pts, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((t * sx, 0), radius: 0.07, fill: c.red, stroke: none)
  content((t * sx, -0.14), anchor: "north", lab(size: 8.5pt, fill: c.red)[$T$])
})

// 図2：極限の確率密度関数 e^{−u}exp(−e^{−u})（実線）と、同じ期待値 0.577・標準偏差 1.283 のガウス分布（破線）。塗った部分は、期待値から2以上離れたところ
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 7.2
  let st = (paint: c.sub, thickness: 0.5pt)
  let g(u) = calc.exp(-u - calc.exp(-u))
  let ga(u) = calc.exp(-calc.pow((u - 0.577) / 1.283, 2) / 2) / (1.283 * calc.sqrt(2 * calc.pi))
  let area(a, b, col) = line((a * sx, 0), ..range(41).map(i => { let u = a + (b - a) * i / 40; (u * sx, g(u) * sy) }), (b * sx, 0), close: true, fill: col, stroke: none)
  area(-2.6, -1.423, c.red-l)
  area(2.577, 5.6, c.orange-l)
  line((-3.4 * sx, 0), (5.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.9 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$])
  for k in (-2, 0, 2, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(u => (u * sx, ga(u) * sy), -3.3, 5.0, n: 120, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  curve(u => (u * sx, g(u) * sy), -2.6, 5.7, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  line((0.577 * sx, 0), (0.577 * sx, g(0.577) * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((0.577 * sx + 0.06, 0.55), anchor: "west", lab(size: 8pt)[期待値])
  content((0.577 * sx + 0.06, 0.2), anchor: "west", lab(size: 8pt)[$0.577$])
  content((1.15 * sx, 0.33 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$ee^(-u) exp(-ee^(-u))$])
  content((-1.55 * sx, 0.19 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[同じ期待値と標準偏差の\ ガウス分布])
  line((-2.5 * sx, 0.075 * sy), (-1.68 * sx, 0.012 * sy), stroke: (paint: c.red, thickness: 0.5pt))
  content((-2.54 * sx, 0.078 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$0.016$])
  line((3.75 * sx, 0.09 * sy), (3.1 * sx, 0.025 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
  content((3.8 * sx, 0.095 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$0.073$])
})

#solution([3], level: "hatten", title: [最後の1個が崩壊するとき], aim: [「年をとらない」という指数分布の性質から、最後の時刻を独立な待ち時間の和に分けること。独立な和でも、少しの項だけが全体を左右すると、ガウス分布にならないと言えるようになること。], fuda: "34-2, 34-3, 34-5, 34-7", back: [第2節の指数分布（10 s 待っても、残りの寿命の分布は変わらない）、第3節の独立な和の分散、第5節の $(1 + x \/ N)^N$ の極限、第7節の中心極限定理の条件。第10巻のパーセバルの等式（$sum 1 \/ j^2 = pi^2 \/ 6$）])[
  #plan[
    最後の1個を、はじめから追いかけることはできません。どれが最後になるかは、崩壊してみないとわからないからです。そこで、残りの数が $N$、$N - 1$、…、1と減っていく段階に分け、段階ごとの待ち時間を足します。

    (3) は見方を変えて、「$T$ が $t$ 以下」を「$N$ 個とも $t$ までに崩壊する」と言いかえます。すると、$T$ の分布が1つの式で書けて、$N$ を大きくした極限がとれます。
  ]
  #solve[
    #strong[(1)]　#strong[残り $j$ 個の段階]　まだ崩壊していない原子核が $j$ 個あるとき、次の1個が崩壊するまでの待ち時間を $S_j$ とします。$S_j > t$ となるのは、$j$ 個のどれもが、これから先の時間 $t$ のうちに崩壊しないときです。

    指数分布では、それまで生き残っていても、残りの寿命の分布は変わりません（年をとりません）。だから、1個が時間 $t$ のうちに崩壊しない確率は、いつから数えても $ee^(-t \/ tau)$ です。$j$ 個は独立なので、確率をかけ合わせます。
    $ P(S_j > t) = (ee^(-t \/ tau))^j = ee^(-j t \/ tau) $
    これは、期待値が $tau \/ j$ の指数分布です。標準偏差も $tau \/ j$ です。

    #strong[独立な和]　1個が崩壊した瞬間から、残りの $j - 1$ 個は、また新しく始まるのと同じです。それまでの待ち時間が長くても短くても、次の待ち時間の分布は変わらないので、$S_N$、$S_(N - 1)$、…、$S_1$ は互いに独立です。最後の1個が崩壊する時刻は、その和です（図1）。
    $ T = S_N + S_(N - 1) + dots.c + S_2 + S_1 $

    #zu([1], fig1, [残りの数の減り方（$N = 6$）。待ち時間を、それぞれの期待値 $tau \/ 6$、$tau \/ 5$、…、$tau$ の長さで描いた。残りが少ないほど、次の崩壊まで長く待つ。])

    期待値は足し算、独立なので分散も足し算です。$N$ が大きいとき、与えられた2つの和を使います。
    $ chevron.l T chevron.r = sum_(j = 1)^N tau / j approx tau (ln N + 0.577), quad sigma_T^2 = sum_(j = 1)^N tau^2 / j^2 approx pi^2 / 6 tau^2 $

    #kotae[期待値は $tau (ln N + 0.577)$、標準偏差は $pi tau \/ sqrt(6) approx 1.283 tau$。]

    #strong[(2)]　$ln 10^20 = 20 times 2.303 = 46.06$ なので
    $ chevron.l T chevron.r = 8.0 times (46.06 + 0.577) approx 373 "日", quad sigma_T = 8.0 times 1.283 approx 10 "日" $
    です。$N$ を 100 倍にすると、期待値は $tau ln 100 = 8.0 times 4.606 approx 37$~日だけのびます。標準偏差の式には $N$ が残っていないので、ばらつきは変わりません。

    #strong[小さくならない理由]　$1 \/ sqrt(N)$ に比例して小さくなるのは、$N$ 個の寿命を#emph[平均]したときのばらつきです。平均では、どの1個も同じ $1 \/ N$ ずつの重みです。

    $T$ は、平均ではなく、最後まで残った数個の寿命で決まります。原子核がたくさん残っているあいだは、次々に崩壊が起こるので、待ち時間 $S_j$ は短く、ばらつき $tau \/ j$ もごく小さくなります。ばらつきのほとんどは、残りが数個になってから生まれるので、はじめの数 $N$ には関係しません。

    #kotae[期待値は約 373 日、標準偏差は約 10 日。$N$ を 100 倍にすると、期待値は約 37 日のび、標準偏差は変わらない。\ $T$ のばらつきは、残りが数個になってからの待ち時間で決まり、はじめの数によらないから。]

    #strong[(3)]　#strong[$T$ の分布]　$T <= t$ となるのは、$N$ 個とも時刻 $t$ までに崩壊するときです。1個が $t$ までに崩壊する確率は $1 - ee^(-t \/ tau)$ で、互いに独立なので
    $ P(T <= t) = (1 - ee^(-t \/ tau))^N $
    です。これを $U$ の分布に直します。$U <= u$ は、$T$ が $tau (ln N + u)$ 以下であることと同じです。そこで、$t$ にこの値を入れると、$ee^(-t \/ tau)$ は $ee^(-ln N) ee^(-u)$、つまり $ee^(-u) \/ N$ になります。
    $ P(U <= u) = (1 - ee^(-u) / N)^N -> exp(-ee^(-u)) $
    $u$ を決めておくと $ee^(-u)$ は定数なので、$(1 + x \/ N)^N -> ee^x$ で $x = -ee^(-u)$ としました。

    確率密度関数は、これを $u$ で微分したものです。$-ee^(-u)$ の微分は $ee^(-u)$ なので
    $ p(u) = ee^(-u) exp(-ee^(-u)) $
    です（図2）。$ln p = -u - ee^(-u)$ の微分 $-1 + ee^(-u)$ は $u = 0$ で0になるので、山の頂上は $u = 0$ です。いっぽう、期待値は (1) から $chevron.l U chevron.r = chevron.l T chevron.r \/ tau - ln N = 0.577$ で、山の頂上より右にあります。

    #strong[早い確率と遅い確率]　$T$ が期待値より $2 tau$ 以上早いのは、$u <= 0.577 - 2 = -1.423$ のときです。
    $ exp(-ee^(1.423)) approx ee^(-4.15) approx 0.016 $
    $2 tau$ 以上遅いのは、$u >= 0.577 + 2 = 2.577$ のときです。
    $ 1 - exp(-ee^(-2.577)) approx 1 - ee^(-0.076) approx 0.073 $
    遅いほうが 4.6 倍も起こりやすく、左右対称ではありません。ガウス分布なら、2つの確率は等しくなります。

    #zu([2], fig2, [$N$ が大きいときの $U$ の確率密度関数（実線）。破線は、期待値と標準偏差が同じガウス分布。塗った部分は、期待値から2以上離れたところで、右のほうがずっと広い。])

    #strong[ガウス分布に近づかない理由]　(1) から、$T$ は独立で、分散が有限な $N$ 個の待ち時間の和です。それでも中心極限定理が使えないのは、待ち時間の分布がどれも同じではなく、少しの項だけが全体を左右するからです。分散 $tau^2 \/ j^2$ の合計 $1.645 tau^2$ のうち、最後の1個を待つ $S_1$ だけで
    $ 1 / 1.645 approx 0.61 $
    を占めます。最後の3個までの $S_3$、$S_2$、$S_1$ を合わせると
    $ (1 \/ 9 + 1 \/ 4 + 1) / 1.645 = 1.361 / 1.645 approx 0.83 $
    です。$N$ を増やしても、足されるのは分散のごく小さい項ばかりで、この割合は変わりません。$S_1$ は、右に長くすそを引く指数分布です。その形が、いつまでも和に残ります。

    #kotae[$ee^(-u) exp(-ee^(-u))$ に近づく。$2 tau$ 以上早い確率は 0.016、$2 tau$ 以上遅い確率は 0.073。\ 最後の1個を待つ時間だけで分散の 61%、最後の3個で 83% を占め、$N$ を増やしても、その左右非対称な形が消えないから。]
  ]
  #verify(
    unit: [$ln N + 0.577$ も $pi \/ sqrt(6)$ も単位のない数なので、期待値も標準偏差も、単位は $tau$ と同じ時間です。],
    limit: [和のままの式 $sum_(j = 1)^N tau \/ j$ で $N = 1$ とすると、期待値も標準偏差も $tau$ です。1個だけの寿命の分布（指数分布）に戻ります。],
    number: [$N = 2$ で、分布から直接確かめます。$P(T <= t) = (1 - ee^(-t \/ tau))^2$ を微分すると、確率密度関数は $(2 \/ tau) ee^(-t \/ tau) - (2 \/ tau) ee^(-2 t \/ tau)$ です。$t$ をかけて積分すると、1つめの項は $2 tau$、2つめの項は $tau \/ 2$ なので、期待値は $3 tau \/ 2$ で、$tau (1 + 1 \/ 2)$ と一致します。],
  )
  #pitfall[
    #slip([残りの数の期待値 $N ee^(-t \/ tau)$ が1になる時刻 $tau ln N$ を、$T$ の期待値とする], [残りの期待値が1でも、本当の残りは0個のことも、2個や3個のこともあります。$tau ln N$ は、最後の崩壊がいちばん起こりやすい時刻（$u = 0$）です。], [(2) では約 368 日となり、近い値なので気づきにくい誤りです。$N = 1$ とすると0になり、1個の平均寿命 $tau$ と合いません。])
    #slip([(1) で、標準偏差をそのまま足して、$sigma_T = sum tau \/ j$ とする], [独立な和で足し算になるのは、標準偏差ではなく分散です。], [標準偏差が期待値と等しくなり、(2) では 373 日にもなります。図2の山の幅とまったく合いません。])
    #slip([(3) で、$u = -2$ と $u = 2$ を比べて、左右対称でないと言う], [期待値は $u = 0$ ではなく、$u = 0.577$ です。問われているのは、期待値からのずれです。], [確率は 0.0006 と 0.127 になります。結論は同じなので、答えの向きからは気づけません。$u$ と $T$ の関係に戻って、期待値の位置を確かめます。])
  ]
  #further[
    最初の1個が崩壊する時刻は $S_N$ で、期待値は $tau \/ N$ です。最初は一瞬、最後は $tau ln N$ ほど後です。$N = 10^20$ でも、最後は半減期（$tau ln 2$）で数えて 66 回ぶんほどしかかかりません。

    $exp(-ee^(-u))$ の形は、寿命だけでなく、「たくさんの独立な量のうち、いちばん大きいもの」の分布として、いろいろな場面に現れます。もとの分布のすそが指数関数のように減るときは、同じようにずらすと、この形に近づきます。
  ]
]
