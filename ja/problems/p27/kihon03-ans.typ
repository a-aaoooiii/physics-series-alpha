#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// J₀ を級数で計算する（x は 5.6 まで。25項で足りる）
#let k03-j0(x) = {
  let q = -x * x / 4
  let t = 1.0
  let s = 1.0
  for k in range(1, 26) {
    t = t * q / (k * k)
    s += t
  }
  s
}
// 図1：(0, 2) のモードの断面 J₀(5.520 r/a)。横は中心からの位置（a を単位）
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.4, 2.1)
  let st = (paint: c.sub, thickness: 0.5pt)
  let (n0, v0) = (2.405 / 5.520, 3.832 / 5.520)
  line((-sx - 0.35, 0), (sx + 0.45, 0), stroke: st)
  // ふち
  for s in (-1, 1) {
    rect((s * sx - 0.07, -0.16), (s * sx + 0.07, 0.16), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  }
  content((-sx, 0.22), anchor: "south", lab(size: 8pt, fill: c.sub)[ふち])
  content((sx, 0.22), anchor: "south", lab(size: 8pt, fill: c.sub)[ふち])
  curve(x => (x * sx, k03-j0(5.52008 * calc.abs(x)) * sy), -1, 1, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  line((0, 0), (0, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((0.12, 0.45 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[中心 $1$])
  for s in (-1, 1) {
    circle((s * n0 * sx, 0), radius: 0.075, fill: c.orange, stroke: none)
    line((s * v0 * sx, 0), (s * v0 * sx, -0.403 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle((s * v0 * sx, -0.403 * sy), radius: 0.065, fill: c.ink, stroke: none)
  }
  content((n0 * sx + 0.06, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$r \/ a = 0.436$])
  content((-n0 * sx - 0.06, 0.12), anchor: "south-east", lab(size: 8pt, fill: c.orange)[動かない円])
  content((v0 * sx, -0.403 * sy - 0.1), anchor: "north", lab(size: 8pt)[谷 $r \/ a = 0.694$、高さ $-0.403$])
  content((-v0 * sx, -0.403 * sy - 0.1), anchor: "north", lab(size: 8pt)[谷])
})

#solution([3], level: "kihon", title: [零点は互いちがいに並ぶ], aim: [微分の関係式を使って、2つの関数の零点の並びを、値を計算せずに決めること。], fuda: "27-3", back: [第3節の、ベッセル関数の微分の関係式と、円い膜のモード])[
  #plan[$J_0$ と $x J_1$ は、微分すると、おたがいの零点をもつ関数になります。だから、ロルの定理を2つの関数のそれぞれに使えます。(2) では、「少なくとも1つある」を両方の向きから使って、順番を1つずつ決めていきます。]
  #solve[
    #strong[(1)]　$J_0$ のとなりあう零点を $a < b$ とします。$J_0 (a) = J_0 (b) = 0$ なので、ロルの定理から、$a < x < b$ に $J'_0 (x) = 0$ となる点があります。$J'_0 = -J_1$ なので、そこは $J_1$ の零点です。

    次に、$x J_1$ のとなりあう零点を $a < b$（$a >= 0$）とします。同じように、$a < x < b$ に $(x J_1)' = x J_0 = 0$ となる点があります。この点では $x > a >= 0$ なので $x != 0$ で、$J_0 = 0$ です。
    #kotae[ロルの定理を $J_0$ に使うと $J_1$ の零点が、$x J_1$ に使うと $J_0$ の零点が、あいだに少なくとも1つある。]

    #strong[(2)]　$x J_1$ の零点は、小さい順に $0, alpha_(1 1), alpha_(1 2), dots$ です。左から順に決めていきます。

    まず、$0$ と $alpha_(1 1)$ のあいだに $J_0$ の零点があります。いちばん小さい零点はそれ以下なので、$alpha_(0 1) < alpha_(1 1)$ です。

    次に、$alpha_(0 1)$ と $alpha_(0 2)$ のあいだに $J_1$ の零点があります。いちばん小さい零点はそれ以下なので、$alpha_(1 1) < alpha_(0 2)$ です。

    その次は、$alpha_(1 1)$ と $alpha_(1 2)$ のあいだにある $J_0$ の零点を見ます。これは $alpha_(1 1)$ より大きいので、$alpha_(0 1)$ ではありません。だから $alpha_(0 2)$ 以上で、$alpha_(0 2) < alpha_(1 2)$ です。

    あとは同じことのくり返しです。$alpha_(0 2)$ と $alpha_(0 3)$ のあいだにある $J_1$ の零点は、$alpha_(1 1)$ より大きいので $alpha_(1 2)$ 以上で、$alpha_(1 2) < alpha_(0 3)$ です。1つ進むごとに、すでに並べ終えた零点は候補から外れ、次の零点の順番が決まります。
    #kotae[(1) を $x J_1$ と $J_0$ に交互に使うと、$alpha_(0 1) < alpha_(1 1) < alpha_(0 2) < alpha_(1 2) < alpha_(0 3) < dots$ と、左から順に決まる。]

    #strong[(3)]　$t = 0$ の形は $J_0 (5.520 r \/ a)$ です。中心の高さは $J_0 (0) = 1$、ふちは0です。

    動かない円は、途中の零点 $5.520 r \/ a = 2.405$ のところで、$r \/ a = 2.405 \/ 5.520 approx 0.436$ です。

    山や谷では、傾き $-J_1$ が0です。だから、谷は $5.520 r \/ a = 3.832$ となる $r \/ a approx 0.694$ のところです。その高さは $J_0 (3.832) = -0.403$ で、中心の高さの約 0.4 倍の深さです。形は図1 のようになります。

    #zu([1], fig-k03, [モード $(0, 2)$ の、中心を通る断面。横は中心からの位置で、縦は中心の高さを1とした。])

    $0 < r < a$ では、$J_0$ の中身は0から $alpha_(0 2)$ まで動きます。山や谷になるのは $J_1$ の零点のところだけです。(2) から $alpha_(1 1) < alpha_(0 2) < alpha_(1 2)$ なので、この範囲に入る $J_1$ の零点は $alpha_(1 1)$ だけです。だから、谷は1か所（膜の上では1つの円）で、ほかに山や谷はありません。
    #kotae[動かない円は $r \/ a = 0.436$、谷は $r \/ a = 0.694$ で高さ $-0.403$（図1）。\ $0 < x < alpha_(0 2)$ にある $J_1$ の零点は $alpha_(1 1)$ だけなので、ほかに山や谷はない。]
  ]
  #verify(
    limit: [$x$ が大きいところでは、2つの関数は次の形に近づきます。
      $ J_0 approx sqrt(2 / (pi x)) cos(x - pi / 4), quad J_1 approx sqrt(2 / (pi x)) sin(x - pi / 4) $
      $cos$ と $sin$ の零点は互いちがいに並ぶので、遠くでも (2) と合います。],
    number: [与えられた値で比べると $2.405 < 3.832 < 5.520$ です。本編の表にある $alpha_(1 2) = 7.016$ も、5.520 より大きく、(2) のとおりです。],
  )
  #pitfall[
    #slip([$x J_1$ の零点に $x = 0$ を入れ忘れる], [$x > 0$ の零点だけでは、$alpha_(1 1)$ より手前のことが何も言えません。], [並びが $alpha_(1 1)$ から始まる可能性が残り、(2) のはじめの $alpha_(0 1) < alpha_(1 1)$ を示せません。])
    #slip([谷を、動かない円とふちのちょうどまん中 $r \/ a = 0.718$ に描く], [谷の両側の形は、左右対称ではありません。谷は、傾き $-J_1$ が0になるところです。], [まん中での高さは $-0.399$ で、$-0.403$ とほとんど同じなので、高さでは気づけません。中身が 3.832 でなく 3.963 になっていることで気づけます。])
  ]
  #further[零点が互いちがいに並ぶのは、$J_0$ と $J_1$ だけではありません。$(x^nu J_nu)' = x^nu J_(nu - 1)$ と、$(x^(-nu) J_nu)' = -x^(-nu) J_(nu + 1)$ を使うと、となりあう次数の $J_nu$ と $J_(nu + 1)$ でも、同じ手順で示せます。]
]
