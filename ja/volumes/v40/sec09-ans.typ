#import "/template/physics.typ": *

#ans-chapter([第9節　生成消滅演算子])

#answer("s9.1", [9.1], aim: [正準交換関係から生成消滅演算子の交換関係を導き、位置と運動量、ハミルトニアンを生成消滅演算子で書きかえられることと、固有値が負にならないことから、数演算子の固有値が$0, 1, 2, dots$に限られる理由を説明できること。], back: [第7節ステップ2の積の規則、第9節ステップ3〜5])[
  #strong[(1)]　1次の性質で4~つの交換子に分けると、$hat(x)$どうし、$hat(p)$どうしの交換子は0なので
  $ [hat(a), hat(a)^dagger] = 1 / 2 ([hat(x) / ell, -(ii ell) / ℏ hat(p)] + [(ii ell) / ℏ hat(p), hat(x) / ell]) = 1 / 2 (-ii / ℏ [hat(x), hat(p)] + ii / ℏ [hat(p), hat(x)]) $
  です。$[hat(x), hat(p)] = ii ℏ$、$[hat(p), hat(x)] = -ii ℏ$を入れると、$(1 slash 2)(1 + 1) = 1$です。

  #strong[(2)]　$hat(a) + hat(a)^dagger = sqrt(2) hat(x) slash ell$、$hat(a)^dagger - hat(a) = -sqrt(2) ii ell hat(p) slash ℏ$なので
  $ hat(x) = ell / sqrt(2) (hat(a) + hat(a)^dagger), quad hat(p) = (ii ℏ) / (sqrt(2) ell) (hat(a)^dagger - hat(a)) $
  です。

  #strong[(3)]　$[hat(a), hat(a)^dagger] = 1$から$hat(a)^dagger hat(a) = hat(a) hat(a)^dagger - 1$なので、$hat(H) = ℏ omega (hat(a) hat(a)^dagger - 1 + 1 slash 2) = ℏ omega (hat(a) hat(a)^dagger - 1 slash 2)$です。$hat(a) hat(a)^dagger = hat(N) + 1$なので、$hat(a) hat(a)^dagger |n chevron.r = (n + 1) |n chevron.r$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$hat(a) |nu chevron.r$のブラは$chevron.l nu|hat(a)^dagger$なので、規格化した$|nu chevron.r$では、$nu = chevron.l nu|hat(a)^dagger hat(a)|nu chevron.r$が$hat(a) |nu chevron.r$の大きさの2乗で、0以上です。$nu = 1 slash 2$なら、$hat(a) |nu chevron.r$の大きさの2乗は$1 slash 2$で0ではないので、$hat(a) |nu chevron.r$は固有値$-1 slash 2$の固有ケットになり（本文ステップ4）、固有値が負にならないことと矛盾します。したがって、固有値$1 slash 2$の固有ケットはありません。$hat(a)$をくり返しかけて止まれるのは、大きさの2乗が0になる固有値0に着いたときだけです。
  ]
]

