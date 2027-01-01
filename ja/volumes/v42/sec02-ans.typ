#import "/template/physics.typ": *

#ans-chapter([第2節　パウリ行列])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [パウリ行列の積と交換子・反交換子を計算し、固有ベクトルを求められること。パウリ行列と単位行列で、どんなエルミート行列も書けることを示せること。], back: [#study-ref("qin2")[入口テスト2]の固有値、第2節ステップ1・2])[
  #strong[(1)]　行列の積を計算すると
  $ sigma_x sigma_y = mat(0, 1; 1, 0) mat(0, -ii; ii, 0) = mat(ii, 0; 0, -ii) = ii sigma_z, quad sigma_y sigma_z = mat(0, -ii; ii, 0) mat(1, 0; 0, -1) = mat(0, ii; ii, 0) = ii sigma_x $
  です。逆の順の積は$sigma_y sigma_x = -ii sigma_z$で、交換子は$[sigma_x, sigma_y] = 2 ii sigma_z$、反交換子は${sigma_x, sigma_y} = 0$です。

  #strong[(2)]　$sigma_x$では、上下の成分が等しければ入れ替えても変わりません。固有値$1$の規格化した固有ベクトルは$(lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) slash sqrt(2)$です。$sigma_y$では、成分を$a$、$b$とすると$sigma_y$をかけた結果は上が$-ii b$、下が$ii a$なので、$-ii b = a$から$b = ii a$で、$(lr(|arrow.t chevron.r) + ii lr(|arrow.b chevron.r)) slash sqrt(2)$です。

  #strong[(3)]　エルミート行列は、対角の成分が実数$a$、$d$で、対角でない成分が互いに共役です。実数$p$、$q$で書くと
  $ mat(a, p - ii q; p + ii q, d) = (a + d) / 2 I + p sigma_x + q sigma_y + (a - d) / 2 sigma_z $
  です。右辺の各成分を計算すると、左辺と一致します。したがって$c_0 = (a + d) slash 2$、$bold(c) = (p, q, (a - d) slash 2)$で、どれも実数です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [スピン状態から測ったときの確率と成分の期待値を計算し、期待値のベクトルが向き$bold(n)$と一致することを確かめられること。], back: [第2節ステップ3、#study-ref("qin3")[入口テスト3]の測定])[
  $a = 3 slash 5$、$b = 4 ii slash 5$です。

  #strong[(1)]　$ℏ slash 2$が確率$|a|^2 = 9 slash 25 = 0.36$、$-ℏ slash 2$が確率$|b|^2 = 16 slash 25 = 0.64$で出ます。

  規格化を確かめると、$9 slash 25+16 slash 25=1$です。負の結果のほうが多いので、$z$成分の期待値は負になるはずです。

  #strong[(2)]　$sigma_x chi$は上が$b$、下が$a$、$sigma_y chi$は上が$-ii b$、下が$ii a$なので
  $ chevron.l sigma_x chevron.r = a^* b + b^* a = 2 op("Re")(a^* b), quad chevron.l sigma_y chevron.r = -ii a^* b + ii b^* a = 2 op("Im")(a^* b) $
  です。ここで$a^* b=(3 slash 5)(4 ii slash 5)=12 ii slash 25$は純虚数です。
  したがって、$chevron.l sigma_x chevron.r = 0$、$chevron.l sigma_y chevron.r = 24 slash 25$です。残る成分は$chevron.l sigma_z chevron.r = |a|^2 - |b|^2 = -7 slash 25$です。ベクトルの長さの2乗は$(24^2 + 7^2) slash 25^2 = 1$です。

  #strong[(3)]　$cos (theta slash 2) = 3 slash 5$、$sin (theta slash 2) = 4 slash 5$で、$b$の位相は$a$より$90 degree$進んでいるので$phi = 90 degree$です。$theta = 2 arccos (3 slash 5) approx 106 degree$で
  $ cos theta = cos^2 theta / 2 - sin^2 theta / 2 = -7 / 25, quad sin theta = 2 sin theta / 2 cos theta / 2 = 24 / 25 $
  です。極角が直角を超えるため、予想どおり$z$成分は負です。
  以上から、$bold(n) = (sin theta cos phi, sin theta sin phi, cos theta) = (0, 24 slash 25, -7 slash 25)$で、(2)と一致します。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [向きを変えて測ったときの確率を、向きのなす角から求め、射影の性質を積の公式で示せること。途中の測定が、後の結果を変えることを説明できること。], back: [第2節ステップ4、#study-ref("read-2")[解説例「3~つの装置を続けて通す」]])[
  #strong[(1)]　$Theta = 60 degree$なので、$cos^2 30 degree = 3 slash 4$です。

  #strong[(2)]　積の公式で$bold(a) = bold(b) = bold(m)$とおくと、$|bold(m)| = 1$、$bold(m) times bold(m) = bold(0)$から$(bold(m) dot bold(sigma))^2 = I$です。

  射影を続けて2回行うとどうなるか、次のように展開して調べます。
  $ hat(P)_+^2 = 1 / 4 (I + 2 bold(m) dot bold(sigma) + (bold(m) dot bold(sigma))^2) = 1 / 4 (2 I + 2 bold(m) dot bold(sigma)) = hat(P)_+ $
  です。

  #strong[(3)]　2~つ目の装置がないと、3~つ目の装置に入る原子はすべて$lr(|arrow.t chevron.r)$なので、$-z$には出ません（割合0）。2~つ目の装置があると、最初のビームの半分が$+x$の出口を通り、その半分、つまり全体の$1 slash 4$が$-z$に出ます。途中で$x$を測ると、状態が$chi_(+x)$に変わるからです。最後の装置に入った原子だけを数えれば、負の出口に出る割合は$1 slash 2$です。分母にどの時点の原子数をとるかで、割合が変わります。
]
]
