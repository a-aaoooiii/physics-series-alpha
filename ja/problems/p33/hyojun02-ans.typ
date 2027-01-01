#import "/template/companion.typ": *

#solution([2], level: "hyojun", title: [コンデンサーにためたエネルギーは、どこにあるか], aim: [圧力と体積の組のかわりに、電圧と電荷の組で、自由エネルギーとマクスウェルの関係式を自分で作ること。温度一定でする仕事が、$U$ と熱にどう分かれるかを読むこと。], fuda: "33-2, 33-3, 18-3", back: [第2節のヘルムホルツの自由エネルギー、第3節のマクスウェルの関係式、第18巻第3節のコンデンサーのエネルギー])[
  #plan[
    $dif U = T dif S + phi dif q$ を、見なれた $dif U = T dif S - P dif V$ と並べると、$-P$ が $phi$ に、$V$ が $q$ に当たります。温度を一定に保つので、変数を $S$ から $T$ に取りかえた $F$ を使います。

    仕事は、温度を止めて $phi$ を $q$ で積分すれば出ます。熱は $T Delta S$ なので、測れないエントロピーの変化を、マクスウェルの関係式で、電圧の温度による変化に置きかえます。あとは第一法則です。
  ]
  #solve[
    #strong[(1)]　温度が一定なので、$C_upright(e)$ は、ためているあいだ変わりません。
    $ W_upright(e) = integral_0^q phi dif q' = integral_0^q q' / C_upright(e) dif q' = q^2 / (2 C_upright(e)) $

    $F = U - T S$ の全微分は、$dif (T S) = T dif S + S dif T$ を引いて
    $ dif F = T dif S + phi dif q - T dif S - S dif T = -S dif T + phi dif q $
    です。温度一定（$dif T = 0$）では $dif F = phi dif q$ で、右辺は外からする仕事そのものです。0から $q$ まで足し合わせると、$Delta F = W_upright(e)$ です。

    一方、$dif U$ には $T dif S$ の項が残ります。熱が出入りすれば、$Delta U$ は $W_upright(e)$ と等しくなりません。
    #kotae[$W_upright(e) = q^2 \/ (2 C_upright(e))$。温度一定では $dif F = phi dif q$ なので、$W_upright(e) = Delta F$。]

    #strong[(2)]　$dif F = -S dif T + phi dif q$ の2つの係数を、相手の変数で偏微分します。$F$ の2回の偏微分は、順序を入れかえても等しいので
    $ -((partial S) / (partial q))_T = ((partial phi) / (partial T))_q $
    です。右辺は、電荷を止めて温度だけを変えたときの、電圧の変化です。$phi = q \/ C_upright(e) (T)$ を $T$ で微分すると
    $ ((partial phi) / (partial T))_q = -q / C_upright(e)^2 (dif C_upright(e)) / (dif T) quad "より" quad ((partial S) / (partial q))_T = q / C_upright(e)^2 (dif C_upright(e)) / (dif T) $

    温度一定で可逆にためるので、入る熱は $T Delta S$ です。$q$ について0から積分すると、$q'$ の積分が $q^2 \/ 2$ になり
    $ Q = T / C_upright(e)^2 (dif C_upright(e)) / (dif T) dot q^2 / 2 = W_upright(e) dot T / C_upright(e) (dif C_upright(e)) / (dif T) $
    です。内部エネルギーの増加は、第一法則から、これに仕事を足したものです。
    $ Delta U = Q + W_upright(e) = W_upright(e) (1 + T / C_upright(e) (dif C_upright(e)) / (dif T)) $
    #kotae[$Q = W_upright(e) dot (T \/ C_upright(e)) dif C_upright(e) \/ upright(d) T$、$Delta U = W_upright(e) + Q$。]

    #strong[(3)]　$x = (T \/ C_upright(e)) dif C_upright(e) \/ upright(d) T$ とおくと、$Q = x W_upright(e)$、$Delta U = (1 + x) W_upright(e)$ です。
    - (ア)：$dif C_upright(e) \/ upright(d) T = 0$ なので $x = 0$ です。
    - (イ)：$C_upright(e) = k \/ T$（$k$ は定数）とおくと、$dif C_upright(e) \/ upright(d) T = -k \/ T^2 = -C_upright(e) \/ T$ なので $x = -1$ です。
    - (ウ)：$x = 298 times (-4.6 times 10^(-3)) approx -1.37$ です。

    #align(center, table(
      columns: 4,
      stroke: none,
      inset: (x: 11pt, y: 5pt),
      align: center + horizon,
      fill: (_, y) => if calc.even(y) and y > 0 { c.gray-l } else { none },
      table.hline(stroke: 0.8pt + c.ink),
      [], [仕事 $W_upright(e) = Delta F$], [入る熱 $Q$], [$Delta U$],
      table.hline(stroke: 0.5pt + c.sub),
      [(ア)], [1], [0], [1],
      [(イ)], [1], [$-1$], [0],
      [(ウ)], [1], [$-1.37$], [$-0.37$],
      table.hline(stroke: 0.8pt + c.ink),
    ))

    (ア) では、した仕事が、すべて $U$ の増加になります。(イ) では、した仕事が、すべて熱になって出ていきます。理想気体を温度一定で押し縮めるのと同じです。(ウ) の水では、した仕事より多くの熱が出ていき、$U$ は減ります。

    温度を保ったまま放電すると、同じ道を逆にたどります。このとき、充電のときに出ていった $1.37 W_upright(e)$ の熱が、熱源から戻ってきます。そのうち $W_upright(e)$ が仕事になり、残りの $0.37 W_upright(e)$ が、減っていた $U$ を元に戻します。
    #kotae[$Q$、$Delta U$ の順に、(ア) 0、1倍。(イ) $-1$、0倍。(ウ) 約 $-1.37$、$-0.37$ 倍。\ (ウ) の放電で取り出す仕事のもとは、熱源から入ってくる熱。]

    #strong[(4)]　熱を通さずに可逆に放電すると、系のエントロピーは変わりません。充電のときに熱が出ていったので、電荷をためた水のエントロピーは、同じ温度で電荷のない水より $1.37 W_upright(e) \/ T$ だけ小さくなっています。放電しきったあとも、この小さいエントロピーのままなので、水の温度は下がっています。

    温度の変化 $Delta T$ は小さいので、水 1 m³ の熱容量を $C$ とすると、エントロピーの変化は $C Delta T \/ T$ です。これが $-1.37 W_upright(e) \/ T$ に等しいので
    $ C Delta T = -1.37 W_upright(e) $
    です。温度を保つ放電なら熱源から入るはずだった熱を、水が自分の中から出した、と読めます。

    水 1 m³ あたりの $W_upright(e)$ を求めて、上の式に入れます。
    $ W_upright(e) = 1 / 2 times 78 times 8.85 times 10^(-12) times (1.0 times 10^7)^2 "J" approx 3.45 times 10^4 "J" $
    $ Delta T = -(1.37 times 3.45 times 10^4) / (4.2 times 10^6) "K" approx -0.011 "K" $
    #kotae[約 0.011 K 下がる。]
  ]
  #verify(
    unit: [$q^2 \/ C_upright(e)$ は C²/F で、F $=$ C/V なので C·V $=$ J です。$(T \/ C_upright(e)) dif C_upright(e) \/ upright(d) T$ には単位がありません。],
    limit: [静電容量が温度で変わらなければ、熱は0で、$Delta U = q^2 \/ (2 C_upright(e))$ です。コンデンサーのエネルギーを $q^2 \/ (2 C_upright(e))$ とする、いつもの言い方に戻ります。],
    number: [(4) を、エネルギーで確かめます。充電で $U$ は $0.37 W_upright(e)$ 減りました。熱を通さない放電では、仕事 $W_upright(e)$ を外にするので、さらにほぼ $W_upright(e)$ 減ります。合わせて $1.37 W_upright(e)$ の減少が、電荷のない水の $U$、つまり $C Delta T$ に等しく、上の式と合います。],
  )
  #pitfall[
    #slip([「ためたエネルギー $q^2 \/ (2 C_upright(e))$ の分だけ、$U$ が増えた」と決める], [それは、熱の出入りがないか、$C_upright(e)$ が温度で変わらないときです。温度を保つと、ふつうは熱が出入りします。], [水では $Delta U = +W_upright(e)$ となり、放電で熱源から熱が入ることと合いません。大きさだけでなく、符号まで違います。])
    #slip([$phi = q \/ C_upright(e)$ を $T$ で微分するとき、負の符号を落とす], [$C_upright(e)$ は分母にあるので、$C_upright(e)$ が増えると $phi$ は減ります。], [(イ) で $Q = +W_upright(e)$ となり、充電すると $S$ が増えることになります。$F$ の増加 $q^2 \/ (2 C_upright(e)) = q^2 T \/ (2 k)$ を直接 $T$ で微分すると、$Delta S = -q^2 \/ (2 k)$ で、$S$ は減るはずです。])
  ]
  #further[
    充電は熱を通さないようにして行い、温まった分の熱を外へ捨てます。それから熱を通さずに放電すると、はじめより冷えます。これをくり返せば、圧縮機のない冷却器になります。(4) の温度の変化は電場の2乗に比例するので、使うには、強い電場に耐え、静電容量が温度で大きく変わる物質が要ります。
  ]
]
