#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：⟨σ⟩ = m0 tanh(N m0 μB/(k_BT))。T = 300 K、m0 = 0.90。横は B（T）。N = 10³（青の破線）、10⁴（橙）、10⁶（緑）。
// N m0 μ/(k_BT) = 2.014 × (N/1000)（1/T）
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.9, 1.5)
  let st = (paint: c.sub, thickness: 0.5pt)
  let s(b, n) = 0.9 * calc.tanh(2.0138 * n * b)
  line((-2.2 * sx, 0), (2.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15 * sy), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.34 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$B$（T）])
  content((0, 1.23 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$chevron.l sigma chevron.r$])
  for k in (-2, -1, 1, 2) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (v, a, x, t) in ((0.9, "east", -0.12, [$m_0$]), (-0.9, "west", 0.12, [$-m_0$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((x, v * sy), anchor: a, lab(size: 8pt, fill: c.sub, t))
  }
  fplot(b => s(b, 1), -2.1, 2.1, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  fplot(b => s(b, 10), -2.1, 2.1, sx: sx, sy: sy, n: 420, stroke: 1.2pt + c.orange)
  line((-2.1 * sx, -0.9 * sy), (0, -0.9 * sy), (0, 0.9 * sy), (2.1 * sx, 0.9 * sy), stroke: 1.3pt + c.green)
  // 凡例
  for (k, stk, t) in (
    (0, (paint: c.blue, thickness: 1.2pt, dash: "dashed"), [$N = 10^3$]),
    (1, 1.2pt + c.orange, [$N = 10^4$]),
    (2, 1.3pt + c.green, [$N = 10^6$]),
  ) {
    let y = -0.62 - 0.36 * k
    line((1.0 * sx, y), (1.3 * sx, y), stroke: stk)
    content((1.36 * sx, y), anchor: "west", lab(size: 8pt, t))
  }
})

#solution([6], level: "kihon", title: [極限の順序を、1つの式で見る], aim: [粒の大きさ $N$ と磁場 $h$ の積だけで谷の選ばれ方が決まることを式にし、自発磁化の定義で極限の順序によって結果が変わるわけを、グラフと数で確かめること。], fuda: "37-6, 37-2", back: [第6節の極限の順序と山を越える時間、第2節の向きの平均 $tanh$])[
  #plan[粒全体を、エネルギーの違う2つの状態をとる1つの要素とみます。すると、磁気モーメント1個のときと同じ計算になります。(2) の2つの極限は、$tanh$ の中の $N h$ が、大きくなるか0になるかの違いです。(3) では、この式が「十分に長い時間の平均」であることを、最後に思い出します。]
  #solve[
    #strong[(1)]　2つの谷は、磁場がなければ対等です。磁場をかけると、エネルギーは $+m_0$ の谷で $-N m_0 h$、$-m_0$ の谷で $+N m_0 h$ になるので、ボルツマン因子の比は
    $ p_+ / p_- = ee^(N m_0 h \/ (k_upright(B) T)) / ee^(-N m_0 h \/ (k_upright(B) T)) = ee^(2 N m_0 h \/ (k_upright(B) T)) $
    です。$y = N m_0 h \/ (k_upright(B) T)$ とおくと、2つの谷の値に確率の重みをつけた平均は、次のようになります。
    $ chevron.l sigma chevron.r = (m_0 ee^y - m_0 ee^(-y)) / (ee^y + ee^(-y)) = m_0 tanh y $

    $h = mu B$ なので、$y = (N mu m_0) B \/ (k_upright(B) T)$ です。磁気モーメント1個の式の $mu$ が、$N mu m_0$ に置きかわった形です。粒全体が、大きさ $N mu m_0$ の1個の磁気モーメントのように、上か下かを向きます。
    #kotae[確率の比は $ee^(2 N m_0 h \/ (k_upright(B) T))$ で、$chevron.l sigma chevron.r = m_0 tanh (N m_0 h \/ (k_upright(B) T))$。\ 粒は、大きさ $N mu m_0$ の1個の磁気モーメントとしてふるまう。]

    #strong[(2)]　$h > 0$ のまま先に $N -> infinity$ とすると、$y -> infinity$ で $tanh y -> 1$ です。$chevron.l sigma chevron.r = m_0$ となり、これは $h$ によらないので、そのあとで $h -> +0$ としても $m_0$ のままです。

    先に $h -> +0$ とすると、$y -> 0$ で $chevron.l sigma chevron.r = 0$ です。これは $N$ によらないので、そのあとで $N -> infinity$ としても0です。

    グラフは、どの $N$ でも原点を通り、離れたところで $plus.minus m_0$ に近づきます（図1）。$N$ が大きいほど、原点のまわりの傾き $N m_0^2 \/ (k_upright(B) T)$ が急になり、$N -> infinity$ では、$h = 0$ で $-m_0$ から $+m_0$ へとぶ階段になります。

    先に $h -> +0$ とするのは、なめらかな曲線の上を原点まで歩くことで、0に着きます。先に $N -> infinity$ とするのは、階段の上の段を右から原点へ近づくことで、$m_0$ に着きます。
    #kotae[先に $N -> infinity$ なら $m_0$、先に $h -> +0$ なら0。\ $N$ が大きいほど原点で切り立ち、$N -> infinity$ で階段になるから。]

    #strong[(3)]　99% になるのは、確率の比が $ee^(2 y) = 99$、つまり $y = (ln 99) \/ 2 = 2.30$ のときです。$y = N m_0 mu B \/ (k_upright(B) T)$ を $B$ について解くと
    $ B = (2.30 k_upright(B) T) / (N m_0 mu) = (2.30 times 1.381 times 10^(-23) times 300) / (N times 0.90 times 9.27 times 10^(-24)) "T" approx (1.14 times 10^3) / N "T" $
    です。$N = 1.0 times 10^18$ なら約 $1.1 times 10^(-15)$~T で足りますが、$N = 1.0 times 10^3$ では約 1.1 T も要ります。地球の磁場 $5 times 10^(-5)$~T がちょうどこの値になるのは
    $ N = (1.14 times 10^3) / (5 times 10^(-5)) approx 2 times 10^7 $
    のときです。1辺に 280 個ほど並んだ粒で、これより大きければ、地球の磁場で十分です。

    けれども、この式の平均は、2つの谷を何度も行き来するほど長い時間でとったものです。谷のあいだには山があり、その高さは粒が大きいほど高くなります。1回移るまでの時間は、山の高さを $k_upright(B) T$ で割った数の、指数関数で長くなります。

    机の上の磁石ほど大きいと、この時間は宇宙の年齢よりずっと長く、観測しているあいだは、はじめの谷にとどまったままです。

    弱い磁場でも一方の谷が選ばれるというのは、「山を越えられるほど待てば、そちらにいることが多い」という意味です。すぐにそちらへ移る、という意味ではありません。
    #kotae[$N = 1.0 times 10^18$ で約 $1.1 times 10^(-15)$~T、$N = 1.0 times 10^3$ で約 1.1 T。地球の磁場では $N approx 2 times 10^7$。\ 大きな磁石では、山を越えて反対の谷へ移るのに、とてつもなく長い時間がかかるから。]
  ]
  #zu([1], fig-k06a, [粒の磁化の平均（300 K、$m_0 = 0.90$）。横は、$h$ に比例する $B = h \/ mu$。$N = 10^3$（青の破線）、$10^4$（橙）、$10^6$（緑。この目盛りでは階段に見える）。])
  #verify(
    unit: [$N$ と $m_0$ には単位がなく、$h$ と $k_upright(B) T$ はどちらもエネルギーなので、$y$ には単位がありません。(3) の $B$ は、J を A·m² で割ったもので、T になります。],
    limit: [$N = 1$、$m_0 = 1$ とすると $chevron.l sigma chevron.r = tanh (h \/ (k_upright(B) T))$ で、互いに影響しない磁気モーメント1個の式に戻ります。],
    number: [99% のとき、平均は $0.99 m_0 - 0.01 m_0 = 0.98 m_0$ です。(1) の式でも $tanh 2.30 = (99 - 1) \/ (99 + 1) = 0.98$ で、一致します。],
  )
  #pitfall[
    #slip([確率の比を $ee^(N m_0 h \/ (k_upright(B) T))$ とする], [エネルギーの差は、$-N m_0 h$ と $+N m_0 h$ のあいだの $2 N m_0 h$ です。], [(3) の磁場が2倍の $2.3 times 10^(-15)$~T になります。この比から平均を作ると $m_0 tanh (y \/ 2)$ で、$N = 1$、$m_0 = 1$ のときに、磁気モーメント1個の $tanh$ に戻りません。])
    #slip([先に $h -> 0$ とすると0なのだから、磁場のない磁石に磁化はないと考える], [0になるのは、谷を何度も行き来する時間で平均したときです。], [(3) で見たように、大きな磁石は、観測のあいだ一方の谷にとどまります。そのあいだの磁化を表すのは、先に $N -> infinity$ とした $m_0$ のほうです。])
  ]
  #further[磁場が弱いと $chevron.l sigma chevron.r approx N m_0^2 h \/ (k_upright(B) T)$ です。$N = 1.0 times 10^3$、$m_0 = 0.90$ の粒では、磁気モーメントがばらばらのときの 810 倍も応答します。粒が小さければ、山は低く、室温でも谷のあいだを行き来できます。すると、磁場がなければ磁化は0で、磁場をかけるとよくそろう、応答の大きな常磁性のようにふるまいます。]
]
