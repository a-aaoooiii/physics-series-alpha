#import "/template/companion.typ": *

#solution([10], level: "hyojun", title: [流れながら広がるインク：解かずに広がりを測る], aim: [方程式を解かずに、連続の式と部分積分だけで、分布の中心と広がりの動きを求めること。遠くで0になる条件が、どこで必要になるかを見ること。], fuda: "15-9, 1-6", back: [第9節の連続の式、第1巻第6節の部分積分])[
  #plan[
    $N$、$X$、$W$ は、どれも「$n$ に、$x$ の式をかけて積分したもの」です。時刻で微分すると、積分の中に $partial n \/ partial t$ が出てきます。連続の式でこれを $-partial j \/ partial x$ に置きかえ、部分積分で、微分を $x$ の式のほうへ移します。端の項は、遠くで0になる条件から消えます。分布の形を知らなくても、答えが出るのはこのためです。
  ]
  #solve[
    #strong[(1)]　インクは増えも消えもしないので、1次元の連続の式 $partial n \/ partial t = -partial j \/ partial x$ が成り立ちます。$x$ の範囲は時刻によらないので、時刻での微分を積分の中へ入れます。
    $ (dif N) / (dif t) = integral (partial n) / (partial t) dif x = - integral (partial j) / (partial x) dif x = - [j]_(-infinity)^infinity $
    遠くでは $n$ も $partial n \/ partial x$ も0に近づくので、$j$ も0に近づきます。だから、右辺は0です。
    #kotae[$dif N \/ upright(d) t = -[j]_(-infinity)^infinity = 0$。遠くでは流れがないので、合計は変わらない。]

    #strong[(2)]　$N$ は定数なので、同じように微分します。
    $ (dif X) / (dif t) = 1 / N integral x (partial n) / (partial t) dif x = - 1 / N integral x (partial j) / (partial x) dif x $
    部分積分で、微分を $j$ から $x$ へ移します。
    $ integral x (partial j) / (partial x) dif x = [x j]_(-infinity)^infinity - integral 1 dot j dif x $
    遠くでは、$x$ をかけても $j$ は0に近づくので、端の項は0です。2つの式を合わせると、マイナスが打ち消し合います。
    $ (dif X) / (dif t) = 1 / N integral j dif x = 1 / N (u integral n dif x - D integral (partial n) / (partial x) dif x) $
    1つ目の積分は $N$、2つ目は $[n]_(-infinity)^infinity = 0$ です。
    #kotae[$dif X \/ upright(d) t = u$。薄いほうへの流れは、中心の動きには影響しない。]

    #strong[(3)]　$W$ の中には、$n$ のほかに $X(t)$ も時刻で変わる量として入っています。2乗の項は、合成関数の微分で $-2 (x - X) dif X \/ upright(d) t$ になります。
    $ (dif W) / (dif t) = 1 / N integral (x - X)^2 (partial n) / (partial t) dif x - 2 / N (dif X) / (dif t) integral (x - X) n dif x $
    2つ目の積分は $integral x n dif x - X integral n dif x = N X - X N = 0$ です。$X$ が中心なので、右のずれと左のずれが打ち消し合うのです。

    1つ目の積分に、連続の式を入れて部分積分します。端の項 $[(x - X)^2 j]$ は、遠くで0です。
    $ (dif W) / (dif t) = - 1 / N integral (x - X)^2 (partial j) / (partial x) dif x = 2 / N integral (x - X) j dif x $
    $j = u n - D partial n \/ partial x$ を入れます。$u n$ の項は、さきほどの $integral (x - X) n dif x = 0$ から消えます。残りの項で、もう1回部分積分をします。
    $ integral (x - X) (partial n) / (partial x) dif x = [(x - X) n]_(-infinity)^infinity - integral n dif x = 0 - N $
    これを入れると
    $ (dif W) / (dif t) = 2 / N dot (-D) dot (-N) = 2 D $
    です。右辺は定数なので、時刻0から $t$ まで積分すると、$W$ は $2 D t$ だけふえます。
    #kotae[$dif W \/ upright(d) t = 2 D$、$W(t) = W(0) + 2 D t$。はじめの形にも、$u$ にもよらない。]

    #strong[(4)]　$2 D t$ は、$W$ のふえた分です。$W$ は長さの2乗なので、$sqrt(W)$ の値を2乗してから引きます。
    $ 2 D t = (2.0 times 10^(-3))^2 - (1.0 times 10^(-3))^2 = 3.0 times 10^(-6) space "m"^2 $
    $2 D = 1.0 times 10^(-9)$~m²/s で割ります。
    $ t = (3.0 times 10^(-6)) / (1.0 times 10^(-9)) = 3.0 times 10^3 "s" $
    #kotae[$3.0 times 10^3$~s（50分）。]

    #strong[(5)]　$r^2 = x^2 + y^2 + z^2$ なので、3つの項を別々に計算して足します。まず $x^2$ の項です。$c$ を $y$ と $z$ で積分したものを
    $ n(x, t) = integral integral c dif y dif z $
    とおくと、これは $x$ の向き 1 m あたりの量です。$partial c \/ partial t = D nabla^2 c$ を $y$ と $z$ で積分すると、$partial^2 c \/ partial y^2$ の積分は $[partial c \/ partial y]_(-infinity)^infinity = 0$ で、$z$ のほうも同じです。残るのは
    $ (partial n) / (partial t) = D (partial^2 n) / (partial x^2) $
    で、これは $u = 0$ のときの、1次元の式と同じです。中心は原点なので $X = 0$ で、(3) から、$x^2$ の平均は時間 $t$ のあいだに $2 D t$ だけふえます。$y^2$ と $z^2$ も同じです。3つを足すと $6 D t$ です。
    #kotae[$6 D t$ だけふえる（3つの向きから $2 D t$ ずつ）。]
  ]
  #verify(
    unit: [$D$ の単位は m²/s なので、$2 D t$ は m² で、$W$（長さの2乗の平均）と同じです。],
    limit: [$D -> 0$ とすると、$W$ は変わらず、中心だけが速さ $u$ で動きます。インクが水といっしょに、形を変えずに運ばれることと合います。],
    number: [長さ $L$ ほど広がる時間は、おおよそ $L^2 \/ D$ です。$L$ が 1.0 mm なら、$1.0 times 10^(-6)$~m² を $5.0 times 10^(-10)$~m²/s で割って、$2.0 times 10^3$~s です。(4) の答えと同じくらいです。],
  )
  #pitfall[
    #slip([(4) で、$sqrt(W)$ が 1.0 mm ふえればよいと考え、$2 D t = (1.0 "mm")^2$ とする], [足し算できるのは $sqrt(W)$ ではなく、2乗の $W$ です。], [$1.0 times 10^3$~s（約17分）と、本当の3分の1になります。そのときの $W$ は $1.0 + 1.0 = 2.0 space "mm"^2$ で、$sqrt(W)$ は約 1.4 mm にしかなりません。])
    #slip([(3) で、$x - X$ のかわりに $x$ のまま計算する], [$(1 \/ N) integral x^2 n dif x$ には、中心が原点から遠ざかる分も入ります。], [時刻での微分が $2 D + 2 u X$ となり、$u$ が残ります。広がり方が、座標の原点をどこにとるかで変わってしまいます。])
  ]
  #further[
    1点から広がるインクの $sqrt(W)$ は、時間の平方根に比例してのびます。左右へでたらめに動く粒の集まりから、同じ $W = 2 D t$ が出てくるようすを、第34巻第8節「ランダムウォーク」で学びます。
  ]
]
