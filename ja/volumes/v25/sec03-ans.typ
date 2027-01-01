#import "/template/physics.typ": *

#ans-chapter([第3節　正則関数])

#answer("s3.1", [3.1], aim: [実部と虚部を取り出して関係式を確かめること。導関数を偏導関数から組み立てて、実数のときと同じ公式になることを確かめること。ヤコビ行列が「回転と拡大」の形になり、回る角と倍率が $f'$ から読めること。])[
  #strong[(1)]　$(x + upright(i) y)^3$ を二項展開します。$upright(i)^2 = -1$、$upright(i)^3 = -upright(i)$ なので
  $ (x + upright(i) y)^3 = x^3 + 3 x^2 (upright(i) y) + 3 x (upright(i) y)^2 + (upright(i) y)^3 = x^3 - 3 x y^2 + upright(i)(3 x^2 y - y^3) $
  です。$u = x^3 - 3 x y^2$、$v = 3 x^2 y - y^3$ です。偏導関数は
  $ (partial u)/(partial x) = 3 x^2 - 3 y^2, quad (partial v)/(partial y) = 3 x^2 - 3 y^2, quad (partial u)/(partial y) = -6 x y, quad (partial v)/(partial x) = 6 x y $
  で、$partial u \/ partial x = partial v \/ partial y$、$partial u \/ partial y = -partial v \/ partial x$ が、どの $(x, y)$ でも成り立ちます。偏導関数はどれも連続なので、$z^3$ は平面全体で正則です。導関数は
  $ f' = 3 x^2 - 3 y^2 + 6 upright(i) x y = 3 (x^2 - y^2 + 2 upright(i) x y) = 3 (x + upright(i) y)^2 = 3 z^2 $
  です（かっこの中は $(x + upright(i) y)^2$ を展開した形です）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　点 $1 + upright(i)$ は $x = 1$、$y = 1$ の点です。(1) の偏導関数に入れると
  $ (partial u)/(partial x) = 0, quad (partial u)/(partial y) = -6, quad (partial v)/(partial x) = 6, quad (partial v)/(partial y) = 0 $
  なので、ヤコビ行列は
  $ mat(0, -6; 6, 0) $
  です。$p = 0$、$q = 6$ とすると、1行目が $(p, -q)$、2行目が $(q, p)$ の「回転と拡大」の形です。$p + upright(i) q = 6 upright(i)$ は、(1) の $f' = 3 z^2$ に $z = 1 + upright(i)$ を入れた $3 (1 + upright(i))^2 = 3 dot 2 upright(i) = 6 upright(i)$ と一致します。

  $6 upright(i) = 6 upright(e)^(upright(i) pi \/ 2)$ なので、この点のすぐそばで、$f$ は小さな図形を $90 degree$ 回して6倍にします。
  ]
]

