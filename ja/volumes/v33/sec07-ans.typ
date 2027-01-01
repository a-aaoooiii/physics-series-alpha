#import "/template/physics.typ": *

#ans-chapter([第7節　クラウジウス-クラペイロンの式])

#answer("s7.1", [7.1], aim: [クラウジウス-クラペイロンの式で共存曲線の傾きを求め、蒸気圧の式で沸点の圧力変化を求められること。潜熱を、エントロピーの差とエンタルピーの差に結びつけられること。])[
  #strong[(1)]　クラウジウス-クラペイロンの式に代入すると
  $ (dif P) / (dif T) = L / (T Delta v) = (4.07 times 10^4) / (373 times 3.0 times 10^(-2)) "Pa/K" approx 3.64 times 10^3 "Pa/K" $
  です。

  #strong[(2)]　圧力の変化が小さいので、傾きが一定とみなせて
  $ Delta T approx (Delta P) / (dif P slash upright(d) T) = (1.0 times 10^3) / (3.64 times 10^3) "K" approx 0.27 "K" $
  です。

  #strong[(3)]　ステップ3の式を$1 slash T$について解いた$1 slash T = 1 slash T_0 - (R slash L) ln (P slash P_0)$を使います。$ln (2.0 slash 1.013) approx 0.680$、$R slash L approx 2.043 times 10^(-4) space "K"^(-1)$なので
  $ 1 / T approx (2.681 times 10^(-3) - 2.043 times 10^(-4) times 0.680) space "K"^(-1) approx 2.542 times 10^(-3) space "K"^(-1) $
  で、$T approx 393$~K（約120~°C）です。圧力の変化が大きいので、(2)のように傾きを一定とはみなさず、積分した式を使いました。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　潜熱の定義$L = T Delta s = Delta h$を使います。エントロピーの増加は
  $ Delta s = L / T = (4.07 times 10^4) / 373 "J/(mol·K)" approx 109 "J/(mol·K)" $
  で、第6節の確認問題6.2で使った、液体と気体のエントロピーの差（$196 - 87 = 109$）と合います。また、$Delta h = Delta u + P Delta v$なので
  $ Delta u = L - P Delta v = (4.07 times 10^4 - 1.013 times 10^5 times 3.0 times 10^(-2)) "J/mol" approx 3.77 times 10^4 "J/mol" $
  です。潜熱の9割あまりが内部エネルギーの増加で、残りの約$3.0 times 10^3$~J/molが、大気を押しのける仕事です。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [ギブス-デュエムの関係式から融点の圧力変化の式を導き、体積の差の符号からその向きを求め、身近な現象の説明に使えるかを見積もれること。])[
  #strong[(1)]　共存曲線にそって$dif mu_"固" = upright(d) mu_"液"$なので、ギブス-デュエムの関係式から
  $ -s_"固" dif T + v_"固" dif P = -s_"液" dif T + v_"液" dif P, quad "つまり" quad (s_"液" - s_"固") dif T = (v_"液" - v_"固") dif P $
  です。融解熱$L = T (s_"液" - s_"固")$と、体積の差$Delta v = v_"液" - v_"固" = -1.6 times 10^(-6)$~m³/molを使うと
  $ (dif T) / (dif P) = (T Delta v) / L = (273 times (-1.6 times 10^(-6))) / (6.0 times 10^3) "K/Pa" approx -7.3 times 10^(-8) "K/Pa" $
  です。圧力を上げると、融点は下がります。

  #strong[(2)]　増える圧力は
  $ Delta P = (m g) / A = (60 times 9.8) / (3.0 times 10^(-4)) "Pa" approx 2.0 times 10^6 "Pa" $
  で、約20気圧です。融点の変化は$Delta T approx -7.3 times 10^(-8) times 2.0 times 10^6$~K $approx -0.14$~Kです。

  #strong[(3)]　刃の下の融点は、約$-0.14$~°Cまでしか下がりません。$-5$~°Cの氷は、この融点よりずっと低い温度にあるので、圧力だけでは融けません。スケートがすべるわけは、圧力による融解では説明できません。摩擦で生じる熱や、氷の表面の性質も、滑りやすさに関係すると考えられています。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [2つの温度での蒸気圧から、蒸発熱を求められること。])[
  ステップ3の式を、温度$T_1$、$T_2$の2点に使って引き算すると
  $ ln frac(P_2,P_1) = -L / R (1 / T_2 - 1 / T_1) = L / R (1 / T_1 - 1 / T_2) $
  なので
  $ L = (R ln (P_2 slash P_1)) / (1 slash T_1 - 1 slash T_2) $
  です。$ln (4.25 slash 2.34) approx 0.597$、$1 slash 293.15 - 1 slash 303.15 approx 1.125 times 10^(-4) space "K"^(-1)$なので
  $ L approx (8.314 times 0.597) / (1.125 times 10^(-4)) "J/mol" approx 4.4 times 10^4 "J/mol" $
  です。100~°Cでの値$4.07 times 10^4$~J/molより、約8%大きくなっています。蒸発熱は、温度が低いほど大きくなります。
]
]
