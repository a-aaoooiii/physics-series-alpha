#import "/template/physics.typ": *

#ans-chapter([第7節　光のパルス])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [波長の関数で与えられた屈折率から、$n_"g" = n - lambda upright(d) n \/ upright(d) lambda$ で群屈折率を求め、位相速度と群速度を数で比べて、ガラスの中のパルスの遅れを計算すること。])[
  #strong[(1)]　$upright(d) n \/ upright(d) lambda = -2 B \/ lambda^3$ なので
  $ n_"g" = n - lambda (upright(d) n) / (upright(d) lambda) = A + B / lambda^2 + (2 B) / lambda^2 = A + (3 B) / lambda^2 $
  です。

  #strong[(2)]　$B \/ 589^2 = 4.2 times 10^3 \/ (3.469 times 10^5) approx 0.0121$ なので
  $ n approx 1.505 + 0.0121 approx 1.517, quad n_"g" approx 1.505 + 3 times 0.0121 approx 1.541 $
  です。位相速度は $c \/ n approx 1.98 times 10^8$~m/s、群速度は $c \/ n_"g" approx 1.95 times 10^8$~m/s で、パルスのほうが 1.6% ほど遅く進みます。

  厚さ $L = 0.10$~m のガラスを通る時間は、群速度では $L n_"g" \/ c$、位相速度では $L n \/ c$ なので、その差は、$n_"g" - n = 2 B \/ lambda^2 approx 0.0242$ を使って
  $ Delta t = (L (n_"g" - n)) / c approx (0.10 times 0.0242) / (3.00 times 10^8) approx 8.1 times 10^(-12) "s" $
  です。位相速度で計算した値より約 8 ps 長く、パルスはそれだけ遅れて届きます。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [群屈折率の差から到着時刻のずれを求め、パルスの広がりが距離と波長の広がりに比例することを使って、送れる距離を見積もること。])[
  #strong[(1)]　ずれは距離に比例するので、50 km では 17 ps の 50 倍の 850 ps、つまり $0.85$~ns です。$Delta t = (L \/ c) abs(Delta n_"g")$ から
  $ abs(Delta n_"g") = (c Delta t) / L = (3.00 times 10^8 times 8.5 times 10^(-10)) / (5.0 times 10^4) approx 5.1 times 10^(-6) $
  です。

  #strong[(2)]　波長差が 0.10 nm なら、1 km あたりのずれは $17 times 0.10 = 1.7$~ps です。到着時刻の差が 100 ps になる距離は $100 \/ 1.7 approx 58.8$~km です。整数 km で答えるなら 58 km までです。
]
]

#pagebreak(weak:true)
#answer("s7.3", [7.3], aim: [ローレンツ模型の薄い気体で群屈折率を計算し、正常分散では群速度が位相速度より小さいことを、式で確かめること。群速度が $c$ をこえても、信号は $c$ より速く伝わらないことを説明すること。])[
  #strong[(1)]　$n_"g" - 1 = (n - 1) + omega upright(d) n \/ upright(d) omega$ です。合成関数の微分から
  $ omega (upright(d) n) / (upright(d) omega) approx omega times (omega_"p"^2 times 2 omega) / (2 (omega_0^2 - omega^2)^2) = (omega_"p"^2 omega^2) / (omega_0^2 - omega^2)^2 $
  なので
  $ n_"g" - 1 approx omega_"p"^2 / (2 (omega_0^2 - omega^2)) + (omega_"p"^2 omega^2) / (omega_0^2 - omega^2)^2 = (omega_"p"^2 ((omega_0^2 - omega^2) + 2 omega^2)) / (2 (omega_0^2 - omega^2)^2) = (omega_"p"^2 (omega_0^2 + omega^2)) / (2 (omega_0^2 - omega^2)^2) $
  です。

  #strong[(2)]　(1) は $n - 1$ に $(omega_0^2 + omega^2) \/ (omega_0^2 - omega^2) > 1$ をかけたものなので、$n_"g" - 1 > n - 1 > 0$ です。$n_"g" > n$ なので、群速度 $c \/ n_"g"$ は位相速度 $c \/ n$ より小さく、どちらも $c$ より小さくなります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　異常分散の領域では、成分ごとに吸収や位相の変化が異なり、重ねた波の山が前にずれることがあります。出口で早く現れた山は、入射したパルスの前の部分からできています。新しい情報を運ぶ信号の先頭は $c$ をこえません。
  ]
]
