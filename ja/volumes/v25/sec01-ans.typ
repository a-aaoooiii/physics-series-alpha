#import "/template/physics.typ": *

#ans-chapter([第1節　複素平面])

#answer("s1.1", [1.1], aim: [極形式への書きかえと、「長さのかけ算・偏角の足し算」で積と商を求めること。$x + upright(i) y$ の形の計算と一致することを確かめること。])[
  #strong[(1)]　$z_1 = 1 + upright(i)$ は、絶対値 $sqrt(1 + 1) = sqrt(2)$、偏角 $pi \/ 4$（実部と虚部が等しく、どちらも正）なので $z_1 = sqrt(2) thin upright(e)^(upright(i) pi \/ 4)$ です。$z_2 = sqrt(3) - upright(i)$ は、絶対値 $sqrt(3 + 1) = 2$、偏角は $cos theta = sqrt(3) \/ 2$、$sin theta = -1 \/ 2$ から $-pi \/ 6$ なので $z_2 = 2 upright(e)^(-upright(i) pi \/ 6)$ です。

  #strong[(2)]　#strong[積]：極形式では
  $ z_1 z_2 = sqrt(2) dot 2 thin upright(e)^(upright(i)(pi\/4 - pi\/6)) = 2 sqrt(2) thin upright(e)^(upright(i) pi \/ 12) $
  です。$x + upright(i) y$ の形では、展開して $upright(i)^2 = -1$ を使うと
  $ (1 + upright(i))(sqrt(3) - upright(i)) = sqrt(3) - upright(i) + sqrt(3) upright(i) + 1 = (sqrt(3) + 1) + (sqrt(3) - 1) upright(i) $
  です。その絶対値の2乗は $(sqrt(3) + 1)^2 + (sqrt(3) - 1)^2 = (4 + 2 sqrt(3)) + (4 - 2 sqrt(3)) = 8$ なので、絶対値は $2 sqrt(2)$ で、一致します。

  #strong[商]：極形式では
  $ z_1 / z_2 = (sqrt(2))/2 thin upright(e)^(upright(i)(pi\/4 + pi\/6)) = 1/(sqrt(2)) thin upright(e)^(5 pi upright(i) \/ 12) $
  です。$x + upright(i) y$ の形では、分母の共役 $sqrt(3) + upright(i)$ を分子と分母にかけて
  $ (1 + upright(i))/(sqrt(3) - upright(i)) = ((1 + upright(i))(sqrt(3) + upright(i)))/((sqrt(3))^2 + 1) = ((sqrt(3) - 1) + (sqrt(3) + 1) upright(i))/4 $
  です。分子の絶対値の2乗は、積のときと同じ計算で
  $ (sqrt(3) - 1)^2 + (sqrt(3) + 1)^2 = (4 - 2 sqrt(3)) + (4 + 2 sqrt(3)) = 8 $
  です。分母は4なので、絶対値は $sqrt(8) \/ 4 = 1 \/ sqrt(2)$ で、一致します。

  #colbreak()
  #strong[確認問題 1.1　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　矢印の先の点の座標は、次のとおりです。
  $ z_1 : (1, 1), quad z_2 : (sqrt(3), -1) approx (1.73, -1), quad overline(z_1) : (1, -1) $
  $ z_1 z_2 : (sqrt(3) + 1, sqrt(3) - 1) approx (2.73, 0.73), quad z_1 - z_2 : (1 - sqrt(3), 2) approx (-0.73, 2) $
  $z_1 - z_2$ は、$z_2$ の矢印の先から $z_1$ の矢印の先へ向かう矢印を、根元が原点に来るように平行移動したものです。

  $overline(z_1)$ は、$z_1$ を実軸で折り返したものです。

  $z_1 z_2$ は、$z_1$ に $z_2 = 2 upright(e)^(-upright(i) pi \/ 6)$ をかけたものなので、$z_1$ の矢印を#strong[時計回りに $30 degree$] 回し、#strong[2倍]したものです。

  図でも、$z_1$ の偏角 $45 degree$ から $z_1 z_2$ の偏角 $15 degree$ へ時計回りに $30 degree$ 回り、長さは $sqrt(2)$ から $2 sqrt(2)$ へ2倍になっています。
  ]
]

