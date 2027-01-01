#import "/template/physics.typ": *

#ans-chapter([第2節　2次の摂動])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [2~次の補正を、行列要素とエネルギーの差から計算し、厳密な値の展開や、和の中の項の大きさと比べられること。], back: [#box[第1節]の#study-ref("read-1")[解説例「底を傾けた無限井戸」]、#study-ref("qs1.3")[確認問題1.3]])[
  #strong[(1)]　$Delta = E_2 - E_1$とすると、分母はそれぞれ$E_1 - E_2$、$E_2 - E_1$なので、2~次の補正は下の準位が$-v^2 slash Delta$、上の準位が$+v^2 slash Delta$です。厳密な値は
  $ E_plus.minus = (E_1 + E_2) / 2 plus.minus Delta / 2 sqrt(1 + (4 v^2) / Delta^2) $
  で、$sqrt(1 + u) approx 1 + u slash 2$を使うと
  $ E_plus.minus approx (E_1 + E_2) / 2 plus.minus (Delta / 2 + v^2 / Delta) $
  なので、$E_+ approx E_2 + v^2 slash Delta$、$E_- approx E_1 - v^2 slash Delta$で、一致します。

  #strong[(2)]　$chevron.l 2|hat(H)'|1 chevron.r = -16 F L slash (9 pi^2)$で、分母は$E_1^((0)) - E_2^((0)) = -3 E_1^((0))$なので
  $ (16 F L slash (9 pi^2))^2 / (-3 E_1^((0))) = -(256 F^2 L^2) / (243 pi^4 E_1^((0))) $
  です。

  #strong[(3)]　$phi_4$の項は、行列要素が$-32 F L slash (225 pi^2)$、分母が$E_1^((0)) - E_4^((0)) = -15 E_1^((0))$なので、$-(1024 F^2 L^2) slash (759375 pi^4 E_1^((0)))$です。$phi_2$の項との比は
  $ (1024 slash 759375) / (256 slash 243) approx 0.0013 $
  で、$phi_2$の項がほとんどすべてを占めます。行列要素が小さく、エネルギーの差も大きいからです。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [生成消滅演算子で行列要素を求め、2~次の補正を厳密な値の展開と比べられること。厳密な値の形から、高い次数の補正を見通せること。], back: [#box[第1節]ステップ5のばね定数の変更])[
  #strong[(1)]　$hat(x)^2 = (ell^2 slash 2)(hat(a) + hat(a)^dagger)^2$で、$|0 chevron.r$から$|2 chevron.r$へは$hat(a)^dagger hat(a)^dagger$の項だけが行き、$hat(a)^dagger hat(a)^dagger |0 chevron.r = sqrt(2) |2 chevron.r$です。よって$chevron.l 2|hat(x)^2|0 chevron.r = (ell^2 slash 2) sqrt(2) = ell^2 slash sqrt(2)$です。

  #strong[(2)]　行列要素は$(epsilon m omega^2 slash 2)(ell^2 slash sqrt(2)) = epsilon ℏ omega slash (2 sqrt(2))$で、分母は$-2 ℏ omega$なので
  $ E_0^((2)) = (epsilon^2 ℏ^2 omega^2 slash 8) / (-2 ℏ omega) = -epsilon^2 / 16 ℏ omega $
  です。$sqrt(1 + epsilon) approx 1 + epsilon slash 2 - epsilon^2 slash 8$から、厳密な値の$epsilon^2$の項は$(ℏ omega slash 2)(-epsilon^2 slash 8) = -epsilon^2 ℏ omega slash 16$で、一致します。

  #strong[(3)]　平方完成すると、厳密な値は$E_n = (n + 1 slash 2) ℏ omega - F^2 slash (2 m omega^2)$で、$F$についてちょうど2~次式です。$F$のべき級数としては、$F^3$以上の係数がすべて0なので、3~次以上の補正は0です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [上げ下げの並べ方を数えて$x^4$の行列要素を求め、1~次と2~次の補正を数値の値と比べられること。])[
  #strong[(1)]　$|0 chevron.r$から出て4歩で$|0 chevron.r$に戻る並べ方は、上上下下（係数$1 times sqrt(2) times sqrt(2) times 1 = 2$）と上下上下（係数1）の2~通りで、和は3です。$|4 chevron.r$へは上上上上だけで、係数は$1 times sqrt(2) times sqrt(3) times sqrt(4) = 2 sqrt(6)$です。

  #strong[(2)]　1~次の補正は$(3 beta ell^4 slash 4)(2 n^2 + 2 n + 1)$で、$n = 0$では$3 beta ell^4 slash 4$、$n = 1$では$15 beta ell^4 slash 4$です。間隔は
  $ E_1 - E_0 approx ℏ omega + 3 beta ell^4 = ℏ omega (1 + 3 g) $
  で、$beta > 0$なら間隔は広がります。

  #strong[(3)]　1~次までは$0.5 + 0.075 = 0.575$、2~次までは$0.575 - 2.625 times 0.01 approx 0.549$です。数値計算の値0.559との差は、1~次で約0.016、2~次で約0.010で、2~次までのほうが近くなっています。
]
]
