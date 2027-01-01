#import "/template/physics.typ": *

#ans-chapter([第1節　4元電流])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [4元電流をローレンツ変換して、電荷密度と電流密度が混ざることと、$J_mu J^mu$が変わらないことを確かめること。])[
  #strong[(1)]　はじめの系では$c rho_0 = 3.0 times 10^8 times 1.0 times 10^(-6)$~A/m² $= 300$~A/m²で、$J^mu = (c rho_0, 0, 0, 0)$です。$gamma = 1.25$で
  $ c rho' = gamma (c rho_0 - beta times 0) = 375 space "A/m"^2, quad J'_x = gamma (0 - beta c rho_0) = -225 space "A/m"^2 $
  なので、$rho' = 1.25 times 10^(-6) space "C/m"^3$、$J'_x = -225 space "A/m"^2$です。S′では電荷が$-x$の向きに$0.60 c$で動くので、電流は$-x$の向きです。

  #strong[(2)]　はじめの系で$J_mu J^mu = -(300)^2 = -9.0 times 10^4$、S′で$-(375)^2 + (225)^2 = -9.0 times 10^4$（単位はどちらも$("A/m"^2)^2$）で、同じです。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [4元勾配と和の規約を使って座標の関数を微分し、連続の式$partial_mu J^mu = 0$がどの慣性系でも成り立つ理由を言えること。])[
  #strong[(1)]　$partial_mu x^mu = partial_0 x^0 + partial_1 x^1 + partial_2 x^2 + partial_3 x^3 = 1 + 1 + 1 + 1 = 4$です。

  #strong[(2)]　$x_nu x^nu = eta_(nu lambda) x^nu x^lambda$で、$partial_mu x^nu = delta^nu""_mu$なので
  $ partial_mu (eta_(nu lambda) x^nu x^lambda) = eta_(nu lambda) (delta^nu""_mu x^lambda + x^nu delta^lambda""_mu) = eta_(mu lambda) x^lambda + eta_(nu mu) x^nu = 2 x_mu $
  です。計量が対称なので、2つの項は等しくなります。時間成分だけを取り出して確かめると
  $ partial_0 (-(x^0)^2+x^2+y^2+z^2) = -2x^0 = 2x_0 $
  です。右辺に残る添字は下つきです。

  #strong[(3)]　$partial_0 = (1 \/ c) partial \/ partial t$なので
  $ partial_mu f = cos(k x - omega t) (-omega / c, thin k, thin 0, thin 0) $
  です。

  #strong[(4)]　ステップ3のとおり$partial_mu J^mu = partial rho \/ partial t + op("div") bold(J)$で
  $ (partial rho) / (partial t) = omega rho_1 sin(k x - omega t), quad (partial J_x) / (partial x) = -omega rho_1 sin(k x - omega t) $
  なので、$partial_mu J^mu = 0$です。$partial_mu$は下つき添字、$J^mu$は上つき添字の4元ベクトルなので、$partial_mu J^mu$はどの慣性系でも同じ値です。

  1つの慣性系で0なら、どの慣性系でも0なので、電荷の保存はどの慣性系でも成り立ちます。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [導線の中の電荷密度を見積もり、電子と一緒に動く系で導線が帯びる電荷を、4元電流の変換で求められること。])[
  #strong[(1)]　電流密度は$J = 2.0 \/ (1.0 times 10^(-6))$~A/m² $= 2.0 times 10^6$~A/m²です。電子の電荷密度の大きさは$J \/ u$で、陽イオンの電荷密度は
  $ rho_+ = J / u = (2.0 times 10^6) / (1.5 times 10^(-4)) space "C/m"^3 approx 1.3 times 10^10 space "C/m"^3 $
  です。線密度は、これに断面積をかけて$lambda_+ approx 1.3 times 10^4$~C/mです（$I \/ u$と同じです）。

  #strong[(2)]　#study-ref("read-1")[解説例「電流が流れる導線を、電子と一緒に動く系で見る」]の$rho' = gamma rho_+ u^2 \/ c^2$に断面積をかけ、$gamma approx 1$とすると
  $ lambda' approx (lambda_+ u^2) / c^2 = (I u) / c^2 = (2.0 times 1.5 times 10^(-4)) / (3.0 times 10^8)^2 "C/m" approx 3.3 times 10^(-21) "C/m" $
  です。断面積は運動に垂直な向きの長さで決まるので、系によって変わりません。とても小さな値ですが、導線のそばを電子と同じ速さで動く電荷が、導線の系で受ける磁場の力も、陽イオンだけの電荷が作る電場の力の$u^2 \/ c^2$倍しかありません。

  そのため、この小さな電荷で、その力を電子の系では電場の力として説明できます（第5節の#study-ref("read-7")[解説例「導線のそばを動く電荷」]）。
]
]
