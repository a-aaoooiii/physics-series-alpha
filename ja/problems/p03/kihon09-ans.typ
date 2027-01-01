#import "/template/companion.typ": *

#solution([9], level: "kihon", title: [共鳴の山から、装置の中身を読む], aim: [共鳴の山の位置・幅・高さの3つから、装置の3つの量 $k$、$m$、$b$ を読み戻せるようにすること。], fuda: "3-10, 3-8", back: [第10節の共鳴の幅と Q値、第8節の減衰振動の振れ幅])[
  #plan[最大の半分になるのは、分母が2になるところです。小さいほうの角振動数で成り立つ式に、2つの差が $gamma$ であることを入れると、$omega_0$ が2つの積で書けます。山の高さ $F_0^2 \/ (2 m gamma)$ は、$m gamma = b$ なので $b$ だけで決まります。$b$ と $gamma$ から $m$、$m$ と $omega_0$ から $k$ の順に求めます。]
  #solve[
    #strong[(1)]　半分になるのは $((omega_0^2 - omega^2) \/ (gamma omega))^2 = 1$ のとき、つまり $omega_0^2 - omega^2$ が $gamma omega$ か $-gamma omega$ のときです。$gamma omega$ のほうは $omega < omega_0$、$-gamma omega$ のほうは $omega > omega_0$ なので、小さいほうの $omega_-$ は
    $ omega_0^2 - omega_-^2 = gamma omega_- $
    を満たします。$gamma$ に $omega_+ - omega_-$ を入れて、$omega_0^2$ について解くと、$omega_-^2$ が打ち消し合います。
    $ omega_0^2 = omega_-^2 + (omega_+ - omega_-) omega_- = omega_+ omega_- $

    真ん中の値 $(omega_+ + omega_-) \/ 2$ とは、2乗どうしを引き算して比べます。
    $ ((omega_+ + omega_-) / 2)^2 - omega_+ omega_- = ((omega_+ - omega_-) / 2)^2 = gamma^2 / 4 > 0 $
    真ん中の値の2乗のほうが $omega_0^2$ より大きいので、$omega_0$ は真ん中より小さくなります。
    #kotae[$omega_+ omega_- = omega_0^2$。\ 真ん中の値の2乗は、$omega_0^2$ より $gamma^2 \/ 4$ だけ大きいので、$omega_0$ は真ん中より小さい。]

    #strong[(2)]　山の位置と幅から
    $ omega_0 = sqrt(8.1 times 10.0) = sqrt(81) = 9.0 "rad/s", quad gamma = 10.0 - 8.1 = 1.9 "1/s", quad Q = omega_0 / gamma approx 4.7 $
    です。$P_"max" = F_0^2 \/ (2 m gamma)$ の $m gamma$ は $b$ なので、山の高さから
    $ b = F_0^2 / (2 P_"max") = 0.38^2 / (2 times 0.19) = 0.38 "kg/s" $
    です。あとは、$gamma = b \/ m$ と $omega_0^2 = k \/ m$ を使います。
    $ m = b / gamma = 0.38 / 1.9 = 0.20 "kg", quad k = m omega_0^2 = 0.20 times 81 approx 16 "N/m" $
    #kotae[$omega_0 = 9.0$~rad/s、$gamma = 1.9$~1/s、$Q approx 4.7$、\ $b = 0.38$~kg/s、$m = 0.20$~kg、$k approx 16$~N/m。]

    #strong[(3)]　押すのをやめたあとの運動は減衰振動で、振れ幅は $upright(e)^(-gamma t \/ 2)$ に比例して小さくなります。$gamma t \/ 2 = 1$ となるのは
    $ t = 2 / gamma = 2 / 1.9 approx 1.1 "s" $
    です。1往復は約 $2 pi \/ 9.0 approx 0.70$~s なので、1往復半ほどで $1 \/ upright(e)$ になります。

    押しているときも、やめたあとも、物体が受けるばねの力と抵抗力は同じで、運動方程式の左辺 $x'' + gamma x' + omega_0^2 x$ は変わりません。共鳴の山の幅を決める $gamma$ と、振れ幅の減り方を決める $gamma$ は、同じ1つの量です。だから、山の幅を測れば、止まるまでの時間もわかります。
    #kotae[約 1.1 秒。押しているときも、やめたあとも、方程式の左辺は同じで、山の幅と止まり方は同じ $gamma$ で決まるから。]
  ]
  #verify(
    unit: [$F_0^2 \/ P_"max"$ の単位は $"N"^2\/"W" = "N"^2\/("N" dot "m/s") = "N" dot "s/m" = "kg/s"$ で、$b$ の単位になっています。],
    number: [求めた値を、$(omega_0^2 - omega^2) \/ (gamma omega)$ に入れ直します。8.1 rad/s と 10.0 rad/s では、それぞれ
      $ (81 - 65.61) / (1.9 times 8.1) = 1, quad (81 - 100) / (1.9 times 10.0) = -1 $
      です。どちらも分母が2になり、仕事率の平均は最大の半分の 0.095 W になります。],
  )
  #pitfall[
    #slip([$omega_0$ を、8.1 と 10.0 の真ん中の 9.05 rad/s とする], [山は、左右がちょうど対称な形ではありません。$omega_0$ は、和の半分ではなく、積の平方根です。], [ここでは差が 0.6% しかなく、$k$ は 16.4 N/m になるだけで、2桁の答えでは気づけません。$omega_0 = 9.05$ として、$(omega_0^2 - omega^2) \/ (gamma omega)$ に 8.1 と 10.0 を入れてみると、1.06 と $-0.95$ です。1と $-1$ にならず、どちらも最大のちょうど半分ではないので気づけます。])
    #slip([振れ幅も $upright(e)^(-gamma t)$ で減るとして、$1 \/ gamma approx 0.53$~s と答える], [$upright(e)^(-gamma t)$ で減るのはエネルギーです。エネルギーは振れ幅の2乗に比例します。], [0.53 s 後の振れ幅は $upright(e)^(-1 \/ 2) approx 0.61$ 倍で、2乗すると $1 \/ upright(e) approx 0.37$ 倍になります。0.53 s は、エネルギーが $1 \/ upright(e)$ になる時間です。])
  ]
  #further[「押して応えを調べると、押さないときの動きもわかる」という考え方は、箱の中が見えないものを調べるときの基本になります。原子が光に応える山の幅から、原子の中の振動がどれだけ続くかを読む話は、第55巻第9節「スペクトル線の幅」で扱います。]
]
