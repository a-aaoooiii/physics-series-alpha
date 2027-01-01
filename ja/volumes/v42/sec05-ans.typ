#import "/template/physics.typ": *

#ans-chapter([第5節　角運動量の合成])

#answer("s5.1", [5.1], aim: [和と差の交換関係を比べ、$hat(bold(S))_1 dot hat(bold(S))_2$を昇降演算子で書いて$hat(S)^2$を計算できること。], back: [第4節ステップ3、第5節ステップ1・5])[
  #strong[(1)]　$hat(S)_(plus.minus) = hat(S)_x plus.minus ii hat(S)_y$を代入して展開します。
  $ hat(S)_(1 +) hat(S)_(2 -) &= hat(S)_(1 x) hat(S)_(2 x) + hat(S)_(1 y) hat(S)_(2 y) - ii hat(S)_(1 x) hat(S)_(2 y) + ii hat(S)_(1 y) hat(S)_(2 x) \
  hat(S)_(1 -) hat(S)_(2 +) &= hat(S)_(1 x) hat(S)_(2 x) + hat(S)_(1 y) hat(S)_(2 y) + ii hat(S)_(1 x) hat(S)_(2 y) - ii hat(S)_(1 y) hat(S)_(2 x) $
  足すと$ii$の項が消え、$2 (hat(S)_(1 x) hat(S)_(2 x) + hat(S)_(1 y) hat(S)_(2 y))$です。2で割って$hat(S)_(1 z) hat(S)_(2 z)$を足すと、$hat(bold(S))_1 dot hat(bold(S))_2$になります。

  #strong[(2)]　$hat(S)_(1 +)$も$hat(S)_(2 +)$も$lr(|arrow.t chevron.r)$を0にするので、(1)の2~つ目の項は0です。残りは
  $ hat(S)_(1 z) hat(S)_(2 z) lr(|arrow.t arrow.t chevron.r) = ℏ / 2 dot ℏ / 2 lr(|arrow.t arrow.t chevron.r) = ℏ^2 / 4 lr(|arrow.t arrow.t chevron.r) $
  です。$hat(S)^2 = hat(S)_1^2 + hat(S)_2^2 + 2 hat(bold(S))_1 dot hat(bold(S))_2$で、$hat(S)_1^2$と$hat(S)_2^2$はどちらも$3 ℏ^2 slash 4$を与えるので
  $ hat(S)^2 lr(|arrow.t arrow.t chevron.r) = (3 / 4 + 3 / 4 + 2 times 1 / 4) ℏ^2 lr(|arrow.t arrow.t chevron.r) = 2 ℏ^2 lr(|arrow.t arrow.t chevron.r) $
  です。$S (S + 1) = 2$なので$S = 1$です。

  #strong[(3)]　$hat(S)_(1 +) lr(|arrow.t chevron.r) = 0$なので$hat(S)_(1 +) hat(S)_(2 -)$の項は0、$hat(S)_(1 -) hat(S)_(2 +) lr(|arrow.t arrow.b chevron.r) = ℏ^2 lr(|arrow.b arrow.t chevron.r)$です。よって
  $ hat(bold(S))_1 dot hat(bold(S))_2 lr(|arrow.t arrow.b chevron.r) = - ℏ^2 / 4 lr(|arrow.t arrow.b chevron.r) + ℏ^2 / 2 lr(|arrow.b arrow.t chevron.r) $
  $ hat(S)^2 lr(|arrow.t arrow.b chevron.r) = 3 / 2 ℏ^2 lr(|arrow.t arrow.b chevron.r) + 2 (- ℏ^2 / 4 lr(|arrow.t arrow.b chevron.r) + ℏ^2 / 2 lr(|arrow.b arrow.t chevron.r)) = ℏ^2 (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) $
  です。結果が$lr(|arrow.t arrow.b chevron.r)$の定数倍ではないので、固有状態ではありません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$hat(bold(D)) = hat(bold(S))_1 - hat(bold(S))_2$では、違う粒子の項が消え、粒子2どうしの項は$(-1)^2 = 1$~倍なので$[hat(D)_x, hat(D)_y] = ii ℏ (hat(S)_(1 z) + hat(S)_(2 z))$で、$ii ℏ hat(D)_z = ii ℏ (hat(S)_(1 z) - hat(S)_(2 z))$と違います。
  ]
]

