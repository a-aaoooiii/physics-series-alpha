#import "/template/companion.typ": *

#solution([3], level: "kihon", title: [走るコンデンサー：ポテンシャルと電場の倍率], aim: [電場は $phi$ の傾きだけでなく、$bold(A)$ の時間変化も合わせて決まることを、動くコンデンサーで確かめること。], fuda: "31-2, 31-5", back: [第2節の4元ポテンシャルとその変換、第5節の図の極板の縮み])[
  #plan[$phi'$ と $bold(A)'$ を変換してから、$x' = gamma (x - V t)$、$z' = z$ で S の座標に直します。そのあとで $bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$ を計算します。(b) では、$phi$ と $A_x$ が時刻も含むので、$partial bold(A) \/ partial t$ の項が残ります。]
  #solve[
    #strong[(1)]　$A'_x = 0$、$z' = z$ なので
    $ phi = gamma E_0 z, quad A_x = (gamma V E_0) / c^2 z, quad A_y = A_z = 0 $
    です。どちらも $z$ だけの関数です。$bold(A)$ は時刻によらないので、電場は $phi$ の傾きだけで決まり
    $ E_z = -(partial phi) / (partial z) = -gamma E_0, quad E_x = E_y = 0 $
    です。磁場は、$op("rot") bold(A)$ の $y$ 成分 $partial A_x \/ partial z - partial A_z \/ partial x$ だけが残り、次のようになります。
    $ B_y = (partial A_x) / (partial z) = (gamma V E_0) / c^2, quad B_x = B_z = 0 $
    #kotae[$bold(E) = (0, 0, -gamma E_0)$、$bold(B) = (0, gamma V E_0 \/ c^2, 0)$。]

    #strong[(2)]　S′ での面電荷密度は $sigma' = epsilon_0 E_0$ です。S では、極板が運動の向きに $1 \/ gamma$ に縮み、同じ電荷が狭い面積に集まるので、$sigma = gamma epsilon_0 E_0$ です。電場は $sigma \/ epsilon_0 = gamma E_0$ で、正の極板（上）から負の極板（下）へ、つまり $-z$ の向きです。

    動く極板の電荷は、電流になります。1秒に、流れに垂直な長さ1あたり $K = sigma V$ の電荷が通ります。上の極板の電流は $+x$ の向き、下の極板では $-x$ の向きです。右ねじの向きを考えると、極板のあいだでは、2枚とも $+y$ の向きの磁場をつくります。足し合わせると、$mu_0 epsilon_0 = 1 \/ c^2$ から
    $ B_y = 2 times (mu_0 K) / 2 = mu_0 gamma epsilon_0 E_0 V = (gamma V E_0) / c^2 $
    で、(1) と同じです。$gamma = 1.25$ を入れると、次の値になります。
    $ abs(E_z) = 1.25 times 10^4 "V/m", quad B_y = (1.25 times 0.60 times 1.0 times 10^4) / (3.0 times 10^8) "T" = 2.5 times 10^(-5) "T" $
    #kotae[$sigma = gamma epsilon_0 E_0$、$K = sigma V$ から、(1) と同じ電場と磁場になる。\ 電場は $1.25 times 10^4$~V/m、磁場は $2.5 times 10^(-5)$~T。]

    #strong[(3)]　$x' = gamma (x - V t)$ を入れると、$gamma$ がもう1つかかって
    $ phi = gamma phi' = gamma^2 E_0 (x - V t), quad A_x = (gamma^2 V E_0) / c^2 (x - V t) $
    です。$phi$ の傾きから出る分は
    $ -(partial phi) / (partial x) = -gamma^2 E_0 $
    で、大きさは $E_0$ の $gamma^2 = 1.5625$ 倍、およそ1.6倍です。ところが、$A_x$ は時刻とともに変わるので、こちらからも電場が出ます。
    $ -(partial A_x) / (partial t) = (gamma^2 V^2 E_0) / c^2 = +gamma^2 beta^2 E_0 $
    足し合わせると、$gamma^2 (1 - beta^2) = 1$ から
    $ E_x = -gamma^2 E_0 + gamma^2 beta^2 E_0 = -E_0 $
    で、電場は S′ と同じです。$A_x$ は $y$ にも $z$ にもよらないので、$op("rot") bold(A) = bold(0)$ で、磁場は0です。

    $phi$ の傾きが $gamma^2$ 倍になるのは、極板のあいだの $phi$ の差が $gamma$ 倍になり、しかも極板の間隔が $1 \/ gamma$ に縮むからです。しかし、電場は $phi$ の傾きだけでは決まりません。コンデンサーが通りすぎるとき、決まった点では $A_x$ が時刻とともに減っていき、その分の電場が逆の向きに加わります。$beta = 0.60$ では、$1.56 E_0$ のうち $0.56 E_0$ が打ち消されて、$E_0$ が残ります。
    #kotae[$-partial phi \/ partial x = -gamma^2 E_0$ で、大きさは約1.6倍。$bold(E) = (-E_0, 0, 0)$、$bold(B) = bold(0)$。\ 動くコンデンサーでは $A_x$ も時刻とともに変わり、$+gamma^2 beta^2 E_0$ の電場が加わるから。]
  ]
  #verify(
    limit: [$beta -> 0$ では $gamma -> 1$ で、(a) も (b) も、止まったコンデンサーの $phi = phi'$、$bold(A) = bold(0)$ に戻ります。],
    other: [$bold(V)$ に平行な電場は変わらず、垂直な電場は $gamma$ 倍になる、という電磁場の変換の法則とも合います。(b) では、極板が縮むのは間隔だけです。極板の面積は変わらないので、面電荷密度も電場も変わりません。],
  )
  #pitfall[
    #slip([(3) で、$E_x = -partial phi \/ partial x = -gamma^2 E_0$ とする], [$bold(E) = -nabla phi$ だけでよいのは、$bold(A)$ が時刻によらないときです。], [極板の面電荷密度は変わらないので、ガウスの法則から、電場は $sigma \/ epsilon_0 = E_0$ のままのはずです。(a) では $bold(A)$ が時刻によらないので、この誤りをしても同じ答えになり、気づけません。])
    #slip([$phi' = E_0 x'$ の $x'$ を、そのまま $x$ と書く], [$phi = gamma phi'$ のあとに、座標も S のものへ直す必要があります。], [$phi = gamma E_0 x$、$A_x = gamma V E_0 x \/ c^2$ となって時刻が消え、$E_x = -1.25 E_0$ が出ます。動いていくコンデンサーなのに、場所が時刻によらないのもおかしいとわかります。])
  ]
  #further[$phi$ と $bold(A)$ は、ゲージ変換で変えられます。(b) では、$chi = -gamma^2 V E_0 (x - V t)^2 \/ (2 c^2)$ を使うと、$A_x$ が0になり、$phi$ は $E_0 (x - V t)$ になります。このゲージでは、傾きだけで電場が決まります。「ポテンシャルが何倍か」はゲージによる量で、測れるのは電場と磁場のほうです。]
]
