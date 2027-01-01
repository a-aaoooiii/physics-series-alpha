#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：f0〜f3 の形（それぞれ最大の値を1にそろえて描く）
#let fig-four = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let g(x) = calc.exp(-x * x / 2)
  // 大きさの最大：f0 = 1、f1 = 1.213、f2 = 2.292（x² = 5/2）、f3 = 5.423
  let fs = (
    (x => g(x), [$f_0$], [$sqrt(2 pi)$], c.blue),
    (x => 2 * x * g(x) / 1.2131, [$f_1$], [$-ii sqrt(2 pi)$], c.orange),
    (x => (4 * x * x - 2) * g(x) / 2.292, [$f_2$], [$-sqrt(2 pi)$], c.blue),
    (x => (8 * x * x * x - 12 * x) * g(x) / 5.423, [$f_3$], [$ii sqrt(2 pi)$], c.orange),
  )
  for (i, it) in fs.enumerate() {
    let (f, name, lam, col) = it
    let ox = 3.05 * i
    let sx = 0.32
    let sy = 0.75
    line((ox - 4 * sx - 0.05, 0), (ox + 4 * sx + 0.12, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((ox, -0.95), (ox, 1.05), stroke: st)
    content((ox + 4 * sx + 0.05, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
    curve(x => (ox + sx * x, sy * f(x)), -4, 4, n: 120, stroke: (paint: col, thickness: 1.1pt))
    content((ox, 1.12), anchor: "south", lab(size: 8.5pt, fill: col, name))
    content((ox, -1.02), anchor: "north", lab(size: 8pt, fill: c.ink)[倍率 #lam])
  }
})

#solution([4], level: "hyojun", title: [変換しても形の変わらない関数], aim: [フーリエ変換を「関数を関数に移す線形な操作」とみて、固有値の問題として扱うこと。変換の性質だけから、積分をせずに、倍率と直交を導くこと。], fuda: "10-5, 10-6, 10-7, 9-3", back: [第5節の逆変換、第6節の微分の変換と $x$ をかけた関数の変換、第7節のガウス関数の変換、第9巻第3節の固有ベクトルの直交])[
  #plan[
    フーリエ変換を1回して倍率 $lambda$ がつくなら、2回すると $lambda^2$ がつきます。一方、2回の変換は、逆変換の式と見比べると、もとの関数の左右を裏返して $2 pi$ 倍したものです。この2つを比べると、$lambda$ の値がしぼられます。

    (2) は、微分と「$x$ をかける」ことが、変換で入れかわる性質を使います。(4) は、実対称行列の直交の示し方をまねて、$lambda$ を左右に1回ずつ出します。
  ]
  #solve[
    #strong[(1)]　$tilde(f)$ の変数を $x$ と書いて、もう1回フーリエ変換すると
    $ integral_(-infinity)^infinity tilde(f)(x) upright(e)^(-ii k x) dif x $
    です。逆変換の式 $f(y) = integral tilde(f)(q) upright(e)^(ii q y) dif q \/ (2 pi)$ で、積分の変数 $q$ を $x$ と書き、$y = -k$ とおくと、右辺は、この積分を $2 pi$ で割ったものになります。したがって
    $ integral_(-infinity)^infinity tilde(f)(x) upright(e)^(-ii k x) dif x = 2 pi f(-k) $
    です。2回変換すると、もとの関数の左右を裏返して、$2 pi$ 倍したものになります。

    $tilde(f) = lambda f$ のときは、左辺は $lambda f$ の変換なので、$lambda tilde(f)(k) = lambda^2 f(k)$ です。つまり
    $ lambda^2 f(k) = 2 pi f(-k) $
    が、すべての $k$ で成り立ちます。$k$ を $-k$ に変えた $lambda^2 f(-k) = 2 pi f(k)$ も成り立つので、上の式の両辺に $lambda^2$ をかけて、これを使うと
    $ lambda^4 f(k) = 2 pi lambda^2 f(-k) = 4 pi^2 f(k) $
    です。$f$ はいつも0の関数ではないので、$f(k) != 0$ となる $k$ があり、そこで両辺を $f(k)$ で割ると $lambda^4 = 4 pi^2$ です。$lambda^2 = plus.minus 2 pi$ なので、次の4つに限られます。
    $ lambda = sqrt(2 pi), quad -ii sqrt(2 pi), quad -sqrt(2 pi), quad ii sqrt(2 pi) $
    - $lambda = plus.minus sqrt(2 pi)$ なら $lambda^2 = 2 pi$ で、$f(-k) = f(k)$、つまり偶関数です。
    - $lambda = plus.minus ii sqrt(2 pi)$ なら $lambda^2 = -2 pi$ で、$f(-k) = -f(k)$、つまり奇関数です。
    #kotae[$lambda = sqrt(2 pi)$、$-sqrt(2 pi)$（このとき偶関数）、$-ii sqrt(2 pi)$、$ii sqrt(2 pi)$（このとき奇関数）の4つ。]

    #strong[(2)]　$x f(x)$ の変換は $ii dif tilde(f) \/ upright(d) k$、$f'(x)$ の変換は $ii k tilde(f)(k)$ です。$tilde(f)(k) = lambda f(k)$ を入れると、$dif tilde(f) \/ upright(d) k = lambda f'(k)$ なので
    $ tilde(g)(k) = ii lambda f'(k) - ii k lambda f(k) = -ii lambda [k f(k) - f'(k)] = -ii lambda g(k) $
    です。$g$ も形の変わらない関数で、倍率は $-ii lambda$ です。

    $g$ がいつも0になることはありません。$x f = f'$ なら $f$ は $upright(e)^(x^2 \/ 2)$ の定数倍で、遠くで限りなく大きくなり、問題の条件に合わないからです。
    #kotae[$tilde(g)(k) = -ii lambda g(k)$。倍率は $-ii lambda$。]

    #strong[(3)]　$f'_0 = -x upright(e)^(-x^2 \/ 2)$ なので
    $ f_1 = x f_0 - f'_0 = 2 x upright(e)^(-x^2 \/ 2) $
    です。2回目は、$f'_1 = (2 - 2 x^2) upright(e)^(-x^2 \/ 2)$ なので
    $ f_2 = x f_1 - f'_1 = [2 x^2 - (2 - 2 x^2)] upright(e)^(-x^2 \/ 2) = (4 x^2 - 2) upright(e)^(-x^2 \/ 2) $
    です。3回目は、$f'_2 = [8 x - x (4 x^2 - 2)] upright(e)^(-x^2 \/ 2) = (10 x - 4 x^3) upright(e)^(-x^2 \/ 2)$ なので
    $ f_3 = x f_2 - f'_2 = [4 x^3 - 2 x - (10 x - 4 x^3)] upright(e)^(-x^2 \/ 2) = (8 x^3 - 12 x) upright(e)^(-x^2 \/ 2) $
    です。倍率は、(2) から、1回ごとに $-ii$ がかかります。$f_0$ の $sqrt(2 pi)$ から始めると、順に $-ii sqrt(2 pi)$、$-sqrt(2 pi)$、$ii sqrt(2 pi)$ で、(1) の4つがすべて出てきます。偶関数と奇関数が交互に現れることも、(1) と合っています（図1）。

    #zu([1], fig-four, [$f_0$、$f_1$、$f_2$、$f_3$ の形と倍率。縦の大きさは、それぞれ見やすくそろえてある。青は偶関数、橙は奇関数。])
    #kotae[$f_1 = 2 x upright(e)^(-x^2 \/ 2)$（倍率 $-ii sqrt(2 pi)$）、$f_2 = (4 x^2 - 2) upright(e)^(-x^2 \/ 2)$（$-sqrt(2 pi)$）、\ $f_3 = (8 x^3 - 12 x) upright(e)^(-x^2 \/ 2)$（$ii sqrt(2 pi)$）。]

    #strong[(4)]　左辺の $tilde(f)(k)$ を定義の積分で書きます。$f$ も $g$ も遠くで速く0に近づくので、被積分関数の大きさ $|f(x)| |g(k)|$ の重積分は有限で、積分の順番を入れかえられます。
    $ integral_(-infinity)^infinity tilde(f)(k) g(k) dif k &= integral_(-infinity)^infinity integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) g(k) dif x dif k \
      &= integral_(-infinity)^infinity f(x) [integral_(-infinity)^infinity g(k) upright(e)^(-ii k x) dif k] dif x = integral_(-infinity)^infinity f(x) tilde(g)(x) dif x $
    かっこの中は、$g$ のフーリエ変換を $x$ で読んだ値です。

    $tilde(f) = lambda f$、$tilde(g) = mu g$ とします。左辺は $lambda integral f g dif x$、右辺は $mu integral f g dif x$ になるので（積分の変数の名前は何でもかまいません）
    $ (lambda - mu) integral_(-infinity)^infinity f(x) g(x) dif x = 0 $
    です。$lambda != mu$ なら、積分は0です。

    $f_0$ と $f_2$ の場合を直接計算します。ガウス積分の値は $sqrt(pi)$、それに $x^2$ をかけた $x^2 upright(e)^(-x^2)$ の積分の値は $sqrt(pi) \/ 2$ なので、次のように、確かに0になります。
    $ integral_(-infinity)^infinity f_0 f_2 dif x = integral_(-infinity)^infinity (4 x^2 - 2) upright(e)^(-x^2) dif x = 4 times sqrt(pi) / 2 - 2 sqrt(pi) = 0 $

    実対称行列 $A$ では、どんな $bold(x)$、$bold(y)$ でも、$A bold(x)$ と $bold(y)$ の内積が、$bold(x)$ と $A bold(y)$ の内積に等しくなります。固有値 $lambda$、$mu$ の固有ベクトルを入れると、内積に $lambda - mu$ をかけたものが0になり、直交が出ました。ここでは、行列 $A$ の役をフーリエ変換が、内積の役を $integral f g dif x$ がしています。$A$ が対称であること（$a_(i j) = a_(j i)$）にあたるのは、$upright(e)^(-ii k x)$ が、$k$ と $x$ を入れかえても変わらないことです。ただし、対応するのは、対称であることと、そこから出る直交だけです。$upright(e)^(-ii k x)$ は実数ではないので、実対称行列の「固有値はすべて実数」という性質は成り立たず、倍率には $plus.minus ii sqrt(2 pi)$ も出てきました。
    #kotae[$(lambda - mu) integral f g dif x = 0$ なので、$lambda != mu$ なら積分は0。\ フーリエ変換が対称な行列に、倍率が固有値に、関数が固有ベクトルにあたる（倍率は実数とは限らない）。]
  ]
  #verify(
    unit: [$tilde(f)(k) = lambda f(k)$ の $k$ には、$f$ の変数と同じ数を入れるので、$x$ と $k$ がどちらも単位のない数でなければ、この問いは意味をもちません。長さの単位のある $x$ では、$x$ を決まった長さ $ell$ で割った数を使います。],
    number: [$f_2$ の変換を、$k = 0$ で確かめます。$k = 0$ での値は $f_2$ の面積で、$upright(e)^(-x^2 \/ 2)$ と $x^2 upright(e)^(-x^2 \/ 2)$ の面積がどちらも $sqrt(2 pi)$ なので、$4 sqrt(2 pi) - 2 sqrt(2 pi) = 2 sqrt(2 pi)$ です。倍率 $-sqrt(2 pi)$ を $f_2 (0) = -2$ にかけても $2 sqrt(2 pi)$ で、一致します。],
    other: [実数の偶関数の変換は実数、実数の奇関数の変換は純虚数です。(3) の $f_0$、$f_2$ の倍率が実数、$f_1$、$f_3$ の倍率が純虚数であることと合います。],
    other-label: [偶奇],
  )
  #pitfall[
    #slip([(1) で、2回変換するともとに戻る（$2 pi f(k)$ になる）とする。], [もとに戻すのは、指数の符号が逆の逆変換です。同じ変換を2回すると、左右が裏返ります。], [$lambda = plus.minus sqrt(2 pi)$ しか出ず、奇関数の $f_1$ の倍率 $-ii sqrt(2 pi)$ が入りません。実数の奇関数の変換は純虚数なので、倍率も純虚数のはずです。])
    #slip([(2) で、$x f(x)$ の変換を $-ii dif tilde(f) \/ upright(d) k$ とする。], [$k$ で微分すると $-ii x$ が出るので、それを打ち消すには $ii$ をかけます。], [$tilde(g) = -ii lambda [k f(k) + f'(k)]$ となり、$g$ の定数倍になりません。$f_0$ で試すと、かっこの中が0になって、$f_1$ の変換が0という、おかしな結果になります。])
  ]
  #further[
    倍率が等しい2つの関数については、(4) からは何も言えません（たとえば、(2) の操作を4回すると、倍率は $sqrt(2 pi)$ に戻ります）。ここで作った $f_0$、$f_1$、$f_2$、… は、ばねにつながれた粒子を量子力学で扱うときの、エネルギーの決まった状態を表す関数です（第39巻第5節「調和振動子」）。
  ]
]
