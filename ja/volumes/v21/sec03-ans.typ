#import "/template/physics.typ": *

#ans-chapter([第3節　マクスウェル方程式])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [与えられた場を4つの式に代入して、どれが満たされないかを確かめること。変わる電場には、そのまわりを回る磁場が欠かせないことを読み取ること。])[
  #strong[(1)]　$bold(E)$ は場所によらないので、$op("div") bold(E) = 0$、$op("rot") bold(E) = bold(0)$ です。$bold(B) = bold(0)$ なので、$op("div") bold(B) = 0$、$partial bold(B) \/ partial t = bold(0)$、$op("rot") bold(B) = bold(0)$ です。電荷も電流もないので、ガウスの法則（$0 = 0$）、磁場の発散（$0 = 0$）、ファラデーの法則（$bold(0) = bold(0)$）は満たされます。アンペール-マクスウェルの法則は、左辺が $bold(0)$、右辺が
  $ mu_0 epsilon_0 (partial bold(E)) / (partial t) = (mu_0 epsilon_0 omega E_0 cos omega t, 0, 0) $
  で、0でない時刻があるので、満たされません。

  #strong[(2)]　電場が変わると、アンペール-マクスウェルの法則から、そのまわりを磁場が回らなければなりません（$op("rot") bold(B) != bold(0)$）。磁場が0のまま電場だけが振動することはできません。磁場を足すと、今度はその磁場の変化がファラデーの法則で電場を変えるので、電場と磁場は組になって変わっていきます。
]
]

#pagebreak(weak:true)
#answer("s3.2", [3.2], aim: [一様に増える磁場と、そのまわりの誘導電場の組が、マクスウェル方程式をすべて満たすことを、微分形と積分の形で確かめること。磁場の増え方が一定でないと、電場が時間とともに変わり、アンペール-マクスウェルの法則が満たされなくなることに気づくこと。])[
  #strong[(1)]　$op("div") bold(E) = (b \/ 2)(partial y \/ partial x + partial (-x) \/ partial y) = 0$、$op("div") bold(B) = partial (b t) \/ partial z = 0$ です。$op("rot") bold(E)$ の $x$、$y$ 成分は、$E_z = 0$ で、$E_x$、$E_y$ が $z$ によらないので0、$z$ 成分は
  $ (partial E_y) / (partial x) - (partial E_x) / (partial y) = b / 2 (-1 - 1) = -b $
  で、$-partial bold(B) \/ partial t = (0, 0, -b)$ と一致します。$bold(B)$ は場所によらないので $op("rot") bold(B) = bold(0)$、$bold(E)$ は時間によらないので $mu_0 epsilon_0 partial bold(E) \/ partial t = bold(0)$ で、アンペール-マクスウェルの法則も満たされます。4つとも満たされます。

  積分の形では、円 $C$ を上から見て反時計回りにたどり、円板の法線を $hat(bold(n)) = bold(e)_z$ とします（右手の関係）。

  $C$ の上の点 $(x, y, 0)$ でたどる向きは $(-y, x, 0) \/ s$ で、$bold(E) = (b \/ 2)(y, -x, 0)$ はその逆向き、大きさは $b s \/ 2$ なので、$integral.cont_C bold(E) dot dif bold(r) = -(b s \/ 2) times 2 pi s = -pi b s^2$ です。

  円板を通る磁束は $pi s^2 b t$ なので、右辺は $-(upright(d) \/ upright(d) t)(pi s^2 b t) = -pi b s^2$ で、一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ファラデーの法則は、$op("rot") bold(E)$ の $z$ 成分が $b t (-1 - 1) = -2 b t$、$-partial B_z \/ partial t = -2 b t$ で満たされます。発散の2つの式も満たされます。アンペール-マクスウェルの法則は、左辺が $op("rot") bold(B) = bold(0)$、右辺が
  $ mu_0 epsilon_0 (partial bold(E)) / (partial t) = mu_0 epsilon_0 b (y, -x, 0) $
  で、満たされません。両辺の差は、左辺から右辺を引いて $-mu_0 epsilon_0 b (y, -x, 0)$ です。

  なお、磁場に、時間によらない
  $ Delta bold(B) = (0, 0, (mu_0 epsilon_0 b) / 2 (x^2 + y^2)) $
  を足すと、その回転は $mu_0 epsilon_0 b (y, -x, 0)$ で差を打ち消し、時間によらないのでファラデーの法則も変えません。こうして直した組は、4つの式をすべて満たします。

  足した磁場は、第2節のソレノイドの例と同じく、$mu_0 epsilon_0$ がかかった量で、軸から離れるほど大きくなります。
  ]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [$mu_0$ と $c$ から $epsilon_0$ を求めて、3つの定数のあいだの関係を数値で確かめること。マクスウェル方程式から電荷の保存が出ることを、具体的な電荷密度で使うこと。])[
  #strong[(1)]
  $ epsilon_0 = 1 / (mu_0 c^2) = 1 / (1.257 times 10^(-6) times (2.998 times 10^8)^2) approx 8.85 times 10^(-12) space "C"^2 "/(N·m"^2")" $
  で、第17巻の値と一致します。

  #strong[(2)]　2つの法則から、ステップ5のとおり連続の式が出るので
  $ op("div") bold(J) = -(partial rho) / (partial t) = rho_0 / tau ee^(-t \/ tau) $
  でなければなりません。
]
]
