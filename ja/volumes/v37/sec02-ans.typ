#import "/template/physics.typ": *

#ans-chapter([第2節　常磁性])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [どの向きにも向ける磁気モーメントの向きの平均を、立体角の積分で求め、2~つの向きの模型とくらべられること。], back: [第5巻第7節の球座標、第2巻第4節のテイラー展開])[
  #strong[(1)]　$u = cos theta$とおくと$sin theta dif theta = -upright(d) u$なので、確率の和にあたる積分は
  $ z = integral_0^(2 pi) dif phi integral_(-1)^1 ee^(x u) dif u = 2 pi (ee^x - ee^(-x)) / x = (4 pi sinh x) / x $
  です。$chevron.l u chevron.r = (1 slash z) integral u ee^(x u) dif Omega = (upright(d) ln z) slash (upright(d) x)$なので、$ln z = ln (4 pi) + ln sinh x - ln x$を$x$で微分して、$chevron.l cos theta chevron.r = coth x - 1 slash x$です。

  #strong[(2)]　$x$が小さいとき、$cosh x approx 1 + x^2 slash 2$、$sinh x approx x (1 + x^2 slash 6)$なので、$x$の1次まで
  $ coth x approx 1 / x (1 + x^2 / 2)(1 - x^2 / 6) approx 1 / x (1 + x^2 / 3) = 1 / x + x / 3 $
  です。したがって$chevron.l cos theta chevron.r approx x slash 3$、$M approx n mu^2 B slash (3 k_"B" T)$で、$chi_"m" = mu_0 n mu^2 slash (3 k_"B" T)$です。温度に反比例する形は同じで、係数が本文の$1 slash 3$になります。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [常磁性の集まりのエントロピーを自由エネルギーから求め、$B slash T$だけで決まることを使って断熱消磁の温度と磁化のそろい方を見積もれること。], back: [第36巻第2節の自由エネルギーとエントロピー])[
  #strong[(1)]　モーメントは結晶の決まった場所にあって区別できるので、$Z = z^N = (2 cosh x)^N$、$F = -k_"B" T ln Z = -N k_"B" T ln (2 cosh x)$です。$B$を一定にすると$partial x slash partial T = -x slash T$です。
  $ S = -(partial F) / (partial T) = N k_"B" ln (2 cosh x) + N k_"B" T tanh x times (-x / T) = N k_"B" [ln (2 cosh x) - x tanh x] $
  です。

  #strong[(2)]　熱を出入りさせずにゆっくり変えると、エントロピーは一定です。$S$は$x$だけの関数なので、$B slash T$が一定に保たれ、磁場を弱めると温度も同じ割合で下がります。
  $T_"後" = 1.0$~K $times 0.010 slash 2.0 = 5.0 times 10^(-3)$~Kです。はじめの$x = mu B slash (k_"B" T) approx 1.34$は変わらないので、磁化は、はじめも終わりも飽和の値の$tanh 1.34 approx 0.87$~倍（87%）です。

  実際には、モーメント間の相互作用を無視できない温度まで冷えると、この見積もりは使えません。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [測った磁化率からキュリーの法則を確かめ、キュリー定数から磁気モーメントの大きさを求められること。])[
  #strong[(1)]　磁化率と温度の積を求めると
  $ 4.4 times 10^(-4) times 100 "K" = 4.4 times 10^(-2) "K", quad 2.2 times 10^(-4) times 200 "K" = 4.4 times 10^(-2) "K" $
  で等しいので、$chi_"m" = C slash T$に合っていて、$C = 4.4 times 10^(-2)$~Kです。

  #strong[(2)]　$C = mu_0 n mu^2 slash k_"B"$から
  $ mu = sqrt((C k_"B") / (mu_0 n)) = sqrt((4.4 times 10^(-2) times 1.381 times 10^(-23)) / (4 pi times 10^(-7) times 5.5 times 10^27)) space "A·m"^2 approx 9.4 times 10^(-24) space "A·m"^2 $
  で、電子1~つ分の大きさです。
]
]
