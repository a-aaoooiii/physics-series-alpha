#import "/template/physics.typ": *

#ans-chapter([第5節　確率の保存])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [確率流を、波動関数の位相の変わり方から計算できること。], back: [第2節ステップ5の位相、第5節ステップ2の確率流])[
  #strong[(1)]　積の微分で$partial psi slash partial x = (ii k - x slash sigma^2) psi$なので
  $ psi^* (partial psi) / (partial x) = (ii k - x / sigma^2) |psi|^2 $
  です。虚部は$k |psi|^2$なので、$j = (ℏ k slash m) |psi|^2$です。どの場所でも、確率は速さ$ℏ k slash m$で運ばれています。

  #strong[(2)]　$psi$は実数の関数なので、$psi^* partial psi slash partial x = psi partial psi slash partial x$も実数で、虚部は0です。$j = 0$です。

  #strong[(3)]　$partial psi slash partial x = (R' + ii R phi') ee^(ii phi)$なので
  $ psi^* (partial psi) / (partial x) = R ee^(-ii phi) (R' + ii R phi') ee^(ii phi) = R R' + ii R^2 phi' $
  です。虚部は$R^2 phi'$なので、$j = (ℏ slash m) R^2 phi'$です。$R^2 = |psi|^2$なので、確率は場所ごとに速さ$(ℏ slash m) phi'$で流れていると読めます。(1)は$phi = k x$の場合です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [ポテンシャルが実数でないと確率が保存しないことを確かめ、減り方を求められること。])[
  #strong[(1)]　ステップ1と同じ計算で、$V$の項は
  $ -ii / ℏ V |psi|^2 + ii / ℏ V^* |psi|^2 = ii / ℏ (V^* - V) |psi|^2 $
  になります。$V^* - V = (V_0 + ii Gamma slash 2) - (V_0 - ii Gamma slash 2) = ii Gamma$なので、この項は$-(Gamma slash ℏ) |psi|^2$です。ほかの項はステップ1・2と同じなので
  $ (partial |psi|^2) / (partial t) + (partial j) / (partial x) = -Gamma / ℏ |psi|^2 $
  です。

  #strong[(2)]　$x$のすべての範囲で積分すると、$integral (partial j slash partial x) dif x = 0$なので$upright(d) P slash upright(d) t = -(Gamma slash ℏ) P$です。$P(0) = 1$から$P(t) = ee^(-Gamma t slash ℏ)$です。この模型では、追跡している状態から粒子が失われていきます。

  符号を確認しましょう。空間全体で積分すると境界からの流出はありません。それでも$Gamma>0$なら確率は減り、$Gamma=0$に戻すと$P(t)=1$が保たれます。

  #strong[(3)]　$P = 1 slash ee$になるのは$t = ℏ slash Gamma = 6.58 times 10^(-16) slash (1.0 times 10^(-7))$~s、つまり約6.6~nsです。

  波動関数の時間因子でも確かめられます。絶対値は$ee^(-Gamma t slash (2 ℏ))$なので、時刻$ℏ slash Gamma$には$ee^(-1 slash 2)$になります。2乗すると確かに$1 slash ee$です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [はね返る波と通り抜ける波の確率流を求め、流れが保存することを確かめられること。], back: [第4節ステップ5の波長、#study-ref("read-5")[解説例「右向きと左向きの波を重ねた波」]])[
  #strong[(1)]　$x < 0$は、本文の#study-ref("read-5")[解説例「右向きと左向きの波を重ねた波」]で$A = 1$、$B = r$とした形なので、$j = (ℏ k slash m)(1 - |r|^2)$です。$x > 0$は平面波なので、$j = (ℏ k' slash m) |t|^2$です。

  #strong[(2)]　$k$、$k'$は正なので、$r$と$t$は実数です。
  $ 1 - r^2 = ((k + k')^2 - (k - k')^2) / (k + k')^2 = (4 k k') / (k + k')^2, quad k' / k t^2 = k' / k dot (4 k^2) / (k + k')^2 = (4 k k') / (k + k')^2 $
  です。両式に$ℏ k slash m$を掛けると、左右の確率流が一致します。$x = 0$に確率がたまることも、そこで新たに生じることもありません。

  #strong[(3)]　$k' = k slash 2$では$r = (k slash 2) slash (3 k slash 2) = 1 slash 3$、$t = 2 k slash (3 k slash 2) = 4 slash 3$です。はね返る割合は$|r|^2 = 1 slash 9 approx 0.11$、通り抜ける割合は$(1 slash 2)(4 slash 3)^2 = 8 slash 9 approx 0.89$で、和は1です。$t > 1$でも、流れの割合は1をこえません。
]
]
