#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：|sin x|（青）、もとの sin x（灰の破線）、平均 2/π と n = 2 の成分までの和（橙）
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.45, 1.5)
  let PI = calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-PI * sx - 0.3, 0), (PI * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((PI * sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(x => calc.sin(x), -PI, PI, sx: sx, sy: sy, n: 120, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  line((-PI * sx, 2 / PI * sy), (PI * sx, 2 / PI * sy), stroke: (paint: c.green, thickness: 0.8pt, dash: "dotted"))
  fplot(x => calc.abs(calc.sin(x)), -PI, PI, sx: sx, sy: sy, n: 240, stroke: (paint: c.blue, thickness: 1.5pt))
  fplot(x => 2 / PI - 4 / (3 * PI) * calc.cos(2 * x), -PI, PI, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.1pt))
  for (k, t, dy, an) in ((-PI, [$-pi$], -0.12, "north-east"), (PI, [$pi$], -0.12, "north"), (0.0, [$0$], -0.12, "north-west")) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx + if k == 0.0 { 0.05 } else { 0 }, dy), anchor: an, lab(size: 8pt, fill: c.sub, t))
  }
  content((PI * sx + 0.12, 2 / PI * sy), anchor: "west", lab(size: 8pt, fill: c.green)[平均 $2 \/ pi$])
  content((-PI / 2 * sx, 1.08 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$|sin x|$])
  content((-PI / 2 * sx, -1.04 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$sin x$])
  content((PI / 2 * sx, 1.12 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[$n = 2$ まで])
})

