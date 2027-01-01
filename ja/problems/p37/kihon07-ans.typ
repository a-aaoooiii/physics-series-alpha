#import "/template/companion.typ": *

#solution([7], level: "kihon", title: [3つの測定、2つの係数], aim: [理論の係数の数と測れる量の数を比べて、係数によらない関係を見つけ、2つの測定から3つ目を予言すること。], fuda: "37-7", back: [第7節の秩序変数・磁化率・熱容量のとび])[
  #plan[$T_upright(c)$ の近くの形を決める係数は $a_0$ と $b$ の2つだけなのに、測れる量は3つあります。だから、3つのあいだには関係が1つあるはずです。(1) でそれぞれを $a_0$、$b$ で表し、$a_0$ と $b$ を消します。(3) では、目盛りの取り方を変えても、熱の測定値は変わらないことに注目します。]
  #solve[
    #strong[(1)]　$h = 0$ で $f$ が最小になる条件は $2 a_0 (T - T_upright(c)) m + 4 b m^3 = 0$ です。$T < T_upright(c)$ の谷は $m != 0$ なので、両辺を $2 m$ で割って $m^2$ について解きます。
    $ m_0^2 = a_0 / (2 b) (T_upright(c) - T), quad s_1 = a_0 / (2 b) $

    $T > T_upright(c)$ では $m$ が小さいので、磁場があるときの条件 $2 a_0 (T - T_upright(c)) m + 4 b m^3 = h$ の $m^3$ の項を落とせます。残りは $m$ と $h$ の比例の式なので、$1 \/ chi = h \/ m$ がそのまま読めます。
    $ 1 / chi = 2 a_0 (T - T_upright(c)), quad s_2 = 2 a_0 $

    熱容量のとびは、谷の底の $f$ から求めます。$m_0^2$ を $f$ に入れると、$T < T_upright(c)$ では
    $ f = f_0 - (a_0^2 (T_upright(c) - T)^2) / (4 b) $
    です。第2項を $T$ で2回微分すると $-a_0^2 \/ (2 b)$ です。$-T$ をかけると、$T_upright(c)$ のすぐ下では、熱容量が $Delta c = T_upright(c) a_0^2 \/ (2 b)$ だけ余分に加わることがわかります。

    $a_0 = s_2 \/ 2$ と $a_0 \/ (2 b) = s_1$ を使って、$a_0$ と $b$ を消します。
    $ Delta c = T_upright(c) dot a_0 dot a_0 / (2 b) = T_upright(c) dot s_2 / 2 dot s_1 = 1 / 2 T_upright(c) s_1 s_2 $
    #kotae[$s_1 = a_0 \/ (2 b)$、$s_2 = 2 a_0$、$Delta c = T_upright(c) a_0^2 \/ (2 b)$。消すと $Delta c = (1 \/ 2) T_upright(c) s_1 s_2$。]

    #strong[(2)]　測定値から傾きを求めます。
    $ s_1 = 0.20^2 / (400 - 396) "/K" = 0.010 "/K", quad s_2 = (2.0 times 10^(-22)) / (410 - 400) "J/K" = 2.0 times 10^(-23) "J/K" $
    したがって
    $ Delta c = 1 / 2 times 400 times 0.010 times 2.0 times 10^(-23) "J/K" = 4.0 times 10^(-23) "J/K" $
    です。1 mol あたりでは、$N_upright(A)$ をかけて約 24 J/(mol·K) です。
    #kotae[1つあたり $4.0 times 10^(-23)$~J/K、1 mol あたり約 24 J/(mol·K)。]

    #strong[(3)]　$m'_0^2 = lambda^2 m_0^2$ なので、$s_1$ は $lambda^2$ 倍になります。$chi' = partial m' \/ partial h' = lambda^2 chi$ なので、$1 \/ chi'$ の傾き $s_2$ は $1 \/ lambda^2$ 倍です。

    一方、$Delta c$ は、温度を上げるのに要る熱から決まる量です。秩序変数にどんな目盛りをつけたかとは関係がないので、$lambda$ が残ってはいけません。$s_1$ や $s_2$ が片方だけで現れると、$lambda^2$ や $1 \/ lambda^2$ が残ってしまいます。2つが積 $s_1 s_2$ の形で現れれば、$lambda$ は打ち消し合います。(1) の答えは、たしかにこの形です。
    #kotae[$s_1$ は $lambda^2$ 倍、$s_2$ は $1 \/ lambda^2$ 倍。\ 熱の測定値は秩序変数の目盛りによらないので、$lambda$ が打ち消し合う積 $s_1 s_2$ でしか入れない。]
  ]
  #verify(
    unit: [$m$ に単位がないので、$s_1$ は 1/K、$chi$ は 1/J なので、$s_2$ は J/K です。$T_upright(c) s_1 s_2$ は K × (1/K) × (J/K) で J/K となり、熱容量の単位です。],
    number: [平均場近似では、$m_0^2 = 3 (T_upright(c) - T) \/ T_upright(c)$ から $s_1 = 3 \/ T_upright(c)$、$1 \/ chi = k_upright(B) (T - T_upright(c))$ から $s_2 = k_upright(B)$ です。
      $ Delta c = 1 / 2 T_upright(c) times 3 / T_upright(c) times k_upright(B) = 3 / 2 k_upright(B) $
      これは、平均場近似の熱容量のとびとして知っている値です。],
  )
  #pitfall[
    #slip([$m_0^2$ ではなく、$m_0$ を温度の差で割って傾きにする], [ランダウ理論で温度の1次式になるのは、$m_0$ ではなく $m_0^2$ です。], [$0.20 \/ 4 = 0.050$ から $Delta c = 2.0 times 10^(-22)$~J/K と5倍になります。$m$ には単位がないので、単位では気づけません。目盛りを $lambda$ 倍すると傾きが $lambda$ 倍になり、$s_2$ との積に $1 \/ lambda$ が残ることで気づけます。])
    #slip([$T_upright(c)$ より下で測った $1 \/ chi$ の傾きを、$s_2$ に使う], [下側では $1 \/ chi = 4 a_0 (T_upright(c) - T)$ で、傾きの大きさが上側の2倍です。], [$Delta c$ も2倍になります。平均場近似の値で試すと $3 k_upright(B)$ になり、$(3 \/ 2) k_upright(B)$ と合いません。])
  ]
  #further[$T_upright(c)$ のごく近くではランダウ理論がずれ、$m_0^2$ も $1 \/ chi$ も、温度の1次式ではなくなります。それでも、$m_0^2 times (1 \/ chi)$ は目盛りの取り方によらず、自由エネルギーと同じ単位をもちます。この積と、自由エネルギーのうち $T_upright(c)$ でふるまいの変わる分が、同じべきで変わるとみなすと、臨界指数のあいだの関係 $alpha + 2 beta + gamma = 2$ が出ます。]
]
