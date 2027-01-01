#import "/template/companion.typ": *

#solution([2], level: "hyojun", title: [光の4つの成分のうち、残るのは2つ], aim: [ポテンシャルの4つの成分から、条件とゲージ変換で、場を決める成分だけを選び出すこと。添字のままの計算に慣れること。], fuda: "31-2, 31-3, 23-3", back: [第2節の4元ポテンシャルとゲージ変換、第3節の電磁場テンソル、第23巻第3節の偏光])[
  #plan[
    $cos(k_nu x^nu)$ を $partial_mu$ で微分すると、$k_mu$ が1つ外に出て、$cos$ が $-sin$ に変わります。これを1回覚えておけば、どの小問も「$k$ と $a$ の掛け算」になります。

    自由な定数の数は、ローレンツゲージの条件で1つ、ゲージ変換で1つ減ります。(4) では、S′ でもう1回ゲージ変換をして、時間成分を消してから、向きを比べます。
  ]
  #solve[
    #strong[(1)]　位相を $xi = k_nu x^nu$ とおきます。$k_nu$ は定数なので、$partial_mu xi = k_mu$ です。連鎖律から
    $ partial_mu cos xi = -k_mu sin xi, quad partial_mu sin xi = k_mu cos xi $
    です。添字を上げれば、$partial^mu$ でも同じ形です。

    $square = partial_mu partial^mu$ を続けて使います。
    $ square A^mu = a^mu partial_nu (partial^nu cos xi) = -a^mu k^nu partial_nu sin xi = -k_nu k^nu A^mu $
    波があるなら $a^mu$ のどれかは0ではないので、$k_nu k^nu = 0$ が必要です。$k_nu = (-omega \/ c, 0, 0, k)$ から
    $ k_nu k^nu = -omega^2 / c^2 + k^2 = 0 quad "より" quad omega = c k $
    です（$omega$ も $k$ も正）。このとき $k^mu = (k, 0, 0, k)$、$k_mu = (-k, 0, 0, k)$ です。

    ローレンツゲージの条件は
    $ partial_mu A^mu = -k_mu a^mu sin xi = -k (a^3 - a^0) sin xi = 0 $
    です。どの時刻、どの場所でも0になるには、$a^0 = a^3$ でなければなりません。4つの定数のうち、自由なものは3つになりました。
    #kotae[$k_nu k^nu = 0$ から $omega = c k$。$k_mu a^mu = 0$ から $a^0 = a^3$。]

    #strong[(2)]　$partial^mu chi = b partial^mu sin xi = b k^mu cos xi$ です。$A^mu$ と同じ $cos xi$ がつくので、まとめると
    $ a^mu -> a^mu + b k^mu = (a^0 + b k, thin a^1, thin a^2, thin a^3 + b k) $
    です。$k^mu$ は変えていないので、$omega = c k$ はそのままです。$a^0$ と $a^3$ には同じ $b k$ が加わるので、$a^0 = a^3$ も保たれます。

    $a^0 = a^3$ なので、$b = -a^0 \/ k$ と選ぶと、両方が同時に0になります。残るのは $a^1$ と $a^2$ の2つだけです。この2つは、$b$ をどう選んでも変わりません。直線偏光の2つの向き（$x$ と $y$）にあたります。
    #kotae[$a^mu -> a^mu + b k^mu$。条件はどちらも保たれ、$b = -a^0 \/ k$ で $a^0 = a^3 = 0$。残るのは $a^1$、$a^2$。]

    #strong[(3)]　(1) の微分の式を使います。
    $ F^(mu nu) = partial^mu A^nu - partial^nu A^mu = -(k^mu a^nu - k^nu a^mu) sin xi $
    ここに $a^nu -> a^nu + b k^nu$ を入れると、増える分は $-b (k^mu k^nu - k^nu k^mu) sin xi = 0$ です。$a^0 = a^3$ の分は、$k^mu$ に比例するので、電場にも磁場にも入りません。

    1つ目の不変量を計算します。かっこを展開すると、4つの項は2つずつ等しいので
    $ F_(mu nu) F^(mu nu) &= (k_mu a_nu - k_nu a_mu)(k^mu a^nu - k^nu a^mu) sin^2 xi \
      &= 2 ((k_mu k^mu)(a_nu a^nu) - (k_mu a^mu)^2) sin^2 xi $
    です。(1) から、$k_mu k^mu = 0$、$k_mu a^mu = 0$ なので、0です。

    2つ目は、$F_(mu nu) tilde(F)^(mu nu) = (1 \/ 2) epsilon^(mu nu rho sigma) F_(mu nu) F_(rho sigma)$ です。$F_(mu nu) F_(rho sigma)$ を展開すると、どの項も $k$ を2つ、$a$ を2つ含みます。たとえば
    $ epsilon^(mu nu rho sigma) k_mu a_nu k_rho a_sigma $
    では、和の文字 $mu$ と $rho$ の名前を取りかえると、$k_mu k_rho$ は変わらず、$epsilon$ は符号を変えます。自分自身の $-1$ 倍に等しいので、0です。ほかの3つの項も同じです。
    #kotae[$F^(mu nu) = -(k^mu a^nu - k^nu a^mu) sin(k_lambda x^lambda)$。$b k^mu$ の分は消える。\ 不変量は、$k_mu k^mu = k_mu a^mu = 0$ と、$epsilon^(mu nu rho sigma)$ の反対称から、どちらも0。]

    #strong[(4)]　速さ $0.60 c$ では $gamma = 1.25$ です。$x$ の向きのブーストでは、2番と3番の成分はそのままで、0番と1番の成分がまざります。$a'^0 = gamma (a^0 - beta a^1)$、$a'^1 = gamma (a^1 - beta a^0)$ で、$k^mu$ も同じように変わります。
    $ a'^mu = (-0.75 a, thin 1.25 a, thin 0, thin 0), quad k'^mu = (1.25 k, thin -0.75 k, thin 0, thin k) $
    S′ では、波は $(-0.75, 0, 1)$ の向きに進みます。$a'^mu$ の空間成分は $x$ の向きなので、たしかに垂直ではありません。

    けれども、$a'^mu$ がそのまま電場の向きになるわけではありません。電場には、$phi$ の傾き（$a'^0$ の分）も加わるからです。そこで S′ でゲージ変換をして、時間成分を消します。$a'^0 + b k'^0 = 0$ から $b k = 0.60 a$ で
    $ a'^mu + b k'^mu = (0, thin 1.25 a - 0.45 a, thin 0, thin 0.60 a) = (0, thin 0.80 a, thin 0, thin 0.60 a) $
    です。空間成分と進む向きの内積をとると
    $ 0.80 times (-0.75) + 0.60 times 1 = 0 $
    で、垂直です。

    ゲージ変換で、電場と磁場は変わりません。時間成分が0なら、電場は $-partial bold(A) \/ partial t$ だけで決まり、$bold(A)$ と同じ向きです。だから、S′ で見る電場も、進む向きに垂直です。$bold(A)$ は進む向きにそってだけ変わるので、磁場 $op("rot") bold(A)$ は、進む向きにも $bold(A)$ にも垂直です。電場も磁場も進む向きに垂直なので、S′ でも横波です。
    #kotae[$a'^mu = a (-0.75, 1.25, 0, 0)$、$k'^mu = k (1.25, -0.75, 0, 1)$。\ ゲージ変換で時間成分を消すと $a (0, 0.80, 0, 0.60)$ で、進む向きに垂直。場は変わらないので横波。]
  ]
  #verify(
    unit: [$chi$ の単位は、$partial^mu chi$ が $A^mu$（T·m）とそろうように T·m² です。$b k$ は (T·m²)×(1/m) = T·m で、$a^mu$ とそろいます。$F^(mu nu)$ の $k a$ は T です。],
    limit: [S′ の速さを0に近づけると、$a'^0 -> 0$ で、$a'^mu$ は $(0, a, 0, 0)$ に、進む向きは $z$ に戻ります。],
    number: [(4) で時間成分を消したあとの長さの2乗は $(0.80^2 + 0.60^2) a^2 = a^2$ で、S の $a^2$ と同じです。消す前も $-(0.75 a)^2 + (1.25 a)^2 = a^2$ です。$a_mu a^mu$ は、慣性系を変えても、$k_mu a^mu = k_mu k^mu = 0$ のおかげでゲージ変換をしても、変わりません。],
  )
  #pitfall[
    #slip([$k_0$ を $+omega \/ c$ とする], [$k^mu$ の添字を下げると、時間成分の符号が変わります。], [(1) で $k_nu k^nu = omega^2 \/ c^2 + k^2$ となり、$square A^mu = 0$ を満たす波がなくなります。ゲージの条件だけで取りちがえても、$a^0 = -a^3$ になり、(2) で、$a^0$ と $a^3$ に同じ $b k$ を足しても、同時に0にはできません。])
    #slip([(2) で、残りの $a^1$、$a^2$ も、別の $chi$ を選べば消せると考える], [ゲージ変換で動くのは、$k^mu$ に比例する分だけです。$k^1 = k^2 = 0$ なので、$a^1$、$a^2$ には届きません。], [もし全部消えるなら、$F^(mu nu) = 0$ で、光の電場も磁場もなくなってしまいます。])
    #slip([(4) で、$a'^mu$ の空間成分 $(1.25 a, 0, 0)$ をそのまま電場の向きとみる], [電場は $-nabla phi - partial bold(A) \/ partial t$ で、$phi$ の分が残っています。], [進む向きとの内積が $1.25 times (-0.75) approx -0.94$ で、0になりません。横波のはずなのに、縦の成分が残ります。])
  ]
  #further[
    4つの成分から、ゲージの条件で1つ、ゲージ変換でもう1つ減って、残りは2つです。光の偏光が2種類しかないのは、このためです。第51巻第5節「光子」では、この2つの成分だけを量子化して、偏光が2種類の光子を作ります。
  ]
]
