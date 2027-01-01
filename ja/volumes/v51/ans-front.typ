#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [ラグランジアンから運動方程式とハミルトニアンを作り、場のラグランジアン密度から波動方程式を導き、保存量の理由を言えること。], back: [#box[第12巻]#sym.wj;#box[第3・5節]の変分、#box[第13巻]#sym.wj;#box[第2節]の保存量、#box[第14巻]#sym.wj;#box[第2節]のハミルトニアン、#box[第31巻]#sym.wj;#box[第8節]の弦])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$L$を$dot(x)$と$x$で微分すると
  $ (partial L) / (partial dot(x)) = m dot(x), quad (partial L) / (partial x) = -m omega^2 x $
  なので、オイラー-ラグランジュ方程式は$m dot.double(x) = -m omega^2 x$です。一般化運動量は$p = m dot(x)$で
  $ H = p dot(x) - L = p^2 / (2 m) + 1 / 2 m omega^2 x^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial cal(L) slash partial u_t = rho u_t$、#h(1.2pt)$partial cal(L) slash partial u_x = -S u_x$、#h(1.2pt)$partial cal(L) slash partial u = 0$なので、場のオイラー-ラグランジュ方程式は
  $ partial / (partial t) (rho u_t) + partial / (partial x) (-S u_x) = 0, quad "つまり" quad rho u_(t t) = S u_(x x) $
  で、速さ$sqrt(S slash rho)$の波動方程式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　オイラー-ラグランジュ方程式$(dif slash upright(d) t)(partial L slash partial dot(x)) = partial L slash partial x$の右辺が0なので、一般化運動量$p = partial L slash partial dot(x)$が保存します。場所をずらしても$L$が変わらない対称性から、運動量の保存が出てくる例です（ネーターの定理）。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [ハイゼンベルク描像の運動方程式を使い、振動子の基底状態のゆらぎを求め、位置と運動量の固有状態の関係からデルタ関数の式を導けること。], back: [#box[第40巻]#sym.wj;#box[第6節]の位置表示と#box[第8・9節]の時間発展と生成消滅演算子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　運動方程式は$dif hat(A) slash upright(d) t = ii [hat(H), hat(A)]$です。$[hat(p), hat(q)] = -ii$から
  $ [hat(H), hat(q)] = 1 / 2 (hat(p) [hat(p), hat(q)] + [hat(p), hat(q)] hat(p)) = -ii hat(p) $
  $ [hat(H), hat(p)] = omega^2 / 2 (hat(q) [hat(q), hat(p)] + [hat(q), hat(p)] hat(q)) = ii omega^2 hat(q) $
  なので、$dif hat(q) slash upright(d) t = ii (-ii hat(p)) = hat(p)$、$dif hat(p) slash upright(d) t = ii (ii omega^2 hat(q)) = -omega^2 hat(q)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(a) |0 chevron.r = 0$と、そのブラ$chevron.l 0|hat(a)^dagger = 0$から、$chevron.l 0|hat(q)|0 chevron.r = 0$です。$(hat(a) + hat(a)^dagger)^2$のうち、期待値が残るのは$hat(a) hat(a)^dagger$だけなので
  $ chevron.l 0|hat(q)^2|0 chevron.r = 1 / (2 omega) chevron.l 0|hat(a) hat(a)^dagger|0 chevron.r = 1 / (2 omega) chevron.l 0|(1 + hat(a)^dagger hat(a))|0 chevron.r = 1 / (2 omega) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l x|x' chevron.r = delta(x - x')$に$1 = integral |p chevron.r chevron.l p| dif p$をはさむと
  $ delta(x - x') = integral chevron.l x|p chevron.r chevron.l p|x' chevron.r dif p = 1 / (2 pi) integral ee^(ii p x) ee^(-ii p x') dif p $
  なので、#h(1.2pt)$integral ee^(ii p (x - x')) dif p = 2 pi delta(x - x')$です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [周期的な関数の直交性、ガウス積分の平方完成、ばねでつないだおもりの列の分散関係を使えること。], back: [#box[第10巻]#sym.wj;#box[第3・7節]のフーリエ級数とガウス積分、#box[第9巻]#sym.wj;#box[第9節]の格子振動])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$n = n'$なら被積分関数は1で、積分は$L$です。$n != n'$なら
  $ integral_0^L ee^(ii (k - k') x) dif x = (ee^(2 pi ii (n - n')) - 1) / (ii (k - k')) = 0 $
  です。まとめて$L delta_(n n')$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$-a x^2 + b x = -a (x - b slash (2 a))^2 + b^2 slash (4 a)$と平方完成し、$x - b slash (2 a)$を新しい変数にすると
  $ integral_(-oo)^oo ee^(-a x^2 + b x) dif x = sqrt(pi / a) ee^(b^2 slash (4 a)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　運動方程式$M dot.double(u)_j = K (u_(j + 1) - 2 u_j + u_(j - 1))$に入れ、$ee^(ii k a) - 2 + ee^(-ii k a) = -4 sin^2 (k a slash 2)$を使うと、$omega = 2 sqrt(K slash M) abs(sin(k a slash 2))$です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [クーロンゲージで電場と磁場をベクトルポテンシャルで書き、電磁波が横波であることと、エネルギー密度・ポインティングベクトルの式を言えること。], back: [#box[第21巻]#sym.wj;#box[第4・7節]の電磁場のエネルギーとクーロンゲージ、#box[第23巻]#sym.wj;#box[第2節]の横波])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(E) = -partial bold(A) slash partial t$、$bold(B) = nabla times bold(A)$で、$bold(A)$の各成分は波動方程式$partial_t^2 bold(A) = nabla^2 bold(A)$を満たします。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nabla dot bold(E) = -(bold(k) dot bold(E)_0) sin(bold(k) dot bold(x) - omega t)$です。電荷のない空間では、これがすべての場所と時刻で0なので、$bold(k) dot bold(E)_0 = 0$、つまり$bold(E)_0 perp bold(k)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギー密度$u$とポインティングベクトル$bold(S)$は
  $ u = epsilon_0 / 2 bold(E)^2 + bold(B)^2 / (2 mu_0), quad bold(S) = (bold(E) times bold(B)) / mu_0 $
  です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [黄金律、占有数、負のエネルギーの問題、反粒子の意味を言えること。], back: [#box[第44巻]#sym.wj;#box[第2・4・5節]の黄金律と同種粒子、#box[第45巻]#sym.wj;#box[第1節]の占有数、#box[第50巻]#sym.wj;#box[第2・7節]の密度と反粒子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Gamma = 2 pi abs(V_(f i))^2 rho(E_f)$です。$Gamma$は単位時間あたりに遷移する確率、$V_(f i)$ははじめの状態と終わりの状態のあいだの摂動の行列要素、$rho(E_f)$は終わりの状態の、エネルギー$E_f = E_i$での状態密度です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ボース粒子は$0, 1, 2, dots$のどれでも、フェルミ粒子は0か1だけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　方程式に入れると$-k^2 + omega^2 - m^2 = 0$なので
  $ omega = plus.minus sqrt(k^2 + m^2) $
  です。負の$omega$の解のエネルギーは$-sqrt(k^2 + m^2)$です。方程式が時間について2#sym.wj;階なので、ふつうのはじめの条件ではこの解が必ず入って捨てられず、エネルギーに下限がなくなり、安定な状態がなくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ある粒子と同じ質量とスピンをもち、電荷と、スピンに対する磁気モーメントの向きが逆の粒子です。電子の反粒子が陽電子（電荷$+e$）です。
  ]
]
