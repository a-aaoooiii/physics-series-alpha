#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：σ(x)/(λ/a) = 1/(π√(1−(x/a)²))。色の部分は |x| > (√3/2)a で、面積は両端を合わせて 1/3
#let fig-sigma = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.0, 1.9)
  let s(x) = 1 / (calc.pi * calc.sqrt(1 - x * x))
  let st = (paint: c.sub, thickness: 0.5pt)
  let x3 = calc.sqrt(3) / 2
  let xm = 0.985
  for sg in (-1, 1) {
    let pts = range(31).map(i => { let x = x3 + (xm - x3) * i / 30; (sg * x * sx, s(x) * sy) })
    line((sg * x3 * sx, 0), ..pts, (sg * 1.0 * sx, s(xm) * sy), (sg * sx, 0), close: true, fill: c.orange-l, stroke: none)
    line((sg * x3 * sx, 0), (sg * x3 * sx, s(x3) * sy), stroke: (paint: c.orange, thickness: 0.6pt))
    line((sg * sx, 0), (sg * sx, 1.95 * sy), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  }
  line((-1.25 * sx, 0), (1.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  curve(x => (x * sx, s(x) * sy), -xm, xm, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-sx, 0.5 * sy), (sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
  content((1.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.95 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$sigma(x)$])
  content((-sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
  content((sx + 0.05, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((x3 * sx - 0.1, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$(sqrt(3) \/ 2) a$])
  line((x3 * sx, 0), (x3 * sx - 0.12, -0.16), stroke: (paint: c.orange, thickness: 0.5pt))
  content((0.1, 1 / calc.pi * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$lambda \/ (pi a)$])
  content((-0.1, 0.5 * sy + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[一様なら $lambda \/ (2 a)$])
  content((1.08 * sx, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$1 \/ 6$ ずつ])
  line((1.07 * sx, 1.25 * sy), (0.955 * sx, 0.75 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
})

#solution([2], level: "hyojun", title: [帯の形の導体：電荷はどこに集まるか], aim: [分岐点が2つある多価関数から、帯の外で1価の関数を選ぶこと。それが表す電場の、帯の上下での跳びから、電荷の分布を読むこと。], fuda: "25-2, 25-4, 25-5, 25-7", back: [第2節の分岐点、第4節の正則関数と平面の場、第5節の切れ目、第7節の循環と流束])[
  #plan[
    $sqrt(z - a)$ も $sqrt(z + a)$ も、それぞれの縁を1周すると符号が変わります。両方を一度に囲めば、符号が2回変わって戻ります。だから、値がとぶ線（切れ目）を、2つの縁のあいだ、つまり帯の上だけに置けます。

    $g(z)$ の偏角を、帯のすぐ上とすぐ下で調べると、電場の向きがわかります。上と下で電場の向きが逆なので、その跳びから電荷の分布が出ます。
  ]
  #solve[
    #strong[(1)]　$sqrt(z^2 - a^2)$ の偏角は $(theta_1 + theta_2) \/ 2$ です。連続に追いかけるときは、$theta_1$ と $theta_2$ を、範囲に戻さずに変わるままに追います。

    縁 $a$ だけを囲む小さな円を1周すると、$theta_1$ は $2 pi$ 増え、$theta_2$ はもとの値に戻ります。偏角は $pi$ 増えるので、値は $ee^(ii pi) = -1$ 倍になります。2つの縁を両方とも囲む円では、$theta_1$ も $theta_2$ も $2 pi$ 増えます。偏角は $2 pi$ 増えるので、値はもとに戻ります（1倍）。

    次に、$x < -a$ の実軸を、上から下へまたぎます。すぐ上では $theta_1$ も $theta_2$ も $pi$ に近く、すぐ下ではどちらも $-pi$ に近い値です。$(theta_1 + theta_2) \/ 2$ は $pi$ から $-pi$ へ、ちょうど $2 pi$ とびます。$ee^(ii pi) = ee^(-ii pi) = -1$ なので、$g$ の値は、どちらから近づいても $-sqrt(r_1 r_2)$ で、とびません。

    $-pi < theta <= pi$ で測った偏角がとぶのは、縁より左の実軸の上だけです。$x > a$ ではどちらの偏角もとばず、$x < -a$ では2つのとびが打ち消し合います。値がとぶのは、$theta_1$ だけがとぶ $-a < x < a$、つまり帯の上だけです。

    $x < -a$ の近くでは、2つの偏角を0から $2 pi$ の範囲で測り直しても、下側でどちらも $2 pi$ 増えるだけなので、$g$ の値は同じです。この測り方なら、偏角そのものもとびません。だから $g(z)$ は、帯の外のどこでも1価で正則です。

    $|z|$ が $a$ よりずっと大きいと、2つの縁はほとんど同じ点に見えます。$r_1 approx r_2 approx |z|$ で、$theta_1$ と $theta_2$ はどちらも $z$ の偏角 $theta$ に近いので、$g(z) approx |z| ee^(ii theta) = z$ です。
    #kotae[縁 $a$ だけを囲むと $-1$ 倍、両方を囲むと1倍（もとに戻る）。$x < -a$ では $(theta_1 + theta_2) \/ 2$ が $2 pi$ とぶので、$g$ の値はとばない。遠くでは $r_1$、$r_2$ が $|z|$ に、$theta_1$、$theta_2$ が $theta$ に近づき、$g approx z$。]

    #strong[(2)]　見やすいように $K = lambda \/ (2 pi epsilon_0)$ とおきます。帯の外で $g$ は正則で0にならないので、$K \/ g(z)$ も正則です。正則な $E_x - ii E_y$ が表す場には、湧き出しも渦もありません。電荷のない場所の静電場の条件を満たしています。

    帯のすぐ上（$-a < x < a$）では、$z - a$ は負の数に近いので $theta_1 = pi$、$z + a$ は正の数に近いので $theta_2 = 0$ です。$r_1 r_2 = (a - x)(a + x) = a^2 - x^2$ と合わせて
    $ g = sqrt(a^2 - x^2) thin ee^(ii pi \/ 2) = ii sqrt(a^2 - x^2), quad E_x - ii E_y = K / (ii sqrt(a^2 - x^2)) = -ii K / sqrt(a^2 - x^2) $
    です。実部と虚部を比べると、$E_x = 0$、$E_y = K \/ sqrt(a^2 - x^2)$ です。電場は帯に垂直で、上向きです。

    帯のすぐ下では $theta_1$ が $-pi$ に変わるので、$g = -ii sqrt(a^2 - x^2)$ です。$E_x = 0$、$E_y = -K \/ sqrt(a^2 - x^2)$ で、電場は帯に垂直で、下向きです。どちらの側でも、正の電荷をもつ帯から離れる向きです。帯にそう成分が0なので、帯の上で静電ポテンシャルは一定で、導体の条件に合います。

    遠くでは、(1) から $g approx z$ なので $E_x - ii E_y approx K \/ z = lambda \/ (2 pi epsilon_0 z)$ です。これは、原点を通る線電荷 $lambda$ の電場です。

    縁 $a$ の近くでは $r_2 approx 2 a$ なので、$|g| = sqrt(r_1 r_2) approx sqrt(2 a r_1)$ です。電場の大きさ $K \/ abs(g)$ に、縁までの距離 $r_1$ をかけると
    $ r_1 K / sqrt(2 a r_1) = K sqrt(r_1 / (2 a)) $
    で、$r_1 -> 0$ で0に近づきます。縁 $-a$ でも同じです。電場は縁で限りなく大きくなりますが、線電荷や渦のまわり（距離に反比例）ほど急ではありません。

    (c) がないと、答えは1つに決まりません。たとえば、2つの縁に逆回りの渦を1つずつ置いた $ii C \/ (z - a) - ii C \/ (z + a)$（$C$ は実数）は、帯の上下で実部が0、遠くでは $1 \/ z^2$ の速さで小さくなります。これを足しても、(a) と (b) は成り立ってしまいます。
    #kotae[帯の上下で $E_x = 0$、$E_y = plus.minus lambda \/ (2 pi epsilon_0 sqrt(a^2 - x^2))$（上が $+$、下が $-$）。遠くで $lambda \/ (2 pi epsilon_0 z)$ に、縁で（電場）×（距離）が0に近づくので、3つとも満たす。]

    #strong[(3)]　帯を下から上へまたぐと、垂直な成分 $E_y$ は $-K \/ sqrt(a^2 - x^2)$ から $+K \/ sqrt(a^2 - x^2)$ へ跳びます。この跳びが $sigma \/ epsilon_0$ なので
    $ sigma(x) = epsilon_0 dot (2 K) / sqrt(a^2 - x^2) = lambda / (pi sqrt(a^2 - x^2)) $
    です。中央では $lambda \/ (pi a)$ で、縁に近づくほど大きくなります（図2）。

    1つ目の確かめは、$sigma$ の積分です。両端で $sigma$ が限りなく大きくなるので、$x = a sin u$ とおき、$u$ を $-pi \/ 2$ と $pi \/ 2$ へ近づけた極限をとります。$dif x = a cos u dif u$、$sqrt(a^2 - x^2) = a cos u$ なので
    $ integral_(-a)^a sigma dif x = lambda / pi integral_(-pi \/ 2)^(pi \/ 2) (a cos u) / (a cos u) dif u = lambda / pi dot pi = lambda $
    となり、合計が合います。

    2つ目は流束です。閉じた曲線を反時計回りに1周する $integral.cont (E_x - ii E_y) dif z$ は、実部が循環、虚部が外へ出ていく流束です。$K \/ g$ は帯の外で正則なので、帯を囲む円の半径 $R$ をいくら大きくしても、積分の値は変わりません。$R$ を大きくすると、円の上で $K \/ g$ は $K \/ z$ に近づきます。$g = z sqrt(1 - a^2 \/ z^2) approx z - a^2 \/ (2 z)$ なので、差はおよそ $K a^2 \/ (2 R^3)$ で、長さ $2 pi R$ の円で積分しても0に近づきます。だから
    $ integral.cont (E_x - ii E_y) dif z = integral.cont K / z dif z = 2 pi ii K = ii lambda / epsilon_0 $
    です。循環は0、流束は $lambda \/ epsilon_0$ です。ガウスの法則から、帯の電荷は単位長さあたり $lambda$ です。
    #kotae[$sigma(x) = lambda \/ (pi sqrt(a^2 - x^2))$。積分は $lambda$、流束は $lambda \/ epsilon_0$ で、どちらからも電荷は $lambda$。]

    #strong[(4)]　(3) の置きかえでは、$u$ の幅が $pi$ のとき電荷が $lambda$ でした。電荷は、$u$ で測ると一様に並んでいるのです。$x = (sqrt(3) \/ 2) a$ は $sin u = sqrt(3) \/ 2$、つまり $u = pi \/ 3$ です。両端の部分は、$pi \/ 3 < u < pi \/ 2$ と、その反対側なので、電荷の割合は
    $ 2 times (pi \/ 2 - pi \/ 3) / pi = 2 times 1 / 6 = 1 / 3 $
    です。幅の割合は $1 - sqrt(3) \/ 2 approx 0.13$ なので、13%の幅に、電荷の3分の1が集まっています。

    縁の近くでは、$a^2 - x^2 = (a - x)(a + x) = s (2 a - s)$ です。$s$ が $a$ よりずっと小さいと $2 a - s approx 2 a$ なので
    $ sigma approx lambda / (pi sqrt(2 a)) dot 1 / sqrt(s) $
    です。電荷密度は、縁からの距離の平方根に反比例して大きくなります。縁が1つだけの広い板のまわりの電場と、同じ強まり方です。縁のすぐ近くでは、反対側の縁は遠く、その影響を無視できるからです。
    #kotae[電荷の3分の1。縁の近くでは $sigma approx lambda \/ (pi sqrt(2 a s))$ で、$s$ の $-1 \/ 2$ 乗に比例する。]

    #zu([2], fig-sigma, [帯の面電荷密度（上下の面の和）。点線は、電荷が一様に広がった場合。色をつけた両端の部分は、幅では約13%だが、電荷は $1 \/ 6$ ずつ、合わせて3分の1ある。])
  ]
  #verify(
    unit: [$g$ は長さなので、$lambda \/ (2 pi epsilon_0 g)$ は線電荷の電場 $lambda \/ (2 pi epsilon_0 r)$ と同じ単位（V/m）です。$sigma = lambda \/ (pi sqrt(a^2 - x^2))$ は C/m を m で割った C/m² で、面電荷密度の単位です。],
    limit: [帯の幅を0に近づける（$a -> 0$）と、$g -> z$ で、どの点でも線電荷 $lambda$ の電場に戻ります。],
    number: [帯の延長の上の点 $x = 2 a$ では、$E_x = K \/ sqrt(4 a^2 - a^2) = K \/ (sqrt(3) a) approx 0.58 K \/ a$ です。電荷が全部中央の1本に集まっていれば $0.50 K \/ a$、近いほうの縁 $x = a$ に集まっていれば $K \/ a$ です。電荷は $-a$ から $a$ に広がっているので、あいだの値になるのはもっともらしい結果です。],
  )
  #pitfall[
    #slip([$g(z)$ のかわりに、$z^2 - a^2$ を計算してから、その主値の平方根をとる], [主値の平方根は、いつも実部が0以上です。左半分の平面でも $z$ に近い値にならず、虚軸の上でとんでしまいます。], [$z = -2 a$ で、主値の平方根は $+sqrt(3) a$、$g$ は $-sqrt(3) a$ です。前者では電場が $x$ の正の向き、つまり帯に引き寄せられる向きになり、正の電荷と合いません。])
    #slip([帯のすぐ上の電場だけを使い、$sigma = epsilon_0 E_y$ とする], [それは上の面だけの電荷です。薄い帯には、下の面にも同じだけ電荷があります。], [$sigma$ を積分すると $lambda \/ 2$ になり、(3) の合計の確かめで合いません。])
  ]
  #further[
    電荷の半分は、$|u| > pi \/ 4$、つまり $|x| > a \/ sqrt(2)$ の部分（両端の、合わせて幅の約29%）にあります。$x = a sin u$ と見ると、この分布は、半径 $a$ の円筒の面に一様に広げた電荷を、真上から平らに押しつぶしたときの分布と同じです。
  ]
]
