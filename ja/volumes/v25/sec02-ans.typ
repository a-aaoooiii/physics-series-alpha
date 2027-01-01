#import "/template/physics.typ": *

#ans-chapter([第2節　複素関数])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [$z^2$ で偏角が2倍になるので、原点で交わる2本の線のなす角も2倍になること（原点以外では角が保たれることとの違い）。像を式で求めて、$w$ 平面に描くこと。円を1周すると、像の円を2周すること。])[
  #strong[(1)]　$x$ を実数とすると、直線 $y = x$ の上の点は $z = (1 + upright(i)) x$ です。$(1 + upright(i))^2 = 1 + 2 upright(i) + upright(i)^2 = 2 upright(i)$ なので、$z^2 = 2 upright(i) x^2$ です。$x$ が実数全体を動くと、$2 x^2$ は0以上の数全体を動きます。だから像は、原点から虚軸に沿って上へのびる半直線（原点を含む）です。$x$ と $-x$ は同じ点に写るので、直線の原点の両側の半分が、同じ半直線に重なって写ります。

  同じように、直線 $y = -x$ の上の点 $z = (1 - upright(i)) x$ では、$(1 - upright(i))^2 = 1 - 2 upright(i) + upright(i)^2 = -2 upright(i)$ なので、$z^2 = -2 upright(i) x^2$ です。像は、原点から虚軸に沿って下へのびる半直線（原点を含む）です。

  $w$ 平面に描くと、2本の像は虚軸の上半分と下半分で、原点で一直線につながります。なす角は $180 degree$ です。

  $z$ 平面では $90 degree$ で交わっていたので、原点では角が2倍になりました。偏角が2倍になるからです。

  #strong[(2)]　$abs(z) = 2$ なら $abs(w) = abs(z)^2 = 4$ なので、像は原点を中心とする半径4の円です。偏角は2倍になるので、$z$ が円を反時計回りに1周する間に、$w$ の偏角は $4 pi$ だけ進みます。$w$ は像の円の上を、すき間なく2周します。
]
]

#pagebreak(weak:true)
#answer("s2.2", [2.2], aim: [(1) $a$ を極形式に直して、$a z + b$ を回転・拡大・平行移動に分け、$a$ をかける写像を行列で書くこと。(2) 分母を実数にして像の $u$、$v$ を求め、像の点が円の上にあることと、逆に、円の上の原点以外の点がすべて像になることの両方を確かめること。原点が像に入らない理由（$1 \/ z$ が0になる $z$ はない）を言えること。])[
  #strong[(1)]　$1 + upright(i)$ の絶対値は $sqrt(1^2 + 1^2) = sqrt(2)$、偏角は $pi \/ 4$（$45 degree$）なので、$1 + upright(i) = sqrt(2) thin upright(e)^(upright(i) pi \/ 4)$ です。だから $w = (1 + upright(i)) z + 2$ は、$z$ を $45 degree$ 回して $sqrt(2)$ 倍し、実軸の向きに $2$ だけ平行移動する写像です。

  平行移動を除いた $w = (1 + upright(i)) z$ は、本文の $a = p + upright(i) q$ で $p = q = 1$ の場合なので、行列で書くと次のとおりです。
  $ mat(u; v) = mat(1, -1; 1, 1) mat(x; y) $
  確かめると
  $ (1 + upright(i))(x + upright(i) y) = (x - y) + upright(i)(x + y) $
  で、$u = x - y$、$v = x + y$ です。$cos 45 degree = sin 45 degree = 1 \/ sqrt(2)$ なので、この行列は、$45 degree$ の回転の行列の $sqrt(2)$ 倍です。

  #colbreak()
  #strong[確認問題 2.2　解答の続き]

  #strong[(2)]　$z = 1 + upright(i) y$ を $w = 1 \/ z$ で写します。分母と分子に $1 - upright(i) y$ をかけて
  $ w = 1/(1 + upright(i) y) = (1 - upright(i) y)/(1 + y^2) $
  なので、実部と虚部は次のとおりです。
  $ u = 1/(1 + y^2), quad v = -y/(1 + y^2) $

  #strong[像の点は、円の上にあります。]　$u^2 + v^2 = (1 + y^2) \/ (1 + y^2)^2 = 1 \/ (1 + y^2) = u$ なので、$u^2 - u + v^2 = 0$ です。$u^2 - u = (u - 1 \/ 2)^2 - 1 \/ 4$ と書きかえると、次の式になります。
  $ (u - 1/2)^2 + v^2 = 1/4 $
  左辺は $abs(w - 1 \/ 2)^2$ なので、これは中心 $1 \/ 2$、半径 $1 \/ 2$ の円 $abs(w - 1 \/ 2) = 1 \/ 2$ の式です。

  #strong[原点は、像に入りません。]　$w = 1 \/ z$ が0になる $z$ はないからです。$z w = 1$ なので、もし $w = 0$ なら $z w = 0$ となって、1にはなれません。式で見ても、$u = 1 \/ (1 + y^2)$ はどんな実数 $y$ でも正です。$y -> plus.minus infinity$ のとき、$w$ は原点にいくらでも近づきますが、原点そのものには届きません。

  #strong[円の上の原点以外の点は、すべて像になります。]　円の上の点 $w = u + upright(i) v$（$w != 0$）をとります。$w = 1 \/ z$ なら $z = 1 \/ w$ なので、$w$ に写る点があるとすれば、それは $z = 1 \/ w$ です。分母を実数にすると
  $ 1/w = (u - upright(i) v)/(u^2 + v^2) $
  なので、$z = 1 \/ w$ の実部は $u \/ (u^2 + v^2)$ です。円の式 $u^2 + v^2 = u$ を使うと、この実部は $u \/ u = 1$ です（$w != 0$ なので $u = u^2 + v^2 > 0$ で、$u$ で割れます）。

  つまり $z = 1 \/ w$ は直線 $op("Re") z = 1$ の上にあり、$w$ はその点の像です。

  以上の3つから、像は、円 $abs(w - 1 \/ 2) = 1 \/ 2$ から原点を除いたものです。
]

