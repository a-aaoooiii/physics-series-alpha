#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [昇降演算子の係数を使い、交換関係から$hat(L)^2$の式を導き、$l = 1 slash 2$の行列を作れること。], back: [第41巻第2・#box[3節]（角運動量の交換関係、昇降演算子、角運動量の固有値、確認問題3.3）。この巻では第1・2・5・#box[6節]で使います。])[
  #strong[(1)]　$hat(L)_- |l, m chevron.r = ℏ sqrt((l + m)(l - m + 1)) |l, m - 1 chevron.r$から
  $ hat(L)_- |1, 1 chevron.r = sqrt(2) ℏ |1, 0 chevron.r, quad hat(L)_- |1, 0 chevron.r = sqrt(2) ℏ |1, -1 chevron.r $
  です。

  #strong[(2)]　展開すると
  $ hat(L)_- hat(L)_+ = hat(L)_x^2 + hat(L)_y^2 + ii [hat(L)_x, hat(L)_y] = hat(L)_x^2 + hat(L)_y^2 - ℏ hat(L)_z $
  なので、$hat(L)^2 = hat(L)_x^2 + hat(L)_y^2 + hat(L)_z^2 = hat(L)_- hat(L)_+ + hat(L)_z^2 + ℏ hat(L)_z$です。

  #strong[(3)]　$hat(L)_z$は対角に$ℏ slash 2$、$-ℏ slash 2$が並びます。$hat(L)_+ |1 slash 2, -1 slash 2 chevron.r = ℏ |1 slash 2, 1 slash 2 chevron.r$、$hat(L)_+ |1 slash 2, 1 slash 2 chevron.r = 0$なので
  $ hat(L)_z = ℏ / 2 mat(1, 0; 0, -1), quad hat(L)_+ = ℏ mat(0, 1; 0, 0) $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [2行2列の行列の固有値と固有ベクトルを求め、エルミート行列を確かめ、行が比例する条件を行列式で言えること。], back: [第9巻第1・#box[4節]（固有値と固有ベクトル、エルミート行列）、第8巻第5節（行列式）。この巻では第2・#box[4節]で使います。])[
  #strong[(1)]　$lambda^2 - 1 = 0$から固有値は$plus.minus 1$で、固有ベクトルは$+1$が$(1, 1) slash sqrt(2)$、$-1$が$(1, -1) slash sqrt(2)$です。

  #strong[(2)]　転置して各成分の複素共役をとると、1~行目$(1, ii)$、2~行目$(-ii, 1)$で、もとと同じなのでエルミート行列です。固有値は$(1 - lambda)^2 - ii times (-ii) = (1 - lambda)^2 - 1 = 0$から、$0$と$2$です。

  #strong[(3)]　2~つの行が比例するのは、行列式$a d - b c$が0のときです。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [正規直交基底での係数から確率と期待値を求め、エネルギー固有状態の重ね合わせの時間変化と、保存量の条件を言えること。], back: [第40巻第2・3・#box[8節]（測定の公理、ディラック記法、時間発展演算子とハイゼンベルク描像）。この巻では第2〜#box[7節]で使います。])[
  #strong[(1)]　係数の絶対値を2乗すると、$a_1$が確率$1 slash 5$、$a_2$が確率$4 slash 5$で、期待値は$(a_1 + 4 a_2) slash 5$です。

  #strong[(2)]　固有状態ごとに$ee^(-ii E t slash ℏ)$がかかるので
  $ |psi(t) chevron.r = 1 / sqrt(5) (ee^(-ii E_1 t slash ℏ) |1 chevron.r + 2 ii ee^(-ii E_2 t slash ℏ) |2 chevron.r) $
  です。

  #strong[(3)]　ハイゼンベルク描像の演算子は$hat(A)_"H" (t) = hat(U)^dagger hat(A) hat(U)$（$hat(U) = ee^(-ii hat(H) t slash ℏ)$）です。$hat(A)$が$hat(H)$と交換すると、$hat(U)$とも交換するので$hat(A)_"H" (t) = hat(A)$で、期待値は時間によりません。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [円運動する電子の磁気モーメントを、向きも含めて角運動量で表し、磁場の中のエネルギーと、トルクによる歳差の角速度を求められること。], back: [第19巻第10節（磁気モーメント）、第7巻第4節（歳差運動）。この巻では第1・#box[3節]で使います。])[
  #strong[(1)]　電流は$e v slash (2 pi r)$、円の面積は$pi r^2$なので、大きさは
  $ mu = (e v) / (2 pi r) times pi r^2 = (e v r) / 2 = e / (2 m_e) L $
  です（$L = m_e v r$）。電荷が負なので、電流の向きは電子の運動と逆で、磁気モーメントは角運動量と逆を向きます。

  ベクトルで書くと$bold(mu) = -e slash (2 m_e) bold(L)$です。

  #strong[(2)]　エネルギーは$-bold(mu) dot bold(B)$なので、平行では$-mu B$、反平行では$+mu B$で、差は
  $ 2 mu B = 2 times 9.27 times 10^(-24) times 0.50 "J" = 9.27 times 10^(-24) "J" $
  です。$1.60 times 10^(-19)$~Jで割ると、約$5.79 times 10^(-5)$~eVです。

  #strong[(3)]　トルクは$bold(L)$に垂直なので、$bold(L)$は大きさを変えずに向きだけ変えます。時間$dif t$で$bold(L)$の先が動く長さは$tau dif t$なので、回る角は$tau dif t slash L$で、歳差の角速度は$Omega = tau slash L$です。

  磁場中の場合と同じく、トルクは角運動量の向きを変えます。大きさが一定でも、向きが変われば角運動量は変化します。$tau slash L$の単位は$"J" slash ("J·s")="s"^(-1)$です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [無限井戸の固有関数で確率と直交性を計算し、2~つの準位の重ね合わせの時間変化の周期を求められること。], back: [第38巻第7・#box[8節]（無限井戸、量子力学の重ね合わせと時間発展）。この巻では第4節で使います。])[
  #strong[(1)]　$|phi_1|^2$は井戸の中央について対称なので、左半分の確率は$1 slash 2$です。

  #strong[(2)]　$sin (pi x slash L) sin (2 pi x slash L) = (cos (pi x slash L) - cos (3 pi x slash L)) slash 2$なので
  $ integral_0^L phi_1 phi_2 dif x = 2 / L times 1 / 2 [L / pi sin (pi x) / L - L / (3 pi) sin (3 pi x) / L]_0^L = 0 $
  です。

  #strong[(3)]　時間とともに変わるのは、2つの波の積を含む干渉項です。2つの位相の差をとると、干渉項は角振動数$(E_2 - E_1) slash ℏ = 3 E_1 slash ℏ$で振動するので、周期は$2 pi ℏ slash (3 E_1)$です。
]
]
