#import "/template/companion.typ": *

#solution([7], level: "hyojun", title: [外の電場の中の4重極], aim: [外のポテンシャルを電荷の集まりのまわりで展開し、4重極が受けるエネルギーを求めること。固定された相手の場の中では $1 \/ 2$ がつかないことを確かめること。], fuda: "18-6, 18-7, 13-4", back: [第6節のラプラス方程式の解の性質、第7節の4重極モーメント、第13巻第4節の多変数のテイラー展開])[
  #plan[
    集まりが小さいので、$phi$ を原点のまわりで展開すれば、電荷の配置で決まる和と、$phi$ の微分に分けられます。0次と1次の項は、全電荷と双極子モーメントが0なので消えます。2次の項に、$Q_(j k)$ の形を作り出します。

    (2) では、イオンを「場をつくる側」と見る道と、「場を受ける側」と見る道の、2通りで計算します。同じ組のエネルギーなので、一致するはずです。
  ]
  #solve[
    #strong[(1)]　多変数のテイラー展開で、$phi(bold(r)_a)$ を2次まで書きます。微分の値は、どれも原点でのものです。
    $ phi(bold(r)_a) approx phi(bold(0)) + sum_j x_(a j) (partial phi) / (partial x_j) + 1 / 2 sum_(j, k) x_(a j) x_(a k) (partial^2 phi) / (partial x_j partial x_k) $
    $q_a$ をかけて $a$ について足します。$phi(bold(0))$ や微分の値は $a$ によらないので、和の外に出せます。
    $ U approx (sum_a q_a) phi(bold(0)) + sum_j (sum_a q_a x_(a j)) (partial phi) / (partial x_j) + 1 / 2 sum_(j, k) (sum_a q_a x_(a j) x_(a k)) (partial^2 phi) / (partial x_j partial x_k) $
    1つ目のかっこは全電荷、2つ目のかっこは双極子モーメントの $j$ 成分で、どちらも0です。

    3つ目のかっこを、$Q_(j k)$ で表します。$Q_(j k)$ の定義を、$x_(a j) x_(a k)$ の和について解くと
    $ sum_a q_a x_(a j) x_(a k) = 1 / 3 Q_(j k) + 1 / 3 (sum_a q_a r_a^2) delta_(j k) $
    です。これを入れると、$U$ は2つの部分に分かれます。
    $ U approx 1 / 6 sum_(j, k) Q_(j k) (partial^2 phi) / (partial x_j partial x_k) + 1 / 6 (sum_a q_a r_a^2) sum_(j, k) delta_(j k) (partial^2 phi) / (partial x_j partial x_k) $

    2つ目の部分の和で残るのは、$j = k$ の項だけです。
    $ sum_(j, k) delta_(j k) (partial^2 phi) / (partial x_j partial x_k) = (partial^2 phi) / (partial x^2) + (partial^2 phi) / (partial y^2) + (partial^2 phi) / (partial z^2) = nabla^2 phi $
    $phi$ は、遠くの電荷だけがつくるポテンシャルです（集まり自身の分は入っていません）。原点のまわりに、$phi$ をつくる電荷はないので、$nabla^2 phi = 0$ です。したがって、2つ目の部分は消えて、問題文の式が残ります。

    $phi$ をつくる電荷は固定されていて、集まりを置いても変わりません。相手が止まっていて変わらない外の場なので、$U$ に $1 \/ 2$ はつきません。
    #kotae[0次は全電荷、1次は双極子モーメントが0なので消える。2次の項のうち $r_a^2 delta_(j k)$ の分は、原点のまわりに $phi$ の源がなく $nabla^2 phi = 0$ なので消える。]

    #strong[(2)]　0でない成分は、対角の3つだけです。(1) の式に入れて、ラプラス方程式から $x$ と $y$ の2階微分の和が $-partial^2 phi \/ partial z^2$ であることを使うと
    $ U = Q_0 / 6 ((partial^2 phi) / (partial z^2) - 1 / 2 (partial^2 phi) / (partial x^2) - 1 / 2 (partial^2 phi) / (partial y^2)) = Q_0 / 6 times 3 / 2 (partial^2 phi) / (partial z^2) = Q_0 / 4 (partial^2 phi) / (partial z^2) $
    です。$z$ の2階微分だけを計算すればよくなりました。

    イオンの位置を $(X, Y, Z)$ とします。点 $(x, y, z)$ からイオンまでの距離を $ell$ とすると、$ell^2 = (x - X)^2 + (y - Y)^2 + (z - Z)^2$ で、$phi = q' \/ (4 pi epsilon_0 ell)$ です。$partial ell \/ partial z = (z - Z) \/ ell$ なので
    $ partial / (partial z) 1 / ell = -(z - Z) / ell^3, quad partial^2 / (partial z^2) 1 / ell = -1 / ell^3 + (3 (z - Z)^2) / ell^5 $
    です。原点では $ell = r$、$z - Z = -Z = -r cos alpha$ なので、2階微分は次の値です。
    $ (3 r^2 cos^2 alpha) / r^5 - 1 / r^3 = (3 cos^2 alpha - 1) / r^3 $
    これを $U = (Q_0 \/ 4) partial^2 phi \/ partial z^2$ に入れます。
    $ U = Q_0 / 4 times q' / (4 pi epsilon_0) times (3 cos^2 alpha - 1) / r^3 = (q' Q_0 (3 cos^2 alpha - 1)) / (16 pi epsilon_0 r^3) $

    次に、4重極がイオンの場所につくるポテンシャルから求めます。イオンへ向かう単位ベクトルの成分は、$hat(r)_z^2 = cos^2 alpha$、$hat(r)_x^2 + hat(r)_y^2 = sin^2 alpha = 1 - cos^2 alpha$ を満たすので
    $ sum_(j, k) Q_(j k) hat(r)_j hat(r)_k = Q_0 cos^2 alpha - Q_0 / 2 (1 - cos^2 alpha) = Q_0 / 2 (3 cos^2 alpha - 1) $
    です。イオンのポテンシャルエネルギーは $q' phi_4$ で
    $ q' phi_4 = q' / (8 pi epsilon_0 r^3) times Q_0 / 2 (3 cos^2 alpha - 1) = (q' Q_0 (3 cos^2 alpha - 1)) / (16 pi epsilon_0 r^3) $
    となり、一致します。電荷の組のエネルギーは、どちらを「場をつくる側」と見ても同じです。
    #kotae[どちらの道でも $U = q' Q_0 (3 cos^2 alpha - 1) \/ (16 pi epsilon_0 r^3)$。]

    #strong[(3)]　$q' = e$ なので、$U$ を $e$ で割った $phi_4$ の値（V）が、そのまま eV の単位の $U$ になります。角によらない部分は
    $ Q_0 / (16 pi epsilon_0 r^3) = (8.99 times 10^9 times (-2.9 times 10^(-39))) / (4 times (0.40 times 10^(-9))^3) = (-2.61 times 10^(-29)) / (2.56 times 10^(-28)) approx -0.102 "V" $
    です。軸の上（$alpha = 0$）では $3 cos^2 alpha - 1 = 2$、真横（$alpha = 90 degree$）では $-1$ なので
    $ U_"軸" approx -0.20 "eV", quad U_"横" approx +0.10 "eV" $
    です。軸をイオンに向けたほうが、約 0.31 eV（丸める前の $0.102 times 3$）低くなります。分子は、負に帯電した酸素を正のイオンに近づけ、軸がイオンのほうを向くように回ろうとします。
    #kotae[軸の上で $-0.20$~eV、真横で $+0.10$~eV。分子は、軸（はしの酸素）を正のイオンに向けようとする。]
  ]
  #verify(
    unit: [$q' Q_0 \/ (epsilon_0 r^3)$ は、C × C·m² ÷ (C²/(N·m²) × m³) = N·m = J です。(1) の式は、C·m² に、$phi$ の2階微分の V/m² をかけたものなので、C·V = J です。],
    limit: [$phi$ が一様な電場のポテンシャル（$x$、$y$、$z$ の1次式）なら、2階微分がすべて0なので $U = 0$ です。4重極は、場所によって変わる電場からしか、エネルギーを受けとりません。また、$U$ は $1 \/ r^3$ に比例し、イオンが遠ければ0に近づきます。],
    number: [分子を、中心の $+2 q_1$ と、両はしの $-q_1$ の、3つの点電荷とみなします。$Q_0 = -4 q_1 times (0.116 "nm")^2$ から $q_1 approx 0.34 e$ です。3つの電荷のポテンシャルを直接足すと、軸の上で約 $-0.22$~eV、真横で約 $+0.096$~eV になります。4重極だけとみなしたずれは、$(0.116 \/ 0.40)^2 approx 0.084$ くらいの割合で、1割ほどです。],
  )
  #pitfall[
    #slip([(1) の $U$ に、$1 \/ 2$ をつける], [静電エネルギー $(1 \/ 2) sum q phi$ の $phi$ は、集まりのすべての電荷がつくるポテンシャルで、組を2回数えます。ここの $phi$ は、固定されたほかの電荷の分だけなので、2回数えていません。], [軸の上の値が $-0.10$~eV と半分になり、(2) の2つの道の結果が合いません。])
    #slip([$z$ 軸の上に並んだ電荷だからと、$Q_(x x) = Q_(y y) = 0$ とする], [定義の $-r_a^2 delta_(j k)$ の分があるので、$x$、$y$ の成分も0ではありません。], [対角の和が0になりません。$U$ が $2 \/ 3$ 倍になり、(3) の軸の上の値が約 $-0.14$~eV になります。])
    #slip([2次の項の和 $sum_a q_a x_(a j) x_(a k)$ を、そのまま $Q_(j k)$ とする], [$Q_(j k)$ の定義には、3倍と $-r_a^2 delta_(j k)$ が入っています。], [$1 \/ 6$ が $1 \/ 2$ になり、軸の上で約 $-0.61$~eV と3倍になります。(2) の $q' phi_4$ とくらべると気づけます。])
  ]
  #further[
    本当の分子では、イオンの電場で中の電荷が少しずれ、小さな双極子が生じます。この分は、相手（双極子）がイオンの電場といっしょに変わるので、エネルギーに $1 \/ 2$ がつきます。分子や原子のあいだの引力が集まって結晶ができるしくみは、第52巻第8節「結晶の結合」で扱います。
  ]
]