#pagebreak(weak:true)
#block(breakable:false)[
#answer("s2.3", [2.3], aim: [$upright(e)^z$ の絶対値が $upright(e)^x$、偏角が $y$ であることを使うこと。横の直線が、原点から出る半直線（原点は含まない）に写ること。周期 $2 pi upright(i)$ から、方程式の解が無限にあること。])[
  #strong[(1)]　$y = pi \/ 2$ なら $upright(e)^z = upright(e)^x upright(e)^(upright(i) pi \/ 2) = upright(i) upright(e)^x$ です。$x$ が実数全体を動くと $upright(e)^x$ は正の数全体を動くので、像は正の虚軸（原点を除く）です。$w$ 平面に描くと、原点から真上へのびる半直線です。原点には白丸をつけて、含まないことを示します。

  #strong[(2)]　$-1 = upright(e)^(upright(i) pi)$ は、絶対値1、偏角 $pi$ です。$upright(e)^z$ の絶対値は $upright(e)^x$、偏角は $y$ なので、$upright(e)^x = 1$ から $x = 0$、偏角が $pi$ と $2 pi$ の整数倍だけずれてよいので $y = pi + 2 pi n$（$n$ は整数）です。答えは
  $ z = (2 n + 1) pi upright(i) quad (n = 0, plus.minus 1, plus.minus 2, dots) $
  です。
]
]

#pagebreak(weak:true)
#answer("s2.4", [2.4], aim: [値をとびなく（連続に）追いかけながら、$z$ を原点のまわりに1周させると、$sqrt(z)$ は $-1$ 倍に、$log z$ はもとの値に $2 pi upright(i)$ を足した値に変わること。同じ $z$ でも何周したかで値が違うことが、多価になる理由であること。])[
  #strong[(1)]　円 $abs(z) = 4$ の上の点は、$z = 4 upright(e)^(upright(i) theta)$ と書けます。$z = 4$ から反時計回りに1周するあいだ、$theta$ は0から $2 pi$ まで連続に変わります。$w = sqrt(4) thin upright(e)^(upright(i) theta \/ 2) = 2 upright(e)^(upright(i) theta \/ 2)$ は、$theta = 0$ で $w = 2$ になり、$theta$ とともに連続に変わるので、これが追いかける値です。
  - $z = 4 upright(i)$（$theta = pi \/ 2$）：$w = 2 upright(e)^(upright(i) pi \/ 4) = sqrt(2) + sqrt(2) thin upright(i)$
  - $z = -4$（$theta = pi$）：$w = 2 upright(e)^(upright(i) pi \/ 2) = 2 upright(i)$
  - $z = -4 upright(i)$（$theta = 3 pi \/ 2$）：$w = 2 upright(e)^(upright(i) 3 pi \/ 4) = -sqrt(2) + sqrt(2) thin upright(i)$
  - 1周して $z = 4$（$theta = 2 pi$）：$w = 2 upright(e)^(upright(i) pi) = -2$
  どれも2乗すると $z$ になります。たとえば $(sqrt(2) + sqrt(2) thin upright(i))^2 = 2 + 4 upright(i) + 2 upright(i)^2 = 4 upright(i)$ です。

  #strong[(2)]　$log z = ln 4 + upright(i) theta$ は、$theta = 0$ で $ln 4$ になり、$theta$ とともに連続に変わります。1周後（$theta = 2 pi$）の値は $ln 4 + 2 pi upright(i)$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　原点を反時計回りに1周すると、$z$ は4に戻り、偏角 $theta$ は $2 pi$ だけ進みます。$sqrt(z)$ の偏角は $theta \/ 2$ なので、半周して符号が逆になります。$log z$ の虚部には $2 pi$ が加わります。どちらも同じ点に戻ったときに別の値をとるので、多価です。
  ]
]
