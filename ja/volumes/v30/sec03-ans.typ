#import "/template/physics.typ": *

#ans-chapter([第3節　静止エネルギー])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [運動エネルギーの式を展開して、ニュートン力学とのずれの大きさを見積もれること。])[
  #strong[(1)]　$x = u^2 \/ c^2$として$(1 - x)^(-1 \/ 2) approx 1 + x \/ 2 + 3 x^2 \/ 8$なので
  $ K = (gamma_u - 1) m c^2 approx m c^2 (u^2 / (2 c^2) + (3 u^4) / (8 c^4)) = 1 / 2 m u^2 + 3 / 8 m u^4 / c^2 $
  です。

  #strong[(2)]　$K \/ (m u^2 \/ 2) approx 1 + (3 \/ 4) u^2 \/ c^2$です。ずれが$0.01$になるのは$u^2 \/ c^2 approx 0.0133$のときで、$u approx 0.115 c$です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [加速した電子のエネルギー、運動量、速さを、eVの単位で求められること。], back: [第17巻第7節の電子ボルト])[
  #strong[(1)]　電場がした仕事$1.0$~MeVだけ$gamma_u m c^2$が増えるので
  $ E = 1.0 "MeV" + 0.511 "MeV" = 1.511 "MeV", quad gamma_u = 1.511 / 0.511 approx 2.96 $
  です。

  #strong[(2)]　エネルギー運動量関係から
  $ p c = sqrt(1.511^2 - 0.511^2) "MeV" approx 1.42 "MeV" $
  なので、$p approx 1.42$~MeV$\/c$です。速さは$u \/ c = p c \/ E approx 1.42 \/ 1.511 approx 0.94$です。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [物体の中のエネルギーが増えると、質量が増えることを数で確かめること。], back: [#sec-link(2,[第2節の確認問題2.3])の合体後の質量])[
  #strong[(1)]　水が得る熱は$1.0 times 4.2 times 10^3 times 100$~J $= 4.2 times 10^5$~Jです。質量の増えは
  $ Delta m = (4.2 times 10^5 "J") / (3.0 times 10^8 "m/s")^2 approx 4.7 times 10^(-12) "kg" $
  です。

  #strong[(2)]　$gamma_u = 1.25$なので、2つの球の運動エネルギーの和は
  $ 2 times (1.25 - 1) times 1.0 "kg" times (3.0 times 10^8 "m/s")^2 = 4.5 times 10^16 "J" $
  です。2つの球はくっついて止まるので、運動エネルギーの全量が内部エネルギーに変わります。確認問題2.3より$M=2 gamma_u m=2.5$~kgです。したがって増加分は$(M - 2 m) c^2 = 0.5 "kg" times c^2$と等しくなります。
]
]
