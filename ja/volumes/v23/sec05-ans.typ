#import "/template/physics.typ": *

#ans-chapter([第5節　物質中の電磁波])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [物質の中で、振動数は変わらず、速さと波長が $1 \/ n$ になることを使い、通りぬける時間の遅れを求めること。])[
  #strong[(1)]　速さと波長は
  $ v = c / n = (3.00 times 10^8) / 1.50 = 2.00 times 10^8 "m/s", quad lambda = lambda_0 / n = 633 / 1.50 = 422 "nm" $
  です。振動数は真空と同じで、$f = c \/ lambda_0 = (3.00 times 10^8) \/ (633 times 10^(-9)) approx 4.74 times 10^14$~Hz です。

  #strong[(2)]　板の厚さを $d = 1.0 times 10^(-2)$~m とすると、かかる時間はガラスの中で $d \/ v = 5.0 times 10^(-11)$~s、真空で $d \/ c approx 3.3 times 10^(-11)$~s です。差は
  $ (n - 1) d / c = 0.50 times (1.0 times 10^(-2)) / (3.00 times 10^8) approx 1.7 times 10^(-11) "s" $
  です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [物質の中の平面電磁波で、磁場の振幅が電場の $n \/ c$ 倍になることを使い、電場と磁場のエネルギーが等しいことと、強度 $n c epsilon_0 E_0^2 \/ 2$ を数で確かめること。])[
  #strong[(1)]　$B_0 = n E_0 \/ c = 1.33 times (1.0 times 10^2) \/ (3.00 times 10^8) approx 4.4 times 10^(-7)$~T です。

  #strong[(2)]　$epsilon = n^2 epsilon_0$ なので、電場のエネルギー密度の時間平均は
  $ (epsilon chevron.l E^2 chevron.r) / 2 = (n^2 epsilon_0 E_0^2) / 4 = (1.33^2 times 8.85 times 10^(-12) times (1.0 times 10^2)^2) / 4 approx 3.9 times 10^(-8) space "J/m"^3 $
  です。磁場のほうは、$mu = mu_0$、$B_0 = n E_0 \/ c$、$mu_0 c^2 = 1 \/ epsilon_0$ から
  $ (chevron.l B^2 chevron.r) / (2 mu_0) = B_0^2 / (4 mu_0) = (n^2 E_0^2) / (4 mu_0 c^2) = (n^2 epsilon_0 E_0^2) / 4 $
  で、等しくなります。強度は
  $ I = 1 / 2 n c epsilon_0 E_0^2 = 1 / 2 times 1.33 times 3.00 times 10^8 times 8.85 times 10^(-12) times (1.0 times 10^2)^2 approx 18 space "W/m"^2 $
  です。$v times 2 times 3.9 times 10^(-8) = (3.00 times 10^8 \/ 1.33) times 7.8 times 10^(-8) approx 18$~$"W/m"^2$ と、エネルギー密度 $times$ 速さで計算しても同じです。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [物質の中の強度の式 $I = n c epsilon_0 E_0^2 \/ 2$ を使い、同じ強度での電場と磁場の振幅を、真空と比べること。])[
  #strong[(1)]　真空では $I = c epsilon_0 E_"真空"^2 \/ 2$、ガラスでは $I = n c epsilon_0 E_"ガラス"^2 \/ 2$ なので
  $ E_"ガラス" / E_"真空" = 1 / sqrt(n) $
  です。$n = 1.5$ なら $1 \/ sqrt(1.5) approx 0.82$ 倍です。

  #strong[(2)]　磁場の振幅は、真空では $E_"真空" \/ c$、ガラスでは $n E_"ガラス" \/ c = sqrt(n) E_"真空" \/ c$ です。同じ強度のとき、ガラスの中の磁場の振幅は、真空の $sqrt(n)$ 倍（$n = 1.5$ なら約 1.22 倍）です。$E_"真空" = sqrt(2 I \/ (c epsilon_0))$ を入れると、真空で $sqrt(2 I \/ (c epsilon_0)) \/ c$、ガラスで $sqrt(2 n I \/ (c epsilon_0)) \/ c$ です。
]
]

#block(breakable:false)[
#answer("s5.4", [5.4], aim: [物質中のマクスウェル方程式から、磁場も電場と同じ速さの波動方程式を満たすことを自分で導き、速さと屈折率が $epsilon_"r"$ と $mu_"r"$ の積で決まることを確かめること。])[
  $bold(D) = epsilon bold(E)$、$bold(H) = bold(B) \/ mu$（$epsilon$、$mu$ は場所によらない定数）を入れると、自由な電流がないので、アンペール-マクスウェルの法則は $op("rot") bold(B) = epsilon mu partial bold(E) \/ partial t$ です。

  両辺の回転をとり、右辺で時刻での微分と場所での微分の順番を入れかえて、ファラデーの法則 $op("rot") bold(E) = -partial bold(B) \/ partial t$ を使うと
  $ op("rot") (op("rot") bold(B)) = epsilon mu partial / (partial t) op("rot") bold(E) = -epsilon mu (partial^2 bold(B)) / (partial t^2) $
  です。左辺は、公式 $op("rot") (op("rot") bold(B)) = nabla (op("div") bold(B)) - nabla^2 bold(B)$ と $op("div") bold(B) = 0$ から $-nabla^2 bold(B)$ なので
  $ (partial^2 bold(B)) / (partial t^2) = 1 / (epsilon mu) nabla^2 bold(B) $
  です。速さは $v = 1 \/ sqrt(epsilon mu) = c \/ sqrt(epsilon_"r" mu_"r")$ で、電場と同じです（屈折率 $n = sqrt(epsilon_"r" mu_"r")$）。
]
]
