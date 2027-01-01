#import "/template/physics.typ": *

#ans-chapter([第2節　ファラデーの法則])

#answer("s2.1", [2.1], aim: [$N$ 回巻きのコイルの起電力を、磁束の変わる割合から求めること。流れた電荷の合計が、磁束の変化の量だけで決まり、変わる速さによらないことを確かめること。磁場が0の場所を通る輪にも、囲む磁束が変われば起電力が生まれることを確かめること。])[
  #strong[(1)]　コイルの面積は $pi times 0.050^2 approx 7.85 times 10^(-3)$~m² です。1回の輪を通る磁束は、0.10 s のあいだに $0.40 times 7.85 times 10^(-3) approx 3.14 times 10^(-3)$~Wb だけ減るので、起電力の大きさは
  $ abs(cal(E)) = N abs((dif Phi) / (dif t)) = 200 times (3.14 times 10^(-3)) / 0.10 approx 6.3 "V" $
  です。電流の大きさは $6.3 \/ 10 approx 0.63$~A です。

  #strong[(2)]　電流が 0.10 s 流れるので、電荷は $0.63 times 0.10 approx 6.3 times 10^(-2)$~C です。

  #strong[(3)]　時刻ごとの電流の大きさは $abs(cal(E)) \/ R = (N \/ R) abs(upright(d) Phi \/ upright(d) t)$ です。磁場が減り続けるあいだ、$upright(d) Phi \/ upright(d) t$ の符号は変わらないので、流れた電荷は
  $ integral (N / R) abs((dif Phi) / (dif t)) dif t = N / R abs(Delta Phi) $
  です。磁束の変化の量 $abs(Delta Phi)$ だけで決まり、どれだけの時間をかけて変えたかによりません。$N abs(Delta Phi) \/ R = 200 times 3.14 times 10^(-3) \/ 10 approx 6.3 times 10^(-2)$~C で、(2) と一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　輪を縁とする平らな円板を通る磁束は、磁場のある半径 5.0 cm の円の部分だけからなり、(1) の1回の輪と同じく 0.10 s のあいだに $3.14 times 10^(-3)$~Wb だけ減ります。1回巻きなので、起電力の大きさは
  $ abs(cal(E)) = (3.14 times 10^(-3)) / 0.10 approx 3.1 times 10^(-2) "V" $
  です。輪の上では磁場は0ですが、起電力を決めるのは、輪の上の磁場ではなく、輪を通る磁束の変わり方です。

  磁束が変わると、輪の上にも、1周の線積分が0でない誘導電場が生まれます（本文の#study-ref("read-4")[解説例「ソレノイドを囲む輪」]と同じ）。
  ]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [直線電流の磁場を長方形にわたって積分して磁束を求め、電流の増え方から起電力を求めること。磁束の符号と右ねじの約束から、電流の向きを決めること。])[
  #strong[(1)]　直線の導線を $y$ 軸にとり、電流が $+y$ の向きに流れ、長方形が $d <= x <= d + b$、$0 <= y <= a$ にあるとします。長方形の上の磁場は、大きさ $mu_0 I \/ (2 pi x)$ で、向きは $-bold(e)_z$ です（$bold(e)_y times bold(e)_x = -bold(e)_z$）。幅 $dif x$ の細い帯を通る磁束の大きさは $(mu_0 I \/ (2 pi x)) a dif x$ なので
  $ abs(Phi) = integral_d^(d + b) (mu_0 I a) / (2 pi x) dif x = (mu_0 I a) / (2 pi) ln (d + b) / d $
  です。最後に $I=k t$ を入れると
  $ abs(Phi) = (mu_0 k t a) / (2 pi) ln (d + b) / d $
  です。

  #strong[(2)]　$upright(d) I \/ upright(d) t = k$ なので、起電力の大きさは
  $ abs(cal(E)) = (mu_0 k a) / (2 pi) ln (d + b) / d $
  です。向きを決めるため、長方形を上から（$+z$ の側から）見て反時計回りにたどり、$hat(bold(n)) = bold(e)_z$ とします。

  磁場は $-bold(e)_z$ の向きなので $Phi = -(mu_0 I a \/ (2 pi)) ln ((d + b) \/ d)$ で、$I$ が増えると $Phi$ は減ります。$cal(E) = -upright(d) Phi \/ upright(d) t > 0$ なので、電流は反時計回りに流れます。

  反時計回りにたどると、導線に近い辺（$x = d$）は $-y$ の向きなので、電流は直線の導線の電流と逆向きです。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [磁場が変わる場合と、回路が動く場合の起電力を、どちらも磁束の変わり方から求めて比べること。電荷を押すものが、誘導電場と $bold(v) times bold(B)$ で違うことを説明すること。])[
  #strong[(1)]　(a) では、1回の輪を通る磁束は $Phi = B_0 S cos omega t$ なので
  $ cal(E) = -N (dif Phi) / (dif t) = N B_0 S omega sin omega t $
  です。(b) では、法線と磁場のなす角が $omega t$ なので、1回の輪を通る磁束は (a) と同じ式になり、起電力も同じ $N B_0 S omega sin omega t$ です。

  #strong[(2)]　(a) では、コイルは止まっていて、変わる磁場にともなう誘導電場が電荷を押します。(b) では、磁場は変わらず、誘導電場はありません。動くコイルの中の電荷が受ける力 $q bold(v) times bold(B)$ が電荷を押します。第1節の#study-ref("read-1")[解説例「回る長方形のコイル（発電機）」]と同じです。しくみは違いますが、起電力はどちらも、コイルを通る磁束の減る割合に等しくなります。
]
]
