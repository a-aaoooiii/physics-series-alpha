#import "/template/physics.typ": *

#ans-chapter([第4節　正則関数と平面の場])

#answer("s4.1", [4.1], aim: [ラプラス方程式を確かめること。関係式を「偏微分方程式」として解いて、共役調和関数を組み立てること。勾配の直交と、$(u, -v)$ と $(u, v)$ の違いを、計算で確かめること。])[
  #strong[(1)]　$partial^2 u \/ partial x^2 = 0$、$partial^2 u \/ partial y^2 = 0$ なので、足すと0です。$u$ は調和関数です。

  #strong[(2)]　1つ目の関係式から
  $ (partial v)/(partial y) = (partial u)/(partial x) = y $
  です。これを $y$ で積分すると、$x$ だけの関数 $g(x)$ が積分定数の代わりに残って
  $ v = y^2/2 + g(x) $
  です。これを2つ目の関係式に入れると
  $ (partial v)/(partial x) = g'(x), quad -(partial u)/(partial y) = -x $
  が等しいので、$g'(x) = -x$ です。積分して、$C$ を定数とすると $g(x) = -x^2 \/ 2 + C$ で、$v = (y^2 - x^2) \/ 2 + C$ です。原点で0になる条件から $C=0$ です。$z^2 = x^2 - y^2 + 2 upright(i) x y$ に $-upright(i) \/ 2$ をかけると $x y + upright(i) (y^2 - x^2) \/ 2$ なので
  $ u + upright(i) v = -upright(i)/2 z^2 $
  です。

  #colbreak()
  #strong[確認問題 4.1　解答の続き]

  #strong[(3)]　$nabla u = (y, x)$、$nabla v = (-x, y)$ なので、$nabla u dot nabla v = -x y + x y = 0$ です。原点以外では、2つの勾配はどちらも0でなく直交しているので、勾配に垂直な等高線どうしも直角に交わります。原点では勾配がどちらも0です。$u = 0$ の線は座標軸（$x = 0$ と $y = 0$）、$v = 0$ の線は $y = plus.minus x$ なので、$45 degree$ で交わります。$f = -(upright(i) \/ 2) z^2$ の導関数 $-upright(i) z$ が、原点で0になるからです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　湧き出しも渦もないのは $(u, -v)$ です。\ 場 $(u, -v) = (x y, (x^2 - y^2) \/ 2 )$ の発散と回転は
  $ (partial u) / (partial x) + (partial (-v)) / (partial y) = y - y = 0, quad (partial (-v)) / (partial x) - (partial u) / (partial y) = x - x = 0 $
  です。いっぽう、場 $(u, v)$ の発散と回転は
  $ (partial u) / (partial x) + (partial v) / (partial y) = y + y = 2 y, quad (partial v) / (partial x) - (partial u) / (partial y) = -x - x = -2 x $
  です。本文で場を $(u, -v)$ と決めたとおりです。
  ]
]

