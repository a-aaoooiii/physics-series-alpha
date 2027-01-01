#import "/template/companion.typ": *
#solution([4], level: "hatten", title: [節が1つあると、不確定性の下限はどこまで上がるか], aim: [「2乗の積分は負にならない」の中身を、ほしい等号の状態から逆に選ぶこと。強くなった下限を使って、解いていない方程式の準位を下から押さえること。], fuda: "39-4, 39-5, 39-8, 34-3", back: [第8節の2乗の積分と判別式、第4節の節定理とパリティ、第34巻の分散])[
  #plan[
    ふつうの下限 $ℏ \/ 2$ は、$abs(x psi + s psi')^2$（$s$ は実数）の積分が負にならないことから出ます。中身が0になるのはガウス型です。奇関数にかぎるなら、中身が0になる関数も $x = 0$ で0になるように、式を作りかえます。

    奇関数は $x = 0$ の近くで $x$ に比例するので、$psi' \/ psi$ は $1 \/ x$ に近い形です。そこで、中身に $-psi \/ x$ の項を足します。(3) は、エネルギーの平均を $sigma_x$ だけで下から押さえます。
  ]
  #solve[
    #strong[(1)]　#strong[平均を0にそろえる必要がない]ことを確かめます。$psi$ が奇関数なら $abs(psi)^2$ は偶関数なので、$x abs(psi)^2$ は奇関数で、$chevron.l x chevron.r = 0$ です。$psi^* psi'$ も、奇関数と偶関数の積で奇関数なので、$chevron.l p chevron.r = 0$ です。したがって $sigma_x^2 = chevron.l x^2 chevron.r$、$sigma_p^2 = chevron.l p^2 chevron.r$ です。

    #strong[積分を選びます]。正の定数 $c$ を使ったガウス型 $ee^(-c x^2 \/ 2)$ は、$psi' + c x psi = 0$ を満たします。$x = 0$ に節を入れた $x ee^(-c x^2 \/ 2)$ では、微分すると $psi' = psi \/ x - c x psi$ です。そこで、実数 $c$ について
    $ J(c) = integral abs(psi' + c x psi - psi / x)^2 dif x >= 0 $
    を考えます。$psi(0) = 0$ で $x = 0$ の近くではなめらかなので、$psi \/ x$ は $x = 0$ でも有限です。

    #strong[展開します]。3つの項それぞれの大きさの2乗と、2つずつかけ合わせた項に分けます。かけ合わせた項では、$psi^* psi' + psi psi^*' = (abs(psi)^2)'$ を使うと
    $ J(c) = integral abs(psi')^2 dif x &+ c^2 integral x^2 abs(psi)^2 dif x + integral abs(psi)^2 / x^2 dif x \
      &+ c integral x (abs(psi)^2)' dif x - integral 1 / x (abs(psi)^2)' dif x - 2 c integral abs(psi)^2 dif x $
    です。1行目の1つめは $sigma_p^2 \/ ℏ^2$、2つめは $c^2 sigma_x^2$、2行目の最後は規格化から $-2 c$ です。

    2行目の1つめは、部分積分で
    $ c integral x (abs(psi)^2)' dif x = c [x abs(psi)^2]_(-infinity)^infinity - c integral abs(psi)^2 dif x = -c $
    です。2行目の2つめは、$1 \/ x$ があるので、$x = 0$ のまわりの $-delta$ から $delta$ までを除いて積分し、あとで $delta -> 0$ とします。$x > delta$ の側の部分積分は
    $ integral_delta^infinity 1 / x (abs(psi)^2)' dif x = [abs(psi)^2 / x]_delta^infinity + integral_delta^infinity abs(psi)^2 / x^2 dif x $
    です。端の値は $-abs(psi(delta))^2 \/ delta$ です。$psi(0) = 0$ なので $abs(psi(delta))^2$ は $delta^2$ に比例して小さくなり、$delta -> 0$ で0になります。$x < -delta$ の側も同じです。したがって
    $ -integral 1 / x (abs(psi)^2)' dif x = -integral abs(psi)^2 / x^2 dif x $
    で、1行目の3つめと、ちょうど打ち消し合います。偶関数では $abs(psi(0))^2$ が0とは限らず、端の値が消えないので、ここが成り立ちません。展開の中で、奇関数であること（$psi(0) = 0$）を使うのは、この1か所です。

    #strong[判別式を使います]。まとめると
    $ J(c) = sigma_p^2 / ℏ^2 - 3 c + c^2 sigma_x^2 >= 0 $
    です。$c$ の2次式が、どんな実数 $c$ でも負にならないので、判別式は正になりません。
    $ 9 - 4 sigma_x^2 sigma_p^2 / ℏ^2 <= 0, quad "つまり" quad sigma_x sigma_p >= 3 / 2 ℏ $

    #strong[等号]は、$J(c) = 0$ となる $c$ があるとき、つまり、どこでも $psi' = (1 \/ x - c x) psi$ のときです。$x > 0$ で、$psi = x f$ とおくと $f' = -c x f$ になるので、$f prop ee^(-c x^2 \/ 2)$ です。奇関数なので $x < 0$ の側も決まり
    $ psi prop x ee^(-c x^2 \/ 2) quad (c > 0) $
    です。遠くで0に近づくには $c > 0$ が必要です。$c = m omega \/ ℏ$ とすれば、量子調和振動子の $n = 1$ の固有関数と同じ形です。この関数は実際に条件を満たすので、$3 ℏ \/ 2$ はほんとうに届く下限です。

    #kotae[いちばん小さい値は $sigma_x sigma_p = 3 ℏ \/ 2$。そのときの波動関数は $psi prop x ee^(-c x^2 \/ 2)$（$c > 0$）で、調和振動子の $n = 1$ の状態と同じ形。]

    #strong[(2)]　$n$ 番目の状態（$n = 1$、$2$）の波数は $n pi \/ L$ です。井戸の中で $phi'' = -(n pi \/ L)^2 phi$ なので、運動量の2乗の平均は $chevron.l p^2 chevron.r = (n pi ℏ \/ L)^2$ です。どちらも左右対称な状態なので、位置と運動量の平均は0です。

    位置の2乗の平均を求めます。$2 cos^2 u = 1 + cos 2 u$、$2 sin^2 u = 1 - cos 2 u$ から
    $ abs(phi_1)^2 = 1 / L (1 + cos (2 pi x) / L), quad abs(phi_2)^2 = 1 / L (1 - cos (4 pi x) / L) $
    です。1 の部分は、どちらも $(1 \/ L) integral x^2 dif x = L^2 \/ 12$ になります。

    $cos$ の部分は、$q = 2 n pi \/ L$ として部分積分を2回します。端の $x = plus.minus L \/ 2$ では $sin q x = 0$ なので、残るのは
    $ integral_(-L \/ 2)^(L \/ 2) x^2 cos q x dif x = [(2 x cos q x) / q^2]_(-L \/ 2)^(L \/ 2) = (2 L) / q^2 cos (q L) / 2 = (L^3 cos n pi) / (2 n^2 pi^2) $
    です。$n = 1$ では $cos pi = -1$ の項を足し、$n = 2$ では $cos 2 pi = 1$ の項を引くので、どちらも引き算になり
    $ chevron.l x^2 chevron.r = L^2 (1 / 12 - 1 / (2 n^2 pi^2)) $
    です。運動量とかけると $L$ が消えて
    $ sigma_x sigma_p = ℏ sqrt((n^2 pi^2) / 12 - 1 / 2) $
    です。$n = 1$ では $sqrt(0.8225 - 0.5) approx 0.57$、$n = 2$ では $sqrt(3.29 - 0.5) approx 1.67$ です。

    いちばん低い状態は偶関数なので、あてはまる下限は $0.5 ℏ$ です。$0.57 ℏ$ は $1.5 ℏ$ より小さいですが、奇関数ではないので矛盾しません。2番目の状態は奇関数で、下限は $1.5 ℏ$ です。どちらも、下限より1割あまり大きいだけです。

    #kotae[いちばん低い状態（偶関数）は $0.57 ℏ$ で、下限 $0.5 ℏ$ より大きい。\ 2番目の状態（奇関数）は $1.67 ℏ$ で、下限 $1.5 ℏ$ より大きい。]

    #strong[(3)]　定常状態のエネルギーは、エネルギーの平均と同じです。運動エネルギーとポテンシャルエネルギーの平均に分けて
    $ E = (chevron.l p^2 chevron.r) / (2 m) + lambda chevron.l x^4 chevron.r $
    と書き、2つの項を $u = chevron.l x^2 chevron.r$ だけで下から押さえます。

    #strong[状態の形]を決めます。$V$ は左右対称なので、束縛状態は偶関数か奇関数です。節定理から、いちばん低い状態は節がなく、偶関数です。2番目の状態は節が1つなので、奇関数です。どちらも $chevron.l x chevron.r = chevron.l p chevron.r = 0$ です。そこで、下限を $sigma_x^2 sigma_p^2 >= A ℏ^2$ と書くと、いちばん低い状態では $A = 1 \/ 4$、2番目では (1) から $A = 9 \/ 4$ です。

    #strong[運動エネルギー]は $chevron.l p^2 chevron.r \/ (2 m) >= (ℏ^2 \/ (2 m)) A \/ u$ です。#strong[ポテンシャルエネルギー]は、$x^2$ という量の分散が負にならないこと
    $ chevron.l x^4 chevron.r - chevron.l x^2 chevron.r^2 >= 0 $
    を使って、$lambda chevron.l x^4 chevron.r >= lambda u^2$ です。合わせると
    $ E >= ℏ^2 / (2 m) A / u + lambda u^2 $
    です。$u$ の値はわからないので、右辺がいちばん小さくなる $u$ を探します。長さの2乗の単位を $(ℏ^2 \/ (2 m lambda))^(1 \/ 3)$ にとり、$u$ をその $w$ 倍とすると、右辺は $epsilon (A \/ w + w^2)$ になります。$w$ で微分して0とおくと
    $ -A / w^2 + 2 w = 0, quad w^3 = A / 2 $
    です。このとき $A \/ w = 2 w^2$ なので、最小値は $3 w^2$ で
    $ E >= 3 (A / 2)^(2 \/ 3) epsilon $
    です。いちばん低い状態では $A \/ 2 = 1 \/ 8$ で、$3 times (1 \/ 2)^2 = 0.75$ です。2番目の状態では $A \/ 2 = 9 \/ 8$ です。$(1 + h)^(2 \/ 3) approx 1 + 2 h \/ 3 - h^2 \/ 9$ に $h = 1 \/ 8$ を入れると約 1.0816 なので、$3 times 1.0816 approx 3.245$ です。下限なので切り捨てて、3.24 とします。

    数値で解いた値は $1.06 epsilon$ と $3.80 epsilon$ で、どちらも下限より上にあります。下限のそれぞれ約 1.4 倍と約 1.2 倍で、大きさの見当としては十分です。

    #strong[$V = lambda abs(x)$ の場合]。運動エネルギーは同じように押さえられます。けれども、$abs(x)$ という量の分散が負にならないことから出るのは
    $ chevron.l abs(x) chevron.r <= sqrt(chevron.l x^2 chevron.r) $
    で、不等式の向きが逆です。ポテンシャルエネルギーが「これより大きくない」ことしかわからず、エネルギーを下から押さえるのに使えません。

    実際、$chevron.l x^2 chevron.r$ が大きくても、$chevron.l abs(x) chevron.r$ は小さくできます。ほとんどが中心の近くにいて、小さな確率 $q$ だけが遠い距離 $D$ にいる状態では、遠くの分は $chevron.l x^2 chevron.r$ に $q D^2$、$chevron.l abs(x) chevron.r$ に $q D$ だけ加わるからです。

    #kotae[いちばん低いエネルギーは $0.75 epsilon$ 以上、2番目は $3 (9 \/ 8)^(2 \/ 3) epsilon approx 3.24 epsilon$ 以上。数値の $1.06 epsilon$、$3.80 epsilon$ は、どちらもこれより大きい。\ $V = lambda abs(x)$ では $chevron.l abs(x) chevron.r <= sigma_x$ となり、$sigma_x$ から $chevron.l V chevron.r$ を下から押さえられない。]
  ]
  #verify(
    unit: [$J(c)$ の3つの項は、$c$ の単位が 1/m² なので、$sigma_p^2 \/ ℏ^2$、$c$、$c^2 sigma_x^2$ がどれも 1/m² です。$epsilon$ は、$ℏ^2 \/ (2 m)$ が J·m²、$lambda$ が J/m⁴ です。J は $2 \/ 3 + 1 \/ 3 = 1$ 乗、m は $4 \/ 3 - 4 \/ 3 = 0$ 乗になり、エネルギーの単位です。],
    limit: [ばねのポテンシャル $m omega^2 x^2 \/ 2$ で同じことをすると、$E >= omega sigma_x sigma_p$ から、偶関数では $ℏ omega \/ 2$、奇関数では $3 ℏ omega \/ 2$ 以上となり、$n = 0$ と $n = 1$ のエネルギーにちょうど一致します。],
    number: [$psi prop x ee^(-x^2 \/ 2)$（$c = 1$）では、$integral x^2 ee^(-x^2) dif x = sqrt(pi) \/ 2$、$integral x^4 ee^(-x^2) dif x = 3 sqrt(pi) \/ 4$ から $sigma_x^2 = 3 \/ 2$ です。調和振動子の $n = 1$ と同じく $sigma_p^2 = 3 ℏ^2 \/ 2$ なので、積は $3 ℏ \/ 2$ です。],
  )
  #pitfall[
    #slip([$integral (1 \/ x)(abs(psi)^2)' dif x$ の部分積分で、符号をまちがえる], [$1 \/ x$ の微分は $-1 \/ x^2$ なので、引き算が足し算になり、$+integral abs(psi)^2 \/ x^2 dif x$ です。符号が逆だと、$1 \/ x^2$ の項が打ち消し合わずに2倍で残ります。], [等号の関数 $x ee^(-x^2 \/ 2)$ と $c = 1$ で確かめると、$J = 0$ のはずが $J = 4$ になることで気づけます。])
    #slip([(3) で、いちばん低い状態にも (1) の下限を使う], [いちばん低い状態は偶関数で、(1) の証明の「端の値が0になる」が成り立ちません。], [下限が $3.24 epsilon$ になり、数値で解いた $1.06 epsilon$ より大きくなってしまうことで気づけます。])
    #slip([(3) で、ガウス型の値 $chevron.l x^4 chevron.r = 3 chevron.l x^2 chevron.r^2$ を使う], [ガウス型でだけ成り立つ値で、ほかの形の状態を下から押さえていません。], [最小値が約 $1.08 epsilon$ となり、「下限」なのに、数値で解いた $1.06 epsilon$ をこえていることで気づけます。])
  ]
  #further[
    $x < 0$ が無限に高い壁で、$x > 0$ だけがばねのポテンシャル $m omega^2 x^2 \/ 2$ なら、$psi(0) = 0$ なので、奇関数の半分とみなせます。どの状態のエネルギーも $3 ℏ omega \/ 2$ 以上です。位置と運動量のほかの、2つの量の広がりの下限は、第40巻第7節「交換関係」で扱います。
  ]
]
