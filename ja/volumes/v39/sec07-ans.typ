#import "/template/physics.typ": *

#ans-chapter([第7節　周期ポテンシャル])

#block(width:100%,breakable:false)[
#answer("s7.1", [7.1], aim: [つなぎの条件から転送行列の成分を導き、行列式が1になることを確かめ、トレースを計算し、壁がない場合に自由な粒子へ戻ることを確かめられること。], back: [#study-ref("qin3")[入口テスト3]の行列式、第7節ステップ2・3])[
  #strong[(1)]　壁の左の値を$S = A_(n - 1) ee^(ii k a) + B_(n - 1) ee^(-ii k a)$、$D = A_(n - 1) ee^(ii k a) - B_(n - 1) ee^(-ii k a)$とおきます。$phi$がつながるので$A_n + B_n = S$です。傾きのとびは
  $ ii k (A_n - B_n) - ii k D = (2 m lambda) / ℏ^2 S $
  で、両辺を$ii k$で割ると、$(2 m lambda slash ℏ^2) slash (ii k) = -2 ii g$なので$A_n - B_n = D - 2 ii g S$です。2~つの式を足して2で割ると
  $ A_n = (S + D) / 2 - ii g S = A_(n - 1) ee^(ii k a) - ii g (A_(n - 1) ee^(ii k a) + B_(n - 1) ee^(-ii k a)) $
  で、$A_n = (1 - ii g) A_(n - 1) ee^(ii k a) - ii g B_(n - 1) ee^(-ii k a)$です。

  #strong[(2)]　$ee^(ii k a) ee^(-ii k a) = 1$なので、$det M = (1 - ii g)(1 + ii g) - (-ii g)(ii g) = 1 + g^2 - g^2 = 1$です。対角成分を足すと
  $ op("tr") M = (ee^(ii k a) + ee^(-ii k a)) - ii g (ee^(ii k a) - ee^(-ii k a)) = 2 cos k a - ii g dot 2 ii sin k a = 2 cos k a + 2 g sin k a $
  です。

  #strong[(3)]　$g = 0$なので
  $ M = mat(ee^(ii k a), 0; 0, ee^(-ii k a)) $
  で、固有値は$ee^(plus.minus ii k a)$です。$ee^(plus.minus ii K a)$と比べて$K=k$と選べます。$K$に$2 pi slash a$の整数倍を加えても、固有値は変わりません。
]
]

#block(width:100%,breakable:false)[
#answer("s7.2", [7.2], aim: [条件の右辺の値から、許容帯と禁制帯の位置を読み、壁が強い極限を説明できること。], back: [第7節ステップ5と図7.1の上下の破線])[
  #strong[(1)]　$k a = n pi$では$cos k a = (-1)^n$、$sin k a = 0$なので、右辺は$(-1)^n$で、絶対値がちょうど1です。$k a = n pi + epsilon$（$epsilon$は小さい）とおくと、$cos k a = (-1)^n cos epsilon$、$sin k a = (-1)^n sin epsilon$なので、右辺は
  $ (-1)^n (cos epsilon + (P (sin epsilon)) / (n pi + epsilon)) approx (-1)^n (1 + (P epsilon) / (n pi)) $
  です（$cos epsilon$が1からずれるのは$epsilon^2$の大きさで、$epsilon$の項より小さい）。$P > 0$なので、少し上（$epsilon > 0$）では右辺の絶対値は1をこえ、少し下（$epsilon < 0$）では1より小さくなります。

  したがって$k a = n pi$は、許容帯の上の端です。

  #strong[(2)]　$k a = pi slash 2$では、右辺は$0 + 3 slash (pi slash 2) = 6 slash pi approx 1.91$で、1をこえるので禁制帯です。$k a = 3 pi slash 2$では$0 + 3 times (-1) slash (3 pi slash 2) = -2 slash pi approx -0.64$なので許容帯（2番目の帯）です。

  #strong[(3)]　$|cos k a + P sin(k a) slash (k a)| <= 1$を満たすには、$P$が大きいほど$|sin k a| slash (k a) <= 2 slash P$と、$sin k a$が0に近い必要があります。許容帯は$k a = n pi$のすぐ下に縮み、エネルギーは$n^2 pi^2 ℏ^2 slash (2 m a^2)$、つまり幅$a$の無限井戸のエネルギーに近づきます。強い壁で区間どうしが切り離され、それぞれが無限井戸になるからです。
]
]

#block(width:100%,breakable:false)[
#answer("s7.3", [7.3], aim: [負のエネルギーの許容帯を作り、井戸が離れていると、1~つの井戸の束縛状態のまわりに細い帯ができることを説明できること。], back: [第6節ステップ3の束縛状態、#study-ref("qin1")[入口テスト1]の双曲線関数])[
  #strong[(1)]　$cos(ii kappa a) = (ee^(-kappa a) + ee^(kappa a)) slash 2 = cosh kappa a$、$sin(ii kappa a) = (ee^(-kappa a) - ee^(kappa a)) slash (2 ii) = ii sinh kappa a$なので
  $ (sin(ii kappa a)) / (ii kappa a) = (ii sinh kappa a) / (ii kappa a) = (sinh kappa a) / (kappa a) $
  です。条件は$cos K a = cosh kappa a + P sinh(kappa a) slash (kappa a)$になります。

  #strong[(2)]　$kappa a >> 1$では$cosh kappa a approx sinh kappa a approx ee^(kappa a) slash 2$なので、右辺は$(ee^(kappa a) slash 2)(1 + P slash (kappa a))$です。$ee^(kappa a) slash 2$はとても大きいので、右辺が$-1$と$1$のあいだに入るには、$1 + P slash (kappa a) approx 0$、つまり$kappa a approx -P$でなければなりません。

  #strong[(3)]　$kappa approx -P slash a = -m lambda slash ℏ^2 = m abs(lambda) slash ℏ^2$で、第6節の$kappa = m alpha slash ℏ^2$（$alpha = |lambda|$）と同じです。井戸どうしが離れていると、電子はほぼ1~つの井戸の束縛状態にいて、そのエネルギーのまわりに細い許容帯ができます。
]
]
