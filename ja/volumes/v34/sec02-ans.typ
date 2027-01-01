#import "/template/physics.typ": *

#ans-chapter([第2節　確率変数と分布])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [全体の確率が1になる条件から確率密度関数の定数を決め、区間の確率を積分で求められること。], back: [第1巻第5節の定積分])[
  #strong[(1)]　全体の確率が1なので
  $ integral_0^2 C x^2 dif x = C [x^3 / 3]_0^2 = (8 C) / 3 = 1 $
  で、$C = 3 slash 8$です。

  #strong[(2)]　$P(X <= 1) = integral_0^1 (3 slash 8) x^2 dif x = (3 slash 8) times (1 slash 3) = 1 slash 8$です。$X$は$[0, 2]$のどこかにあるので、$P(1 <= X <= 2) = 1 - 1 slash 8 = 7 slash 8$です（1~点$X = 1$の確率は0です）。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [指数分布で区間の確率を求め、条件付き確率と組み合わせられること。], back: [第1節ステップ4の条件付き確率])[
  #strong[(1)]　$T > t$となる確率は$upright(e)^(-t slash tau)$なので、$upright(e)^(-10 slash 10) = upright(e)^(-1) approx 0.368$です。

  #strong[(2)]　$P(5 <= T <= 15) = upright(e)^(-5 slash 10) - upright(e)^(-15 slash 10) approx 0.6065 - 0.2231 = 0.3834 approx 0.383$です。

  #strong[(3)]　$T > 20$ならば$T > 10$なので、2つの事象の共通部分は$T > 20$です。条件付き確率は$P(T > 20) slash P(T > 10) = upright(e)^(-2) slash upright(e)^(-1) = upright(e)^(-1) approx 0.368$で、(1)と同じです。10~s生き残った原子核も、新しい原子核と同じように崩壊します。原子核は「年をとらない」のです。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [単調な関数で確率変数を取り替え、確率密度関数を求められること。], back: [第1巻第6節の置換積分、第2巻第2節の指数関数])[
  #strong[(1)]　$0 < x < 1$で$y = x^2$は単調に増え、$x = sqrt(y)$、$dif x slash upright(d) y = 1 slash (2 sqrt(y))$です。$p_X = 1$なので
  $ p_Y (y) = 1 / (2 sqrt(y)) quad (0 < y < 1) $
  です。$integral_0^1 dif y slash (2 sqrt(y)) = [sqrt(y)]_0^1 = 1$で、全体の確率は1です。

  #strong[(2)]　$y = -tau ln x$は単調に減り、$0 < x < 1$が$0 < y < infinity$に移ります。$x = upright(e)^(-y slash tau)$なので
  $ p_Y (y) = 1 times abs((dif x) / (dif y)) = 1 / tau upright(e)^(-y slash tau) quad (y > 0) $
  で、平均寿命$tau$の指数分布です。
]
]
