#import "/template/physics.typ": *

#ans-chapter([第7節　ベクトル解析の公式])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [積の微分の公式を、具体的な場で直接の計算と比べて確かめること。外積の発散の公式の符号を確かめること。])[
  #strong[(1)]　公式では、$op("rot") bold(E) = (0, 0, 2)$、$nabla f = (2 x, 2 y, 2 z)$ なので
  $ f op("rot") bold(E) + nabla f times bold(E) & = (0, 0, 2 f) + (-2 x z, -2 y z, 2 x^2 + 2 y^2) \
  & = (-2 x z, -2 y z, 4 x^2 + 4 y^2 + 2 z^2) $
  です。直接計算すると、$f bold(E) = (-y f, x f, 0)$ で
  $ (op("rot") (f bold(E)))_x = -(partial (x f)) / (partial z) = -2 x z, quad (op("rot") (f bold(E)))_y = (partial (-y f)) / (partial z) = -2 y z $
  $ (op("rot") (f bold(E)))_z = (partial (x f)) / (partial x) - (partial (-y f)) / (partial y) = (f + 2 x^2) + (f + 2 y^2) $
  で、$2 f + 2 x^2 + 2 y^2 = 4 x^2 + 4 y^2 + 2 z^2$ なので一致します。

  #strong[(2)]　$bold(E) times bold(F) = (z dot 0 - x dot 0, thin x dot x - y dot 0, thin y dot 0 - z dot x) = (0, x^2, -x z)$ なので、直接の計算では $op("div") = 0 + 0 - x = -x$ です。公式では、$op("rot") bold(E) = (0 - 1, 0 - 1, 0 - 1) = (-1, -1, -1)$、$op("rot") bold(F) = bold(0)$ なので
  $ bold(F) dot op("rot") bold(E) - bold(E) dot op("rot") bold(F) = (x, 0, 0) dot (-1, -1, -1) - 0 = -x $
  で、一致します。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [回転の回転の公式を具体的な場で確かめること。発散も回転も0の場では、各成分のラプラシアンが0になることを、公式から導くこと。])[
  #strong[(1)]　$op("rot") bold(E) = (partial E_z \/ partial y, -partial E_z \/ partial x, 0) = (2 y, -2 x, 0)$ です。もう1回回転をとると
  $ op("rot") (op("rot") bold(E)) = (0 - 0, thin 0 - 0, thin (partial (-2 x)) / (partial x) - (partial (2 y)) / (partial y)) = (0, 0, -4) $
  です。公式の右辺は、$op("div") bold(E) = partial (x^2 + y^2) \/ partial z = 0$、$nabla^2 bold(E) = (0, 0, 2 + 2) = (0, 0, 4)$ なので、$bold(0) - (0, 0, 4) = (0, 0, -4)$ で、一致します。

  #strong[(2)]　$op("rot") bold(E) = bold(0)$ と $op("div") bold(E) = 0$ を公式に入れると
  $ bold(0) = op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E) = -nabla^2 bold(E) $
  なので、$nabla^2 E_x = nabla^2 E_y = nabla^2 E_z = 0$ です。電荷のないところの静電場は、この例です。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [球殻の定理を、球の内側の点に使って積分を求めること。ヘルムホルツの定理で作ったポテンシャルから場を求め、発散と、球の表面でのつながりを確かめること。])[
  #strong[(1)]　半径 $r'$、厚さ $dif r'$ の球殻が作るポテンシャルを考えます。球殻の体積は $4 pi r'^2 dif r'$ です。$r' < r$ の球殻は、観測点が球殻の外にあるので、中心に集まったときと同じで $4 pi r'^2 dif r' \/ r$ です。$r' > r$ の球殻は、観測点が内側にあるので、ポテンシャルは一定で、中心での値 $4 pi r'^2 dif r' \/ r' = 4 pi r' dif r'$ です。合わせて
  $ 1 / r integral_0^r 4 pi r'^2 dif r' + integral_r^a 4 pi r' dif r' = (4 pi r^2) / 3 + 2 pi (a^2 - r^2) = 2 pi a^2 - (2 pi) / 3 r^2 $
  です。$r=0$ では外側の球殻だけです。$integral_0^a 4 pi r' dif r'=2 pi a^2$ で、同じ式が使えます。

  #strong[(2)]　$phi = (c \/ (4 pi)) (2 pi a^2 - 2 pi r^2 \/ 3) = (c \/ 2)(a^2 - r^2 \/ 3)$ なので
  $ bold(E) = -(dif phi) / (dif r) hat(bold(r)) = (c r) / 3 hat(bold(r)) $
  です。原点では $r^2=x^2+y^2+z^2$ を使います。$bold(E)=(c\/3)(x,y,z)$ なので、原点でも発散は $c\/3+c\/3+c\/3=c$ です。$r>0$ では球座標でも、$op("div") bold(E) = (1 \/ r^2) dif (c r^3 \/ 3) \/ upright(d) r = c$ と確かめられます。

  #strong[(3)]　$r = a$ では、内側の式は $c a \/ 3$、外側の式 $c a^3 \/ (3 r^2)$ も $c a \/ 3$ で、一致します。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [本文で省いた $bold(A)$ の導き方を、符号に気をつけて自分でたどること。])[
  $f = 1 \/ abs(bold(r) - bold(r)')$ とおきます。式を軽くするため、$R$ を固定している間は $bold(Z)_R,bold(A)_R$ を $bold(Z),bold(A)$ と書きます。$bold(E)(bold(r)')$ は $bold(r)$ によらないので、$op("rot") bold(Z)$ で微分されるのは $f$ だけで、$f$ は差 $bold(r) - bold(r)'$ で決まるので $nabla f = -nabla' f$ です。

  ステップ1の回転の公式（$bold(r)'$ について）も使うと
  $ bold(A) = -1 / (4 pi) integral nabla' f times bold(E) dif V' = -1 / (4 pi) integral (op("rot")' (f bold(E)) - f op("rot")' bold(E)) dif V' $
  です。1つめの項の $x$ 成分は、$(op("rot")' (f bold(E)))_x = op("div")' \(0, f E_z, -f E_y\)$ なので、積分はガウスの定理で面の積分に直せます。遠くの面のほかに、$bold(r)$ のまわりを小さくくり抜いた面にも注意します。半径 $epsilon$ では $f=1\/epsilon$ ですが、面積は $4pi epsilon^2$ で、場の大きさは有限です。半径を0に近づけるとこの面積分は0に近づきます（$y$、$z$ 成分も同じ）。

  外側の面では $R>2abs(bold(r))$ なら $f<=2\/R$。場の大きさは遠くで $C\/R^2$ 以下なので、面積分の大きさは
  $ 4pi R^2 dot 2/R dot C/R^2 = (8pi C)/R $
  以下で、$R$ を大きくすると0に近づきます。

  回転の各成分は偏微分2つの差なので、遠くで大きさは $2D\/r'^3$ 以下です。厚さ $dif r'$ の球殻では $f<=2\/r'$ も使うと、この球殻での体積積分の各成分は
  $ 4pi r'^2 dif r' dot 2/r' dot (2D)/r'^3 = 16pi D (dif r')/r'^2 $
  以下の大きさです。これを遠くまで積分しても有限です。観測点の近くでも距離の逆数に球殻の面積がかかるので収束します。

  こうして $R$ を限りなく大きくしたときに残る $(1 \/ 4 pi) integral f op("rot")' bold(E) dif V'$ が、定理の $bold(A)$ です。
]
]
