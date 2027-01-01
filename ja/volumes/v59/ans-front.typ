#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [動く点で見た関数の変化の割合を連鎖律で求め、発散とガウスの定理で、閉じた面から出ていく流束を求められること。], back: [#box[第4巻第7節]の連鎖律と#box[第15巻第3・4節]の発散とガウスの定理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　偏微分は$partial f slash partial t = 1$、#h(1.2pt)$partial f slash partial x = 2 x y$、#h(1.2pt)$partial f slash partial y = x^2$で、点の動きは$dif x slash upright(d) t = 1$、$dif y slash upright(d) t = 2$です。連鎖律から
  $ (dif f) / (dif t) = 1 + 1 times 2 x y + 2 times x^2 = 1 + 2 t times 2 t + 2 t^2 = 1 + 6 t^2 $
  です。$t$だけの式にすると$f = t^2 times 2 t + t = 2 t^3 + t$で、微分すると$6 t^2 + 1$になり、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nabla dot bold(v) = 1 + 1 + 1 = 3$です。ガウスの定理から、流束は発散の体積積分で
  $ integral.double bold(v) dot hat(bold(n)) dif S = integral.triple nabla dot bold(v) dif V = 3 times 4 / 3 pi R^3 = 4 pi R^3 $
  です。球面の上では外向きの単位法線は$hat(bold(n)) = bold(r) slash R$なので、$bold(v) dot hat(bold(n)) = bold(r) dot bold(r) slash R = R$で一定です。面積$4 pi R^2$をかけて$4 pi R^3$となり、一致します。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [回転と循環を計算してストークスの定理で結び、ストークスの定理を使うには、道が囲む面の上で場がなめらかでなければならないことを説明できること。], back: [#box[第16巻第1〜4節]の循環、回転、ストークスの定理と単連結な領域])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　回転の$x$・$y$#sym.wj;成分は0で、$z$#sym.wj;成分は
  $ (partial v_y) / (partial x) - (partial v_x) / (partial y) = 1 - (-1) = 2 $
  なので、#h(1.2pt)$nabla times bold(v) = (0, 0, 2)$です。円の上の点を$bold(r) = R (cos theta, sin theta, 0)$とおくと
  $ dif bold(r) = R (-sin theta, cos theta, 0) dif theta, quad bold(v) = R (-sin theta, cos theta, 0) $
  なので、$bold(v) dot dif bold(r) = R^2 dif theta$です。1~周して
  $ integral.cont bold(v) dot dif bold(r) = integral_0^(2 pi) R^2 dif theta = 2 pi R^2 $
  です。ストークスの定理では、円板の上で$(nabla times bold(v)) dot hat(bold(n)) = 2$（反時計回りの道には、法線は$+z$の向き）を積分して$2 times pi R^2 = 2 pi R^2$となり、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nabla times nabla phi$の$x$#sym.wj;成分は$partial^2 phi slash (partial y partial z) - partial^2 phi slash (partial z partial y) = 0$で、微分の順番を入れかえても同じなので0です。$y$・$z$#sym.wj;成分も同じです。次に、半径$R$の円の上では$bold(v) = (-sin theta, cos theta, 0) slash R$なので、$bold(v) dot dif bold(r) = upright(d) theta$で、循環は$2 pi$です。この場は原点で定義されないので、円が囲む円板の上で場がなめらかでなく、ストークスの定理は使えません。原点をのぞいた平面は単連結ではなく、原点を囲む円は、原点を避けたままでは1#sym.wj;点に縮められません。だから、原点のほかで回転が0でも、原点を囲む道の循環は0でなくてよく、食いちがいはありません。
  ]
]

