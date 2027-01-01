#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：I = αt（t > 0）のときの中心の磁場。横は t/(b/c)、縦は B/(μ0α/2c)
#let fig-ramp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.85
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.4, 0), (5.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 3.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$B(t)$])
  // 今の電流を入れた値（破線）と、遅れた電流だけを入れた値（点線）
  line((0, 0), (sx, sy), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  line((sx, 0), (3.3 * sx, 2.3 * sy), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
  // 正しい磁場
  line((-0.35, 0), (sx, 0), stroke: (paint: c.blue, thickness: 1.7pt))
  line((sx, 0), (sx, sy), stroke: (paint: c.blue, thickness: 0.7pt))
  line((sx, sy), (3.3 * sx, 3.3 * sy), stroke: (paint: c.blue, thickness: 1.7pt))
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$b \/ c$])
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$mu_0 alpha \/ (2 c)$])
  content((2.35 * sx, 2.35 * sy + 0.18), anchor: "south-east", lab(fill: c.blue)[正しい磁場])
  content((0.12, 1.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[今の電流を\ 入れた値])
  content((2.75 * sx, 1.35 * sy), anchor: "north-west", lab(size: 8pt, fill: c.sub)[遅れた電流だけを\ 入れた値])
})

#solution([1], level: "hyojun", title: [輪の中心の磁場：遅れはどこで打ち消し合うか], aim: [遅れを入れたベクトルポテンシャルを、調べる点の近くで展開して磁場を求めること。遅れの1次の分が「変わる割合」の項と打ち消し合うことから、準定常の近似がよく合うわけを知ること。], fuda: "28-1, 19-5", back: [第1節の遅延ポテンシャルと準定常、第19巻第5節の円電流の磁場])[
  #plan[
    中心では、輪の向かい合う部分の分が打ち消し合って $bold(A) = bold(0)$ です。それでも磁場は0ではありません。磁場を決めるのは $bold(A)$ の値ではなく、場所による変わり方だからです。そこで、中心から少しずれた点の $bold(A)$ を、ずれ $s$ の1次まで求めます。$s$ は、分母の $R$ と、遅れ $R \/ c$ の両方に入っています。

    磁場は、小さな円にそった $bold(A)$ の線積分が、円を貫く磁束に等しいことから求めます。最後に、遅れた時刻の値を今の時刻のまわりで展開して、何が打ち消し合うかを見ます。
  ]
  #solve[
    #strong[(1)]　輪の上の点 $bold(r)'$ と、輪の小さな部分 $dif bold(l)'$ を、角 $phi'$ で表します。
    $ bold(r)' = b (cos phi', sin phi', 0), quad dif bold(l)' = b (-sin phi', cos phi', 0) dif phi' $
    この点から P までの距離は、$s$ の1次まで
    $ R = sqrt(b^2 - 2 b s cos phi' + s^2) approx b - s cos phi' $
    です。これを、分母と遅れのそれぞれに使います。
    $ 1 / R approx 1 / b (1 + s / b cos phi'), quad I(t - R / c) approx I(t_b) + dot(I)(t_b) (s cos phi') / c $
    2つ目の式は、P に近い側（$cos phi' > 0$）からは、$s cos phi' \/ c$ だけ新しい電流が届くことを表しています。2つをかけて $s$ の1次まで残すと
    $ (I(t - R \/ c)) / R approx (I(t_b)) / b + s / b [(I(t_b)) / b + (dot(I)(t_b)) / c] cos phi' $
    です。$bold(A)$ の $y$ 成分は、これに $b cos phi'$ をかけて積分したものです。$integral_0^(2 pi) cos phi' dif phi' = 0$、$integral_0^(2 pi) cos^2 phi' dif phi' = pi$ なので
    $ A_y = mu_0 / (4 pi) dot b dot s / b [(I(t_b)) / b + (dot(I)(t_b)) / c] pi = (mu_0 s) / 4 [(I(t_b)) / b + (dot(I)(t_b)) / c] $
    になります。$x$ 成分は、$sin phi'$ と $sin phi' cos phi'$ の1周の積分が0なので、0です。
    #kotae[$bold(A)$ は $+y$ の向きで、$A_y = (mu_0 s \/ 4) [I(t_b) \/ b + dot(I)(t_b) \/ c]$。]

    #strong[(2)]　輪は $z$ 軸のまわりに対称なので、中心から $s$ だけ離れた点では、どこでも $bold(A)$ は軸のまわりを回る向きで、同じ大きさです。$bold(B) = op("rot") bold(A)$ とストークスの定理から、半径 $s$ の円にそった $bold(A)$ の線積分は、円を貫く磁束です。$s$ が小さければ、円の中の磁場は中心の値 $B(t)$ とみてよいので
    $ 2 pi s A_y = pi s^2 B(t) quad "より" quad B(t) = (2 A_y) / s $
    です。(1) を入れて、$1 \/ b$ をくくり出します。
    $ B(t) = mu_0 / (2 b) [I(t_b) + b / c dot(I)(t_b)] $
    電流が時刻によらなければ $dot(I) = 0$ で、$mu_0 I \/ (2 b)$ に戻ります。
    #kotae[$B(t) = (mu_0 \/ 2 b) [I(t_b) + (b \/ c) dot(I)(t_b)]$。遅れた電流のほかに、変わる割合の項がつく。]

    #strong[(3)]　時刻 $b \/ c$ までは $t_b < 0$ です。$I(t_b)$ も $dot(I)(t_b)$ も0なので、$B = 0$ です。時刻 $b \/ c$ よりあとでは、$I(t_b)$ が $alpha (t - b \/ c)$、$dot(I)(t_b)$ が $alpha$ なので
    $ B(t) = mu_0 / (2 b) [alpha (t - b / c) + b / c alpha] = (mu_0 alpha t) / (2 b) $
    です。遅れの分 $-alpha b \/ c$ を、2つ目の項がちょうど打ち消しました。グラフは図2のとおりで、時刻 $b \/ c$ に0から $mu_0 alpha \/ (2 c)$ へとび上がり、そのあとは原点を通る直線の上を進みます。

    中心に届いている情報は、時刻 $t_b$ の電流と、そのときの増え方の2つです。(2) のかっこの中の $I(t_b) + (b \/ c) dot(I)(t_b)$ は、「この増え方が $b \/ c$ のあいだ続いたら」として、今の電流を言い当てた値です。増え方が変わらなければ、この予想が当たるので、今の電流を入れた値と同じになります。

    知らせが速さ $c$ で届いていることは、増え方が変わるところでわかります。電流が流れ始めても、時刻 $b \/ c$ までは中心の磁場は0のままです。途中で電流を止めても、中心の磁場は、$b \/ c$ のあいだは何もなかったように増え続けます。
    #kotae[$t < b \/ c$ では0、$t > b \/ c$ では $mu_0 alpha t \/ (2 b)$（図2）。届いた古い値と増え方から今の値を言い当てているだけで、変化の知らせは $b \/ c$ だけ遅れる。]
    #zu([2], fig-ramp, [時刻0から $I = alpha t$ で電流を増やしたときの、中心の磁場（青）。橙の破線は今の電流を入れた値で、$t > b \/ c$ では青と重なる。灰色の点線は、遅れた電流だけを入れた値。])

    #strong[(4)]　$epsilon = b \/ c$ とおき、時刻 $t$ のまわりで $epsilon$ の2次まで展開します。右辺の $I$ とその微分は、時刻 $t$ の値です。
    $ I(t - epsilon) approx I - epsilon dot(I) + 1 / 2 epsilon^2 dot.double(I), quad epsilon dot(I)(t - epsilon) approx epsilon dot(I) - epsilon^2 dot.double(I) $
    足すと $epsilon dot(I)$ が消えます。
    $ B(t) approx mu_0 / (2 b) [I(t) - 1 / 2 (b / c)^2 dot.double(I)(t)] $
    今の電流を入れた値からのずれは、$b \/ c$ の1次ではなく、2次から始まります。

    30 MHz の波の波長は $lambda = c \/ f = 10$~m なので、正弦波の電流では
    $ (omega b) / c = (2 pi b) / lambda = (2 pi times 0.10) / 10 approx 0.063 $
    です。遅れた電流だけを入れた式は、$(b \/ c) dot(I)(t_b)$ の項を落としたものです。落とした項の振れ幅は $(omega b \/ c) I_0 approx 0.063 I_0$ なので、ずれは 6.3% です。今の電流を入れた式のずれの振れ幅は、$dot.double(I)$ の振れ幅が $omega^2 I_0$ なので
    $ 1 / 2 ((omega b) / c)^2 I_0 approx 1 / 2 times 0.063^2 I_0 approx 0.0020 I_0 $
    で、0.20% です。電流だけを遅らせると、かえって30倍ほど悪くなります。準定常の近似がよく合うのは、遅れが小さいからというだけでなく、遅れの1次の分が打ち消し合うからです。
    #kotae[ずれは $-(mu_0 \/ 2 b) (b^2 \/ 2 c^2) dot.double(I)(t)$。遅れた電流では 6.3%、今の電流では 0.20%。]
  ]
  #verify(
    unit: [$(b \/ c) dot(I)$ は、s に A/s をかけて A で、$I$ とそろいます。$mu_0 alpha \/ (2 c)$ は、$alpha b \/ c$ が A なので、$mu_0 I \/ (2 b)$ と同じ単位です。],
    limit: [$c$ が限りなく大きいと、$t_b -> t$、$b \/ c -> 0$ で、各時刻の電流を入れた円電流の式になります。],
    number: [$I = I_0 cos omega t$ なら、(2) のかっこの中は $I_0 [cos omega t_b - (omega b \/ c) sin omega t_b]$ で、振れ幅は $I_0 sqrt(1 + (omega b \/ c)^2)$ です。$omega b \/ c = 0.063$ では $1.0020 I_0$ となり、(4) の 0.20% と合います。],
  )
  #pitfall[
    #slip([$bold(A)$ は中心で0だから、磁場も0とする], [磁場は $bold(A)$ の回転で、値ではなく変わり方で決まります。中心の両側で $bold(A)$ の向きが逆なので、変わり方は0ではありません。], [電流が一定の場合に、円電流の磁場 $mu_0 I \/ (2 b)$ が出ないので気づけます。])
    #slip([$1 \/ R$ だけを展開し、遅れの中の $R$ は $b$ のままにする], [どちらの $R$ も $s cos phi'$ だけ変わるので、$s$ の1次の項が両方から出ます。], [$B = mu_0 I(t_b) \/ (2 b)$ になります。電流が一定なら正しい値になるので、(2) の確かめでは気づけません。(3) で、$t = 2 b \/ c$ の磁場が正しい値の半分になります。])
    #slip([(3) の結果から「磁場は遅れない」と結論する], [$dot(I)$ が一定のときだけ、予想が当たります。], [$t < b \/ c$ の磁場を調べます。今の電流 $alpha t$ は0ではないのに、磁場は0です。])
  ]
  #further[
    (4) の展開を3次まで進めると、磁場に $mu_0 b^2 dot.triple(I) \/ (6 c^3)$ の項が加わり、これは輪の中のどこでも同じ値です。正弦波の電流では、この磁場の変化が、輪に次の起電力をつくります。
    $ -pi b^2 (mu_0 b^2) / (6 c^3) (dif^4 I) / (dif t^4) = -(mu_0 pi b^4 omega^4) / (6 c^3) I $
    $I$ にかかる係数は、小さな輪の放射抵抗そのものです。輪は、自分がつくった場の遅れを通して、放射する分の電力を電源から引き出しています。
  ]
]
