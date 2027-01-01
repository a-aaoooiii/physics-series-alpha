#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [物質の境目で、どの場の成分がつながるかを言えること。接線成分と法線成分に分けて、境目の向こうの電場を求めること。], back: [第22巻第4・8節（電場の境界条件、磁場の境界条件）。この巻では第1〜3節（反射と屈折、フレネルの式）と第8節（導波管の壁の条件）で使います。])[
  #strong[(1)]　自由な電荷も電流もない境目では、$bold(E)$ の接線成分、$bold(H)$ の接線成分、$bold(D)$ の法線成分、$bold(B)$ の法線成分がつながります。この問題では両側で $mu_upright(r)=1$ なので、$bold(B)$ と $bold(H)$ は全成分がつながります。

  #strong[(2)]　接線成分 $E_x = 3$~V/m、$E_y = 0$ はそのままです。法線成分は $bold(D)$ がつながるので、$2 epsilon_0 times 4 = 4 epsilon_0 E_z$ から $E_z = 2$~V/m です。$z>0$ 側の電場は $(3, 0, 2)$~V/m です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [波数ベクトルから波長と向きを読むこと。物質の中の平面電磁波の磁場を、屈折率を入れた関係から求めること。], back: [第11巻第10節（平面波と波数ベクトル）、第23巻第2・5節（平面電磁波、誘電体中の電磁波）。この巻では第1・2節で使います。])[
  #strong[(1)]　$abs(bold(k)) = sqrt(3.0^2 + 4.0^2) times 10^6 = 5.0 times 10^6$~rad/m なので、波長は
  $ (2 pi) / (5.0 times 10^6) approx 1.26 times 10^(-6) "m" $
  です。$z$ 軸となす角 $alpha$ は $cos alpha = 4.0 \/ 5.0 = 0.80$ から $alpha approx 36.9 degree$ です。

  #strong[(2)]　$bold(B) = (n \/ c) hat(bold(k)) times bold(E)$、$bold(e)_z times bold(e)_x = bold(e)_y$ なので
  $ bold(B) = (1.5 E_0) / c cos(k z - omega t) bold(e)_y $
  です。物質の中の波数は真空の中の $n$ 倍なので
  $ k = n (2 pi) / lambda_0 = 1.5 times (2 pi) / (600 times 10^(-9)) approx 1.57 times 10^7 "rad/m" $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [波のインピーダンスから反射率と透過率を求めること。両端を止めた弦の定在波の形と波長を言えること。], back: [第11巻第5・8節（定在波と境界条件、反射と透過、波のインピーダンス）。この巻では第2節（フレネルの式）と第8節（導波管）で使います。])[
  #strong[(1)]　$Z_2 = 3 Z_1$ を入れると
  $ R = ((Z_1 - 3 Z_1) / (Z_1 + 3 Z_1))^2 = (-2 / 4)^2 = 0.25, quad T = (4 Z_1 times 3 Z_1) / (4 Z_1)^2 = 12 / 16 = 0.75 $
  で、$R + T = 1$ です。

  #strong[(2)]　形は $sin(m pi x \/ L)$（$m = 1, 2, dots$）で、波長は $2 pi \/ (m pi \/ L) = 2 L \/ m$ です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [四角い山のフーリエ変換を計算し、0になる波数を読むこと。ずらす性質を使って、2つの山のフーリエ変換を求めること。], back: [第10巻第5・6節（フーリエ変換、四角い山の例、フーリエ変換の性質）。この巻では第5・6節（回折と回折格子）で使います。])[
  #strong[(1)]　$k != 0$ では
  $ tilde(f)(k) = integral_(-a)^a ee^(-ii k x) dif x = (ee^(-ii k a) - ee^(ii k a)) / (-ii k) = (2 sin k a) / k $
  で、$k = 0$ では $2 a$ です。0になるのは $sin k a = 0$、$k != 0$ のとき、つまり $k = m pi \/ a$（$m = plus.minus 1, plus.minus 2, dots$）です。

  #strong[(2)]　ずらす性質から、$f(x - x_0)$ の変換は $ee^(-ii k x_0) tilde(f)(k)$、$f(x + x_0)$ の変換は $ee^(ii k x_0) tilde(f)(k)$ です。足すと
  $ (ee^(-ii k x_0) + ee^(ii k x_0)) tilde(f)(k) = 2 cos(k x_0) tilde(f)(k) $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [複素数の平方根を極形式で求めること。複素表示から、2つの振動の積の時間平均を求めること。], back: [第2巻第7節（オイラーの公式、極形式）、第3巻第10節（複素表示の時間平均）。この巻では第3・4節（エバネッセント波、干渉）と第7節（表皮効果）で使います。])[
  #strong[(1)]　$ii = ee^(ii pi \/ 2)$ なので、2乗して $ii$ になるのは、偏角が $pi \/ 4$ と $5 pi \/ 4$ の、大きさ1の複素数
  $ ee^(ii pi \/ 4), quad ee^(ii 5 pi \/ 4) = -ee^(ii pi \/ 4) $
  です。$ee^(ii pi \/ 4) = cos 45 degree + ii sin 45 degree$ なので
  $ plus.minus (1 + ii) / sqrt(2) $
  です。$((1 + ii) \/ sqrt(2))^2 = (1 + 2 ii - 1) \/ 2 = ii$ で確かめられます。

  #strong[(2)]　$chevron.l x y chevron.r = (1 \/ 2) op("Re")[A overline(B)]$ です。$A = 1$、$B = ii$ では $overline(B) = -ii$ なので、$(1 \/ 2) op("Re")[-ii] = 0$ です（$x = cos omega t$、$y = sin omega t$ で、積の平均は0です）。
]
]
