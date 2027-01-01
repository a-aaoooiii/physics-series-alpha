#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [1~次元の力学系の固定点を求めて安定性と行き先を判定し、振動が起こらない理由を説明し、2~次元の保存系の固定点のまわりの軌道の形と、有界にとどまる条件を求められること。], back: [#box[第1節]ステップ3〜7と確認問題1.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固定点は$x = 0$、$1 slash 4$、$1$です。$f(x) = x (1 - x)(x - 1 slash 4)$を微分すると
  $ f'(x) = (1 - x)(x - 1 / 4) - x (x - 1 / 4) + x (1 - x) $
  で、$f'(0) = -1 slash 4 < 0$（安定）、$f'(1 slash 4) = 3 slash 16 > 0$（不安定）、$f'(1) = -3 slash 4 < 0$（安定）です。$0 < x < 1 slash 4$では$f < 0$なので、$x(0) = 0.2$からは0に近づきます。

  $1 slash 4 < x < 1$では$f > 0$なので、$x(0) = 0.3$からは1に近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　隣り合う固定点の間では$f$の符号が一定です。解の一意性から固定点を通り過ぎることもないので、途中で向きを変えて往復する運動は起こりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dot(x) = v$、$dot(v) = -x + x^3$です。$E = v^2 slash 2 + x^2 slash 2 - x^4 slash 4$は
  $ (dif E) / (dif t) = v (-x + x^3) + (x - x^3) v = 0 $
  で保たれます。固定点は$(0, 0)$と$(plus.minus 1, 0)$です。$(0, 0)$のまわりでは$E approx (v^2 + x^2) slash 2$で、軌道は円に近い閉じた曲線（渦心点）です。

  $(plus.minus 1, 0)$では、$x = plus.minus 1 + xi$とおくと$x^2 slash 2 - x^4 slash 4 approx 1 slash 4 - xi^2$なので、$E approx 1 slash 4 + v^2 slash 2 - xi^2$で、軌道は双曲線に近い鞍点です。$E = 1 slash 4$の曲線が鞍点を通るセパラトリクスです。

  有界にとどまるのは、$E < 1 slash 4$かつ$abs(x) < 1$の状態で、原点のまわりを往復します。$E > 1 slash 4$の状態と、$E < 1 slash 4$で$abs(x) > 1$の状態は、無限に遠くへ行きます。

  境目の$E = 1 slash 4$の曲線の上では、鞍点に近づく状態（#h(1.2pt)$abs(x) < 1$ではすべて）は有界で、鞍点から$abs(x) > 1$の側へ離れる状態は遠くへ行きます。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [非線形の2~次元の系で固定点を求め、トレースと行列式で分類し、鞍点に入ってくる軌道が行き先の境目になることを説明できること。], back: [#box[第2節]ステップ1〜5と確認問題2.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x (3 - x - 2 y) = 0$と$y (2 - x - y) = 0$から、$(0, 0)$、$(0, 2)$、$(3, 0)$と、$3 - x - 2 y = 0$、$2 - x - y = 0$を同時に満たす$(1, 1)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ヤコビ行列は
  $ J = mat(3 - 2 x - 2 y, -2 x; -y, 2 - x - 2 y) $
  です。
  - $(0, 0)$：対角が$3$、$2$で、$tau = 5$、$Delta = 6$、$tau^2 - 4 Delta = 1 > 0$の不安定な結節点です。
  - $(0, 2)$：1#sym.wj;行目$(-1, 0)$、2#sym.wj;行目$(-2, -2)$で、$tau = -3$、$Delta = 2$、$tau^2 - 4 Delta = 1 > 0$の安定な結節点です。
  - $(3, 0)$：1#sym.wj;行目$(-3, -6)$、2#sym.wj;行目$(0, -1)$で、$tau = -4$、$Delta = 3$、$tau^2 - 4 Delta = 4 > 0$の安定な結節点です。
  - $(1, 1)$：1#sym.wj;行目$(-1, -2)$、2#sym.wj;行目$(-1, -1)$で、$tau = -2$、$Delta = 1 - 2 = -1 < 0$の鞍点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x$だけが生き残る$(3,0)$と$y$だけが生き残る$(0,2)$が安定な固定点です。鞍点$(1,1)$に近づく2つの軌道と鞍点自体が両者の境界です。鞍点の近くでこの曲線は、負の固有値に対応する固有ベクトルに接します。境界上では両方の生き物が残ります。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [原点の型と厳密な周期解を確かめ、エネルギーの増減とポアンカレ-ベンディクソンの定理からリミットサイクルとその安定性を示し、平面でカオスが起こらない理由を説明できること。], back: [#box[第2節]ステップ5と#box[第3節]ステップ3・7・8])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v = dot(x)$として、原点のヤコビ行列は1#sym.wj;行目$(0, 1)$、2#sym.wj;行目$(-1, epsilon)$で、$tau = epsilon > 0$、$Delta = 1$です。原点は不安定で、$epsilon < 2$なら渦状点、$epsilon > 2$なら結節点です。$epsilon=2$では固有値1が重なり、独立な固有ベクトルは1~つです。$x = cos t$では$dot(x) = -sin t$で、$1 - x^2 - dot(x)^2 = 1 - cos^2 t - sin^2 t = 0$なので、式は$dot.double(x) + x = 0$になり、$x = cos t$はこれを満たします。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　式から$dot.double(x) + x = epsilon (1 - x^2 - dot(x)^2) dot(x)$なので
  $ (dif E) / (dif t) = dot(x) (dot.double(x) + x) = epsilon (1 - 2 E) dot(x)^2 $
  です。円の内側（$2 E < 1$）では$E$は減らず、外側では増えません。等号は$dot(x) = 0$となる瞬間だけです。

  たとえば$1 slash 4 <= x^2 + dot(x)^2 <= 4$の円環に入った軌道は外に出られず、円環の中に固定点はないので、ポアンカレ-ベンディクソンの定理から、円環の中に閉じた軌道があり、円環に入った軌道はそれに近づきます。

  円$x^2 + dot(x)^2 = 1$自身が軌道なので、ほかの軌道はこれを横切れず、円の内側か外側にとどまります。閉じた軌道を1~周すると$E$は元に戻るので、#h(1.2pt)$integral epsilon (1 - 2 E) dot(x)^2 dif t = 0$でなければならず、内側や外側の閉じた軌道はありえません。

  閉じた軌道は$E$が一定の$1 slash 2$の円だけなので、円環に入った軌道は内側からも外側からもこの円に近づき、円は安定なリミットサイクルです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平面では軌道が交わらず、閉じた曲線が内側と外側を分けるので、ポアンカレ-ベンディクソンの定理から、有界な軌道は固定点か閉じた軌道か、固定点とそれらを結ぶ軌道の組に近づくしかありません。くり返さずに不規則に動き続けるカオスの入る余地がないからです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [サドルノード分岐の点を求め、ヒステリシスを説明し、ホップ分岐で生まれるリミットサイクルの振幅と周期を求められること。], back: [#box[第4節]ステップ2・5・6と#study-ref("read-4")[解説例「直交座標で書いたホップ分岐」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$h = 0$では$x (1 - x^2) = 0$から、固定点は$x = 0$、#h(1.2pt)$plus.minus 1$です。$f'(x) = 1 - 3 x^2$から、$f'(0) = 1 > 0$で$x = 0$は不安定、$f'(plus.minus 1) = -2 < 0$で$x = plus.minus 1$は安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　サドルノード分岐では、2~つの固定点がぶつかるので、$f = h + x - x^3 = 0$と$f' = 1 - 3 x^2 = 0$が同時に成り立ちます。$x = plus.minus 1 slash sqrt(3)$を入れると$h = x^3 - x = minus.plus 2 slash (3 sqrt(3))$なので、分岐は$h = plus.minus 2 slash (3 sqrt(3)) approx plus.minus 0.385$で起こります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$h = -1$では固定点は1~つ（$x approx -1.32$）で、状態はそこにあります。$h$を上げると、状態は負の側の安定な固定点を追っていきますが、$h approx 0.385$でこの固定点が不安定な固定点とぶつかって消えるので、状態は正の側の安定な固定点（$x approx 1.15$）にとびうつり、$h = 1$では$x approx 1.32$になります。$h$を下げると、今度は正の側の固定点を追い、$h approx -0.385$まで残ってから、負の側（$x approx -1.15$）にとびうつります。行きと帰りでとぶ$h$がちがう、ヒステリシスです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$mu = 0.09$では、リミットサイクルの半径は$r^* = sqrt(mu) = 0.3$、周期は$2 pi slash 2 = pi approx 3.14$です。$mu -> 0$では、振幅は$sqrt(mu)$に比例して0に近づきますが、周期は$pi$（固有値の虚部2から決まる値）に近づき、有限のままです。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [断面に戻る写像と周期軌道の安定性を求め、分岐点の間隔から次の値を予想できますか。], back: [#box[第5節]ステップ2・3・6〜8と確認問題5.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(r) = r (1 - r)$はロジスティック成長と同じ形で、$r(t) = 1 slash (1 + (1 slash r_0 - 1) ee^(-t))$です。正の$x$#sym.wj;軸に戻るまでの時間は$2 pi$なので
  $ P(r) = 1 / (1 + (1 slash r - 1) ee^(-2 pi)) $
  です。$E = ee^(-2 pi)$とおいて微分すると
  $ P'(r) = E r^(-2) (1 + (r^(-1) - 1) E)^(-2), quad P'(1) = ee^(-2 pi) approx 1.9 times 10^(-3) $
  です。大きさが1より小さいので、固定点$r = 1$（リミットサイクル）は安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$f(1 slash 2) = r slash 4$で、2~回目は
  $ f(r / 4) = r / 4 r (1 - r / 4) = (r^2 (4 - r)) / 16 $
  です。これが$1 slash 2$になる条件は$r^3 - 4 r^2 + 8 = (r - 2)(r^2 - 2 r - 4) = 0$です。$r = 2$は$x = 1 slash 2$が固定点になる場合なので、2~周期の軌道になるのは、正の根$r = 1 + sqrt(5) approx 3.236$です。

  傾きの積は$f'(1 slash 2) f'(r slash 4)=0$です。最初の因子が0なので、2~回後のずれには1次の項が残りません。この周期軌道は安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　間隔は$1.23607$、$0.26249$、$0.05608$で、比は
  $ 1.23607 / 0.26249 approx 4.709, quad 0.26249 / 0.05608 approx 4.681 $
  です。比はファイゲンバウム定数$delta approx 4.669$に近づきます。次もこの比で縮むとすれば
  $ 3.55464 + 0.05608 / delta approx 3.55464 + 0.01201 approx 3.56665 $
  です。数値計算の結果3.56667とよく合います。

  間隔が等比数列のように縮むため、分岐点は有限の値$r_infinity approx 3.5699$に近づきます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [リアプノフ指数を計算して符号の意味を説明し、予測できる時間を見積もって、カオスとでたらめな運動のちがいを説明できること。], back: [#box[第6節]ステップ2〜5と確認問題6.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　不連続点を通らないので各点の傾きは2で、$lambda=ln 2$です。$x_0=0.b_1 b_2 b_3 dots$と2進法で書きます。2倍して整数部分を捨てるたびに、小数部の先頭の1けたが消えます。したがって$x_n=0.b_(n+1) b_(n+2) dots$です。39回後には$b_40$だけが分かります。40回後に既知のけたはすべて尽きます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　正の固定点は$x^*=1-1 slash 2.5=0.6$です。この点での傾きは$f'(x^*)=2.5(1-2 times 0.6)=-0.5$です。毎回同じ点を通るので、指数を定義する和の各項は同じ値です。
  $ lambda=lim_(N -> infinity) 1/N sum_(n=0)^(N-1) ln abs(-0.5)=ln 0.5 approx -0.69 $
  指数が負なので微小なずれは縮みます。傾きも負なので、固定点の左右を交互に移りながら、ずれの大きさが1~回ごとにほぼ半分になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　予報できる日数は$n approx (1 slash 0.5) ln 1000 approx 13.8$~日です。誤差を1/10にすると、$(1 slash 0.5) ln 10 approx 4.6$~日延びるだけです。この模型の式には偶然の要素がなく、同じ初めの状態からは同じ天気が出て、2週間ほど先までなら予報もできます。予報できなくなるのは、初めの状態のわずかな誤差が指数関数で育つからで、規則がないからではありません。これが、カオスとでたらめな運動のちがいです。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [散逸系で体積の縮み方を求め、自己相似な集合のボックス次元を計算し、リアプノフ指数からアトラクタの次元を見積もって、引きのばしと折りたたみを説明できること。], back: [#box[第7節]ステップ3・5・7・8と確認問題7.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　右辺の偏導関数の行列のトレースは
  $ (partial dot(x)) / (partial x) + (partial dot(v)) / (partial v) + (partial dot(phi)) / (partial phi) = 0 + (-gamma) + 0 = -gamma $
  で、どこでも一定なので、体積は$ee^(-gamma t)$~倍になります。$gamma = 0.2$、$t = 10$では$ee^(-2) approx 0.14$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　4隅を残す集合では、1~回ごとに1辺1/3の正方形が4~つ残るので、$k$~回目には1辺$3^(-k)$の正方形が$4^k$~個です。$D = ln 4 slash ln 3 approx 1.26$です。真ん中だけを取り除く集合では8~つ残るので、$D = ln 8 slash ln 3 approx 1.89$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$D = 2 + 0.5 slash 2.0 = 2.25$です。3~つの指数の和$-1.5$が体積の縮む速さで、体積は$ee^(-1.5 t)$で縮みます。それでも、正の指数の向きには近くの軌道が離れていきます。のびた部分は有界な範囲に収まるように折りたたまれ、負の指数の向きに強く押しつぶされます。これをくり返すので、アトラクタは層が何重にも重なった、体積0で次元が2と3のあいだの集合になり、縮むことと離れることが両立します。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [保存量から可積分性を説明し、標準写像の固定点とKAMトーラスの性質を調べられますか。], back: [#box[第8節]ステップ2・4・5・8と確認問題8.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　時刻を直接含まないハミルトニアン$H$は保存量です。自由度が1なので、この1つで可積分性の条件を満たします。軌道は等高線$H(q,p)=E$に沿います。固定点を含まないコンパクトな連結成分は閉曲線です。固定点やセパラトリクスは別に扱います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(pi, 0)$での行列のトレースは$tau = 2 - K$です。$K = 3$では$tau = -1$で、#h(1.2pt)$abs(tau) < 2$なので楕円点です。$cos alpha = tau slash 2 = -1 slash 2$から、固有値の偏角の大きさは$alpha = 2 pi slash 3$ラジアンです。$K = 5$では$tau = -3$で、#h(1.2pt)$abs(tau) > 2$なので双曲点です。固有値は$lambda + 1 slash lambda = -3$の解$(-3 plus.minus sqrt(5)) slash 2 approx -0.38$、#h(1.2pt)$-2.62$で、負なので、点は1~回ごとに反対側へとびながら、一方の向きに離れていきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2~自由度の系では、エネルギーが一定の面は3~次元で、トーラスは2~次元の面です。3~次元の中の閉じた面は内側と外側を分けるので、軌道はトーラスをこえられず、カオスの軌道は残ったトーラスのあいだに閉じこめられます。3~自由度では、エネルギー一定の面は5~次元で、トーラスは3~次元です。次元が2~つ低い集合は空間を分けられない（3~次元の空間の中の線のように、まわりをよけて通れる）ので、カオスの軌道はトーラスのあいだをぬって遠くへ移動できます（アーノルド拡散）。
  ]
]
