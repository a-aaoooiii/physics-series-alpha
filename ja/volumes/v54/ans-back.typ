#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#set text(size:9.6pt)
#set par(leading:0.8em)
#answer("out1", [1], kind: [到達テスト], aim: [遷移金属のイオンの有効磁気モーメントをフントの規則から求め、軌道角運動量の凍結を説明し、キュリーの法則が使える範囲を確かめられること。], back: [#box[第1節]ステップ2・3と#study-ref("read-1")[解説例「希土類のイオン」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　3dの軌道は$m_l = 2, 1, 0, -1, -2$の5~つです。8~つの電子のうち5~つが上向きのスピンで5~つの軌道に1~つずつ入り、残りの3~つが下向きのスピンで$m_l = 2, 1, 0$に入ります。$S = 5 slash 2 - 3 slash 2 = 1$、$L = abs(0 + (2 + 1 + 0)) = 3$で、殻の半分より多く埋まっているので$J = L + S = 4$です。
  $ g_J = 1 + (J (J + 1) + S (S + 1) - L (L + 1)) / (2 J (J + 1)) = 1 + (20 + 2 - 12) / 40 = 5 / 4 $
  $ mu_"eff" = 5 / 4 sqrt(20) thin mu_"B" approx 5.59 mu_"B", quad 2 sqrt(S (S + 1)) thin mu_"B" = 2 sqrt(2) thin mu_"B" approx 2.83 mu_"B" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　スピンだけの値$2.83 mu_"B"$に近い値です。3dの殻はイオンのいちばん外側にあるので、まわりのイオンがつくる電場（結晶の場）の効果が、スピン軌道相互作用より大きくなります。5~つのd軌道は、八面体の結晶場で低い3つと高い2つに分かれます。$"Ni"^(2+)$の電子8個は低い3つに2個ずつ、高い2つにスピンをそろえて1個ずつ入ります。多電子基底状態に軌道縮退がないので、軌道の波動関数は実の関数にとれます。そのとき$chevron.l hat(L)_z chevron.r = 0$になり、軌道の角運動量は磁気モーメントに加わりません（軌道角運動量の凍結）。測った値が$2.83 mu_"B"$より少し大きいのは、凍結が完全ではなく、軌道運動による磁気モーメントがわずかに残るためです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]
  $ chi_"m" = (mu_0 n mu_"eff"^2) / (3 k_"B" T) = (4 pi times 10^(-7) times 4.0 times 10^27 times (3.2 times 9.27 times 10^(-24))^2) / (3 times 1.381 times 10^(-23) times 300) approx 3.6 times 10^(-4) $
  です。磁気モーメントがスピンだけに由来するとき、準位は$E = g mu_"B" B m_S$（$m_S = 1, 0, -1$）です。2.0~K、1.0~Tでは
  $ x = (g mu_"B" B) / (k_"B" T) = (2 times 9.27 times 10^(-24) times 1.0) / (1.381 times 10^(-23) times 2.0) approx 0.67 $
  です。キュリーの法則は$ee^(-x m) approx 1 - x m$（$x abs(m) << 1$）を使って導きましたが、ここでは$x abs(m)$が0.67まであり、$ee^(-0.67) approx 0.51$と$1 - 0.67 = 0.33$は大きく違います。

  同じ式は使えません。ボルツマン因子のまま平均すると、#h(1.2pt)$abs(chevron.l m_S chevron.r) = (ee^x - ee^(-x)) slash (ee^x + 1 + ee^(-x)) approx 0.42$で、キュリーの法則の$x S (S + 1) slash 3 approx 0.45$より7%ほど小さく、磁化は飽和に向かい始めています。
  ]
]

