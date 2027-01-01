#import "/template/physics.typ": *

#ans-chapter([第6節　分散と吸収])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [薄い気体で $n - 1 approx chi_"e" \/ 2$ を使い、分極率から屈折率を見積もって、測った値と比べること。共鳴より低い振動数で、屈折率が振動数とともに増えること（正常分散）を、模型の式から読むこと。])[
  #strong[(1)]　$chi_"e" = N alpha \/ epsilon_0 = 4 pi N times alpha \/ (4 pi epsilon_0)$ なので
  $ chi_"e" = 4 pi times 2.7 times 10^25 times 1.64 times 10^(-30) approx 5.6 times 10^(-4), quad n - 1 approx chi_"e" / 2 approx 2.8 times 10^(-4) $
  です。

  #strong[(2)]　測った値 $2.8 times 10^(-4)$ と、2けたで一致します。目に見える光の振動数は、アルゴンの共鳴（紫外線）よりずっと低いので、分極率は時間によらない場の値とほとんど変わりません。

  #strong[(3)]　大きくなります。400 nm の光は、589 nm の光より角振動数 $omega$ が大きく、紫外線にある共鳴の $omega_0$ に近いので、ステップ5の $n - 1 approx omega_"p"^2 \/ (2(omega_0^2 - omega^2))$ の分母が小さくなるからです（正常分散）。同じ理由で、時間によらない場の分極率を使った (1) の見積もりは、光の振動数では少しだけ小さめに出ます。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [複素屈折率の虚部から、強度が $1 \/ ee$ になる距離を求め、指数関数の減り方を数で確かめること。])[
  #strong[(1)]　$L = lambda_0 \/ (4 pi kappa) = (600 times 10^(-9)) \/ (4 pi times 1.0 times 10^(-5)) approx 4.8 times 10^(-3)$~m、つまり約 4.8 mm です。

  #strong[(2)]　強度は $ee^(-z \/ L)$ で減るので、$z = 1.0$~cm では
  $ ee^(-(1.0 times 10^(-2)) \/ (4.8 times 10^(-3))) approx ee^(-2.1) approx 0.12 $
  倍です。
]
]

#pagebreak(weak:true)
#answer("s6.3", [6.3], aim: [束縛されていない電子の比誘電率が、ある振動数より下で負になり、波が物質の中を進めなくなることを示すこと。電離層が、振動数によって電波をはね返したり通したりすることを、数で確かめること。])[
  #strong[(1)]　$omega_0 = 0$、$gamma = 0$ を入れて
  $ epsilon_"r" = 1 - omega_"p"^2 / omega^2 $
  です。

  #strong[(2)]　$omega < omega_"p"$ では $epsilon_"r" < 0$ なので、$tilde(n) = sqrt(epsilon_"r") = ii sqrt(omega_"p"^2 \/ omega^2 - 1)$ で、$n = 0$、$kappa = sqrt(omega_"p"^2 \/ omega^2 - 1) > 0$ です。物質の中の波は $ee^(-kappa k_0 z) ee^(-ii omega t)$ で、奥へ行くほど振幅が指数関数で減り、波として先へ進めません。$gamma = 0$ で $epsilon_"r"$ は実数なので、ステップ4の吸収とは違い、エネルギーは物質に移りません。ファラデーの法則から、磁場の $y$ 成分の複素振幅は電場の $x$ 成分の $ii kappa \/ c$ 倍で、位相が $pi \/ 2$ ずれ、ポインティングベクトルの時間平均は0です。入ってきた電磁波は中へ進めず、境目ではね返されます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　1 MHz の電波は境目で反射し、80 MHz の電波は中を進めます。境目となる $omega_"p"$ と、それに対応する振動数は
  $ omega_"p" = sqrt((N e^2) / (epsilon_0 m)) = sqrt((1.0 times 10^12 times (1.60 times 10^(-19))^2) / (8.85 times 10^(-12) times 9.11 times 10^(-31))) approx 5.6 times 10^7 "rad/s", quad omega_"p" / (2 pi) approx 9.0 "MHz" $
  です。1 MHz の AM 放送の電波は $omega < omega_"p"$ なので、電離層を通りぬけられず、はね返されます（そのため、遠くまで届くことがあります）。

  80 MHz の FM 放送の電波は $omega > omega_"p"$ なので、$epsilon_"r" > 0$ で中を進めます。
  ]
]
