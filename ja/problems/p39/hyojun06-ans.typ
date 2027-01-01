#import "/template/companion.typ": *

#solution([6], level: "hyojun", title: [しみ出す確率は、1本の式で書ける], aim: [エネルギーを決める条件を使って、三角関数を $xi$、$eta$、$R$ に直し、積分を短い式にすること。同じ量を、エネルギーの微分という別の道からも読むこと。], fuda: "39-3", back: [第3節のグラフで解く式（$xi$、$eta$、$R$）と、無限井戸より低くなる理由])[
  #plan[
    積分を計算すると、$cos xi$ や $sin xi$ が残ります。そのままでは式が短くなりません。エネルギーの条件から $cos^2 xi$ と $sin^2 xi$ を $xi$ と $R$ で書けることに気づくと、三角関数がすべて消えます。

    (3) では、$E$ も $V_0$ も同じ単位 $ℏ^2 \/ (2 m a^2)$ で測ると、それぞれ $xi^2$ と $R^2$ になります。そこで、2つの条件の式を微分して、$xi$ と $R$ の変化の比を求めます。
  ]
  #solve[
    #strong[(1)]　まず偶関数です。$eta = xi tan xi$ なので、$tan xi = eta \/ xi$ です。$cos^2 xi = 1 \/ (1 + tan^2 xi)$ に入れて、$xi^2 + eta^2 = R^2$ を使うと
    $ cos^2 xi = xi^2 / (xi^2 + eta^2) = xi^2 / R^2, quad sin xi cos xi = tan xi cos^2 xi = (xi eta) / R^2 $
    です。井戸の中の積分は、左右対称なので右半分の2倍で、$cos^2 k x = (1 + cos 2 k x) \/ 2$ を使います。
    $ 2 integral_0^a cos^2 k x dif x = a + (sin 2 k a) / (2 k) = a + (sin xi cos xi) / k = a + a / xi dot (xi eta) / R^2 = a + a eta / R^2 $
    外では、$x = a$ で値が $cos xi$ につながるように $phi = cos xi ee^(-kappa (x - a))$ なので
    $ 2 integral_a^infinity cos^2 xi ee^(-2 kappa (x - a)) dif x = (cos^2 xi) / kappa = a / eta dot xi^2 / R^2 $
    です。中と外を足し、$a \/ R^2$ でくくると、$xi^2 + eta^2 = R^2$ がもう一度使えて
    $ integral_(-infinity)^infinity phi^2 dif x = a + a / R^2 (eta + xi^2 / eta) = a + a / R^2 dot (eta^2 + xi^2) / eta = a + a / eta = a + 1 / kappa $
    となります。最後に、$eta = kappa a$ を使いました。

    奇関数では、$eta = -xi cot xi$ なので $cot xi = -eta \/ xi$ です。同じようにして
    $ sin^2 xi = 1 / (1 + cot^2 xi) = xi^2 / R^2, quad sin xi cos xi = cot xi sin^2 xi = -(xi eta) / R^2 $
    です。$sin^2 k x = (1 - cos 2 k x) \/ 2$ を使うと、中と外の積分は
    $ 2 integral_0^a sin^2 k x dif x = a - (sin xi cos xi) / k = a + a eta / R^2, quad (sin^2 xi) / kappa = a / eta dot xi^2 / R^2 $
    で、どちらも偶関数のときと同じ式になりました。だから、和も $a + 1 \/ kappa$ です。
    #kotae[$cos^2 xi$（奇関数では $sin^2 xi$）が $xi^2 \/ R^2$ になるので、どちらも $a + 1 \/ kappa$。]

    #strong[(2)]　$P_"外"$ は、外の積分を全体の積分で割ったものです。(1) から
    $ P_"外" = (a \/ eta) (xi^2 \/ R^2) / (a + a \/ eta) = xi^2 / R^2 dot 1 / (eta + 1) $
    です。$E = ℏ^2 k^2 \/ (2 m)$ と $V_0$ の比は $k^2 a^2 \/ R^2 = xi^2 \/ R^2$ なので
    $ P_"外" = E / V_0 dot 1 / (1 + kappa a) $
    となります。$R = 4$ の3つの状態では、下から順に
    $ 0.0980 / 4.799 approx 0.020, quad 0.3827 / 4.143 approx 0.092, quad 0.8079 / 2.753 approx 0.29 $
    です。上の状態ほど、$E \/ V_0$ が大きく、$kappa a$ が小さいので、2つの理由で外に出やすくなります。
    #kotae[$P_"外" = (E \/ V_0) \/ (1 + kappa a)$。下から順に 2.0%、9.2%、29%。]

    #strong[(3)]　$a$ は変えないので、$E = (ℏ^2 \/ (2 m a^2)) xi^2$、$V_0 = (ℏ^2 \/ (2 m a^2)) R^2$ の前の係数は定数です。したがって
    $ (dif E) / (dif V_0) = (dif (xi^2)) / (dif (R^2)) = (xi dif xi) / (R dif R) $
    です。$V_0$ が変わると $xi$、$eta$、$R$ が3つとも変わるので、2つの条件を微分して、関係を求めます。$xi^2 + eta^2 = R^2$ からは
    $ xi dif xi + eta dif eta = R dif R $
    です。$eta = xi tan xi$ を微分するときは、$(tan xi)' = 1 \/ cos^2 xi = R^2 \/ xi^2$ と $tan xi = eta \/ xi$ を使います。
    $ dif eta = (tan xi + xi / (cos^2 xi)) dif xi = (eta / xi + R^2 / xi) dif xi = (eta + R^2) / xi dif xi $
    これを1つめに入れて、$xi^2 + eta^2 = R^2$ でまとめると
    $ R dif R = (xi + (eta (eta + R^2)) / xi) dif xi = (xi^2 + eta^2 + eta R^2) / xi dif xi = (R^2 (1 + eta)) / xi dif xi $
    です。$xi dif xi$ をこれで割ると、$dif xi$ が消えて
    $ (dif E) / (dif V_0) = xi^2 / (R^2 (1 + eta)) = E / V_0 dot 1 / (1 + kappa a) = P_"外" $
    です。(2) の $P_"外"$ と、ちょうど同じ式になりました。

    壁を $dif V_0$ だけ持ち上げると、粒子が外にいるときのポテンシャルエネルギーだけが $dif V_0$ 増えます。粒子が外に見つかる割合は $P_"外"$ なので、エネルギーは、持ち上げた高さの $P_"外"$ 倍だけ上がります。$phi$ の形も少し変わりますが、いまの計算は、その影響が1次の近似では現れないことを示しています。

    深い状態は、壁の高さをほとんど感じません。上の状態ほど、壁の高さの変化を強く感じます。
    #kotae[$upright(d) E \/ upright(d) V_0 = (E \/ V_0) \/ (1 + kappa a) = P_"外"$。壁を持ち上げた高さのうち、粒子が壁の中にいる割合だけ、エネルギーが上がる。]

    #strong[(4)]　$R -> 0$ では、$xi$ は $R$ より小さいので、$xi$ も0に近づきます。$tan xi approx xi$ から $eta approx xi^2$ で、$xi$ よりずっと小さくなります。すると $xi^2 + eta^2 = R^2$ から $xi^2 \/ R^2 -> 1$、$1 + eta -> 1$ なので、$P_"外" -> 1$ です。浅い井戸の粒子は、ほとんど外にいます。

    $R -> infinity$ では、いちばん低い状態の $xi$ は $pi \/ 2$ をこえないので、$xi^2 \/ R^2 -> 0$ です。さらに $eta$ は限りなく大きくなるので、$P_"外" -> 0$ です。限りなく高い壁には、しみ出さなくなります。
    #kotae[$R -> 0$ で1、$R -> infinity$ で0。]
  ]
  #verify(
    unit: [(1) の $a + 1 \/ kappa$ は長さです。$phi$ の振れ幅を1（単位なし）にしたので、$phi^2$ を $x$ で積分した値と合います。$P_"外"$ と $upright(d) E \/ upright(d) V_0$ には、どちらも単位がありません。],
    limit: [$kappa -> infinity$ では、(1) の積分は $a$ になります。幅 $2 a$ の範囲で、$cos^2 k x$ の平均が $1 \/ 2$ であることと合います。],
    number: [(3) を、値の差で確かめます。$R = 4$ のいちばん低い状態で、$V_0$ だけを 1% 高くして $eta = xi tan xi$ を数値で解き直すと、$E \/ V_0$（$V_0$ は元の値）は 0.0980 から約 0.0002 増えます。$P_"外" times 0.01 = 0.0204 times 0.01 approx 0.0002$ と合います。],
  )
  #pitfall[
    #slip([(3) で、$E = (xi \/ R)^2 V_0$ の $(xi \/ R)^2$ を定数とみて、$upright(d) E \/ upright(d) V_0 = E \/ V_0$ とする], [$V_0$ を変えると、$R$ も $xi$ も変わります。割合 $E \/ V_0$ は、一定に保たれません。], [いちばん低い状態で 0.098 となり、(2) の 0.020 の約5倍です。壁の中にいる割合よりもエネルギーが大きく上がることになり、おかしいと気づけます。])
    #slip([外の積分で、右側（$x > a$）だけを数える], [粒子は、井戸の左右の両方にしみ出します。], [全体の積分は、中の $a + a eta \/ R^2$ に、外の半分だけを足したものになります。いちばん低い状態で $P_"外"$ が約 1.0% と半分になります。(1) の和が $a + 1 \/ kappa$ にまとまらないことからも気づけます。])
  ]
  #further[
    (3) の微分は奇関数でも同じ結果になります。それだけでなく、井戸の形によらず、「ポテンシャルを少し変えたときのエネルギーの変化は、変えた量の、その状態での平均に等しい」ことが言えます。変化が小さいときのエネルギーを求める方法として、第43巻第1節「摂動論」で扱います。
  ]
]
