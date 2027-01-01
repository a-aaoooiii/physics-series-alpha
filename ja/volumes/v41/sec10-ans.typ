#import "/template/physics.typ": *

#ans-chapter([第10節　回転と角運動量])

#answer("s10.1", [10.1], aim: [平行移動と回転の演算子を具体的な関数にほどこし、ユニタリ性と、座標の回転との対応を確かめられること。], back: [#study-ref("qin4")[入口テスト4]の指数関数、第10節ステップ1〜3])[
  #strong[(1)]　$hat(p) ee^(ii k x) = ℏ k ee^(ii k x)$なので、級数のどの項でも$hat(p)$は$ℏ k$になり
  $ ee^(-ii a hat(p) slash ℏ) ee^(ii k x) = sum_(n = 0)^infinity 1 / n! (-ii k a)^n ee^(ii k x) = ee^(-ii k a) ee^(ii k x) = ee^(ii k (x - a)) $
  です。平面波は、ずらしても位相がかかるだけです。

  #strong[(2)]　$Y_(l m)$を基底にすると、ステップ3から、$hat(R)_z (alpha)$は対角に$ee^(-ii m alpha)$が並ぶ行列です。エルミート共役は対角に$ee^(ii m alpha)$が並ぶので、$hat(R)_z (alpha)^dagger hat(R)_z (alpha) = hat(1)$です。また、対角の成分どうしの積は$ee^(-ii m alpha) ee^(-ii m beta) = ee^(-ii m (alpha + beta))$なので、$hat(R)_z (alpha) hat(R)_z (beta) = hat(R)_z (alpha + beta)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回した関数の点$bold(r)$での値は、$bold(r)$を$z$軸のまわりに$-alpha$回した点での値で、そこでの座標は$x cos alpha + y sin alpha$、$-x sin alpha + y cos alpha$です。したがって$x + ii y$は
  $ (x cos alpha + y sin alpha) + ii (-x sin alpha + y cos alpha) = (cos alpha - ii sin alpha)(x + ii y) = ee^(-ii alpha) (x + ii y) $
  になり、同じように$x - ii y$は$ee^(ii alpha) (x - ii y)$になります。$r Y_(1, plus.minus 1) prop minus.plus (x plus.minus ii y)$なので、ステップ3の$ee^(-ii m alpha)$（$m = plus.minus 1$）と合います。
  ]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [座標の回転から回した関数を求め、$m$の確率の分かれ方と、$l$が変わらないことを確かめられること。], back: [第4節ステップ8、#study-ref("read-10")[解説例「$p_z$の状態を$y$軸のまわりに回す」]])[
  #strong[(1)]　$bold(r)$を$x$軸のまわりに$-beta$回した点の$z$座標は$-y sin beta + z cos beta$なので、回した関数は$-y sin beta + z cos beta$です。

  #strong[(2)]　回した状態は$-sin beta thin psi_y + cos beta thin psi_z$です（$psi_y = y f(r)$）。$y = ((x + ii y) - (x - ii y)) slash (2 ii)$なので、$psi_y$も$m = 1$と$m = -1$を同じ大きさで重ね合わせたものです。したがって、0が確率$cos^2 beta$、$ℏ$と$-ℏ$がそれぞれ確率$sin^2 beta slash 2$で、$y$軸のまわりに回したときと同じです。

  #strong[(3)]　確認問題10.1(3)と同じ座標の置きかえで
  $ x y -> (x cos alpha + y sin alpha)(-x sin alpha + y cos alpha) = x y cos 2 alpha + (y^2 - x^2) / 2 sin 2 alpha $
  です。$alpha=45 degree$では$(y^2-x^2) slash 2$です。$x^2-y^2=r^2 sin^2 theta cos (2 phi)$に$cos (2 phi)=(ee^(2 ii phi)+ee^(-2 ii phi)) slash 2$を入れると、角度の部分は$Y_(2 2)$と$Y_(2,-2)$の和に比例します。したがって回転後も$l=2$です。
]
]

#answer("s10.3", [10.3], aim: [小さな回転を行って戻すと$z$軸のまわりの回転が残ること（交換関係）と、$l = 1 slash 2$で1~回転すると符号が変わることを確かめ、回転対称な$hat(H)$の保存と縮退を説明できること。], back: [第10節ステップ5・6、#study-ref("qs3.3")[確認問題3.3]])[
  #strong[(1)]　$x$軸のまわりに角$theta$回すと$(x, y, z) -> (x, y cos theta - z sin theta, y sin theta + z cos theta)$、$y$軸のまわりでは$(x, y, z) -> (x cos theta + z sin theta, y, -x sin theta + z cos theta)$です。$cos epsilon approx 1 - epsilon^2 slash 2$、$sin epsilon approx epsilon$として$epsilon$の2次までとると、$(1, 0, 0)$は順に
  $ (1 - epsilon^2 / 2, 0, epsilon) -> (1 - epsilon^2 / 2, epsilon^2, epsilon) -> (1, epsilon^2, 0) -> (1, epsilon^2, 0) $
  になります。$z$軸のまわりに$epsilon^2$回した$(cos epsilon^2, sin epsilon^2, 0) approx (1, epsilon^2, 0)$と同じです。順番によらなければ$(1, 0, 0)$に戻るはずなので、残った回転が、交換関係$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$の表すものです。

  #strong[(2)]　$hat(L)_z$の固有値が$m ℏ$なら、回転演算子からかかる係数は$ee^(-ii m alpha)$です。$m=plus.minus 1 slash 2$では、$alpha=2 pi$で$ee^(minus.plus ii pi)=-1$、$alpha=4 pi$で$ee^(minus.plus 2 pi ii)=1$です。どちらの成分にも共通の係数なので、重ね合わせにもそのままかかります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(H)$は$hat(L)^2$の定数倍です。$hat(L)^2$はどの成分とも交換するので、$hat(H)$も角運動量のどの成分とも交換します。ハイゼンベルクの運動方程式から、角運動量は保存されます。エネルギーは、$hat(H) Y_(l m) = (l (l + 1) ℏ^2 slash (2 I)) Y_(l m)$から$E_l = l (l + 1) ℏ^2 slash (2 I)$で、$m = -l, dots, l$の$2 l + 1$~個が同じエネルギーです。差は
  $ E_(l + 1) - E_l = ℏ^2 / (2 I) ((l + 1)(l + 2) - l (l + 1)) = ℏ^2 / (2 I) 2 (l + 1) = ((l + 1) ℏ^2) / I $
  です。
  ]
]
