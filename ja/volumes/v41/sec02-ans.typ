#import "/template/physics.typ": *

#ans-chapter([第2節　角運動量演算子])

#answer("s2.1", [2.1], aim: [正準交換関係と積の規則で、角運動量どうし、角運動量と位置の交換子を計算し、ポアソン括弧との対応と、$hat(L)_z$が$r$だけの関数と交換する理由を説明できること。], back: [#study-ref("qin4")[入口テスト4]の積の規則、第2節ステップ2])[
  #strong[(1)]　$hat(L)_y = hat(z) hat(p)_x - hat(x) hat(p)_z$、$hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x$を4~つの交換子に分けます。交換しないのは$hat(x)$と$hat(p)_x$が出会う組だけなので
  $ [hat(z) hat(p)_x, hat(x) hat(p)_y] = hat(z) hat(p)_y [hat(p)_x, hat(x)] = -ii ℏ hat(z) hat(p)_y, quad [hat(x) hat(p)_z, hat(y) hat(p)_x] = hat(y) hat(p)_z [hat(x), hat(p)_x] = ii ℏ hat(y) hat(p)_z $
  で、残りの2~つ$[hat(z) hat(p)_x, hat(y) hat(p)_x]$と$[hat(x) hat(p)_z, hat(x) hat(p)_y]$は0です。符号に気をつけて足すと
  $ [hat(L)_y, hat(L)_z] = -ii ℏ hat(z) hat(p)_y + ii ℏ hat(y) hat(p)_z = ii ℏ (hat(y) hat(p)_z - hat(z) hat(p)_y) = ii ℏ hat(L)_x $
  です。

  #strong[(2)]　$hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x$のうち、$hat(x)$と交換しないのは$hat(p)_x$だけなので
  $ [hat(L)_z, hat(x)] = -hat(y) [hat(p)_x, hat(x)] = -hat(y) (-ii ℏ) = ii ℏ hat(y) $
  です。同じく、$[hat(L)_z, hat(y)] = hat(x) [hat(p)_y, hat(y)] = -ii ℏ hat(x)$です。$hat(L)_z$には$hat(p)_z$がないので、$[hat(L)_z, hat(z)] = 0$です。ポアソン括弧は${L_z, x} = y$、${L_z, y} = -x$、${L_z, z} = 0$で、交換子の$1 slash (ii ℏ)$~倍です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　積の規則と(2)から
  $ [hat(L)_z, hat(x)^2] = hat(x) [hat(L)_z, hat(x)] + [hat(L)_z, hat(x)] hat(x) = 2 ii ℏ hat(x) hat(y), quad [hat(L)_z, hat(y)^2] = -2 ii ℏ hat(x) hat(y) $
  で、$[hat(L)_z, hat(z)^2] = 0$なので、和は0です。$hat(L)_z$は$r^2$と交換するので、$r^2$のべきの和で書ける$r$だけの関数とも交換します。

  $hat(L)_z = -ii ℏ partial slash partial phi$（ステップ5）は$r$を変えないからです。
  ]
]

