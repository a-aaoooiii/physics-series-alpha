#import "/template/physics.typ": *

#ans-chapter([第7節　ストレンジアトラクタ])

#answer("s7.1", [7.1], aim: [3~次元の力学系の固定点を求め、固有値の符号で安定性を判定し、3#sym.wj;次の固有方程式からホップ分岐の条件を導いて、軌道が体積0の集合に引きこまれることを説明できること。], back: [#box[第7節]ステップ1・2のローレンツ方程式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(x) = 0$から$y = x$、$dot(z) = 0$から$x^2 = b z$です。$dot(y) = 0$に入れると$x (r - 1 - z) = 0$なので、$x != 0$なら$z = r - 1$、$x = y = plus.minus sqrt(b (r - 1))$です。$r = 28$、$b = 8 slash 3$では$sqrt(72) approx 8.49$なので、$C_(plus.minus) approx (plus.minus 8.49, plus.minus 8.49, 27)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$z$の向きの固有値は$-b < 0$です。$x$・$y$の部分は$lambda^2 + (sigma + 1) lambda + sigma (1 - r) = 0$なので
  $ lambda = (-(sigma + 1) plus.minus sqrt((sigma + 1)^2 - 4 sigma (1 - r))) / 2 = (-(sigma + 1) plus.minus sqrt((sigma - 1)^2 + 4 sigma r)) / 2 $
  です。$r < 1$では$sigma (1 - r) > 0$なので、根号は$sigma + 1$より小さく、2~つとも負（3~つとも負で安定）です。$r > 1$では根号が$sigma + 1$より大きく、#h(1.2pt)$+$の方が正（鞍点で不安定）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda = ii omega$を入れると
  $ -ii omega^3 - a_2 omega^2 + ii a_1 omega + a_0 = 0 $
  です。実部から$a_0 = a_2 omega^2$、虚部から$omega (a_1 - omega^2) = 0$で、$omega != 0$なので$omega^2 = a_1$です。したがって$a_0 = a_1 a_2$です。代入すると$2 b sigma (r - 1) = b (sigma + r)(sigma + b + 1)$で、$b$でわって$r$について整理すると
  $ r (2 sigma - sigma - b - 1) = sigma (sigma + b + 1) + 2 sigma, quad r_"H" = (sigma (sigma + b + 3)) / (sigma - b - 1) $
  です。$sigma = 10$、$b = 8 slash 3$では$r_"H" = 10 times (47 slash 3) slash (19 slash 3) = 470 slash 19 approx 24.74$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$r = 28 > 1$なので、（2）から原点には正の固有値があり、鞍点で不安定です。$r = 28$は（3）の$r_"H" approx 24.74$より大きいので、ステップ2のとおり$C_(plus.minus)$も不安定です（実部が正の複素数の固有値の組をもちます）。安定な固定点がないので、不安定な固定点に入ってくる特別な軌道（$z$#sym.wj;軸の上から原点に近づく軌道など）を除けば、軌道は固定点に落ち着きません。一方、ステップ3から体積は$ee^(-13.67 t)$~倍に縮み続けるので、軌道が有界な範囲の中で近づいていく先は、体積0の集合です。
  ]
]

#answer("s7.2", [7.2], aim: [2~次元の写像の固定点を求め、行列式から面積の縮み方を求めて流れの体積の縮み方とくらべ、引きのばしと折りたたみで線の束ができることを説明できること。], back: [#box[第7節]ステップ5・6のリアプノフ指数と面積])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$y = b x$を入れると$x = 1 - a x^2 + b x$、つまり$a x^2 + (1 - b) x - 1 = 0$です。
  $ x = (-(1 - b) plus.minus sqrt((1 - b)^2 + 4 a)) / (2 a) = (-0.7 plus.minus sqrt(6.09)) / 2.8 $
  です。#h(1.2pt)$sqrt(6.09) approx 2.468$なので、$x approx 0.631$と$x approx -1.131$で、固定点は$(0.631, 0.189)$と$(-1.131, -0.339)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~回で$abs(-b) = 0.3$~倍なので、10~回では$0.3^10 approx 5.9 times 10^(-6)$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　体積は$ee^(-(sigma + 1 + b) t)$~倍で、$sigma + 1 + b approx 13.67$です。（2）と同じ倍率になる時間は、$ee^(-13.67 t) = 0.3^10$から
  $ t = (10 ln (1 slash 0.3)) / 13.67 approx (10 times 1.204) / 13.67 approx 0.88 $
  です。ローレンツ方程式の時間0.88で、エノン写像の10~回と同じだけ縮みます（時間1では$ee^(-13.67) approx 1.2 times 10^(-6)$~倍で、ステップ3の約$10^(-6)$~倍です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　面積は1~回ごとに0.3~倍になりますが、どの向きにも縮むわけではありません。1~つの向きには点の間隔がのび、もう1~つの向きにはそれより強く縮みます。のびた帯は有界な範囲に収まらないので、$x^2$の項で折り曲げられ、もとの範囲に重なって戻ります。これをくり返すと、帯は細く長くなりながら何重にも折り重なるので、点は1~本の線ではなく線の束の上に並び、拡大しても同じような束が現れます。
  ]
]

#answer("s7.3", [7.3], aim: [自己相似な集合で、箱の大きさと数の関係からボックス次元を求められること。], back: [#box[第7節]ステップ7と#study-ref("read-5")[解説例「カントール集合」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k$段目には長さ$4^(-k)$の区間が$2^k$~個残るので、$D = ln 2^k slash ln 4^k = ln 2 slash ln 4 = 1 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~回ごとに、長さが1/3の線分が4~本になるので、$k$段目には長さ$3^(-k)$の線分が$4^k$#sym.wj;本あります。$D = ln 4 slash ln 3 approx 1.26$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~回ごとに、辺の長さが1/2の三角形が3~つ残るので、$k$段目には1辺$2^(-k)$の三角形が$3^k$~個あります。$D = ln 3 slash ln 2 approx 1.58$です。
  ]
]
