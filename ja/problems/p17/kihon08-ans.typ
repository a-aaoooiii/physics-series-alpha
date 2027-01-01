#import "/template/companion.typ": *

#solution([8], level: "kihon", title: [半分ずつ逆符号に帯電した円輪], aim: [ポテンシャルの値と、その変わり方（電場）を区別し、軸の上の値だけからわかることの限界を言えること。], fuda: "17-8, 17-10", back: [第8節の円輪のポテンシャルと重ね合わせ、第10節の電荷の集まりの双極子モーメント])[
  #plan[円輪の、$x$ 軸をはさんで向かい合う2つの小さな部分（$y$ の符号だけが違う2点）を組にします。2つは電荷が逆符号で、P までの距離が同じです。ポテンシャルは数の和なので打ち消し合います。電場はベクトルの和なので、向きを調べて、残る成分だけを足します。]
  #solve[
    #strong[(1)]　円輪の $y > 0$ の部分から、小さな部分をとります。電荷を $dif Q$（正）とします。$y$ の符号だけを変えた、反対側の部分の電荷は $-upright(d) Q$ です。円輪のどの点も P から同じ距離 $ell = sqrt(a^2 + z^2)$ にあるので、2つのポテンシャルの和は
    $ (dif Q) / (4 pi epsilon_0 ell) - (dif Q) / (4 pi epsilon_0 ell) = 0 $
    です。円輪の全体は、このような組に分けられるので、合計も0です。$z$ がどんな値でも、同じことが言えます。
    #kotae[逆符号の電荷が、P から同じ距離に組になって並ぶので、どこでも $phi = 0$。]

    #strong[(2)]　$x$ 軸の正の向きから測った角を $alpha$ とします。$y > 0$ の部分は $0 < alpha < pi$ です。角 $alpha$ の、長さ $a dif alpha$ の部分は、点 $(a cos alpha, a sin alpha, 0)$ にあり、電荷は $lambda a dif alpha$ です。この部分から P へ向かうベクトルは $(-a cos alpha, -a sin alpha, z)$ なので、P につくる電場は
    $ (lambda a dif alpha) / (4 pi epsilon_0 ell^3) (-a cos alpha, -a sin alpha, z) $
    です。組になる相手は $(a cos alpha, -a sin alpha, 0)$ にあり、電荷が逆符号なので、電場は
    $ -(lambda a dif alpha) / (4 pi epsilon_0 ell^3) (-a cos alpha, a sin alpha, z) $
    です。2つを足すと、$x$ 成分と $z$ 成分は打ち消し合い、$y$ 成分だけが2倍になって残ります。これを $alpha$ について0から $pi$ まで足し合わせます。$integral_0^pi sin alpha dif alpha = 2$ なので
    $ E_y = -(2 lambda a^2) / (4 pi epsilon_0 ell^3) integral_0^pi sin alpha dif alpha = -(lambda a^2) / (pi epsilon_0 (a^2 + z^2)^(3 \/ 2)) $
    です。$y$ の負の向き、つまり、正の半分から負の半分へ向かう向きです。
    #kotae[$y$ の負の向きに、大きさ $lambda a^2 \/ (pi epsilon_0 (a^2 + z^2)^(3 \/ 2))$。中心では $lambda \/ (pi epsilon_0 a)$。]

    #strong[(3)]　双極子モーメントは、「電荷 $times$ 位置ベクトル」の合計です。(2) と同じ組で計算すると、2つの和は
    $ lambda a dif alpha (a cos alpha, a sin alpha, 0) - lambda a dif alpha (a cos alpha, -a sin alpha, 0) = lambda a dif alpha (0, 2 a sin alpha, 0) $
    です。$alpha$ について0から $pi$ まで足すと、$y$ 成分は $2 lambda a^2 times 2 = 4 lambda a^2$ になります。

    $z$ が $a$ よりずっと大きいところでは、$(a^2 + z^2)^(3 \/ 2) approx z^3$ です。(2) の大きさは
    $ (lambda a^2) / (pi epsilon_0 z^3) = (4 lambda a^2) / (4 pi epsilon_0 z^3) = p / (4 pi epsilon_0 z^3) $
    となり、双極子の電場と一致します。向きも、$bold(p)$（$y$ の正の向き）と逆向きで、合っています。
    #kotae[$bold(p)$ は $y$ の正の向きで、大きさ $4 lambda a^2$。遠くでは、(2) は $p \/ (4 pi epsilon_0 z^3)$ と一致する。]

    #strong[(4)]　電場は $bold(E) = -nabla phi$ です。各成分は、$phi$ がその向きにどう変わるかで決まります。軸の上の値だけを知っているときに計算できるのは、$z$ の向きの変わり方だけです。$phi$ は軸にそってずっと0なので、$E_z = 0$ がわかります。

    $E_y = -partial phi \/ partial y$ を求めるには、軸から $y$ の向きに少し外れた点の $phi$ が要ります。軸の上の値は、これについて何も教えてくれません。実際、軸から $y$ の正の向きへ外れると、正の半分に近づくので $phi > 0$、反対へ外れると $phi < 0$ です。$phi$ は、軸を横切る向きに変わっています。

    一様な円輪では、軸のまわりにどれだけ回しても並びが変わらないので、軸に垂直な成分は0だと、先にわかっていました。残る $E_z$ だけを求めればよかったので、軸の上の $phi$ で足りたのです。半分ずつ逆符号の円輪には、この対称性がありません。
    #kotae[わかるのは $E_z = 0$ だけ。$E_x$、$E_y$ には、軸の外の $phi$ が要る。\ 一様な円輪では、対称性から $E_x = E_y = 0$ とわかっていたので、足りた。]
  ]
  #verify(
    unit: [$lambda \/ (epsilon_0 a)$ は、C/m を C²/(N·m²) と m で割ったものなので N/C で、電場の単位です。],
    other: [半円の弧（線電荷密度 $lambda$）が円の中心につくる電場の大きさは、$lambda \/ (2 pi epsilon_0 a)$ です。正の半分は中心の正の電荷を遠ざけ、負の半分は引き寄せるので、2つは同じ向きです。足すと $lambda \/ (pi epsilon_0 a)$ で、(2) の $z = 0$ の値と一致します。],
  )
  #pitfall[
    #slip([「軸の上で $phi = 0$ だから、電場も0」とする], [電場を決めるのは、$phi$ の値ではなく、まわりの点へ動いたときの変わり方です。], [中心に正の電荷を置くと、正の半分からは押され、負の半分からは引かれます。どちらも $y$ の負の向きなので、力が0のはずはありません。])
    #slip([(2) で、どの部分の電場も $y$ の負の向きだとして、大きさをそのまま足す], [$y$ 成分は、角 $alpha$ の部分では $sin alpha$ 倍です。$x$ 軸に近い部分は、ほとんど $x$ の向きの電場をつくり、相手と打ち消し合います。], [中心の電場が $lambda \/ (2 epsilon_0 a)$ と、正しい値の $pi \/ 2 = 1.57$ 倍になります。(3) でも同じ考えで $p = 2 pi lambda a^2$ とすると、やはり 1.57 倍で、一致してしまい、気づけません。半円の弧の値（上の「別の確かめ」）と比べます。])
  ]
  #further[軸のすぐそばの点 $(0, y, z)$ では、$phi approx lambda a^2 y \/ (pi epsilon_0 (a^2 + z^2)^(3 \/ 2))$ です。軸の上（$y = 0$）では0ですが、$y$ で微分して符号を変えると、(2) の $E_y$ が出てきます。電場は、軸の上の値ではなく、この傾きに現れていたのです。]
]
