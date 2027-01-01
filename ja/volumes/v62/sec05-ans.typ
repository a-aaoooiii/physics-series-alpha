#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第5節　部分系の状態とエントロピー])

#answer("s5.1", [5.1], aim: [係数の行列から縮約密度行列を求め、定義の和とも一致することを確かめ、片方だけの測定の確率を縮約密度行列で計算し、固有値からエントロピーを計算して、2~つの部分で等しくなることを確かめられること。], back: [#box[第5節]ステップ2・4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　行をA、列をBとして
  $ C = 1 / sqrt(3) mat(1, 1; 1, 0), quad rho_"A" = C C^dagger = 1 / 3 mat(2, 1; 1, 1) $
  です。定義の和$(rho_"A")_(i k) = sum_j c_(i j) c_(k j)^*$でも、係数がすべて実数なので
  $ (rho_"A")_(0 0) = c_(0 0)^2 + c_(0 1)^2 = 2 / 3, quad (rho_"A")_(0 1) = c_(0 0) c_(1 0) + c_(0 1) c_(1 1) = 1 / 3, quad (rho_"A")_(1 1) = c_(1 0)^2 + c_(1 1)^2 = 1 / 3 $
  で、同じです。Aだけを$ket(plus.minus)$で測って$+$が出る確率は、$ket(+) = (ket(0) + ket(1)) slash sqrt(2)$なので、$rho_"A"$の成分をすべて足して2で割った$mel(+, rho_"A", +) = (2 + 1 + 1 + 1) slash 6 = 5 slash 6$です。

  全体の状態で、$ket(+) ket(0)$が出る確率$2 slash 3$と$ket(+) ket(1)$が出る確率$1 slash 6$を足しても同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$det C = (0 - 1) slash 3 = -1 slash 3$なので、$op("tr") rho_"A"^2 = 1 - 2 slash 9 = 7 slash 9$です（成分の2#sym.wj;乗の和$(4 + 1 + 1 + 1) slash 9$とも合います）。固有値は
  $ lambda = 1 / 2 (1 plus.minus sqrt(1 - 4 / 9)) = 1 / 2 (1 plus.minus sqrt(5) / 3) approx 0.873, 0.127 $
  で、エントロピーは
  $ S = -0.873 ln 0.873 - 0.127 ln 0.127 approx 0.119 + 0.262 = 0.381 $
  です。$ln 2 approx 0.693$で割って、約0.55ビットです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　Aの添字をそろえて足す$(rho_"B")_(j l) = sum_i c_(i j) c_(i l)^*$では
  $ (rho_"B")_(0 0) = c_(0 0)^2 + c_(1 0)^2 = 2 / 3, quad (rho_"B")_(0 1) = c_(0 0) c_(0 1) + c_(1 0) c_(1 1) = 1 / 3, quad (rho_"B")_(1 1) = c_(0 1)^2 + c_(1 1)^2 = 1 / 3 $
  です。$rho_"A"$と同じ行列なので、固有値もエントロピーも同じです。
  ]
]

#set text(size:11.1pt)
#set par(leading:1.38em)
#answer("s5.2", [5.2], aim: [ベル状態・積の形の状態・古典的に混ざった集まりで、部分の状態とエントロピーを求め、部分だけではもつれを見分けられないことを説明できること。], back: [#box[第5節]ステップ2・3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ket(Psi^-)$の係数は$c_(0 1) = 1 slash sqrt(2)$、$c_(1 0) = -1 slash sqrt(2)$だけなので
  $ C = 1 / sqrt(2) mat(0, 1; -1, 0), quad C C^dagger = 1 / 2 I $
  です。$rho_"A" = I slash 2$、$S(rho_"A") = ln 2$（1ビット）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ket(+) ket(0)$は積の形なので、ステップ3（式を読むの「積の形なら」）のとおり$rho_"A" = ketbra(+, +)$、$rho_"B" = ketbra(0, 0)$です。どちらも$op("tr") rho^2 = 1$の純粋な状態で、エントロピーは0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$rho_2$の成分で、Bの添字をそろえて足すと、$(rho_"A")_(0 0) = mel(00, rho_2, 00) + mel(01, rho_2, 01) = 1 slash 2$、$(rho_"A")_(1 1) = 1 slash 2$、対角でない成分は0なので、$rho_"A" = I slash 2$です。全体は固有値$1 slash 2$が2~つの混合状態なので、$S(rho_2) = ln 2$、部分も$S(rho_"A") = ln 2$です。ベル状態では全体が$S = 0$、部分が$ln 2$でした。部分の状態は同じでも、全体のエントロピーがちがいます。$S(rho_"A") = ln 2$がもつれの量になっているのは、全体が純粋なベル状態のほうです。混ぜた集まりの部分の$ln 2$は、全体にもともとあるふつうの確率の不確かさ（$S(rho_2) = ln 2$）が、部分に見えているだけです。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s5.3", [5.3], aim: [固有値からエントロピーを自然対数とビットで計算し、完全に混ざった状態のエントロピーを、ボルツマンのエントロピーと結びつけられること。], back: [#box[第5節]ステップ5〜7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$S = -0.9 ln 0.9 - 0.1 ln 0.1 approx 0.0948 + 0.2303 = 0.325$です。$ln 2$で割って、約0.47ビットです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$I slash 2^n$の固有値は、$1 slash 2^n$が$2^n$~個です。
  $ S = -2^n times 1 / 2^n ln 1 / 2^n = ln 2^n = n ln 2 $
  で、$ln 2$を1ビットと数えると、$n$~ビットです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　（2）から$S = 10^23 ln 2$なので
  $ k_"B" S = 10^23 times 1.38 times 10^(-23) "J/K" med times 0.693 approx 0.96 "J/K" $
  です。$W = 2^(10^23)$~通りの並びを同じ確率で数えたボルツマンのエントロピー$k_"B" ln W$と同じです。
  ]
]
