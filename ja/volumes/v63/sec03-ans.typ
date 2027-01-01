#import "/template/physics.typ": *

#ans-chapter([第3節　実験の記録と図])

#answer("s3.1", [3.1], aim: [不確かさを1〜2~けたに丸め、値をその桁にそろえ、必要なら10のべきで書けること。], back: [#box[第3節]ステップ1・2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　不確かさは、1~けたにすると$0.04$です。値をその桁（小数第2位）まで丸めると、結果は$g = (9.82 plus.minus 0.04) space "m/s"^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　不確かさの最初の数字が1なので、2~けたで$0.16$です。値を小数第2位まで丸めて、$lambda = (589.29 plus.minus 0.16) "nm"$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　不確かさは最初の数字が1なので2~けたで$0.12 times 10^(-3)$です。値は$4.5623 times 10^(-3)$なので、同じ桁まで丸めて$x = (4.56 plus.minus 0.12) times 10^(-3)$です。
  ]
]

#set text(size:11.4pt)
#set par(leading:1.5em)
#answer("s3.2", [3.2], aim: [かけ算・わり算と足し算・引き算の桁の目安を使い、かけ算の目安を相対的な不確かさから説明できること。], back: [#box[第3節]ステップ3・4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$2.50 times 3.1416 = 7.854$、$7.854 slash 0.0130 approx 604.2$です。いちばん少ない有効数字は3~けた（2.50と0.0130）なので、$604$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$125.6 + 0.47 - 3.1 = 122.97$です。いちばん粗い位は小数第1位（125.6と3.1）なので、$123.0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　12.3の不確かさをおよそ$plus.minus 0.05$とすると、相対的な不確かさは$0.05 slash 12.3 approx 0.4 %$です。4.567は$0.0005 slash 4.567 approx 0.01 %$です。#box[第2節]のとおり2#sym.wj;乗で足すと、積の相対的な不確かさは$sqrt(0.4^2 + 0.01^2) % approx 0.4 %$で、大きいほうでほぼ決まります。積56.17の0.4%は約0.2なので、小数第1位があやしくなり、56.2の3~けたで十分です。けた数の少ないほうの相対的な不確かさが積を決めるので、けた数をそろえる目安になります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s3.3", [3.3], aim: [べきの関係を両対数で直線にし、2#sym.wj;点の傾きからべきを見積もり、グラフの軸を正しく書き、あとから再現できる記録を残せること。], back: [#box[第3節]ステップ5〜8])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　両辺の対数をとると$ln I = n ln d + ln C$なので、$ln d$と$ln I$のあいだは、傾き$n$、切片$ln C$の直線です。両対数のグラフは、目盛りが対数で等間隔なので、そのまま直線になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　両はしの2#sym.wj;点$(0.10, 412)$、$(0.80, 6.3)$から
  $ n = (ln (6.3 slash 412)) / (ln (0.80 slash 0.10)) = (ln 0.0153) / (ln 8) approx (-4.18) / 2.08 approx -2.0 $
  です。明るさは距離の2#sym.wj;乗に反比例しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　横軸は「$d$ / m」と書き、0.1から1までの対数の目盛りにします。縦軸は「$I$（任意の単位）」と書き、1から1000までの対数の目盛りにします。点は印でかき、不確かさがわかれば誤差棒をつけ、点を結ばずに傾き$-2$の直線を重ねます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　たとえば次の3~つです。① 測ったままの$d$と$I$の値（単位と、$d$を電球のどこから測ったかもそえる）。② 使った器具（明るさを測った計器の型番と目盛りのきざみ、ものさしの目盛りのきざみ、説明書の精度）。③ 測った日付と条件（部屋の明かりを消したかなど、まわりの光）。まちがえた読みも消さずに残し、計算に使った式やプログラムも残します。
  ]
]
