#import "/template/physics.typ": *

#ans-chapter([第6節　散乱])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [トムソン断面積の大きさを、数密度と厚さに結びつけて感じとること。])[
  #strong[(1)]
  $ sigma_"T" = (8 pi) / 3 r_e^2 = (8 pi) / 3 times (2.82 times 10^(-15))^2 space "m"^2 approx 6.66 times 10^(-29) space "m"^2 $
  です（$r_e$をもっと細かく$2.818 times 10^(-15)$~mとすると、定義の値$6.65 times 10^(-29) space "m"^2$になります）。

  #strong[(2)]　$n sigma_"T" L = 1$から
  $ L = 1 / (n sigma_"T") = 1 / (7 times 10^29 times 6.65 times 10^(-29)) "m" approx 0.02 "m" $
  で、およそ2~cmです。太陽の内部では、光は数センチメートル進むごとに電子に散乱され、向きを変えます。

  #strong[(3)]　$n sigma_"T" L = 1 times 10^20 times 6.65 times 10^(-29) times 1 approx 7 times 10^(-9)$です。散乱される光は、ほんのわずかです。プラズマの電子の温度などをトムソン散乱で調べる測定では、このわずかな光をとらえるために、とても強いレーザーを使います。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [自然光を2つの直線偏光に分けて、散乱光の強度と偏光を求められること。])[
  #strong[(1)]　$upright(d) Omega = sin theta dif theta dif phi$で、$phi$の積分は$2 pi$です。$u = cos theta$とおくと
  $ integral r_e^2 (1 + cos^2 theta) / 2 dif Omega = r_e^2 (2 pi) / 2 integral_(-1)^1 (1 + u^2) dif u = pi r_e^2 (2 + 2 / 3) = (8 pi) / 3 r_e^2 = sigma_"T" $
  です。

  #strong[(2)]　光は$+z$向きに入り、散乱の面を$x z$平面とします。自然光の$x$偏光と$y$偏光は同じ強さです。観測方向$hat(bold(n))=(sin theta,0,cos theta)$に垂直な加速度成分だけがその向きに放射を生じさせます。$y$成分はそのまま残り、$x$成分の大きさは$abs(cos theta)$倍です。強度は振れ幅の2乗に比例するので
  $ I_parallel / I_perp = cos^2 theta $
  です。正面では2つの強度が等しく、真横では$I_parallel=0$なので、散乱の面に垂直な直線偏光だけが残ります。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [ローレンツ模型の散乱断面積を、低い振動数と共鳴の場合に使い分けられること。])[
  #strong[(1)]　$omega \/ omega_0 = (2 pi c \/ lambda) \/ (2 pi c \/ lambda_0) = lambda_0 \/ lambda = 100 \/ 500 = 0.2$です。$gamma$を無視すると
  $ sigma / sigma_"T" = (omega \/ omega_0)^4 / (1 - (omega \/ omega_0)^2)^2 = 0.2^4 / (1 - 0.04)^2 = 0.0016 / 0.9216 approx 1.7 times 10^(-3) $
  です（レイリー散乱の近似$(omega \/ omega_0)^4$では$1.6 times 10^(-3)$です）。

  #strong[(2)]　$omega = omega_0$では分母が$gamma^2 omega_0^2$だけになるので、$sigma = sigma_"T" omega_0^4 \/ (gamma^2 omega_0^2) = sigma_"T" (omega_0 \/ gamma)^2$です。

  #strong[(3)]　原子の断面の目安$10^(-20) space "m"^2$の約$6.8 times 10^6$倍です。共鳴の式に代入すると
  $ sigma = 6.65 times 10^(-29) times ((3.2 times 10^15) / (1.0 times 10^8))^2 space "m"^2 approx 6.8 times 10^(-14) space "m"^2 $
  です。共鳴すると、原子の断面よりはるかに大きな散乱断面積になります。

  ナトリウムの蒸気にこの波長の光を当てると、強い散乱光が見えます。
]
]
