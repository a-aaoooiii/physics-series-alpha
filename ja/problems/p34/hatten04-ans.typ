#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：N = 1000 のときの、かたより 1/m（破線）、ばらつき √(2m/N)（点線）、合わせた √(1/m² + 2m/N)（実線）。単位は %
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.2
  let sy = 0.075
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let bias(m) = 100 / m
  let sc(m) = 100 * calc.sqrt(2 * m / 1000)
  let tot(m) = calc.sqrt(calc.pow(bias(m), 2) + calc.pow(sc(m), 2))
  line((-0.12, 0), (40 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 45 * sy + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((40 * sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m$])
  content((0, 45 * sy + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$D$ に対する割合（%）])
  for k in (10, 20, 30, 40) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (10, 17, 30, 40) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, tot(10) * sy), (10 * sx, tot(10) * sy), stroke: dot)
  line((10 * sx, 0), (10 * sx, tot(10) * sy), stroke: dot)
  curve(m => (m * sx, bias(m) * sy), 2.4, 40, n: 120, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  curve(m => (m * sx, sc(m) * sy), 0.3, 40, n: 120, stroke: (paint: c.green, thickness: 1.2pt, dash: "densely-dotted"))
  curve(m => (m * sx, tot(m) * sy), 2.5, 40, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  circle((10 * sx, tot(10) * sy), radius: 0.07, fill: c.blue, stroke: none)
  content((3.5 * sx, 34 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[合わせた誤差])
  content((30 * sx, 5.4 * sy), anchor: "south", lab(size: 8.5pt, fill: c.red)[かたより])
  content((30 * sx, 21.5 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[ばらつき])
})

#solution([4], level: "hatten", title: [ぼやけた顕微鏡で、粒の歩みを追う], aim: [記録の中の「歩み」と「ぼやけ」を、共分散の違いで分けること。見積もりのかたよりとばらつきをつり合わせて、測り方を選ぶこと。], fuda: "34-3, 34-6, 34-8, 34-9", back: [第3節の独立な和の分散、第6節のガウス分布の積分（$a$ で微分する方法）、第8節の $chevron.l X^2 chevron.r = 2 D t$、第9節の共分散と平均のばらつき])[
  #plan[
    読みの差 $d_i$ を、本当の歩みと、2つの読みのずれに分けて書きます。となりどうしの $d_i$ と $d_(i + 1)$ は、まん中の読みのずれを、逆の符号で1つだけ共有しています。だから、積の平均にはぼやけだけが残ります。

    見積もりのばらつきには $d^2$ の分散、つまりガウス分布の4乗の平均が要ります。(3) では、間隔を広げると、ぼやけによるかたよりは減り、区間の数が減るのでばらつきは増えます。2つの2乗の和を最小にします。
  ]
  #solve[
    #strong[(1)]　$i$ 番目の区間で粒が本当に動いた分を $s_i$、$i$ 番目の読みのずれを $e_i$ とします。$d_i$ は、区間の終わりの読みから、はじめの読みを引いたものです。
    $ d_i = s_i + e_(i + 1) - e_i, quad d_(i + 1) = s_(i + 1) + e_(i + 2) - e_(i + 1) $

    #strong[2乗の平均]　3つの項は独立で、どれも平均0です。掛け合わせた項は期待値が0なので、2乗の項だけが残ります。歩みの分は $chevron.l s_i^2 chevron.r = 2 D Delta t$ です。
    $ chevron.l d_i^2 chevron.r = 2 D Delta t + 2 epsilon^2 $

    #strong[となりの積の平均]　$d_i$ と $d_(i + 1)$ の両方に入っているのは $e_(i + 1)$ だけで、符号は逆です。ほかの組は独立なので、積の期待値は0です。
    $ chevron.l d_i d_(i + 1) chevron.r = -chevron.l e_(i + 1)^2 chevron.r = -epsilon^2 $

    測った値を入れると、$epsilon^2 = 0.10$~μm²、$2 D Delta t = 0.40 - 2 times 0.10 = 0.20$~μm² です。
    $ epsilon = sqrt(0.10) = 0.1 sqrt(10) approx 0.32 "μm", quad D = 0.20 / (2 times 0.10) = 1.0 space "μm"^2"/s" $

    ぼやけを忘れると、2乗の平均の全部を歩みのせいにしてしまいます。$D$ の見積もりは $0.40 \/ (2 times 0.10) = 2.0$~μm²/s で、本当の値の2倍です。

    #kotae[$D = 1.0$~μm²/s、$epsilon approx 0.32$~μm。ぼやけを忘れると、$D$ は2倍になる。]

    #strong[(2)]　ぼやけがなければ $d_i = s_i$ です。$Delta t$ のあいだの歩数は十分多いので、中心極限定理から、$s_i$ は平均0、分散 $v = 2 D Delta t$ のガウス分布とみなせます。

    #strong[4乗の平均]　$d_i^2$ のばらつきには、$chevron.l s^4 chevron.r$ が要ります。$integral_(-infinity)^infinity ee^(-a s^2) dif s = sqrt(pi) a^(-1 \/ 2)$ の両辺を $a$ で2回微分すると、左辺からは $s^4$ が出てきます。
    $ integral_(-infinity)^infinity s^4 ee^(-a s^2) dif s = 3 / 4 sqrt(pi) a^(-5 \/ 2) $
    これを、もとの積分 $sqrt(pi) a^(-1 \/ 2)$ で割ると、期待値になります。$a = 1 \/ (2 v)$ を入れます。
    $ chevron.l s^4 chevron.r = 3 / (4 a^2) = 3 v^2 $

    #strong[見積もりのばらつき]　$s^2$ の分散は、4乗の平均から、2乗の平均の2乗を引いたものです。
    $ chevron.l s^4 chevron.r - chevron.l s^2 chevron.r^2 = 3 v^2 - v^2 = 2 v^2 $
    独立な $N$ 個の平均の標準偏差は、これを $N$ で割って平方根をとった $sqrt(2 \/ N) v$ です。見積もりは $2 Delta t$ で割るだけなので、$D$ に対する割合は $sqrt(2 \/ N)$ です。

    5% にするには $2 \/ N = 0.05^2 = 0.0025$ から、$N = 800$ です。

    #kotae[標準偏差は $D$ の $sqrt(2 \/ N)$ 倍。5% にするには $N = 800$。]

    #strong[(3)]　#strong[かたより]　時間 $m Delta t$ の区間では、歩みの分が $m$ 倍になりますが、ずれは両端の2つだけです。差の2乗の期待値は $2 D m Delta t + 2 epsilon^2$ なので、$2 m Delta t$ で割った見積もり $D_m$ の期待値は
    $ chevron.l D_m chevron.r = D + epsilon^2 / (m Delta t) $
    です。本当の値より、いつも大きいほうへずれています。このずれ（かたより）は、$D$ に対する割合で $epsilon^2 \/ (m D Delta t)$ です。(1) の粒では $epsilon^2 = D Delta t = 0.10$~μm² なので、ちょうど $1 \/ m$ になります。

    #strong[ばらつき]　区間の数は $N \/ m$ 個に減ります。(2) の式の $N$ を $N \/ m$ に置きかえると、標準偏差は、$D$ に対する割合で $sqrt(2 m \/ N)$ です。

    $m$ を大きくすると、歩みの分がぼやけより大きくなるので、かたよりは減ります。そのかわり、使える区間が減るので、ばらつきは増えます。

    #strong[合わせた誤差]　見積もりと本当の値の差を、「期待値からのずれ」と「かたより」に分けます。
    $ D_m - D = (D_m - chevron.l D_m chevron.r) + (chevron.l D_m chevron.r - D) $
    2乗して期待値をとると、かたよりは定数で、期待値からのずれの平均は0なので、掛け合わせた項が消えます。残るのは、ばらつきの2乗とかたよりの2乗の和です。
    $ (chevron.l (D_m - D)^2 chevron.r) / D^2 = 1 / m^2 + (2 m) / N $

    $m$ で微分して0とおくと、いちばん小さくなる $m$ が決まります。
    $ -2 / m^3 + 2 / N = 0, quad m^3 = N $
    $m$ がこれより小さいと微分は負、大きいと正なので、たしかに最小です。$N = 1000$ なら $m = 10$ で、かたよりは 10%、ばらつきは $sqrt(0.02) approx 14$% です。合わせると、次のとおりです（図2）。
    $ sqrt(1 / 100 + 20 / 1000) = sqrt(0.03) = 0.1 sqrt(3) approx 17% $

    #strong[8倍長い記録]　$N = 8000$ なら $m = 20$ です。かたよりは半分になり、合わせた誤差も半分になります。
    $ sqrt(1 / 400 + 40 / 8000) = sqrt(0.0075) = 0.05 sqrt(3) approx 8.7% $
    (2) のように、ぼやけがなければ、8倍の記録で $1 \/ sqrt(8) approx 0.35$ 倍になるはずです。かたよりを減らすために区間をのばさなければならない分だけ、よくなり方が遅くなります。

    #zu([2], fig2, [$N = 1000$ のときの、かたより（破線）、ばらつき（点線）と、2乗して足してから平方根をとった合わせた誤差（実線）。$m = 10$ で、いちばん小さくなる。])

    #kotae[$m$ を大きくすると、かたより $1 \/ m$ は減り、ばらつき $sqrt(2 m \/ N)$ は増える。\ $N = 1000$ では $m = 10$ のときがいちばんよく、誤差は $D$ の約 17%。8倍長い記録では $m = 20$ で、誤差は半分になる。]
  ]
  #verify(
    unit: [$epsilon^2 \/ (m Delta t)$ は μm² ÷ s で、$D$ と同じ単位です。$epsilon^2 \/ (D Delta t)$ には単位がないので、$m$ と比べられます。],
    limit: [粒がまったく動かなければ（$D = 0$）、$chevron.l d_i^2 chevron.r = 2 epsilon^2$ で、となりの積の平均 $-epsilon^2$ の、ちょうど $-2$ 倍になります。ぼやけがなければ（$epsilon = 0$）、となりの積の平均は0です。(1) の記録の比は $-4$ 倍で、0.40 μm² のうち半分が歩み、半分がぼやけです。],
    number: [(3) で $m$ を 10 から少し変えてみます。$m = 5$ では $sqrt(0.04 + 0.01) approx 22$%、$m = 20$ では $sqrt(0.0025 + 0.04) approx 21$% で、どちらも 17% より大きくなります。],
  )
  #pitfall[
    #slip([(1) で、ぼやけの分を1つだけとみて、$chevron.l d_i^2 chevron.r = 2 D Delta t + epsilon^2$ とする], [差をとると、2つの読みのずれが両方とも入ります。符号は逆ですが、独立なので、分散は足し算です。], [$D = 1.5$~μm²/s になります。止まった粒では、$chevron.l d_i^2 chevron.r$ と、となりの積の平均の比が $-1$ 倍になるはずで、上の「極限」の $-2$ 倍と合いません。])
    #slip([(2) で、割合を $1 \/ sqrt(N)$ とする], [$1 \/ sqrt(N)$ になるのは、標準偏差が期待値と同じ大きさの量を平均したときです。ガウス分布の $s^2$ では、標準偏差は期待値の $sqrt(2)$ 倍です。], [5% にする $N$ が 400 になります。4乗の平均 $3 v^2$ を使って $s^2$ の分散を出してみると、$v^2$ ではなく $2 v^2$ であることに気づけます。])
    #slip([(3) で、「ぼやけの影響がなくなるように、$m$ は大きいほどよい」とする], [区間の数が減って、ばらつきが増えることを忘れています。], [$N = 1000$ で $m = 100$ とすると、かたよりは 1% ですが、区間は 10 個しかなく、ばらつきは $sqrt(0.2) approx 45$% です。])
  ]
  #further[
    (1) の方法なら、かたよりはなく、同じ $N = 1000$ の記録で、$D$ のばらつきは約 11% です。ぼやけの性質がわかっていれば、間隔をのばすより、式で引き算するほうが得になります。

    $D$ がわかると、粒が水から受ける抵抗と温度の関係から、分子の世界の大きさを測れます。第36巻第8節「輸送とブラウン運動」で、その関係を導きます。
  ]
]
