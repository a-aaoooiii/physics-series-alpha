#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第4節　密度行列])

#set text(size:10pt)
#set par(leading:0.91em)
#answer("s4.1", [4.1], aim: [混ざった集まりの密度行列を求めて混合状態かどうかを判定し、ブロッホ球の中の点を2~通りに求め、同じ密度行列をつくる別の集まりを固有値から見つけ、測定では区別できない理由を説明できること。], back: [#box[第4節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ketbra(0, 0)$と$ketbra(+, +)$の行列を、確率で重みをつけて足します。
  $ rho = 3 / 4 mat(1, 0; 0, 0) + 1 / 4 dot 1 / 2 mat(1, 1; 1, 1) = mat(7 slash 8, 1 slash 8; 1 slash 8, 1 slash 8) $
  対角の成分の和は$7 slash 8 + 1 slash 8 = 1$です。$rho^2$の対角の成分の和は、成分がすべて実数で対称なので、すべての成分の2#sym.wj;乗の和になり
  $ op("tr") rho^2 = (7 / 8)^2 + 2 (1 / 8)^2 + (1 / 8)^2 = 52 / 64 = 13 / 16 < 1 $
  で、混合状態です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$rho = (I + bold(r) dot bold(sigma)) slash 2$の成分は、対角が$(1 plus.minus r_z) slash 2$、右上が$(r_x - ii r_y) slash 2$です。$(1 + r_z) slash 2 = 7 slash 8$から$r_z = 3 slash 4$、右上の$1 slash 8$から$r_x = 1 slash 4$、$r_y = 0$です。弦の上の点の式でも
  $ bold(r) = 3 / 4 (0, 0, 1) + 1 / 4 (1, 0, 0) = (1 / 4, 0, 3 / 4) $
  で一致します。$ket(+)$が出る確率は、$(1 + r_x) slash 2 = 5 slash 8$です。また
  $ op("tr") rho^2 = 1 / 2 (1 + |bold(r)|^2) = 1 / 2 (1 + 10 / 16) = 13 / 16 $
  で、（1）とも合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$|bold(r)| = sqrt(10) slash 4 approx 0.791$なので、固有値は$(1 plus.minus 0.791) slash 2 approx 0.895$、$0.105$です。固有ベクトルは、ブロッホ球の向き$plus.minus bold(r) slash abs(bold(r)) = plus.minus (1, 0, 3) slash sqrt(10)$の2~つの状態で、たがいに直交します。向き$(1, 0, 3) slash sqrt(10)$の状態を確率$0.895$、反対の向きの状態を確率$0.105$で混ぜると、$bold(r) = (0.895 - 0.105) (1, 0, 3) slash sqrt(10) approx (0.25, 0, 0.75)$で、同じ密度行列になります。どんな量の期待値も、どんな測定の確率も$rho$だけで決まる（ステップ4）ので、もとの集まりとこの集まりは、どう測っても区別できません。
  ]
]

#set text(size:11.5pt)
#set par(leading:1.42em)
#answer("s4.2", [4.2], aim: [記録しない測定で対角でない成分が消えること、ゲートでブロッホ球の点が回ること、ゲートでは$op("tr") rho^2$が変わらないことを確かめられること。], back: [#box[第4節]ステップ6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ketbra(+, +)$の成分は4~つとも$1 slash 2$です。対角でない成分が0になり、$rho = (1 slash 2) I$です。ブロッホ球では、表面の点$(1, 0, 0)$が中心に移ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$H$を両側からかけると、$X$と$Z$は入れ替わり、$Y$だけが符号を変えます。
  $ H rho H = 1/2 (I + r_x Z - r_y Y + r_z X) $
  $X$、$Y$、$Z$の順に係数を読み取ると、新しい$bold(r)$は$(r_z, -r_y, r_x)$です。長さは変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$U^dagger U = I$と$op("tr")(A B) = op("tr")(B A)$を使うと
  $ op("tr")(U rho U^dagger U rho U^dagger) = op("tr")(U rho^2 U^dagger) = op("tr")(rho^2 U^dagger U) = op("tr") rho^2 $
  です。ゲートで$op("tr") rho^2$は変わらないので、$op("tr") rho^2 < 1$の混合状態は、ゲートをかけても混合状態のままです。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s4.3", [4.3], aim: [2~量子ビットの密度行列を書き、ベル状態と、古典的に混ざった集まりのちがいを、測定の確率と$op("tr") rho^2$の両方で示せること。], back: [#box[第4節]ステップ4・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　基底の順を$ket(00)$、$ket(01)$、$ket(10)$、$ket(11)$として
  $ rho_1 = 1 / 2 mat(1, 0, 0, 1; 0, 0, 0, 0; 0, 0, 0, 0; 1, 0, 0, 1), quad rho_2 = 1 / 2 mat(1, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 1) $
  です。$rho_1$だけに、$ket(00)$と$ket(11)$をつなぐ対角でない成分があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[第3節]で見たように、$ket(Phi^+)$は$ket(++)$と$ket(--)$を係数$1 slash sqrt(2)$ずつで重ね合わせた状態なので、$rho_1$でそろう確率は$1 slash 2 + 1 slash 2 = 1$です。$rho_2$では、#h(1.2pt)$|braket(++, 00)|^2 = |braket(++, 11)|^2 = 1 slash 4$から
  $ mel(++, rho_2, ++) = 1 / 2 (1 / 4 + 1 / 4) = 1 / 4 $
  で、同じように$mel(--, rho_2, --) = 1 slash 4$なので、そろう確率は$1 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$op("tr") rho_1^2 = 1$（純粋な状態）、$op("tr") rho_2^2 = (1 slash 2)^2 + (1 slash 2)^2 = 1 slash 2$（混合状態）です。
  ]
]
