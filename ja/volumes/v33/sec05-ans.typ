#import "/template/physics.typ": *

#ans-chapter([第5節　平衡の条件と安定性])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [熱源と大気に触れた系で$G$が減ることを導き、$F$の最小から力の平衡の条件を出せること。], back: [第2節ステップ1の$dif F$と第32巻第9節のエントロピー増大則])[
  #strong[(1)]　系に入る熱を$Q$とすると、熱源のエントロピーは$Q slash T$減ります。全体のエントロピーは減らないので、$Delta S - Q slash T >= 0$です。大気が系にする仕事は$-P Delta V$なので、第一法則から$Q = Delta U + P Delta V$です。代入して$T$をかけると
  $ T Delta S - Delta U - P Delta V >= 0 $
  です。$T$と$P$が一定なので、左辺は$-Delta (U - T S + P V) = -Delta G$で、$Delta G <= 0$です。

  #strong[(2)]　温度一定で、全体の体積$V$は一定なので、$F_"全体" = F_1 (T, V_1) + F_2 (T, V - V_1)$です。最小なら$V_1$で微分して0です。$(partial F slash partial V)_T = -P$なので
  $ (dif F_"全体") / (dif V_1) = -P_1 + P_2 = 0 $
  で、$P_1 = P_2$です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [具体的なエントロピーの関数で、2階の偏微分を計算し、安定性の条件を確かめること。])[
  #strong[(1)]　$S_U = n c slash U$、$S_V = n R slash V$なので
  $ S_(U U) = -(n c) / U^2, quad S_(V V) = -(n R) / V^2, quad S_(U V) = 0 $
  です。

  #strong[(2)]　$S_(U U) < 0$で、$S_(U U) S_(V V) - S_(U V)^2 = n^2 c R slash (U^2 V^2) > 0$なので、どの状態でも2つの条件が成り立ちます。$U = n c T$を入れると$S_(U U) = -1 slash (n c T^2) = -1 slash (T^2 C_V)$で、ステップ4の式とも合っています。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [安定性の条件から、状態方程式のモデルが使えない範囲を求め、モデルの足りない点を見つけること。])[
  #strong[(1)]　#study-ref("read-10")[解説例「引き合う気体のモデルの不安定な部分」]から、安定でなくなるのは$V < 2 a n slash (R T)$です。
  $ (2 a n) / (R T) = (2 times 0.14 times 1.0) / (8.314 times 150) space "m"^3 approx 2.2 times 10^(-4) space "m"^3 $
  で、体積がこれより小さい（約0.22~Lより小さい）と不安定です。

  #strong[(2)]　$P = (n slash V^2)(R T V - a n)$なので、$P$は$V = a n slash (R T) approx 1.1 times 10^(-4)$~m³で0になります。(1)の範囲のうち、$1.1 times 10^(-4)$~m³ $< V < 2.2 times 10^(-4)$~m³では$P > 0$で、$V < 1.1 times 10^(-4)$~m³では$P < 0$です。

  体積を小さくすると圧力が負になり、いくらでも小さくなります。実際の気体を押し縮めると、液体になったあとは強く押し返し、ほとんど縮まなくなります。

  このモデルには、それ以上は押し縮められない体積があることが入っていません。第8節のファン・デル・ワールスの状態方程式では、この効果を入れます。
]
]
