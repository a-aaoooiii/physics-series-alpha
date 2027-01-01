#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [スネルの法則で屈折角を求め、角そのものは屈折率の比に比例しないことを確かめること。フレネルの式で、斜めに当たる光の反射率と透過率を計算し、エネルギーの保存を確かめること。自然光の反射率を、s と p の平均として求めること。], back: [第1節ステップ4（スネルの法則）・よくある誤解（角は比例しない）、第2節ステップ4〜6（フレネルの式、反射率と透過率）、#study-ref("read-5")[解説例「ガラスに $45 degree$ で当たる光」]。])[
  #strong[(1)]　$sin theta_2 = sin 60 degree \/ 1.50 = 0.866 \/ 1.50 approx 0.577$ なので、$theta_2 approx 35.3 degree$ です。これは、入射角を 1.50 で割った $40.0 degree$ より $4.7 degree$ 小さく、角の比は屈折率の比になりません（屈折率の比になるのは $sin theta$ の比です）。

  #strong[(2)]　$cos theta_1 = 0.500$、$cos theta_2 = sqrt(1 - 0.577^2) approx 0.816$ です。
  $ r_"s" = (0.500 - 1.50 times 0.816) / (0.500 + 1.50 times 0.816) approx (-0.724) / 1.724 approx -0.420, quad R_"s" approx 0.177 $
  $ r_"p" = (1.50 times 0.500 - 0.816) / (1.50 times 0.500 + 0.816) approx (-0.066) / 1.566 approx -0.042, quad R_"p" approx 0.0018 $
  です。入射角がブルースター角 $56.3 degree$ より大きいので、$r_"p"$ は負です。

  #strong[(3)]　$E_y$ がつながる条件 $E_1 + E'_1 = E_2$ から、$t_"s" = 1 + r_"s" approx 0.580$ なので
  $ T_"s" = (1.50 times 0.816) / 0.500 times 0.580^2 approx 2.449 times 0.336 approx 0.823 $
  で、$R_"s" + T_"s" approx 0.177 + 0.823 = 1.000$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　自然光は s と p を同じ強さで含むので、反射率は $(0.177 + 0.0018) \/ 2 approx 0.089$ です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [臨界角から全反射の条件を求めること。境目の上で位相がそろうことから、エバネッセント波の山の間隔としみこむ深さを計算すること。全反射での反射の振幅の比が大きさ1の複素数になり、位相のずれが偏光で違うことを確かめること。], back: [第1節ステップ2（境目の上で位相がそろう）、第3節ステップ3〜5（臨界角、エバネッセント波、すべてが反射する）、#study-ref("read-8")[解説例「プリズムと光ファイバー」]、第2巻第6・7節（複素数の極形式と偏角）。])[
  #strong[(1)]　全反射が起こるのは、入射角 $45 degree$ が臨界角より大きいときです。
  $ sin theta_"c" = 1 / n < sin 45 degree = 1 / sqrt(2) $
  から、$n > sqrt(2) approx 1.41$ です（$n = sqrt(2)$ では、臨界角がちょうど $45 degree$ です）。

  #strong[(2)]　境目の上で位相がそろうので、境目にそった波数は入射波と同じで、山の間隔は
  $ lambda_0 / (n sin 45 degree) = 500 / (1.50 times 0.7071) approx 471 "nm" $
  です。空気の中を進む平面波なら、この間隔は真空の中の波長より短くなれないので、この場は境目から離れると減ります。

  減り方の定数は $kappa = k_0 sqrt(1.50^2 times 0.500 - 1) = k_0 sqrt(0.125) approx 0.354 k_0$ なので
  $ 1 / kappa = lambda_0 / (2 pi times 0.354) approx 500 / 2.22 approx 225 "nm" $
  です。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$n cos 45 degree = 1.50 \/ sqrt(2)$、$kappa \/ k_0 = 0.50 \/ sqrt(2)$ です（$sqrt(0.125) = 0.50 \/ sqrt(2)$）。第3節ステップ5 の式に入れて、分子と分母に $2 sqrt(2)$ をかけると
  $ r_"s" = (3 - ii) / (3 + ii), quad r_"p" = (2 - 1.5 ii) / (2 + 1.5 ii) = (4 - 3 ii) / (4 + 3 ii) $
  です。どちらも大きさは1です。$a$、$b$ が正の実数なら、$a - ii b$ の偏角は $-arctan(b \/ a)$、$a + ii b$ の偏角は $arctan(b \/ a)$ なので、割った $(a - ii b) \/ (a + ii b)$ の偏角は $-2 arctan(b \/ a)$ です。位相のずれは
  $ "s 偏光" quad -2 arctan 1 / 3 approx -36.9 degree, quad "p 偏光" quad -2 arctan 3 / 4 approx -73.7 degree $
  で、差は約 $36.9 degree$ です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ブルースター角で反射光が s 偏光だけになることを使い、反射光の強さと、通りぬけた光の偏光の割合を求めること。], back: [第3節ステップ1・2（ブルースター角、反射光は偏光する）、第2節ステップ6（反射率と透過率）・確認問題2.3（$r_"s"$ を角で表す形）、第23巻第3節（自然光）。])[
  #strong[(1)]　$tan theta_"B" = 1.73$ から $theta_"B" approx 60.0 degree$ です。反射光は s 偏光だけで、電場は入射面に垂直（ガラス板の面に平行）に振動します。

  #strong[(2)]　屈折角は $90 degree - 60.0 degree = 30.0 degree$ なので、確認問題2.3 の形から
  $ R_"s" = (sin(60.0 degree - 30.0 degree) / (sin 90 degree))^2 = 0.500^2 = 0.250 $
  です。自然光の半分が s 偏光なので、反射光は入射光の $0.250 \/ 2 = 0.125$、約 12.5% です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　p 偏光は反射しないので $T_"p" = 1$、s 偏光は $T_"s" = 1 - 0.250 = 0.750$ です。入射光の s と p は同じ強さなので、通りぬけた光の p と s の強度の比は $1 : 0.750$ です。p 偏光が少し多い光になります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [くさび形の空気の層での薄膜干渉の条件から、縞の間隔と厚さを結びつけること。光の波の列の長さから、白い光で縞が見える範囲を説明すること。], back: [第4節ステップ2・4・5（光の波の列、反射の向き、薄膜干渉）、確認問題4.3。])[
  #strong[(1)]　接点は暗くなります。上の板の下の面（ガラスから空気へ）での反射は、屈折率が小さくなるので向きが変わりません。下の板の上の面（空気からガラスへ）での反射は、向きが逆になります。接点では空気の層の厚さが0で、往復の道のりの差がないので、位相の差は $pi$ だけです。このため、2つの反射光は打ち消し合います。

  #strong[(2)]　接点から距離 $x$ のところの空気の層の厚さは、針金の直径を $D$ として $t = D x \/ L$ です。暗くなるのは $2 t = m lambda$ のときなので、暗い縞は $x_m = m lambda L \/ (2 D)$ に並び、間隔は $Delta x = lambda L \/ (2 D)$ です。
  $ D = (lambda L) / (2 Delta x) = (589 times 10^(-9) times 0.10) / (2 times 0.50 times 10^(-3)) approx 5.9 times 10^(-5) "m" $
  で、約 $59$~μm です。

  #strong[(3)]　水（1.33）はガラスより屈折率が小さいので、反射の向きは空気のときと同じです。往復の道のりの差が $2 n t$ になるので、間隔は
  $ (lambda L) / (2 n D) = 0.50 / 1.33 approx 0.38 "mm" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　干渉が見えるのは、往復の道のりの差 $2 t$ が、波の列の長さ（約 1 μm）より短いところだけです。$t < 0.5$~μm と $t = D x \/ L$ から
  $ x < (0.5 times 10^(-6) times 0.10) / (5.9 times 10^(-5)) approx 0.85 times 10^(-3) "m" $
  で、縞の間隔（約 0.5 mm）の2本ぶんほどです。それより先では、別の波の列どうしが重なり、平均すると明るさがそろってしまいます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [すき間の形がガウス関数のとき、遠くの振幅もガウス関数になることをフーリエ変換で示し、広がりの角を見積もること。スリットとの違い（暗い向きがないこと）を説明すること。2つ並べたときの縞を求めること。], back: [第5節ステップ3〜5（フラウンホーファー回折、1つと2つのスリット）、第4節ステップ3、第10巻第7節（ガウス関数のフーリエ変換、幅の反比例関係）。])[
  #strong[(1)]　振幅は $tilde(A)(k sin theta)$ に比例します。ガウス関数のフーリエ変換は
  $ integral_(-infinity)^infinity ee^(-x^2 \/ (2 w^2)) ee^(-ii k_x x) dif x = sqrt(2 pi) w ee^(-k_x^2 w^2 \/ 2) $
  なので、振幅は $ee^(-k^2 w^2 sin^2 theta \/ 2)$ に比例します。

  #strong[(2)]　強度は $ee^(-k^2 w^2 sin^2 theta)$ に比例し、$k w sin theta = 1$ で $1 \/ ee$ になります。角が小さいとき
  $ theta_ee approx 1 / (k w) = lambda / (2 pi w) $
  です。

  #strong[(3)]　$theta_ee = 633 times 10^(-9) \/ (2 pi times 0.50 times 10^(-3)) approx 2.0 times 10^(-4)$~rad です。1 km 先では、中心から両側に $1000 times 2.0 times 10^(-4) = 0.20$~m なので、幅は約 $0.40$~m です。

  #strong[(4)]　ガウス関数は、どの角でも0にならずになめらかに減るので、強度が0になる暗い向きも、まわりの弱い明るい帯もありません。スリットの $(sin beta \/ beta)^2$ には、暗い向きと弱い明るい帯がありました。この違いは、ガウス関数のフーリエ変換が再びガウス関数になることから分かります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(5)]　すき間の振幅は $A(x - d \/ 2) + A(x + d \/ 2)$ で、ずらす性質から、そのフーリエ変換は $2 cos(k_x d \/ 2) tilde(A)(k_x)$ です。強度は、1本の強度に $4 cos^2 (pi d sin theta \/ lambda)$ をかけたもので、間隔 $d$ の2つの波源の干渉の縞がかかった形です（第5節ステップ5 と同じ）。干渉の因子が最大になる角の間隔は $lambda \/ d approx 1.3 times 10^(-4)$~rad なので、1 km 先では約 0.13 m です。(3) の幅 0.40 m の中に、明るい縞が3本ほど見えます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [回折格子の明るい線の向きを求め、別の波長の別の次数の線と重ならないかを確かめること。円い穴で見分けられる角をレイリーの条件で求め、格子の分解能から見分けられる波長の差を求めること。], back: [第6節ステップ2〜5（主な明るい線、波長ごとに違う向き、近い2つの波長を見分ける、レイリーの条件）、#study-ref("read-14")[解説例「ナトリウムの2本の黄色い線」]、#study-ref("read-15")[解説例「目と望遠鏡」]。])[
  #strong[(1)]　$d = 1 \/ 600$~mm $approx 1.667$~μm です。$sin theta = lambda \/ d$ から、656.3 nm では $sin theta approx 0.394$、$theta approx 23.2 degree$、486.1 nm では $sin theta approx 0.292$、$theta approx 17.0 degree$ です。

  #strong[(2)]　$alpha_"min" = 1.22 lambda \/ D = 1.22 times 656.3 times 10^(-9) \/ 0.020 approx 4.0 times 10^(-5)$~rad（約 8 秒）です（レイリーの条件）。

  #strong[(3)]　外側にあります。486.1 nm の2次の線は $sin theta = 2 times 0.292 approx 0.583$ で $theta approx 35.7 degree$ になり、656.3 nm の1次の線（$23.2 degree$）より角が大きくなります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　光が当たる本数は $N = 600 times 20 = 12000$ です。1次の分解能は $N$ なので、見分けられる最も小さい波長の差は $Delta lambda = 656.3 \/ 12000 approx 0.055$~nm です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [表皮の深さから、電磁波をさえぎるのに必要な厚さを求め、振動数による違いを説明すること。金属の表面の電場が、インピーダンスの比で小さくなることと、熱になるエネルギーを見積もること。], back: [第7節ステップ3〜5（表皮の深さ、磁場と電場の比、金属はよく反射する）、#study-ref("read-16")[解説例「銅の表皮の深さ」]、第2節ステップ2（垂直に当たる光の透過）。])[
  #strong[(1)]　1 MHz では
  $ delta = sqrt(2 / (mu_0 sigma omega)) = sqrt(2 / (4 pi times 10^(-7) times 6.0 times 10^7 times 2 pi times 10^6)) approx 6.5 times 10^(-5) "m" $
  で、約 65 μm です。$ee^(-t \/ delta) = 1 \/ 100$ から
  $ t = delta ln 100 approx 4.6 delta approx 0.30 "mm" $
  です。

  #strong[(2)]　50 Hz では $delta = 65 "μm" times sqrt(10^6 \/ 50) approx 9.2$~mm なので、$4.6 delta approx 4.2$~cm も必要です。表皮の深さは $1 \/ sqrt(omega)$ に比例し、振動数が低いほど、場は導体の奥まで入ります。ゆっくり変わる磁場を金属の板でさえぎるには、とても厚い板が要ります（実際には、透磁率の大きい鉄などを使います）。

  #strong[(3)]　表面の電場は、入射波と反射波の和で、$(1 + r) = 2 Z \/ (Z + Z_0)$ 倍です（第2節ステップ2 の $E_2 \/ E_1$）。$abs(Z) = sqrt(mu_0 omega \/ sigma)$ は、2.45 GHz で
  $ abs(Z) = sqrt((4 pi times 10^(-7) times 2 pi times 2.45 times 10^9) / (6.0 times 10^7)) approx 0.018 thin Omega $
  で、$Z_0$ よりずっと小さいので、$abs(1 + r) approx 2 abs(Z) \/ Z_0 approx 2 times 0.018 \/ 377 approx 9.5 times 10^(-5)$ 倍です。金属の表面では、電場はほとんど0です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　第7節ステップ5 から、熱になる割合は $1 - R approx 4 op("Re") Z \/ Z_0$ です。$Z = (1 - ii) mu_0 omega delta \/ 2$ の実部は $abs(Z) \/ sqrt(2) approx 0.0127 thin Omega$ なので、$1 - R approx 4 times 0.0127 \/ 377 approx 1.35 times 10^(-4)$ です。1~m²あたり $1.35 times 10^(-4) times 1.0 times 10^3$~W、つまり約0.135~W
  が熱になります。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [導波管の分散関係から群速度とパルスの遅れを求め、斜めに往復する平面波の角と結びつけること。中を誘電体で満たしたときの遮断振動数を求めること。], back: [第8節ステップ2・3・5・6（いちばん簡単な波、遮断振動数、2つの平面波、群速度と位相速度）、#study-ref("read-18")[解説例「X バンドの導波管」]。])[
  #strong[(1)]　$omega \/ c = 2 pi times 9.0 times 10^9 \/ (3.00 times 10^8) approx 188.5$~rad/m、$pi \/ a approx 137.4$~rad/m なので
  $ k_z = sqrt(188.5^2 - 137.4^2) approx 129 "rad/m" $
  $ v_"g" = (c^2 k_z) / omega = c times 129 / 188.5 approx 0.684 c approx 2.05 times 10^8 "m/s" $
  です。

  #strong[(2)]　通りぬける時間は
  $ 10 / (2.05 times 10^8) approx 4.87 times 10^(-8) "s" $
  で、約 49 ns です。真空の中では約 33 ns なので、約 15 ns 遅れます。

  #strong[(3)]　$cos theta = c k_z \/ omega approx 0.684$ なので、$theta approx 46.8 degree$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　管の中の光の速さが $c \/ n$ になるので、$f_"c" = (c \/ n) \/ (2 a) = 6.56 \/ 1.5 approx 4.37$~GHz です。誘電体で満たすと、同じ太さの管で、より低い振動数まで送れます。
  ]
]
