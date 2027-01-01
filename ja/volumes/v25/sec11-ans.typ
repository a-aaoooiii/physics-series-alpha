#import "/template/physics.typ": *

#ans-chapter([第11節　留数で解く実積分])

#answer("s11.1", [11.1], aim: [上半分の平面の極だけを選び、留数の和の $2 pi upright(i)$ 倍で実軸の積分を求めること。半円に沿う積分が0に近づくことを、$M L$ の見積もりで自分で示せること。])[
  (1)(2) は、どちらも分母の次数が分子より2大きく、分母は実軸の上で0にならないので、本文の定理が使えます。

  #strong[(1)]　$x^2 + 4 = 0$ の解は $plus.minus 2 upright(i)$ で、上半分の平面にあるのは $2 upright(i)$ です。$g = 1$、$h = z^2 + 4$ とすると $h' = 2 z$ なので、留数は $1 \/ (2 dot 2 upright(i)) = 1 \/ (4 upright(i))$ で
  $ integral_(-infinity)^infinity (dif x)/(x^2 + 4) = 2 pi upright(i) dot 1/(4 upright(i)) = pi/2 $
  です。

  #strong[(2)]　$z^2 + 2 z + 2 = 0$ の解は、解の公式から $z = -1 plus.minus upright(i)$ です。上半分の平面にあるのは $-1 + upright(i)$ です。$h' = 2 z + 2$ は、そこで $2 upright(i)$ になるので、留数は $1 \/ (2 upright(i))$ で
  $ integral_(-infinity)^infinity (dif x)/(x^2 + 2 x + 2) = 2 pi upright(i) dot 1/(2 upright(i)) = pi $
  です。分母は $(x + 1)^2 + 1$ なので、$x + 1$ を新しい変数にすると、本文の最初の例と同じ積分 $integral dif x \/ (1 + x^2) = pi$ になり、答えが一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　半円の上では $abs(z) = R$ なので、三角形の不等式を逆向きに使うと（2辺の差は残りの1辺より短い）$abs(z + 1) >= abs(z) - 1 = R - 1$ です。同じ不等式をもう1回使って
  $ abs(z^2 + 2 z + 2) = abs((z + 1)^2 + 1) >= abs(z + 1)^2 - 1 >= (R - 1)^2 - 1 = R^2 - 2 R $
  です。$R > 2$ なら右辺は正なので、半円の上で $abs(1 \/ (z^2 + 2 z + 2)) <= 1 \/ (R^2 - 2 R)$ です。半円の長さは $pi R$ なので、$M L$ の見積もりから
  $ abs(integral_(C_R) (dif z)/(z^2 + 2 z + 2)) <= (pi R)/(R^2 - 2 R) = pi/(R - 2) $
  で、$R -> infinity$ で0に近づきます。
  ]
]

#pagebreak(weak:true)
#answer("s11.2", [11.2], aim: [$z = upright(e)^(upright(i) theta)$ の置きかえで、三角関数の積分を単位円の内側の留数の計算にすること。$sin theta$ の置きかえも使えること。])[
  $sin theta = (z - 1 \/ z) \/ (2 upright(i))$、$dif theta = upright(d) z \/ (upright(i) z)$ を入れます。$4 sin theta = (2 \/ upright(i))(z - 1 \/ z) = -2 upright(i) (z - 1 \/ z)$ なので、分母と分子に $z$ をかけると
  $ integral.cont_(abs(z) = 1) 1/(5 - 2 upright(i) (z - 1 \/ z)) (dif z)/(upright(i) z) = integral.cont_(abs(z) = 1) (dif z)/(upright(i) (5 z - 2 upright(i) z^2 + 2 upright(i))) = integral.cont_(abs(z) = 1) (dif z)/(2 z^2 + 5 upright(i) z - 2) $
  です（$upright(i) (5 z - 2 upright(i) z^2 + 2 upright(i)) = 5 upright(i) z + 2 z^2 - 2$）。$2 z^2 + 5 upright(i) z - 2 = 0$ の解は、解の公式から
  $ z = (-5 upright(i) plus.minus sqrt(-25 + 16))/4 = (-5 upright(i) plus.minus 3 upright(i))/4 $
  で、解は $z = -upright(i) \/ 2$ と $z = -2 upright(i)$ です。単位円の内側にあるのは、$-upright(i) \/ 2$ だけです。$g = 1$、$h = 2 z^2 + 5 upright(i) z - 2$ とすると、$h' = 4 z + 5 upright(i)$ は $z = -upright(i) \/ 2$ で $3 upright(i)$ なので、留数は $1 \/ (3 upright(i))$ です。積分は
  $ 2 pi upright(i) dot 1/(3 upright(i)) = (2 pi)/3 $
  です。$5 + 4 sin theta$ は1と9のあいだにあるので、被積分関数は $1 \/ 9$ と1のあいだにあり、答えは $2 pi \/ 9$ と $2 pi$ のあいだのはずです。$2 pi \/ 3$ は合っています。
]