#pagebreak(weak:true)
#answer("s3.2", [3.2], aim: [差の比を2つの向きで計算して、微分できない点を見分けること。関係式が成り立つ点を探し、「微分可能な点」と「正則な領域」を区別すること。$1 \/ z$ のように少し込み入った関数でも、関係式から導関数が求まること。])[
  #strong[(1)]　点 $upright(i)$ は $x = 0$、$y = 1$ の点で、$f(upright(i)) = 0 + 1 + 0 = 1$ です。

  実軸の向き（$h = Delta x$）では、$x = Delta x$、$y = 1$ を入れて
  $ (f(upright(i) + Delta x) - f(upright(i)))/(Delta x) = ((Delta x)^2 + 1 + 2 upright(i) Delta x - 1)/(Delta x) = Delta x + 2 upright(i) $
  で、$Delta x -> 0$ で $2 upright(i)$ に近づきます。

  虚軸の向き（$h = upright(i) Delta y$）では、$x = 0$、$y = 1 + Delta y$ を入れ、$1 \/ upright(i) = -upright(i)$ を使うと
  $ (f(upright(i) + upright(i) Delta y) - f(upright(i)))/(upright(i) Delta y) = ((1 + Delta y)^2 - 1)/(upright(i) Delta y) = (2 Delta y + (Delta y)^2)/(upright(i) Delta y) = -upright(i) (2 + Delta y) $
  で、$Delta y -> 0$ で $-2 upright(i)$ に近づきます。2つの向きで値が違うので、$f$ は点 $upright(i)$ では微分できません。

  次に、関係式ですべての点を調べます。$u = x^2 + y^2$、$v = 2 x y$ なので
  $ (partial u)/(partial x) = 2 x, quad (partial v)/(partial y) = 2 x, quad (partial u)/(partial y) = 2 y, quad (partial v)/(partial x) = 2 y $
  です。1つ目の関係式 $2 x = 2 x$ はどこでも成り立ちます。2つ目の関係式は $2 y = -2 y$ で、$y = 0$ のときだけ成り立ちます。

  偏導関数はどれも連続なので、定理の後半から、$f$ は実軸の上の点でだけ微分可能です。導関数は、$y = 0$ を入れて $partial u \/ partial x + upright(i) thin partial v \/ partial x = 2 x$ です。

  点 $upright(i)$ は実軸の上にないので、最初に差の比で調べた結果と合っています。

  正則かどうかを調べます。実軸の上の点を中心とする円は、どんなに小さくても、実軸の外の点（微分できない点）を含みます。

  実軸の外の点では、そもそも微分できません。だから、$f$ はどこでも正則ではありません。

  #colbreak()
  #strong[確認問題 3.2　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　分母と分子に $overline(z) = x - upright(i) y$ をかけると
  $ 1/z = (x - upright(i) y)/(x^2 + y^2), quad u = x/(x^2 + y^2), quad v = -y/(x^2 + y^2) $
  です（$z != 0$）。$r^2 = x^2 + y^2$ と書いて、商の微分で偏導関数を計算します。
  $ (partial u)/(partial x) = (r^2 - x dot 2 x)/r^4 = (y^2 - x^2)/r^4, quad (partial v)/(partial y) = -(r^2 - y dot 2 y)/r^4 = (y^2 - x^2)/r^4 $
  $ (partial u)/(partial y) = -(x dot 2 y)/r^4 = -(2 x y)/r^4, quad (partial v)/(partial x) = (y dot 2 x)/r^4 = (2 x y)/r^4 $
  1つ目の関係式も2つ目の関係式も、$z != 0$ のすべての点で成り立ちます。偏導関数は原点以外で連続なので、$1 \/ z$ は原点以外のすべての点で微分可能です。

  原点を除いた平面は領域なので、$1 \/ z$ はそこで正則です。導関数は
  $ f' = (y^2 - x^2 + 2 upright(i) x y)/r^4 = -((x - upright(i) y)^2)/r^4 = -(overline(z)^2)/((z overline(z))^2) = -1/z^2 $
  です。2つ目の等号では $(x - upright(i) y)^2 = x^2 - y^2 - 2 upright(i) x y$ を、3つ目の等号では $r^2 = z overline(z)$ を使いました。商の規則で求めた $(1 \/ z)' = -1 \/ z^2$ と一致します。

  原点では $1 \/ z$ がそもそも定義されないので、微分可能ではありません。
  ]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [関係式が $u$ と $v$ を強く結んでいるので、片方を決めるともう片方も決まること。偏導関数が0の関数は、領域の中で一定であること。])[
  $v = 0$ なら、$partial v \/ partial x = partial v \/ partial y = 0$ です。関係式から
  $ (partial u)/(partial x) = (partial v)/(partial y) = 0, quad (partial u)/(partial y) = -(partial v)/(partial x) = 0 $
  で、$u$ の偏導関数が領域のどこでも0です。

  領域の中の2点は、領域からはみ出さない折れ線で結べます。領域は境目を含めないので、折れ線の各点のまわりには、領域に収まる小さな円があります。

  その円の中で、折れ線を、軸に平行な短い線分の階段に置きかえられます。$x$ に平行な線分の上では $partial u \/ partial x = 0$ から $u$ が変わらず、$y$ に平行な線分の上では $partial u \/ partial y = 0$ から $u$ が変わりません。

  だから $u$ は領域全体で同じ値で、$f = u$ は定数です。

  同じ考え方で、実部が同じ2つの正則関数 $f_1$、$f_2$ は、虚部が定数だけしか違わないことも言えます（本文の「よくある誤解」）。

  差 $f_1 - f_2$ は、微分の規則から正則で、実部が0です。その虚部を $w$ とすると、関係式から $partial w \/ partial y = 0$、$partial w \/ partial x = 0$ なので、上と同じように、$w$ は領域全体で同じ値です。
]
]
