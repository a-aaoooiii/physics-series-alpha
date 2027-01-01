#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [ユニタリ行列とエルミート行列を確かめ、固有値とトレースの関係を使えること。], back: [#box[第8巻第9節]と#box[第9巻第1・2・4節]の行列と固有値])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$U^dagger$は、転置して成分の共役をとった行列で、1#sym.wj;行目が$(1, -ii) slash sqrt(2)$、2#sym.wj;行目が$(1, ii) slash sqrt(2)$です。
  $ U^dagger U = 1 / 2 mat(1 + (-ii) ii, 1 + (-ii)(-ii); 1 + ii dot ii, 1 + ii (-ii)) = 1 / 2 mat(2, 0; 0, 2) = I $
  なので、ユニタリです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　転置すると1#sym.wj;行目$(1, 1 + ii)$、2#sym.wj;行目$(1 - ii, 0)$で、成分の共役をとるともとの$A$に戻るので、$A^dagger = A$です。固有方程式は
  $ (1 - lambda)(-lambda) - (1 - ii)(1 + ii) = lambda^2 - lambda - 2 = (lambda - 2)(lambda + 1) = 0 $
  で、固有値は$2$と$-1$です（エルミート行列なので実数です）。和は$1$で、トレース$1 + 0 = 1$に等しくなります。
  ]
]

#set text(size:11.8pt)
#set par(leading:1.55em)
#answer("in2", [2], kind: [入口テスト], aim: [測定の確率と期待値、射影演算子による測ったあとの状態、エネルギーの固有状態の時間発展を使えること。], back: [#box[第40巻第2・5・8節]の測定と時間発展、#box[第38巻第9節]の期待値])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　確率は係数の大きさの2#sym.wj;乗なので、#h(1.2pt)$+1$が$1 slash 3$、#h(1.2pt)$-1$が$|sqrt(2) ii|^2 slash 3 = 2 slash 3$です。期待値は、測定値にその確率を掛けて足します。
  $ chevron.l hat(A) chevron.r = (+1) times 1/3 + (-1) times 2/3 = -1/3 $
  負の値が出る確率のほうが大きいので、平均も負になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$braket(u_1, u_1) = 1$なので、$hat(P)_1^2 = ket(u_1) braket(u_1, u_1) bra(u_1) = ketbra(u_1, u_1) = hat(P)_1$です。$hat(P)_1 ket(psi) = ket(u_1) slash sqrt(3)$です。$1 slash sqrt(3)$で割ると、#h(1.2pt)$+1$を得た直後の状態は$ket(u_1)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギーの固有状態には、時間とともに$ee^(-ii E t slash ℏ)$がかかるので
  $ ket(psi(t)) = 1 / sqrt(3) (ee^(-ii E_1 t slash ℏ) ket(u_1) + sqrt(2) ii thin ee^(-ii E_2 t slash ℏ) ket(u_2)) $
  です。#h(1.2pt)$|ee^(-ii E t slash ℏ)| = 1$なので、係数の大きさは変わらず、確率は$1 slash 3$、$2 slash 3$のままです。
  ]
]

