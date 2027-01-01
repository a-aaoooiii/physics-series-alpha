#import "/template/physics.typ": *

#ans-chapter([第1節　古典物理の破れ])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [古典的な原子が出す光の振動数を見積もり、とびとびの線と合わないことを、比熱と同じ考え方で説明できること。], back: [第28巻第5・#box[8節]の放射と減衰、第1節ステップ1])[
  #strong[(1)]　円周$2 pi r$を速さ$v$で1周するので、単位時間あたりの回転数は
  $ f = v / (2 pi r) = (2.2 times 10^6) / (2 pi times 5.3 times 10^(-11)) "Hz" approx 6.6 times 10^15 "Hz" $
  です。この振動数の光の波長は$c slash f approx 45$~nm（紫外線）です。

  #strong[(2)]　クーロン力が向心力なので
  $ (m v^2) / r = e^2 / (4 pi epsilon_0 r^2), quad v = sqrt(e^2 / (4 pi epsilon_0 m r)) prop r^(-1 slash 2) $
  です。したがって
  $ f = v / (2 pi r) prop r^(-1 slash 2) / r = r^(-3 slash 2) $
  です。半径が半分になると、$f$は$2^(3 slash 2) approx 2.8$~倍になります。

  #strong[(3)]　古典物理では、光を出して半径が連続に小さくなり、(2)から振動数も連続に上がるので、出る光はあらゆる振動数を含むはずです。実際の水素は、656~nm（$4.57 times 10^14$~Hz）などの決まった振動数の光しか出さないので、合いません。(1)の振動数とも、ずっと違います。比熱と同じく、電子のエネルギーもとびとびだと考えるほかありません。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [阻止電圧の測定から、プランク定数と仕事関数を求められること。])[
  #strong[(1)]　振動数は$f_1 = c slash (300 "nm") = 1.00 times 10^15$~Hz、$f_2 = c slash (400 "nm") = 7.50 times 10^14$~Hzです。$e V_0 = h f - W$をそれぞれの光について書き、差をとります。金属が同じなので仕事関数は消えます。
  $ e V_1 &= h f_1-W \ e V_2 &= h f_2-W \ e(V_1-V_2)&=h(f_1-f_2) $
  したがって
  $ h = (e (V_1 - V_2)) / (f_1 - f_2) = (1.60 times 10^(-19) times 1.03) / (2.50 times 10^14) "J·s" approx 6.59 times 10^(-34) "J·s" $
  です。

  #strong[(2)]　$h slash e = 1.03 slash (2.50 times 10^14)$~V·s $= 4.12 times 10^(-15)$~V·sなので
  $ W slash e = (h / e) f_1 - V_1 = (4.12 - 1.83) "V" = 2.29 "V", quad W = 2.29 "eV" $
  です。しきい振動数は$f_0 = W slash h = 2.29 slash (4.12 times 10^(-15))$~Hz $approx 5.56 times 10^14$~Hzで、波長は$c slash f_0 approx 540$~nmです。

  #strong[(3)]　阻止電圧は$K_"max" = h f - W$で決まるので、0.80~Vのまま変わりません。光子の数が2~倍になるので、単位時間に飛び出す電子の数も、集めた電子による電流も2~倍になります。

  同じ波長のまま光を強くしても、光子1~個のエネルギーは変わりません。電子の数が増えても、最も速い電子を止めるのに必要な電圧は変わらないのです。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [ド・ブロイ波長を、運動エネルギーから求められること。], back: [第1節ステップ4・5の光子と粒子の運動量])[
  #strong[(1)]　$K = e V$、$p = sqrt(2 m K) = sqrt(2 m e V)$なので
  $ lambda = h / sqrt(2 m e V) $
  です。ここで
  $ h / sqrt(2 m e) = (6.63 times 10^(-34)) / sqrt(2 times 9.11 times 10^(-31) times 1.60 times 10^(-19)) approx 1.23 times 10^(-9) $
  です。したがって$V$にボルトで表した数を入れると$lambda approx 1.23 slash sqrt(V)$~nmです。$lambda = 0.100$~nmにするには
  $ V = (1.23 / 0.100)^2 approx 151 $
  で、約151~Vです。

  #strong[(2)]　$K = 1.5 times 1.38 times 10^(-23) times 300$~J $= 6.21 times 10^(-21)$~Jなので
  $ lambda = h / sqrt(2 m K) = (6.63 times 10^(-34)) / sqrt(2 times 1.675 times 10^(-27) times 6.21 times 10^(-21)) "m" approx 1.45 times 10^(-10) "m" $
  です。原子の間隔と同じくらいです。

  #strong[(3)]　$p = 1.20 times 10^(-24) times 220$~kg·m/s $= 2.64 times 10^(-22)$~kg·m/sなので
  $ lambda = h / p = (6.63 times 10^(-34)) / (2.64 times 10^(-22)) "m" approx 2.5 times 10^(-12) "m" $
  です。運動量が(2)の中性子の約58~倍なので、波長は約58分の1で、分子の大きさ（約1~nm）よりずっと小さくなります。
]
]
