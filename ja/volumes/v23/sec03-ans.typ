#import "/template/physics.typ": *

#ans-chapter([第3節　偏光])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [成分を $cos$ にそろえて振幅の比と $delta$ を読み、偏光の形と回る向きを決めること。])[
  #strong[(1)]　$E_y = -E_x$ で、2成分の位相差は $delta = pi$ です。電場の先端は原点を通る直線上を動くので、$(1, -1)$ の向き、つまり $x$ 軸から $-45 degree$ の向きの直線偏光です。

  #strong[(2)]　$E_x = E_0 sin(k z - omega t) = E_0 cos(k z - omega t - pi \/ 2)$ です。$y$ 成分の位相は $x$ 成分より $pi \/ 2$ 遅れているので $delta = pi \/ 2$、振幅は等しいので、円偏光です。$x$ から $y$ へ向かう向き（$+z$ の側から見て反時計回り）、つまり進む向きに右ねじが進む向きに回ります。

  #strong[(3)]　$E_y = 2 E_0 cos(k z - omega t - pi \/ 2)$ で、$b = 2 a$、$delta = -pi \/ 2$ です。$x$、$y$ の向きの半径が $E_0$、$2 E_0$ の楕円偏光で、$sin delta < 0$ なので、$+z$ 側から見ると時計回りです。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [直線偏光を逆向きに回る2つの円偏光に分け、その位相の差が直線偏光の向きを決めることを説明すること。])[
  #strong[(1)]　右辺の成分を計算します。オイラーの公式から
  $ ee^(-ii alpha) + ee^(ii alpha) = 2 cos alpha, quad ii ee^(-ii alpha) - ii ee^(ii alpha) = -ii (ee^(ii alpha) - ee^(-ii alpha)) = -ii times 2 ii sin alpha = 2 sin alpha $
  なので、右辺は $(E_0 \/ 2)(2 cos alpha, 2 sin alpha, 0) = tilde(bold(E))$ です。

  #strong[(2)]　2つの円偏光の位相の差は $2 alpha$ です。位相の差を変えると、直線偏光の向き $alpha$ が、差の半分だけ回ります（砂糖水の中で偏光の向きが回るのは、このためです）。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [板の作用を複素振幅のベクトルで計算し、2成分の振幅が等しい直線偏光と円偏光が入れかわることを確かめること。偏光板を通った電場を求めること。])[
  #strong[(1)]　$y$ 成分の位相が $pi \/ 2$ 進むと、遅れ $delta$ は $pi \/ 2$ 減ります。時間因子が $ee^(-ii omega t)$ なので、複素振幅の $y$ 成分には $ee^(-ii pi \/ 2) = -ii$ がかかります。複素振幅は $(E_0 \/ sqrt(2))(1, -ii, 0)$ で、振幅 $E_0 \/ sqrt(2)$ の円偏光です。$delta = -pi \/ 2$ なので、$+z$ 側から見て時計回りです。

  #strong[(2)]　$(E_0 \/ sqrt(2))(1, -1, 0)$ は $(E_0 \/ sqrt(2))(1, ii, 0)$ になります。同じ振幅で、反時計回りの円偏光です。

  #strong[(3)]　$y$ 成分は $ii times (-ii) = 1$ なので $a (1, 1, 0)$ で、$45 degree$ の向きの、振幅 $sqrt(2) a$ の直線偏光です。(1) と (2) では入射光の両成分の振幅が等しかったので、板を通すと円偏光になりました。

  #strong[(4)]　$a (1, 1, 0) dot hat(bold(p)) = a (cos theta + sin theta) = sqrt(2) a cos(theta - 45 degree)$ なので、振幅は $sqrt(2) a abs(cos(theta - 45 degree))$ で、$theta = 135 degree$ では0です。4分の1波長板を外すと、投影した複素振幅は $a (cos theta + ii sin theta)$ です。絶対値は常に $a$ なので、偏光板を回しても光は消えません。
]
]