#pagebreak(weak:true)
#answer("s11.3", [11.3], aim: [閉じる側を、$upright(e)^(plus.minus upright(i) z)$ の大きさから選べること（下で閉じると時計回りで $-2 pi upright(i)$ 倍）。$upright(e)^(upright(i) z)$ にかかる部分が $1 \/ R$ の速さでしか小さくならないときに、ジョルダンの補題が必要になること。])[
  #strong[(1)]　$z = x + upright(i) y$ とすると $upright(e)^(-upright(i) z) = upright(e)^(-upright(i) x + y)$ なので、$abs(upright(e)^(-upright(i) z)) = upright(e)^y$ です。これは $y < 0$（下半分）で1より小さく、$y > 0$（上半分）では大きくなります。だから、#strong[下]に半円を足して閉じます。下の半円の上では $abs(upright(e)^(-upright(i) z)) <= 1$、$abs(1 \/ (z^2 + 1)) <= 1 \/ (R^2 - 1)$ なので、$M L$ の見積もり $pi R \/ (R^2 - 1)$ で、半円に沿う積分は0に近づきます（ジョルダンの補題の $k = -1 < 0$ の場合を使っても同じです）。

  下で閉じた曲線は時計回りなので、内側の極 $-upright(i)$ での留数に $-2 pi upright(i)$ をかけます。$g = upright(e)^(-upright(i) z)$、$h = z^2 + 1$ とすると、$h' = 2 z$ は $-upright(i)$ で $-2 upright(i)$ なので
  $ op("Res") = (upright(e)^(-upright(i) dot (-upright(i))))/(-2 upright(i)) = (upright(e)^(-1))/(-2 upright(i)) $
  です。だから
  $ integral_(-infinity)^infinity (upright(e)^(-upright(i) x))/(x^2 + 1) dif x = -2 pi upright(i) dot (upright(e)^(-1))/(-2 upright(i)) = pi/upright(e) $
  です。$upright(e)^(-upright(i) x) = cos x - upright(i) sin x$ の実部は $cos x$ なので、$integral_(-infinity)^infinity cos x \/ (x^2 + 1) dif x = pi \/ upright(e)$ です（虚部の $-sin x \/ (x^2 + 1)$ の積分は、奇関数なので0です）。指数の符号を逆にすると上半円で閉じます。極 $upright(i)$ での留数は $1 \/ (2 upright(i) upright(e))$ なので、積分はやはり $pi \/ upright(e)$ です。

  #colbreak()
  #strong[確認問題 11.3　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$x sin x = op("Im")(x upright(e)^(upright(i) x))$ なので、$z upright(e)^(upright(i) z) \/ (z^2 + 1)$ を、実軸と上半分の半円でできた曲線で積分します（$abs(upright(e)^(upright(i) z)) = upright(e)^(-y)$ は上半分で小さいので、上で閉じます）。内側の極は $z = upright(i)$ だけで、留数は
  $ (upright(i) upright(e)^(upright(i) dot upright(i)))/(2 upright(i)) = (upright(e)^(-1))/2 $
  です。半円の上では $g(z) = z \/ (z^2 + 1)$ の大きさが $R \/ (R^2 - 1)$ 以下で、$R -> infinity$ で0に近づきます。だからジョルダンの補題（$k = 1$）で、半円に沿う積分は0に近づきます（大きさの見積もり $M L$ では $R \/ (R^2 - 1) times pi R -> pi$ で、0に近づくことを示せません）。

  実軸の積分は、$integral_(-R)^R$ の $R -> infinity$ の極限として求めました（本文の深追い注意）。したがって
  $ integral_(-infinity)^infinity (x upright(e)^(upright(i) x))/(x^2 + 1) dif x = 2 pi upright(i) dot (upright(e)^(-1))/2 = (pi upright(i))/upright(e) $
  で、虚部をとって
  $ integral_(-infinity)^infinity (x sin x)/(x^2 + 1) dif x = pi/upright(e) $
  です（実部の $x cos x \/ (x^2 + 1)$ は奇関数なので、$integral_(-R)^R$ はどの $R$ でも0で、左辺の実部が0であることとも合っています）。
  ]
]
