#import "/template/physics.typ": *

#ans-chapter([第6節　偏微分])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [止めた変数を定数とみて偏微分し、2回の偏微分を順番を変えて計算して、一致することを確かめること。])[
  #strong[(1)]　$y$ を定数とみて $x$ で微分すると $partial f \/ partial x = 3 x^2 y^2 - 2 y$、$x$ を定数とみて $y$ で微分すると $partial f \/ partial y = 2 x^3 y - 2 x + 1$ です。

  #strong[(2)]　$partial^2 f \/ partial x^2 = 6 x y^2$、$partial^2 f \/ partial y^2 = 2 x^3$ です。順番を変えた2つは
  $ (partial^2 f) / (partial y partial x) = partial / (partial y) (3 x^2 y^2 - 2 y) = 6 x^2 y - 2, quad (partial^2 f) / (partial x partial y) = partial / (partial x) (2 x^3 y - 2 x + 1) = 6 x^2 y - 2 $
  で、一致します。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [止めた変数を定数とみて偏微分し、その値を「その向きに少し動いたときの変化の割合」として使うこと。等温線を、温度が一定の点の集まりとして式で書くこと。])[
  #strong[(1)]　$y$ を定数とみて、$partial T \/ partial x = 3 - 2 x + 0.5 y$ です。点 $(1, 2)$ では $3 - 2 + 1 = 2$ なので、単位をつけると 2~℃/\u{2060}cm です。$x$ を定数とみて、$partial T \/ partial y = 0.5 x$ で、点 $(1, 2)$ では 0.5~℃/\u{2060}cm です。

  #strong[(2)]　(1) から、点 $(1, 2)$ では、温度は $x$ の向きに 1 cm あたり 2~℃ の割合で上がります。0.1 cm 動くと、およそ $2 times 0.1 = 0.2$~℃ 上がると見積もれます。実際の値は、$T(1, 2) = 20 + 3 - 1 + 1 = 23$~℃、$T(1.1, 2) = 20 + 3.3 - 1.21 + 1.1 = 23.19$~℃ なので、変化は 0.19~℃ です。見積もりとの差 0.01~℃ は、動いた幅 0.1 cm の2乗に比例する小さな量で、第2巻第1節の上限 $(M \/ 2) h^2 = (2 \/ 2) times 0.1^2 = 0.01$ とちょうど同じです（$M = |partial^2 T \/ partial x^2| = 2$）。

  #strong[(3)]　点 $(1, 2)$ の温度は 23~℃ なので、等温線は
  $ 20 + 3 x - x^2 + 0.5 x y = 23, quad "つまり" quad 3 x - x^2 + 0.5 x y = 3 $
  です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [合成関数の微分を偏微分に使い、3つの変数の対称性を使って計算を短くすること。])[
  #strong[(1)]　$r = (x^2 + y^2 + z^2)^(1 \/ 2)$ を、$y$、$z$ を止めて $x$ で微分すると、合成関数の微分から
  $ (partial r) / (partial x) = 1 / 2 (x^2 + y^2 + z^2)^(-1 \/ 2) times 2 x = x / r $
  です。$f = r^(-1)$ なので、$partial f \/ partial x = -r^(-2) times x \/ r = -x \/ r^3$ です。

  #strong[(2)]　$-x r^(-3)$ を $x$ で微分すると、積の微分と (1) から
  $ (partial^2 f) / (partial x^2) = -1 / r^3 - x times (-3) r^(-4) x / r = -1 / r^3 + (3 x^2) / r^5 $
  です。$f$ は $x$、$y$、$z$ を入れかえても変わらないので、$y$、$z$ でも同じ形で、3つを足すと
  $ -3 / r^3 + (3 (x^2 + y^2 + z^2)) / r^5 = -3 / r^3 + 3 / r^3 = 0 $
  です。
]
]

#answer("s6.4", [6.4], aim: [「差の差」を具体的な関数で計算し、それを $h k$ で割ったものが2回の偏微分に近づくことを、数値で確かめること。順序交換を示すとき、定理の条件をどこで使うかを言えること。])[
  #strong[(1)]　$f = X(x) Y(y)$ を $Delta$ の式に入れると
  $ Delta = X(x + h) Y(y + k) - X(x + h) Y(y) - X(x) Y(y + k) + X(x) Y(y) $
  です。これは $(X(x + h) - X(x))(Y(y + k) - Y(y))$ と等しくなります（この積を展開すると、上の4つの項になります）。$f = x^2 y^3$、点 $(1, 1)$、$h = k = 0.01$ では
  $ Delta = (1.01^2 - 1)(1.01^3 - 1) = 0.0201 times 0.030301 approx 6.09 times 10^(-4) $
  なので、$Delta \/ (h k) approx 6.09$ です。いっぽう、$partial^2 f \/ partial y partial x = (partial \/ partial y)(2 x y^3) = 6 x y^2$ で、点 $(1, 1)$ では6です。$h$、$k$ を小さくすると、$Delta \/ (h k)$ は6に近づきます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　1つ目は、基本定理を2回使って、$Delta$ を2重の積分で書いたところです。$u$ についての積分では $partial f \/ partial x$ が、$v$ についての積分では $partial^2 f \/ partial y partial x$ が、なめらかに変わることを使いました。2つ目は、小さな長方形の中で、$partial^2 f \/ partial y partial x$ と点 $(x, y)$ での値との差が $epsilon$ 以下で、$h$、$k$ を0に近づけると $epsilon$ も0に近づく、としたところです。ここでは $partial^2 f \/ partial y partial x$ がなめらかに変わることを使いました。2つ目の読み方では、同じことを $partial f \/ partial y$ と $partial^2 f \/ partial x partial y$ について使います。定理が4つの関数すべてに条件をつけているのは、このためです。
  ]
]
