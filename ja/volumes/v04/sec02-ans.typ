#import "/template/physics.typ": *

#ans-chapter([第2節　内積])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [内積を成分で計算し、なす角 $theta$ の $cos theta$ を求めること。単位ベクトルとの内積で向きの成分を取り出し、平行な部分と直交する部分に分けること。])[
  #strong[(1)]　$bold(A) dot bold(B) = 2 times 1 + (-1) times 2 + 2 times 2 = 4$ です。

  #strong[(2)]　大きさは $|bold(A)| = sqrt(4 + 1 + 4) = 3$、$|bold(B)| = sqrt(1 + 4 + 4) = 3$ です。(1) の内積を使って
  $ cos theta = (bold(A) dot bold(B)) / (|bold(A)| |bold(B)|) = 4 / (3 times 3) = 4 / 9 $
  です（$theta approx 64 degree$）。

  #strong[(3)]　$bold(A)$ の向きの単位ベクトルは $hat(bold(A)) = (2, -1, 2) \/ 3$ です。$bold(B)$ の $bold(A)$ の向きの成分は、(1) の内積を使って $bold(B) dot hat(bold(A)) = (bold(A) dot bold(B)) \/ 3 = 4 \/ 3$ です。平行な部分と直交する部分は
  $ bold(B)_parallel = 4 / 3 hat(bold(A)) = 4 / 9 (2, -1, 2) = (8 / 9, -4 / 9, 8 / 9) $
  $ bold(B)_perp = bold(B) - bold(B)_parallel = (1 - 8 / 9, 2 + 4 / 9, 2 - 8 / 9) = (1 / 9, 22 / 9, 10 / 9) $
  です。$bold(B)_perp dot bold(A) = (2 - 22 + 20) \/ 9 = 0$ なので、直交しています。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [直交の条件「内積が0」を式にして、未知の数を決めること。])[
  #strong[(1)]　内積は $3 - k + 2 k = 3 + k$ なので、$k = -3$ です。

  #strong[(2)]　$(1, 0, 0)$ との内積が0なので $a = 0$、$(0, 1, 1)$ との内積が0なので $b + c = 0$ です。大きさが1なので $a^2 + b^2 + c^2 = 2 b^2 = 1$ で、$b = plus.minus 1 \/ sqrt(2)$ です。求める単位ベクトルは $(0, 1 \/ sqrt(2), -1 \/ sqrt(2))$ と、その逆向きの $(0, -1 \/ sqrt(2), 1 \/ sqrt(2))$ の2つです。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [一定の力の仕事を $bold(F) dot Delta bold(r)$ で求め、変位と直交する力は仕事をしないことを説明すること。])[
  #strong[(1)]　変位は $Delta bold(r) = (5.0, 0, 0)$~m です。$bold(F)$ がする仕事は $30 times 5.0 = 150$~J、摩擦力がする仕事は $(-25) times 5.0 = -125$~J です。

  #strong[(2)]　重力 $(0, 0, -m g)$ も、床が押し上げる力 $(0, 0, N)$ も、$x$ 成分と $y$ 成分が0です。変位 $(5.0, 0, 0)$ との内積は、どちらも $0 times 5.0 + 0 + 0 = 0$ になります。2つの力は変位と直交しているので、仕事をしません。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [成分に戻らずに、内積の決まり（入れかえ、分配、実数倍）だけで式を変形すること。余弦定理と比べて、内積となす角の関係を自分で導くこと。])[
  #strong[(1)]　分配の決まりと入れかえの決まりから
  $ |bold(A) + bold(B)|^2 = (bold(A) + bold(B)) dot (bold(A) + bold(B)) = bold(A) dot bold(A) + bold(A) dot bold(B) + bold(B) dot bold(A) + bold(B) dot bold(B) = |bold(A)|^2 + |bold(B)|^2 + 2 bold(A) dot bold(B) $
  です。$bold(A)$ と $bold(B)$ が直交すると $bold(A) dot bold(B) = 0$ なので、$|bold(A) + bold(B)|^2 = |bold(A)|^2 + |bold(B)|^2$ です。$bold(A)$、$bold(B)$、$bold(A) + bold(B)$ は直角三角形を作るので、これは空間の直角三角形での三平方の定理です。

  #strong[(2)]　三角形の3辺の長さは $|bold(A)|$、$|bold(B)|$、$|bold(A) + bold(B)|$ で、長さ $|bold(A)|$ と $|bold(B)|$ の2辺がはさむ角が $pi - theta$ です。余弦定理と $cos (pi - theta) = -cos theta$ から
  $ |bold(A) + bold(B)|^2 = |bold(A)|^2 + |bold(B)|^2 - 2 |bold(A)| |bold(B)| cos (pi - theta) = |bold(A)|^2 + |bold(B)|^2 + 2 |bold(A)| |bold(B)| cos theta $
  です。(1) の式と比べると $2 bold(A) dot bold(B) = 2 |bold(A)| |bold(B)| cos theta$ なので、$bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta$ です。本文のステップ2（$bold(A) - bold(B)$ の三角形）と同じ結果になります。
]
]
