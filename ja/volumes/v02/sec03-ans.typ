#import "/template/physics.typ": *

#ans-chapter([第3節　三角関数の微分])

#answer("s3.1", [3.1], aim: [三角関数の導関数を、合成関数の微分・積の微分と組み合わせて使うこと。中の関数の導関数をかけ忘れないこと。])[
  #strong[(1)]　中の関数 $3 x$ の導関数は3なので、$(sin 3 x)' = 3 cos 3 x$ です。

  #strong[(2)]　$u = cos x$、$y = u^2$ と見て、$(cos^2 x)' = 2 cos x dot (- sin x) = -2 sin x cos x$ です。

  #strong[(3)]　積の微分から、$(x sin x)' = sin x + x cos x$ です。

  #strong[(4)]　中の関数 $x \/ 2$ の導関数は $1 \/ 2$ なので、$(tan (x \/ 2))' = 1 \/ (2 cos^2 (x \/ 2))$ です。

  #strong[(5)]　中の関数 $omega t + b$ を $t$ で微分すると $omega$ なので
  $ (dif) / (dif t) sin (omega t + b) = omega cos (omega t + b) $
  です。
]

#pagebreak(weak:true)
#answer("s3.2", [3.2], aim: [ステップ1の面積の比較を、自分の手でもう1回たどること。角を度で測ると極限が $pi \/ 180$ になり、それが微分の余分な係数になることを確かめること。$(cos x)'$ を別の道筋で導き、影の速度と加速度を計算すること。])[
  #strong[(1)]　おうぎ形 OAP の面積は、円の面積 $pi$ に、角の割合 $theta \/ 360$ をかけた $pi theta \/ 360$ です。三角形 OAP と OAT の面積は $(1 \/ 2) sin (theta degree)$ と $(1 \/ 2) tan (theta degree)$ なので
  $ 1 / 2 sin (theta degree) <= (pi theta) / 360 <= 1 / 2 tan (theta degree) $
  です。各辺を $(1 \/ 2) sin (theta degree)$ で割って逆数をとると
  $ cos (theta degree) <= (sin (theta degree)) / (pi theta \/ 180) <= 1 $
  です。$theta -> 0$ で $cos (theta degree) -> 1$ なので、$sin (theta degree) \/ (pi theta \/ 180) -> 1$、つまり $sin (theta degree) \/ theta -> pi \/ 180$ です。第3節の「よくある誤解」で見た係数 $pi \/ 180$ は、ここから出ています。

  #strong[(2)]　合成関数の微分（中の関数 $x + pi \/ 2$ の導関数は1）から
  $ (cos x)' = (sin (x + pi / 2))' = cos (x + pi / 2) $
  です。加法定理から
  $ cos (x + pi / 2) = cos x cos (pi / 2) - sin x sin (pi / 2) = - sin x $
  なので、$(cos x)' = - sin x$ です。

  #strong[(3)]　合成関数の微分（中の関数 $2 t$ の導関数は2）から、速度は $v = upright(d) x \/ upright(d) t = -6 sin 2 t$（m/s）、加速度は $a = upright(d) v \/ upright(d) t = -12 cos 2 t$（m/s²）です。$x = 3 cos 2 t$ なので、$a = -4 x$ です。
]

#pagebreak(weak:true)
#answer("s3.3", [3.3], aim: [逆三角関数の値を、範囲をしぼった定義から読むこと。導関数と積分の公式を、中の関数の係数に注意して使うこと。])[
  #strong[(1)]　$sin x = -1 \/ 2$ で $-pi \/ 2 <= x <= pi \/ 2$ の $x$ は $- pi \/ 6$ なので、$arcsin (-1 \/ 2) = - pi \/ 6$ です。同じように、$arctan sqrt(3) = pi \/ 3$、$arccos 0 = pi \/ 2$（$0 <= x <= pi$ で $cos x = 0$ の $x$）です。

  #strong[(2)]　合成関数の微分から
  $ (arctan 2 x)' = 1 / (1 + (2 x)^2) dot 2 = 2 / (1 + 4 x^2), quad (arcsin x / 2)' = 1 / sqrt(1 - x^2 \/ 4) dot 1 / 2 = 1 / sqrt(4 - x^2) $
  です。2つ目では、$2 sqrt(1 - x^2 \/ 4) = sqrt(4 (1 - x^2 \/ 4)) = sqrt(4 - x^2)$ としました。

  #strong[(3)]　1つ目は $[arcsin x]_0^(1 \/ 2) = pi \/ 6 - 0 = pi \/ 6$ です。2つ目は、$a = 2$ として
  $ integral_0^2 1 / (4 + x^2) dif x = [1 / 2 arctan x / 2]_0^2 = 1 / 2 (arctan 1 - arctan 0) = 1 / 2 dot pi / 4 = pi / 8 $
  です。
]

#answer("s3.4", [3.4], aim: [逆三角関数を使って、ばねにつながれた物体が進む時間を計算すること。折り返し点に近づくと遅くなるので、同じ距離でも時間が長くかかることを読み取ること。])[
  #strong[(1)]　$omega = sqrt(50 \/ 0.5) = sqrt(100) = 10$~rad/s です。周期は $2 pi \/ omega = 2 pi \/ 10 approx 0.63$~s です。

  #strong[(2)]　$A = 0.1$~m なので、$x = 0$ から $x$ までの時間は $t = (1 \/ omega) arcsin (x \/ A)$ です。
  $ t(0.05) = 1 / 10 arcsin 1 / 2 = pi / 60 approx 0.052 "s", quad t(0.1) = 1 / 10 arcsin 1 = pi / 20 approx 0.157 "s" $
  なので（$t(0.1)$ は、$x$ を 0.1 m に近づけたときの値です）、$x = 0.05$~m から 0.1 m までは $pi \/ 20 - pi \/ 60 = pi \/ 30 approx 0.105$~s です。

  同じ 0.05 m でも、後半は前半の2倍の時間がかかります。物体は、折り返し点 $x = 0.1$~m に近づくほど遅くなる（速さ $omega sqrt(A^2 - x^2)$ が0に近づく）からです。
]
