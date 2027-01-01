#import "/template/physics.typ": *

#ans-chapter([第4節　軌道角運動量の固有関数])

#answer("s4.1", [4.1], aim: [球座標の昇降演算子で$hat(L)^2$の微分の形を導き、いちばん上の関数とはしごの下りを、微分の計算で確かめられること。], back: [第4節ステップ3・5、#study-ref("read-4")[解説例「$l = 1$の固有関数を、上から作る」]])[
  #strong[(1)]　$partial_theta$は$partial slash partial theta$の略とします。$g = partial_theta f + ii cot theta thin partial_phi f$とおくと、$hat(L)_+ f = ℏ ee^(ii phi) g$です。$partial_phi (ee^(ii phi) g) = ee^(ii phi) (ii g + partial_phi g)$なので
  $ hat(L)_- hat(L)_+ f &= ℏ^2 ee^(-ii phi) (-partial_theta + ii cot theta thin partial_phi)(ee^(ii phi) g) \
  &= ℏ^2 (-partial_theta g - cot theta thin g + ii cot theta thin partial_phi g) $
  です。$partial_theta cot theta = -1 slash sin^2 theta$に気をつけて$g$を入れると
  $ #h(1.5pt) -partial_theta g = -partial_theta^2 f + ii / (sin^2 theta) partial_phi f - ii cot theta thin partial_theta partial_phi f $
  $ #h(1.5pt) -cot theta thin g = -cot theta thin partial_theta f - ii cot^2 theta thin partial_phi f, quad ii cot theta thin partial_phi g = ii cot theta thin partial_phi partial_theta f - cot^2 theta thin partial_phi^2 f $
  です。足すと、混ざった微分は消え、$1 slash sin^2 theta - cot^2 theta = 1$なので
  $ hat(L)_- hat(L)_+ f = ℏ^2 (-partial_theta^2 f - cot theta thin partial_theta f + ii partial_phi f - cot^2 theta thin partial_phi^2 f) $
  です。$hat(L)_z^2 f = -ℏ^2 partial_phi^2 f$、$ℏ hat(L)_z f = -ii ℏ^2 partial_phi f$を足すと、$ii partial_phi f$の項が消え、$cot^2 theta + 1 = 1 slash sin^2 theta$から
  $ hat(L)^2 f = -ℏ^2 (partial_theta^2 f + cot theta thin partial_theta f + 1 / (sin^2 theta) partial_phi^2 f) $
  です。$(1 slash sin theta) partial_theta (sin theta thin partial_theta f) = partial_theta^2 f + cot theta thin partial_theta f$なので、ステップ3の式と同じです。

  #strong[(2)]　$partial_phi$は$2 ii$をかけるのと同じなので
  $ hat(L)_+ (sin^2 theta thin ee^(2 ii phi)) &= ℏ ee^(ii phi) (2 sin theta cos theta + ii cot theta times 2 ii sin^2 theta) ee^(2 ii phi) \
  &= ℏ ee^(3 ii phi) (2 sin theta cos theta - 2 sin theta cos theta) = 0 $
  です。$Y_(2 2)$は$sin^2 theta thin ee^(2 ii phi)$に比例します。また、$cos theta$は$phi$によらず
  $ 1 / (sin theta) dif / (dif theta) (sin theta times (-sin theta)) = (-2 sin theta cos theta) / (sin theta) = -2 cos theta $
  なので、$hat(L)^2 Y_(1 0) = -ℏ^2 (-2) Y_(1 0) = 2 ℏ^2 Y_(1 0)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Y_(1 0) = sqrt(3 slash (4 pi)) cos theta$は$phi$によらないので
  $ hat(L)_- Y_(1 0) = ℏ ee^(-ii phi) (-upright(d) / (upright(d) theta)) sqrt(3 / (4 pi)) cos theta = ℏ sqrt(3 / (4 pi)) sin theta thin ee^(-ii phi) $
  です。これが$sqrt(2) ℏ Y_(1, -1)$なので、$Y_(1, -1) = sqrt(3 slash (8 pi)) sin theta thin ee^(-ii phi)$で、第27巻の式と一致します。
  ]
]

