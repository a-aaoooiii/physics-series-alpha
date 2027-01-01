#import "/template/physics.typ": *

#ans-chapter([第8節　地球の上の運動])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [遠心力の大きさと向きを緯度から求め、見かけの重力の大きさと向きのずれを計算すること。])[
  まず、$omega^2 R = (7.29 times 10^(-5))^2 times 6.37 times 10^6 approx 0.0339 space "m/s"^2$ です。

  #strong[(1)]　赤道では、遠心力は真上を向き、加速度は $omega^2 R$ なので、見かけの重力の加速度は
  $ g_0 - omega^2 R = 9.83 - 0.0339 approx 9.80 space "m/s"^2 $
  です。

  #strong[(2)]　ステップ2から、遠心力による加速度は、上向きの成分が $omega^2 R cos^2 lambda$、南向きの成分が $omega^2 R cos lambda sin lambda$ です。$lambda = 45 degree$ では $cos^2 lambda = cos lambda sin lambda = 0.5$ なので、どちらも
  $ 0.0339 times 0.5 approx 0.0170 space "m/s"^2 $
  です。見かけの重力の加速度は、下向きの成分が $9.83 - 0.0170 = 9.813 space "m/s"^2$、南向きの成分が $0.0170 space "m/s"^2$ なので、地球の中心の向きからのずれの角 $delta$ は
  $ tan delta = 0.0170 / 9.813 approx 1.73 times 10^(-3) $
  です。$delta approx 1.73 times 10^(-3)$~rad で、度に直すと約 $0.10 degree$ です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [コリオリ力の水平な成分の大きさを求め、北半球で右向きにはたらくことから向きを決めること。])[
  #strong[(1)]　水平に動く物体のコリオリ力の水平な成分は、ステップ3から大きさ $2 m omega sin lambda space v$ で
  $ 2 times 4.0 times 10^5 times 7.29 times 10^(-5) times sin 35 degree times 50 approx 1.7 times 10^3 "N" $
  です。北半球なので、動く向き（北）の右、つまり東向きです。成分で確かめると、$bold(v)' = (0, 50, 0)$ を $2 m omega (sin lambda space v_y, -sin lambda space v_x)$ に入れて、東向き（$x$ の正の向き）になります。

  #strong[(2)]　列車は東へ押されるので、東側のレールが、列車を西向きに押して支えています。その反作用で、東側のレールは、列車から東向きに押されます。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [東へのずれの式に数を入れること。北極では、落ちる速度が地球の角速度ベクトルと平行になり、コリオリ力が0になることを読むこと。])[
  #strong[(1)]　落ちるのにかかる時間は
  $ t = sqrt((2 h) / g) = sqrt((2 times 45) / 9.8) approx 3.03 "s" $
  です。赤道では $cos lambda = 1$ なので
  $ x = 1 / 3 omega g t^3 = 1 / 3 times 7.29 times 10^(-5) times 9.8 times 3.03^3 approx 6.6 times 10^(-3) "m" $
  で、約 6.6 mm 東にずれます。

  #strong[(2)]　北極では $cos lambda = cos 90 degree = 0$ なので、ずれは0で、真下に落ちます。北極では、鉛直下向きの速度が地球の角速度ベクトル（鉛直上向き）と平行なので、$bold(omega) times bold(v)' = bold(0)$ で、コリオリ力がはたらかないからです。
]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [振動面の回る角速度 $omega sin lambda$ から、1回転の時間を求めること。南半球で向きが逆になることを、$sin lambda$ の符号から読むこと。振り子の水平な運動方程式に$bold(omega)$の鉛直成分だけが現れる理由を説明すること。])[
  1回転の時間は $2 pi \/ (omega abs(sin lambda)) = 23.93 med "時間" \/ abs(sin lambda)$ です。

  #strong[(1)]　北極では $sin 90 degree = 1$ なので 23.93 時間、北緯 $30 degree$ では $sin 30 degree = 0.5$ なので $23.93 \/ 0.5 approx 47.9$ 時間です。

  #strong[(2)]　南緯 $30 degree$ では $lambda = -30 degree$ で、$sin lambda = -0.5$ です。1回転の時間は北緯 $30 degree$ と同じ約 47.9 時間ですが、$Omega = omega sin lambda$ が負なので、回る向きは逆になり、上から見て反時計回りです。

  #strong[(3)]　ステップ3から、水平に動く物体のコリオリ力の水平な成分は $2 m omega sin lambda (v_y, -v_x)$ で、$bold(omega)$ の鉛直な成分 $omega sin lambda$ だけで決まります（図8.1）。北向きの成分 $omega cos lambda$ は、コリオリ力の鉛直な成分と、鉛直な速度 $v_z$ を含む項にしか入らず、どちらもステップ4で無視した小さな項です。そのため、振り子の水平な運動方程式には $Omega = omega sin lambda$ だけが入り、振動面は角速度 $omega sin lambda$ で回ります。北緯 $30 degree$ では $sin 30 degree = 0.5$ なので、$omega$ の半分です。
]
]
