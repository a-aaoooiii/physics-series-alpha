#import "/template/physics.typ": *

#ans-chapter([第2節　張られた弦])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [波の速さ $sqrt(S \/ rho)$ を数値で使うこと。速さが張力の平方根に比例することを読むこと。傾きの小ささも数で確かめること。])[
  #strong[(1)]　$v = sqrt(S \/ rho) = sqrt(40 \/ (1.0 times 10^(-3)))$~m/s $= sqrt(4.0 times 10^4)$~m/s $= 200$~m/s です。

  #strong[(2)]　$v$ は $sqrt(S)$ に比例するので、$v$ を2倍にするには、$S$ を $2^2 = 4$ 倍の 160~N にします。

  #strong[(3)]　傾きはおよそ $0.0020 \/ 0.25 = 0.0080$（まん中から端までの 0.25~m で 2.0~mm）で、無視した割合は $alpha^2 \/ 2 approx 3 times 10^(-5)$ です。小角近似は十分に成り立ちます。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [体積あたりの密度と断面積から線密度を求め、波の速さを出すこと。])[
  #strong[(1)]　長さ1~m の針金の体積は、断面積 $pi (0.25 times 10^(-3))^2$~m² に 1~m をかけて、およそ $1.96 times 10^(-7)$~m³ です。線密度は $rho = 7.9 times 10^3 times 1.96 times 10^(-7) approx 1.55 times 10^(-3)$~kg/m です。

  #strong[(2)]　$v = sqrt(S \/ rho) = sqrt(100 \/ (1.55 times 10^(-3)))$~m/s $approx sqrt(6.45 times 10^4)$~m/s $approx 2.5 times 10^2$~m/s です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [小さな部分の力のつり合いから、たるんだ弦の形を求めること。重力によるたるみの大きさを数値で見積もること。])[
  #strong[(1)]　$x$ から $x + Delta x$ までの部分は静止しているので、縦の力はつり合っています。ステップ2と同じく、張力の縦の成分の合計は $S (dif^2 u \/ upright(d) x^2) Delta x$ です。重力は下向きに $rho Delta x g$ なので
  $ S (dif^2 u) / (dif x^2) Delta x - rho g Delta x = 0, quad "つまり" quad S (dif^2 u) / (dif x^2) = rho g $
  です。

  #strong[(2)]　2回積分すると $u = (rho g \/ 2 S) x^2 + C_1 x + C_2$ です。$u(0) = 0$ から $C_2 = 0$、$u(L) = 0$ から $C_1 = -rho g L \/ (2 S)$ なので
  $ u = (rho g) / (2 S) x (x - L) $
  です。$x = L \/ 2$ では
  $ u = (rho g) / (2 S) dot L / 2 dot (-L / 2) = -(rho g L^2) / (8 S) $
  で、たるみの大きさは $rho g L^2 \/ (8 S)$ です。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [張力が場所によって変わる弦（鎖）の運動方程式を、小さな部分の力から立てること。])[
  #strong[(1)]　位置 $x$ より下の鎖（長さ $x$、質量 $rho x$）は、ずれが小さいとき、ほぼ静止してつり合っています。この部分にはたらく力は、下向きの重力 $rho x g$ と、上の部分が引く張力 $S(x)$ だけなので、$S(x) = rho g x$ です。

  #strong[(2)]　$x$ から $x + Delta x$ までの部分を、水平（$u$ の向き）に引く力は、両端の張力の水平の成分の差です。上端では $S(x + Delta x) (partial u \/ partial x)(x + Delta x)$、下端では $-S(x) (partial u \/ partial x)(x)$ なので、合計は $S partial u \/ partial x$ の差で、$Delta x$ が小さいとき $(partial \/ partial x)(S partial u \/ partial x) Delta x$ です。運動方程式は
  $ rho Delta x (partial^2 u) / (partial t^2) = partial / (partial x) (rho g x (partial u) / (partial x)) Delta x $
  で、$rho Delta x$ で割ると、$partial^2 u \/ partial t^2 = g (partial \/ partial x)(x partial u \/ partial x)$ です。張力が下ほど弱いので、波は下ほど遅く（その場所の速さは $sqrt(g x)$ くらいで）伝わります。
]
]
