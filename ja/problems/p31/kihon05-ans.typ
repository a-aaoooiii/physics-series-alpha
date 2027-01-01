#import "/template/companion.typ": *

#solution([5], level: "kihon", title: [電場と磁場を入れかえても、真空の場は真空の場], aim: [真空の2本の式が、電場と磁場の入れかえで互いに移りあうことを使い、1つの解から別の解を計算せずに作ること。], fuda: "31-4, 28-7", back: [第31巻第4節の双対テンソルと共変形のマクスウェル方程式、第28巻第7節の磁気双極子放射])[
  #plan[$tilde(F)^(mu nu)$ を新しい場とみなすと、「新しい場の双対」は、入れかえを2回したものなので $-F^(mu nu)$ です。すると、新しい場の2本の式は、もとの2本の式の順番を入れかえただけになります。(2) では、方程式が場について1次であること（足しても、定数をかけても解のまま）を使います。]
  #solve[
    #strong[(1)]　1回の置きかえで、$bold(E) \/ c$ の場所には $bold(B)$ が、$bold(B)$ の場所には $-bold(E) \/ c$ が入ります。もう1回置きかえると、$bold(E) \/ c$ の場所は $bold(B)$ から $-bold(E) \/ c$ に、$bold(B)$ の場所は $-bold(E) \/ c$ から $-bold(B)$ になります。すべての成分が $-1$ 倍なので、$-F^(mu nu)$ です。

    次に、$G^(mu nu) = tilde(F)^(mu nu)$ とおきます。いま示したことから $tilde(G)^(mu nu) = -F^(mu nu)$ です。1本目の式は、$tilde(F)$ が反対称なので
    $ partial_nu G^(mu nu) = partial_nu tilde(F)^(mu nu) = -partial_nu tilde(F)^(nu mu) = 0 $
    です。最後に、$F$ の2本目の式を使いました（和をとる添字が1つ目にあるので、$partial_mu tilde(F)^(mu nu) = 0$ と同じ形です）。2本目の式も、$F$ が反対称なので
    $ partial_mu tilde(G)^(mu nu) = -partial_mu F^(mu nu) = partial_mu F^(nu mu) = 0 $
    で、こちらは $F$ の1本目の式です。
    #kotae[2回で、すべての成分が $-1$ 倍。$tilde(F)$ の1本目の式は $F$ の2本目の式、\ $tilde(F)$ の2本目の式は $F$ の1本目の式なので、どちらも成り立つ。]

    #strong[(2)]　$bold(E)_alpha \/ c = (bold(E) \/ c) cos alpha + bold(B) sin alpha$、$bold(B)_alpha = bold(B) cos alpha - (bold(E) \/ c) sin alpha$ なので、新しい場のテンソルは
    $ F^(mu nu) cos alpha + tilde(F)^(mu nu) sin alpha $
    です。$F$ も $tilde(F)$ も2本の式を満たし、2本とも場について1次の式なので、定数をかけて足したものも満たします。

    エネルギー密度では、2乗を展開すると、$bold(E) dot bold(B)$ の項が打ち消しあいます。
    $ E_alpha^2 + c^2 B_alpha^2 &= E^2 (cos^2 alpha + sin^2 alpha) + c^2 B^2 (sin^2 alpha + cos^2 alpha) \
      &quad + (2 - 2) c (bold(E) dot bold(B)) sin alpha cos alpha = E^2 + c^2 B^2 $
    ポインティングベクトルでは、$bold(E) times bold(E) = bold(B) times bold(B) = bold(0)$ と $bold(B) times bold(E) = -bold(E) times bold(B)$ から
    $ bold(E)_alpha times c bold(B)_alpha = c (bold(E) times bold(B)) cos^2 alpha - c (bold(B) times bold(E)) sin^2 alpha = c bold(E) times bold(B) $
    で、こちらも $alpha$ によりません。

    平面電磁波では、$E_x = c B_y = E_1$ とおくと
    $ bold(E)_alpha = E_1 (cos alpha, sin alpha, 0), quad c bold(B)_alpha = E_1 (-sin alpha, cos alpha, 0) $
    です。電場の向きが、$x$ から $y$ のほうへ角 $alpha$ だけ回ります。振れ幅も、進む向きも、位相も変わりません。
    #kotae[新しい場は $F cos alpha + tilde(F) sin alpha$ で、解。エネルギー密度と流れは $alpha$ によらない。\ 平面電磁波では、直線偏光の向きが $x$ から $y$ のほうへ $alpha$ だけ回る。]

    #strong[(3)]　1つ目の場を (2) の式に入れると
    $ bold(E)_alpha = f (hat(bold(theta)) cos alpha + hat(bold(phi)) sin alpha), quad c bold(B)_alpha = f (-hat(bold(theta)) sin alpha + hat(bold(phi)) cos alpha) $
    です。$bold(E)_alpha = -f hat(bold(phi))$ になるのは、$cos alpha = 0$、$sin alpha = -1$、つまり $alpha = -90 degree$ のときです。このとき $c bold(B)_alpha = f hat(bold(theta))$ で、磁場も2つ目の式と合います。

    遠くの場所には、電荷も電流もありません。(2) で示したとおり、真空の解から (2) の式で作った場は、いつも真空の解です。だから、1つ目が解だとわかっていれば、2つ目も解です。電気双極子と電流の輪で、放射の場が電場と磁場の入れかえになっていたのは、偶然ではありません。
    #kotae[$alpha = -90 degree$（$270 degree$ と同じ）。遠くは真空なので、(2) で作った場は必ず解になるから。]

    #strong[(4)]　電荷があると、$op("div") bold(E) = rho \/ epsilon_0$、$op("div") bold(B) = 0$ です。$c bold(B)_alpha$ の式の発散をとって $c$ で割ると
    $ op("div") bold(B)_alpha = -(sin alpha) / c op("div") bold(E) + cos alpha op("div") bold(B) = -(rho sin alpha) / (epsilon_0 c) $
    です。マクスウェル方程式では、磁場の発散はいつも0でなければなりません。$rho != 0$ の場所では、$sin alpha = 0$ のとき（もとの場か、その $-1$ 倍）のほかは、この条件が破れます。電荷はあっても、磁場の源になる「磁気の電荷」はないので、電場と磁場の役割が対等ではないのです。
    #kotae[$op("div") bold(B)_alpha = -rho sin alpha \/ (epsilon_0 c)$。電荷があると磁場の発散が0にならず、\ マクスウェル方程式を満たさないから。]
  ]
  #verify(
    limit: [$alpha = 0$ ではもとの場、$alpha = 90 degree$ では $tilde(F)^(mu nu)$、$alpha = 180 degree$ では $-F^(mu nu)$ です。$90 degree$ を2回続けると $180 degree$ になることが、(1) の「2回で $-1$ 倍」に合います。],
    other: [(3) の電流の輪の場で、エネルギーの流れの向きを確かめます。$hat(bold(phi)) times hat(bold(theta)) = -hat(bold(r))$ なので
      $ bold(E) times c bold(B) = -g hat(bold(phi)) times g hat(bold(theta)) = g^2 hat(bold(r)) $
      で、外向きです。電気双極子の $f^2 hat(bold(r))$ と同じ形で、流れが $alpha$ によらないことに合います。],
  )
  #pitfall[
    #slip([(1) で、2回置きかえるともとに戻る（$+F^(mu nu)$ になる）とする], [$bold(B)$ を置きかえる先は $+bold(E) \/ c$ ではなく $-bold(E) \/ c$ です。負号が1回だけ入ります。], [符号のない入れかえ（$bold(E) \/ c$ と $bold(B)$ の交換）を (2) の平面電磁波で試すと、エネルギーの流れ $bold(E) times bold(B)$ が $-z$ の向きになります。ところが、波の形は $+z$ へ進むままです。流れと波の進む向きが食いちがい、方程式を満たしません。])
    #slip([(3) で、$alpha = +90 degree$ と答える], [$alpha = +90 degree$ では $bold(E)_alpha = +f hat(bold(phi))$、$c bold(B)_alpha = -f hat(bold(theta))$ で、2つとも符号が逆です。], [(2) の式に $sin alpha = 1$ を入れて、$bold(E)_alpha$ の符号を2つ目の式と比べると気づけます。$+90 degree$ の場も真空の解ですが、電流の向きが逆の輪の場です。])
  ]
  #further[電荷のある場所まで含めて入れかえを使うには、磁気の電荷（磁荷）と、その流れも必要になります。電荷と磁荷を同じ角だけまぜれば、2本の式の形は $alpha$ によりません。磁荷は、これまでの実験では見つかっていません。]
]