#pagebreak(weak:true)
#answer("s4.2", [4.2], aim: [複素ポテンシャルから流れ関数と速度を求めること。一様な流れに「円柱を置いた」流れを読み取ること。])[
  #strong[(1)]　$1 \/ z = overline(z) \/ r^2 = (x - upright(i) y) \/ r^2$（$r^2 = x^2 + y^2$）なので
  $ Phi = U (x + upright(i) y + a^2 (x - upright(i) y)/r^2) $
  で、虚部をとると
  $ psi = U (y - (a^2 y)/r^2) = U y (1 - a^2/r^2) $
  です。円 $|z| = a$ の上では $r = a$ なので $psi = 0$ で、この円は流線です。流れは円を横切らないので、円柱（断面が円の柱）を置いた流れとして読めます。

  #strong[(2)]　$|z|$ が大きいと $a^2 \/ z$ は0に近づき、$Phi approx U z$ です。遠くでは、$x$ の向きへ速さ $U$ の一様な流れです。

  #strong[(3)]　導関数は $dif Phi \/ upright(d) z = U (1 - a^2 \/ z^2)$ です。$z = upright(i) a$ では $z^2 = -a^2$ なので
  $ (dif Phi)/(dif z) = U (1 + 1) = 2 U $
  です。$F_x - upright(i) F_y = 2 U$ から、速度は $x$ の向きに $2 U$ で、遠くの流れの2倍の速さです。$z = a$ では $z^2 = a^2$ なので $dif Phi \/ upright(d) z = 0$ で、流れが止まっています。

  遠くの流れは $+x$ の向きなので、$z = a$ は円柱の後ろ側（下流側）の、上下を回ってきた流れが合流する点です。

  $z = -a$ でも $dif Phi \/ upright(d) z = 0$ で、こちらは正面（上流側）の、流れがぶつかって上下に分かれる点です。

  #colbreak()
  #strong[確認問題 4.2　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　点 $z = -upright(i) a$（下）のほうが速くなります。渦を足した $Phi = U (z + a^2 \/ z) - upright(i) (Gamma \/ 2 pi) log z$ の虚部は
  $ psi = U y (1 - a^2/r^2) - Gamma/(2 pi) ln r $
  です。円 $|z| = a$ の上では、1つ目の項は (1) と同じく0で、2つ目の項は $-(Gamma \/ 2 pi) ln a$ で一定です。$psi$ が一定なので、円はやはり流線です。導関数は
  $ (dif Phi)/(dif z) = U (1 - a^2/z^2) - upright(i) Gamma/(2 pi z) $
  です。$z = upright(i) a$ では $z^2 = -a^2$、$1 \/ z = -upright(i) \/ a$ なので $dif Phi \/ upright(d) z = 2 U - Gamma \/ (2 pi a)$、$z = -upright(i) a$ では $1 \/ z = upright(i) \/ a$ なので $dif Phi \/ upright(d) z = 2 U + Gamma \/ (2 pi a)$ です。どちらも実数なので、速度は $x$ の向きで、速さは上で $|2 U - Gamma \/ (2 pi a)|$、下で $2 U + Gamma \/ (2 pi a)$ です。

  したがって、下のほうが速くなります。この渦は反時計回りに回る流れで、円の下では一様な流れと同じ $+x$ の向きに、上では逆の向きに回るからです。
  ]
]

#pagebreak(weak:true)
#answer("s4.3", [4.3], aim: [正則関数の和で、2つの源の場を重ね合わせること。電場の向きを、物理の考えでも確かめること。])[
  #strong[(1)]　点 $z = d$ を通る線電荷の複素ポテンシャルは、本文の式の $z$ を、その点からのずれ $z - d$ に置きかえた $-(lambda \/ 2 pi epsilon_0) log(z - d)$ です。$-lambda$ の直線は、$lambda$ を $-lambda$ に、$z - d$ を $z + d$ に置きかえて、$+(lambda \/ 2 pi epsilon_0) log(z + d)$ です。足し合わせると
  $ Phi = -lambda/(2 pi epsilon_0) (log(z - d) - log(z + d)) $
  です。

  #strong[(2)]　実部は、$op("Re") log w = ln |w|$ を使って
  $ V = -lambda/(2 pi epsilon_0) (ln |z - d| - ln |z + d|) = lambda/(2 pi epsilon_0) ln (|z + d|)/(|z - d|) $
  です。虚軸の上の点 $z = upright(i) y$ では、$|upright(i) y + d| = sqrt(d^2 + y^2) = |upright(i) y - d|$ なので、対数の中が1で、$V = 0$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$E_x - upright(i) E_y = -upright(d) Phi \/ upright(d) z$ を計算します。
  $ -(dif Phi)/(dif z) = lambda/(2 pi epsilon_0) (1/(z - d) - 1/(z + d)) $
  原点 $z = 0$ では、かっこの中は $-1 \/ d - 1 \/ d = -2 \/ d$ なので
  $ E_x - upright(i) E_y = -lambda/(pi epsilon_0 d) $
  です。$E_y = 0$ で、電場は $-x$ の向きに大きさ $lambda \/ (pi epsilon_0 d)$ です。

  物理の考えで確かめます。$x = d$ の $+lambda$ の電場は、その直線から離れる向きなので、原点では $-x$ の向きに $lambda \/ (2 pi epsilon_0 d)$ です。

  $x = -d$ の $-lambda$ の電場は、その直線へ向かう向きなので、原点ではやはり $-x$ の向きに $lambda \/ (2 pi epsilon_0 d)$ です。足すと $-x$ の向きに $lambda \/ (pi epsilon_0 d)$ で、一致します。
  ]
]
