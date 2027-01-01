#import "/template/physics.typ": *

#ans-chapter([第7節　もつれ])

#answer("s7.1", [7.1], aim: [係数の行列式でもつれを見分け、基底を書き直して、向きごとの結果のそろい方を確率で求められること。], back: [第4節ステップ5、第7節ステップ1・2])[
  #strong[(1)]　1~つ目は係数がすべて$1 slash 2$で、行列式は$1 slash 4 - 1 slash 4 = 0$です。実際
  $ 1 / sqrt(2) (lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) times.o 1 / sqrt(2) (lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) $
  と積の形に書けるので、もつれていません。2~つ目は、$c_(arrow.t arrow.t) = c_(arrow.t arrow.b) = c_(arrow.b arrow.t) = 1 slash sqrt(3)$、$c_(arrow.b arrow.b) = 0$で、行列式は$0 - 1 slash 3 = -1 slash 3$と0でないので、積の形に近く見えても、もつれています。

  #strong[(2)]　$lr(|arrow.t chevron.r) = (lr(|+ chevron.r) + lr(|- chevron.r)) slash sqrt(2)$、$lr(|arrow.b chevron.r) = (lr(|+ chevron.r) - lr(|- chevron.r)) slash sqrt(2)$を代入すると
  $ lr(|arrow.t arrow.t chevron.r) = 1 / 2 (lr(|+ + chevron.r) + lr(|+ - chevron.r) + lr(|- + chevron.r) + lr(|- - chevron.r)) $
  $ lr(|arrow.b arrow.b chevron.r) = 1 / 2 (lr(|+ + chevron.r) - lr(|+ - chevron.r) - lr(|- + chevron.r) + lr(|- - chevron.r)) $
  なので、足して$sqrt(2)$で割ると$(lr(|+ + chevron.r) + lr(|- - chevron.r)) slash sqrt(2)$です。$z$の向きで測ると$arrow.t arrow.t$か$arrow.b arrow.b$、$x$の向きで測ると$+ +$か$- -$しか出ないので、どちらの向きでも結果はかならず同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　粒子2だけを$x$の向きの状態で書き直すと
  $ |0, 0 chevron.r = 1 / sqrt(2) (lr(|arrow.t chevron.r) (lr(|+ chevron.r) - lr(|- chevron.r)) / sqrt(2) - lr(|arrow.b chevron.r) (lr(|+ chevron.r) + lr(|- chevron.r)) / sqrt(2)) = 1 / 2 (lr(|class("normal", arrow.t) class("normal", +) chevron.r) - lr(|class("normal", arrow.t) class("normal", -) chevron.r) - lr(|class("normal", arrow.b) class("normal", +) chevron.r) - lr(|class("normal", arrow.b) class("normal", -) chevron.r)) $
  で、4~つの組はどれも確率$1 slash 4$です。$E = 1 slash 4 + 1 slash 4 - 1 slash 4 - 1 slash 4 = 0$で、$-cos 90 degree = 0$と合います。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [1重項の確率から相関と片方だけの確率を計算して信号を送れない理由を説明し、ベルの不等式が破れる向きの組と、破れの意味を言えること。], back: [第7節ステップ2・4、#study-ref("read-7")[解説例「直線の模型と1重項」]])[
  #strong[(1)]　和は$2 times 1 slash 2 sin^2 (theta slash 2) + 2 times 1 slash 2 cos^2 (theta slash 2) = 1$です。相関は
  $ E = sin^2 theta / 2 - cos^2 theta / 2 = - cos theta $
  です（倍角の公式$cos theta = cos^2 (theta slash 2) - sin^2 (theta slash 2)$）。

  #strong[(2)]　$P(+, +) + P(-, +) = 1 slash 2 sin^2 (theta slash 2) + 1 slash 2 cos^2 (theta slash 2) = 1 slash 2$で、$theta$、つまり$bold(a)$の選び方によりません。粒子2の側では、粒子1の向きをどう変えても半々の結果しか見えないので、向きの選び方で信号は送れません。

  #strong[(3)]　相関は
  $ E(bold(a), bold(b)) = E(bold(b), bold(c)) = -cos 45 degree = -sqrt(2) / 2, quad E(bold(a), bold(c)) = -cos 90 degree = 0 $
  です。左辺は$sqrt(2) slash 2 approx 0.71$、右辺は$1 - sqrt(2) slash 2 approx 0.29$で、左辺のほうが大きいので、不等式は破れています。実験でも量子力学の予言どおりに破れが見つかったので、結果が前もって決まっていて局所性が成り立つという考え方では、自然を説明できません。
]
]

#answer("s7.3", [7.3], aim: [前もって決まった値の模型で、完全な逆相関の条件を示し、ステップ4の手順で不等式を導き、積の形の状態の混ざりでは1重項の相関が出ないことを示せること。], back: [第7節ステップ3・4、第2節ステップ4の測定確率])[
  #strong[(1)]　$A B$はどれも$-1$以上なので、$A B + 1 >= 0$です。$sum_lambda p_lambda = 1$と$E(bold(a), bold(a)) = -1$から
  $ sum_lambda p_lambda (A(bold(a), lambda) B(bold(a), lambda) + 1) = -1 + 1 = 0 $
  で、0以上の数の和が0なので、$p_lambda > 0$の項はどれも$A B = -1$です。$A = plus.minus 1$なので$B = -A$です。

  #block(width:100%,breakable:false)[
  #strong[確認問題7.3　解答の続き]

  #strong[(2)]　方向$bold(a)$での結果を$A_a$と略記します。(1)の$B = -A$と、$A_b^2 = 1$から出る$A_a A_c = A_a A_b A_b A_c$を使うと
  $ E(bold(a), bold(b)) + E(bold(a), bold(c)) = - sum_lambda p_lambda (A_a A_b + A_a A_c) = - sum_lambda p_lambda A_a A_b (1 + A_b A_c) $
  です。$abs(A_a A_b) = 1$で、$1 + A_b A_c$は0以上なので、$sum_lambda p_lambda = 1$と$E(bold(b), bold(c)) = -sum_lambda p_lambda A_b A_c$から
  $ abs(E(bold(a), bold(b)) + E(bold(a), bold(c))) <= sum_lambda p_lambda (1 + A_b A_c) = 1 - E(bold(b), bold(c)) $
  ]
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　積の形の状態では、2~つの粒子の確率はそれぞれの確率の積なので、相関は、粒子1の$bold(a) dot bold(sigma)$の平均と、粒子2の$bold(b) dot bold(sigma)$の平均の積です。$chi_(bold(n))$では$chevron.l bold(sigma) chevron.r = bold(n)$、$chi_(-bold(n))$では$-bold(n)$なので、相関は$-(bold(a) dot bold(n))(bold(b) dot bold(n))$です。$bold(a)$、$bold(b)$、$bold(n)$の向きの角を$alpha$、$beta$、$phi$とすると
  $ (bold(a) dot bold(n))(bold(b) dot bold(n)) = cos (alpha - phi) cos (beta - phi) = 1 / 2 (cos (alpha - beta) + cos (alpha + beta - 2 phi)) $
  で、$phi$について平均すると2~つ目の項は0です。よって$E = -(cos theta) slash 2$で、$bold(a) = bold(b)$でも$E = -1 slash 2$にしかなりません。
  ]
]
