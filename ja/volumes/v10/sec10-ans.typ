#import "/template/physics.typ": *

#ans-chapter([第10節　時間と振動数])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [時間のフーリエ変換を符号に気をつけて計算すること。スペクトルの幅を読み、パーセバルの等式（積分の形）で確かめること。])[
  #strong[(1)]　$t < 0$ では $f = 0$ なので
  $ tilde(f)(omega) = integral_0^infinity upright(e)^(-gamma t \/ 2) upright(e)^(ii omega t) dif t = integral_0^infinity upright(e)^(-(gamma \/ 2 - ii omega) t) dif t = 1 / (gamma \/ 2 - ii omega) $
  です。スペクトルは、分母とその共役の積で
  $ |tilde(f)(omega)|^2 = 1 / ((gamma \/ 2)^2 + omega^2) = 1 / (omega^2 + gamma^2 \/ 4) $
  です。最大は $omega = 0$ の $4 \/ gamma^2$ で、その半分になるのは $omega^2 = gamma^2 \/ 4$、つまり $omega = plus.minus gamma \/ 2$ なので、幅は $gamma$ です。

  #strong[(2)]　$integral |f|^2 dif t = integral_0^infinity upright(e)^(-gamma t) dif t = 1 \/ gamma$ です。右辺は、$b = gamma \/ 2$ として $integral dif omega \/ (omega^2 + b^2) = pi \/ b$ なので
  $ integral_(-infinity)^infinity 1 / (omega^2 + gamma^2 \/ 4) (dif omega) / (2 pi) = 1 / (2 pi) times (2 pi) / gamma = 1 / gamma $
  で、等しくなります。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [時間の変換での微分の規則を部分積分で確かめ、空間との符号の違いを説明すること。続く時間と振動数の広がりの関係を、数で使うこと。])[
  #strong[(1)]　部分積分すると
  $ integral_(-infinity)^infinity (dif f) / (dif t) upright(e)^(ii omega t) dif t = [f upright(e)^(ii omega t)]_(-infinity)^infinity - integral_(-infinity)^infinity f (ii omega) upright(e)^(ii omega t) dif t = -ii omega tilde(f)(omega) $
  です（$|upright(e)^(ii omega t)| = 1$ で、$f -> 0$ なので、端の項は0です）。戻す式の成分は、空間では $upright(e)^(ii k x)$ で微分すると $ii k$ がかかり、時間では振動の約束の $upright(e)^(-ii omega t)$ で微分すると $-ii omega$ がかかるので、符号が逆になります。

  #strong[(2)]　角振動数の山の幅（0から0まで）は $4 pi \/ T$ なので、振動数では $2 \/ T$ です。$T = 0.10$~s なので、$2 \/ 0.10 = 20$~Hz です。440 Hz のまわりに、20 Hz ほどの広がりがあります。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [いつまでも続く振動のスペクトルを、デルタ関数で書くこと。うなりは強弱の変化で、その角振動数の成分があるわけではないことを、スペクトルで確かめること。])[
  #strong[(1)]　本文の「式を読む」のとおり、時間の変換で $upright(e)^(-ii omega_0 t)$ は $2 pi delta(omega - omega_0)$ に、$upright(e)^(ii omega_0 t)$ は $2 pi delta(omega + omega_0)$ に変わります。$cos omega_1 t$ は、この2つの和を2で割ったものなので、その変換は次のとおりです。
  $ pi [delta(omega - omega_1) + delta(omega + omega_1)] $
  $cos omega_2 t$ も同じなので
  $ tilde(f)(omega) = pi [delta(omega - omega_1) + delta(omega + omega_1) + delta(omega - omega_2) + delta(omega + omega_2)] $
  です。

  #strong[(2)]　含まれていません。変換は $omega = plus.minus omega_1, plus.minus omega_2$ の4点にだけ集中していて、$plus.minus |omega_1 - omega_2|$ には何もありません。うなりは、2つの成分が強め合ったり弱め合ったりすることによる、振れ幅のゆっくりした変化です。和を積に直すと
  $ cos omega_1 t + cos omega_2 t = 2 cos ((omega_1 - omega_2) t) / 2 cos ((omega_1 + omega_2) t) / 2 $
  で、振れ幅を決める因子 $cos((omega_1 - omega_2) t \/ 2)$ は、別の成分として足されているのではなく、かけ算で入っています。
]
]

#block(breakable:false)[
#answer("s10.4", [10.4], aim: [振れ幅の減り方から $gamma$ を読み、スペクトルの幅とQ値を求めること。])[
  #strong[(1)]　振れ幅は $upright(e)^(-gamma t \/ 2)$ で減るので、$gamma t \/ 2 = 1$ となる $t$ が 2.0 s です。したがって、減衰係数は $gamma = 2 \/ (2.0 "s") = 1.0 "1/s"$ です。スペクトルの山の幅は $gamma = 1.0$~rad/s で、振動数では
  $ gamma / (2 pi) = 1.0 / (2 pi) "Hz" approx 0.16 "Hz" $
  です。

  #strong[(2)]　$omega_0 = 2 pi times 440 "rad/s" approx 2.76 times 10^3 "rad/s"$ なので、Q値は
  $ omega_0 / gamma approx (2.76 times 10^3) / 1.0 approx 2.8 times 10^3 $
  です。440 Hz の音の高さが、0.16 Hz ほどの狭い範囲に決まっています。
]
]
