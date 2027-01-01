#import "/template/physics.typ": *

#ans-chapter([第6節　磁化])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [原子の中の電子の運動を電流の輪とみて磁気モーメントの大きさを求め、鉄が強く磁化したときの磁化と、中の磁場の大きさを見積もること。])[
  #strong[(1)]　電流の大きさは
  $ (e v) / (2 pi r) = (1.6 times 10^(-19) times 2.2 times 10^6) / (2 pi times 0.53 times 10^(-10)) approx 1.1 times 10^(-3) "A" $
  で、磁気モーメントの大きさは
  $ (e v r) / 2 = (1.6 times 10^(-19) times 2.2 times 10^6 times 0.53 times 10^(-10)) / 2 approx 9.3 times 10^(-24) space "A·m"^2 $
  です。

  #strong[(2)]　磁化は、1 m³ あたりの原子の数と、原子1個の磁気モーメントの積なので
  $ M approx 8.5 times 10^(28) times 2.2 times 9.3 times 10^(-24) approx 1.74 times 10^6 "A/m" $
  です。2桁で答えると $1.7 times 10^6$~A/m です。途中で丸めずに計算を続けると、長い円柱の中の磁場は $mu_0 M approx 1.257 times 10^(-6) times 1.74 times 10^6 approx 2.2$~T です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [薄い円板の磁化電流が縁だけを流れることを示し、遠くから見た磁気モーメントが「磁化と体積の積」になることを確かめること。])[
  #strong[(1)]　磁化は一様なので、内部の磁化電流はありません。上と下の面では法線が磁化と平行なので、面電流もありません。縁の側面（高さ $t$）に、面電流密度 $M$ の電流が、磁化と右手の関係の向きに回って流れます。合計の電流は $M t$ です。

  #strong[(2)]　半径 $a$ の輪を電流 $M t$ が流れているのと同じなので、磁気モーメントは $M t times pi a^2$ です。円板の体積は $pi a^2 t$ なので、磁化と体積の積に等しくなります。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [場所によって変わる磁化の内部の磁化電流と、表面の面電流を求め、全体として電流がつながっていることを確かめること。])[
  #strong[(1)]　
  $ op("rot") bold(M) = ((partial (k x)) / (partial y) - 0, thin 0 - (partial (k x)) / (partial x), thin 0) = (0, -k, 0) $
  です。成分が定数なので、発散は0です。

  #strong[(2)]　$x = 0$ の面では $bold(M) = bold(0)$ なので、面電流はありません。$x = d$ の面では、外向きの法線が $bold(e)_x$ で、$bold(M) = k d thin bold(e)_z$ なので
  $ bold(K)_upright(b) = k d thin bold(e)_z times bold(e)_x = k d thin bold(e)_y $
  です。内部を $-y$ の向きに流れる電流（厚さ $d$ で、幅あたり $k d$）と、面 $x = d$ を $+y$ の向きに流れる面電流（幅あたり $k d$）が、つり合っています。
]
]