#pagebreak(weak:true)
#set text(size:10pt)
#set par(leading:0.9em)
#answer("out2", [2], kind: [到達テスト], aim: [磁化率の温度変化から、温度によらない部分とキュリーの法則の部分を分けてイオンの数を求め、パウリ常磁性とラーモア反磁性が温度によらない理由を説明できること。], back: [#box[第1節]ステップ2・4・5と確認問題1.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~つの温度の差をとると$chi_0$が消えて
  $ C (1 / (2.0 "K") - 1 / (20 "K")) = 2.60 times 10^(-5) - 1.34 times 10^(-5) = 1.26 times 10^(-5) $
  なので
  $ C = (1.26 times 10^(-5)) / (0.45 space "K"^(-1)) = 2.80 times 10^(-5) "K", quad chi_0 = 2.60 times 10^(-5) - (2.80 times 10^(-5)) / 2.0 = 1.20 times 10^(-5) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　5~つの電子は、上向きのスピンで5~つのd軌道に1~つずつ入るので、$S = 5 slash 2$、$L = 0$、$J = 5 slash 2$、$g_J = 2$です。
  $ mu_"eff" = 2 sqrt(5 / 2 times 7 / 2) thin mu_"B" = sqrt(35) thin mu_"B" approx 5.92 mu_"B" $
  です（$L = 0$なので、凍結があってもなくても同じ値です）。$C = mu_0 n_"不純物" mu_"eff"^2 slash (3 k_"B")$から
  $ n_"不純物" = (3 k_"B" C) / (mu_0 mu_"eff"^2) = (3 times 1.381 times 10^(-23) times 2.80 times 10^(-5)) / (4 pi times 10^(-7) times 35 times (9.27 times 10^(-24))^2) space "m"^(-3) med approx 3.1 times 10^23 space "m"^(-3) $
  です。$3.07 times 10^23 slash (6.0 times 10^28) approx 5.1 times 10^(-6)$なので、約5 ppmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　パウリ常磁性は、ハミルトニアンの$B$の1#sym.wj;次の項のうち、スピンの項$(mu_"B" B slash ℏ) times 2 hat(S)_z$から生まれます。磁場で2~つのスピンの向きのエネルギーが$plus.minus mu_"B" B$ずれても、向きをかえられるのはフェルミエネルギーのすぐ近くの電子だけで、その数（体積あたり$g(epsilon_"F") mu_"B" B slash 2$）は状態密度で決まります。$k_"B" T << epsilon_"F"$なら、温度はこの数をほとんど変えません。ラーモア反磁性は、$B$の2#sym.wj;乗の項$(e^2 B^2 slash (8 m_e)) sum_i (x_i^2 + y_i^2)$から生まれます。閉じた殻の原子は$L = S = 0$で、1#sym.wj;次の項の期待値が0なので、熱で向きをそろえる永久の磁気モーメントがありません。また、励起状態は$k_"B" T$よりずっと高いので、どの原子も基底状態にあり、同じだけエネルギーが上がります。そのため、どちらも温度によりません。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [平均場近似で、キュリー温度から交換の大きさを、キュリー-ワイスの法則から磁化率を求め、自発磁化を数値で解き、交換の符号で強磁性と反強磁性を区別できること。], back: [#box[第2節]ステップ3〜5と確認問題2.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$S = 1 slash 2$、$z = 6$では$k_"B" T_"C" = 2 z J S (S + 1) slash 3 = 2 times 6 times J times (3 slash 4) slash 3 = 3 J$なので
  $ J = (k_"B" T_"C") / 3 = (8.617 times 10^(-5) times 300) / 3 "eV" med approx 8.6 "meV" $
  です。$g = 2$、$S = 1 slash 2$では$g^2 S (S + 1) = 3$なので、キュリー定数は
  $ C = (mu_0 n mu_"B"^2) / k_"B" = (4 pi times 10^(-7) times 8.0 times 10^28 times (9.27 times 10^(-24))^2) / (1.381 times 10^(-23)) "K" med approx 0.63 "K" $
  で、400~Kの磁化率は$chi_"m" = C slash (T - T_"C") = 0.626 slash 100 approx 6.3 times 10^(-3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T_"C" slash T = 5 slash 3$なので、$m = tanh(5 m slash 3)$を、$m = 1$から始めてくり返し計算します。
  $ m: quad 1 -> 0.931 -> 0.914 -> 0.909 -> 0.908 -> 0.908 $
  で、$m approx 0.91$です。磁化は
  $ M = n mu_"B" m = 8.0 times 10^28 times 9.27 times 10^(-24) times 0.908 "A/m" med approx 6.7 times 10^5 "A/m" $
  です。近似の式では$m approx sqrt(3 times 0.4) approx 1.10$で、1をこえてしまいます。この近似は、$tanh x approx x - x^3 slash 3$と、$m$が小さいとして展開したもので、$T_"C"$のすぐ下でしか使えません。

  $0.6 T_"C"$では$m$が1に近く、展開が成り立ちません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　単純立方格子は、となりどうしが必ず別の組になるように、格子点を2~つの副格子A、B（3~次元の市松模様）に分けられます。$J < 0$の平均場近似（確認問題2.3）では
  $ chi_"m" = C / (T + T_"N"), quad T_"N" = (2 z abs(J) S (S + 1)) / (3 k_"B") = 300 "K" $
  で、400~Kの磁化率は$0.626 slash 700 approx 8.9 times 10^(-4)$と小さくなります（$1 slash chi_"m"$の直線は$-300$~Kに外挿されます）。300~Kより下では、副格子Aのスピンと副格子Bのスピンが逆向きにそろい、となり合うスピンが逆向きの反強磁性の並びになります。全体の磁化は0です。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out4", [4], kind: [到達テスト], aim: [スピン波の分散関係と硬さからマグノンのエネルギーを求め、ブロッホの法則で低温の磁化の減り方を見積もり、平均場近似が低温で合わない理由を説明できること。], back: [#box[第3節]ステップ3・4・7と#box[第2節]ステップ5の自発磁化])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ D = 2 J S a^2 = 2 times 10 "meV" med times 1 / 2 times (0.25 "nm")^2 approx 0.625 space "meV·nm"^2 $
  です。$1$~meVは$1.602 times 10^(-22)$~J、$1$~nmの2乗は$10^(-18) space "m"^2$です。したがって
  $ D=0.625 times 1.602 times 10^(-22) times 10^(-18) space "J·m"^2 med approx 1.0 times 10^(-40) space "J·m"^2 $
  です。立方体の辺に沿って$x$軸を選びます。隣の6点のうち、$y$方向と$z$方向の4点では位相が変わらないので、$1-cos 0=0$です。残る2点の位相差は$k a$と$-k a$です。余弦は偶関数なので、2つの項は等しくなります。
  $ epsilon_k = 2 J S times 2 (1 - cos k a) = 20 "meV" med times (1 - cos k a) $
  です。波長10~nmでは$k = 2 pi slash (10 "nm") approx 0.628 space "nm"^(-1)$、$k a approx 0.157$なので
  $ epsilon_k &= 20 "meV" med times (1 - cos 0.157) approx 0.246 "meV" \
  D k^2 &= 0.625 space "meV·nm"^2 med times (0.628 space "nm"^(-1))^2 approx 0.247 "meV" $
  で、ほとんど同じです。波長1.0~nmでは$k a = pi slash 2$なので
  $ epsilon_k = 20 "meV", quad D k^2 = 0.625 space "meV·nm"^2 med times (6.28 space "nm"^(-1))^2 approx 24.7 "meV" $
  です。2次近似の値を正確な値で割ると
  $ frac(D k^2,epsilon_k)=frac((k a)^2,2(1-cos(k a)))=frac(pi^2,8) approx 1.23 $
  となり、2次近似は約23%大きくなります。波長が格子間隔の4倍では、隣り合うスピンの位相差がすでに直角です。$k a$を小さいとみなせません。
  ]

  #colbreak()
  #strong[到達テスト4　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　スピンの数密度は$n = 1 slash a^3 = 6.4 times 10^28 space "m"^(-3)$、$n S = 3.2 times 10^28 space "m"^(-3)$です。20~Kでは
  $ (k_"B" T) / (4 pi D) = (1.381 times 10^(-23) times 20) / (4 pi times 1.0 times 10^(-40)) space "m"^(-2) med approx 2.20 times 10^17 space "m"^(-2) $
  $ n_"mag" = 2.612 times (2.20 times 10^17)^(3 slash 2) space "m"^(-3) med approx 2.7 times 10^26 space "m"^(-3) $
  なので
  $ 1 - M / M(0) = n_"mag" / (n S) approx (2.7 times 10^26) / (3.2 times 10^28) approx 8.4 times 10^(-3) $
  で、0.84%減ります。40~Kでは$2^(3 slash 2) approx 2.83$~倍の2.4%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k_"B" T_"C" = 2 z J S (S + 1) slash 3 = 3 J = 30$~meVなので、$T_"C" = 0.030 slash (8.617 times 10^(-5))$~K $approx 348$~Kです。20~Kでは
  $ 1 - m approx 2 ee^(-2 times 348 slash 20) = 2 ee^(-34.8) approx 1.5 times 10^(-15) $
  で、(2)の$8.4 times 10^(-3)$より13けたほど小さくなります。平均場近似では、どのスピンも交換の磁場の中で独立に向きをかえるので、熱で生まれる励起は、1~つのスピンを交換の磁場にさからって逆向きにすることだけで、そのエネルギーは$2 k_"B" T_"C" approx 60$~meVです。

  20~Kの$k_"B" T approx 1.7$~meVよりずっと大きいので、励起はほとんど起きません。実際には、1~つ分のスピンの向きのずれを長い距離のたくさんのスピンで分け合うスピン波があり、そのエネルギー$D k^2$は、$k -> 0$でいくらでも小さくなります。

  そのため、低温でもマグノンが熱で生まれ、磁化は$T^(3 slash 2)$に比例して減ります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [完全導体とマイスナー効果の違いを操作の順で説明し、臨界磁場から凝縮エネルギーと転移の潜熱を求め、熱の向きから、断熱的に磁場をかけたときの温度の変化を判断できること。], back: [#box[第4節]ステップ4・5の磁場とステップ8・9の自由エネルギーと潜熱])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2.0~Kの臨界磁場は$28.2 times [1 - (2.0 slash 3.41)^2]$~mT $approx 18.5$~mTで、10 mTより強いので、棒は超伝導になります。冷やしたあとは、マイスナー効果で磁場が押し出され、表面の侵入長ほどの層を除いて中の磁場は0です。磁場を切ったあとも0のままです。完全導体なら、中の磁場は時間とともに変わらないので、冷やしたあとも10 mTのままで、磁場を切ったあとも、表面に流れる電流が中の10 mTを保ちます（磁場が閉じ込められます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　0~Kの凝縮エネルギーは
  $ (mu_0 H_"c" (0)^2) / 2 = (mu_0 H_"c" (0))^2 / (2 mu_0) = (0.0282)^2 / (2 times 4 pi times 10^(-7)) space "J/m"^3 med approx 3.2 times 10^2 space "J/m"^3 $
  です。2.0~Kの臨界磁場は、(1)のとおり$mu_0 H_"c" approx 18.5$~mTです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif H_"c" slash upright(d) T = -2 H_"c" (0) T slash T_"c"^2$なので
  $ S_"n" - S_"s" &= -mu_0 H_"c" (dif H_"c") / (upright(d) T) = (2 (mu_0 H_"c" (T)) (mu_0 H_"c" (0)) T) / (mu_0 T_"c"^2) \
  &= (2 times 0.0185 times 0.0282 times 2.0) / (4 pi times 10^(-7) times 3.41^2) "J/(K·m³)" med approx 1.43 times 10^2 "J/(K·m³)" $
  です。常伝導の状態の方がエントロピーが大きいので、棒は熱を吸収します。その量は、体積あたり$T (S_"n" - S_"s") = 2.0 times 143$~J/m#super[3] $approx 2.9 times 10^2$~J/m#super[3]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　可逆で熱の出入りがないので、エントロピーは変わりません。同じ温度では常伝導の状態の方がエントロピーが大きいので、エントロピーを保ったまま常伝導になるには、温度が下がるしかありません。(3)の潜熱にあたる熱を、棒が自分の格子振動や電子の熱運動から取り出すので、棒の温度は下がります。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [ロンドン方程式から侵入長と表面の電流を求め、表面の電流が受ける力が磁場の圧力$B_0^2 slash (2 mu_0)$になることを示し、2流体模型で温度による変化を見積もれること。], back: [#box[第5節]ステップ3・4・7と#study-ref("read-7")[解説例「鉛の表面を流れる電流」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ lambda = sqrt(m / (mu_0 n_"s" e^2)) = sqrt((9.109 times 10^(-31)) / (4 pi times 10^(-7) times 4.0 times 10^28 times (1.602 times 10^(-19))^2)) "m" med approx 2.66 times 10^(-8) "m" $
  で、26.6~nmです。100~nmの深さでは$ee^(-100 slash 26.6) = ee^(-3.76) approx 0.023$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　中の磁場は$B_z (x) = B_0 ee^(-x slash lambda)$で、アンペールの法則$nabla times bold(B) = mu_0 bold(J)$の$y$#sym.wj;成分から
  $ J_y = -1 / mu_0 (partial B_z) / (partial x) = B_0 / (mu_0 lambda) ee^(-x slash lambda) $
  です。表面では
  $ J_y (0) = B_0 / (mu_0 lambda) = 0.050 / (4 pi times 10^(-7) times 2.66 times 10^(-8)) space "A/m"^2 med approx 1.5 times 10^12 space "A/m"^2 $
  で、長さあたりの合計は$integral_0^infinity J_y dif x = B_0 slash mu_0 approx 4.0 times 10^4$~#box[A/m]です。体積あたりの力は$bold(J) times bold(B) = J_y B_z bold(e)_x$で、$J_y = -(1 slash mu_0) partial B_z slash partial x$を入れると
  $ J_y B_z = -1 / mu_0 B_z (partial B_z) / (partial x) = -1 / (2 mu_0) (partial (B_z^2)) / (partial x) $
  です。$x$について0から$infinity$まで積分すると、$(B_z (0)^2 - B_z (infinity)^2) slash (2 mu_0) = B_0^2 slash (2 mu_0)$で、$lambda$によりません。値は$(0.050)^2 slash (2 times 4 pi times 10^(-7))$~Pa $approx 9.9 times 10^2$~Pa（約1 kPa）で、向きは$+x$、つまり磁場のある側から超伝導体を押す向きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　表面の電流密度は$B_0 slash (mu_0 lambda)$で$lambda$に反比例し、2流体模型では$lambda(T) = lambda(0) slash sqrt(1 - (T slash T_"c")^4)$なので
  $ sqrt(1 - 0.95^4) = sqrt(0.1855) approx 0.43 $
  倍です。長さあたりの合計は$B_0 slash mu_0$のままで、電流が厚い層に広がります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [GL理論の自由エネルギーと電流の式から、位相が一様に変わる状態の秩序変数と電流を求め、電流の上限を2~つの長さで表し、上部臨界磁場と超伝導体の種類を判断できること。], back: [#box[第6節]ステップ2〜4の自由エネルギーと電流、ステップ6〜8の2つの長さと#box[上部臨界磁場]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　
  $ nabla psi = ii k abs(psi) ee^(ii k x) bold(e)_x, quad abs(-ii ℏ nabla psi)^2 = ℏ^2 k^2 abs(psi)^2 $
  です。$alpha = -abs(alpha)$と、$xi$の定義から$ℏ^2 slash (2 m^*) = abs(alpha) xi^2$なので、自由エネルギーの密度の差は
  $ alpha abs(psi)^2 + beta / 2 abs(psi)^4 + (ℏ^2 k^2) / (2 m^*) abs(psi)^2 = -abs(alpha) (1 - xi^2 k^2) abs(psi)^2 + beta / 2 abs(psi)^4 $
  です。$u = abs(psi)^2$で微分して0とおくと、#h(1.2pt)$-abs(alpha) (1 - xi^2 k^2) + beta u = 0$なので
  $ abs(psi)^2 = abs(alpha) / beta (1 - xi^2 k^2) = abs(psi_0)^2 (1 - xi^2 k^2) $
  です（#h(1.2pt)$abs(psi_0)^2 = abs(alpha) slash beta$）。$k > 1 slash xi$では$abs(psi)^2$の係数が正になり、$psi = 0$が最小になります。位相の変化による運動エネルギーが凝縮エネルギーをこえ、超伝導がこわれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電流の式$bold(J)_"s" = (q^* abs(psi)^2 slash m^*) (ℏ nabla theta - q^* bold(A))$に、$theta = k x$、$bold(A) = bold(0)$を入れると
  $ J = (abs(q^*) ℏ k abs(psi)^2) / m^* = (abs(q^*) ℏ abs(psi_0)^2) / m^* k (1 - xi^2 k^2) $
  です。$k - xi^2 k^3$を$k$で微分すると$1 - 3 xi^2 k^2$なので、最大になるのは
  $ k = 1 / (sqrt(3) xi), quad k (1 - xi^2 k^2) = 1 / (sqrt(3) xi) times 2 / 3 = 2 / (3 sqrt(3) xi) $
  のときです。$lambda^2 = m^* slash (mu_0 q^(*2) abs(psi_0)^2)$から$abs(psi_0)^2 slash m^* = 1 slash (mu_0 q^(*2) lambda^2)$なので
  $ J_"max" = (abs(q^*) ℏ) / (mu_0 q^(*2) lambda^2) times 2 / (3 sqrt(3) xi) = (2 ℏ) / (3 sqrt(3) thin mu_0 abs(q^*) lambda^2 xi) $
  です。
  ]

  #colbreak()
  #strong[到達テスト7　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電荷の大きさは$abs(q^*) = 2 e = 3.204 times 10^(-19)$~Cです。侵入長とコヒーレンス長をそれぞれmに直します。分母の$lambda^2 xi$は長さの3乗なので、nmからmへの換算で$10^(-27)$~倍になります。
  $ mu_0 abs(q^*) approx 4.03 times 10^(-25), quad lambda^2 xi = (39 times 10^(-9))^2 times 38 times 10^(-9) approx 5.78 times 10^(-23) $
  なので
  $ 3 sqrt(3) thin mu_0 abs(q^*) lambda^2 xi approx 3 sqrt(3) times 4.03 times 10^(-25) times 5.78 times 10^(-23) approx 1.21 times 10^(-46) $
  $ J_"max" = (2 times 1.055 times 10^(-34)) / (1.21 times 10^(-46)) space "A/m"^2 med approx 1.7 times 10^12 space "A/m"^2 $
  $ mu_0 H_"c2" = ℏ / (2 e xi^2) = (1.055 times 10^(-34)) / (3.204 times 10^(-19) times (38 times 10^(-9))^2) "T" med approx 0.23 "T" $
  です。$kappa = 39 slash 38 approx 1.03$は$1 slash sqrt(2) approx 0.71$より大きいので、ニオブは第2種の超伝導体です。
  ]
]

