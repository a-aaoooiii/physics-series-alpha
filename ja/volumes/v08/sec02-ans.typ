#import "/template/physics.typ": *

#ans-chapter([第2節　行列の積と線形変換])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [行列の積を、行と列を順にかけて足す決まりどおりに計算すること。積の順番を入れかえると結果が変わることと、転置の積では順番が逆になることを確かめること。])[
  $A B$ の $(i, j)$ 成分は、$A$ の $i$ 行目と $B$ の $j$ 列目を順にかけて足したものです。
  $ A B = mat(1 dot 0 + 2 dot (-1), 1 dot 1 + 2 dot 2; 3 dot 0 + 4 dot (-1), 3 dot 1 + 4 dot 2) = mat(-2, 5; -4, 11) $
  同じように
  $ B A = mat(0 dot 1 + 1 dot 3, 0 dot 2 + 1 dot 4; (-1) dot 1 + 2 dot 3, (-1) dot 2 + 2 dot 4) = mat(3, 4; 5, 6) $
  で、$A B != B A$ です。

  次に転置です。$A B$ の行と列を入れかえると
  $ (A B)^upright(T) = mat(-2, -4; 5, 11) $
  です。一方、$B$ と $A$ の転置は
  $ B^upright(T) = mat(0, -1; 1, 2), quad A^upright(T) = mat(1, 3; 2, 4) $
  なので
  $ B^upright(T) A^upright(T) = mat(0 dot 1 + (-1) dot 2, 0 dot 3 + (-1) dot 4; 1 dot 1 + 2 dot 2, 1 dot 3 + 2 dot 4) = mat(-2, -4; 5, 11) $
  で、$(A B)^upright(T)$ に一致します。一般に、$(A B)^upright(T)$ の $(i, j)$ 成分は $(A B)_(j i) = sum_k a_(j k) b_(k i)$ で、これは $B^upright(T)$ の $i$ 行目（$B$ の $i$ 列目）と $A^upright(T)$ の $j$ 列目（$A$ の $j$ 行目）を順にかけて足したものなので、$(A B)^upright(T) = B^upright(T) A^upright(T)$ が成り立ちます。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [基本ベクトルの行き先を列に並べて、線形変換の行列を作ること。続けて行う操作を、行列の積で求めること。])[
  #strong[(1)]　$x$ 軸について折り返すと、$bold(e)_x = (1, 0)$ は動かず、$bold(e)_y = (0, 1)$ は $(0, -1)$ に移ります。行き先を列に並べて
  $ F = mat(1, 0; 0, -1) $
  です。直線 $y = x$ について折り返すと、$bold(e)_x$ は $(0, 1)$ に、$bold(e)_y$ は $(1, 0)$ に移るので
  $ G = mat(0, 1; 1, 0) $
  です。

  #strong[(2)]　先に $F$、次に $G$ なので、全体は $G F$ です（ベクトルに近いほうが先）。
  $ G F = mat(0 dot 1 + 1 dot 0, 0 dot 0 + 1 dot (-1); 1 dot 1 + 0 dot 0, 1 dot 0 + 0 dot (-1)) = mat(0, -1; 1, 0) $
  これは
  $ R(90 degree) = mat(cos 90 degree, -sin 90 degree; sin 90 degree, cos 90 degree) = mat(0, -1; 1, 0) $
  に等しいので、全体は、原点のまわりに $90 degree$ だけ反時計回りに回す操作です。確かめると、$bold(e)_x$ は $F$ で動かず、$G$ で $(0, 1)$ に移ります。

  これは $bold(e)_x$ を $90 degree$ 回した向きです。
]
]

#answer("s2.3", [2.3], aim: [回転行列をベクトルにかけて、回したベクトルを求めること。回転を3回続けることを行列の積で計算し、3倍角の公式を導くこと。])[
  #strong[(1)]　$cos 30 degree = sqrt(3) \/ 2$、$sin 30 degree = 1 \/ 2$ なので
  $ R(30 degree) vec(2, 0) = mat(sqrt(3) \/ 2, -1 \/ 2; 1 \/ 2, sqrt(3) \/ 2) vec(2, 0) = vec(sqrt(3), 1) approx vec(1.73, 1.00) $
  です。大きさは $sqrt(3 + 1) = 2$ で、回してももとの大きさ2のままです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　まず、はじめの2つの積は
  $ R(theta) R(theta) = mat(cos^2 theta - sin^2 theta, -2 sin theta cos theta; 2 sin theta cos theta, cos^2 theta - sin^2 theta) $
  です（$(1, 2)$ 成分は $cos theta (-sin theta) + (-sin theta) cos theta$、$(2, 1)$ 成分は $sin theta cos theta + cos theta sin theta$）。これに右から $R(theta)$ をかけた積の1列目は、この行列の各行と、$R(theta)$ の1列目 $(cos theta, sin theta)$ を順にかけて足したもので
  $ vec(cos^3 theta - sin^2 theta cos theta - 2 sin^2 theta cos theta, 2 sin theta cos^2 theta + cos^2 theta sin theta - sin^3 theta) = vec(cos^3 theta - 3 cos theta sin^2 theta, 3 cos^2 theta sin theta - sin^3 theta) $
  です。角 $theta$ の回転を3回続けると、角 $3 theta$ の回転なので、3つの積は $R(3 theta)$ に等しく、その1列目は $(cos 3 theta, sin 3 theta)$ です。成分を比べて
  $ cos 3 theta = cos^3 theta - 3 cos theta sin^2 theta, quad sin 3 theta = 3 cos^2 theta sin theta - sin^3 theta $
  です。
  ]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [座標軸が回るとき、同じ位置ベクトルの成分は、軸と逆向きに回したものになることを、回転行列とその転置で確かめること。])[
  $R(-omega t)$ は、$cos(-omega t) = cos omega t$、$sin(-omega t) = -sin omega t$ から
  $ R(-omega t) vec(u t, 0) = mat(cos omega t, sin omega t; -sin omega t, cos omega t) vec(u t, 0) = vec(u t cos omega t, -u t sin omega t) $
  が、円板の座標系での位置です。この $R(-omega t)$ は、$R(omega t)$ の行と列を入れかえた $R(omega t)^upright(T)$ に等しく、軸を回す $R(omega t)$ を、転置で逆にたどったものです。

  $R(-omega t)$ になるのは、回っているのが物体ではなく座標軸だからです。円板の座標軸は、反時計回りに角 $omega t$ だけ回っています。

  同じ時刻の位置ベクトルを、反時計回りに回った軸から見ると、ベクトルのほうが、時計回りに角 $omega t$ だけ回ったように見えます。

  別の見方でも確かめます。円板の座標軸の向きの単位ベクトルを、第7巻第7節と同じく $bold(e)'_x$、$bold(e)'_y$ と書きます（「′」は円板の座標系の印で、微分ではありません）。

  慣性系の成分では $bold(e)'_x = (cos omega t, sin omega t)$、$bold(e)'_y = (-sin omega t, cos omega t)$ です。円板の座標系での成分は、それぞれの向きの成分なので、内積で
  $ bold(r) dot bold(e)'_x = u t cos omega t, quad bold(r) dot bold(e)'_y = -u t sin omega t $
  と求められ、同じ結果になります。たとえば $omega t = 90 degree$ では、$bold(e)'_x$ は慣性系の $y$ の向きを、$bold(e)'_y$ は $x$ の負の向きを向いていて、慣性系の $x$ 軸の上の物体は $(0, -u t)$ に見えます。
]
]
