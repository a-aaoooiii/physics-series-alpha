#import "/template/physics.typ": *

#ans-chapter([第8節　連続体の質量と重心])

#answer("s8.1", [8.1], aim: [線密度から棒の質量と重心を積分で求めること。曲がった針金では、針金に沿った長さで積分すること。密度を「小さな部分の質量と体積の比」として扱える大きさを、分子の数から見積もること。])[
  #strong[(1)]　質量は
  $ M = integral_0^L lambda_0 x / L dif x = lambda_0 / L times L^2 / 2 = (lambda_0 L) / 2 $
  です。重心は
  $ X = 1 / M integral_0^L lambda_0 x / L times x dif x = 1 / M times lambda_0 / L times L^3 / 3 = ((lambda_0 L^2) \/ 3) / ((lambda_0 L) \/ 2) = 2 / 3 L $
  で、重い右の端に近い側にあります。

  #strong[(2)]　線密度を $lambda$ とすると、針金の点は $(R cos phi, R sin phi)$（$0 <= phi <= pi$）で、長さ $R dif phi$ の部分の質量は $lambda R dif phi$ です。質量は $M = lambda pi R$ です。$y$ 軸について左右対称なので $X = 0$ です。
  $ Y = 1 / M integral_0^pi R sin phi times lambda R dif phi = (lambda R^2 [-cos phi]_0^pi) / (lambda pi R) = (2 R) / pi $
  です（約 $0.64 R$）。重心は針金の上ではなく、円の内側の、何もないところにあります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　立方体の体積は $(1.0 times 10^(-6))^3 = 1.0 times 10^(-18)$~m³ なので、空気の質量は
  $ 1.2 times 1.0 times 10^(-18) = 1.2 times 10^(-18) "kg" $
  です。分子の数は
  $ (1.2 times 10^(-18)) / (4.8 times 10^(-26)) = 2.5 times 10^7 $
  です。1辺 1 μm は、ふだん扱う物体（cm や m の大きさ）に比べてずっと小さいのに、中には分子が $2.5 times 10^7$ 個もあります。

  分子が1個出入りしても、$Delta m \/ Delta V$ は $1 \/ (2.5 times 10^7) = 4 times 10^(-8)$ の割合しか変わりません。この大きさの範囲では比がほとんど変わらないので、密度として扱えます。
  ]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [対称性で重心が軸の上にあることを使い、断面ごとに積分して重心の高さを求めること。])[
  $z$ 軸のまわりの対称性から、重心は $z$ 軸の上にあります。高さ $z$ から $z + dif z$ の薄い円板の体積は $pi R^2 (1 - z \/ h)^2 dif z$ なので、体積は
  $ V = integral_0^h pi R^2 (1 - z / h)^2 dif z = (pi R^2 h) / 3 $
  です。また
  $ integral_0^h z times pi R^2 (1 - z / h)^2 dif z = pi R^2 (h^2 / 2 - (2 h^2) / 3 + h^2 / 4) = (pi R^2 h^2) / 12 $
  です。$(1 - z \/ h)^2$ を展開して、1項ずつ積分しました。したがって
  $ Z = ((pi R^2 h^2) \/ 12) / ((pi R^2 h) \/ 3) = h / 4 $
  です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [穴のあいた物体を、穴をふさいだ物体から穴の部分を取り去ったものとみて、部分ごとの重心の式を使うこと。])[
  大きな円板の中心を原点にし、切り抜く円の中心を $(a, 0)$ とします。面密度を $sigma$ とすると、穴をふさいだ円板の質量は $sigma pi (2 a)^2 = 4 sigma pi a^2$ で、重心は原点です。

  切り抜く部分の質量は $sigma pi a^2$ で、重心は $(a, 0)$ です。残った板は、前者から後者を取り去ったものなので、後者を負の質量として
  $ X = (4 sigma pi a^2 times 0 - sigma pi a^2 times a) / (4 sigma pi a^2 - sigma pi a^2) = -a / 3 $
  です。$x$ 軸について上下対称なので $Y = 0$ です。重心は、穴と反対の側に、中心から $a \/ 3$ のところにあります。
]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [球面の面積要素 $R^2 sin theta dif theta dif phi$ を使い、殻の重心を求めること。中身の詰まった半球の重心と比べること。])[
  #strong[(1)]　$0 <= theta <= pi \/ 2$、$0 <= phi < 2 pi$ で
  $ integral_0^(2 pi) (integral_0^(pi \/ 2) R^2 sin theta dif theta) dif phi = R^2 [-cos theta]_0^(pi \/ 2) times 2 pi = 2 pi R^2 $
  です。

  #strong[(2)]　対称性から重心は $z$ 軸の上にあります。$z = R cos theta$ なので
  $ integral_0^(2 pi) (integral_0^(pi \/ 2) R cos theta times R^2 sin theta dif theta) dif phi = R^3 times 1 / 2 times 2 pi = pi R^3 $
  です。$theta$ の積分は、$u = sin theta$ とおくと $integral_0^1 u dif u = 1 \/ 2$ です。面密度 $sigma$ は約し合うので
  $ Z = (pi R^3) / (2 pi R^2) = R / 2 $
  です。殻の重心（$0.5 R$）は、中身の詰まった半球の重心（$0.375 R$）より高くなります。殻では、質量がすべて中心から $R$ の距離にあるからです。
]
]
