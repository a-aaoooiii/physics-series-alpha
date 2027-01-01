#import "/template/companion.typ": *

#solution([3], level: "kihon", title: [すれすれの角度で見ると、どんな面も鏡になる], aim: [面とのなす角を小さい量にとって反射率を1次まで求め、反射率が1に近づく理由を、インピーダンスの比で説明すること。], fuda: "24-2, 2-1", back: [第24巻第2節のフレネルの式と弦との対応、第2巻第1節の1次の近似])[
  #plan[$phi$ が小さいと、$cos theta_1$ は小さく、$n cos theta_2$ はほとんど変わりません。そこで、$r_upright(s)$ と $r_upright(p)$ の分子と分母を大きいほうの項で割り、「1に近い数どうしの割り算」の形にしてから、1次の近似を使います。(3) では、フレネルの式を弦の式と並べて、$Z_1$ と $Z_2$ にあたるものを見つけます。]
  #solve[
    #strong[(1)]　$cos theta_1 = cos(90 degree - phi) = sin phi$ で、$phi$ が小さいとき $sin phi approx phi$ なので、$cos theta_1 approx phi$ です。

    スネルの法則から $sin theta_2 = sin theta_1 \/ n$ です。$n cos theta_2 = sqrt(n^2 - n^2 sin^2 theta_2)$ に入れると
    $ n cos theta_2 = sqrt(n^2 - sin^2 theta_1) = sqrt(n^2 - 1 + cos^2 theta_1) approx sqrt(n^2 - 1) $
    です。$cos^2 theta_1 approx phi^2$ は2次の項なので、落としました。

    ここで $q = sqrt(n^2 - 1)$ とおきます。$r_upright(s)$ の分子と分母を $q$ で割ると
    $ r_upright(s) approx (phi - q) / (phi + q) = -(1 - phi \/ q) / (1 + phi \/ q) $
    です。$u$ が小さいとき、$1 \/ (1 + u) approx 1 - u$ なので、$(1 - u) \/ (1 + u) approx (1 - u)^2 approx 1 - 2 u$ です。これを $u = phi \/ q$ で使い、2乗してもう一度1次まで残すと、次のようになります。
    $ r_upright(s) approx -(1 - (2 phi) / q), quad R_upright(s) approx 1 - (4 phi) / q $

    p 偏光では、$cos theta_2 approx q \/ n$ なので
    $ r_upright(p) approx (n phi - q \/ n) / (n phi + q \/ n) = -(1 - n^2 phi \/ q) / (1 + n^2 phi \/ q) $
    です。s 偏光の式の $phi \/ q$ が $n^2 phi \/ q$ に変わっただけなので、$R_upright(p) approx 1 - 4 n^2 phi \/ q$ です。
    #kotae[$cos theta_1 = sin phi approx phi$、$n cos theta_2 = sqrt(n^2 - 1 + cos^2 theta_1) approx sqrt(n^2 - 1)$。\ $phi \/ sqrt(n^2 - 1)$（p では $n^2$ 倍）の1次まで残すと、示す式になる。]

    #strong[(2)]　$n^2 = 16 \/ 9$ なので、$sqrt(n^2 - 1) = sqrt(7) \/ 3 approx 0.883$ です。
    $ (4 phi) / sqrt(n^2 - 1) approx 0.080 / 0.883 approx 0.091, quad (4 n^2 phi) / sqrt(n^2 - 1) approx 16 / 9 times 0.091 approx 0.16 $
    これを1から引いて、$R_upright(s) approx 0.91$、$R_upright(p) approx 0.84$ です。自然光は2つの偏光を同じ強さで含むので、反射率は平均の約 0.87 です。

    垂直に当てたときの反射率は $((1 - n) \/ (1 + n))^2$ で、$n = 4 \/ 3$ では $1 \/ 49 approx 0.02$ です。すれすれでは、その40倍ほど明るく反射します。
    #kotae[$R_upright(s) approx 0.91$、$R_upright(p) approx 0.84$。自然光では約 0.87。]

    #strong[(3)]　$r_upright(s)$ の式は、弦の式の $Z_1$ を $cos theta_1$ に、$Z_2$ を $n cos theta_2$ に置きかえた形です。$phi -> 0$ では、$cos theta_1 -> 0$ ですが、$n cos theta_2$ は $sqrt(n^2 - 1)$ という0でない値に残ります。これは、軽い弦から、とても重い弦へ波が進む場合（$Z_1 \/ Z_2 -> 0$）と同じです。つなぎ目はほとんど動けず、波は、上下が逆になって、ほぼ同じ大きさではね返ります（比は $-1$ に近づきます）。

    場の言葉でも言えます。s 偏光の磁場の強さの、面にそった成分は $cos theta_1$ に比例します。すれすれではこの成分が0に近づくので、境目でつながる物質の中の場も0に近づき、エネルギーは中へほとんど入れません。$r_upright(p)$ も、$Z_1$ を $n cos theta_1$ に、$Z_2$ を $cos theta_2$ に置きかえた形で、同じことが起こります。$n$ の値は、$phi$ をどこまで小さくすれば反射率が1に近づくかを決めるだけです。

    1からの差は、p 偏光のほうが $n^2$ 倍大きくなります。$n > 1$ なので $R_upright(s) > R_upright(p)$ で、反射光には s 偏光が多く含まれます。
    #kotae[$cos theta_1 -> 0$ で、とても重い弦へ進む波（$Z_1 \/ Z_2 -> 0$）と同じになるから。反射光には s 偏光が多い。]
  ]
  #verify(
    limit: [近似が使えるのは、s 偏光では $phi \/ sqrt(n^2 - 1)$ が、p 偏光ではその $n^2$ 倍が、1よりずっと小さいときです。$n$ が1に近い物質では、その範囲がとても狭くなり、$n = 1$ では境目がないので反射しません。「$n$ がいくつでも」は、$n > 1$ を決めてから $phi -> 0$ とする、という意味です。],
    number: [近似をしない式に $phi = 0.020$ を入れると、$R_upright(s) approx 0.913$、$R_upright(p) approx 0.851$ です。近似との差は、s で 0.004、p で 0.012 です。$(1 - u)^2 \/ (1 + u)^2 approx 1 - 4 u + 8 u^2$ の落とした項 $8 u^2$（$u = phi \/ q$ か $n^2 phi \/ q$）は 0.004 と 0.013 で、差の大きさとほぼ合います。],
  )
  #pitfall[
    #slip([$phi$ を入射角と取りちがえ、$cos theta_1 approx 1 - phi^2 \/ 2 approx 1$ とする], [入射角は、面からではなく、法線から測ります。], [垂直に当てたときと同じ $R approx 0.02$ になり、すれすれの水面がまぶしいことと合いません。])
    #slip([$phi$ を度のまま入れて、$phi = 1.1$ とする], [$sin phi approx phi$ が成り立つのは、角をラジアンで測ったときです。], [$4 phi \/ sqrt(n^2 - 1) approx 5.0$ となり、$R_upright(s)$ が負になります。])
  ]
  #further[表面に細かいでこぼこのある紙も、すれすれの角度では鏡のように光ることがあります。高さ $h$ だけ違う2か所ではね返る光の道のりの差は、約 $2 h phi$ です。$h = 1$~μm のとき、垂直に当てると差は $2 h = 2$~μm で、光の波長（約 0.5 μm）の4倍もあります。$phi = 0.020$ なら 0.04 μm で、波長の10分の1より短く、位相がほとんどずれないからです。]
]
