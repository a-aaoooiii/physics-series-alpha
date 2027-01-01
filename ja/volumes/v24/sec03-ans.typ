#import "/template/physics.typ": *

#ans-chapter([第3節　ブルースター角と全反射])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [ブルースター角と臨界角を計算し、屈折率の大きい側から当たるときは、ブルースター角がいつも臨界角より小さいことを確かめること。])[
  #strong[(1)]　$tan theta_"B" = 1.33 \/ 1.00$ から $theta_"B" approx 53.06 degree$ です。屈折角は、スネルの法則から
  $ sin theta_2 = (sin 53.06 degree) / 1.33 approx 0.7993 / 1.33 approx 0.6010 $
  なので $theta_2 approx 36.94 degree$ で、$53.06 degree + 36.94 degree = 90.00 degree$ です（途中で角を3けたに丸めると、和が $90.1 degree$ のようにずれることがあります）。

  #strong[(2)]　臨界角のほうが大きくなります。水の中から当たるとき、ブルースター角は $tan theta = 1.00 \/ 1.33 approx 0.752$ から約 $36.9 degree$、臨界角は $sin theta_"c" = 1.00 \/ 1.33 approx 0.752$ から約 $48.8 degree$ です。$0 < theta < 90 degree$ では $tan theta > sin theta$ なので、同じ値 $n_2 \/ n_1$ になる角は、$tan$ のほうが小さく、ブルースター角はいつも臨界角より小さくなります。プールの中から見上げると、真上から $48.8 degree$ より内側の丸い範囲にだけ空が見え、その外の水面では全反射が起こります。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [端の面での屈折と、側面での全反射の条件を、1つの角でつなぐこと。])[
  #strong[(1)]　芯の中で、光が軸となす角を $beta$ とします。端の面では、法線が軸の向きなので、スネルの法則は $sin alpha = n_1 sin beta$ です。芯の側面の法線は軸に垂直なので、側面への入射角は $90 degree - beta$ です。全反射が起こるのは、この角が臨界角より大きいとき、つまり
  $ n_1 sin(90 degree - beta) > n_2, quad cos beta > n_2 / n_1 $
  のときです。$sin beta = sqrt(1 - cos^2 beta) < sqrt(1 - n_2^2 \/ n_1^2)$ なので
  $ sin alpha = n_1 sin beta < n_1 sqrt(1 - n_2^2 / n_1^2) = sqrt(n_1^2 - n_2^2) $
  です。

  #strong[(2)]　$sqrt(1.46^2 - 1.44^2) = sqrt(2.1316 - 2.0736) = sqrt(0.0580) approx 0.241$ なので、$alpha$ の上限は約 $13.9 degree$ です。上限では側面への入射角が臨界角に等しくなります。
]
]

#pagebreak(weak:true)
#answer("s3.3", [3.3], aim: [エバネッセント波の磁場を求め、境目に垂直なエネルギーの流れが時間平均で0になること（電場と磁場の位相が90度ずれること）を確かめること。])[
  #strong[(1)]　複素振幅の電場は $tilde(bold(E)) = E_0 ee^(-kappa z) ee^(ii k_x x) bold(e)_y$ です。$(k_x, 0, ii kappa) times (0, 1, 0) = (-ii kappa, 0, k_x)$ なので
  $ tilde(bold(B)) = (E_0 ee^(-kappa z) ee^(ii k_x x)) / omega (-ii kappa, thin 0, thin k_x) $
  です。

  #strong[(2)]　$bold(S) = bold(E) times bold(H)$ の成分は、$bold(E)$ が $y$ 成分だけなので $S_z = -E_y H_x$、$S_x = E_y H_z$ です。複素表示の時間平均から
  $ chevron.l S_z chevron.r = -1 / 2 op("Re")[tilde(E)_y overline(tilde(H)_x)] = -1 / 2 op("Re")[(ii kappa E_0^2 ee^(-2 kappa z)) / (mu_0 omega)] = 0 $
  です（$overline(-ii kappa) = ii kappa$、$ee^(ii k_x x) overline(ee^(ii k_x x)) = 1$）。かっこの中が純虚数なのは、$E_y$ と $H_x$ の位相が90度ずれているからで、エネルギーは半周期の間に行きと戻りを繰り返し、平均では流れません。一方
  $ chevron.l S_x chevron.r = 1 / 2 op("Re")[tilde(E)_y overline(tilde(H)_z)] = (k_x E_0^2 ee^(-2 kappa z)) / (2 mu_0 omega) > 0 $
  で、エネルギーは境目にそって $+x$ の向きに流れます。空気の奥へはエネルギーが流れないので、入ってきたエネルギーはすべて反射され、反射率は1です（ステップ5）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$kappa = k_0 sqrt(1.50^2 times 0.750 - 1) = k_0 sqrt(0.6875) approx 0.829 k_0$ なので
  $ 1 / kappa = lambda_0 / (2 pi times 0.829) approx 600 / 5.21 approx 115 "nm" $
  です。臨界角から離れるほど、しみこむ深さは浅くなります。
  ]
]
