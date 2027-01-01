#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：入れる幅 τ と、届く幅 τ_L = √(τ² + (T²/τ)²)。T = √(|β|L) = 43.7 ps。破線は τ_L = τ、点線は τ_L = T²/τ
#let TT = 43.7
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.029
  let f(t) = calc.sqrt(t * t + calc.pow(TT * TT / t, 2))
  xy-axes(x0: 0, x1: 150, y0: 0, y1: 150, sx: s, sy: s, xt: (50, 100), yt: (50, 100), xl: [入れる幅 $tau$（ps）], yl: [届く幅 $tau_L$（ps）])
  line((0, 0), (142 * s, 142 * s), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(t => TT * TT / t, 13.2, 150, sx: s, sy: s, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dotted"))
  fplot(f, 13.4, 145, sx: s, sy: s, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  let m = (TT * s, TT * calc.sqrt(2) * s)
  circle(m, radius: 0.07, fill: c.red, stroke: none)
  line((m.at(0), 0), m, stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  line((0, m.at(1)), m, stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  content((60 * s, 132 * s), anchor: "south", lab(size: 8pt, fill: c.red)[いちばん短い])
  content((60 * s, 130 * s), anchor: "north", lab(size: 8pt, fill: c.red)[$tau = 44$、$tau_L = 62$])
  line((m.at(0) + 0.03, m.at(1) + 0.12), (56 * s, 113 * s), stroke: 0.4pt + c.red)
  content((112 * s, 100 * s), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$tau_L = tau$])
  content((100 * s, 22 * s), anchor: "south-west", lab(size: 8pt, fill: c.orange)[到着のずれ $abs(beta) L \/ tau$])
})

#solution([5], level: "hatten", title: [いちばん短いまま届くパルス], aim: [パルスを振動数の成分に分けて進ませ、2次の項まで入れて足し直すこと。短いパルスほど広がりやすいという競り合いから、いちばんよい幅を決めること。], fuda: "10-7, 23-5, 23-7", back: [第10巻第7節のガウス関数のフーリエ変換と幅の反比例関係、第23巻第5節の強度、第7節の群屈折率とパルスの広がり])[
  #plan[
    ファイバーの中では、角振動数 $omega$ の成分は $ee^(ii (k(omega) z - omega t))$ の形で、それぞれ別々に進みます。そこで、入口のパルスを成分に分け、成分ごとに $ee^(ii k(omega) L)$ をかけてから足し直します。使ってよい積分の式が、分けるときと足し直すときの両方で使えます。

    2次の項は、積分の指数の $Omega^2$ の係数を複素数に変えるだけです。大きさを決めるのは指数の実部なので、係数の逆数の実部を取り出すと、幅が決まります。
  ]
  #solve[
    #strong[(1)]　まず、入口の包絡線を成分に分けます。使ってよい式で $q = tau^2 \/ 2$、$s = t$ とおくと、右辺は $(sqrt(2 pi) \/ tau) ee^(-t^2 \/ (2 tau^2))$ です。両辺に $tau \/ sqrt(2 pi)$ をかけると
    $ ee^(-t^2 \/ (2 tau^2)) = tau / sqrt(2 pi) integral_(-infinity)^infinity ee^(-tau^2 Omega^2 \/ 2) ee^(-ii Omega t) dif Omega $
    です。入口の電場は、これに $E_0 ee^(-ii macron(omega) t)$ をかけたものの実部なので、角振動数 $macron(omega) + Omega$ の成分を、重み $ee^(-tau^2 Omega^2 \/ 2)$ で足したものです。

    それぞれの成分は、長さ $L$ を進むと $ee^(ii k(macron(omega) + Omega) L)$ 倍になります。$k(macron(omega) + Omega) = macron(k) + Omega \/ v_"g" + beta Omega^2 \/ 2$ を入れ、$Omega$ によらない因子を外に出すと、$z = L$ の電場は、次の式の実部です。
    $ E_0 ee^(ii (macron(k) L - macron(omega) t)) tau / sqrt(2 pi) integral_(-infinity)^infinity ee^(-tau^2 Omega^2 \/ 2 + ii beta L Omega^2 \/ 2) ee^(-ii Omega (t - L \/ v_"g")) dif Omega $

    $Omega$ の1次の項は、時刻を $t - L \/ v_"g"$ にずらしただけです。これを $s$ とおきます。$Omega^2$ の項は、まとめて $-q Omega^2$、$q = (tau^2 - ii beta L) \/ 2$ と書けます。$q$ の実部 $tau^2 \/ 2$ は正なので、同じ式がもう一度使えて、$sqrt(pi \/ q)$ と $4 q$ を計算すると、電場は次の式の実部になります。
    $ E_0 ee^(ii (macron(k) L - macron(omega) t)) tau / sqrt(tau^2 - ii beta L) ee^(-s^2 \/ (2 (tau^2 - ii beta L))) $

    #strong[包絡線の大きさ]　はじめの $ee^(ii (macron(k) L - macron(omega) t))$ は細かい振動で、残りが包絡線です。大きさ（絶対値）を決めるのは、指数の実部です。分母と分子に $tau^2 + ii beta L$ をかけると
    $ 1 / (tau^2 - ii beta L) = (tau^2 + ii beta L) / (tau^4 + beta^2 L^2), quad "実部は" quad tau^2 / (tau^4 + beta^2 L^2) = 1 / (tau^2 + (beta L \/ tau)^2) $
    です。虚部は絶対値1の位相になるだけで、大きさには影響しません。そこで
    $ tau_L = sqrt(tau^2 + ((beta L) / tau)^2) $
    とおくと、指数の部分の大きさは $ee^(-s^2 \/ (2 tau_L^2))$ です。

    前の係数の大きさも求めます。$abs(tau^2 - ii beta L) = sqrt(tau^4 + beta^2 L^2) = tau tau_L$ を使うと
    $ abs(tau / sqrt(tau^2 - ii beta L)) = tau / sqrt(tau tau_L) = sqrt(tau / tau_L) $
    です。包絡線の大きさは $E_0 sqrt(tau \/ tau_L) ee^(-s^2 \/ (2 tau_L^2))$ で、入口と同じ形のまま、幅が $tau_L$ に広がり、頂点は低くなります。

    #kotae[包絡線の大きさは $E_0 sqrt(tau \/ tau_L) ee^(-s^2 \/ (2 tau_L^2))$、$s = t - L \/ v_"g"$。頂点が届く時刻は $L \/ v_"g"$、幅は $tau_L = sqrt(tau^2 + (beta L \/ tau)^2)$。]

    #strong[(2)]　$tau_L^2 = tau^2 + (beta L)^2 \/ tau^2$ をいちばん小さくする $tau$ を探します。2つの項は、どちらも正で、積が $(beta L)^2$ と一定です。そこで、2乗の形を作ると
    $ tau_L^2 = (tau - (abs(beta) L) / tau)^2 + 2 abs(beta) L $
    です。2乗は0以上なので、いちばん小さいのは $tau = abs(beta) L \/ tau$、つまり $tau = sqrt(abs(beta) L)$ のときです。届く幅は、次のようになります。
    $ tau_L = sqrt(2 abs(beta) L) = sqrt(2) tau $

    #strong[短くするとなぜ広がるのか]　パルスの幅と、含まれる角振動数の範囲は、反比例します。(1) で見たとおり、成分の重み $ee^(-tau^2 Omega^2 \/ 2)$ の幅は $1 \/ tau$ です。短いパルスほど、広い範囲の角振動数を含みます。

    角振動数が $Omega$ だけ違う成分は、$k$ の傾き $1 \/ v_"g" + beta Omega$ が違うので、到着の時刻が $beta L Omega$ だけずれます。$Omega$ の幅が $1 \/ tau$ なら、到着の時刻は $abs(beta) L \/ tau$ の幅に散らばります。$tau_L^2$ の2つ目の項は、この散らばりの2乗です。

    入れるパルスを短くすると、はじめの幅は小さくなりますが、散らばりはそれに反比例して大きくなります（図1）。2つがちょうど等しくなる $tau = sqrt(abs(beta) L)$ より短くすると、散らばりのほうが勝って、かえって広がって届きます。

    #zu([1], fig1, [(3) の数値（$sqrt(abs(beta) L) = 44$~ps）での、入れる幅と届く幅の関係（青）。長いパルスでは $tau_L$ はもとの幅 $tau$（破線）に近く、短いパルスでは到着のずれ $abs(beta) L \/ tau$（点線）に近い。2つが交わる幅で入れると、届く幅がいちばん短い。])

    #kotae[$tau = sqrt(abs(beta) L)$ で、届く幅は入れた幅の $sqrt(2)$ 倍。\
    短くしすぎると、含まれる角振動数の範囲が広がり、成分ごとの到着のずれが大きくなる。]

    #strong[(3)]　$k(omega)$ を $omega$ で1回微分すると群速度の逆数 $1 \/ v_"g" = n_"g" \/ c$ なので、もう1回微分すると、$beta = (1 \/ c) upright(d) n_"g" \/ upright(d) omega$ です。$lambda = 2 pi c \/ omega$ から $upright(d) lambda \/ upright(d) omega = -2 pi c \/ omega^2 = -lambda^2 \/ (2 pi c)$ なので、合成関数の微分から、次のようになります。
    $ beta = 1 / c (upright(d) n_"g") / (upright(d) lambda) (upright(d) lambda) / (upright(d) omega) = -lambda^2 / (2 pi c^2) (upright(d) n_"g") / (upright(d) lambda) $

    数値を入れます。$4.5 times 10^(-3) space "μm"^(-1) = 4.5 times 10^3 space "m"^(-1)$ に注意すると
    $ beta = -(1.55 times 10^(-6))^2 / (2 pi times (3.00 times 10^8)^2) times 4.5 times 10^3 approx -1.9 times 10^(-26) space "s"^2"/m" $
    です。$L = 100$~km では $abs(beta) L approx 1.91 times 10^(-21) space "s"^2$ なので、いちばんよい幅と、届く幅は、次のとおりです。
    $ tau = sqrt(1.91 times 10^(-21)) approx 4.4 times 10^(-11) "s" = 44 "ps", quad tau_L = sqrt(2) tau approx 62 "ps" $

    間隔は $4 tau_L approx 2.5 times 10^(-10)$~s なので、1秒に送れるのは約 $4.0 times 10^9$ 個です。まん中は、どちらの頂点からも $s = 2 tau_L$ だけ離れています。パルス1個の振幅は、そこで頂点の $ee^(-(2 tau_L)^2 \/ (2 tau_L^2)) = ee^(-2)$ 倍、強度はその2乗の $ee^(-4) approx 0.018$ 倍です。となりのパルスとは、はっきり見分けられます。

    #strong[先に着く成分]　成分の到着の時刻は $L (1 \/ v_"g" + beta Omega)$ です。$beta < 0$ なので、$Omega$ が大きい、つまり振動数の高い（波長の短い）成分ほど早く着きます。$upright(d) n_"g" \/ upright(d) lambda > 0$ で、波長の短いほうが群屈折率が小さい、つまり速いことと合っています。

    #kotae[$beta = -(lambda^2 \/ (2 pi c^2)) upright(d) n_"g" \/ upright(d) lambda approx -1.9 times 10^(-26) space "s"^2"/m"$。44 ps で入れて 62 ps で届き、1秒に約 $4.0 times 10^9$ 個。まん中の強度は頂点の 0.018 倍。先に着くのは、振動数の高い成分。]
  ]
  #verify(
    unit: [$beta$ は $k$（1/m）を $omega$（1/s）で2回微分したものなので s²/m です。$beta L \/ tau$ は (s²/m) × m ÷ s = s で、幅とそろいます。],
    limit: [$L -> 0$ でも $beta -> 0$ でも $tau_L = tau$ で、形は変わりません。$L$ が大きいと $tau_L approx abs(beta) L \/ tau$ で、広がりは距離に比例し、短いパルスほど大きくなります。],
    number: [吸収がないので、強度を時刻で積分したもの（パルス1個のエネルギー）は変わらないはずです。頂点の強度は $tau \/ tau_L$ 倍、幅は $tau_L \/ tau$ 倍なので、かけると1で、合っています。また、$macron(omega) tau approx 1.2 times 10^15 times 4.4 times 10^(-11) approx 5 times 10^4$ は、1よりずっと大きい値です。重み $ee^(-tau^2 Omega^2 \/ 2)$ が残るのは、$abs(Omega)$ が $1 \/ tau$ の数倍までです。それは $macron(omega)$ よりずっと小さいので、$macron(omega)$ のすぐ近くで成り立つ、問題文の $k(omega)$ の式を使えます。],
  )
  #pitfall[
    #slip([(1) で、もとの幅と到着のずれをそのまま足して、$tau_L = tau + abs(beta) L \/ tau$ とする], [ガウス関数の指数の実部をとると、足されるのは幅の2乗です。], [いちばんよい $tau$ は同じ 44 ps になるので、そこでは気づけません。届く幅は 87 ps、1秒に送れる数は $2.9 times 10^9$ 個になります。$tau_L^2 = tau^2 + (beta L \/ tau)^2$ に同じ $tau$ を入れ直すと、食いちがいがわかります。])
    #slip([(3) で、$upright(d) n_"g" \/ upright(d) lambda$ の単位を直さず、$4.5 times 10^(-3) space "m"^(-1)$ として計算する], [1 μm あたりの変化は、1 m あたりでは $10^6$ 倍です。], [いちばんよい幅が、1000 分の1の $4.4 times 10^(-14)$~s になります。そのあいだに電場が 10 回ほどしか振動しない、とても短いパルスなので、見直すきっかけになります。])
    #slip([(3) のまん中の強度を、振幅の $ee^(-2) approx 0.14$ 倍のまま答える], [$tau$ は電場の包絡線の幅で、強度は振幅の2乗です。], [$ee^(-2)$ と、問題文の $ee^(-4)$ を見比べると気づけます。])
  ]
  #further[
    $beta$ の符号が逆のファイバーをつなぎ、2本の $beta L$ の和を0にすると、$tau_L = tau$ に戻せます。同じ形の式で広がる粒子の波は、第38巻第10節「運動量表示と波束」で見ます。
  ]
]
