#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [データの平均と標準偏差、ガウス分布の確率、独立な量の積の誤差の伝播を計算できること。], back: [#box[第34巻第3節]（期待値と分散、標準偏差）、#box[第34巻第6節]（ガウス分布）、#box[第34巻第9節]（誤差の伝播）。この巻では#box[第1〜4・10節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　平均は$(9.8 + 10.1 + 10.0 + 9.9 + 10.2) slash 5 = 10.0$~cmです。平均からのずれは$-0.2, 0.1, 0, -0.1, 0.2$で、2#sym.wj;乗の和は$0.10$なので、$s = sqrt(0.10 slash 4) approx 0.16$~cmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　約95%（95.4%）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$q = 6.00$です。積の相対的な標準偏差は、それぞれの相対的な標準偏差の2#sym.wj;乗和の平方根なので
  $ sigma_q / q = sqrt((0.02 / 2.00)^2 + (0.06 / 3.00)^2) = sqrt(0.0001 + 0.0004) approx 0.022 $
  で、$sigma_q approx 0.13$、$q = 6.00 plus.minus 0.13$です。
  ]
]

#set text(size:11.8pt)
#set par(leading:1.6em)
#answer("in2", [2], kind: [入口テスト], aim: [最小2乗法で直線を当てはめ、テイラー展開で省いた最初の項から誤差を見積もれること。], back: [#box[第34巻第10節]の最小2乗法と#box[第2巻第4節]のテイラー展開。この巻では#box[第3〜7節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$overline(x) = 1$、$overline(y) = 8 slash 3$です。傾きは
  $ a = (sum (x_i - overline(x))(y_i - overline(y))) / (sum (x_i - overline(x))^2) = ((-1)(-5 slash 3) + 0 + 1 times 4 slash 3) / 2 = 3 / 2 $
  で、切片は$b = overline(y) - a overline(x) = 8 slash 3 - 3 slash 2 = 7 slash 6$です。したがって直線は$y = 1.5 x + 7 slash 6$です。$x=1$を代入すると、平均を表す点$(1,8 slash 3)$を通ることも確かめられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ee^x approx 1 + x + x^2 slash 2$です。$x = 0.1$では$1.105$で、$ee^(0.1) approx 1.105171$とのずれは$1.71 times 10^(-4)$です。次の項$x^3 slash 6 approx 1.67 times 10^(-4)$とほぼ同じで、ずれの大部分は次の項から来ています。
  ]
]

#set text(size:11.4pt)
#set par(leading:1.4em)
#answer("in3", [3], kind: [入口テスト], aim: [1階の線形微分方程式を解き、正準方程式からエネルギー保存を導き、相空間で面積が変わらないことを確かめられること。], back: [#box[第3巻第2節]の変数分離と#box[第3巻第5節]の単振動、#box[第14巻第2節]の正準方程式と#box[第14巻第6節]のリウヴィルの定理。この巻では#box[第7節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　変数を分けて積分すると$ln abs(x) = -2 t + C$で、$x(0) = 3$から$x = 3 ee^(-2 t)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif q slash upright(d) t = partial H slash partial p = p$、$dif p slash upright(d) t = -partial H slash partial q = -q$です。
  $ (dif H) / (dif t) = p (dif p) / (dif t) + q (dif q) / (dif t) = p (-q) + q p = 0 $
  なので、$H$は時間によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　出発点を$(q,p)$とすると、解は$q(t) = q cos t + p sin t$、$p(t) = -q sin t + p cos t$です。横軸に$q$、縦軸に$p$をとると、点は原点を中心に時計回りに角度$t$だけ回転します。この写像のヤコビアンは
  $ det mat(cos t, sin t; -sin t, cos t) = cos^2 t + sin^2 t = 1 $
  です。相空間の面積は変わらず、リウヴィルの定理と合います。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.5em)
#answer("in4", [4], kind: [入口テスト], aim: [2#sym.wj;行2#sym.wj;列の実対称行列を直交行列で対角化し、2#sym.wj;階差分の誤差の見積もりを確かめられること。], back: [#box[第9巻第1節]（固有値と固有ベクトル）、#box[第9巻第3節]（実対称行列の対角化）、#box[第8巻第8節]（直交行列）、#box[第11巻第1節]（差分近似）。この巻では#box[第6・8・9節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固有方程式は$(2 - lambda)^2 - 1 = 0$で、固有値は$1$と$3$です。長さ1の固有ベクトルは、$lambda = 1$で$(1, 1) slash sqrt(2)$、$lambda = 3$で$(1, -1) slash sqrt(2)$です。これを列に並べた行列$Q$では
  $ Q^upright(T) Q = 1 / 2 mat(1, 1; 1, -1) mat(1, 1; 1, -1) = 1 / 2 mat(2, 0; 0, 2) = I $
  なので、$Q$は直交行列で、$Q^upright(T) A Q$は対角成分が$1$、$3$の対角行列になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(1.1^4 - 2 + 0.9^4) slash 0.01 = (1.4641 - 2 + 0.6561) slash 0.01 = 12.02$です。正しい値は$u'' = 12 x^2 = 12$なので、ずれは$0.02$で、$(a^2 slash 12) u'''' = (0.01 slash 12) times 24 = 0.02$と一致します（$x^4$では、この式がちょうど成り立ちます）。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("in5", [5], kind: [入口テスト], aim: [離散フーリエ変換を計算し、拡散方程式の解を確かめ、カノニカル分布で2~つの状態の確率を求められること。], back: [#box[第10巻第3節]（離散フーリエ変換）、#box[第15巻第9節]（拡散方程式）、#box[第36巻第1節]（カノニカル分布）。この巻では#box[第8・11・12節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_n = (-1)^n = ee^(-ii pi n)$なので、$U_j = sum_n ee^(-2 pi ii (j + 2) n slash 4)$は$j = 2$のときだけ4で、ほかは0です。$U = (0, 0, 4, 0)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial u slash partial t = -D k^2 ee^(-D k^2 t) sin k x$、#h(1.2pt)$partial^2 u slash partial x^2 = -k^2 ee^(-D k^2 t) sin k x$なので、#h(1.2pt)$partial u slash partial t = D thin partial^2 u slash partial x^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　上の状態の確率は
  $ P = ee^(-epsilon slash (k_"B" T)) / (1 + ee^(-epsilon slash (k_"B" T))) = 1 / (ee^(epsilon slash (k_"B" T)) + 1) $
  で、$epsilon = k_"B" T$では$1 slash (ee + 1) approx 0.27$です。
  ]
]
