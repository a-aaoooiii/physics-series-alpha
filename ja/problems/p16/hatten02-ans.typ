#import "/template/companion.typ": *

#solution([2], level: "hatten", title: [まっすぐな道だけで、ポテンシャルを作る], aim: [場の大きさの変わり方を微分の式に直し、渦なし・湧き出しなしの条件と組み合わせて、ポテンシャルの式を作ること。式が使えない例外の意味を、循環と流束の大きさから読むこと。], fuda: "16-2, 16-3, 16-4, 4-7", back: [第4節の渦なしの場と湧き出しなしの場、第2節の回転の成分、第3節のストークスの定理、第4巻第7節の多変数の連鎖律])[
  #plan[
    「$lambda$ 倍すると $lambda^n$ 倍」という条件は、そのままでは微分の式と組み合わせられません。両辺を $lambda$ で微分して、場の偏微分の式に直します。

    (1) の $phi$ は、原点から $bold(r)$ へまっすぐ進む線積分で見当をつけます。領域から $z$ 軸が除いてあるときは単連結でないので、ポテンシャルがあるとは、はじめからは言えません。見当をつけた $phi$ を微分して、直接確かめます。(2) の $bold(A)$ は、一様な場の $bold(A) = (1 \/ 2) bold(B) times bold(r)$ から見当をつけます。

    (3) は、大きさの違う2つの円や球面で、同じ量を「場の倍率」と「積分の定理」の2通りで比べます。
  ]
  #solve[
    #strong[条件を微分の式に直す]。$x$ 成分の条件は $E_x (lambda x, lambda y, lambda z) = lambda^n E_x (x, y, z)$ です。両辺を $lambda$ で微分します。左辺は、3つの変数が同時に動くので、多変数の連鎖律を使います。
    $ x (partial E_x) / (partial x) (lambda bold(r)) + y (partial E_x) / (partial y) (lambda bold(r)) + z (partial E_x) / (partial z) (lambda bold(r)) = n lambda^(n - 1) E_x (bold(r)) $
    ここで $lambda = 1$ とおきます。ほかの成分も同じなので、次の3つの式が得られます。
    $ bold(r) dot nabla E_x = n E_x, quad bold(r) dot nabla E_y = n E_y, quad bold(r) dot nabla E_z = n E_z $
    たとえば $bold(r) dot nabla E_x$ は、$x partial E_x \/ partial x + y partial E_x \/ partial y + z partial E_x \/ partial z$ のことです。

    #strong[(1)]　#strong[見当をつける]。$n >= 0$ のとき、原点から $bold(r)$ へまっすぐ進む道は、$lambda bold(r)$（$0 <= lambda <= 1$）と書けます。小さな変位は $bold(r) dif lambda$ なので
    $ phi = -integral_0^1 bold(E)(lambda bold(r)) dot bold(r) dif lambda = -(bold(r) dot bold(E)(bold(r))) integral_0^1 lambda^n dif lambda = -(bold(r) dot bold(E)) / (n + 1) $
    となります。2つ目の等号で、$bold(E)(lambda bold(r)) = lambda^n bold(E)(bold(r))$ を使いました。$n <= -2$ のときは、原点の代わりに、限りなく遠くから $bold(r)$ へまっすぐ進むと、$integral_infinity^1 lambda^n dif lambda = 1 \/ (n + 1)$ なので、同じ式になります。

    #strong[確かめる]。$bold(r) dot bold(E) = x E_x + y E_y + z E_z$ の勾配の $x$ 成分を計算します。積の微分から
    $ (partial (bold(r) dot bold(E))) / (partial x) = E_x + x (partial E_x) / (partial x) + y (partial E_y) / (partial x) + z (partial E_z) / (partial x) $
    です。渦なしの条件 $partial E_y \/ partial x = partial E_x \/ partial y$ と $partial E_z \/ partial x = partial E_x \/ partial z$ で、右辺の後ろの2項を $E_x$ の偏微分に書きかえます。
    $ (partial (bold(r) dot bold(E))) / (partial x) = E_x + x (partial E_x) / (partial x) + y (partial E_x) / (partial y) + z (partial E_x) / (partial z) = E_x + bold(r) dot nabla E_x = (n + 1) E_x $
    ほかの成分も同じなので、$nabla (bold(r) dot bold(E)) = (n + 1) bold(E)$ です。$n != -1$ なら両辺を $n + 1$ で割れるので、$-nabla phi = bold(E)$ が確かめられました。

    この計算では、偏微分の式だけを使い、領域の形は使っていません。だから、$z$ 軸を除いた領域でも成り立ちます。

    #kotae[$phi = -(bold(r) dot bold(E)) \/ (n + 1)$。決め手は $nabla (bold(r) dot bold(E)) = (n + 1) bold(E)$。]

    #strong[(2)]　#strong[見当をつける]。一様な場（$n = 0$）では、$bold(A) = (1 \/ 2) bold(B) times bold(r)$ が使えました。そこで、$n$ 次の場でも $bold(B) times bold(r)$ の回転を計算してみます。必要な成分は、次の2つです。
    $ (bold(B) times bold(r))_z = B_x y - B_y x, quad (bold(B) times bold(r))_y = B_z x - B_x z $

    回転の $x$ 成分は、$z$ 成分の $y$ での偏微分から、$y$ 成分の $z$ での偏微分を引いたものです。それぞれ、積の微分で計算します。
    $ (partial (B_x y - B_y x)) / (partial y) &= B_x + y (partial B_x) / (partial y) - x (partial B_y) / (partial y) \
      -(partial (B_z x - B_x z)) / (partial z) &= B_x + z (partial B_x) / (partial z) - x (partial B_z) / (partial z) $
    2つを足すと、$x$ のかかった項は $-x (partial B_y \/ partial y + partial B_z \/ partial z)$ にまとまります。湧き出しなしの条件から $partial B_y \/ partial y + partial B_z \/ partial z = -partial B_x \/ partial x$ なので、この項は $+x partial B_x \/ partial x$ です。
    $ (op("rot") (bold(B) times bold(r)))_x = 2 B_x + x (partial B_x) / (partial x) + y (partial B_x) / (partial y) + z (partial B_x) / (partial z) = 2 B_x + bold(r) dot nabla B_x = (n + 2) B_x $
    #par(justify: false)[ほかの2つの成分も、文字を順に入れかえるだけで同じ計算になり、$op("rot") (bold(B) times bold(r)) = (n + 2) bold(B)$ です。$n != -2$ なら両辺を $n + 2$ で割れるので]
    $ bold(A) = (bold(B) times bold(r)) / (n + 2) $
    とおけば、$op("rot") bold(A) = bold(B)$ です。

    #strong[$bold(B) = (y, z, x)$ の場合]。発散は0で、$n = 1$ です。外積の成分を計算すると
    $ bold(A) = 1 / 3 bold(B) times bold(r) = 1 / 3 (z^2 - x y, thin x^2 - y z, thin y^2 - z x) $
    です。回転の $x$ 成分は $(1 \/ 3)(partial (y^2 - z x) \/ partial y - partial (x^2 - y z) \/ partial z) = (1 \/ 3)(2 y + y) = y$ で、$B_x$ に戻ります。$y$ 成分は $(1 \/ 3)(2 z + z) = z$、$z$ 成分は $(1 \/ 3)(2 x + x) = x$ で、ほかの成分も合っています。

    #kotae[$bold(A) = (bold(B) times bold(r)) \/ (n + 2)$。決め手は $op("rot") (bold(B) times bold(r)) = (n + 2) bold(B)$。\ $bold(B) = (y, z, x)$ では $bold(A) = (1 \/ 3)(z^2 - x y, thin x^2 - y z, thin y^2 - z x)$。]

    #strong[(3)]　#strong[2つの場の次数]。$(x, y, z)$ を $lambda$ 倍すると、渦の場は、分子が $lambda$ 倍、分母が $lambda^2$ 倍になるので、$lambda^(-1)$ 倍です。逆2乗の場は、$lambda \/ lambda^3 = lambda^(-2)$ 倍です。つまり、渦の場は $-1$ 次、逆2乗の場は $-2$ 次の場で、(1) と (2) の例外にちょうどあたります。

    渦の場に (1) の式を使うと、$bold(r) dot bold(E) = (-x y + y x) \/ (x^2 + y^2) = 0$ です。逆2乗の場に (2) の式を使うと、$bold(r) times bold(r) = bold(0)$ なので $bold(B) times bold(r) = bold(0)$ です。どちらも、分子と分母がそろって0になり、使えません。

    組を逆にすると、どちらも使えます。逆2乗の場は渦なしで、$n + 1 = -1$ なので、(1) の式から $phi = 1 \/ r$ です。渦の場は湧き出しなしで、$n + 2 = 1$ なので、(2) の式から $bold(A) = (x z, thin y z, thin -x^2 - y^2) \/ (x^2 + y^2)$ です。

    #strong[循環を2通りで比べる]。$z$ 軸を除いた領域で渦なしの $n$ 次の場 $bold(E)$ について、原点を中心とする半径 $R$ の円（$x y$ 平面の上、反時計回り）の循環を $Gamma (R)$ とします。

    半径 $lambda R$ の円の点は、半径 $R$ の円の点を $lambda$ 倍したものです。その上では、場が $lambda^n$ 倍、小さな変位が $lambda$ 倍なので
    $ Gamma (lambda R) = lambda^(n + 1) Gamma (R) $
    です。一方、2つの円にはさまれた平面の部分には $z$ 軸が入らず、どこでも回転が0です。ストークスの定理から、2つの円の循環は等しく、$Gamma (lambda R) = Gamma (R)$ です。2つの式を合わせます。
    $ (lambda^(n + 1) - 1) Gamma (R) = 0 $
    $lambda = 2$ とすると、$n != -1$ なら $2^(n + 1) != 1$ なので、$Gamma (R) = 0$ です。循環が0でないことがありうるのは、$n = -1$ のときだけです。渦の場は、その実例です。

    #strong[流束を2通りで比べる]。原点を除いた領域で湧き出しなしの $n$ 次の場 $bold(B)$ について、原点を中心とする半径 $R$ の球面から出ていく流束を $Phi (R)$ とします。半径 $lambda R$ の球面では、場が $lambda^n$ 倍、面積が $lambda^2$ 倍なので、$Phi (lambda R) = lambda^(n + 2) Phi (R)$ です。

    2つの球面にはさまれた領域には原点が入らず、どこでも発散が0です。ガウスの定理から $Phi (lambda R) = Phi (R)$ です。循環のときと同じように、$(lambda^(n + 2) - 1) Phi (R) = 0$ で $lambda = 2$ とすると、流束が0でないことがありうるのは $n = -2$ のときだけです。逆2乗の場は、その実例です。

    #strong[(1)・(2) とのつながり]。位置だけで1つに決まる $phi$ で $bold(E) = -nabla phi$ と書ければ、どの閉じた道の循環も0です。$bold(B) = op("rot") bold(A)$ と書ければ、閉じた面の流束は0です。だから、循環の残る場では (1) の式が、流束の残る場では (2) の式が、使えてはいけません。例外の $n$ は、計算のつごうではなく、渦や湧き出しが領域の外（$z$ 軸や原点）に隠れていられる、ただ1つの次数を示しています。

    #kotae[渦の場は $-1$ 次、逆2乗の場は $-2$ 次。渦の場では (1) の式が、逆2乗の場では (2) の式が、分子も分母も0になって使えない（組を逆にすれば使える）。\ 循環が残りうるのは $n = -1$ だけ、流束が残りうるのは $n = -2$ だけ。]
  ]
  #verify(
    unit: [$n$ は単位のない数なので、$bold(r) dot bold(E) \/ (n + 1)$ の単位は「場の単位 $times$ m」で、勾配をとると場の単位に戻ります。$bold(B) times bold(r) \/ (n + 2)$ も同じで、回転をとると $bold(B)$ の単位に戻ります。],
    limit: [一様な場（$n = 0$）では、$phi = -bold(E) dot bold(r)$、$bold(A) = (1 \/ 2) bold(B) times bold(r)$ となり、知っている式に戻ります。],
    number: [例を2つ試します。1つめの $bold(E) = (y z, z x, x y)$ は渦なしの2次の場です。$bold(r) dot bold(E) = 3 x y z$ なので $phi = -x y z$ で、$-nabla phi$ は $bold(E)$ に戻ります。2つめの、逆2乗の場 $bold(r) \/ r^3$ は、$-2$ 次で渦なしなので、(1) の式は使えます。$bold(r) dot bold(E) = 1 \/ r$、$n + 1 = -1$ から $phi = -(1 \/ r) \/ (-1) = 1 \/ r$ となり、$-nabla phi$ は $bold(r) \/ r^3$ に戻ります。],
  )
  #pitfall[
    #slip([$n + 1$ で割るのを忘れて $phi = -bold(r) dot bold(E)$ とする], [まっすぐな道の途中では、場の大きさが $lambda^n$ 倍に変わります。], [一様な場では $n + 1 = 1$ なので気づけません。確かめの $bold(E) = (y z, z x, x y)$ では、$-nabla phi$ が $bold(E)$ の3倍になって気づけます。])
    #slip([渦なしかどうかを確かめずに (1) の式を使う], [途中で $partial E_y \/ partial x = partial E_x \/ partial y$ などを使っています。], [回る場 $(-y, x, 0)$（1次）では、$bold(r) dot bold(E) = 0$ から $phi = 0$ となり、$-nabla phi$ が $bold(E)$ に戻らないことで気づけます。])
    #slip([(3) から、「$-1$ 次の渦なしの場には、いつも循環がある」と読む], [示したのは、$-1$ 次でなければ循環が0になることだけです。], [$bold(r) \/ r^2$ は $-1$ 次の渦なしの場ですが、$phi = -ln r$ と書けて、循環は0です。例を1つ試すと気づけます。])
  ]
  #further[
    成分が多項式の場は、次数の同じ項どうしに分けると、それぞれが $n$ 次の場になります。だから、湧き出しなしの多項式の場なら、次数ごとに (2) の式を使って足すだけで、積分をせずにベクトルポテンシャルが書けます。たとえば $bold(B) = (1 + y, z, x)$ なら、$(1 \/ 2)(1, 0, 0) times bold(r) = (0, -z \/ 2, y \/ 2)$ を、(2) の答えに足します。
  ]
]
