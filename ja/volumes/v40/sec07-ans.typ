#import "/template/physics.typ": *

#ans-chapter([第7節　交換関係])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [正準交換関係と積の規則だけで交換子を計算し、ポアソン括弧との$ii ℏ$~倍の対応を確かめられること。], back: [#study-ref("qin4")[入口テスト4]のポアソン括弧、第7節ステップ2])[
  #strong[(1)]　積の規則$[hat(A) hat(B), hat(C)] = hat(A) [hat(B), hat(C)] + [hat(A), hat(C)] hat(B)$で、$hat(A) = hat(B) = hat(x)$、$hat(C) = hat(p)^2$とおき、本文の$[hat(x), hat(p)^2] = 2 ii ℏ hat(p)$を使うと
  $ [hat(x)^2, hat(p)^2] = hat(x) (2 ii ℏ hat(p)) + (2 ii ℏ hat(p)) hat(x) = 2 ii ℏ (hat(x) hat(p) + hat(p) hat(x)) $
  です。

  #strong[(2)]　$hat(x)$は$hat(x)^2$と交換し、$hat(p)$は$hat(p)^2$と交換するので
  $ [hat(x), hat(H)] = 1 / (2 m) [hat(x), hat(p)^2] = ii ℏ hat(p) / m, quad [hat(p), hat(H)] = (m omega^2) / 2 [hat(p), hat(x)^2] = (m omega^2) / 2 (-2 ii ℏ hat(x)) = -ii ℏ m omega^2 hat(x) $
  です（$[hat(p), hat(x)^2] = -[hat(x)^2, hat(p)] = -2 ii ℏ hat(x)$）。

  #strong[(3)]　$H = p^2 slash (2 m) + m omega^2 x^2 slash 2$では、${x, H} = partial H slash partial p = p slash m$、${p, H} = -partial H slash partial x = -m omega^2 x$です。(2)の交換子は、どちらもポアソン括弧の$ii ℏ$~倍（$x$、$p$を演算子にしたもの）になっています。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [縮退のある観測量と交換する観測量を、縮退した部分の中で対角化し、同時固有状態の組を作れること。], back: [第4節ステップ6の対角化、#study-ref("read-7")[解説例「リングの上で、エネルギーの縮退をほどく」]])[
  #strong[(1)]　積を計算すると
  $ A B = mat(1, 0, 0; 0, 0, 2; 0, 2, 0) = B A $
  です。基底のケットを$bold(e)_1$、$bold(e)_2$、$bold(e)_3$とすると、$B bold(e)_1 = bold(e)_1$ですが、$B bold(e)_2 = bold(e)_3$、$B bold(e)_3 = bold(e)_2$なので、$bold(e)_2$と$bold(e)_3$は$B$の固有ケットではありません（$A$の固有ケットではあります）。

  #strong[(2)]　固有値2の部分（$bold(e)_2$、$bold(e)_3$の線形結合）での$B$の行列は、対角が0、対角でない成分が1の2行2列の行列です。固有値は$plus.minus 1$、固有ケットは$(bold(e)_2 plus.minus bold(e)_3) slash sqrt(2)$です。同時固有状態は
  $ bold(e)_1 quad (a = 1, b = 1), quad (bold(e)_2 + bold(e)_3) / sqrt(2) quad (a = 2, b = 1), quad (bold(e)_2 - bold(e)_3) / sqrt(2) quad (a = 2, b = -1) $
  です。

  #strong[(3)]　組は$(1, 1)$、$(2, 1)$、$(2, -1)$で、どれも違います。$A$だけでは区別できなかった2~つの状態が、$B$の値で区別できます。
]
]

#answer("s7.3", [7.3], aim: [一般の不確定性関係を位置とエネルギーに使い、動く波束のエネルギーの広がりの下限を見積もれること。平方完成で、一般の不確定性関係を導き直せること。], back: [第7節ステップ3・6の交換子と平方完成])[
  #strong[(1)]　積の規則と$[hat(x),hat(p)]=ii ℏ$から$[hat(x), hat(H)] = ii ℏ hat(p) slash m$なので
  $ sigma_x sigma_E >= 1 / 2 abs(chevron.l ii ℏ hat(p) / m chevron.r) = (ℏ abs(chevron.l p chevron.r)) / (2 m) $
  です。

  #strong[(2)]　$chevron.l p chevron.r = m v$なので、$sigma_E >= ℏ v slash (2 sigma_x)$です。
  $ sigma_E >= (1.055 times 10^(-34) times 1.0 times 10^6) / (2 times 1.0 times 10^(-9)) "J" approx 5.3 times 10^(-20) "J" approx 0.33 "eV" $
  です。

  #strong[(3)]　最小の波束では$sigma_p = ℏ slash (2 sigma_x)$なので、$sigma_E approx p_0 sigma_p slash m = ℏ p_0 slash (2 m sigma_x)$です。したがって$sigma_x sigma_E approx ℏ p_0 slash (2 m)$で、$chevron.l p chevron.r = p_0$を(1)に代入した下限とほぼ一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$lambda$について平方完成すると
  $ I(lambda) = sigma_B^2 (lambda - (chevron.l C chevron.r) / (2 sigma_B^2))^2 + sigma_A^2 - (chevron.l C chevron.r^2) / (4 sigma_B^2) $
  です。いちばん小さい値は、$lambda = chevron.l C chevron.r slash (2 sigma_B^2)$のときの$sigma_A^2 - chevron.l C chevron.r^2 slash (4 sigma_B^2)$で、$I(lambda) >= 0$からこれも0以上です。$4 sigma_B^2$をかけて平方根をとると$2 sigma_A sigma_B >= abs(chevron.l C chevron.r) = abs(chevron.l [hat(A), hat(B)] chevron.r)$で、一般の不確定性関係が出ます。
  ]
]
