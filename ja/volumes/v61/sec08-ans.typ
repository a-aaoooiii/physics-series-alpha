#import "/template/physics.typ": *

#ans-chapter([第8節　ハミルトン系のカオス])

#answer("s8.1", [8.1], aim: [可積分系の保存量と作用変数を求め、ポアンカレ断面の点の並び方を振動数の比から読めること。], back: [#box[第8節]ステップ2・3の作用変数と振動数の比])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~つの単振動は独立なので、それぞれのエネルギー
  $ E_1 = (p_1^2 + omega_1^2 q_1^2) / 2, quad E_2 = (p_2^2 + omega_2^2 q_2^2) / 2 $
  が保たれます。$(q_i, p_i)$の軌道は、横の半径$sqrt(2 E_i) slash omega_i$、縦の半径$sqrt(2 E_i)$の楕円です。面積を求めると
  $ pi times sqrt(2 E_i) / omega_i times sqrt(2 E_i) = (2 pi E_i) / omega_i $
  です。#h(1.2pt)$integral.cont p dif q$は楕円の面積なので、$J_i = (1 slash (2 pi)) times 2 pi E_i slash omega_i = E_i slash omega_i$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E_1$が一定なので、$(q_1, p_1)$の点は楕円$p_1^2 + omega_1^2 q_1^2 = 2 E_1$の上に並びます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　断面を横切るのは、2~つめの単振動の1~周期$T_2 = 2 pi slash omega_2$ごとです。そのあいだに、1~つめの単振動の角は$omega_1 T_2 = 2 pi omega_1 slash omega_2 = 2 pi times 5 slash 3$進みます。3~回横切ると$2 pi times 5$進んで元に戻るので、点は3~個です。$omega_2 slash omega_1 = sqrt(2)$なら、角の進みは$2 pi slash sqrt(2)$で、何回横切っても元に戻らないので、点は楕円の上に限りなく現れ、楕円を埋めていきます。
  ]
]

#answer("s8.2", [8.2], aim: [面積を保つ写像に引きこむ固定点がないことを行列式から説明し、固定点を分類して楕円点のまわりの回転の角を求め、連続な振り子と結びつけ、規則的な軌道とカオスの軌道を見分けられること。], back: [#box[第8節]ステップ4・5の標準写像])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　行列式は
  $ det mat(1 + K cos theta_n, 1; K cos theta_n, 1) = (1 + K cos theta_n) times 1 - 1 times K cos theta_n = 1 $
  なので、1~回写しても、小さな領域の面積は変わりません。まわりの点を引きこむ固定点があると、そのまわりの小さな領域は、くり返すうちに固定点へ縮み、面積が保たれることと合いません。

  したがって、安定な結節点や渦状点のような固定点はありません。固定点での行列のトレース（対角成分の和）は$2 + K cos theta$で、$(0, 0)$では$2 + K > 2$なので双曲点、$(pi, 0)$では$2 - K$で、$0 < K < 4$なら大きさが2より小さいので楕円点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(pi, 0)$での行列のトレースは$tau = 2 - K$です。固有値は$ee^(plus.minus ii alpha)$で、$2 cos alpha = tau$から$cos alpha = 1 - K slash 2$です。$K$が小さいとき、$cos alpha approx 1 - alpha^2 slash 2$なので、$alpha^2 slash 2 approx K slash 2$、つまり$alpha approx sqrt(K)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta_n = pi + xi_n$とおくと、$xi_(n + 1) - xi_n = p_(n + 1)$と$p_(n + 1)-p_n=-K sin xi_n$から
  $ xi_(n + 1) - 2 xi_n + xi_(n - 1) = -K sin xi_n approx -K xi_n $
  です。左辺は、時間1で刻んだ$dot.double(xi)$にあたるので、$dot.double(xi) approx -K xi$、つまり角振動数$sqrt(K)$の単振動（振り子の小さな振れ）です。

  $K$が十分小さいときの1~回あたりの回転角は約$sqrt(K)$ラジアンで、（2）の結果と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　規則的な軌道の点は、$theta$を1~周する曲線や、楕円点を囲む閉じた曲線の上に並び、いくらくり返しても、その曲線からはずれません。カオスの軌道の点は、1~本の曲線の上には並ばず、広がりのある領域（図8.2(a)では、双曲点のまわりの細い層）を不規則にうめていきます。
  ]
]

#answer("s8.3", [8.3], aim: [黄金比の連分数とフィボナッチ数による近似を調べ、KAM定理で黄金比のトーラスがもっともこわれにくい理由を説明できること。], back: [#box[第8節]ステップ7の振動数の比と有理数近似])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$phi^2 = (6 + 2 sqrt(5)) slash 4 = (3 + sqrt(5)) slash 2 = phi + 1$なので、$phi$でわって$phi = 1 + 1 slash phi$です。右辺の$phi$に、また$1 + 1 slash phi$を入れることをくり返すと、$phi = 1 + 1 slash (1 + 1 slash (1 + dots.c))$と、すべての段が1の連分数になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$phi approx 1.618034$です。
  - $k = 5$：$8 slash 5 = 1.6$、差$0.0180$、$1 slash (sqrt(5) times 25) approx 0.0179$
  - $k = 6$：$13 slash 8 = 1.625$、差$0.00697$、$1 slash (sqrt(5) times 64) approx 0.00699$
  - $k = 7$：$21 slash 13 approx 1.615385$、差$0.00265$、$1 slash (sqrt(5) times 169) approx 0.00265$
  - $k = 8$：$34 slash 21 approx 1.619048$、差$0.00101$、$1 slash (sqrt(5) times 441) approx 0.00101$
  どれも、差はほぼ$1 slash (sqrt(5) F_k^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　連分数を途中で打ち切ると、次の段の整数が大きいほど近似がよくなります。黄金比ではすべての段が1です。（2）で求めた近似の誤差は、分母を$n$とすると約$1 slash (sqrt(5) n^2)$です。同じ程度の分母で比べると、黄金比は特に近似しにくい数です。このため、対応するトーラスは小さな摂動でこわれにくいと考えられます。
  ]
]