#answer("s2.2", [2.2], aim: [方位角だけの関数を$hat(L)_z$の固有関数で展開し、測って出る値と確率、期待値を求め、微分の形の演算子でも確かめ、$hat(L)_z$がエルミートになることを示せること。], back: [第2節ステップ5・6、第40巻第1節の部分積分])[
  #strong[(1)]　$cos^2 phi = (1 + cos 2 phi) slash 2$と$cos 2 phi = (ee^(2 ii phi) + ee^(-2 ii phi)) slash 2$から
  $ Phi = C (1 / 2 + 1 / 4 ee^(2 ii phi) + 1 / 4 ee^(-2 ii phi)) $
  です。

  #strong[(2)]　$ee^(ii m phi)$は$m$がちがえば直交し、どれも$|ee^(ii m phi)|^2$の積分が$2 pi$なので、確率は係数の絶対値の2~乗に比例します。$1 slash 4 : 1 slash 16 : 1 slash 16$を合計の$3 slash 8$で割ると、$L_z = 0$が確率$2 slash 3$、$L_z = 2 ℏ$と$L_z = -2 ℏ$がそれぞれ確率$1 slash 6$です。規格化の定数は、$integral_0^(2 pi) cos^4 phi dif phi = 3 pi slash 4$から$C^2 = 4 slash (3 pi)$です。

  #strong[(3)]　$chevron.l L_z chevron.r = 2 ℏ slash 6 - 2 ℏ slash 6 = 0$、$chevron.l L_z^2 chevron.r = 4 ℏ^2 (1 slash 6 + 1 slash 6) = 4 ℏ^2 slash 3$です。微分で計算すると、$Phi^* = Phi$（実数）で、$Phi' = -C sin 2 phi$、$Phi'' = -2 C cos 2 phi$なので
  $ -ℏ^2 integral_0^(2 pi) Phi Phi'' dif phi = 2 C^2 ℏ^2 integral_0^(2 pi) (1 + cos 2 phi) / 2 cos 2 phi dif phi = C^2 ℏ^2 times pi = 4 / 3 ℏ^2 $
  で、一致します（$cos 2 phi$の1~周の積分は0、$cos^2 2 phi$の積分は$pi$）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　部分積分で
  $ integral_0^(2 pi) f^* (-ii ℏ g') dif phi = [-ii ℏ f^* g]_0^(2 pi) + integral_0^(2 pi) (-ii ℏ f')^* g dif phi $
  です。$f$、$g$は1~周でもとの値にもどるので端の項は0で、$hat(L)_z$はエルミートです（周期条件を外すと、端の項が残る場合があります）。
  ]
]

#answer("s2.3", [2.3], aim: [角運動量の交換関係から、$hat(L)^2$と成分の交換、固有状態での期待値、同時固有状態の制限を導けること。], back: [第2節ステップ3・4の交換関係])[
  #strong[(1)]　$[hat(L)_x^2, hat(L)_x] = 0$なので、$hat(L)_y^2$と$hat(L)_z^2$の項だけが残ります。$[hat(L)_y, hat(L)_x] = -ii ℏ hat(L)_z$、$[hat(L)_z, hat(L)_x] = ii ℏ hat(L)_y$を使うと
  $ [hat(L)_y^2, hat(L)_x] = hat(L)_y [hat(L)_y, hat(L)_x] + [hat(L)_y, hat(L)_x] hat(L)_y = -ii ℏ (hat(L)_y hat(L)_z + hat(L)_z hat(L)_y) $
  $ [hat(L)_z^2, hat(L)_x] = hat(L)_z [hat(L)_z, hat(L)_x] + [hat(L)_z, hat(L)_x] hat(L)_z = ii ℏ (hat(L)_z hat(L)_y + hat(L)_y hat(L)_z) $
  で、足すと0です。

  #strong[(2)]　$hat(L)_z |psi chevron.r = m ℏ |psi chevron.r$とします。$hat(L)_z$はエルミートなので、ブラでも$chevron.l psi|hat(L)_z = m ℏ chevron.l psi|$です。したがって
  $ chevron.l L_x chevron.r = 1 / (ii ℏ) (chevron.l psi|hat(L)_y hat(L)_z|psi chevron.r - chevron.l psi|hat(L)_z hat(L)_y|psi chevron.r) = 1 / (ii ℏ) (m ℏ chevron.l L_y chevron.r - m ℏ chevron.l L_y chevron.r) = 0 $
  です。$hat(L)_y = [hat(L)_z, hat(L)_x] slash (ii ℏ)$を使えば、同じように$chevron.l L_y chevron.r = 0$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(L)_x psi = a psi$、$hat(L)_y psi = b psi$とすると
  $ ii ℏ hat(L)_z psi = [hat(L)_x, hat(L)_y] psi = hat(L)_x (b psi) - hat(L)_y (a psi) = (b a - a b) psi = 0 $
  なので、$hat(L)_z psi = 0$です。さらに、$ii ℏ hat(L)_x psi = [hat(L)_y, hat(L)_z] psi = hat(L)_y (hat(L)_z psi) - hat(L)_z (b psi) = 0$から$a = 0$、同じく$b = 0$です。2~つの成分の同時固有状態は、3~つの成分がすべて0の状態だけです。
  ]
]
