#import "/template/physics.typ": *

#ans-chapter([第7節　ランダウ理論])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [ランダウ理論の係数から、秩序変数・熱容量のとび・磁化率を数で求められること。])[
  #strong[(1)]　ステップ3から
  $ m_0^2 = (a_0 (T_"c" - T)) / (2 b) = (2.0 times 10^(-24) times 10) / (2 times 1.0 times 10^(-21)) = 0.010 $
  なので、$m_0 = 0.10$です。

  #strong[(2)]　ステップ4から
  $ Delta c = (T_"c" a_0^2) / (2 b) = (500 times (2.0 times 10^(-24))^2) / (2 times 1.0 times 10^(-21)) "J/K" = 1.0 times 10^(-24) "J/K" $
  です。1~molあたりでは、$6.02 times 10^23$をかけて約0.60~#box[J/(mol·K)]です。

  #strong[(3)]　ステップ5から、510~Kでは$chi = 1 slash (2 a_0 times 10 "K") = 2.5 times 10^22 space "J"^(-1)$、490~Kでは$chi = 1 slash (4 a_0 times 10 "K") = 1.25 times 10^22 space "J"^(-1)$です。$T_"c"$から同じだけ離れていると、高温側の磁化率が低温側の2~倍になります。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [$T_"c"$での磁場への応答を、ランダウ理論で求め、平均場近似の結果と照らし合わせられること。], back: [#study-ref("qs5.3")[確認問題5.3]の転移点での応答])[
  #strong[(1)]　$T = T_"c"$では$a = 0$なので、最小の条件$2 a m + 4 b m^3 = h$は$4 b m^3 = h$です。したがって$m = (h slash (4 b))^(1 slash 3)$です。

  #strong[(2)]　$b = k_"B" T_"c" slash 12$を入れると
  $ m = (h / (4 k_"B" T_"c" slash 12))^(1 slash 3) = ((3 h) / (k_"B" T_"c"))^(1 slash 3) $
  で、確認問題5.3と一致します。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [エントロピーの展開から、奇数のべきが対称性で消えることと、平均場近似の自由エネルギーがランダウの形になることを確かめ、2~次転移では潜熱がないことを示せること。], back: [#study-ref("qin1")[入口テスト1]の対数の展開])[
  #strong[(1)]　$x = (1 + m) slash 2$、$1 - x = (1 - m) slash 2$なので
  $ s = ln 2 - (1 + m) / 2 ln (1 + m) - (1 - m) / 2 ln (1 - m) $
  です。ここで$ln ((1 plus.minus m) slash 2) = ln (1 plus.minus m) - ln 2$を使いました。$1 + m$に
  $ ln (1 + m) = m - m^2 / 2 + m^3 / 3 - m^4 / 4 + dots $
  をかけると
  $ (1 + m) ln (1 + m) = m + m^2 / 2 - m^3 / 6 + m^4 / 12 + dots $
  です。$m$を$-m$に置き換えた式が$(1 - m) ln (1 - m)$なので、足すと$m$と$m^3$の項が打ち消し合って
  $ (1 + m) ln (1 + m) + (1 - m) ln (1 - m) = m^2 + m^4 / 6 + dots $
  なので、$s = ln 2 - m^2 slash 2 - m^4 slash 12 - dots$です。$m$を$-m$にすると$s$の2~つの項が入れかわるだけなので、$s$は$m$の偶関数で、奇数のべきは打ち消し合います。

  上と下の向きの数を入れかえても状態数が変わらない、という対称性です（ステップ1）。

  #strong[(2)]　$f = f_0 - a_0^2 (T_"c" - T)^2 slash (4 b)$を$T$で微分して
  $ -(partial f) / (partial T) = -(dif f_0) / (dif T) - (a_0^2 (T_"c" - T)) / (2 b) $
  です。$T -> T_"c"$で2~つめの項は0になり、$T_"c"$より上のエントロピー$-upright(d) f_0 slash upright(d) T$とつながります。エントロピーがとばないので、潜熱$T Delta s$は0です。
]
]
