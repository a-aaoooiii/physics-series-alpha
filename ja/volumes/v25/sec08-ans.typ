#import "/template/physics.typ": *

#ans-chapter([第8節　コーシーの積分公式])

#answer("s8.1", [8.1], aim: [積分公式の導き方（小さな円への変形、中心の値と残りへの分け方、残りの見積もり）を、具体的な関数で自分でたどること。被積分関数を「正則な $f$」と「$(z - z_0)^(n + 1)$」に分けて、導関数の公式を使うこと。])[
  #strong[(1)]　被積分関数 $upright(e)^z \/ (z - 1)$ は、$z = 1$ を除いて正則です。$z = 1$ は円 $abs(z) = 2$ の内側にあり、そこから円までの距離は1です。

  ステップ1：$epsilon < 1$ として、$z = 1$ を中心とする半径 $epsilon$ の円 $C_epsilon$ をとると、$C_epsilon$ は円 $abs(z) = 2$ の内側に収まります。

  2つの円にはさまれた領域で被積分関数は正則なので、積分路の変形から
  $ integral.cont_(abs(z) = 2) (upright(e)^z)/(z - 1) dif z = integral.cont_(C_epsilon) (upright(e)^z)/(z - 1) dif z $
  です。左辺は $epsilon$ によらないので、右辺も $epsilon$ によりません。

  ステップ2：分子を $upright(e)^z = upright(e) + (upright(e)^z - upright(e))$ と分けます（$upright(e)$ は $z = 1$ での値 $upright(e)^1$ です）。
  $ integral.cont_(C_epsilon) (upright(e)^z)/(z - 1) dif z = upright(e) integral.cont_(C_epsilon) (dif z)/(z - 1) + integral.cont_(C_epsilon) (upright(e)^z - upright(e))/(z - 1) dif z $
  1つ目の積分は $2 pi upright(i)$ なので、1つ目の項は $2 pi upright(i) upright(e)$ です。

  ステップ3：$C_epsilon$ の上での $abs(upright(e)^z - upright(e))$ の最大値を $M_epsilon$ とします。$upright(e)^z$ は連続なので、$epsilon -> 0$ で $M_epsilon -> 0$ です。

  円の上では $abs(z - 1) = epsilon$、円の長さは $2 pi epsilon$ なので、大きさの見積もりから、2つ目の項の大きさは
  $ M_epsilon/epsilon dot 2 pi epsilon = 2 pi M_epsilon $
  以下で、$epsilon$ を小さくすると0に近づきます。ところが2つ目の項は、もとの積分から $2 pi upright(i) upright(e)$ を引いた値なので、$epsilon$ によりません。

  $epsilon$ によらずに、いくらでも0に近い値は0だけなので、残りの項は0です。

  だから、積分は $2 pi upright(i) upright(e)$ です。積分公式に $f(z) = upright(e)^z$、$z_0 = 1$ を当てはめた $2 pi upright(i) f(1) = 2 pi upright(i) upright(e)$ と一致します。

  #colbreak()
  #strong[確認問題 8.1　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$f(z) = cos z$、$z_0 = 0$、$n + 1 = 3$（$n = 2$）と見ます。$cos z$ は平面全体で正則で、$z_0 = 0$ は円の内側です。導関数の公式から
  $ integral.cont_(abs(z) = 1) (cos z)/z^3 dif z = (2 pi upright(i))/(2!) f''(0) $
  です。$f''(z) = -cos z$ なので $f''(0) = -1$ で、答えは $(2 pi upright(i) \/ 2) times (-1) = -pi upright(i)$ です。
  ]
]

