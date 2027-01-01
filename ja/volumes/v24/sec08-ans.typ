#import "/template/physics.typ": *

#ans-chapter([第8節　導波管])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [遮断振動数と比べて進める波を選び、$"TE"_10$ 波の分散関係から、管の中の波長・群速度・位相速度を求めること。])[
  #strong[(1)]　進めるのは $"TE"_10$ 波だけです。遮断振動数は
  $ f_10 = c / (2 a) approx 6.56 "GHz", quad f_20 = c / a approx 13.1 "GHz", quad f_01 = c / (2 b) approx 14.8 "GHz" $
  で、12.0 GHz より低いのは $f_10$ だけです。

  #strong[(2)]　$omega \/ c = 2 pi times 12.0 times 10^9 \/ (3.00 times 10^8) approx 251.3$~rad/m、$pi \/ a approx 137.4$~rad/m なので
  $ k_z = sqrt(251.3^2 - 137.4^2) approx 210.4 "rad/m" $
  です。管の中の波長は約 $29.9$~mm で、真空の中の波長 25.0 mm より長くなります。
  $ cos theta = (c k_z) / omega approx 210.4 / 251.3 approx 0.837 $
  で、平面波が $z$ 軸となす角は $theta approx 33 degree$ です。群速度と位相速度は
  $ v_"g" = c cos theta approx 2.51 times 10^8 "m/s", quad v_"p" = c / (cos theta) approx 3.58 times 10^8 "m/s" $
  です。積は $2.51 times 10^8 times 3.58 times 10^8 approx 9.0 times 10^16$~$"m"^2\/"s"^2$ で、$c^2 = 9.00 times 10^16$~$"m"^2\/"s"^2$ と一致します。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [遮断振動数を求め、それより低い振動数の電波が、管の中で指数関数で減ることを数値で確かめること。])[
  #strong[(1)]　$f_"c" = c \/ (2 a) = 3.00 times 10^8 \/ (2 times 10) = 1.5 times 10^7$~Hz で、15 MHz です。

  #strong[(2)]　1 MHz は 15 MHz より低いので、波は進めず
  $ kappa = sqrt((pi / 10)^2 - ((2 pi times 10^6) / (3.00 times 10^8))^2) approx sqrt(0.0987 - 0.0004) approx 0.31 "/m" $
  です。丸める前の値を使うと、100~m先の振幅は $ee^(-31.35) approx 2.4 times 10^(-14)$ 倍です。80~MHzでは遮断振動数をこえるので、完全導体の模型では振幅を保って進みます。

  実際のトンネルでは壁の材質や形が違うので、この計算は電波の届き方の目安です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [逆向きに進む2つの波を重ねて、管の両端の壁の条件から $z$ の向きにも定在波が立つことを示し、共振する振動数を求めること。])[
  #strong[(1)]　電場は $E_y = sin(pi x \/ a)(C ee^(ii k_z z) + D ee^(-ii k_z z)) ee^(-ii omega t)$ です。$z = 0$ と $z = L$ の壁では $E_y$ は接線成分なので0です。$z = 0$ で $C + D = 0$ なので
  $ C ee^(ii k_z z) - C ee^(-ii k_z z) = 2 ii C sin(k_z z) $
  です。$z = L$ で $sin(k_z L) = 0$ なので、$k_z = q pi \/ L$（$q = 1, 2, dots$）です。

  #strong[(2)]　分散関係 $omega^2 \/ c^2 = (pi \/ a)^2 + k_z^2$ から
  $ f = omega / (2 pi) = c / 2 sqrt(1 / a^2 + q^2 / L^2) $
  です。$a = L = 0.30$~m、$q = 1$ では
  $ f = (3.00 times 10^8) / 2 times sqrt(2) / 0.30 approx 7.1 times 10^8 "Hz" $
  で、約 710 MHz です。
]
]