#answer("s9.2", [9.2], aim: [位置と運動量を生成消滅演算子で書き、$n$を変えない項だけが期待値に残ることを使って、積分なしで期待値を求められること。], back: [第9節ステップ6・8の行列要素])[
  #strong[(1)]　$hat(p)^2 = -(ℏ^2 slash (2 ell^2)) (hat(a)^dagger - hat(a))^2$です。展開した$(hat(a)^dagger)^2$、$hat(a)^2$は$|n chevron.r$を$n plus.minus 2$に移すので、期待値に残るのは$-hat(a)^dagger hat(a) - hat(a) hat(a)^dagger$だけで
  $ chevron.l n|hat(p)^2|n chevron.r = ℏ^2 / (2 ell^2) (n + n + 1) = (n + 1 / 2) ℏ^2 / ell^2 = (n + 1 / 2) m ℏ omega $
  です（$ℏ slash ell^2 = m omega$）。運動エネルギーの期待値は$chevron.l p^2 chevron.r slash (2 m) = (n + 1 slash 2) ℏ omega slash 2 = E_n slash 2$です。

  #strong[(2)]　$hat(a) |0 chevron.r = 0$なので$(hat(a) + hat(a)^dagger) |0 chevron.r = |1 chevron.r$で、もう1~回かけると
  $ (hat(a) + hat(a)^dagger)^2 |0 chevron.r = hat(a) |1 chevron.r + hat(a)^dagger |1 chevron.r = |0 chevron.r + sqrt(2) |2 chevron.r $
  です。$hat(a) + hat(a)^dagger$はエルミートなので、$chevron.l 0|(hat(a) + hat(a)^dagger)^4|0 chevron.r$は、このケットの大きさの2乗で、$1 + 2 = 3$です。$hat(x)^4 = (ell^2 slash 2)^2 (hat(a) + hat(a)^dagger)^4$なので、$chevron.l 0|hat(x)^4|0 chevron.r = 3 ell^4 slash 4$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$hat(x)$と$hat(p)$は$n$を1~つずらすので、$chevron.l x chevron.r = chevron.l p chevron.r = 0$です。本文ステップ8と(1)から、$sigma_x^2 = (n + 1 slash 2) ell^2$、$sigma_p^2 = (n + 1 slash 2) ℏ^2 slash ell^2$で、$sigma_x sigma_p = (n + 1 slash 2) ℏ$です。
  ]
]

#answer("s9.3", [9.3], aim: [生成演算子を微分の形でかけて固有関数を作り、行列要素と重ね合わせの動きを計算できること。], back: [第8節ステップ5の時間発展、#study-ref("read-10")[解説例「重ね合わせの状態の振動」]])[
  #strong[(1)]　$y = x slash ell$で$hat(a)^dagger = (y - upright(d) slash upright(d) y) slash sqrt(2)$、$phi_0 = (sqrt(pi) ell)^(-1 slash 2) ee^(-y^2 slash 2)$です。本文ステップ7から$hat(a)^dagger phi_0 = sqrt(2) y phi_0$で、もう1~回かけると
  $ hat(a)^dagger (sqrt(2) y ee^(-y^2 slash 2)) = 1 / sqrt(2) (sqrt(2) y^2 - sqrt(2) (1 - y^2)) ee^(-y^2 slash 2) = (2 y^2 - 1) ee^(-y^2 slash 2) $
  です（$(y ee^(-y^2 slash 2))' = (1 - y^2) ee^(-y^2 slash 2)$）。$sqrt(2)$で割って、$phi_2 = (sqrt(pi) ell)^(-1 slash 2) (2 y^2 - 1) ee^(-y^2 slash 2) slash sqrt(2)$です。第39巻の式は$(8 sqrt(pi) ell)^(-1 slash 2) (4 y^2 - 2) ee^(-y^2 slash 2)$で、$2 slash sqrt(8) = 1 slash sqrt(2)$なので一致します。

  #strong[(2)]　本文ステップ8から、$chevron.l 1|hat(x)|0 chevron.r = ell slash sqrt(2) approx 3.2 times 10^(-12)$~mです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$hat(a) |0 chevron.r = 0$、$hat(a) |1 chevron.r = |0 chevron.r$から、期待値は$chevron.l psi|hat(a)|psi chevron.r = ii slash 2$です。#box[#study-ref("read-10")[解説例「重ね合わせの状態の振動」]]と同じく$hat(a)_"H" = hat(a) ee^(-ii omega t)$なので、$chevron.l a chevron.r_t = (ii slash 2) ee^(-ii omega t)$で
  $ chevron.l x chevron.r_t = ell / sqrt(2) (chevron.l a chevron.r_t + chevron.l a chevron.r_t^*) = ell / sqrt(2) sin omega t, quad chevron.l p chevron.r_t = (ii ℏ) / (sqrt(2) ell) (chevron.l a chevron.r_t^* - chevron.l a chevron.r_t) = ℏ / (sqrt(2) ell) cos omega t $
  です（$ii ee^(-ii omega t) + med "共役" med = 2 sin omega t$、$-ii ee^(ii omega t) - ii ee^(-ii omega t) = -2 ii cos omega t$）。$chevron.l p chevron.r = m upright(d) chevron.l x chevron.r slash upright(d) t$も#box[成り立っています]（$m omega ell = ℏ slash ell$）。
  ]
]
