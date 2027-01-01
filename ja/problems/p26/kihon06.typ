#import "/template/companion.typ": *
// 本編との違い：例題「l = 2 の解を直交座標で見る」・確認問題6.3(3) は、1つの解を確かめる。ここは2次式の解を全部数えて、5つの形に並べる。(3) は、球面の上の値を、係数の積分をせず、式の変形だけで球の中へ広げる。
#problem([6], level: "kihon", title: [2次式で解を作る：5つの形], fuda: "26-6, 8-4", time: [20分], types: ([説明],))[
  直交座標の2次式
  $ u = A x^2 + B y^2 + C z^2 + D x y + E y z + F z x $
  （$A$ から $F$ は定数）のうち、ラプラス方程式 $nabla^2 u = 0$ を満たすものを調べます。球座標は $x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$ で、$theta$ は天頂角、$phi$ は方位角です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ラプラス方程式を満たすための、$A$ から $F$ の条件を求めなさい。条件を満たす2次式が、どれも、次の5つの形の組み合わせで1通りに書けることを示しなさい。
    $ z^2 - (x^2 + y^2) / 2, quad x^2 - y^2, quad x y, quad y z, quad z x $],
    [(2)　5つの形を球座標で書くと、どれも $r^2 Theta(theta) Phi(phi)$ の形で、$Phi$ は定数か、$cos m phi$、$sin m phi$ です。それぞれの $Theta$ と $m$ を答えなさい。また、$z x$ の $Theta$ が、$l = 2$ としたときの天頂角の式
    $ 1 / (sin theta) (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) + (l(l + 1) - m^2 / (sin^2 theta)) Theta = 0 $
    を満たすことを確かめなさい。],
    [(3)　静電ポテンシャル $u$ が、原点を中心とする半径 $a$ の球面の上で $u = V_0 (x + z)^2 \/ a^2$ です。球の中に電荷はありません。球の中の $u$ を、$x$、$y$、$z$ の多項式で求めなさい。中心の値が、球面の上の値の平均に等しいことも確かめなさい。],
  )
]
