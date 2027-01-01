#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ω = ω0/2、n = 1.5（ωp² = 15ω0²/16）のときの、4つのエネルギーの平均。単位は ε0E0²/4：電場 1、磁場 9/4、運動 5/12、ばね 5/3。合計 16/3（= 2·n·n_g）。
// 下の帯：ε を定数として数えた値 2n² = 9/2。足りない分 5/6 は、運動エネルギーの2倍
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.75
  let h = 0.6
  let bar(y, parts) = {
    let x = 0
    for (w, name, col, fillc) in parts {
      rect((x * u, y), ((x + w) * u, y + h), fill: fillc, stroke: 0.6pt + col)
      if name != none { content(((x + w / 2) * u, y + h / 2), anchor: "center", lab(size: 8pt, fill: col.darken(10%))[#name]) }
      x += w
    }
  }
  bar(1.35, ((1, [電場 1], c.blue, c.blue-l), (9 / 4, [磁場 $9 \/ 4$], c.green, c.green-l), (5 / 12, none, c.red, c.red-l), (5 / 3, [ばね $5 \/ 3$], c.orange, c.orange-l)))
  // 運動エネルギー（せまいので上に引き出す）
  let xk = (1 + 9 / 4 + 5 / 24) * u
  line((xk, 1.35 + h * 0.55), (xk, 1.35 + h + 0.22), stroke: 0.5pt + c.red)
  content((xk, 1.35 + h + 0.24), anchor: "south", lab(size: 8pt, fill: c.red)[運動 $5 \/ 12$])
  bar(0, ((9 / 2, [$epsilon$ を定数として数えた値 $9 \/ 2$], c.sub, c.gray-l),))
  rect((9 / 2 * u, 0), (16 / 3 * u, h), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
  content(((9 / 2 + 5 / 12) * u, h / 2), anchor: "center", lab(size: 8pt, fill: c.red)[$5 \/ 6$])
  content(((9 / 2 + 5 / 12) * u, -0.08), anchor: "north", lab(size: 8pt, fill: c.red)[足りない分])
  line((16 / 3 * u, h + 0.02), (16 / 3 * u, 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
})

#solution([4], level: "hatten", title: [光のエネルギーは、電子のばねに預けられながら進む], aim: [場と電子のエネルギーを全部数えて、エネルギーが群速度で進むことを示し、遅れと吸収を、電子に預けられたエネルギーで説明すること。], fuda: "3-10, 23-5, 23-6, 23-7", back: [第3巻第10節の時間平均、第23巻第5節の物質の中の強度、第6節のローレンツ模型、第7節の群屈折率])[
  #plan[
    電子のずれの振幅から、運動エネルギーとばねのエネルギーの平均を出します。電子の分は別に足すので、場のエネルギーは $epsilon$ ではなく $epsilon_0$ で数えます。(2) では、強度をエネルギー密度で割ります。

    (3) では、強度の減り方と遅れを、どちらも $omega_upright(p)$、$omega_0$、$omega$ で書いて比べます。
  ]
  #solve[
    #strong[(1)]　電場を $E_0 cos omega t$ とします（場所を1つに決め、時刻の原点をそこに合わせました）。抵抗がないので、電子の運動方程式は $dot.double(x) = -omega_0^2 x - (e \/ m) E_0 cos omega t$ です。$x = X cos omega t$ とおくと $(omega_0^2 - omega^2) X = -(e \/ m) E_0$ なので、振幅の2乗が決まります。
    $ X^2 = (e^2 E_0^2) / (m^2 (omega_0^2 - omega^2)^2) $

    電子1個の運動エネルギー $m dot(x)^2 \/ 2$ の平均は $m omega^2 X^2 \/ 4$、ばねのエネルギー $m omega_0^2 x^2 \/ 2$ の平均は $m omega_0^2 X^2 \/ 4$ です（$sin^2$、$cos^2$ の平均は $1 \/ 2$）。1 m³ あたりでは $N$ 倍し、$N e^2 \/ m = epsilon_0 omega_upright(p)^2$ を使うと、次のようになります。
    $ chevron.l u_"運動" chevron.r = (epsilon_0 E_0^2) / 4 dot (omega_upright(p)^2 omega^2) / (omega_0^2 - omega^2)^2, quad chevron.l u_"ばね" chevron.r = (epsilon_0 E_0^2) / 4 dot (omega_upright(p)^2 omega_0^2) / (omega_0^2 - omega^2)^2 $

    場のエネルギーのうち、電場の平均は $epsilon_0 E_0^2 \/ 4$ です。磁場の振幅は $n E_0 \/ c$ なので、磁場の平均は、$1 \/ (mu_0 c^2) = epsilon_0$ を使って次のようになります。
    $ (chevron.l B^2 chevron.r) / (2 mu_0) = (n^2 E_0^2) / (4 mu_0 c^2) = (epsilon_0 E_0^2) / 4 n^2 = (epsilon_0 E_0^2) / 4 (1 + omega_upright(p)^2 / (omega_0^2 - omega^2)) $

    4つを足します。電子の2つの和と、磁場の2つ目の項を通分すると
    $ omega_upright(p)^2 / (omega_0^2 - omega^2) + (omega_upright(p)^2 (omega^2 + omega_0^2)) / (omega_0^2 - omega^2)^2 = (omega_upright(p)^2 (omega_0^2 - omega^2 + omega^2 + omega_0^2)) / (omega_0^2 - omega^2)^2 = (2 omega_upright(p)^2 omega_0^2) / (omega_0^2 - omega^2)^2 $
    です。電場の1と磁場の1を合わせた2を足し、$epsilon_0 E_0^2 \/ 4$ をかけると、全部の和になります。
    $ chevron.l u chevron.r = (epsilon_0 E_0^2) / 2 (1 + (omega_upright(p)^2 omega_0^2) / (omega_0^2 - omega^2)^2) $

    かっこの中が $n$ と $n_"g"$ で書けることを確かめます。$n_"g" = n + omega upright(d) n \/ upright(d) omega$ に $n$ をかけ、$2 n upright(d) n \/ upright(d) omega = upright(d) (n^2) \/ upright(d) omega$ を使うと
    $ n n_"g" = n^2 + omega / 2 (upright(d) (n^2)) / (upright(d) omega) = 1 + omega_upright(p)^2 / (omega_0^2 - omega^2) + omega / 2 dot (2 omega omega_upright(p)^2) / (omega_0^2 - omega^2)^2 = 1 + (omega_upright(p)^2 omega_0^2) / (omega_0^2 - omega^2)^2 $
    です。最後の等号で通分しました。これは、上のかっこの中と同じです。

    #kotae[$epsilon_0 E_0^2 \/ 4$ を単位として、電場1、磁場 $n^2$、運動 $omega_upright(p)^2 omega^2 \/ (omega_0^2 - omega^2)^2$、ばね $omega_upright(p)^2 omega_0^2 \/ (omega_0^2 - omega^2)^2$。\
    和 $chevron.l u chevron.r$ は、$epsilon_0 E_0^2 \/ 2$ の $n n_"g"$ 倍。]

    #strong[(2)]　物質の中の強度は $I = n c epsilon_0 E_0^2 \/ 2$ です。1秒に 1 m² を通りぬけるエネルギーは、（1 m³ あたりのエネルギー）×（エネルギーの進む速さ）なので、進む速さは
    $ I / (chevron.l u chevron.r) = (n c epsilon_0 E_0^2 \/ 2) / (n n_"g" epsilon_0 E_0^2 \/ 2) = c / n_"g" $
    です。これは群速度です。電子に預けられたエネルギーまで全部数えると、エネルギーは、かたまり（パルス）と同じ速さで進みます。

    #strong[足りない分]　$epsilon = n^2 epsilon_0$ を定数のように扱うと、電場と磁場のエネルギーは等しく、合計の平均は $n^2 epsilon_0 E_0^2 \/ 2$ です。$chevron.l u chevron.r$ との差は
    $ (epsilon_0 E_0^2) / 2 (n n_"g" - n^2) = (epsilon_0 E_0^2) / 2 dot omega / 2 (upright(d) (n^2)) / (upright(d) omega) = (epsilon_0 E_0^2) / 2 dot (omega_upright(p)^2 omega^2) / (omega_0^2 - omega^2)^2 $
    です。(1) の $chevron.l u_"運動" chevron.r$ と比べると、ちょうど2倍です。

    #strong[なぜ足りなくなるのか]　$bold(E) dot bold(D) \/ 2$ は、電場をゆっくり強めるときに、電場がする仕事をためたものです。そのとき電子は動かないとみなせるので、運動エネルギーは入っていません。これが1つ目の不足です。

    2つ目は、ばねの伸びです。ゆっくりした電場では、ばねの力は電場の力とつり合います。振動する電子では、運動方程式のとおり、ばねは、電場の力とつり合うだけでなく、電子の向きを変えて往復させる分 $m omega^2 X$ も余分に引かなければなりません。$m omega_0^2 X = -e E_0 + m omega^2 X$ の両辺に $X \/ 4$ をかけると
    $ 1 / 4 m omega_0^2 X^2 = 1 / 4 (-e E_0) X + 1 / 4 m omega^2 X^2 $
    です。右辺の1つ目が $epsilon$ で数えてある分で、2つ目は運動エネルギーの平均と同じ大きさです。運動エネルギーそのものと、ばねの余分な伸びで、合わせて2倍になります（図1）。

    #zu([1], fig1, [$omega = omega_0 \/ 2$、$n = 1.5$ のときの、エネルギーの平均の内わけ（単位は $epsilon_0 E_0^2 \/ 4$）。上は4つの和で、$16 \/ 3$。下は、$epsilon$ を定数として数えた値。足りない分 $5 \/ 6$ は、運動エネルギー $5 \/ 12$ の2倍。])

    #kotae[エネルギーの進む速さは $c \/ n_"g"$（群速度）。足りない分は、電子の運動エネルギーの2倍。$epsilon$ を定数とする数え方には、電子の運動エネルギーと、往復させるための余分なばねの伸びが入っていない。]

    #strong[(3)]　抵抗があると、電気感受率は次の複素数になります。
    $ chi_upright(e) = omega_upright(p)^2 / (omega_0^2 - omega^2 - ii gamma omega) = (omega_upright(p)^2 (omega_0^2 - omega^2 + ii gamma omega)) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
    共鳴に近いので、$omega_0^2 - omega^2 = (omega_0 - omega)(omega_0 + omega)$ はほぼ $2 omega_0 (omega_0 - omega)$ です。これは $gamma omega$ よりずっと大きいので、分母の $gamma^2 omega^2$ は無視できます。$n$ が1に近い薄い気体では $kappa approx op("Im") chi_upright(e) \/ 2$ なので
    $ kappa approx (omega_upright(p)^2 gamma omega) / (2 (omega_0^2 - omega^2)^2) $
    です。強度は $ee^(-2 kappa k_0 L)$ 倍になり（$k_0 = omega \/ c$）、その指数は次のとおりです。
    $ 2 kappa k_0 L approx gamma L / c dot (omega_upright(p)^2 omega^2) / (omega_0^2 - omega^2)^2 $

    #strong[遅れ]　真空を通るときとの時間の差は $t_"d" = L n_"g" \/ c - L \/ c = (n_"g" - 1) L \/ c$ です。薄い気体では $n - 1 approx omega_upright(p)^2 \/ (2 (omega_0^2 - omega^2))$ なので
    $ n_"g" - 1 = (n - 1) + omega (upright(d) n) / (upright(d) omega) approx omega_upright(p)^2 / (2 (omega_0^2 - omega^2)) + (omega_upright(p)^2 omega^2) / (omega_0^2 - omega^2)^2 $
    です。1つ目の項は、2つ目の項の $(omega_0^2 - omega^2) \/ (2 omega^2) approx (omega_0 - omega) \/ omega_0$ 倍で、共鳴の近くでは無視できます。残った2つ目の項は、強度の指数に出てきた分数と同じなので
    $ 2 kappa k_0 L approx gamma (n_"g" - 1) L / c = gamma t_"d" $
    です。強度は $ee^(-gamma t_"d")$ 倍になります。

    #strong[エネルギーの言葉で]　光のエネルギーは群速度で進むので、長さ $L$ の中には、いつも面積 1 m² あたり $I L n_"g" \/ c$ のエネルギーがあります。$n approx 1$ なので、場のエネルギーは真空とほとんど同じ $I L \/ c$ です。残りの $I (n_"g" - 1) L \/ c = I t_"d"$ が、電子に預けられている分です。

    抵抗が電子から奪う仕事率は $m gamma dot(x)^2$ で、その平均は、運動エネルギーの平均の $2 gamma$ 倍です。共鳴の近くでは、運動エネルギーとばねのエネルギーの平均はほとんど同じなので、これは、電子に預けられたエネルギーの $gamma$ 倍です。電子に預けられているあいだだけ、エネルギーは1秒あたり $gamma$ の割合で失われます。預けられている時間の合計が $t_"d"$ なので、残るのは $ee^(-gamma t_"d")$ 倍です。

    数値では $gamma t_"d" = 6.0 times 10^7 times 10 times 10^(-9) = 0.60$ で、強度は $ee^(-0.60) approx 0.55$ 倍です。

    #kotae[$ee^(-gamma t_"d")$ 倍で、数値は 0.55 倍。光は、電子に預けられている時間 $t_"d"$ のあいだだけ遅れ、そのあいだだけ、$gamma$ の割合でエネルギーを失う。]
  ]
  #verify(
    unit: [$omega_upright(p)^2$、$omega_0^2$、$omega^2$ はどれも 1/s² なので、$omega_upright(p)^2 omega_0^2 \/ (omega_0^2 - omega^2)^2$ には単位がなく、1に足せます。$gamma t_"d"$ も (1/s) × s で単位がありません。],
    limit: [$omega -> 0$（とてもゆっくりした電場）では、運動エネルギーは0で、$n n_"g" -> n^2$ となり、$epsilon$ を定数とした数え方に戻ります。$omega_upright(p) -> 0$（電子がない）では、$chevron.l u chevron.r = epsilon_0 E_0^2 \/ 2$、速さは $c$ で、真空に戻ります。],
    number: [図1の場合（$omega = omega_0 \/ 2$、$n = 1.5$）は $omega_upright(p)^2 = 15 omega_0^2 \/ 16$ です。4つの和は $16 \/ 3$ で、$n n_"g" = 1 + (15 \/ 16) \/ (3 \/ 4)^2 = 8 \/ 3$ の2倍と一致します。$n_"g" = 16 \/ 9$ なので、エネルギーは $0.56 c$ で進み、位相速度 $0.67 c$ より遅くなります。],
  )
  #pitfall[
    #slip([(1) で、電場のエネルギーを $epsilon E^2 \/ 2$ として、さらに電子のエネルギーを足す], [$epsilon E^2 \/ 2$ には、ばねのエネルギーの一部が入っています。二重に数えることになります。], [$omega -> 0$ で確かめます。$n^2 = 2.25$ なら、和は $epsilon_0 E_0^2 \/ 2$ の 2.25 倍になるはずなのに、2.875 倍になります。])
    #slip([(2) で、場のエネルギーだけで割って、進む速さを求める], [エネルギーの一部は、いつも電子に預けられていて、場だけでは足りません。], [速さは $2 n c \/ (1 + n^2)$ となり、$n = 1.5$ で $0.92 c$ です。正常分散のパルスが、位相速度 $0.67 c$ より速く進むことになってしまいます。])
    #slip([(3) で、$t_"d"$ のかわりに、通りぬける時間の全体 $L n_"g" \/ c$ を使う], [抵抗がエネルギーを奪うのは、電子に預けられているあいだだけです。], [電子がない真空（$n_"g" = 1$）でも光が弱まる式になります。真空の 3 m は 10 ns で通るので、0.55 倍に弱まると答えることになります。])
  ]
  #further[
    エネルギーの進む速さを、場のエネルギーと強度の比で求める考え方は、金属の管の中を進む波でも使えます。そこでは、エネルギーを預ける電子はなくても、管の形のために群速度が $c$ より遅くなります（第24巻第8節「導波管」）。
  ]
]
