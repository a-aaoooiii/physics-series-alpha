#import "/template/physics.typ": *

#ans-chapter([第9節　フリードマン方程式])

#answer("s9.1", [9.1], aim: [FLRW計量のリッチテンソルを計算し、アインシュタイン方程式からフリードマン方程式を導くことと、フリードマン方程式・保存の式・加速度の式のつながりを確かめられること。], back: [#box[第3節]ステップ2・3のリッチテンソル、#box[第8節]ステップ4の空間計量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　リッチテンソルの式の4~つの項を求めます。第1~項は、$Gamma^t_(theta theta) = a dot(a) S^2$と$Gamma^chi_(theta theta) = -S S'$から
  $ partial_t (a dot(a) S^2) + partial_chi (-S S') = (dot(a)^2 + a dot.double(a)) S^2 - S'^2 - S S'' $
  です。第2~項は$-partial_theta cot theta = 1 slash sin^2 theta$です。第3~項は$m = t$と$m = chi$が残って
  $ (3 dot(a)) / a (a dot(a) S^2) + (2 S') / S (-S S') = 3 dot(a)^2 S^2 - 2 S'^2 $
  です。第4~項の$Gamma^i_(theta m) Gamma^m_(i theta)$は、$(i, m)$が$(t, theta)$と$(theta, t)$のとき$dot(a)^2 S^2$ずつ、$(chi, theta)$と$(theta, chi)$のとき$-S'^2$ずつ、$(phi, phi)$のとき$cot^2 theta$なので、和は$2 dot(a)^2 S^2 - 2 S'^2 + cot^2 theta$です。

  第4~項にはマイナスをつけて足し、$1 slash sin^2 theta - cot^2 theta = 1$を使うと
  $ R_(theta theta) = (a dot.double(a) + 2 dot(a)^2) S^2 + 1 - S'^2 - S S'' $
  です。$S'' = -k S$、$S'^2 = 1 - k S^2$を入れると、$1 - S'^2 - S S'' = k S^2 + k S^2 = 2 k S^2$で、$R_(theta theta) = (a dot.double(a) + 2 dot(a)^2 + 2 k) S^2$です。$g_(theta theta) = a^2 S^2$なので、ステップ3の$R_(i j)$と同じ係数です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　フリードマン方程式を時間で微分すると
  $ 2 dot(a) / a (dot.double(a) / a - dot(a)^2 / a^2) = (8 pi G) / 3 dot(rho) + (2 k dot(a)) / a^3 $
  です。$dot(rho) = -3 (dot(a) slash a)(rho + p)$を入れ、$dot(a) != 0$として両辺を$2 dot(a) slash a$で割ると（$dot(a) = 0$の瞬間も、前後の時刻からつながって成り立ちます）
  $ dot.double(a) / a - dot(a)^2 / a^2 = -4 pi G (rho + p) + k / a^2 $
  です。左辺の$dot(a)^2 slash a^2$にフリードマン方程式を入れると、$k slash a^2$が消えて
  $ dot.double(a) / a = (8 pi G) / 3 rho - 4 pi G (rho + p) = -(4 pi G) / 3 (rho + 3 p) $
  です。
  ]

  #colbreak()
  #strong[確認問題9.1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　計量は対角で、$g_(t t) = -1$、$g_(x x) = g_(y y) = g_(z z) = a^2$です。0でないクリストッフェル記号は
  $ Gamma^t_(x x) = Gamma^t_(y y) = Gamma^t_(z z) = a dot(a), quad Gamma^x_(t x) = Gamma^y_(t y) = Gamma^z_(t z) = dot(a) / a $
  と、下の添字を入れかえたもので、#h(1.2pt)$partial_t ln sqrt(|g|) = 3 dot(a) slash a$です。$R_(t t)$は、ステップ2と同じく$-partial_t (3 dot(a) slash a) - 3 (dot(a) slash a)^2 = -3 dot.double(a) slash a$です。$R_(x x)$は、第1~項$partial_t (a dot(a)) = dot(a)^2 + a dot.double(a)$、第2~項0、第3~項$(3 dot(a) slash a)(a dot(a)) = 3 dot(a)^2$、第4~項$-2 a dot(a) dot dot(a) slash a = -2 dot(a)^2$で、$R_(x x) = a dot.double(a) + 2 dot(a)^2$です。

  どちらも、ステップ2・3で$k = 0$とおいたものと同じです。ステップ4のとおり、アインシュタイン方程式は$R_(t t) = 4 pi G (rho + 3 p)$、$R_(x x) = 4 pi G (rho - p) a^2$です。

  時間成分から$dot.double(a) slash a=-(4 pi G slash 3)(rho+3p)$を得ます。空間成分を$a^2$で割ってこの式を代入すると
  $ 2 frac(dot(a)^2,a^2)=4 pi G (rho-p)+frac(4 pi G,3)(rho+3 p)=frac(16 pi G,3)rho $
  です。圧力の項が打ち消し合いました。両辺を2で割れば
  $ (frac(dot(a),a))^2=frac(8 pi G,3)rho $
  となり、$k=0$のフリードマン方程式が得られます。
  ]
]

