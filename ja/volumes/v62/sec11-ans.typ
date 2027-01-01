#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第11節　量子誤り訂正])

#answer("s11.1", [11.1], aim: [ビット反転の符号のシンドロームを補助の量子ビットで求め、誤りが2~個のときに失敗するようすと、失敗する確率を導いて、符号が役に立つ条件を求められること。], back: [#box[第11節]ステップ1〜4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$X_3$のあとの状態は$alpha ket(001) + beta ket(110)$です。補助の量子ビットには$b_1 plus.o b_2$と$b_2 plus.o b_3$が書き込まれます。$ket(001)$では$0 plus.o 0 = 0$、$0 plus.o 1 = 1$、$ket(110)$では$1 plus.o 1 = 0$、$1 plus.o 0 = 1$で、どちらの項も$0$、$1$です。全体は
  $ (alpha ket(001) + beta ket(110)) ket(0) ket(1) $
  という積の状態なので、補助の量子ビットを測ると確実に$0$、$1$が出て、符号化した状態は変わりません。

  表の$X_3$のシンドローム$(+1, -1)$と一致し、$X_3$をかけて直せます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　状態は$alpha ket(101) + beta ket(010)$です。1~個目と2~個目はちがい、2~個目と3~個目もちがうので、シンドロームは$(-1, -1)$で、表にしたがって$X_2$をかけます。
  $ X_2 (alpha ket(101) + beta ket(010)) = alpha ket(111) + beta ket(000) $
  これは$beta ket(0) + alpha ket(1)$を符号化した状態で、$alpha$と$beta$が入れかわってしまい、直せていません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　反転が0~個か1~個なら直せ、2~個以上で失敗します。ちょうど2~個が反転するのは、どの2~個かで3~通りあり、それぞれの確率は$p^2 (1 - p)$、3~個とも反転する確率は$p^3$なので、失敗する確率は
  $ 3 p^2 (1 - p) + p^3 = 3 p^2 - 2 p^3 $
  です。これが$p slash 10$以下になるのは、$p > 0$で割って移項した$2 p^2 - 3 p + 1 slash 10 >= 0$のときです。$2 p^2 - 3 p + 1 slash 10 = 0$の解は、解の公式で$3 slash 4 plus.minus sqrt(8.2) slash 4$で、小さいほうは約$0.034$（大きいほうは1をこえる）なので、$p <= 0.034$にすればよいです。

  $1 slash 10$を1にすると、本文の$p < 1 slash 2$になります。
  ]
]

#set text(size:11.5pt)
#set par(leading:1.42em)
#answer("s11.2", [11.2], aim: [位相反転の符号で、$X$の積のシンドロームを計算し、つくり方と、直せる誤り・直せない誤りを確かめられること。], back: [#box[第11節]ステップ5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Z ket(+) = ket(-)$、$Z ket(-) = ket(+)$なので、状態は$alpha ket(+ - +) + beta ket(- + -)$です。$X ket(plus.minus) = plus.minus ket(plus.minus)$なので、$X_1 X_2$の値は、どちらの項も$(+1)(-1) = (-1)(+1) = -1$で、$X_2 X_3$も$-1$です。2~個目に$Z$をかけて直します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　CNOT 2~回で$alpha ket(000) + beta ket(111)$になり、3~個に$H$をかけると、$H ket(0) = ket(+)$、$H ket(1) = ket(-)$から$alpha ket(+ + +) + beta ket(- - -)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$X ket(+) = ket(+)$、$X ket(-) = -ket(-)$なので、状態は$alpha ket(+ + +) - beta ket(- - -)$になります。$X_1 X_2$と$X_2 X_3$の値は、どちらの項でも$+1$なので、シンドロームは「誤りなし」で、何もしません。残った状態は$alpha ket(0) - beta ket(1)$を符号化したもので、もとに戻っていません。たとえば$alpha=beta=1 slash sqrt(2)$なら、復号した状態は$ket(-)$です。元の$ket(+)$とは直交します。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s11.3", [11.3], aim: [1~量子ビットの誤りをパウリ行列で分け、ビット反転の符号が位相の誤りに弱いことと、9~量子ビットの符号なら連続な位相の誤りも直せることを確かめられること。], back: [#box[第11節]ステップ6・7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$e_0 I + e_1 X + e_2 Y + e_3 Z$の成分は、左上$e_0 + e_3$、右下$e_0 - e_3$、右上$e_1 - ii e_2$、左下$e_1 + ii e_2$です。これを$a$、$d$、$b$、$c$と等しいとおいて解くと
  $ e_0 = (a + d) / 2, quad e_3 = (a - d) / 2, quad e_1 = (b + c) / 2, quad e_2 = (ii (b - c)) / 2 $
  です。どんな$a$、$b$、$c$、$d$でも1~通りに決まるので、4~つの行列は1#sym.wj;次独立で、すべての2#sym.wj;行2#sym.wj;列の行列を表せます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Z_1 ket(000) = ket(000)$、$Z_1 ket(111) = -ket(111)$なので、状態は
  $ cos theta / 2 (alpha ket(000) + beta ket(111)) - ii sin theta / 2 (alpha ket(000) - beta ket(111)) = alpha ee^(-ii theta slash 2) ket(000) + beta ee^(ii theta slash 2) ket(111) $
  です。どちらの項もシンドロームは$(+1, +1)$なので、何もしません。残った状態は、$alpha$と$beta$の相対的な位相が$theta$だけずれた状態の符号で、もとに戻っていません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　誤りのあとの状態は、$cos (theta slash 2)$~倍のもとの状態と、#h(1.2pt)$-ii sin (theta slash 2)$~倍の$Z_5$がかかった状態の和です。5~個目は2つ目の組（4〜6~個目）に入るので、$Z_5$がかかると、2つ目の組の$ket(000) plus.minus ket(111)$の符号が変わります。3~個の$X$の積は、$(ket(000) plus.minus ket(111)) slash sqrt(2)$に$plus.minus 1$をかけるので、組どうしの符号が同じなら$+1$、ちがえば$-1$です。もとの状態ではどちらの量も$+1$、$Z_5$がかかった状態では2つ目の組だけ符号がちがうので、どちらも$-1$です（$ket(0)$と$ket(1)$のどちらを符号化した状態でも同じ）。したがって、確率$cos^2 (theta slash 2)$で$(+1, +1)$が出て状態はもとのまま、確率$sin^2 (theta slash 2)$で$(-1, -1)$が出て$Z_5$がかかった状態になり（全体の位相$-ii$は除く）、2つ目の組のどれか1~個に$Z$をかけて直せます。
  ]
]
