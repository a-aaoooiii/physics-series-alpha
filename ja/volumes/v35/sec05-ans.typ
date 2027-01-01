#import "/template/physics.typ": *

#ans-chapter([第5節　温度の統計的な意味])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [エントロピーをエネルギーで微分して温度を求め、エネルギーと温度の関係と熱容量を出せること。], back: [第32巻第4節の熱容量、第4節ステップ2の気体定数])[
  #strong[(1)]　$S = a N k_"B" (ln E - ln (N epsilon))$なので
  $ 1 / T = (partial S) / (partial E) = (a N k_"B") / E, quad E = a N k_"B" T $
  です。

  #strong[(2)]　$upright(d) E slash upright(d) T = a N k_"B"$です。気体（$a = 3 slash 2$）では$(3 slash 2) N k_"B"$で、1~mol（$N = N_"A"$）なら$(3 slash 2) R approx 12.5$~J/Kです。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [温度の高い系から低い系へエネルギーが移ることを確かめ、熱平衡でのエネルギーの分け方とエントロピーの増加を求められること。])[
  #strong[(1)]　$N$~個の単振動では$T = E slash (N k_"B")$なので
  $ T_1 = (E slash 2) / (100 k_"B") = E / (200 k_"B"), quad T_2 = (E slash 2) / (300 k_"B") = E / (600 k_"B") $
  です。$T_1 > T_2$なので、エネルギーは集まり1から集まり2へ移ります。

  #strong[(2)]　熱平衡では$E_1 slash (100 k_"B") = E_2 slash (300 k_"B")$、$E_1 + E_2 = E$なので、$E_1 = E slash 4$、$E_2 = 3 E slash 4$です。エントロピーの変化は
  $ Delta S = 100 k_"B" ln (E slash 4) / (E slash 2) + 300 k_"B" ln (3 E slash 4) / (E slash 2) = (100 ln 1 / 2 + 300 ln 3 / 2) k_"B" $
  で、約$52.3 k_"B"$です。集まり1の減少分より集まり2の増加分のほうが大きく、全体では増えます。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [エネルギーの分け方の確率を山のまわりで展開し、ずれの相対的な大きさが$1 slash sqrt(N)$の程度であることを示せること。], back: [第1節ステップ4の山の幅、第2巻第4節のテイラー展開、第34巻第6節のガウス分布])[
  #strong[(1)]　$f(x) = N ln x + N ln (1 - x)$を微分すると$f'(x) = N slash x - N slash (1 - x)$で、$x = 1 slash 2$で0になります。

  #strong[(2)]　$f''(x) = -N slash x^2 - N slash (1 - x)^2$で、$x = 1 slash 2$では$-4 N - 4 N = -8 N$です。2次まで展開すると
  $ f(x) approx f(1 / 2) - 4 N (x - 1 / 2)^2 = f(1 / 2) - (x - 1 slash 2)^2 / (2 times 1 slash (8 N)) $
  なので、確率$ee^(f(x))$は、平均$1 slash 2$、分散$1 slash (8 N)$のガウス分布の形です。標準偏差は$1 slash sqrt(8 N)$で、$1 slash 2$で割った相対的な幅は
  $ (1 slash sqrt(8 N)) / (1 slash 2) = 1 / sqrt(2 N) $
  です。$N = 10^(20)$なら約$7 times 10^(-11)$で、エネルギーの分け方はほとんどゆらぎません。
]
]
