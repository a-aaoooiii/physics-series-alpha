#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [水素の準位から光の波長を求め、1sの波動関数で期待値を積分して、1#sym.wj;次の摂動のエネルギーのずれを求められること。], back: [#box[第41巻第6・7節]の水素原子と#box[第43巻第1節]の摂動論])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E_n = -13.6 "eV" slash n^2$なので、$E_2 - E_1 = 13.6 times (1 - 1 slash 4) "eV" med = 10.2$~eVです。波長は$lambda = h c slash E = 1240 slash 10.2 "nm" med approx 122$~nm（紫外線、ライマン$alpha$線）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$abs(psi)^2 = ee^(-2 r slash a_0) slash (pi a_0^3)$で、体積の要素は$4 pi r^2 dif r$なので、#h(1.2pt)$integral_0^infinity r^k ee^(-b r) dif r = k! slash b^(k + 1)$を使って
  $ chevron.l r chevron.r = 4 / a_0^3 integral_0^infinity r^3 ee^(-2 r slash a_0) dif r = 4 / a_0^3 times (3! thin a_0^4) / 16 = 3 / 2 a_0 $
  です。1#sym.wj;次のずれは$chevron.l hat(V) chevron.r = lambda chevron.l r chevron.r = 3 lambda a_0 slash 2$です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [角運動量の合成で$j$と状態の数を数え、$hat(bold(L)) dot hat(bold(S))$の値を$j$で表し、スピンのエネルギーの差を数で見積もれること。], back: [#box[第42巻第1・5節]のボーア磁子と角運動量の合成、#box[第43巻第5節]のスピン軌道相互作用])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$j = l plus.minus 1 slash 2$で、$j = 3 slash 2$（4~つの状態）と$j = 1 slash 2$（2~つの状態）です。合わせて$3 times 2 = 6$で、合成の前の状態の数と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(bold(J))^2 = hat(bold(L))^2 + hat(bold(S))^2 + 2 hat(bold(L)) dot hat(bold(S))$から
  $ (hat(bold(L)) dot hat(bold(S))) / ℏ^2 = 1 / 2 (j (j + 1) - l (l + 1) - s (s + 1)) $
  です。$l = 1$、$s = 1 slash 2$では
  $ j = 3 / 2 : quad (15 slash 4 - 2 - 3 slash 4) / 2 = 1 / 2, quad j = 1 / 2 : quad (3 slash 4 - 2 - 3 slash 4) / 2 = -1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギーの差は
  $ g mu_"B" B = 2 times 9.27 times 10^(-24) times 1.0 "J" med approx 1.85 times 10^(-23) "J" med approx 1.16 times 10^(-4) "eV" $
  です。振動数は$1.85 times 10^(-23) slash (6.626 times 10^(-34)) "Hz" med approx 2.8 times 10^(10)$~Hz、つまり約28~GHz（マイクロ波）です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [調和振動子の準位と生成消滅演算子のはたらきを書き、運動量の2#sym.wj;乗の期待値を演算子で計算し、ポアソン分布の確率と分散を求められること。], back: [#box[第39巻第5節]の調和振動子、#box[第40巻第9節]の生成消滅演算子、#box[第34巻第5節]のポアソン分布])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E_n = (n + 1 slash 2) ℏ omega$（$n = 0, 1, 2, dots$）、$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$、$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(p)^2 = -(m ℏ omega slash 2)(hat(a)^dagger - hat(a))^2$で、$chevron.l 0|(hat(a)^dagger - hat(a))^2|0 chevron.r$のうち0でないのは$-chevron.l 0|hat(a) hat(a)^dagger|0 chevron.r = -1$だけです（$hat(a) |0 chevron.r = 0$）。よって$chevron.l p^2 chevron.r = m ℏ omega slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$P(0) = ee^(-2) approx 0.14$、$P(2) = 2^2 ee^(-2) slash 2! = 2 ee^(-2) approx 0.27$です。分散は平均と同じ2です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [選択則で許される遷移を見分け、寿命からエネルギーの幅を求め、1#sym.wj;次の摂動の遷移確率が使える範囲を言えること。], back: [#box[第44巻第1〜3節]の遷移確率、寿命と選択則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Delta l = plus.minus 1$のものが許されます。3s→2p（$l$：0→1）と3p→1s（1→0）は許され、3d→1s（2→0）と2s→1s（0→0）は許されません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ℏ slash tau = 6.58 times 10^(-16) slash (16 times 10^(-9)) "eV" med approx 4.1 times 10^(-8)$~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　遷移確率が1よりずっと小さいあいだです。1#sym.wj;次の摂動は、はじめの状態の係数がほとんど1のままだとして計算しているので、確率が大きくなると使えません（この巻の#box[第6節]で、その先を求めます）。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [ボルツマン因子で準位の数の比を求め、プランク分布で光子の数の平均を求め、ドップラー効果の1#sym.wj;次で振動数のずれを見積もれること。], back: [#box[第36巻第1節]のボルツマン因子、#box[第45巻第8節]のプランク分布、#box[第29巻第7節]のドップラー効果])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k_"B" T = 8.617 times 10^(-5) times 300 "eV" med approx 0.02585$~eVです。$2.1 slash 0.02585 approx 81.2$なので、比は$ee^(-81.2) approx 5 times 10^(-36)$です。上の状態には、ほとんど原子がいません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chevron.l n chevron.r = 1 slash (ee^1 - 1) approx 0.58$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　近づく光源では$f = f_0 (1 + v slash c)$なので、ずれは
  $ f_0 v / c = 5.09 times 10^(14) times 300 / (2.998 times 10^8) "Hz" med approx 5.1 times 10^8 "Hz" $
  で、約510~MHz高く見えます。
  ]
]
