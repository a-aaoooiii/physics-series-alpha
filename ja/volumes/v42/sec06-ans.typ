#import "/template/physics.typ": *

#ans-chapter([第6節　クレブシュ-ゴルダン係数])

#answer("s6.1", [6.1], aim: [下げる演算子と直交性で係数を求め、できた状態が規格化・直交・いちばん上の条件を満たすことを確かめられること。], back: [#study-ref("qin1")[入口テスト1]の昇降演算子、第6節ステップ3・4])[
  #strong[(1)]　$hat(L)_- |0 chevron.r = sqrt(2) ℏ lr(|-1 chevron.r)$、$hat(L)_- |1 chevron.r = sqrt(2) ℏ |0 chevron.r$、$hat(S)_- lr(|arrow.t chevron.r) = ℏ lr(|arrow.b chevron.r)$、$hat(S)_- lr(|arrow.b chevron.r) = 0$を使うと
  $ hat(J)_- |3 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) (sqrt(2) ℏ lr(|-1 chevron.r) lr(|arrow.t chevron.r) + ℏ |0 chevron.r lr(|arrow.b chevron.r)) + sqrt(1 / 3) sqrt(2) ℏ |0 chevron.r lr(|arrow.b chevron.r) $
  $ = ℏ (2 / sqrt(3) lr(|-1 chevron.r) lr(|arrow.t chevron.r) + 2 sqrt(2 / 3) |0 chevron.r lr(|arrow.b chevron.r)) $
  です。左辺は$hat(J)_- |3 slash 2, 1 slash 2 chevron.r = ℏ sqrt((3 slash 2 + 1 slash 2)(3 slash 2 - 1 slash 2 + 1)) |3 slash 2, -1 slash 2 chevron.r = 2 ℏ |3 slash 2, -1 slash 2 chevron.r$なので、$2 ℏ$で割って
  $ |3 slash 2, -1 slash 2 chevron.r = sqrt(1 / 3) lr(|-1 chevron.r) lr(|arrow.t chevron.r) + sqrt(2 / 3) |0 chevron.r lr(|arrow.b chevron.r) $
  です。

  #strong[(2)]　2乗の和は$2 slash 3 + 1 slash 3 = 1$です。$|3 slash 2, 1 slash 2 chevron.r$との内積は、同じ基底の係数をかけて足し
  $ sqrt(2 / 3) times sqrt(1 / 3) + (-sqrt(1 / 3)) times sqrt(2 / 3) = 0 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(L)_+ |1 chevron.r = 0$、$hat(S)_+ lr(|arrow.b chevron.r) = ℏ lr(|arrow.t chevron.r)$、$hat(L)_+ |0 chevron.r = sqrt(2) ℏ |1 chevron.r$、$hat(S)_+ lr(|arrow.t chevron.r) = 0$なので
  $ hat(J)_+ |1 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) ℏ |1 chevron.r lr(|arrow.t chevron.r) - sqrt(1 / 3) sqrt(2) ℏ |1 chevron.r lr(|arrow.t chevron.r) = 0 $
  です。$J = 1 slash 2$の組のいちばん上なので、上げると0になります。
  ]
]