#pagebreak(weak:true)
#answer("s8.2", [8.2], aim: [積分公式から平均値の性質を自分で導き、具体的な関数で確かめること。収束半径を、展開せずに特異点の位置から求め、「定理から少なくともその距離」と「関数が無限大になるので、それより大きくない」の2つの理由で決めること。])[
  #strong[(1)]　$z = 1 + upright(e)^(upright(i) theta)$（$0 <= theta <= 2 pi$）とおくと、$dif z = upright(i) upright(e)^(upright(i) theta) dif theta$、$z - 1 = upright(e)^(upright(i) theta)$ なので、$dif z \/ (z - 1) = upright(i) dif theta$ です。$theta$ を0から $2 pi$ まで動かすと、$z$ は円を反時計回りに1周します。積分公式に入れると
  $ f(1) = 1/(2 pi upright(i)) integral.cont f(z)/(z - 1) dif z = 1/(2 pi upright(i)) integral_0^(2 pi) f(1 + upright(e)^(upright(i) theta)) dot upright(i) dif theta = 1/(2 pi) integral_0^(2 pi) f(1 + upright(e)^(upright(i) theta)) dif theta $
  です。$upright(i)$ が打ち消し合って、右辺は円の上の平均になります。

  $f(z) = z^2 + 1$ は平面全体で正則です。$f(1 + upright(e)^(upright(i) theta)) = (1 + upright(e)^(upright(i) theta))^2 + 1 = 2 + 2 upright(e)^(upright(i) theta) + upright(e)^(2 upright(i) theta)$ です。$theta$ について0から $2 pi$ まで積分すると、第6節の円に沿った積分と同じく、$upright(e)^(upright(i) theta)$ と $upright(e)^(2 upright(i) theta)$ の積分は0なので
  $ 1/(2 pi) integral_0^(2 pi) (2 + 2 upright(e)^(upright(i) theta) + upright(e)^(2 upright(i) theta)) dif theta = 1/(2 pi) dot 2 dot 2 pi = 2 $
  です。$f(1) = 1 + 1 = 2$ と一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$z^2 + 4 = 0$ となるのは $z = plus.minus 2 upright(i)$ だけで、ほかの点では分母が0にならないので正則です（商の微分）。特異点は $plus.minus 2 upright(i)$ で、$z = 1$ からの距離は、どちらも $abs(1 - 2 upright(i)) = sqrt(1 + 4) = sqrt(5)$ です。

  小さくない理由：円 $abs(z - 1) < sqrt(5)$ の内側には特異点がなく、関数は正則です。テイラー展開の定理から、収束半径は少なくとも $sqrt(5)$ です。

  大きくない理由：$z$ を $plus.minus 2 upright(i)$ に近づけると、分母が0に近づき、関数は限りなく大きくなります。もし収束半径が $sqrt(5)$ より大きければ、級数は $plus.minus 2 upright(i)$ でも正則（とくに連続）なので、有限の値に近づくはずで、食い違います（本文の $1 \/ (1 + z^2)$ と同じ理由です）。

  だから、収束半径はちょうど $sqrt(5)$ です。
  ]
]

#pagebreak(weak:true)
#answer("s8.3", [8.3], aim: [リウヴィルの定理の使い方。「平面全体で正則で有界なら定数」を、背理法で使うこと。証明のどこで「平面全体で」という条件を使っているかを言えること。])[
  #strong[(1)]　$p(z) = a_n z^n + dots + a_1 z + a_0$（$n >= 1$、$a_n != 0$）とします。$p(z)$ がどこでも0にならないなら、$1 \/ p(z)$ は分母が0にならないので、平面全体で正則です（商の微分）。

  有界であることを示します。$p(z)$ を、最高次の項でくくって
  $ p(z) = a_n z^n (1 + (a_(n - 1))/(a_n z) + dots + (a_0)/(a_n z^n)) $
  と書きます。三角不等式から、かっこの中の絶対値は
  $ 1 - ((abs(a_(n - 1)))/(abs(a_n) abs(z)) + dots + (abs(a_0))/(abs(a_n) abs(z)^n)) $
  以上です。引く分の各項は、$abs(z)$ を大きくすると0に近づきます。だから、ある半径 $R_0$ より外（$abs(z) >= R_0$）では、引く分の和が $1 \/ 2$ 以下になり、かっこの中の絶対値は $1 \/ 2$ 以上です。そこでは
  $ abs(p(z)) >= (abs(a_n) abs(z)^n)/2 >= (abs(a_n) R_0^n)/2 $
  なので、$abs(1 \/ p)$ は $2 \/ (abs(a_n) R_0^n)$ 以下です。内側の円板 $abs(z) <= R_0$ では、$abs(1 \/ p)$ は連続なので、問題文にあるとおり最大値をもちます。

  合わせて、$abs(1 \/ p)$ は平面全体で、ある数以下です。つまり $1 \/ p$ は有界です。

  #strong[(2)]　(1) とリウヴィルの定理から、$1 \/ p(z)$ は定数です。すると $p(z)$ も定数ですが、これは $p$ が1次以上であることに反します。だから「$p(z) = 0$ となる点が1つもない」という仮定は誤りで、$p$ は必ず根をもちます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$f$ が#strong[平面全体で]正則（で有界）という条件のおかげです。導関数の公式を半径 $R$ の円で使うには、その円とその内側で $f$ が正則でなければならず、見積もりに使う $abs(f) <= M$ も、その円の上で成り立っていなければなりません。

  $f(z) = z$ を単位円の内側だけで考えると、$z_0$ を中心とする円は単位円の内側に収まる必要があるので、半径は $R < 1 - abs(z_0)$ しかとれません。

  見積もりは $abs(f'(z_0)) <= 1 \/ R$（$M = 1$）で、$R$ を大きくして右辺を0に近づけるところが使えなくなります。実際 $f'(z_0) = 1$ で、$R < 1$ なら $1 <= 1 \/ R$ なので、見積もりと食い違いはありません。
  ]
]