#set text(size:11pt)
#set par(leading:1.2em)
#answer("in3", [3], kind: [入口テスト], aim: [パウリ行列の積と期待値を計算し、$z$向きの磁場の中のスピンの向きの時間変化を求められること。], back: [#box[第42巻第2・3節]のスピンと#box[第40巻第8節]の時間発展])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_x$は1#sym.wj;行目$(0, 1)$、2#sym.wj;行目$(1, 0)$、$sigma_y$は1#sym.wj;行目$(0, -ii)$、2#sym.wj;行目$(ii, 0)$、$sigma_z$は1#sym.wj;行目$(1, 0)$、2#sym.wj;行目$(0, -1)$です。
  $ sigma_x sigma_y = mat(0, 1; 1, 0) mat(0, -ii; ii, 0) = mat(ii, 0; 0, -ii) = ii sigma_z $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sigma_x$は上向きと下向きを入れかえるので、この状態はそのまま$sigma_x$の固有値$+1$の固有状態で、$chevron.l sigma_x chevron.r = 1$です。上向きと下向きが$1 slash 2$ずつなので、$chevron.l sigma_z chevron.r = 1 slash 2 - 1 slash 2 = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　上向きにはエネルギー$ℏ omega slash 2$、下向きには$-ℏ omega slash 2$が対応するので
  $ ket(psi(t)) = 1 / sqrt(2) (ee^(-ii omega t slash 2) lr(|arrow.t chevron.r) + ee^(ii omega t slash 2) lr(|arrow.b chevron.r)) $
  です。係数を$c_arrow.t$、$c_arrow.b$とすると、$chevron.l sigma_x chevron.r = c_arrow.t^* c_arrow.b + c_arrow.b^* c_arrow.t$なので
  $ chevron.l sigma_x chevron.r = 1 / 2 (ee^(ii omega t) + ee^(-ii omega t)) = cos omega t $
  です。スピンの向きは、$z$#sym.wj;軸のまわりを角振動数$omega$で回ります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("in4", [4], kind: [入口テスト], aim: [1~重項が積の形に書けないことと、測ったあとの状態、2~つのスピンの相関を計算できること。], back: [#box[第42巻第4・5・7節]のテンソル積と1~重項の相関])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　係数は$c_(arrow.t arrow.t) = c_(arrow.b arrow.b) = 0$、$c_(arrow.t arrow.b) = 1 slash sqrt(2)$、$c_(arrow.b arrow.t) = -1 slash sqrt(2)$です。$c_(arrow.t arrow.t) c_(arrow.b arrow.b) - c_(arrow.t arrow.b) c_(arrow.b arrow.t) = 0 + 1 slash 2 != 0$なので、積の形には書けません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　スピン1が上向きの項は$lr(|arrow.t arrow.b chevron.r)$だけなので、測ったあとはこの項だけが残り、スピン2は下向きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sigma_z times.o sigma_z$は、2~つのスピンの向きが同じなら$+1$、逆なら$-1$をかけるので、1~重項では$-1$です。$sigma_z times.o sigma_x$を1~重項にかけると、#h(1.2pt)$lr(|arrow.t arrow.b chevron.r) -> lr(|arrow.t arrow.t chevron.r)$#h(1.2pt)、#h(1.2pt)$lr(|arrow.b arrow.t chevron.r) -> -lr(|arrow.b arrow.b chevron.r)$で
  $ (sigma_z times.o sigma_x) 1 / sqrt(2) (lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) = 1 / sqrt(2) (lr(|arrow.t arrow.t chevron.r) + lr(|arrow.b arrow.b chevron.r)) $
  となり、1~重項と直交するので、期待値は0です。したがって、積の平均は
  $ cos theta times (-1) + sin theta times 0 = -cos theta $
  です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [離散フーリエ変換を定義どおりに計算して戻し、状態数からボルツマンのエントロピーを求められること。], back: [#box[第10巻第3節]の離散フーリエ変換と#box[第35巻第4節]のエントロピー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_0$と$u_2$だけが残り、$U_j = 1 + ee^(-2 pi ii dot 2 j slash 4) = 1 + (-1)^j$なので、$j = 0, 1, 2, 3$の順に$U_j = 2, 0, 2, 0$です。戻す式は
  $ u_1 = 1 / 4 sum_j U_j ee^(2 pi ii j slash 4) = 1 / 4 (2 + 2 ee^(pi ii)) = 1 / 4 (2 - 2) = 0 $
  で、もとの値に戻ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　向きの組は$W = 2^N$~通りなので、$S = k_"B" ln 2^N = N k_"B" ln 2$です。$N = 3$で上向きがちょうど1~個なら、どれが上向きかの3~通りなので、$S = k_"B" ln 3$です。
  ]
]