#pagebreak(weak:true)
#answer("s1.2", [1.2], aim: [$n$ 乗根を、極形式の「長さは $n$ 乗、偏角は $n$ 倍」から求めること。複素数の和を矢印の足し算として読み、正六角形の対称性が和を0にすることを見ること。])[
  #strong[(1)]　$z = r upright(e)^(upright(i) theta)$ とすると $z^6 = r^6 upright(e)^(6 upright(i) theta)$ です。これが $1 = upright(e)^(2 pi upright(i) k)$（$k$ は整数）に等しいので、$r^6 = 1$ から $r = 1$、$6 theta = 2 pi k$ から $theta = pi k \/ 3$ です。$k = 0, 1, dots, 5$ で、異なる6つの数が出ます（$k = 6$ からは同じ数のくり返しです）。
  $ 1, quad 1/2 + (sqrt(3))/2 upright(i), quad -1/2 + (sqrt(3))/2 upright(i), quad -1, quad -1/2 - (sqrt(3))/2 upright(i), quad 1/2 - (sqrt(3))/2 upright(i) $
  どれも単位円の上にあり、偏角が $60 degree$ ずつ違うので、#strong[正六角形]の頂点に並びます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　計算：実部と虚部の和は、それぞれ
  $ 1 + 1/2 - 1/2 - 1 - 1/2 + 1/2 = 0, quad (sqrt(3))/2 + (sqrt(3))/2 - (sqrt(3))/2 - (sqrt(3))/2 = 0 $
  なので、和は0です。

  矢印の図：6つの数は、原点から長さ1で、$60 degree$ ずつ向きの違う6本の矢印です。この6本を順につなぐと（1本目の先に2本目の根元を置き、これをくり返すと）、1辺1の正六角形を1周して出発点に戻ります。

  矢印の先が出発点に戻るので、和は0です。この正六角形と、単位円の上に6つの根を並べた正六角形は、大きさが同じで位置が違います。

  回転でも説明できます。和を $S$ とし、6つの数のそれぞれに $upright(e)^(pi upright(i) \/ 3)$ をかけると、6本の矢印はそろって $60 degree$ 回り、6つの数の組は全体として同じ組に戻ります。

  だから $upright(e)^(pi upright(i) \/ 3) S = S$ で、$upright(e)^(pi upright(i) \/ 3) != 1$ なので $S = 0$ です。

  6つの数の絶対値の和は6なのに、和の絶対値は0です。よくある誤解の囲みのとおり、和の絶対値は、絶対値の和とは限りません。
  ]
]

#pagebreak(weak:true)
#answer("s1.3", [1.3], aim: [同じ角振動数の振動をまとめて1つの複素振幅で表すこと。時間微分が「$-upright(i) omega$ をかける」ことだと確かめること。])[
  #strong[(1)]　本文の式で $a = 3$、$b = 4$ として、$A = 3 + 4 upright(i)$ です。確かめると
  $ (3 + 4 upright(i))(cos omega t - upright(i) sin omega t) = 3 cos omega t + 4 sin omega t + upright(i)(4 cos omega t - 3 sin omega t) $
  で、実部は $3 cos omega t + 4 sin omega t$ です。振幅は $|A| = sqrt(9 + 16) = 5$、位相 $alpha$ は $cos alpha = 3 \/ 5$、$sin alpha = 4 \/ 5$ を満たす角（約 $53 degree$）です。$tan alpha = 4 \/ 3$ だけでは、約 $53 degree$ と約 $-127 degree$ の2つが残るので、$cos alpha$ と $sin alpha$ の符号で決めます。

  #strong[(2)]　$-upright(i) omega A = -upright(i) omega (3 + 4 upright(i)) = 4 omega - 3 omega upright(i)$ です。これを (1) と同じ形で使うと、実部は
  $ op("Re")[(4 omega - 3 omega upright(i)) upright(e)^(-upright(i) omega t)] = 4 omega cos omega t - 3 omega sin omega t $
  です（本文の式で $a = 4 omega$、$b = -3 omega$ としたもの）。いっぽう、ふつうに微分すると
  $ (dif)/(dif t) (3 cos omega t + 4 sin omega t) = -3 omega sin omega t + 4 omega cos omega t $
  で、一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$omega = 2$ なら $-upright(i) omega A = -2 upright(i)(3 + 4 upright(i)) = 8 - 6 upright(i)$ です。$A$ は点 $(3, 4)$ を、$-upright(i) omega A$ は点 $(8, -6)$ を指す矢印です。長さは $|A| = 5$ と $|8 - 6 upright(i)| = sqrt(64 + 36) = 10$ で、ちょうど $omega = 2$ 倍です。2本の矢印の内積は $3 dot 8 + 4 dot (-6) = 0$ なので、直交しています。$A$ の偏角は約 $53 degree$、$8 - 6 upright(i)$ の偏角は約 $-37 degree$ で、時計回りに $90 degree$ 回っています。
  ]
]