#set text(size:11.8pt)
#set par(leading:1.5em)
#answer("in3", [3], kind: [入口テスト], aim: [2#sym.wj;階のテンソルの固有値と主軸を求め、テンソルをかけたベクトルが一般にはもとのベクトルと平行でないことと、主軸の座標では対角の形になることを説明できること。], back: [#box[第13巻第7節]の慣性テンソルと主軸])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固有値は$det(T - lambda I) = (5 - lambda)(2 - lambda) - 4 = lambda^2 - 7 lambda + 6 = (lambda - 6)(lambda - 1) = 0$から、$lambda = 6$と$lambda = 1$です。$lambda = 6$では$(5 - 6) x + 2 y = 0$から$y = x slash 2$で、長さ1の固有ベクトルは$(2, 1) slash sqrt(5)$です。$lambda = 1$では$4 x + 2 y = 0$から$y = -2 x$で、$(1, -2) slash sqrt(5)$です。内積は$2 times 1 + 1 times (-2) = 0$で、たがいに直交します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T bold(n) = (5, 2)$で、$y$#sym.wj;成分があるので$bold(n) = (1, 0)$と平行ではありません。主軸$(2, 1) slash sqrt(5)$、$(1, -2) slash sqrt(5)$を座標軸にとると、それぞれの軸の向きのベクトルは固有値の倍になるだけなので、$T$は、対角の成分が6と1で、対角でない成分が0の形になります。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [複素ポテンシャルの微分から流れの速度を求め、一様な流れと湧き出しを見分け、等角写像で領域がどこへ移り、どこで角が保たれないかを説明できること。], back: [#box[第25巻第4・13節]の複素ポテンシャルと等角写像])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Phi = U z$では$dif Phi slash upright(d) z = U$なので、$v_x = U$、$v_y = 0$で、$x$の向きの一様な流れです。$Phi = (m slash (2 pi)) log z$では
  $ (dif Phi) / (dif z) = m / (2 pi z) = m / (2 pi) (x - upright(i) y) / (x^2 + y^2) $
  なので、$v_x = (m slash (2 pi)) x slash r^2$、$v_y = (m slash (2 pi)) y slash r^2$（$r^2 = x^2 + y^2$）です。速度は原点から外向きで、速さは$m slash (2 pi r)$です。どの円を通って出ていく流量も$m slash (2 pi r) times 2 pi r = m$で、原点から強さ$m$で流れ出す湧き出しです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$z = r upright(e)^(upright(i) theta)$なら$w = r^2 upright(e)^(2 upright(i) theta)$で、偏角が2~倍になるので、第1象限は$0 <= arg w <= pi$、つまり$w$の平面の上半分に、重ならずに移ります。正則な写像は導関数が0でない点で角を保ち、$dif w slash upright(d) z = 2 z$が0になるのは原点だけなので、原点では角が保たれず、直角が$pi$に開きます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("in5", [5], kind: [入口テスト], aim: [境界条件から定在波の波長と振動数を、次元解析で振り子の周期の形を求め、気体の粘性率を分子の運動から見積もれること。], back: [#box[第11巻第5節]の定在波、#box[第2巻第8節]の次元解析と#box[第36巻第8節]の輸送係数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　両端で変位が0です。弦の形を$sin(k x)$とすると、$sin(k L) = 0$から、$k L = n pi$（$n = 1, 2, 3, dots$）です。波長は$lambda_n = 2 pi slash k = 2 L slash n$、振動数は$f_n = c slash lambda_n = n c slash (2 L)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T = C L^a m^b g^c$（$C$は数）とおきます。次元をくらべると、時間は$1 = -2 c$、長さは$0 = a + c$、質量は$0 = b$なので、$c = -1 slash 2$、$a = 1 slash 2$、$b = 0$です。$T = C sqrt(L slash g)$で、周期はおもりの質量によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]
  $ eta approx 1 / 3 times 2.45 times 10^25 times 4.65 times 10^(-26) times 476 times 6.7 times 10^(-8) "Pa·s" med approx 1.2 times 10^(-5) "Pa·s" $
  です。実測の$1.8 times 10^(-5)$~#box[Pa·s]と、大きさの程度が合います。
  ]
]
