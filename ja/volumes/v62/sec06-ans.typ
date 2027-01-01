#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第6節　量子テレポーテーション])

#answer("s6.1", [6.1], aim: [ベル状態の基底への書き直しを自分で確かめ、具体的な状態で補正の表をたどり、結果の確率が状態によらない理由と、もとの状態がアリスに残らない理由を説明できること。], back: [#box[第6節]ステップ2〜4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　定義から、$ket(Phi^+) + ket(Phi^-) = (2 slash sqrt(2)) ket(00)$、$ket(Phi^+) - ket(Phi^-) = (2 slash sqrt(2)) ket(11)$なので、#h(1.2pt)$sqrt(2)$で割って$ket(00) = (ket(Phi^+) + ket(Phi^-)) slash sqrt(2)$、$ket(11) = (ket(Phi^+) - ket(Phi^-)) slash sqrt(2)$です。$ket(Psi^plus.minus)$の和と差からも、同じように$ket(01)$と$ket(10)$の式が出ます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha = beta = 1 slash sqrt(2)$をステップ2の式に入れると、ボブの量子ビットは
  - $ket(Phi^+)$：$ket(+)$で、そのまま。
  - $ket(Phi^-)$：$(ket(0) - ket(1)) slash sqrt(2) = ket(-)$で、$Z ket(-) = ket(+)$。
  - $ket(Psi^+)$：$(ket(1) + ket(0)) slash sqrt(2) = ket(+)$で、$X ket(+) = ket(+)$。
  - $ket(Psi^-)$：$(ket(1) - ket(0)) slash sqrt(2) = -ket(-)$で、$X$をかけて$ket(-)$、さらに$Z$をかけて$ket(+)$。
  です。どの結果でも、補正のあとは$ket(+)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ2の式の各項は、係数$1 slash 2$、ベル状態（大きさ1）、$ket(psi)$にゲートをかけた状態（ゲートはユニタリなので大きさ1）の積です。各項の大きさは$1 slash 2$で、確率はその2#sym.wj;乗の$1 slash 4$です。$alpha$、$beta$は、ゲートをかけた状態の中にしか入っていないので、確率にはかかわりません。同じ理由で、測ったあとのアリスの量子ビット1・2は、出たベル状態（図6.1の回路なら$ket(m_1 m_2)$）で、$alpha$、$beta$によりません。$alpha$、$beta$が残るのはボブの量子ビットだけで、もとの$ket(psi)$はアリスの手元に残りません。
  ]
]

#set text(size:11.1pt)
#set par(leading:1.38em)
#answer("s6.2", [6.2], aim: [分け合うベル状態が変わっても、同じ書き直しで補正の表をつくり直せること、2ビットが届く前のボブの状態が$I slash 2$になることを確かめられること。], back: [#box[第6節]ステップ2・3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ket(psi) ket(Psi^-) = (alpha ket(001) - alpha ket(010) + beta ket(101) - beta ket(110)) slash sqrt(2)$を、量子ビット1・2の基底ごとにまとめると、$ket(00)$に$alpha ket(1)$、$ket(01)$に$-alpha ket(0)$、$ket(10)$に$beta ket(1)$、$ket(11)$に$-beta ket(0)$がかかります。ステップ2の4~つの式を入れて
  $ & 1 / 2 ket(Phi^+) (alpha ket(1) - beta ket(0)) + 1 / 2 ket(Phi^-) (alpha ket(1) + beta ket(0)) \
    & + 1 / 2 ket(Psi^+) (-alpha ket(0) + beta ket(1)) + 1 / 2 ket(Psi^-) (-alpha ket(0) - beta ket(1)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ボブの量子ビットは、$ket(Phi^+)$なら$X Z ket(psi)$なので$X$のあと$Z$、$ket(Phi^-)$なら$X ket(psi)$なので$X$、$ket(Psi^+)$なら$-Z ket(psi)$なので$Z$、$ket(Psi^-)$なら$-ket(psi)$なので何もしなくてよい（全体の位相だけ）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ボブの量子ビットは、$ket(psi)$、$Z ket(psi)$、$X ket(psi)$、$X Z ket(psi)$が確率$1 slash 4$ずつ混ざった集まりで、全体の位相を除けばステップ5と同じ4~つです（全体の位相は密度行列を変えません）。ブロッホ球の向きの平均は$bold(0)$なので、$I slash 2$です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s6.3", [6.3], aim: [4~量子ビットの状態に、2~つの量子ビットのベル状態での測定を当てはめ、出会っていない量子ビットのあいだにもつれが移ることを示せること。], back: [#box[第6節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ket(Phi^+)_(2 3)$の結果が出たときの状態は、量子ビット2・3を$ket(Phi^+)$に射影したもの（$bra(Phi^+)$をかけたもの）です。$braket(Phi^+, a b) = (delta_(a 0) delta_(b 0) + delta_(a 1) delta_(b 1)) slash sqrt(2)$なので、$a = b$の項だけが残り
  $ 1 / 2 times 1 / sqrt(2) (ket(0)_1 ket(0)_4 + ket(1)_1 ket(1)_4) = 1 / 2 ket(Phi^+)_(1 4) $
  です。規格化すると、量子ビット1・4は$ket(Phi^+)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　残った状態の大きさが$1 slash 2$なので、確率は$(1 slash 2)^2 = 1 slash 4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　光子を遠くまで送ると途中で失われやすいので、遠く離れた2#sym.wj;点にじかにベル状態を配るのはむずかしくなります。近い点どうしでベル状態をつくっておき、中間の点でこの操作をくり返せば、遠い2#sym.wj;点のあいだにベル状態をつなげられます。そのベル状態を使えば、テレポーテーションで遠くへ状態を送れます。
  ]
]
