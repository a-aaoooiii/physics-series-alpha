#import "/template/physics.typ": *

#ans-chapter([第1節　ルジャンドル変換])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [傾きを新しい変数にしたルジャンドル変換を計算し、$g'(p) = x$ と、2回の変換でもとに戻ることを確かめること。])[
  #strong[(1)]　$p = f'(x) = x^3$ なので、$x = p^(1 \/ 3)$ です（$x > 0$、$p > 0$）。$x^4 = p^(4 \/ 3)$ なので
  $ g(p) = p x - f = p dot p^(1 \/ 3) - 1 / 4 p^(4 \/ 3) = 3 / 4 p^(4 \/ 3) $
  です。

  #strong[(2)]　$g'(p) = (3 \/ 4) times (4 \/ 3) p^(1 \/ 3) = p^(1 \/ 3) = x$ です。

  #strong[(3)]　$g$ の傾きは $x = p^(1 \/ 3)$ なので、$p = x^3$ です。もう1回変換すると
  $ x p - g = x dot x^3 - 3 / 4 x^4 = 1 / 4 x^4 = f(x) $
  で、もとに戻ります。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [ルジャンドル変換が、接線が縦軸と交わる点の高さを表すことを、数で確かめること。])[
  #strong[(1)]　$p = 2 x$ なので $x = p \/ 2$ で
  $ g(p) = p dot p / 2 - ((p / 2)^2 + 1) = p^2 / 4 - 1 $
  です。

  #strong[(2)]　$p = 4$ になるのは $x = 2$ で、接点は $(2, f(2)) = (2, 5)$ です。接線は
  $ y = 5 + 4 (X - 2) = 4 X - 3 $
  で、縦軸と交わる点の高さは $-3$ です。$g(4) = 16 \/ 4 - 1 = 3$ なので、$-g(4) = -3$ と一致します。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [一部の変数だけを取りかえるルジャンドル変換を計算し、全微分の係数を読んで、取りかえない変数での偏微分の符号が変わることを確かめること。])[
  #strong[(1)]　$p = partial f \/ partial v = m v + beta q$ なので、$v = (p - beta q) \/ m$ です。$p = m v + beta q$ を使うと
  $ g = p v - f = (m v + beta q) v - 1 / 2 m v^2 - beta q v + 1 / 2 k q^2 = 1 / 2 m v^2 + 1 / 2 k q^2 $
  です。$v$ を $p$ と $q$ で書くと
  $ g(p, q) = (p - beta q)^2 / (2 m) + 1 / 2 k q^2 $
  です。

  #strong[(2)]　$g = p v - f$ なので、$dif g = upright(d) (p v) - upright(d) f$ で、$upright(d) (p v) = v dif p + p dif v$ です。$f$ の全微分は、$p = m v + beta q$ を使うと
  $ dif f = (m v + beta q) dif v + (beta v - k q) dif q = p dif v + (beta v - k q) dif q $
  なので、$dif v$ の項が打ち消し合い
  $ dif g = v dif p - (beta v - k q) dif q $
  です。係数を読むと、$partial g \/ partial p = v$、$partial g \/ partial q = -(beta v - k q)$ です。$v$ を止めて $f$ を $q$ で偏微分すると $partial f \/ partial q = beta v - k q$ なので、$partial g \/ partial q = -partial f \/ partial q$ です。

  (1) の $g(p, q)$ を直接微分しても、$partial g \/ partial p = (p - beta q) \/ m = v$、$partial g \/ partial q = -beta (p - beta q) \/ m + k q = -beta v + k q$ で、同じです。
]
]
