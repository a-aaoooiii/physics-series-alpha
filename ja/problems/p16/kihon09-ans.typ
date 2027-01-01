#import "/template/companion.typ": *

#solution([9], level: "kihon", title: [成分を書かずに、公式だけで], aim: [積の微分の公式を「どの関数とどの場の積か」を決めて使い、成分を書かずに発散と回転を求めること。], fuda: "16-7, 4-3", back: [ベクトル解析の公式、ベクトル三重積])[
  #plan[どの場も「$r$ だけの関数 $times$ 簡単な場」の形です。簡単な場は $bold(r)$ か $bold(omega) times bold(r)$ で、その発散と回転はわかっています。残るのは $nabla f = f' hat(bold(r))$ との内積か外積です。$hat(bold(r))$ が $bold(r)$ と平行で、$bold(omega) times bold(r)$ と直交することが、計算を短くします。]
  #solve[
    #strong[(1)]　$f = r^n$、$bold(E) = bold(r)$ として、積の発散の公式を使います。$nabla r^n = n r^(n - 1) hat(bold(r))$、$hat(bold(r)) dot bold(r) = r$ なので
    $ op("div") (r^n bold(r)) & = r^n op("div") bold(r) + n r^(n - 1) hat(bold(r)) dot bold(r) \
    & = 3 r^n + n r^(n - 1) times r = (n + 3) r^n $
    です。回転も同じように、積の回転の公式から
    $ op("rot") (f bold(r)) = f op("rot") bold(r) + f' hat(bold(r)) times bold(r) = bold(0) + bold(0) $
    です。1つめは $op("rot") bold(r) = bold(0)$ だから、2つめは $hat(bold(r))$ と $bold(r)$ が平行だからです。
    #kotae[$op("div") (r^n bold(r)) = 3 r^n + n r^n = (n + 3) r^n$。$op("rot") (f bold(r))$ は、$op("rot") bold(r) = bold(0)$ と $hat(bold(r)) times bold(r) = bold(0)$ から0。]

    #strong[(2)]　はじめに、$bold(omega) times bold(r)$ の発散を求めます。外積の発散の公式で $bold(E) = bold(omega)$、$bold(F) = bold(r)$ とすると
    $ op("div") (bold(omega) times bold(r)) = bold(r) dot op("rot") bold(omega) - bold(omega) dot op("rot") bold(r) = 0 $
    です。$bold(omega)$ は場所によらないので、$op("rot") bold(omega) = bold(0)$ です。次に、積の発散の公式から
    $ op("div") (f thin bold(omega) times bold(r)) = f op("div") (bold(omega) times bold(r)) + f' hat(bold(r)) dot (bold(omega) times bold(r)) = 0 + 0 $
    です。2つめが0なのは、外積 $bold(omega) times bold(r)$ が $bold(r)$ と直交するからです。
    #kotae[$op("div") (bold(omega) times bold(r)) = 0$ と $hat(bold(r)) dot (bold(omega) times bold(r)) = 0$ から、$op("div") (f thin bold(omega) times bold(r)) = 0$。]

    #strong[(3)]　$f = r^(-3)$、$bold(E) = bold(omega) times bold(r)$ として、積の回転の公式を使います。$nabla r^(-3) = -3 r^(-4) hat(bold(r))$ なので
    $ op("rot") ((bold(omega) times bold(r)) / r^3) = 1 / r^3 times 2 bold(omega) - 3 / r^4 hat(bold(r)) times (bold(omega) times bold(r)) $
    です。残った三重積は、公式で $bold(a) = hat(bold(r))$、$bold(b) = bold(omega)$、$bold(c) = bold(r) = r hat(bold(r))$ とすると
    $ hat(bold(r)) times (bold(omega) times bold(r)) = bold(omega) (hat(bold(r)) dot bold(r)) - bold(r) (hat(bold(r)) dot bold(omega)) = r [bold(omega) - (bold(omega) dot hat(bold(r))) hat(bold(r))] $
    です。これを上の式に入れると、$r$ が1つ約分されて
    $ op("rot") ((bold(omega) times bold(r)) / r^3) = (2 bold(omega)) / r^3 - (3 bold(omega) - 3 (bold(omega) dot hat(bold(r))) hat(bold(r))) / r^3 = (3 (bold(omega) dot hat(bold(r))) hat(bold(r)) - bold(omega)) / r^3 $
    となり、示したい式です。
    #kotae[$2 bold(omega) \/ r^3$ から $3 [bold(omega) - (bold(omega) dot hat(bold(r))) hat(bold(r))] \/ r^3$ を引いて、示す式になる。]

    #strong[(4)]　$bold(omega) dot bold(r) \/ r^3$ を、2つの関数 $bold(omega) dot bold(r)$ と $r^(-3)$ の積と見ます。積の勾配の公式と、$nabla (bold(omega) dot bold(r)) = bold(omega)$、$bold(omega) dot bold(r) = r (bold(omega) dot hat(bold(r)))$ から
    $ -nabla ((bold(omega) dot bold(r)) / r^3) = -bold(omega) / r^3 - (bold(omega) dot bold(r)) times (-3 / r^4 hat(bold(r))) = (-bold(omega) + 3 (bold(omega) dot hat(bold(r))) hat(bold(r))) / r^3 $
    です。これは $bold(B)$ と同じです。

    回転の形 $bold(B) = op("rot") bold(A)$ に書ける場は、$op("div") (op("rot") bold(A)) = 0$ なので、発散が0です。勾配の形 $bold(B) = -nabla Phi$ に書ける場は、$op("rot") (nabla Phi) = bold(0)$ なので、回転が0です。両方の形に書ける場では、発散も回転も0です。ここでは、原点を除いたどこでも、そうなっています。
    #kotae[$bold(B) = -nabla (bold(omega) dot bold(r) \/ r^3)$ でもある。回転の形なので発散が0、勾配の形なので回転も0（$r > 0$）。]
  ]
  #verify(
    limit: [(1) で $n = 0$ とすると $op("div") bold(r) = 3$ に戻ります。$n = -3$ とすると、$bold(r) \/ r^3 = hat(bold(r)) \/ r^2$ の発散が0となり、逆2乗の場が原点の外で湧き出しなしであることと合います。],
    number: [(3) を、$bold(omega)$ の向きの直線の上で確かめます。そこでは $(bold(omega) dot hat(bold(r))) hat(bold(r)) = bold(omega)$ なので、右辺は $2 bold(omega) \/ r^3$ です。この直線のすぐ近くでは、$bold(omega) times bold(r) \/ r^3$ は、角速度 $bold(omega) \/ r^3$ の剛体の回転とほぼ同じ流れです。その回転は角速度の2倍で、一致します。],
  )
  #pitfall[
    - (3) で、$f$ を外に出しただけで $2 bold(omega) \/ r^3$ と答える→$1 \/ r^3$ も場所によるので、$nabla f times bold(E)$ の項が残ります。→この答えを場と見て発散をとると、$2 bold(omega) dot nabla r^(-3) = -6 (bold(omega) dot hat(bold(r))) \/ r^4$ となり、「回転の発散は0」と合わないので気づけます。
    - $nabla r^(-3)$ を $-3 bold(r) \/ r^4$ とする→$hat(bold(r)) = bold(r) \/ r$ なので、正しくは $-3 hat(bold(r)) \/ r^4 = -3 bold(r) \/ r^5$ です。→(3) の1つめの項は $r$ の $-3$ 乗なのに、2つめの項が $-2$ 乗になり、単位がそろわないので気づけます。
    - (4) で、「発散も回転も0だから、場は0」とする→そう言えるのは、空間の#strong[全体]で発散も回転も0で、遠くで十分速く0になる場です。→$bold(B)$ は、原点で決まらず、原点の近くで限りなく大きくなります。
  ]
  #further[$bold(B)$ は、小さな電荷の組や、小さな輪の電流のまわりにできる場の形です。電場では勾配の形（第17巻第10節「電気双極子」）、磁場では回転の形（第19巻第10節「磁気双極子」）から出発して、どちらも原点の外で同じ形の場に着きます。]
]
