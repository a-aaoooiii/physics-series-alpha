#import "/template/physics.typ": *

#ans-chapter([第4節　演算子と行列])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [積分で行列要素を求めて演算子を行列で表し、重ね合わせの期待値を行列の計算で求められること。], back: [第3節ステップ5の内積、第4節ステップ1])[
  #strong[(1)]　$|phi_1|^2$と$|phi_2|^2$は、どちらも$x = L slash 2$について左右対称なので、$x_(11) = x_(22) = L slash 2$です。$phi_1$、$phi_2$は実数なので
  $ x_(12) = x_(21) = 2 / L integral_0^L x sin (pi x slash L) sin (2 pi x slash L) dif x = 2 / L dot (-(8 L^2) / (9 pi^2)) = -(16 L) / (9 pi^2) approx -0.180 L $
  です。行列は
  $ X = mat(L slash 2, -16 L slash (9 pi^2); -16 L slash (9 pi^2), L slash 2) $
  で、成分が実数の対称行列なので、エルミート行列です。

  #strong[(2)]　$chevron.l psi| = (chevron.l 1| + ee^(-ii beta) chevron.l 2|) slash sqrt(2)$なので
  $ chevron.l x chevron.r = 1 / 2 (x_(11) + ee^(ii beta) x_(12) + ee^(-ii beta) x_(21) + x_(22)) = L / 2 + x_(12) cos beta = L / 2 - (16 L) / (9 pi^2) cos beta $
  です（$ee^(ii beta) + ee^(-ii beta) = 2 cos beta$）。

  #strong[(3)]　$cos beta$は$-1$から1まで動くので、$chevron.l x chevron.r$は$L slash 2 - 0.180 L = 0.320 L$から$0.680 L$まで動きます。$beta = 0$では$chevron.l x chevron.r approx 0.320 L$で、左側に寄っています。第3節の確認問題3.3(1)と同じ状態です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [エルミート共役の決め方から、積や交換子の共役の規則を導けること。])[
  #strong[(1)]　$hat(A)$、$hat(B)$の順に左へ移すと
  $ chevron.l phi, hat(A) hat(B) psi chevron.r = chevron.l hat(A)^dagger phi, hat(B) psi chevron.r = chevron.l hat(B)^dagger hat(A)^dagger phi, psi chevron.r $
  です。どんな$phi$、$psi$でも成り立つので、$(hat(A) hat(B))^dagger = hat(B)^dagger hat(A)^dagger$です。

  共役をとると積の順番が逆になります。先に左へ移した$hat(A)^dagger$が、左側のケットに最初に作用するからです。

  #strong[(2)]　(1)と$hat(A)^dagger = hat(A)$、$hat(B)^dagger = hat(B)$から
  $ [hat(A), hat(B)]^dagger = (hat(A) hat(B))^dagger - (hat(B) hat(A))^dagger = hat(B) hat(A) - hat(A) hat(B) = -[hat(A), hat(B)] $
  です。また、数$c$をかけた演算子では
  $ chevron.l phi, c hat(C) psi chevron.r = c chevron.l hat(C)^dagger phi, psi chevron.r = chevron.l c^* hat(C)^dagger phi, psi chevron.r $
  なので、$(c hat(C))^dagger = c^* hat(C)^dagger$です。したがって
  $ (ii [hat(A), hat(B)])^dagger = -ii [hat(A), hat(B)]^dagger = ii [hat(A), hat(B)] $
  で、$ii [hat(A), hat(B)]$はエルミートです。

  #strong[(3)]　$[hat(x), hat(p)] = ii ℏ$（$ii ℏ$をかけるだけの演算子）のエルミート共役は$(ii ℏ)^* = -ii ℏ$で、$-[hat(x), hat(p)]$に等しく、(2)と合います。$ii [hat(x), hat(p)] = -ℏ$は実数をかけるだけの演算子なので、エルミートです。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [2行2列のエルミート行列を対角化し、井戸の高さの差とトンネル効果の強さのくらべ方で、状態が片方に寄るか広がるかを説明できること。], back: [#study-ref("qin1")[入口テスト1]の固有値、第4節ステップ6])[
  #strong[(1)]　固有方程式は
  $ (E_0 + epsilon - E)(E_0 - epsilon - E) - Delta^2 = (E_0 - E)^2 - epsilon^2 - Delta^2 = 0 $
  なので、$E = E_0 plus.minus sqrt(epsilon^2 + Delta^2)$です。

  #strong[(2)]　いちばん低い$E_- = E_0 - sqrt(2) Delta$の固有ベクトルを$(v_"L", v_"R")$とします。1~行目から
  $ (epsilon + sqrt(epsilon^2 + Delta^2)) v_"L" - Delta v_"R" = 0 $
  で、$epsilon = Delta$なら$v_"R" = (1 + sqrt(2)) v_"L"$です。右の井戸に見つかる確率は
  $ (|v_"R"|^2) / (|v_"L"|^2 + |v_"R"|^2) = (1 + sqrt(2))^2 / (1 + (1 + sqrt(2))^2) = (3 + 2 sqrt(2)) / (4 + 2 sqrt(2)) = (2 + sqrt(2)) / 4 approx 0.85 $
  です。

  #strong[(3)]　(2)の式から$v_"L" slash v_"R" = Delta slash (epsilon + sqrt(epsilon^2 + Delta^2))$です。$epsilon >> Delta$では、この比は約$Delta slash (2 epsilon)$で0に近づき、いちばん低い状態は、低い右の井戸にいる$|"R" chevron.r$に近づきます。$epsilon << Delta$では比が1に近づき、$lr(|+ chevron.r) = (|"L" chevron.r + |"R" chevron.r) slash sqrt(2)$に近づきます。井戸の高さの差がトンネル効果より大きいと粒子は片方に寄り、小さいと両方に広がります。
]
]