#pagebreak(weak:true)
#answer("s5.2", [5.2], aim: [1重項を別の向きの基底で書き直し、$hat(bold(S))_1 dot hat(bold(S))_2$の固有状態を使って時間発展と遷移の振動数を計算できること。], back: [第2節ステップ3、第5節ステップ4・5、#study-ref("qin3")[入口テスト3]])[
  #strong[(1)]　$lr(|arrow.t chevron.r) = (lr(|+ chevron.r) + lr(|- chevron.r)) slash sqrt(2)$、$lr(|arrow.b chevron.r) = (lr(|+ chevron.r) - lr(|- chevron.r)) slash sqrt(2)$を代入します。
  $ lr(|arrow.t arrow.b chevron.r) = 1 / 2 (lr(|+ + chevron.r) - lr(|+ - chevron.r) + lr(|- + chevron.r) - lr(|- - chevron.r)) $
  $ lr(|arrow.b arrow.t chevron.r) = 1 / 2 (lr(|+ + chevron.r) + lr(|+ - chevron.r) - lr(|- + chevron.r) - lr(|- - chevron.r)) $
  引くと$lr(|+ + chevron.r)$と$lr(|- - chevron.r)$が消え
  $ lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r) = -(lr(|+ - chevron.r) - lr(|- + chevron.r)) $
  です。1重項は$-(lr(|+ - chevron.r) - lr(|- + chevron.r)) slash sqrt(2)$で、$x$の向きでも2~つの成分はかならず逆向きです。

  #strong[(2)]　$lr(|arrow.t arrow.b chevron.r) = (|1, 0 chevron.r + |0, 0 chevron.r) slash sqrt(2)$と分けます。エネルギーは$E_1 = A ℏ^2 slash 4$、$E_0 = -3 A ℏ^2 slash 4$なので、時刻$t$の状態は
  $ |psi(t) chevron.r = 1 / sqrt(2) (ee^(-ii E_1 t slash ℏ) |1, 0 chevron.r + ee^(-ii E_0 t slash ℏ) |0, 0 chevron.r) $
  です。$chevron.l class("normal", arrow.b arrow.t)|1, 0 chevron.r = 1 slash sqrt(2)$、$chevron.l class("normal", arrow.b arrow.t)|0, 0 chevron.r = -1 slash sqrt(2)$なので
  $ chevron.l class("normal", arrow.b arrow.t)|psi(t) chevron.r = 1 / 2 (ee^(-ii E_1 t slash ℏ) - ee^(-ii E_0 t slash ℏ)) $
  で、$E_1 - E_0 = A ℏ^2$を使うと、確率は
  $ 1 / 4 abs(1 - ee^(ii A ℏ t))^2 = 1 / 4 (2 - 2 cos A ℏ t) = sin^2 ((A ℏ t) / 2) $
  です。2~つのスピンは、向きを入れかえながら行き来します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　光子1つのエネルギー$h f$が準位差$A ℏ^2$と等しいので、この差を$h$で割ります。
  $ f = (A ℏ^2) / h = (5.87 times 10^(-6) "eV") / (4.14 times 10^(-15) "eV·s") approx 1.42 times 10^9 "Hz" $
  で、約1420~MHzです。
  ]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [合成の規則で全体の量子数の値を並べ、状態の数がテンソル積の次元と合うことを確かめられること。], back: [第5節ステップ6の状態の数え方])[
  #strong[(1)]　$J$は$1 + 1 slash 2 = 3 slash 2$から$1 - 1 slash 2 = 1 slash 2$までなので、$J = 3 slash 2$、$1 slash 2$です。状態の数は$4 + 2 = 6$で、$3 times 2 = 6$と合います。

  #strong[(2)]　$J$は$2 + 2 = 4$から$0$までの$4$、$3$、$2$、$1$、$0$で、$9 + 7 + 5 + 3 + 1 = 25$です。

  #strong[(3)]　はじめの2~つを合成すると$1$と$0$です。$1$に$1 slash 2$を合成すると$3 slash 2$と$1 slash 2$、$0$に$1 slash 2$を合成すると$1 slash 2$です。全体は、$J = 3 slash 2$が1~つ、$J = 1 slash 2$が2~つで、状態の数は$4 + 2 + 2 = 8 = 2^3$です。
]
]