#answer("s4.2", [4.2], aim: [空間の反転を球座標で表してパリティ$(-1)^l$を例で確かめ、実数の2次の関数を$Y_(2 m)$で読み、$l$が整数に限られる理由を説明できること。], back: [第4節ステップ6・7の周期性とパリティ])[
  #strong[(1)]　$bold(r) arrow.r -bold(r)$で$r$は変わりません。$cos theta = z slash r$は$-cos theta = cos (pi - theta)$になるので、$theta arrow.r pi - theta$です。このとき$sin theta$は変わらないので、$x = r sin theta cos phi$、$y = r sin theta sin phi$の符号が変わるには、$cos phi$、$sin phi$の符号が両方変わる必要があり、$phi arrow.r phi + pi$です。

  #strong[(2)]　$Y_(2 0)$は$3 cos^2 theta - 1$に比例し、$cos^2 (pi - theta) = cos^2 theta$なので、変わりません。$Y_(2 1)$では、$cos theta$が$-cos theta$に、$ee^(ii phi)$が$ee^(ii (phi + pi)) = -ee^(ii phi)$になり、符号の変化が打ち消し合うので、変わりません。どちらもパリティは$+1 = (-1)^2$です。

  #strong[(3)]　$x = r sin theta cos phi$、$y = r sin theta sin phi$から
  $ x y = (r^2 sin^2 theta) / 2 sin 2 phi = (r^2 sin^2 theta) / (4 ii) (ee^(2 ii phi) - ee^(-2 ii phi)), quad x^2 - y^2 = (r^2 sin^2 theta) / 2 (ee^(2 ii phi) + ee^(-2 ii phi)) $
  です。確認問題4.1(2)と同じ計算で$hat(L)_- (sin^2 theta thin ee^(-2 ii phi)) = 0$も確かめられるので、$Y_(2, plus.minus 2)$は$sin^2 theta thin ee^(plus.minus 2 ii phi)$に比例します。$x y$も$x^2 - y^2$も、$l = 2$、$m = plus.minus 2$の重ね合わせです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ステップ5の$Theta = C sin^l theta$で$l = 3 slash 2$とおくと、いちばん上の関数は$sin^(3 slash 2) theta thin ee^(3 ii phi slash 2)$です。$phi$を$2 pi$ふやすと$ee^(3 pi ii) = -1$~倍になり、空間の同じ点で値が1~つに決まりません。$l$が半整数なら$ee^(ii l phi)$はいつもこうなるので、軌道角運動量の$l$は整数に限られます。
  ]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [実数の角度の関数を$Y_(1 m)$で展開して、角度の分布を読み、測って出る値と確率を求め、実数の波動関数で角運動量の期待値が0になる理由を説明できること。], back: [第4節ステップ8の実数の組み合わせ])[
  #strong[(1)]　第4節ステップ8で求めた$x slash r=sqrt(2 pi slash 3)(Y_(1,-1)-Y_(1 1))$と、$z slash r = sqrt(4 pi slash 3) Y_(1 0)$を足して
  $ (x + z) / r = sqrt((2 pi) / 3) (Y_(1, -1) - Y_(1 1)) + sqrt((4 pi) / 3) Y_(1 0) $
  です。$bold(r)$と、$x$軸と$z$軸のまん中の向きとのなす角を$alpha$とすると、$(x + z) slash r = sqrt(2) cos alpha$なので、粒子はこの向きとその逆向きでいちばん見つかりやすく、この向きに垂直な面の上では見つかりません。

  #strong[(2)]　$l = 1$だけなので、$L^2$は確率1で$2 ℏ^2$です。$L_z$の確率は係数の絶対値の2~乗に比例し、$2 pi slash 3 : 4 pi slash 3 : 2 pi slash 3$を合計$8 pi slash 3$で割ると、$L_z = ℏ$が$1 slash 4$、$0$が$1 slash 2$、$-ℏ$が$1 slash 4$です。

  #strong[(3)]　$hat(L)_x = -ii ℏ (y partial_z - z partial_y)$です。$psi$が実数なら、$(y partial_z - z partial_y) psi$も実数なので、$hat(L)_x psi$は「$-ii ℏ$ × 実数の関数」です。$chevron.l L_x chevron.r = integral psi hat(L)_x psi dif V$は、$-ii ℏ$に実数の積分をかけたもので、純虚数になります。ところが$hat(L)_x$はエルミートなので、期待値は実数です。両方を満たすのは0だけです。$y$、$z$の成分も同じです。(2)の$chevron.l L_z chevron.r = ℏ slash 4 - ℏ slash 4 = 0$も、このことと合っています。
]
]
