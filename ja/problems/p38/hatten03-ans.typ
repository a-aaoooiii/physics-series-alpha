#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// τ = k_B T/E₁。C/k_B を、エネルギー固有値の和（n = 1〜60）から計算する
#let heat(tau) = {
  let z = 0.0
  let e1 = 0.0
  let e2 = 0.0
  for n in range(1, 61) {
    let q = n * n
    let w = calc.exp(-(q - 1) / tau)
    z += w
    e1 += q * w
    e2 += q * q * w
  }
  let m = e1 / z
  (e2 / z - m * m) / (tau * tau)
}

// 図1：C/k_B のグラフ。横は τ。青＝和から計算した値、緑の破線＝低温の式、橙の破線＝高温の式、灰＝1/2
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.86
  let sy = 4.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (10.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 0.76 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_upright(B) T \/ E_1$])
  content((0, 0.76 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$C \/ k_upright(B)$])
  for k in (2, 4, 6, 8, 10) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 0.5 * sy), (10.2 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((-0.12, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  fplot(u => 9 / (u * u) * calc.exp(-3 / u), 0.12, 2.0, sx: sx, sy: sy, n: 90, stroke: (paint: c.green, thickness: 1.0pt, dash: "dashed"))
  fplot(u => 0.5 + 0.25 / calc.sqrt(calc.pi * u), 0.55, 10, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(heat, 0.12, 10, sx: sx, sy: sy, n: 130, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((2.86 * sx, 0.5625 * sy), radius: 0.055, fill: c.blue, stroke: none)
  line((2.86 * sx, 0.545 * sy), (3.3 * sx, 0.40 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((3.3 * sx, 0.39 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[山：$k_upright(B) T approx 2.9 E_1$ で約 $0.56$])
  content((0.85 * sx, 0.15 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[低温の式])
  content((1.35 * sx, 0.695 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[高温の式])
})

// 図2：τ = 100 での確率密度 P(x)·L。固有関数の和（n = 1〜40）から計算した値
#let dens(u) = {
  let z = 0.0
  let p = 0.0
  for n in range(1, 41) {
    let w = calc.exp(-n * n / 100)
    z += w
    p += w * 2 * calc.pow(calc.sin(n * calc.pi * u), 2)
  }
  p / z
}
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 7.6
  let sy = 1.7
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0), (0, 1.4 * sy), stroke: (paint: c.ink, thickness: 1.6pt))
  line((sx, 0), (sx, 1.4 * sy), stroke: (paint: c.ink, thickness: 1.6pt))
  content((0, 1.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[確率密度])
  line((0, sy), (sx, sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$1 \/ L$])
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
  fplot(dens, 0, 1, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.4pt))
  let b = 0.0318
  line((b * sx, 0), (b * sx, 0.632 * sy), stroke: (paint: c.green, thickness: 0.8pt, dash: "dotted"))
  line((b * sx + 0.03, 0.35 * sy), (0.1 * sx, 0.35 * sy), stroke: (paint: c.green, thickness: 0.5pt))
  content((0.105 * sx, 0.35 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$x = ℏ \/ sqrt(2 m k_upright(B) T)$])
})

#solution([3], level: "hatten", title: [温めた箱：古典の答えは、どこから現れるか], aim: [とびとびのエネルギーの和を、低温と高温で計算し分け、古典物理の答えに近づくようすと、残るちがいを取り出すこと。], fuda: "38-1, 38-2, 38-7, 36-2", back: [第7節の無限井戸のエネルギーと固有関数、第1節の低温で熱容量が下がること、第2節の確率密度、第36巻の分配関数とエネルギーの平均])[
  #plan[
    確率の分母（分配関数）を温度で微分して $chevron.l E chevron.r$ を、もう1回微分して $C$ を出します。低温では下の2つの状態だけで足り、高温では和を積分に直します。使ってよい近似は $-infinity$ から $infinity$ までの和で、いまの和は $n >= 1$ です。半分にして $n = 0$ の分を引く、この小さな引き算が、古典物理からのずれを決めます。

    粒子は、重ね合わせではなく、どれか1つの定常状態にいます。だから (2) では、$abs(phi_n)^2$ を確率で平均します。
  ]
  #solve[
    #strong[(1)]　単位のない温度を $tau = k_upright(B) T \/ E_1$ とおきます。$n$ 番目の状態の重みは $ee^(-n^2 \/ tau)$ で、その和を $Z = sum_(n = 1)^infinity ee^(-n^2 \/ tau)$ とします。

    #strong[低温]　$tau << 1$ では、重みは $n$ とともに急に小さくなります。$n = 1$ に対する重みの比は、$n = 2$ で $ee^(-3 \/ tau)$、$n = 3$ で $ee^(-8 \/ tau)$ です。$n = 3$ 以上は $n = 2$ よりずっと小さいので、下の2つだけを残します。$y = ee^(-3 \/ tau)$ とおくと
    $ chevron.l E chevron.r approx E_1 (1 + 4 y) / (1 + y) approx E_1 (1 + 3 y) = E_1 (1 + 3 ee^(-3 \/ tau)) $
    です（$y$ について1次まで）。$dif tau \/ upright(d) T = k_upright(B) \/ E_1$ なので、温度で微分して
    $ C = k_upright(B) / E_1 (dif chevron.l E chevron.r) / (dif tau) approx k_upright(B) dot 3 dot 3 / tau^2 ee^(-3 \/ tau) = 9 k_upright(B) (E_1 / (k_upright(B) T))^2 ee^(-3 E_1 \/ (k_upright(B) T)) $
    です。指数関数のほうが速く小さくなるので、$T -> 0$ で $C -> 0$ です。

    #strong[高温の和]　$tau >> 1$ では、$ee^(-n^2 \/ tau)$ は $n$ が1増えてもほとんど変わりません。$n$ と $-n$ で同じ値をとり、$n = 0$ では1なので、次のように計算できます。
    $ Z = 1 / 2 (sum_(n = -infinity)^infinity ee^(-n^2 \/ tau) - 1) approx 1 / 2 (integral_(-infinity)^infinity ee^(-n^2 \/ tau) dif n - 1) = 1 / 2 (sqrt(pi tau) - 1) $

    #strong[エネルギーの平均]　$Z$ を $T$ で微分すると、重み $ee^(-E_n \/ (k_upright(B) T))$ の前に $E_n \/ (k_upright(B) T^2)$ が出ます。そこで
    $ chevron.l E chevron.r = (k_upright(B) T^2) / Z (dif Z) / (dif T) = E_1 tau^2 / Z (dif Z) / (dif tau) $
    です。$dif Z \/ upright(d) tau = sqrt(pi) \/ (4 sqrt(tau))$ を入れて整理します。
    $ chevron.l E chevron.r = E_1 tau^2 dot sqrt(pi) / (2 sqrt(tau) (sqrt(pi tau) - 1)) = (E_1 tau) / 2 dot sqrt(pi tau) / (sqrt(pi tau) - 1) = (E_1 tau) / 2 dot 1 / (1 - 1 \/ sqrt(pi tau)) $
    $1 \/ sqrt(pi tau)$ は小さいので、1次まで展開すると
    $ chevron.l E chevron.r approx (E_1 tau) / 2 (1 + 1 / sqrt(pi tau)) = E_1 (tau / 2 + 1 / 2 sqrt(tau / pi)) $
    です。第1項は $k_upright(B) T \/ 2$ で、等分配則の値です。

    #strong[高温の熱容量]　$tau$ で微分して $k_upright(B) \/ E_1$ をかけます。
    $ C approx k_upright(B) (1 / 2 + 1 / (4 sqrt(pi tau))) = k_upright(B) / 2 + k_upright(B) / 4 sqrt(E_1 / (pi k_upright(B) T)) $
    温度を上げると古典の値 $k_upright(B) \/ 2$ に近づきますが、ずれは正です。$C$ は、古典の値に上から近づきます。ずれのもとは、$n = 0$ の状態がないことです。いちばん低いところの状態が1つ足りない分だけ、平均のエネルギーが高くなり、その差が温度とともに増えていきます。

    #strong[グラフ]　$C$ は、低温では0から出発し、高温では $k_upright(B) \/ 2$ に上から近づきます。0から増えていく曲線が上から近づくには、途中で $k_upright(B) \/ 2$ をこえ、山を作ってから下がらなければなりません。図1の青い線は、和を計算機で求めたものです。山は $k_upright(B) T approx 2.9 E_1$ にあり、高さは約 $0.56 k_upright(B)$ です。

    #zu([1], fig1, [箱の中の1個の粒子の熱容量（青。計算機で和をとった値）。低温の式（緑の破線）と高温の式（橙の破線）のあいだに、古典の値 $1 \/ 2$ をこえる山がある。手で描くときは、山の位置と高さは、およそでよい。])

    #kotae[低温では $C approx 9 k_upright(B) (E_1 \/ (k_upright(B) T))^2 ee^(-3 E_1 \/ (k_upright(B) T))$、\ 高温では $C approx k_upright(B) \/ 2 + (k_upright(B) \/ 4) sqrt(E_1 \/ (pi k_upright(B) T))$。グラフは図1で、$k_upright(B) \/ 2$ を1度こえて山を作り、上から近づく。]

    #strong[(2)]　#strong[確率で平均する]　$n$ 番目の状態の確率密度は、$sin^2 theta = (1 - cos 2 theta) \/ 2$ を使うと、$abs(phi_n)^2 = (1 - cos(2 n pi x \/ L)) \/ L$ です。これに確率 $ee^(-n^2 \/ tau) \/ Z$ をかけて足すと、位置の確率密度 $P(x)$ になります。
    $ P(x) = 1 / L (1 - S(x) / Z), quad S(x) = sum_(n = 1)^infinity ee^(-n^2 \/ tau) cos (2 n pi x) / L $

    #strong[和を積分に直す]　左の壁の近くでは $x \/ L$ が小さいので、$cos(2 n pi x \/ L)$ も $n$ についてゆっくり変わります。(1) と同じように、$n$ が負の分も足して半分にし、$n = 0$ の1を引きます。与えられた積分で $a = 1 \/ tau$、$b = 2 pi x \/ L$ とすると
    $ S(x) approx 1 / 2 (sqrt(pi tau) ee^(-pi^2 tau x^2 \/ L^2) - 1) $
    です。$Z approx (sqrt(pi tau) - 1) \/ 2$ と合わせると
    $ P(x) approx 1 / L dot (Z - S(x)) / Z = 1 / L dot sqrt(pi tau) / (sqrt(pi tau) - 1) (1 - ee^(-pi^2 tau x^2 \/ L^2)) approx 1 / L (1 - ee^(-pi^2 tau x^2 \/ L^2)) $
    です。最後に、高温では $sqrt(pi tau) \/ (sqrt(pi tau) - 1) approx 1$ であることを使いました。

    #strong[指数を書き直す]　$E_1 = h^2 \/ (8 m L^2) = pi^2 ℏ^2 \/ (2 m L^2)$ なので
    $ (pi^2 tau) / L^2 = (pi^2 k_upright(B) T) / (E_1 L^2) = (2 m k_upright(B) T) / ℏ^2 $
    で、箱の幅 $L$ が消えます。確率密度は
    $ P(x) approx 1 / L (1 - ee^(-2 m k_upright(B) T x^2 \/ ℏ^2)) $
    です。壁では0で、$x$ が $ℏ \/ sqrt(2 m k_upright(B) T)$ の2倍もあれば、ほぼ $1 \/ L$ です（$1 - ee^(-4) approx 0.98$）。

    #strong[箱の中ほどと右の壁]　壁から離れると、$cos(2 n pi x \/ L)$ は $n$ ごとに正になったり負になったりします。高温では多くの $n$ の項が加わるので、打ち消し合って $S(x)$ はほとんど0になり、確率密度は $1 \/ L$ です。右の壁の近くは、箱が左右対称なので、左の壁の近くを折り返した形になります（図2）。

    #zu([2], fig2, [$k_upright(B) T = 100 E_1$ のときの確率密度（青。固有関数の和から計算した値）。古典の一様な分布（橙の破線）とのちがいは、両方の壁の、薄い層にだけ残る。中ほどが $1 \/ L$ より6%ほど高いのは、全体の確率が1なので、壁の層で減った分が回ってくるため。温度を上げると、この差も小さくなる。])

    #strong[層の厚さ]　古典とのちがいは、厚さ $ℏ \/ sqrt(2 m k_upright(B) T)$ くらいの層にだけ残ります。この厚さは、箱の幅 $L$ によらず、$sqrt(m T)$ に反比例します。$sqrt(2 m k_upright(B) T)$ は運動エネルギーが $k_upright(B) T$ の粒子の運動量なので、厚さは、その粒子の波長の $1 \/ (2 pi)$ 倍です。波動関数は壁で0でなければならず、0から立ち上がるのに、波長くらいの距離が要るのです。

    #kotae[左の壁の近くで $(1 \/ L)(1 - ee^(-2 m k_upright(B) T x^2 \/ ℏ^2))$。\ ちがいは、厚さ $ℏ \/ sqrt(2 m k_upright(B) T)$ くらいの層にだけ残る。厚さは $L$ によらず、$sqrt(m T)$ に反比例する。]

    #strong[(3)]　#strong[温度]　$E_1 = h^2 \/ (8 m L^2)$ に数値を入れると、電子では
    $ E_1 = (6.63 times 10^(-34))^2 / (8 times 9.11 times 10^(-31) times (1.0 times 10^(-9))^2) approx 6.03 times 10^(-20) "J" $
    です。$k_upright(B)$ で割ると $4.4 times 10^3$~K です。ヘリウム原子では $E_1 approx 8.3 times 10^(-24)$~J で、0.60 K です。質量に反比例して、約7300倍ちがいます。

    #strong[層の厚さ]　300 K では $k_upright(B) T = 4.14 times 10^(-21)$~J です。電子では
    $ ℏ / sqrt(2 m k_upright(B) T) = (1.055 times 10^(-34)) / sqrt(2 times 9.11 times 10^(-31) times 4.14 times 10^(-21)) approx 1.2 times 10^(-9) "m" $
    で、1.2 nm です。ヘリウム原子では $1.4 times 10^(-11)$~m、つまり 0.014 nm です。

    #strong[電子に高温の式は使えない]　電子の層の厚さは、箱の幅 1.0 nm をこえています。「壁の近くの薄い層」という絵が成り立ちません。温度で見ても、$tau = 300 \/ (4.37 times 10^3) approx 0.069$ で1よりずっと小さく、使うべきなのは低温の式です。$3 \/ tau approx 43.7$ なので
    $ C approx 9 / tau^2 ee^(-3 \/ tau) k_upright(B) approx 1.9 times 10^3 times 1 times 10^(-19) k_upright(B) approx 2 times 10^(-16) k_upright(B) $
    です（$ee^(2.3) approx 10$ から $ee^(-43.7) approx 10^(-19)$ としました）。熱容量は、ないのと同じです。

    ヘリウム原子では $tau approx 500$ で、高温の式が使えます。層の厚さは箱の幅の 1.4% しかなく、熱容量は約 $0.506 k_upright(B)$ で、古典の値とほとんど同じです。

    #strong[原子や分子の中の電子]　原子や分子の中の電子は、1 nm よりもっとせまいところに閉じこめられているので、エネルギーの間隔は数 eV にもなります。300 K の $k_upright(B) T$ は約 0.026 eV です。1つ上の状態に上がる確率はほとんど0で、電子は、温度を少し上げても、エネルギーを受け取れません。だから、室温の熱容量に顔を出さないのです。

    #kotae[$k_upright(B) T = E_1$ の温度は、電子 $4.4 times 10^3$~K、ヘリウム原子 0.60 K。300 K での層の厚さは 1.2 nm と 0.014 nm。\ 300 K の電子には高温の式を使えない。間隔が $k_upright(B) T$ よりずっと大きく、電子はエネルギーを受け取れない。]
  ]
  #verify(
    unit: [$sqrt(2 m k_upright(B) T)$ は kg·m/s、$ℏ$ は J·s $=$ kg·m²/s なので、$ℏ \/ sqrt(2 m k_upright(B) T)$ は m です。$tau$ には単位がなく、$C$ は $k_upright(B)$ と同じ J/K です。],
    limit: [$ℏ -> 0$ とすると、$E_1 -> 0$ で、どんな温度も高温になります。熱容量は $k_upright(B) \/ 2$ に、壁の層の厚さは0になり、古典物理の答えに戻ります。],
    number: [$tau = 0.5$ では、低温の式が 0.089、和を計算機で求めた値も 0.089 です。$tau = 10$ では、高温の式が 0.545、計算機の値が 0.542 です（どちらも $C \/ k_upright(B)$）。],
  )
  #pitfall[
    #slip([$sum_(n = 1)^infinity$ を、そのまま0から $infinity$ までの積分におきかえる], [$n$ が正の側だけの和は、全体の和の半分から、$n = 0$ の分の $1 \/ 2$ を引いたものです。], [$Z = sqrt(pi tau) \/ 2$ となり、熱容量はちょうど $k_upright(B) \/ 2$ です。(1) で求めるはずの、ずれの項が1つも出ないので、気づけます。グラフだけでは気づけません。0から $k_upright(B) \/ 2$ へ下から近づく曲線が無理なく描けて、山を見落とします。])
    #slip([(2) で、$S(x)$ のほうだけ、$n = 0$ の分を引き忘れる], [$Z$ と $S(x)$ のどちらにも、同じ引き算が要ります。], [壁での確率密度が $-(1 \/ L) \/ (sqrt(pi tau) - 1)$ と負になります。どの状態も壁で0なので、$P(0) = 0$ のはずです。両方で引き忘れると、高温の答えは同じになり、(2) だけでは気づけません。])
    #slip([(3) で、300 K の電子に高温の式を使う], [「高温」かどうかは、300 K という数ではなく、$k_upright(B) T$ と $E_1$ の比で決まります。], [熱容量が約 $1.04 k_upright(B)$ となり、古典の値の2倍をこえます。「小さいずれ」のはずの第2項が第1項より大きいことで気づけます。])
  ]
  #further[
    3次元の箱では、3つの向きに分けて考えられるので、高温の熱容量は3倍の $3 k_upright(B) \/ 2$ です。せまいところの運動ほど、エネルギーの間隔が広く、高い温度まで熱容量に顔を出しません。このしくみで、分子の回転と振動が温度とともに順に現れるようすを、第45巻第10節「分子の比熱」で計算します。
  ]
]
