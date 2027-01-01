#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第3節　もつれと2~量子ビット])

#answer("s3.1", [3.1], aim: [テンソル積の行列を正しく並べ、CNOTを射影演算子で書き直し、ベル状態をつくる回路を1#sym.wj;段ずつたどれること。], back: [#box[第3節]ステップ2〜4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$A times.o B$は、$A$の成分ごとに$B$をまるごと数倍して並べます。基底の順は$ket(00)$、$ket(01)$、$ket(10)$、$ket(11)$です。
  $ X times.o I = mat(0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0), quad I times.o X = mat(0, 1, 0, 0; 1, 0, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0) $
  $ket(01)$は2#sym.wj;列目なので、$(X times.o I) ket(01) = ket(11)$、$(I times.o X) ket(01) = ket(00)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ketbra(0, 0)$は$ket(0)$を残して$ket(1)$を0にし、$ketbra(1, 1)$はその逆です。右辺を$ket(0 b)$にかけると、1つ目の項だけが残って$ket(0) times.o I ket(b) = ket(0 b)$です。$ket(1 b)$では2つ目の項だけが残って$ket(1) times.o X ket(b) = ket(1) ket(1 plus.o b)$です。どちらもCNOTの定義と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$H ket(1) = ket(-)$なので、はじめの$H$で$ket(11)$は$ket(-) ket(1)$になり、CNOTで$ket(11) -> ket(10)$となるので
  $ ket(11) -> 1 / sqrt(2) (ket(01) - ket(11)) -> 1 / sqrt(2) (ket(01) - ket(10)) = ket(Psi^-) $
  です。$c_(0 0) c_(1 1) - c_(0 1) c_(1 0) = 0 - (1 slash sqrt(2))(-1 slash sqrt(2)) = 1 slash 2 != 0$なので、積の形に書けません。
  ]
]

#set text(size:11.5pt)
#set par(leading:1.42em)
#answer("s3.2", [3.2], aim: [片方の量子ビットの操作でベル状態が移り合うことを使い、超高密度符号化のしくみと、片方だけでは情報が読めない理由を説明できること。], back: [#box[第3節]ステップ6・7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ6と同じ計算で、$I$なら$ket(Phi^+)$のままです。$X$では$ket(00) -> ket(10)$、$ket(11) -> ket(01)$で$ket(Psi^+)$、$Z$では$ket(11)$の項の符号が変わって$ket(Phi^-)$です。$Z X$では、$ket(Psi^+) = (ket(01) + ket(10)) slash sqrt(2)$にさらに$Z$をかけて、$ket(10)$の項の符号が変わり、$ket(Psi^-)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　4~つのベル状態は正規直交なので、ボブがベル状態の基底で測る回路（図3.1 (c)）を通すと、$ket(Phi^+)$、$ket(Psi^+)$、$ket(Phi^-)$、$ket(Psi^-)$がそれぞれ確率1で00、01、10、11になります。結果から、アリスがどの操作をしたか、つまり2ビットが分かります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　4~つのどのベル状態でも、アリスの量子ビットだけを、どの向きで測っても、結果は半分ずつです（ステップ5の式を読む）。横取りした量子ビットだけからは、4~つの場合を区別できません。2ビットは、2~つの量子ビットの相関に入っているからです。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s3.3", [3.3], aim: [ベル状態を別の基底で書き直して相関を読み取り、#box[第42巻]の1~重項の相関の式と結びつけられること。], back: [#box[第3節]ステップ5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ket(plus.minus ii) = (ket(0) plus.minus ii ket(1)) slash sqrt(2)$の和と差から、$ket(0) = (ket(+ii) + ket(-ii)) slash sqrt(2)$、$ket(1) = -ii (ket(+ii) - ket(-ii)) slash sqrt(2)$です。これを入れると
  $ ket(0) ket(1) = -ii / 2 (ket(+ii) ket(+ii) - ket(+ii) ket(-ii) + ket(-ii) ket(+ii) - ket(-ii) ket(-ii)) $
  $ ket(1) ket(0) = -ii / 2 (ket(+ii) ket(+ii) + ket(+ii) ket(-ii) - ket(-ii) ket(+ii) - ket(-ii) ket(-ii)) $
  です。差をとると、2~つがそろう$ket(+ii) ket(+ii)$と$ket(-ii) ket(-ii)$が消えて
  $ ket(Psi^-) = 1 / sqrt(2) (ket(0) ket(1) - ket(1) ket(0)) = ii / sqrt(2) (ket(+ii) ket(-ii) - ket(-ii) ket(+ii)) $
  です。2~つがそろう項がないので、結果は必ず逆になります（全体にかかる$ii$は、確率を変えません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　量子ビット1が0なら（確率$1 slash 2$）、量子ビット2は$ket(1) = (ket(+) - ket(-)) slash sqrt(2)$で、#h(1.2pt)$+$と$-$が半分ずつです。1のときも同じなので、$0 +$、$0 -$、$1 +$、$1 -$がどれも$1 slash 4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　（1）は、2つとも$y$の向きで測った場合で、$bold(a) = bold(b)$なので$-bold(a) dot bold(b) = -1$、結果は必ず逆です。（2）は$z$と$x$の向きで、$bold(a) dot bold(b) = 0$なので相関は0です。どちらも#box[第42巻]の式と合っています。
  ]
]