#answer("s9.2", [9.2], aim: [保存の式から密度の変わり方を導き、フリードマン方程式から平らな宇宙の解と密度を求め、物質と放射の密度をくらべられること。], back: [#box[第8節]ステップ8の赤方偏移])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ6の式に$p = rho slash 3$を入れて$a^4$をかけると
  $ a^4 dot(rho) + 4 a^3 dot(a) rho = (dif (rho a^4)) / (dif t) = 0 $
  なので、$rho a^4$は一定で、$rho = rho_1 (a_1 slash a)^4$です。これをフリードマン方程式（$k = 0$）に入れると$dot(a)^2 = (8 pi G rho_1 a_1^4 slash 3) slash a^2$で、$a dot(a) = C'$（正の定数）です。

  $dif (a^2) slash upright(d) t = 2 a dot(a) = 2 C'$なので、$a = 0$となる時刻を$t = 0$にとると$a^2 = 2 C' t$で、$a$は$t^(1 slash 2)$に比例します。$H = dot(a) slash a = (1 slash 2) slash t$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ7から$H = 2 slash (3 t)$で、$k = 0$のフリードマン方程式から
  $ rho = (3 H^2) / (8 pi G) = 3 / (8 pi G) times 4 / (9 t^2) = 1 / (6 pi G t^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　放射の密度は$a^(-4)$、物質の密度は$a^(-3)$に比例するので、比（放射$slash$物質）は$a^(-1)$に比例します。今$1 slash 3400$の比が1になるのは、$a$が今の$1 slash 3400$のときです。そのときに出た光は$1 + z = 3400$で、$z approx 3400$です。
  ]
]

#answer("s9.3", [9.3], aim: [物質だけの宇宙で、重力で膨張が減速し、空間の曲がりによって膨張が止まるかどうかが決まることを、フリードマン方程式で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$rho a^3 = rho_1 a_1^3$なので、$k = 1$のフリードマン方程式は
  $ dot(a)^2 = (8 pi G rho_1 a_1^3) / 3 dot 1 / a - 1 $
  です。$dot(a) = 0$になるのは
  $ a_"max" = (8 pi G rho_1 a_1^3) / 3 $
  のときです。加速度の式で$p = 0$とおくと$dot.double(a) slash a = -(4 pi G slash 3) rho < 0$なので、$dot(a)$は減りつづけ、$a_"max"$で0になったあとは負になって、宇宙は縮みはじめます。

  物質の重力が、遠ざかる銀河を引きもどす向きにはたらくからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　その時刻の膨張率を$H_1$とします。$(8 pi G slash 3) rho_"c" = H_1^2$、$rho_1 = 2 rho_"c"$なので、フリードマン方程式から
  $ 1 / a_1^2 = (8 pi G) / 3 rho_1 - H_1^2 = 2 H_1^2 - H_1^2 = H_1^2 $
  です。したがって
  $ a_"max" / a_1 = (8 pi G) / 3 rho_1 a_1^2 = 2 H_1^2 times 1 / H_1^2 = 2 $
  で、2~倍です（図9.2の青の曲線）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = -1$では$dot(a)^2 = C^2 slash a + 1$です（$C^2 = 8 pi G rho_1 a_1^3 slash 3$）。$a$が大きくなると$C^2 slash a -> 0$なので、$dot(a) -> 1$です。そのころの$a$は、ほぼ$t$に比例して（傾き1で）増えます。共動座標が一定の銀河のあいだの距離も、時間に比例してのびます。
  ]
]
