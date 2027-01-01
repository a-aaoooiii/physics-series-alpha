#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [生成消滅演算子で1~次と2~次の補正を計算して正確な値の展開と比べ、準位の押し合いと、$x^4$の項の行列要素の数え方を説明できること。], back: [#box[第1・2節]（1~次の摂動、2~次の摂動、準位の押し合い、ステップ4・5、非調和振動子の摂動）])[
  #strong[(1)]　$hat(x)^2 = (ℏ slash (2 m omega)) (hat(a) + hat(a)^dagger)^2$なので、$hat(H)' = (epsilon ℏ omega slash 4) (hat(a) + hat(a)^dagger)^2$です。入口テスト2(2)と同じ計算で
  $ chevron.l n|hat(H)'|n chevron.r = (epsilon ℏ omega) / 4 (2 n + 1) = epsilon / 2 (n + 1 / 2) ℏ omega $
  です。

  #strong[(2)]　$(hat(a) + hat(a)^dagger)^2$でほかの状態へ移すのは$hat(a)^(dagger 2)$と$hat(a)^2$だけで、行列要素は
  $ chevron.l n + 2|hat(H)'|n chevron.r = (epsilon ℏ omega) / 4 sqrt((n + 1)(n + 2)), quad chevron.l n - 2|hat(H)'|n chevron.r = (epsilon ℏ omega) / 4 sqrt(n (n - 1)) $
  です。分母はそれぞれ$-2 ℏ omega$、$+2 ℏ omega$なので
  $ E_n^((2)) = (epsilon^2 ℏ omega) / 16 ((n + 1)(n + 2)) / (-2) + (epsilon^2 ℏ omega) / 16 (n (n - 1)) / 2 = -epsilon^2 / 8 (n + 1 / 2) ℏ omega $
  です。上の準位$|n + 2 chevron.r$からの項は分母が負で準位を下げ、下の準位$|n - 2 chevron.r$からの項は分母が正で上げます（準位の押し合い）。

  基底状態には下の準位がないので、負の項だけが残ります（$n = 0$で$-epsilon^2 ℏ omega slash 16$）。

  #strong[(3)]　$sqrt(1 + epsilon) approx 1 + epsilon slash 2 - epsilon^2 slash 8$なので
  $ (n + 1 / 2) ℏ omega sqrt(1 + epsilon) approx (n + 1 / 2) ℏ omega + epsilon / 2 (n + 1 / 2) ℏ omega - epsilon^2 / 8 (n + 1 / 2) ℏ omega $
  です。$epsilon$の項は(1)と、$epsilon^2$の項は(2)と同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$hat(x)^4 = (ell^4 slash 4)(hat(a) + hat(a)^dagger)^4$です。$|1 chevron.r$から4~回の上げ下げで$|1 chevron.r$に戻る並べ方は、上上下下・上下上下・上下下上・下上上下・下上下上の5~通り（$|0 chevron.r$より下へは行けない）で、係数の積は順に$6$、$4$、$2$、$2$、$1$です。合わせて$chevron.l 1|(hat(a) + hat(a)^dagger)^4|1 chevron.r = 15$なので、$E_1^((1)) = 15 beta ell^4 slash 4$です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [縮退した状態に#box[第1節]の式が使えない理由と、摂動の行列の対角化を説明し、水素の$n = 2$の1~次のシュタルク効果、基底状態に1~次の効果がない理由、分極率のはさみ方を説明できること。], back: [#box[第3節]（ステップ1、式を読む、縮退のある摂動論）、#box[第4節]（シュタルク効果、#study-ref("read-3")[解説例「水素原子の分極率をはさむ」]、ステップ5）])[
  #strong[(1)]　固有値は$plus.minus w$で
  $ E^((1)) = +w : (|a chevron.r + |b chevron.r) / sqrt(2), quad E^((1)) = -w : (|a chevron.r - |b chevron.r) / sqrt(2) $
  です。#box[第1節]の式では、$|b chevron.r$の係数が$chevron.l b|hat(H)'|a chevron.r slash (E_a^((0)) - E_b^((0))) = w slash 0$となり、0で割ってしまいます。縮退した状態の中では、先に摂動の行列を対角化して、出発点の組み合わせを決めます。

  #strong[(2)]　摂動は$e cal(E) z$で、$psi_(2 0 0)$と$psi_(2 1 0)$のあいだの行列要素は$-3 e cal(E) a_0$です。(1)と同じ形なので、補正は$plus.minus 3 e cal(E) a_0$で
  $ 3 e cal(E) a_0 = 3 times 2.0 times 10^7 "V/m" times 5.29 times 10^(-11) "m" times e approx 3.2 times 10^(-3) "eV" $
  です。$psi_(2 1 plus.minus 1)$は、4~つの状態のどれとの行列要素も0なので（$hat(L)_z$の値とパリティから）、補正は0です。

  4~つの補正は、$+3.2 times 10^(-3)$~eV、$-3.2 times 10^(-3)$~eV、0、0です。

  #strong[(3)]　基底状態は縮退していないので、1~次の補正は$e cal(E) chevron.l psi_(1 0 0)|z|psi_(1 0 0) chevron.r$です。$abs(psi_(1 0 0))^2$は原点について対称で、$z$は$z -> -z$で符号が変わるので、積分は0です。最初の補正は2~次（分極率による$-alpha cal(E)^2 slash 2$）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　和のどの項も、分子$abs(z_m)^2 >= 0$、分母$E_m - E_1 > 0$で正なので、一部の項だけの和は$alpha$より小さくなります。また、基底状態のほかのどの状態でも$E_m >= E_2$なので、分母を$E_2 - E_1$に置きかえると、どの項も大きくなるか変わりません。置きかえた和は、完全性から$sum_m abs(z_m)^2 = chevron.l z^2 chevron.r - chevron.l z chevron.r^2 = a_0^2$で計算でき、$alpha < (16 slash 3) times 4 pi epsilon_0 a_0^3$になります。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [電子の静止系の磁場からスピン軌道相互作用を導き、$hat(bold(L)) dot hat(bold(S))$から準位の分かれ方と重心が動かないことを確かめ、ランデのg因子で弱い磁場の分かれ方を求めて、弱い磁場と強い磁場を見分けられること。], back: [#box[第5節]（ステップ1・2、スピン軌道相互作用、ステップ4）、#box[第6節]（ランデのg因子、#study-ref("read-5")[解説例「1~Tは強いか弱いか」]、ステップ4）])[
  #strong[(1)]　$bold(B)' = -bold(v) times bold(E) slash c^2 = (e slash (4 pi epsilon_0 c^2 r^3)) bold(r) times bold(v) = (e slash (4 pi epsilon_0 m_e c^2 r^3)) bold(L)$で、$bold(L) = bold(r) times m_e bold(v)$と同じ向きです。スピンのエネルギーは
  $ -bold(mu) dot bold(B)' = e / m_e bold(S) dot bold(B)' = e^2 / (4 pi epsilon_0 m_e^2 c^2 r^3) bold(L) dot bold(S) $
  で、トーマス因子$1 slash 2$をかけて$xi(r) = e^2 slash (8 pi epsilon_0 m_e^2 c^2 r^3)$です。

  #strong[(2)]　入口テスト4(2)の値から、$j = 3 slash 2$は$+zeta slash 2$、$j = 1 slash 2$は$-zeta$です。状態の数で重みをつけると$4 times zeta slash 2 + 2 times (-zeta) = 0$で、平均は動きません。

  #strong[(3)]　$upright(s)_(1 slash 2)$は$l = 0$なので$1 + (3 slash 2) slash (3 slash 2) = 2$です。$l = 3$では
  $ j = 7 / 2 : 1 + (63 slash 4 + 3 slash 4 - 12) / (2 times 63 slash 4) = 8 / 7, quad j = 5 / 2 : 1 + (35 slash 4 + 3 slash 4 - 12) / (2 times 35 slash 4) = 6 / 7 $
  で、$1 plus.minus 1 slash (2 l + 1)$と合います。

  #strong[(4)]　$upright(p)_(3 slash 2)$は$g_J = 1 + 1 slash 3 = 4 slash 3$で、$m_j = plus.minus 3 slash 2, plus.minus 1 slash 2$の4~本に分かれます。間隔は
  $ g_J mu_"B" B = 4 / 3 times 5.79 times 10^(-5) times 0.50 "eV" approx 3.9 times 10^(-5) "eV" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　$mu_"B" B approx 2.9 times 10^(-5)$~eVです。ナトリウムの3pでは分かれ幅の約70~分の1なので弱い磁場で、(4)の分かれ方になります。水素の2pでは分かれ幅と同じ程度なので、どちらの極限でもなく、2~行2~列の行列を厳密に対角化します。磁場がとても強いと、$m_l$と$m_s$を決めた状態から出発し、準位は$(m_l + 2 m_s) mu_"B" B$（$m_l + 2 m_s = 2, 1, 0, -1, -2$。0は2~つの状態）と、間隔$mu_"B" B$で分かれます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [ガウス型の試しの関数で変分計算をし、変分原理と、未定乗数で入れた停留の条件の意味を説明して、WKB近似と比べ、基底状態ではどちらの近似が向いているかを説明できること。], back: [#box[第7節]（変分原理、量子力学の変分法、ステップ4・5）、#box[第10節]（量子化の条件、確認問題10.1(2)）])[
  #strong[(1)]　規格化の積分は$integral ee^(-b x^2) dif x = sqrt(pi slash b)$です。$psi' = -b x ee^(-b x^2 slash 2)$なので
  $ chevron.l T chevron.r = (integral b^2 x^2 ee^(-b x^2) dif x) / sqrt(pi slash b) = b^2 (sqrt(pi) slash (2 b^(3 slash 2))) / sqrt(pi slash b) = b / 2, quad chevron.l V chevron.r = (1 slash b) / sqrt(pi slash b) = 1 / sqrt(pi b) $
  です（$ℏ^2 slash (2 m) = 1$なので、運動エネルギーは$integral psi'^2 dif x$を規格化の積分で割ったもの）。

  #strong[(2)]　$upright(d) E slash upright(d) b = 1 slash 2 - (1 slash 2) pi^(-1 slash 2) b^(-3 slash 2) = 0$から$b = pi^(-1 slash 3)$です。このとき
  $ E = pi^(-1 slash 3) / 2 + 1 / sqrt(pi^(2 slash 3)) = 3 / 2 pi^(-1 slash 3) approx 1.024 $
  です。この値は本当の値より小さくなりません。$psi$をエネルギーの固有状態で$sum_n c_n |n chevron.r$と展開すると、$E[psi] = sum_n E_n abs(c_n)^2 slash sum_n abs(c_n)^2 >= E_0$だからです（変分原理）。

  #strong[(3)]　量子化の条件の左辺は
  $ J = 4 integral_0^(E slash F) sqrt(2 m (E - F x)) dif x = 8 / 3 sqrt(2 m) E^(3 slash 2) / F $
  で、この単位では$sqrt(2 m) = ℏ$、$F = 1$です。$J = (n + 1 slash 2) 2 pi ℏ$から$E^(3 slash 2) = (3 pi slash 4) (n + 1 slash 2)$で、$n = 0$では$E = (3 pi slash 8)^(2 slash 3) approx 1.115$です。本当の値1.019に対して、変分法は0.5%、WKB近似は9.5%高い値です。

  基底状態では、波長が谷の幅に比べて短くなく、2~つの折り返し点が近いので、WKB近似の前提がくずれます。

  変分法は、形の似た試しの関数を使えば、基底状態をよく近似できます。WKB近似は、$n$の大きな状態で正確になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[到達テスト4　解答の続き]

  #strong[(4)]　正規直交性から、規格化の条件は$c_1^2+c_2^2=1$です。これを満たすように、未定乗数$E$を使って
  $ L=H_(1 1)c_1^2+2H_(1 2)c_1 c_2+H_(2 2)c_2^2-E(c_1^2+c_2^2-1) $
  とおきます。$c_1,c_2$でそれぞれ微分し、結果を2で割ると
  $ H_(1 1)c_1+H_(1 2)c_2=E c_1, quad H_(1 2)c_1+H_(2 2)c_2=E c_2 $
  です。係数で微分するときは定数項$+E$を落としても同じです。まとめると
  $ chevron.l psi|hat(H)|psi chevron.r - E chevron.l psi|psi chevron.r = sum_(i, j) H_(i j) c_i c_j - E (c_1^2 + c_2^2) $
  を$c_k$で微分して0とおくと、$H_(i j) = H_(j i)$なので$sum_j H_(k j) c_j = E c_k$（$k = 1, 2$）です。$(c_1, c_2)$は行列$H_(i j)$の固有ベクトルで、未定乗数$E$が固有値です。

  各式に$c_k$をかけて足すと、左辺はエネルギーの平均、右辺は$E(c_1^2+c_2^2)=E$です。小さいほうの固有値を選ぶと、この2つの関数の重ね合わせで得られる最低のエネルギーが分かります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [有効核電荷の変分計算を一般の$Z$で行い、反発を無視した近似・1~次の摂動・変分法を比べて、$Z$が大きいほど近似がよくなる理由を、引力と反発の大きさの比から説明できること。], back: [#box[第8節]（ステップ2・3、ヘリウム原子の変分計算、確認問題8.1・8.3）])[
  #strong[(1)]　電子1~つの運動エネルギーの平均は$Z'^2 E_"R"$、原子核との引力の平均は$-2 Z Z' E_"R"$です。電子2~つの分と反発の平均を合わせて
  $ E(Z') = E_"R" (2 Z'^2 - 4 Z Z' + 5 / 4 Z') $
  です。$E(Z')$を$Z'$で微分して0とおくと
  $ (upright(d) E) / (upright(d) Z') = E_"R" (4 Z' - 4 Z + 5 / 4) = 0, quad Z' = Z - 5 / 16 $
  です。このとき$4 Z Z' = 4 Z'^2 + (5 slash 4) Z'$なので
  $ E_"min" = -2 Z'^2 E_"R" = -2 (Z - 5 / 16)^2 E_"R" $
  です。

  #strong[(2)]　反発を無視した近似、1~次の摂動、変分法のエネルギーは、順に次のとおりです（1~次の摂動は(1)の$E(Z')$で$Z' = Z$としたもの、変分法は$Z' = 8 - 5 slash 16 = 7.6875$）。
  $ -2 Z^2 E_"R" approx -1740.8 "eV", quad (-2 Z^2 + 5 / 4 Z) E_"R" approx -1604.8 "eV", quad -2 Z'^2 E_"R" approx -1607.5 "eV" $
  です。実測との差は、順に130~eV、5.9~eV、3.2~eV（0.2%）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　原子核との引力のエネルギーは$Z^2$に比例し、電子どうしの反発は$Z$に比例します。近似で扱いがあらいのは反発の部分なので、$Z$が大きいほど、全体に対する誤りの割合が小さくなります。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [固い壁とやわらかい折り返し点の量子化の条件を使い、折り返し点でWKB近似がこわれる理由とエアリー関数でつなぐ意味と、WKB近似の透過率の指数が$sqrt(V - E)$の積分で決まることを説明できること。], back: [#box[第9節]（WKB近似が使える条件、エアリー関数の遠方での形、接続公式）、#box[第10節]（ボーア-ゾンマーフェルトの量子化、確認問題10.2(1)、WKB近似の透過率、#study-ref("read-10")[解説例「電界放出」]）])[
  #strong[(1)]　折り返し点は$A = sqrt(2 E slash (m omega^2))$です。壁から測った位相を$Theta_0$、折り返し点から測った位相を$Theta_A$とすると、壁からつないだ波は$sin Theta_0$、折り返し点からつないだ波は$cos(Theta_A - pi slash 4)$なので、#box[第10節]の#study-ref("read-9")[解説例「重力の上ではねる中性子」]と同じく、条件は$(n - 1 slash 4) pi ℏ$で
  $ integral_0^A m omega sqrt(A^2 - x^2) dif x = m omega (pi A^2) / 4 = (pi E) / (2 omega) = (n - 1 / 4) pi ℏ $
  から、$E = (2 n - 1 slash 2) ℏ omega$（$n = 1, 2, dots$）です。$k = n - 1$とおくと$(2 k + 3 slash 2) ℏ omega$で、正確な値と一致します。

  #strong[(2)]　$sqrt(2 m) slash ℏ = 1 slash sqrt(0.0381) approx 5.12 space "eV"^(-1 slash 2) dot "nm"^(-1)$です。四角い壁では
  $ 2 kappa a = 2 times 5.12 times sqrt(4.0) times 1.0 approx 20.5 $
  です。三角形の壁では$V - E = 4.0 (1 - x slash 2.0)$~eVなので
  $ 2 integral_0^2 kappa dif x = 2 times 5.12 times 2.0 integral_0^2 sqrt(1 - x / 2) dif x = 2 times 5.12 times 2.0 times 4 / 3 approx 27.3 $
  です。透過率は、$ee^(-20.5) approx 1 times 10^(-9)$と$ee^(-27.3) approx 1 times 10^(-12)$です。

  #strong[(3)]　高さを$U$、四角い壁の厚さを$a$とします。同じ面積の三角形の壁の底辺は$2a$です。指数に共通する$2 sqrt(2m) slash ℏ$を除いて比べると
  $ integral_0^a sqrt(U) dif x = a sqrt(U), quad integral_0^(2a) sqrt(U(1-x slash (2a))) dif x = frac(4,3) a sqrt(U) $
  です。面積は等しくても、平方根を積分すると三角形のほうが$4 slash 3$倍になります。壁の厚さを2~倍にすると指数は2~倍になりますが、高さを2~倍にしても$sqrt(2)$~倍にしかなりません。面積が同じなら、低くて厚い壁のほうが、通りぬけにくくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[到達テスト6　解答の続き]

  #strong[(4)]　折り返し点を$a$とし、右側が禁止領域だとします。$F=V'(a)>0$なら、左側で$p approx sqrt(2m F(a-x))$です。したがって
  $ abs(frac(upright(d),upright(d) x) frac(ℏ,p)) approx frac(ℏ,2sqrt(2m F)(a-x)^(3 slash 2)) $
  となります。$x$を$a$に近づけるほど、右辺は大きくなります。

  WKB近似が使えるのは$abs(upright(d)(ℏ slash p) slash upright(d) x) << 1$のときで、折り返し点では$p = 0$となって波長が無限大になり、この条件がこわれます。そこでポテンシャルを1~次式で近似し、$ell=(ℏ^2 slash (2m F))^(1 slash 3)$、$z=(x-a) slash ell$とおきます。$z$で微分した方程式は$phi'' = z phi$になり、許されない側で減衰する解はエアリー関数$"Ai"(z)$です。

  $z<0$では$zeta=2 abs(z)^(3 slash 2) slash 3$とおきます。$"Ai"$の許される側の遠方での形は$sin(zeta + pi slash 4) = cos(zeta - pi slash 4)$なので、WKBの$cos(Theta - pi slash 4)$につながります。波が折り返し点の先へ$ell$ほどしみ出してからはね返るので、その場で0になる固い壁の$sin Theta = cos(Theta - pi slash 2)$と、位相が$pi slash 4$ずれます。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ゆっくりした変化と急な変化を比べ、スピンのベリー位相を求めて、時間で決まる位相との違いを説明できること。], back: [#box[第11節]（量子力学の断熱定理、#study-ref("read-11")[解説例「ゆっくり広げる井戸と、急に広げる井戸」]、ベリー位相、ステップ5、確認問題11.3）])[
  #strong[(1)]　ゆっくり変えると$n = 0$のままで、エネルギーは$ℏ (2 omega) slash 2 = ℏ omega$と2~倍になります（$E slash omega$が保たれます）。急に変えたときは、$alpha = m omega slash ℏ$として、規格化した基底状態は$(alpha slash pi)^(1 slash 4) ee^(-alpha x^2 slash 2)$と$(2 alpha slash pi)^(1 slash 4) ee^(-alpha x^2)$です。重なりは
  $ (2 alpha^2)^(1 slash 4) / sqrt(pi) integral ee^(-3 alpha x^2 slash 2) dif x = (2 alpha^2)^(1 slash 4) / sqrt(pi) sqrt((2 pi) / (3 alpha)) = 2^(3 slash 4) / sqrt(3) $
  で、確率は$2^(3 slash 2) slash 3 = 2 sqrt(2) slash 3 approx 0.94$です。

  #strong[(2)]　立体角は$Omega = 2 pi (1 - cos 60 degree) = pi$です。磁場と同じ向きの状態は$-Omega slash 2 = -pi slash 2$、逆向きの状態は$+pi slash 2$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ベリー位相は道すじだけで決まるので、変わりません。時間で決まる位相はエネルギーと時間の積に比例するので、2~倍になります。
  ]
]
