#import "/template/physics.typ": *

#ans-chapter([第7節　多重極展開])

#answer("s7.1", [7.1], aim: [電荷ごとに $3 x_(a j) x_(a k) - r_a^2 delta_(j k)$ を計算して足し合わせ、4重極モーメントを求めること。多重極展開の結果を、近似なしの式の展開と比べること。])[
  #strong[(1)]　全電荷は $Q = q + q - q - q = 0$ です。双極子モーメントは、$plus.minus q d bold(e)_x$ の2つと、$minus.plus q d bold(e)_y$ の2つが打ち消し合って、$bold(p) = bold(0)$ です。

  #strong[(2)]　どの電荷も $r_a^2 = d^2$ です。また、どの電荷も0でない座標は1つだけなので、$j != k$ では $x_(a j) x_(a k) = 0$ で、$j != k$ の成分はすべて0です。対角の成分は、次のとおりです。
  - $(plus.minus d, 0, 0)$ の $q$：$Q_(x x)$ に $q (3 d^2 - d^2) = 2 q d^2$ ずつ、$Q_(y y)$ と $Q_(z z)$ に $q (0 - d^2) = -q d^2$ ずつ
  - $(0, plus.minus d, 0)$ の $-q$：$Q_(y y)$ に $-q (3 d^2 - d^2) = -2 q d^2$ ずつ、$Q_(x x)$ と $Q_(z z)$ に $-q (0 - d^2) = q d^2$ ずつ

  2つずつ足し合わせて
  $ Q_(x x) = 4 q d^2 + 2 q d^2 = 6 q d^2, quad Q_(y y) = -2 q d^2 - 4 q d^2 = -6 q d^2 $
  で、$Q_(z z) = -2 q d^2 + 2 q d^2 = 0$ です（対角の和は0）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x$ 軸の上では $hat(bold(r)) = bold(e)_x$ なので、$sum_(j, k) Q_(j k) hat(r)_j hat(r)_k = Q_(x x) = 6 q d^2$ です。全電荷と双極子の項は0なので
  $ phi approx 1 / (4 pi epsilon_0) (6 q d^2) / (2 r^3) = (3 q d^2) / (4 pi epsilon_0 r^3) $
  です。近似なしの値は、$(0, plus.minus d, 0)$ の電荷までの距離が $sqrt(r^2 + d^2)$ なので
  $ q / (4 pi epsilon_0) (1 / (r - d) + 1 / (r + d) - 2 / sqrt(r^2 + d^2)) = q / (4 pi epsilon_0) ((2 r) / (r^2 - d^2) - 2 / sqrt(r^2 + d^2)) $
  です。$d \/ r$ が小さいとして、$d^2 \/ r^2$ について1次の近似を使うと
  $ (2 r) / (r^2 - d^2) = 2 / r (1 - d^2 / r^2)^(-1) approx 2 / r (1 + d^2 / r^2), quad 2 / sqrt(r^2 + d^2) approx 2 / r (1 - d^2 / (2 r^2)) $
  です。差は $(2 \/ r) times 3 d^2 \/ (2 r^2) = 3 d^2 \/ r^3$ で、多重極展開と一致します。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [原点からずれた1つの電荷では、双極子モーメントや4重極モーメントが0にならず、それらを足すと距離の逆数のテイラー展開になること。全電荷が0でないときは、双極子より先の量が原点の選び方で変わること。])[
  #strong[(1)]　全電荷は $Q = q$、双極子モーメントは $bold(p) = q d bold(e)_z$ です。4重極モーメントは、$r_a^2 = d^2$ から
  $ Q_(z z) = q (3 d^2 - d^2) = 2 q d^2, quad Q_(x x) = Q_(y y) = q (0 - d^2) = -q d^2 $
  で、$j != k$ の成分は0です。

  #strong[(2)]　$z$ 軸の上では $hat(bold(r)) = bold(e)_z$ なので、多重極展開の3つの項の和は
  $ 1 / (4 pi epsilon_0) (q / r + (q d) / r^2 + (2 q d^2) / (2 r^3)) = q / (4 pi epsilon_0) (1 / r + d / r^2 + d^2 / r^3) $
  です。近似なしの値は $q \/ (4 pi epsilon_0 (r - d))$ で、$d \/ r$ が小さいとき
  $ 1 / (r - d) = 1 / r (1 - d / r)^(-1) approx 1 / r (1 + d / r + d^2 / r^2) $
  なので（$(1 - x)^(-1) approx 1 + x + x^2$）、一致します。

  #strong[(3)]　原点を電荷の位置にとると $bold(r)_a = bold(0)$ なので、$bold(p) = bold(0)$、$Q_(j k) = 0$ で、ポテンシャルは近似なしで $q \/ (4 pi epsilon_0 r)$ です。0でない最初の項（全電荷 $q$）は原点によりませんが、全電荷が0でないので、その次の双極子と4重極は、原点の選び方で変わります（ステップ4の式で $bold(b) = d bold(e)_z$ とすると、$bold(p) - Q bold(b) = bold(0)$、$Q'_(j k) = 0$）。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [和を積分に置きかえ、球面の対称性を使って4重極モーメントを計算すること。])[
  球面の上の点を $bold(r)'$ とし、面電荷 $sigma dif S$ について足し合わせます。双極子モーメントは
  $ bold(p) = sigma integral.surf bold(r)' dif S $
  です。球面の上の点 $bold(r)'$ には、反対側の点 $-bold(r)'$ があり、この2点での位置ベクトルは互いに打ち消し合うので、$bold(p) = bold(0)$ です。

  4重極モーメントは
  $ Q_(j k) = sigma integral.surf thin (3 x'_j x'_k - R^2 delta_(j k)) dif S $
  です。$j != k$ では、たとえば $x'_1 x'_2$ は、球面を $x'_1 -> -x'_1$ と折り返すと符号が変わるので、積分は0です。$j = k$ では、対称性から $integral.surf thin (x'_1)^2 dif S = integral.surf thin (x'_2)^2 dif S = integral.surf thin (x'_3)^2 dif S$ で、3つの和は $integral.surf R^2 dif S = 4 pi R^4$ なので、どれも $4 pi R^4 \/ 3$ です。したがって
  $ Q_(j j) = sigma (3 times (4 pi R^4) / 3 - R^2 times 4 pi R^2) = 0 $
  です。

  双極子と4重極の項が0なので、外のポテンシャルは $R \/ r$ について2次まで $Q \/ (4 pi epsilon_0 r)$ です。第17巻第5節で、一様な球殻の外の電場は、中心の点電荷 $Q$ の電場と近似なしで等しいことを示しました。全電荷の項のほかは、展開のどの項も0なのです。
]
]