#pagebreak(weak:true)
#set text(size:10.2pt)
#set par(leading:0.96em)
#answer("out8", [8], kind: [到達テスト], aim: [クーパー対の束縛のエネルギーとBCS理論の転移温度・すき間を求め、同位体効果から格子を通した引力を説明し、対の大きさから凝縮のたとえの限界を述べ、磁束量子化を導いてその条件を説明できること。], back: [#box[第7節]ステップ3〜5の対の束縛とステップ6・7の磁束量子化、#box[第4節]ステップ10の同位体効果])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$2 slash (N_0 V) = 20 slash 3 approx 6.67$、$ee^(20 slash 3) approx 786$なので
  $ Delta_"b" = (2 ℏ omega_"D") / (ee^(2 slash (N_0 V)) - 1) = (60 "meV") / (786 - 1) approx 0.076 "meV" $
  です。ここで求めたのは、フェルミの海に電子を2つだけ加えたときの束縛エネルギーです。多数の対が同時にできる場合は、BCS理論の転移温度の式を使います。
  $ k_"B" T_"c" approx 1.13 ℏ omega_"D" ee^(-1 slash (N_0 V)) = 1.13 times 30 "meV" med times ee^(-3.33) approx 1.21 "meV" $
  です。$k_"B"=8.617 times 10^(-5)$~eV/Kで割る前に、meVをeVに直します。
  $ T_"c" approx frac(1.21 times 10^(-3),8.617 times 10^(-5)) "K" med approx 14 "K" $
  $ 2 Delta(0) approx 3.53 times 1.21 "meV" med approx 4.3 "meV" $
  すき間は$Delta_"b"$の約56~倍です。1対だけなら指数は$-2 slash (N_0 V)$です。多数の対ができるとフェルミ面の下の状態も加わり、使える状態の数が倍になるので、指数は$-1 slash (N_0 V)$になります。$ee^(-6.67) approx 0.0013$に対し、$ee^(-3.33) approx 0.036$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　格子振動の振動数は原子核の質量の$-1 slash 2$~乗に比例するので、$omega_"D" prop M^(-1 slash 2)$で、$N_0 V$が変わらなければ$T_"c" prop omega_"D" prop M^(-1 slash 2)$です。$1.04^(-1 slash 2) approx 0.981$なので、$T_"c"$は約1.9%下がり、14.0~Kから13.8~Kほどになります（約0.27~K）。$T_"c"$がイオンの質量で変わることは、電子どうしの引力にイオンの動きが関わっていることを示します。電子が通るとまわりの正のイオンが引き寄せられ、重いイオンはゆっくり動くので、電子が通り過ぎたあとも正の電荷の多いところが残り、そこへ別の電子が引き寄せられます。格子のひずみ（フォノン）を通した引力です。
  ]

  #colbreak()
  #strong[到達テスト8　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Delta(0) = 2.13$~meV $= 3.42 times 10^(-22)$~Jなので
  $ xi_0 = (ℏ v_"F") / (pi Delta(0)) = (1.055 times 10^(-34) times 1.5 times 10^6) / (pi times 3.42 times 10^(-22)) "m" med approx 1.5 times 10^(-7) "m" $
  で、約150~nmです。伝導電子の間隔は$(1.0 times 10^29)^(-1 slash 3)$~m $approx 2.2 times 10^(-10)$~mで、$xi_0$はその約700~倍です。

  半径$xi_0$の球の中には、$(4 pi slash 3) xi_0^3 times 1.0 times 10^29 space "m"^(-3) med approx 1 times 10^9$~個の電子があります。スピンが0の対がボース粒子のように同じ状態に入る点は凝縮に似ていますが、対は激しく重なり合っていて、たがいに独立な小さな粒子ではありません。

  また、対ができることと対がそろうことは、$T_"c"$で同時に起こります。先にできた小さなボース粒子が低温でそろう、ボース-アインシュタイン凝縮とは違います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　輪の中の、表面から侵入長よりずっと奥を通る閉じた道$C$をとります。そこでは$bold(J)_"s" = bold(0)$なので、電流の式から$ℏ nabla theta - q^* bold(A) = bold(0)$です。秩序変数は1周するともとの値にもどるので$integral.cont_C nabla theta dot dif bold(r) = 2 pi n$（$n$は整数）、ストークスの定理から$integral.cont_C bold(A) dot dif bold(r) = Phi$です。よって$2 pi ℏ n = q^* Phi$で
  $ Phi = (2 pi ℏ n) / q^* = -n h / (2 e) $
  です。$-n$も整数なので磁束は$h slash (2 e)$の整数倍です。輪が侵入長より細いと、電流が断面全体に流れ、電流密度が0の道を選べない場合があります。

  電流の式を変形すると$ℏ nabla theta - q^* bold(A) = m^* bold(J)_"s" slash (q^* abs(psi)^2)$です。道に沿って$abs(psi)$が一定なら
  $ 2 pi ℏ n = q^* Phi + m^* / (q^* abs(psi)^2) integral.cont_C bold(J)_"s" dot dif bold(r) $
  となります。量子化されるのは磁束に電流の項を足した量で、磁束だけが$h slash (2 e)$の整数倍になるとは限りません。
  ]
]
