#import "/template/physics.typ": *

#ans-chapter([第9節　磁場中の荷電粒子])

#answer("s9.1", [9.1], aim: [最小結合の演算子を展開し、速度にあたる演算子の交換関係と、同じ磁場を表す2~つのベクトルポテンシャルの関係を、自分で計算できること。], back: [#study-ref("qin5")[入口テスト5]の円運動、#study-ref("read-9")[解説例「電子のランダウ準位」]])[
  #strong[(1)]　まず$(-ii ℏ nabla - q bold(A)) psi = -ii ℏ nabla psi - q bold(A) psi$です。これにもう1~回ほどこすと
  $ (-ii ℏ nabla) dot (-ii ℏ nabla psi) + (-ii ℏ nabla) dot (-q bold(A) psi) + (-q bold(A)) dot (-ii ℏ nabla psi) + q^2 A^2 psi $
  です。1項目は$-ℏ^2 nabla^2 psi$、2項目は積の微分で$ii ℏ q ((nabla dot bold(A)) psi + bold(A) dot nabla psi)$、3項目は$ii ℏ q bold(A) dot nabla psi$です。合わせると
  $ -ℏ^2 nabla^2 psi + 2 ii ℏ q bold(A) dot nabla psi + ii ℏ q (nabla dot bold(A)) psi + q^2 A^2 psi $
  です。

  #strong[(2)]　$[hat(p)_x, hat(p)_y] = 0$、$[A_x, A_y] = 0$なので、$[hat(Pi)_x, hat(Pi)_y] = -q [hat(p)_x, A_y] - q [A_x, hat(p)_y]$です。関数$f$にほどこすと
  $ #h(1.5pt) [hat(p)_x, A_y] f = -ii ℏ (partial (A_y f)) / (partial x) + ii ℏ A_y (partial f) / (partial x) = -ii ℏ (partial A_y) / (partial x) f $
  で、同じように$[A_x, hat(p)_y] f = ii ℏ (partial A_x slash partial y) f$です。したがって
  $ [hat(Pi)_x, hat(Pi)_y] = ii ℏ q ((partial A_y) / (partial x) - (partial A_x) / (partial y)) = ii ℏ q B_z $
  です（回転の$z$成分）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$op("rot") bold(A)'$の$z$成分は$partial (B x slash 2) slash partial x - partial (-B y slash 2) slash partial y = B slash 2 + B slash 2 = B$で、$x$、$y$成分は0です。差は$bold(A)' - bold(A) = (-B y slash 2, -B x slash 2, 0)$で、これは$chi = -B x y slash 2$の勾配です。
  ]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [定数のベクトルポテンシャルをゲージ変換で消す例と、確率流の形から、ゲージ変換で変わる量と変わらない量を見分けられること。], back: [第9節ステップ3の位相、第38巻第5節の確率流])[
  #strong[(1)]　$bold(A)$は定数なので、$(-ii ℏ nabla - q bold(A)) ee^(ii k x) = (ℏ k - q a, 0, 0) ee^(ii k x)$です。もう1~回ほどこすと$(ℏ k - q a)^2 ee^(ii k x)$なので
  $ hat(H) psi = (ℏ k - q a)^2 / (2 m) psi $
  で、エネルギーは$(ℏ k - q a)^2 slash (2 m)$です。

  #strong[(2)]　$bold(A)' = bold(A) + nabla chi = (a - a, 0, 0) = bold(0)$です。定理から$psi' = ee^(ii q chi slash ℏ) psi = ee^(ii (k - q a slash ℏ) x)$で、波数$k' = k - q a slash ℏ$の自由な粒子の平面波です。エネルギーは$ℏ^2 k'^2 slash (2 m) = (ℏ k - q a)^2 slash (2 m)$で、(1)と一致します。$hat(p)_x$の値は$ℏ k$から$ℏ k - q a$に変わりますが、$hat(p)_x - q A_x$の値はどちらも$ℏ k - q a$です。

  #strong[(3)]　ステップ3の式から
  $ psi'^* (-ii ℏ nabla - q bold(A)') psi' = ee^(-ii q chi slash ℏ) psi^* ee^(ii q chi slash ℏ) (-ii ℏ nabla - q bold(A)) psi = psi^* (-ii ℏ nabla - q bold(A)) psi $
  なので、$bold(j)$は変わりません。$bold(A) = bold(0)$の1~次元では、複素数$w$の$op("Re")(-ii w) = op("Im") w$から
  $ j = 1 / m op("Re")(-ii ℏ psi^* (partial psi) / (partial x)) = ℏ / m op("Im")(psi^* (partial psi) / (partial x)) $
  で、第38巻第5節の確率流です。
]
]

#answer("s9.3", [9.3], aim: [ゲージを変えてもランダウ準位を導けることと、状態の数の数え方と、古典的な円運動の半径・磁束との関係を確かめられること。], back: [第9節ステップ4〜7の変数分離と状態数])[
  #strong[(1)]　$op("rot") bold(A)$の$z$成分は$-partial (-B y) slash partial y = B$で、ほかは0です。$hat(H) = ((hat(p)_x + q B y)^2 + hat(p)_y^2) slash (2 m)$は$x$を含まないので、$hat(p)_x$は$ℏ k_x$になり、$ℏ k_x + q B y = q B (y - y_0)$から
  $ -ℏ^2 / (2 m) g'' + (q^2 B^2) / (2 m) (y - y_0)^2 g = E g $
  です（$y_0 = -ℏ k_x slash (q B)$）。中心が$y_0$で角振動数が$abs(q) B slash m$の調和振動子なので、$E = (n + 1 slash 2) ℏ omega_"c"$、$g = phi_n (y - y_0)$で、中心の$y$座標は$y_0$です。

  #strong[(2)]　壁で囲んだ箱のエネルギーは$E = (pi^2 ℏ^2 slash (2 m L^2))(n_x^2 + n_y^2)$（$n_x$、$n_y$は1以上の整数）です。$E$以下の状態は、$(n_x, n_y)$の平面で、半径$R = L sqrt(2 m E) slash (pi ℏ)$の円の$1 slash 4$の中の格子点です。大きな$R$では、その数は面積で近似でき
  $ N approx pi / 4 R^2 = pi / 4 (2 m E L^2) / (pi^2 ℏ^2) = (S m E) / (2 pi ℏ^2) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m v^2 slash 2 = (n + 1 slash 2) ℏ omega_"c"$から$v^2 = (2 n + 1) ℏ omega_"c" slash m$です。半径は$r = v slash omega_"c"$なので
  $ r^2 = (2 n + 1) ℏ / (m omega_"c") = (2 n + 1) ell_B^2 $
  で、$r = sqrt(2 n + 1) ell_B$です。円を貫く磁束は
  $ B pi r^2 = pi B (2 n + 1) ℏ / (abs(q) B) = (n + 1 / 2) (2 pi ℏ) / abs(q) = (n + 1 / 2) h / abs(q) $
  で、$h slash abs(q)$を単位にすると$n + 1 slash 2$です。
  ]
]