#solution([2], level: "kihon", title: [マイナスの側を裏返した波], aim: [積分を始める前に、偶奇と周期から0になる係数を見抜くこと。残った成分の番号の意味を、波の形から読むこと。], fuda: "10-1, 10-2", back: [第1節の周期関数、第2節のフーリエ級数と偶関数・奇関数])[
  #plan[$f$ は偶関数なので、$sin$ の成分は残りません。さらに、$f$ は $pi$ だけずらしても変わらないのに、奇数番目の $cos n x$ は符号が変わります。だから、奇数番目の成分は含まれようがありません。残りは、$0 < x < pi$ で $|sin x| = sin x$ であることと、与えられた積を和に直す式で積分します。]
  #solve[
    #strong[(1)]　$|sin(-x)| = |sin x|$ なので、$f$ は偶関数です。$sin n x$ は奇関数なので、積 $f(x) sin n x$ は奇関数で、$-pi$ から $pi$ までの積分は0です。だから、どの $n$ でも $b_n = 0$ です。

    次に、$f(x + pi) = f(x)$ を使います。$cos n(x + pi) = (-1)^n cos n x$ なので、$n$ が奇数なら
    $ f(x + pi) cos n(x + pi) = -f(x) cos n x $
    です。積 $f(x) cos n x$ は、$x$ が $pi$ 進むと符号だけが変わります。$-pi < x < 0$ の部分の積分と $0 < x < pi$ の部分の積分が打ち消し合うので、奇数の $n$ で $a_n = 0$ です。
    #kotae[すべての $b_n$ と、奇数の $n$ の $a_n$。]

    #strong[(2)]　$f(x) cos n x$ は偶関数なので、$0$ から $pi$ までの積分の2倍です。$0 < x < pi$ では $|sin x| = sin x$ なので、与えられた式で和に直すと
    $ a_n = 2 / pi integral_0^pi sin x cos n x dif x = 1 / pi integral_0^pi [sin(n + 1) x - sin(n - 1) x] dif x $
    です。$n$ は偶数なので、$n + 1$ も $n - 1$ も奇数です。奇数の $l$ について、$cos l pi = -1$ から
    $ integral_0^pi sin l x dif x = [-(cos l x) / l]_0^pi = (1 - cos l pi) / l = 2 / l $
    です。この式は $l = -1$ でも成り立つので、$n = 0$ のときにも使えます。したがって
    $ a_n = 1 / pi (2 / (n + 1) - 2 / (n - 1)) = 2 / pi dot ((n - 1) - (n + 1)) / ((n + 1)(n - 1)) = -4 / (pi (n^2 - 1)) $
    です。$n = 0$ とおくと $a_0 = 4 \/ pi$ なので、定数の項は $a_0 \/ 2 = 2 \/ pi$ です。$n = 2 m$（$m = 1, 2, dots$）と書くと、フーリエ級数は
    $ |sin x| = 2 / pi - 4 / pi sum_(m = 1)^infinity (cos 2 m x) / (4 m^2 - 1) $
    です。$f$ はどこでも連続で、角のところを除いてなめらかなので、この式はすべての $x$ で成り立ちます。
    #kotae[$a_0 \/ 2 = 2 \/ pi$、$a_(2 m) = -4 \/ (pi (4 m^2 - 1))$。\ $|sin x| = 2 \/ pi - (4 \/ pi)(cos 2 x \/ 3 + cos 4 x \/ 15 + cos 6 x \/ 35 + dots.c)$。]

    #strong[(3)]　$x = 0$ では、左辺は $|sin 0| = 0$、右辺の $cos$ はすべて1です。
    $ 0 = 2 / pi - 4 / pi sum_(m = 1)^infinity 1 / (4 m^2 - 1) quad "より" quad sum_(m = 1)^infinity 1 / (4 m^2 - 1) = 2 / pi times pi / 4 = 1 / 2 $

    部分分数を使うと、$m = 1$ から $M$ までの和は、となりどうしが打ち消し合って、はじめと終わりだけが残ります。
    $ 1 / 2 [(1 - 1 / 3) + (1 / 3 - 1 / 5) + dots.c + (1 / (2 M - 1) - 1 / (2 M + 1))] = 1 / 2 (1 - 1 / (2 M + 1)) $
    $M$ を限りなく大きくすると $1 \/ (2 M + 1)$ は0に近づくので、和は $1 \/ 2$ で、級数から求めた値と一致します。
    #kotae[どちらの方法でも $1 \/ 2$。]

    #strong[(4)]　$sin x$ は、1周期 $2 pi$ のあいだに、山が1つと谷が1つです。谷を裏返すと山になるので、$f$ では、同じ形の山が $pi$ ごとに、1周期 $2 pi$ に2つ並びます（図1）。くり返しの長さが半分になったので、含まれるのは、$pi$ ごとにくり返す成分、つまり偶数番目の成分だけです。その中でいちばん番号の小さいものが、$2 pi$ のあいだに2回振動する $n = 2$ です。

    また、$sin x$ では山と谷が打ち消し合って平均が0でしたが、$f$ は負の値をとらず、打ち消す相手がないので、0でない平均が現れます。

    $n = 2$ の成分は $-(4 \/ 3 pi) cos 2 x$ で、振れ幅は $4 \/ (3 pi)$ です。平均の値 $2 \/ pi$ で割ると、$2 \/ 3$ になります。
    #kotae[同じ形の山が $pi$ ごとに並び、くり返しの長さが半分になるから。$n = 2$ の振れ幅は、平均の値の $2 \/ 3$ 倍。]

    #zu([1], fig-k02a, [$|sin x|$（青）と、もとの $sin x$（灰色の破線）。平均の値 $2 \/ pi$（緑の点線）に $n = 2$ の成分を足すだけで（橙）、2つの山の並び方がほぼ表せる。])
  ]
  #verify(
    number: [$x = pi \/ 2$ では $f = 1$、$cos 2 m x = (-1)^m$ です。$pi approx 3.14$ として、級数を $m = 3$ まで足すと
      $ 2 / pi + 4 / pi (1 / 3 - 1 / 15 + 1 / 35) approx 0.637 + 1.274 times 0.295 approx 1.01 $
      で、1に近い値です。],
    other: [定数の項は、$f$ の平均のはずです。$sin x$ の1つの山の面積は2で、幅は $pi$ なので、平均は $2 \/ pi approx 0.64$ です。0と1のあいだにあり、(2) と一致します。],
  )
  #pitfall[
    #slip([定数の項を $a_0 = 4 \/ pi$ のまま書く], [級数の定数の項は $a_0 \/ 2$ です。], [$4 \/ pi approx 1.27$ は、$f$ の最大の値1をこえています。平均が最大の値をこえることはないので、気づけます。$x = 0$ でも、和が $1 \/ 2$ でなく1になり、(3) の部分分数の結果と合いません。])
    #slip([絶対値をはずしたまま、$-pi$ から $pi$ まで $sin x cos n x$ を積分する], [$-pi < x < 0$ では $|sin x| = -sin x$ です。], [$sin x cos n x$ は奇関数なので、$a_n$ がすべて0になります。0でない関数の係数が全部0になるのは、おかしいとわかります。])
  ]
  #further[コンセントの電圧のように向きが1秒に50回往復する電圧を、負のときだけ向きを裏返して使うと、電圧の平均は最大の値の $2 \/ pi$ 倍になり、残ったゆれは 100 Hz の成分から始まります。もとの 50 Hz の成分は、どこにも残っていません。]
]
