#import "/template/physics.typ": *

#ans-chapter([第2節　群の表現])

#answer("s2.1", [2.1], aim: [2~次元の表現の行列を積で作り、群のかけ算と合うことと、行列式が1~次元の表現になることを確かめられること。], back: [#study-ref("qin1")[入口テスト1]の回転行列と行列式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　積の表で$s_1 r = s_2$なので、$D(s_2) = D(s_1) D(r)$です。
  $ D(s_1) D(r) = mat(-1, 0; 0, 1) mat(-1 slash 2, -sqrt(3) slash 2; sqrt(3) slash 2, -1 slash 2) = mat(1 slash 2, sqrt(3) slash 2; sqrt(3) slash 2, -1 slash 2) $
  です。$210 degree$の向きの単位ベクトル$(-sqrt(3) slash 2, -1 slash 2)$にかけると、同じベクトルに戻ります。それに垂直な$(1 slash 2, -sqrt(3) slash 2)$にかけると$(-1 slash 2, sqrt(3) slash 2)$で、符号が変わります。

  したがって、$210 degree$の向きの直線について折り返す行列です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　計算すると
  $ D(s_1) D(s_2) = mat(-1, 0; 0, 1) mat(1 slash 2, sqrt(3) slash 2; sqrt(3) slash 2, -1 slash 2) = mat(-1 slash 2, -sqrt(3) slash 2; sqrt(3) slash 2, -1 slash 2) = D(r) $
  で、$s_1 s_2 = r$と合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回転の行列の行列式は$cos^2 theta + sin^2 theta = 1$です。折り返しの行列の行列式は、$D(s_1)$では$-1$、$D(s_2)$では$-1 slash 4 - 3 slash 4 = -1$、$D(s_3)$も同じく$-1$です。$det(A B) = det A det B$なので、$g$に$det D(g)$を対応させると、積の規則を守ります。回転で1、裏返しで$-1$なので、ステップ1の2~つめの表現です。
  ]
]

#answer("s2.2", [2.2], aim: [3~つの原子の上の状態の表現を行列で書き、新しい基底で1~次元と2~次元のブロックに分かれることを確かめられること。], back: [#box[第2節]ステップ3・4の基底の取りかえ])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$s_3$は$|1 chevron.r$と$|2 chevron.r$を入れかえ、#h(1.2pt)$|3 chevron.r$を変えないので、$k$#sym.wj;列めに$|g(k) chevron.r$の成分を並べて
  $ D(s_3) = mat(0, 1, 0; 1, 0, 0; 0, 0, 1) $
  です。ステップ3の行列をかけると、$D(r) D(s_1)$の1~行めは$(0, 1, 0)$、2~行めは$(1, 0, 0)$、3~行めは$(0, 0, 1)$で、$D(s_3)$と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r$は$|1 chevron.r -> |2 chevron.r$#h(1.2pt)、#h(1.2pt)$|2 chevron.r -> |3 chevron.r$#h(1.2pt)、#h(1.2pt)$|3 chevron.r -> |1 chevron.r$と移すので
  $ hat(G)_r |y chevron.r = (2 |2 chevron.r - |3 chevron.r - |1 chevron.r) / sqrt(6) $
  です。#h(1.2pt)$|x chevron.r$との内積は$(-1 - 2) slash sqrt(12) = -sqrt(3) slash 2$、#h(1.2pt)$|y chevron.r$との内積は$(-2 - 2 + 1) slash 6 = -1 slash 2$なので、$hat(G)_r |y chevron.r = -(sqrt(3) slash 2) |x chevron.r - (1 slash 2) |y chevron.r$です。$D(r)$の2~列め$(-sqrt(3) slash 2, -1 slash 2)$と同じ係数です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$s_1$は$|2 chevron.r$と$|3 chevron.r$を入れかえるので
  $ hat(G)_(s_1) |x chevron.r = (|2 chevron.r - |3 chevron.r) / sqrt(2) = -|x chevron.r, quad hat(G)_(s_1) |y chevron.r = (2 |1 chevron.r - |3 chevron.r - |2 chevron.r) / sqrt(6) = |y chevron.r $
  です。#h(1.2pt)$|A chevron.r$は変わらないので、$D'(s_1)$は対角に$1$、#h(1.2pt)$-1$、$1$が並び、ほかが0の行列です。右下の2~行2~列は、ステップ2の$D(s_1)$と同じです。
  ]
]

#answer("s2.3", [2.3], aim: [正方形に並んだ原子の電子のエネルギーを求め、縮退した2~つの状態が回転で移り合い、裏返しで分かれることから、2~次元の既約表現があることを説明できること。], back: [#study-ref("qin2")[入口テスト2]の固有ベクトル、#box[第2節]ステップ5の既約性])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　位置を反時計回りに1〜4とし、原子$k$のとなりは$k plus.minus 1$（4の次は1）とします。$hat(H)$を状態にかけると、各位置の係数は「となりの2~つの係数の和の$-t$~倍」になります。$(1, 1, 1, 1)$では各位置で$-t (1 + 1) = -2 t$~倍なので、エネルギーは$-2 t$です。$(1, -1, 1, -1)$では、どの位置もとなりの2~つが自分と逆の符号なので、#h(1.2pt)$-t times (-2) = 2 t$~倍で、エネルギーは$2 t$です。$(1, 0, -1, 0)$では、位置1・3のとなりはどちらも0、位置2のとなりは$1 + (-1) = 0$、位置4も0なので、$hat(H)$をかけると0になり、エネルギーは0です。$(0, 1, 0, -1)$も同じで、エネルギーは0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$90 degree$の回転は、位置$k$の係数を位置$k + 1$に移します。$(1, 0, -1, 0)$は$(0, 1, 0, -1)$になり、$(0, 1, 0, -1)$は$(1, 0, -1, 0)$の$-1$~倍の$(-1, 0, 1, 0)$になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギー0の2~つの状態の集まりは、群の操作で自分の中に移るので、表現をつくります。原子1と3を通る対角線の裏返しは位置2と4を入れかえ、$(1, 0, -1, 0)$を変えず（固有値$1$）、$(0, 1, 0, -1)$の符号を変えます（固有値$-1$）。固有値が違うので、裏返しの固有ベクトルはこの2~つ（の定数倍）だけですが、(2)の回転はこの2~つを移し合うので、どちらも回転の固有ベクトルではありません。共通の固有ベクトルがないので、複素数の係数でも1~次元のブロックに分けられず、既約です（ステップ5と同じ考え方）。回転だけでは$(1, minus.plus ii, -1, plus.minus ii)$が固有ベクトル（固有値$plus.minus ii$）になり、分けられないとは言えません。
  ]
]