#answer("s6.2", [6.2], aim: [係数の2乗を確率として読み、期待値や$J$の確率、角度の分布の規格化を計算できること。], back: [第6節ステップ5、#study-ref("read-6")[解説例「$l = 1$の電子の角度の分布」]])[
  #block(width:100%,breakable:false)[
  #strong[(1)]　$|3 slash 2, 1 slash 2 chevron.r = sqrt(2 slash 3) |0 chevron.r lr(|arrow.t chevron.r) + sqrt(1 slash 3) |1 chevron.r lr(|arrow.b chevron.r)$なので、$(L_z, S_z) = (0, ℏ slash 2)$が確率$2 slash 3$、$(ℏ, -ℏ slash 2)$が確率$1 slash 3$で出ます。期待値は
  $ chevron.l hat(L)_z chevron.r = 1 / 3 ℏ, quad chevron.l hat(S)_z chevron.r = 2 / 3 dot ℏ / 2 + 1 / 3 dot (-ℏ / 2) = ℏ / 6 $
  で、和は$ℏ slash 3 + ℏ slash 6 = ℏ slash 2$です。$hat(J)_z = hat(L)_z + hat(S)_z$の値$M ℏ$と合います。
  ]

  #strong[(2)]　最上端を1段下げた状態と、それに直交する状態を使います。$m_l=1$でスピンが下の項の係数を、各状態から取り出すと
  $ |1 chevron.r lr(|arrow.b chevron.r) = sqrt(1 / 3) |3 slash 2, 1 slash 2 chevron.r + sqrt(2 / 3) |1 slash 2, 1 slash 2 chevron.r $
  で、$J = 3 slash 2$が確率$1 slash 3$、$J = 1 slash 2$が確率$2 slash 3$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif Omega = sin theta dif theta dif phi$で
  $ integral cos^2 theta dif Omega = 2 pi integral_0^pi cos^2 theta sin theta dif theta = 2 pi times 2 / 3 = (4 pi) / 3 $
  です。$integral dif Omega = 4 pi$なので$integral sin^2 theta dif Omega = 4 pi - 4 pi slash 3 = 8 pi slash 3$で
  $ 1 / (8 pi) ((8 pi) / 3 + 4 times (4 pi) / 3) = 1 / (8 pi) times (24 pi) / 3 = 1 $
  です。
  ]
]

#answer("s6.3", [6.3], aim: [第5節の結果を係数の表として読み直して0になる係数の理由を言えること、別の合成でも同じ作り方ができること、$hat(J)^2$の式から$hat(bold(L)) dot hat(bold(S))$の値を出せること。], back: [第5節ステップ3〜5、第6節ステップ2・3])[
  #strong[(1)]　$|1, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$、$|0, 0 chevron.r = (lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$なので、表は
  #align(center, table(columns: 3, stroke: none, align: center, inset: 4pt,
    [], [$|1, 0 chevron.r$], [$|0, 0 chevron.r$],
    [$lr(|arrow.t arrow.b chevron.r)$], [$1 slash sqrt(2)$], [$1 slash sqrt(2)$],
    [$lr(|arrow.b arrow.t chevron.r)$], [$1 slash sqrt(2)$], [$-1 slash sqrt(2)$],
  ))
  です。$lr(|arrow.t arrow.t chevron.r)$、$lr(|arrow.b arrow.b chevron.r)$は$hat(S)_z$の固有値が$plus.minus ℏ$で、固有値0の2~つの列とは違う固有値の固有状態なので直交し、係数は0です。

  #block(width:100%,breakable:false)[
  #strong[確認問題6.3　解答の続き]

  #strong[(2)]　$|2, 2 chevron.r = |1 chevron.r |1 chevron.r$に$hat(J)_-$をほどこすと$sqrt(2) ℏ (|0 chevron.r |1 chevron.r + |1 chevron.r |0 chevron.r)$で、左辺は$hat(J)_- |2, 2 chevron.r = 2 ℏ |2, 1 chevron.r$なので
  $ |2, 1 chevron.r = 1 / sqrt(2) (|1 chevron.r |0 chevron.r + |0 chevron.r |1 chevron.r) $
  です。$M = 1$の空間は$|1 chevron.r |0 chevron.r$と$|0 chevron.r |1 chevron.r$の2~次元で、これに直交し、$m_1 = 1$の項を正にすると
  $ |1, 1 chevron.r = 1 / sqrt(2) (|1 chevron.r |0 chevron.r - |0 chevron.r |1 chevron.r) $
  ]
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(bold(L))$と$hat(bold(S))$は違う自由度の演算子で交換するので、$hat(bold(L)) dot hat(bold(S)) = (hat(J)^2 - hat(L)^2 - hat(S)^2) slash 2$です。値は
  $ ℏ^2 / 2 (J (J + 1) - 2 - 3 / 4) $
  で、$J = 3 slash 2$では$ℏ^2 slash 2 times (15 slash 4 - 11 slash 4) = ℏ^2 slash 2$、$J = 1 slash 2$では$ℏ^2 slash 2 times (3 slash 4 - 11 slash 4) = -ℏ^2$です。$J = 1 slash 2$では、$hat(bold(L))$と$hat(bold(S))$が逆向きに近い組み合わせになっています。
  ]
]
