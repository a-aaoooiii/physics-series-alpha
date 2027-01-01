#import "/template/physics.typ": *

#ans-chapter([第7節　常微分方程式の数値解法])

#answer("s7.1", [7.1], aim: [オイラー法と2#sym.wj;次・4#sym.wj;次のルンゲ-クッタ法を手で計算し、オイラー法の誤差が$h$に比例することと、同じきざみ幅で誤差がどれだけちがうかを確かめられること。], back: [#box[第7節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$f = x$なので、1#sym.wj;段で$x$が$1 + h = 1.1$~倍になります。$x_1 = 1.1$、$x_2 = 1.21$です。正しい値$ee^(0.2) approx 1.221403$との差は$-0.0114$です。$h = 0.05$では$1.05^4 approx 1.215506$で、差は$-0.00590$です。$h$を半分にすると誤差は約$0.52$~倍で、ほぼ$h$に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k_1 = x_n$、$k_2 = x_n + (h slash 2) k_1 = 1.05 x_n$なので、$x_(n + 1) = x_n + h k_2 = 1.105 x_n$です。2#sym.wj;段で$1.105^2 = 1.221025$となり、誤差は$-3.8 times 10^(-4)$と、オイラー法の約30#sym.wj;分の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$f$は$t$によらないので
  $ k_1 & = 1, quad k_2 = 1 + 0.05 times 1 = 1.05 \
    k_3 & = 1 + 0.05 times 1.05 = 1.0525, quad k_4 = 1 + 0.1 times 1.0525 = 1.10525 $
  です。したがって
  $ x(0.1) approx 1 + 0.1 / 6 (1 + 2.1 + 2.105 + 1.10525) = 1 + 0.1 / 6 times 6.31025 approx 1.1051708 $
  で、$ee^(0.1)$との差は$-8.5 times 10^(-8)$だけです。
  ]
]

#answer("s7.2", [7.2], aim: [オイラー法でエネルギーと面積が1#sym.wj;段で$1 + h^2$~倍になることと、シンプレクティック・オイラー法が少しずれた量を正確に保つことを、式で確かめられること。], back: [#box[第7節]ステップ4〜6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$q' = q + h p$、$p' = p - h q$を2#sym.wj;乗して足すと
  $ q'^2 + p'^2 = q^2 + 2 h q p + h^2 p^2 + p^2 - 2 h q p + h^2 q^2 = (1 + h^2)(q^2 + p^2) $
  です。写像のヤコビアンは$1 dot 1 - h dot (-h) = 1 + h^2$なので、相空間の面積も1#sym.wj;段ごとに$1 + h^2$~倍に広がります。エネルギー$E$の軌道は面積$2 pi E$の円で、上の式から、この円は面積が$1 + h^2$~倍の円に移るので、エネルギーも$1 + h^2$~倍になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(1 + 10^(-4))^N = 2$から、$N = (ln 2) slash ln(1 + 10^(-4)) approx 6932$~段です。時刻は$t = N h approx 69.3$で、周期$2 pi$の約11~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$p' = p - h q$、$q' = q + h p' = (1 - h^2) q + h p$です。それぞれ計算すると
  $ q'^2 + p'^2 & = (1 - h^2 + h^4) q^2 - 2 h^3 q p + (1 + h^2) p^2 \
    -h q' p' & = h^2 (1 - h^2) q^2 - h (1 - 2 h^2) q p - h^2 p^2 $
  で、足すと$q^2 - h q p + p^2$になります。1#sym.wj;段の前と同じ値なので、軌道はこの式が一定の楕円の上にとどまります。
  ]
]

#answer("s7.3", [7.3], aim: [速度ベルレ法が面積を保つことを確かめて1#sym.wj;段進め、保たれる量$Q$からエネルギーのずれの上限を導き、4#sym.wj;次のルンゲ-クッタ法のたまるずれとくらべられること。], back: [#box[第7節]ステップ6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$V' = q$なので、1#sym.wj;段の式を整理すると
  $ q_1 = (1 - h^2 / 2) q + h p, quad p_1 = (1 - h^2 / 2) p - h (1 - h^2 / 4) q $
  です。ヤコビアンは
  $ (1 - h^2 / 2) (1 - h^2 / 2) - h times (-h (1 - h^2 / 4)) = 1 $
  で、面積は変わりません。$(q, p) = (1, 0)$、$h = 0.1$では
  $ p_(1 slash 2) & = 0 - 0.05 times 1 = -0.05, quad q_1 = 1 + 0.1 times (-0.05) = 0.995 \
    p_1 & = -0.05 - 0.05 times 0.995 = -0.09975 $
  です。正しい値は$(0.995004, -0.099833)$で、ずれは$q$が$-4.2 times 10^(-6)$、$p$が$8.3 times 10^(-5)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　はじめは$Q = 0.9975 times 1^2 + 0 = 0.9975$、1#sym.wj;段後は
  $ 0.9975 times 0.995^2 + 0.09975^2 = 0.98754994 + 0.00995006 = 0.9975 $
  で、変わりません。エネルギーは$E = (q^2 + p^2) slash 2 = (Q + (h^2 slash 4) q^2) slash 2$と書けます。$Q$が一定なら、$q^2$は$0$（$p$が最大のとき）から$Q slash (1 - h^2 slash 4)$（$p = 0$のとき）まで動くので、$E$は$Q slash 2$から$Q slash (2(1 - h^2 slash 4))$まで動きます。

  比は$1 slash (1 - h^2 slash 4) approx 1 + h^2 slash 4$で、相対的なずれは最大で$h^2 slash 4$ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$t h^5 slash 72 = h^2 slash 4$から$t = 18 slash h^3 = 1.8 times 10^4$で、周期$2 pi$の約2900~倍です。エネルギーは、それより短い時間では4#sym.wj;次のルンゲ-クッタ法のほうが正確で、長い時間では速度ベルレ法のほうが正確です（位置の位相のずれは、どちらの方法でも時間に比例してふえます）。
  ]
]
