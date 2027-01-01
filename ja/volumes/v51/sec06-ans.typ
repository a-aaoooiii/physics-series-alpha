#import "/template/physics.typ": *

#ans-chapter([第6節　フェルミ場])

#answer("s6.1", [6.1], aim: [2#sym.wj;行2#sym.wj;列の行列でフェルミ型の演算子を表し、反交換関係だけから、2~つの粒子の状態の大きさを計算できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(c)$の転置をとって
  $ hat(c)^dagger = mat(0, 0; 1, 0) $
  なので
  $ hat(c) hat(c)^dagger = mat(1, 0; 0, 0), quad hat(c)^dagger hat(c) = mat(0, 0; 0, 1), quad {hat(c), hat(c)^dagger} = mat(1, 0; 0, 1), quad hat(c)^2 = mat(0, 0; 0, 0) $
  です。$hat(N) = hat(c)^dagger hat(c)$は上の2~つめの行列で、#h(1.2pt)$|0 chevron.r$と$|1 chevron.r$の固有値は0と1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(c)^dagger (0, 1)^upright(T) = (0, 0)^upright(T)$、$hat(c) (0, 1)^upright(T) = (1, 0)^upright(T)$なので、$hat(c)^dagger |1 chevron.r = 0$、$hat(c) |1 chevron.r = |0 chevron.r$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　大きさの2#sym.wj;乗は$chevron.l 0|hat(c)_2 hat(c)_1 hat(c)_1^dagger hat(c)_2^dagger|0 chevron.r$です。$hat(c)_1 hat(c)_1^dagger = 1 - hat(c)_1^dagger hat(c)_1$と、$hat(c)_1 hat(c)_2^dagger = -hat(c)_2^dagger hat(c)_1$、$hat(c)_1 |0 chevron.r = 0$から
  $ chevron.l 0|hat(c)_2 hat(c)_1 hat(c)_1^dagger hat(c)_2^dagger|0 chevron.r = chevron.l 0|hat(c)_2 hat(c)_2^dagger|0 chevron.r + chevron.l 0|hat(c)_2 hat(c)_1^dagger hat(c)_2^dagger hat(c)_1|0 chevron.r = chevron.l 0|(1 - hat(c)_2^dagger hat(c)_2)|0 chevron.r = 1 $
  です。
  ]
]

#answer("s6.2", [6.2], aim: [負のエネルギーの解のスピノルを作り、ディラック場のハミルトニアンと電荷を生成消滅演算子で書けること。], back: [#box[第50巻]#sym.wj;#box[第4・7節]の静止スピノルと荷電共役])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u(bold(0), +)^* = u(bold(0), +)$で、$C$の1#sym.wj;列めは$(0, 0, 0, 1)^upright(T)$なので、$v(bold(0), +) = sqrt(2 m) (0, 0, 0, 1)^upright(T)$です。$beta = "diag"(1, 1, -1, -1)$の4~つめの成分は$-1$なので、$beta m v = -m v$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ3の展開に$-ii bold(alpha) dot nabla + beta m$をかけたものと、エルミート共役$hat(psi)^dagger$（和の番号を$bold(q)$、$r$と書きます）は
  $ (-ii bold(alpha) dot nabla + beta m) hat(psi) = sum_(bold(p), s) (E_p hat(b)_(bold(p) s) u ee^(ii bold(p) dot bold(x)) - E_p hat(d)_(bold(p) s)^dagger v ee^(-ii bold(p) dot bold(x))) / sqrt(2 E_p V) $
  $ hat(psi)^dagger = sum_(bold(q), r) (hat(b)_(bold(q) r)^dagger u(bold(q), r)^dagger ee^(-ii bold(q) dot bold(x)) + hat(d)_(bold(q) r) v(bold(q), r)^dagger ee^(ii bold(q) dot bold(x))) / sqrt(2 E_q V) $
  です（1~つめの$u$、$v$は$u(bold(p), s)$、$v(bold(p), s)$）。この2~つをかけて積分します。$hat(b)_(bold(q) r)^dagger hat(b)_(bold(p) s)$の項は$bold(q) = bold(p)$だけが残り
  $ 1 / (2 E_p V) dot E_p dot u(bold(p), r)^dagger u(bold(p), s) dot V = 1 / (2 E_p) dot E_p dot 2 E_p delta_(r s) = E_p delta_(r s) $
  です。$hat(d)_(bold(q) r) hat(d)_(bold(p) s)^dagger$の項も同じく$bold(q) = bold(p)$だけが残り、$v^dagger v = 2 E_p delta_(r s)$から、係数は$-E_p delta_(r s)$です。$hat(b)^dagger hat(d)^dagger$と$hat(d) hat(b)$の項は$bold(q) = -bold(p)$で、$u(-bold(p), r)^dagger v(bold(p), s) = 0$なので消えます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　(2)で$-ii bold(alpha) dot nabla + beta m$をかけないものです。$E_p$と$-E_p$の因子がなくなるだけなので、$hat(b)^dagger hat(b)$と$hat(d) hat(d)^dagger$の係数はどちらも$1$で、#h(1.2pt)$integral hat(psi)^dagger hat(psi) dif^3 x = sum (hat(b)^dagger hat(b) + hat(d) hat(d)^dagger)$です。
  ]
]

#answer("s6.3", [6.3], aim: [交換関係ではエネルギーに下限がなく、反交換関係では下限があることを1~つの状態で確かめ、スピン$1 slash 2$の粒子がフェルミ粒子になる理由を説明し、対の状態のエネルギーを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(d) hat(d)^dagger = hat(d)^dagger hat(d) + 1$なので、$hat(H) = -E_p (hat(d)^dagger hat(d) + 1)$です。$(hat(d)^dagger)^n |0 chevron.r$は$hat(d)^dagger hat(d)$の固有値$n$の状態なので、エネルギーは$-(n + 1) E_p$です。$n$はいくらでも大きくできるので、下限はありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(d) hat(d)^dagger = 1 - hat(d)^dagger hat(d)$なので、$hat(H) = E_p (hat(d)^dagger hat(d) - 1)$です。$hat(d)^dagger hat(d)$の固有値は0と1だけなので、固有値は$-E_p$（#h(1.2pt)$|0 chevron.r$）と0（$hat(d)^dagger |0 chevron.r$）の2~つです。(1)では$hat(d)^dagger$をかけるたびにエネルギーがいくらでも下がり、いちばん低い状態がありませんが、反交換関係なら固有値は2~つだけで、下限があります。スピン$1 slash 2$のディラック場では、負のエネルギーの解につく$hat(d) hat(d)^dagger$の項の係数が$-E_p$になるので（ステップ4）、エネルギーに下限があるためには、反交換関係で量子化するしかありません。反交換関係で量子化した粒子は、1~つの状態に0か1~個しか入れないフェルミ粒子です（ステップ1・2）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = 2 sqrt((0.50 "MeV")^2 + (0.511 "MeV")^2) = 2 times 0.715 "MeV" approx 1.43$~MeVです。
  ]
]
