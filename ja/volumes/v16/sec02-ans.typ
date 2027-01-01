#import "/template/physics.typ": *

#ans-chapter([第2節　回転])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [回転の定義の式に、成分の偏微分を入れて計算すること。勾配の形に書ける場では、回転が0になることを確かめること。])[
  #strong[(1)]　$E_x = x^2$ は $x$ だけ、$E_y = y^2$ は $y$ だけ、$E_z = z^2$ は $z$ だけの関数なので、回転の式に出てくる偏微分（$partial E_z \/ partial y$ など）はすべて0です。$op("rot") bold(E) = bold(0)$ です。

  #strong[(2)]　$E_x = -y z$、$E_y = x z$、$E_z = 0$ なので
  $ (op("rot") bold(E))_x = 0 - x = -x, quad (op("rot") bold(E))_y = -y - 0 = -y, quad (op("rot") bold(E))_z = z - (-z) = 2 z $
  で、$op("rot") bold(E) = (-x, -y, 2 z)$ です。

  #strong[(3)]　$(op("rot") bold(E))_x = partial (x y) \/ partial y - partial (z x) \/ partial z = x - x = 0$ で、ほかの成分も $y - y = 0$、$z - z = 0$ です。$f = x y z$ とすると $nabla f = (y z, z x, x y) = bold(E)$ です。勾配の場なので、本文のステップ5のとおり、回転が0になります（$bold(E) = nabla f$ は、$phi = -f$ として $-nabla phi$ と同じです）。
]
]

#pagebreak(weak:true)
#answer("s2.2", [2.2], aim: [剛体の回転の速度の回転を成分で計算し、角速度の2倍になることを確かめること。小さな長方形の各辺の線積分から、回転の成分を組み立てること。])[
  #strong[(1)]　$bold(v) = \(omega_y z - omega_z y, thin omega_z x - omega_x z, thin omega_x y - omega_y x\)$ です。
  $ (op("rot") bold(v))_y = (partial v_x) / (partial z) - (partial v_z) / (partial x) = omega_y - (-omega_y) = 2 omega_y, quad (op("rot") bold(v))_z = (partial v_y) / (partial x) - (partial v_x) / (partial y) = omega_z - (-omega_z) = 2 omega_z $
  です。本文の $x$ 成分 $2 omega_x$ と合わせて、$op("rot") bold(v) = 2 bold(omega)$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$z = 0$ では $v_x = -omega_z y$、$v_y = omega_z x$ で、どの辺の上でも進む向きの成分は一定です。辺ごとに「進む向きの成分 $times$ 長さ」を求めます。
  - 下の辺（$y = y_0 - Delta y \/ 2$、右へ）：$-omega_z (y_0 - Delta y \/ 2) Delta x$
  - 右の辺（$x = x_0 + Delta x \/ 2$、上へ）：$omega_z (x_0 + Delta x \/ 2) Delta y$
  - 上の辺（$y = y_0 + Delta y \/ 2$、左へ）：$omega_z (y_0 + Delta y \/ 2) Delta x$
  - 左の辺（$x = x_0 - Delta x \/ 2$、下へ）：$-omega_z (x_0 - Delta x \/ 2) Delta y$
  $x_0$、$y_0$ を含む項は打ち消し合い
  $ Gamma = omega_z Delta x thin Delta y + omega_z Delta x thin Delta y = 2 omega_z Delta x thin Delta y $
  です。面積で割ると $2 omega_z$ で、(1) の $(op("rot") bold(v))_z$ と一致します。
  ]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [渦の場の大きさと向きを確かめ、原点を囲まない道の循環を、道の部分ごとに計算すること。回転が0の場所だけを囲む道と、渦の集まった軸を囲む道の違いを説明すること。])[
  #strong[(1)]　$z$ 軸からの距離を $s = sqrt(x^2 + y^2)$ とすると
  $ |bold(E)| = sqrt(y^2 + x^2) / (x^2 + y^2) = s / s^2 = 1 / s $
  です。また、$z$ 軸から点へ向かうベクトル $(x, y, 0)$ との内積は $(-y x + x y) \/ s^2 = 0$ なので、場はこのベクトルと直交し、$z$ 軸を中心とする円にそって反時計回りを向きます。

  #strong[(2)]　$(1, 0)$ から出発し、次の4つの部分をたどります。
  - $x$ 軸の上を $(1, 0)$ から $(2, 0)$ へ：半径の向きに進み、場は半径と直交するので、線積分は0です。
  - 半径2の円弧を $(2, 0)$ から $(0, 2)$ へ（反時計回り）：場は進む向きにそい、大きさは $1 \/ 2$、弧の長さは $2 times pi \/ 2 = pi$ なので、線積分は $pi \/ 2$ です。
  - $y$ 軸の上を $(0, 2)$ から $(0, 1)$ へ：線積分は0です。
  - 半径1の円弧を $(0, 1)$ から $(1, 0)$ へ（時計回り）：場は進む向きと逆向きで、大きさは1、弧の長さは $pi \/ 2$ なので、線積分は $-pi \/ 2$ です。

  合わせて、循環は $0 + pi \/ 2 + 0 - pi \/ 2 = 0$ です。

  #strong[(3)]　扇形の中のどの点でも、回転は0です（本文の#study-ref("read-3")[解説例「円を描く流れでも、回転は0」]）。扇形を小さな道に分けると、小さな道の循環は「回転 $times$ 面積」なので、どれも0です。となり合う小さな道が共有する辺は、逆向きにたどるので線積分が打ち消し合い、小さな道の循環を合わせると扇形のふちの循環になります。だから扇形の循環も0です（第3節でくわしく見ます）。原点を囲む円の中には、回転が決まらない $z$ 軸があり、この場の渦はそこに集まっています。そのため、円の循環は0でなく $2 pi$ になります。
]
]
