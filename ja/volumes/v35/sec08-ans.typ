#import "/template/physics.typ": *

#ans-chapter([第8節　2~準位系と負の温度])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [2~準位系の状態数とエントロピーを数え、エネルギーの真ん中について対称になることを確かめること。])[
  #strong[(1)]　$W = binom(4, n)$で、$n = 0, 1, 2, 3, 4$（$E = n epsilon$）では
  $ W = 1, quad 4, quad 6, quad 4, quad 1 $
  です。エントロピーは$S slash k_"B" = ln W$なので、$0$、$ln 4 approx 1.39$、$ln 6 approx 1.79$、$1.39$、$0$です。

  #strong[(2)]　$E = 0$と$4 epsilon$、$E = epsilon$と$3 epsilon$です。上にいる$n$~個を選ぶことと、下にいる$N - n$~個を選ぶことは同じなので、$binom(N, n) = binom(N, N - n)$です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [温度から上の準位にいる割合を求め、割合から温度を逆に求めて、半分を超えると温度が負になることを確かめること。])[
  #strong[(1)]　$n slash N = 1 slash (ee^(epsilon slash (k_"B" T)) + 1)$に入れると、$k_"B" T = epsilon$では$1 slash (ee + 1) approx 0.269$、$k_"B" T = 2 epsilon$では$1 slash (ee^(0.5) + 1) approx 0.378$です。温度を2~倍にしても、$1 slash 2$には届きません。

  #strong[(2)]　$epsilon slash (k_"B" T) = ln ((N - n) slash n)$です。$n slash N = 0.25$では$ln (0.75 slash 0.25) = ln 3$なので
  $ T = epsilon / (k_"B" ln 3) approx 0.910 epsilon / k_"B" $
  です。$n slash N = 0.75$では$ln (0.25 slash 0.75) = -ln 3$なので、$T approx -0.910 epsilon slash k_"B"$で、負の温度です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [双曲線関数で書いた熱容量の式に数を入れ、高温での近似を求められること。], back: [第2巻第4・7節のテイラー展開と双曲線関数])[
  #strong[(1)]　$k_"B" T = epsilon$では$beta epsilon slash 2 = 0.5$、$cosh 0.5 approx 1.128$なので
  $ C / (N k_"B") = 0.5^2 / 1.128^2 approx 0.197 $
  です。$k_"B" T = 2 epsilon$では$beta epsilon slash 2 = 0.25$、$cosh 0.25 approx 1.031$なので、$0.25^2 slash 1.031^2 approx 0.059$です。

  #strong[(2)]　$beta epsilon << 1$では、$cosh (beta epsilon slash 2) approx 1 + (beta epsilon)^2 slash 8 approx 1$なので
  $ C approx N k_"B" ((beta epsilon) / 2)^2 = N k_"B" (epsilon / (2 k_"B" T))^2 $
  です。温度を2~倍にすると、熱容量は$1 slash 4$になります。
]
]
