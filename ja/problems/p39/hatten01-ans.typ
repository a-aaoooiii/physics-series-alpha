#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左右対称でない浅い井戸 V = −0.3(1 − x²)(1 + 0.8x)（|x| < 1、ℏ²/2m = 1、b = 1）と、E = 0 の解（左で1）。
// 青の実線：右も V = 0 のとき（井戸を過ぎると直線）。橙の破線：右が V1 = 0.64（√(2mV1)/ℏ = 0.8）のとき（井戸を過ぎると cosh・sinh）。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.55
  let v(x) = if calc.abs(x) < 1 { -0.3 * (1 - x * x) * (1 + 0.8 * x) } else { 0.0 }
  // φ'' = Vφ を、細かい刻みで左から追う（中点の値を使う）
  let n = 400
  let h = 2.0 / n
  let f = 1.0
  let d = 0.0
  let pts = ((-2.6 * sx, 1.0 * sy), (-1.0 * sx, 1.0 * sy))
  for i in range(n) {
    let x = -1.0 + i * h
    let fm = f + d * h / 2
    let dm = d + v(x) * f * h / 2
    f = f + dm * h
    d = d + v(x + h / 2) * fm * h
    if calc.rem(i, 10) == 9 { pts.push(((x + h) * sx, f * sy)) }
  }
  let fb = f
  let s = -d
  rect((-1 * sx, -1.1 * sy), (1 * sx, 1.35 * sy), fill: c.gray-l, stroke: none)
  line((-2.7 * sx, 0), (4.3 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.36 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // V(x)
  curve(x => (x * sx, 2.4 * v(x) * sy), -1, 1, n: 80, stroke: 1.0pt + c.sub)
  content((-0.45 * sx, -0.75 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$V(x)$])
  for (xx, t) in ((-1, [$-b$]), (1, [$b$])) {
    line((xx * sx, -0.06), (xx * sx, 0.06), stroke: 0.5pt + c.sub)
  }
  content((-1 * sx - 0.08, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-b$])
  content((1 * sx + 0.08, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$b$])
  // 解（右も V = 0）
  let x0 = 1 + fb / s
  line(..pts, ((x0 + 1.1) * sx, -s * 1.1 * sy), stroke: 1.4pt + c.blue)
  circle((x0 * sx, 0), radius: 0.07, fill: c.blue, stroke: none)
  content((x0 * sx + 0.05, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[かならず横切る])
  // 解（右が V1）
  let q = 0.8
  curve(x => (x * sx, (fb * (calc.exp(q * (x - 1)) + calc.exp(-q * (x - 1))) / 2 - s / q * (calc.exp(q * (x - 1)) - calc.exp(-q * (x - 1))) / 2) * sy), 1, 4.1, n: 80, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((2.35 * sx, 1.0 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[右が $V_1 > 0$ のとき])
  content((-2.6 * sx, 1.08 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$E = 0$ の解])
})

#solution([1], level: "hatten", title: [どんなに浅い井戸にも、束縛状態が1つ], aim: [方程式を解かずに、解の曲がり方と節の数から束縛状態があるかどうかを決めること。浅い井戸では、細かい形を忘れて、$V$ の積分だけでエネルギーを出すこと。], fuda: "39-3, 39-4, 39-6", back: [第4節の節の数の決まり、第6節の傾きのとび、第3節の有限井戸の条件])[
  #plan[
    与えられた事実から、ある $E < 0$ で「左の遠くで0に近づく解」に節があれば、それより下に束縛状態があります。節を作るには $E$ が高いほどよいので、いちばん高い $E -> 0$ の極限を調べます。$E = 0$ なら井戸の外で $phi'' = 0$ となり、解は直線です。

    (2) は、方程式を井戸の端から端まで積分します。井戸が浅いと、井戸の中で $phi$ がほとんど変わらないので、積分の外に出せます。(3) は、段とデルタ関数のつなぎの条件から、左右の減り方の定数を2つとも求めます。
  ]
  #solve[
    #strong[(1)]　まず、$E = 0$ での解を調べます。$x <= -b$ では $V = 0$ なので $phi'' = 0$ で、解は直線です。$E < 0$ の解 $ee^(kappa (x + b))$（$kappa = sqrt(-2 m E) \/ ℏ$）は、$E -> 0$ で一定の値1に近づきます。そこで、$x <= -b$ で $phi = 1$ となる解を考え、$phi_0$ と書きます。

    井戸の中では、方程式は
    $ phi''_0 = (2 m) / ℏ^2 V(x) phi_0 $
    です。$V <= 0$ なので、$phi_0 > 0$ であるあいだは $phi''_0 <= 0$ で、傾きは減ることはあっても、増えることはありません。傾きは $x = -b$ で0から始まるので、そのあとは0以下です。

    井戸の中で $phi_0$ が0になれば、そこで符号が変わるので、節が1つできています。井戸の中で $phi_0$ がずっと正なら、井戸の右の端での傾きは、上の式を $-b$ から $b$ まで積分して
    $ phi'_0 (b) = (2 m) / ℏ^2 integral_(-b)^b V phi_0 dif x < 0 $
    です。負になるのは、どこかの区間で $V < 0$、$phi_0 > 0$ だからです。

    この傾きの大きさを $s$（$s > 0$）と書きます。$x >= b$ ではまた $phi''_0 = 0$ なので、解は傾き $-s$ の直線
    $ phi_0 (x) = phi_0 (b) - s (x - b) $
    で、$x = b + phi_0 (b) \/ s$ でかならず0を横切ります（図1の青の実線）。井戸がどんなに浅くても、$s$ が0でないかぎり、横切る場所が遠くなるだけです。どちらの場合も、$phi_0$ は有限の場所に節をもちます。

    #zu([1], fig1, [左右対称でない浅い井戸（灰色の範囲）での、$E = 0$ の解。右も $V = 0$ なら（青の実線）、井戸を過ぎると右下がりの直線になり、0を横切る。右が $V_1 > 0$ なら（橙の破線）、下がりかけても上へ曲がり、0を横切らないことがある。])

    次に、$E$ を0よりわずかに下げます。節の少し右に、$phi_0 (X) < 0$ となる点 $X$ をとります。左の遠くで0に近づく解は、$x = -b$ で値1、傾き $kappa$ から始まります。$kappa -> 0$ では、この出発の値も、方程式の係数も、$phi_0$ のものに近づきます。

    $-b$ から $X$ までは有限の長さなので、$X$ での解の値も $phi_0 (X)$ に近づきます。したがって、$kappa$ が十分小さければ、$X$ での値は負です。この解は $x = -b$ で正なので、あいだに節があります。

    節のない低い $E$ から始めて、0に近い $E < 0$ では節が1つ以上あります。与えられた事実から、節は束縛状態のエネルギーをこえるときにしか増えないので、そのあいだに束縛状態が少なくとも1つあります。

    #kotae[束縛状態は少なくとも1つある。決め手は、$E = 0$ の解が井戸で下へ曲がり、井戸を過ぎると傾きが負の直線になって、かならず0を横切ること。]

    #strong[(2)]　束縛状態の $phi$ は、井戸の外で $x <= -b$ なら $ee^(kappa x)$、$x >= b$ なら $ee^(-kappa x)$ に比例します。そこで、井戸の両端での傾きは
    $ phi'(-b) = kappa phi(-b), quad phi'(b) = -kappa phi(b) $
    です。方程式 $phi'' = (2 m \/ ℏ^2) V phi + kappa^2 phi$ を $-b$ から $b$ まで積分すると
    $ -kappa (phi(b) + phi(-b)) = (2 m) / ℏ^2 integral_(-b)^b V phi dif x + kappa^2 integral_(-b)^b phi dif x $
    です。ここまでは、近似なしの式です。

    井戸が浅いと、この式を簡単にできます。束縛状態の $E$ は、$V$ のいちばん低い値より上にあります（下だと、解はどこでも上へ曲がり続け、右の遠くで0に近づけません）。そのため、井戸を浅くすると $E$ も $kappa$ も0に近づきます。すると、井戸の端での傾きは小さくなります。

    井戸の中での傾きの変化も、大きさは $(2 m \/ ℏ^2) integral abs(V) phi dif x$ ほどまでです。この傾きで幅 $2 b$ を進んでも、$phi$ はほとんど変わりません。そこで、井戸の中と両端で、$phi$ を1つの値 $phi_upright(c)$ とみなすと
    $ -2 kappa phi_upright(c) approx (2 m) / ℏ^2 phi_upright(c) integral_(-b)^b V dif x + 2 b kappa^2 phi_upright(c) $
    です。右辺の最後の項は、左辺の $kappa b$ 倍の大きさしかないので、$kappa b$ が小さければ無視できます。両辺を $-2 phi_upright(c)$ で割り、$E = -ℏ^2 kappa^2 \/ (2 m)$ に入れると
    $ kappa approx -m / ℏ^2 integral_(-b)^b V dif x = m / ℏ^2 integral_(-b)^b abs(V) dif x, quad E approx -m / (2 ℏ^2) (integral_(-b)^b V dif x)^2 $
    です。エネルギーは、井戸の細かい形によらず、$V$ のグラフの面積だけで決まります。

    使える条件は、井戸の中で $phi$ がほとんど変わらず、$kappa b$ が小さいことです。求めた $kappa$ を使うと、どちらも
    $ (m b) / ℏ^2 integral_(-b)^b abs(V) dif x << 1 $
    と書けます。束縛状態の広がり $1 \/ kappa$ が、井戸の幅よりずっと大きいことと同じです。

    #strong[デルタ関数の井戸]では $integral V dif x = -alpha$ なので、$E approx -m alpha^2 \/ (2 ℏ^2)$ となり、知っている答えと同じです。幅が0なので $b -> 0$ としてよく、近似ではなく正確に合います。

    #strong[四角い井戸]では $integral V dif x = -2 a V_0$ なので、求めた式から $kappa approx 2 m a V_0 \/ ℏ^2$ となります。いっぽう、条件 $k tan k a = kappa$ では、浅いと $k a$ が小さいので $tan k a approx k a$ で、$kappa approx k^2 a$ です。$abs(E)$ は $V_0$ よりずっと小さく、$k^2 approx 2 m V_0 \/ ℏ^2$ なので
    $ kappa approx (2 m V_0) / ℏ^2 a $
    となり、一致します。

    #kotae[$E approx -(m \/ (2 ℏ^2)) (integral V dif x)^2$。使えるのは $(m b \/ ℏ^2) integral abs(V) dif x << 1$ のとき。\ デルタ関数の井戸とは正確に、浅い四角い井戸とは $kappa approx 2 m a V_0 \/ ℏ^2$ で合う。]

    #strong[(3)]　$x >= b$ で $V = V_1 > 0$ だと、$E = 0$ の解は、そこで $phi''_0 = (2 m V_1 \/ ℏ^2) phi_0$ を満たします。もう直線ではありません。$phi_0 > 0$ なら上へ曲がるので、井戸の右の端で傾きが負でも、0にとどく前に上向きに変わることがあります（図1の橙の破線）。「右下がりの直線だから、かならず0を横切る」というところがくずれます。

    では、段のふもとにデルタ関数を置いた場合を解きます。束縛状態は $E < 0$ なので、左右の減り方の定数を
    $ kappa_1 = sqrt(-2 m E) / ℏ, quad kappa_2 = sqrt(2 m (V_1 - E)) / ℏ $
    とおきます。遠くで0に近づき、$x = 0$ でつながる解は、$x < 0$ で $phi = A ee^(kappa_1 x)$、$x > 0$ で $phi = A ee^(-kappa_2 x)$ です。

    段のとびは有限なので、傾きのとびには影響しません。方程式を $x = 0$ の前後で積分すると、デルタ関数の分だけが残り、傾きは $-(2 m alpha \/ ℏ^2) phi(0)$ だけとびます。$kappa_0 = m alpha \/ ℏ^2$ とおくと
    $ -kappa_2 A - kappa_1 A = -2 kappa_0 A, quad "つまり" quad kappa_1 + kappa_2 = 2 kappa_0 $
    です。もう1つの関係は、2つの定数の決め方から出ます。2乗の差をとると $E$ が消えて
    $ kappa_2^2 - kappa_1^2 = (2 m V_1) / ℏ^2 $
    です。左辺は $(kappa_2 - kappa_1)(kappa_2 + kappa_1)$ なので、和 $2 kappa_0$ で割ると、差がわかります。
    $ kappa_2 - kappa_1 = (m V_1) / (ℏ^2 kappa_0) $
    和からこの差を引いて2で割ると
    $ kappa_1 = kappa_0 - (m V_1) / (2 ℏ^2 kappa_0) = kappa_0 (1 - (m V_1) / (2 ℏ^2 kappa_0^2)) $
    です。$kappa_0 = m alpha \/ ℏ^2$ を入れると、かっこの中の分数は $ℏ^2 V_1 \/ (2 m alpha^2)$ です。

    左の遠くで0に近づくには、$kappa_1 > 0$ でなければなりません。したがって、束縛状態があるのは
    $ V_1 < (2 m alpha^2) / ℏ^2 $
    のときだけです。$kappa_1$ は1つに決まるので、束縛状態も1つです。そのエネルギーは、$E = -ℏ^2 kappa_1^2 \/ (2 m)$ に $kappa_1$ を入れて
    $ E = -(m alpha^2) / (2 ℏ^2) (1 - (ℏ^2 V_1) / (2 m alpha^2))^2 $
    です。段がないときのエネルギーを $-E_alpha$（$E_alpha = m alpha^2 \/ (2 ℏ^2)$）と書くと、条件は $V_1 < 4 E_alpha$、エネルギーは $-E_alpha (1 - V_1 \/ (4 E_alpha))^2$ です。

    #kotae[くずれるのは、井戸を過ぎた解が直線になるところ。$V_1 > 0$ では上へ曲がり、0を横切るとは限らない。\ 束縛状態があるのは $V_1 < 2 m alpha^2 \/ ℏ^2$ のときだけで、$E = -(m alpha^2 \/ (2 ℏ^2)) (1 - ℏ^2 V_1 \/ (2 m alpha^2))^2$。]
  ]
  #verify(
    unit: [$integral V dif x$ は J·m、$m \/ ℏ^2$ は kg/(J²·s²) です。かけると kg·m/(J·s²) で、J $=$ kg·m²/s² から 1/m となり、$kappa$ の単位です。],
    limit: [(3) で $V_1 -> 0$ とすると、デルタ関数だけの答えに戻ります。$V_1$ が上限に近づくと $kappa_1 -> 0$ で、束縛状態は左へどこまでも広がって消えます。],
    number: [深さ 0.050 eV、幅 0.40 nm の四角い井戸の電子（$ℏ^2 \/ (2 m) = 0.0381$~eV·nm²）では、$integral abs(V) dif x = 0.020$~eV·nm、$kappa approx 0.020 \/ (2 times 0.0381) = 0.26 space "nm"^(-1)$、$kappa b approx 0.05$ です。(2) の式は $E approx -2.6 times 10^(-3)$~eV で、条件式を数値で解いた $-2.5 times 10^(-3)$~eV とほぼ合います。],
    other: [(3) の条件は、(1) の考え方でも出せます。$q = sqrt(2 m V_1) \/ ℏ$ とおくと、$E = 0$ の解は、右側で $cosh q x - (2 kappa_0 \/ q) sinh q x$ です。これが0を横切るのは $2 kappa_0 > q$ のときだけで、2乗すると同じ条件になります。],
  )
  #pitfall[
    #slip([(2) で、傾きの変化を片側だけで $-kappa phi_upright(c)$ とする], [井戸の左の端では傾きが $+kappa phi_upright(c)$、右の端では $-kappa phi_upright(c)$ なので、変化は $-2 kappa phi_upright(c)$ です。片側だけにすると $kappa$ が2倍、$E$ が4倍になります。], [デルタ関数の井戸で確かめると、$-2 m alpha^2 \/ ℏ^2$ となって、知っている答えの4倍になることで気づけます。])
    #slip([(2) で、浅さが半分なら $abs(E)$ も半分とする], [井戸を浅くすると、粒子が井戸の中にいる割合も減るので、$abs(E)$ は $V$ の面積の2乗で小さくなります。], [幅 0.40 nm の井戸を 0.10 eV から 0.050 eV へ浅くすると、数値で解いた $abs(E)$ は $9.2 times 10^(-3)$ から $2.5 times 10^(-3)$~eV へ、およそ4分の1になります。])
    #slip([(3) で、$kappa_1 > 0$ を確かめずに $E$ の式だけを使う], [$E$ の式には $kappa_1$ の2乗が入っているので、$kappa_1 < 0$ でも、もっともらしい負の値が出ます。$V_1 = 6 E_alpha$ なら $-E_alpha \/ 4$ です。], [$V_1$ を大きくしていくと、$E$ が0まで上がったあと、また下がるという、おかしな変わり方で気づけます。])
  ]
  #further[
    3次元の球の形の井戸では、浅すぎると束縛状態が1つもありません。中心で0になるという条件が、左側の無限に高い壁のはたらきをするからです。第41巻第5節「中心力と動径方程式」で見ます。
  ]
]
