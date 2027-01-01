#import "/template/physics.typ": *

#ans-chapter([第5節　定在波と境界条件])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [両端を固定した弦の基準振動の波長と振動数を、張力と線密度から求めること。基本振動の振動数が張力の平方根に比例することを使うこと。])[
  #strong[(1)]　波の速さは $v = sqrt(100 \/ (2.5 times 10^(-3))) "m/s" = sqrt(4.0 times 10^4) "m/s" = 200 "m/s"$ です。基準振動の波長と振動数は、$lambda_n = 2 L \/ n$、$f_n = n v \/ (2 L)$ なので
  $ lambda_1 = 1.0 "m", f_1 = 200 "Hz"; quad lambda_2 = 0.50 "m", f_2 = 400 "Hz"; quad lambda_3 approx 0.33 "m", f_3 = 600 "Hz" $
  です。

  #strong[(2)]　波の速さを $v = 2 L f_1 = 2 times 0.50 times 220 "m/s" = 220 "m/s"$ にすると、基本振動は 220~Hz になります。張力は
  $ S = rho v^2 = 2.5 times 10^(-3) times 220^2 "N" = 121 "N" $
  です（$f_1$ が1.1倍なので、張力は $1.1^2 = 1.21$ 倍です）。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [定在波の式から節と腹を読み、2つの進行波の和に分けること。])[
  #strong[(1)]　節は $sin(5.0 x) = 0$ の点で、$5.0 x = m pi$（$m$ は整数）です。$0 <= x <= 1.5$ では $x = 0$、$pi \/ 5 approx 0.63$~m、$2 pi \/ 5 approx 1.26$~m です。腹は $|sin(5.0 x)| = 1$ の点で、$5.0 x = pi \/ 2 + m pi$ から、$x = pi \/ 10 approx 0.31$~m と $3 pi \/ 10 approx 0.94$~m です（次の $pi \/ 2 approx 1.57$~m は範囲の外）。

  #strong[(2)]　$sin A cos B = (1 \/ 2)[sin(A - B) + sin(A + B)]$ から
  $ u = 0.0050 sin(5.0 x - 300 t) + 0.0050 sin(5.0 x + 300 t) $
  です。右へ進む波と左へ進む波の和で、どちらも振幅は 0.0050~m です。波の速さは、$omega \/ k = 300 \/ 5.0 = 60$~m/s です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [固定端と自由端の弦の基準振動を求め、節の位置を読むこと。])[
  #strong[(1)]　$f_n = (2 n - 1) v \/ (4 L) = (2 n - 1) times 100 \/ 4.0$~Hz なので、25~Hz、75~Hz、125~Hz です。

  #strong[(2)]　$n = 2$ では $k = 1.5 pi \/ L = 1.5 pi$~rad/m で、形は $sin(1.5 pi x)$ です。節は $1.5 pi x = m pi$ の点なので、$0 <= x <= 1.0$~m では $x = 0$ と $x = 2 \/ 3 approx 0.67$~m です。右端 $x = 1.0$~m は、$sin(1.5 pi) = -1$ で腹になっています（自由端は腹）。
]
]

#block(breakable:false)[
#answer("s5.4", [5.4], aim: [おもりの列の基準振動の角振動数を、弦の値と比べること。波長が間隔の数倍しかない基準振動で、違いが大きいことを数で見ること。])[
  #strong[(1)]　$theta_j = k_j a = j pi \/ 5$ で、おもりの列の角振動数は $2 Omega sin(theta_j \/ 2)$、弦の角振動数は $v k_j = Omega theta_j$ なので、比は
  $ (2 sin(theta_j \/ 2)) / theta_j = (sin(theta_j \/ 2)) / (theta_j \/ 2) $
  です。$j = 1$ では $sin(pi \/ 10) \/ (pi \/ 10) approx 0.309 \/ 0.314 approx 0.98$ です。

  #strong[(2)]　$j = 4$ では $sin(2 pi \/ 5) \/ (2 pi \/ 5) approx 0.951 \/ 1.257 approx 0.76$ です。$j = 4$ の基準振動は、波長 $2 L \/ 4 = 2.5 a$ と、間隔の数倍しかないので、おもりの列は弦と大きく違います。
]
]
