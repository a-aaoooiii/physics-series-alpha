#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [3~行3~列の行列の固有値と固有ベクトルを求め、固有値が重なるときの選び方の自由さと、固有ベクトルでの展開を説明できること。], back: [#box[第9巻]#box[第2・3節]（対角化、固有値の縮退）、#box[第40巻]#box[第5節]（スペクトル分解）。この巻では#box[第1〜7節]で使います。])[
  #strong[(1)]　$det(M - lambda I) = ((2 - lambda)^2 - 1)(3 - lambda) = (1 - lambda)(3 - lambda)^2$なので、固有値は$1$、$3$、$3$です。固有ベクトルは
  $ lambda = 1 : bold(u)_1 = 1 / sqrt(2) (1, -1, 0), quad lambda = 3 : bold(u)_2 = 1 / sqrt(2) (1, 1, 0), quad bold(u)_3 = (0, 0, 1) $
  です。

  #strong[(2)]　$lambda = 3$の2~つの固有ベクトルの組み合わせ$a bold(u)_2 + b bold(u)_3$も
  $ M (a bold(u)_2 + b bold(u)_3) = 3 (a bold(u)_2 + b bold(u)_3) $
  を満たすからです。$abs(a)^2 + abs(b)^2 = 1$ならどれも長さ1の固有ベクトルで、どれを選んでもかまいません。この巻の#box[第3節]では、摂動を加えたときに、この組み合わせの選び方が決まります。

  #strong[(3)]　固有ベクトルとの内積が係数で、$1 slash sqrt(2)$、$1 slash sqrt(2)$、$0$です。
  $ (1, 0, 0) = 1 / sqrt(2) bold(u)_1 + 1 / sqrt(2) bold(u)_2 + 0 bold(u)_3 $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [生成消滅演算子で、位置の行列要素と、位置の2乗の期待値を計算できること。], back: [#box[第40巻]#box[第9節]（生成消滅演算子）、#box[第39巻]#box[第5節]（量子調和振動子）。この巻では#box[第1〜3節]で使います。])[
  #strong[(1)]　$hat(a) |n chevron.r$は$n>0$で$sqrt(n) |n - 1 chevron.r$、$n=0$で零ベクトルです。どちらの場合も$|n + 1 chevron.r$との内積は0で、$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$だけが残ります。
  $ chevron.l n + 1|hat(x)|n chevron.r = sqrt(ℏ / (2 m omega)) sqrt(n + 1) $
  です。

  #strong[(2)]　上げ下げを2~回行い、もとの番号に戻る項を探します。
  $ (hat(a) + hat(a)^dagger)^2 = hat(a)^2 + hat(a)^(dagger 2) + hat(a) hat(a)^dagger + hat(a)^dagger hat(a) $
  最初の2項は番号が変わるか、結果が零ベクトルになります。残る2項は順番に注意します。右から先に作用させると
  $ hat(a) hat(a)^dagger |n chevron.r = (n+1)|n chevron.r, quad hat(a)^dagger hat(a) |n chevron.r = n |n chevron.r $
  です。2つを足して位置の係数の2乗をかけると、$chevron.l n|hat(x)^2|n chevron.r = (ℏ slash (2 m omega)) (2 n + 1)$です。

  #strong[(3)]　$n = 0$で$chevron.l x^2 chevron.r = ℏ slash (2 m omega)$なので、$chevron.l m omega^2 x^2 slash 2 chevron.r = ℏ omega slash 4$です。エネルギー$ℏ omega slash 2$のちょうど半分です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [水素原子の基底状態で期待値を積分し、ポテンシャルエネルギーと運動エネルギーの関係と、$n = 2$の状態の数え方とパリティを確かめられること。], back: [#box[第41巻]#box[第4・6・7節]（パリティ、水素原子のエネルギー、水素原子の波動関数）。この巻では#box[第4・5・7・8節]で使います。])[
  #strong[(1)]　体積の要素$4 pi r^2 dif r$を使うと
  $ chevron.l 1 / r chevron.r = integral_0^infinity 1 / r ee^(-2 r slash a_0) / (pi a_0^3) 4 pi r^2 dif r = 4 / a_0^3 integral_0^infinity r ee^(-2 r slash a_0) dif r = 4 / a_0^3 a_0^2 / 4 = 1 / a_0 $
  です。

  #strong[(2)]　$chevron.l V chevron.r = -e^2 slash (4 pi epsilon_0) chevron.l 1 slash r chevron.r = -e^2 slash (4 pi epsilon_0 a_0) = -2 E_"R"$です。エネルギーが$-E_"R"$なので、$chevron.l T chevron.r = -E_"R" - (-2 E_"R") = E_"R"$です。

  #strong[(3)]　4~つです。$l = 0$（$m = 0$）の2sが1~つ、$l = 1$（$m = -1, 0, 1$）の2pが3~つです。$Y_(l m)$は$bold(r) -> -bold(r)$で$(-1)^l$~倍なので、パリティは2sが$+$、2pが$-$です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [角運動量の合成の規則と$hat(bold(L)) dot hat(bold(S))$の値、スピンの準位の磁場による分かれ幅を求められること。], back: [#box[第42巻]#box[第1・5節]（ボーア磁子、g因子、角運動量の合成）。この巻では#box[第5・6節]で使います。])[
  #strong[(1)]　$j = 3 slash 2$（状態は4~つ）と$j = 1 slash 2$（2~つ）です。合わせて6~つで、$3 times 2 = 6$と合います。

  #strong[(2)]　$hat(L)^2 = 2 ℏ^2$、$hat(S)^2 = (3 slash 4) ℏ^2$です。
  $ j = 3 / 2 : 1 / 2 (15 / 4 - 2 - 3 / 4) ℏ^2 = 1 / 2 ℏ^2, quad j = 1 / 2 : 1 / 2 (3 / 4 - 2 - 3 / 4) ℏ^2 = -ℏ^2 $
  です。

  #strong[(3)]　磁場の中のエネルギーは$-bold(mu) dot bold(B) = g mu_"B" B m_s$（$m_s = plus.minus 1 slash 2$）なので、2~つの準位の差は$g mu_"B" B = 2 times 5.79 times 10^(-5) times 1.0 "eV" approx 1.16 times 10^(-4)$~eVです。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [作用変数から周期を出し、動く慣性系で見える磁場と、ラグランジュの未定乗数法での条件つきの極値を求められること。], back: [#box[第14巻]#box[第8節]（作用変数）、#box[第31巻]#box[第5節]（電場と磁場の変換）、#box[第12巻]#box[第8節]（ラグランジュの未定乗数法）。この巻では#box[第5・7・10・11節]で使います。])[
  #strong[(1)]　軌道は、$x$の半径$sqrt(2 E slash (m omega^2))$、$p$の半径$sqrt(2 m E)$の楕円なので
  $ J = pi sqrt((2 E) / (m omega^2)) sqrt(2 m E) = (2 pi E) / omega $
  です。$upright(d) J slash upright(d) E = 2 pi slash omega$は、単振動の周期です。

  #strong[(2)]　速度$bold(V)$で動く慣性系では、$V << c$なら$bold(B)' approx bold(B) - bold(V) times bold(E) slash c^2$に見えます。$bold(B) = 0$、$bold(V) = V bold(e)_x$、$bold(E) = cal(E) bold(e)_y$なので
  $ bold(B)' = -(V cal(E)) / c^2 bold(e)_x times bold(e)_y = -(V cal(E)) / c^2 bold(e)_z $
  で、$-z$の向きに大きさ$V cal(E) slash c^2$の磁場が見えます。

  #strong[(3)]　$nabla (x + 2 y) = lambda nabla (x^2 + y^2)$から$1 = 2 lambda x$、$2 = 2 lambda y$で、$y = 2 x$です。$x^2 + 4 x^2 = 1$から、大きいほうは$x = 1 slash sqrt(5)$、$y = 2 slash sqrt(5)$で、いちばん大きな値は
  $ x + 2 y = 1 / sqrt(5) + 4 / sqrt(5) = sqrt(5) approx 2.24 $
  です。
]
]
