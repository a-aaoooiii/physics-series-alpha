#import "/template/physics.typ": *

#ans-chapter([第2節　負のエネルギーの問題])

#answer("s2.1", [2.1], aim: [はじめの条件から正と負のエネルギーの部分を求め、負のエネルギーの解を捨てられないことと、すき間の大きさと下限がないと困ることを確かめられること。], back: [#box[第1節]ステップ1の単位換算、#box[第30巻]#sym.wj;#box[第6節]の光子のエネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E_p = sqrt(p^2 + m^2)$として、本文ステップ1の式に$phi_0 = 1$、$dot(phi)_0 = 0$を入れると
  $ A = 1 / 2 (1 + 0) = 1 / 2, quad B = 1 / 2 (1 - 0) = 1 / 2 $
  です。正と負のエネルギーの部分が同じ大きさで入っています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$B = 0$には$phi_0 - ii dot(phi)_0 slash E_p = 0$、つまり
  $ dot(phi)_0 = -ii E_p phi_0 $
  が必要です。時刻0に$partial_t phi = -ii E_p ee^(ii p x)$と選びます。$ee^(-ii E_p t)$の時間微分と同じ形で、はじめから正のエネルギーの波として動かす選び方です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　すき間の幅は$2 m = 1.022$~MeVです。この光子の波長は
  $ lambda = (h c) / E = (1240 "MeV" dot "fm") / (1.022 "MeV") approx 1.21 times 10^3 "fm" = 1.21 times 10^(-12) "m" $
  で、ガンマ線です。光を出してすき間の下へ移れるなら、電子は光を出しながらどこまでも下へ移り続け、原子は安定でいられません（ステップ2）。
  ]
]

#answer("s2.2", [2.2], aim: [クライン-ゴルドン方程式の連続の式を導き、平面波の密度と流れから、負のエネルギーで密度が負になることと流れの向きを確かめられること。], back: [#box[第1節]ステップ3の群速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　方程式に$phi^*$を掛け、その複素共役を引きます。質量の項はどちらも$-m^2 abs(phi)^2$なので消えます。時間微分を左辺に移すと
  $ phi^* partial_t^2 phi-phi partial_t^2 phi^*=phi^* nabla^2 phi-phi nabla^2 phi^* $
  です。左辺を積の微分にまとめるときに生じる$partial_t phi^* partial_t phi$は、引き算で消えます。右辺の勾配の積も同様に消えるので、
  $ partial_t (phi^* partial_t phi - phi partial_t phi^*) = nabla dot (phi^* nabla phi - phi nabla phi^*) $
  です。両辺に$ii slash (2 m)$をかけると、左辺は$partial_t rho$、右辺は$(ii slash (2 m)) nabla dot (dots.c) = -nabla dot bold(j)$（$1 slash ii = -ii$）なので、#h(1.2pt)$partial_t rho + nabla dot bold(j) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial_t phi = -ii E phi$、#h(1.2pt)$nabla phi = ii bold(p) phi$なので
  $ rho = ii / (2 m) (-2 ii E) |N|^2 = E / m |N|^2, quad bold(j) = 1 / (2 m ii) (2 ii bold(p)) |N|^2 = bold(p) / m |N|^2 $
  です。$bold(j) slash rho = bold(p) slash E$で、正のエネルギーでは相対論の粒子の速度です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E < 0$では$rho = (E slash m) |N|^2 < 0$、$bold(j) = (bold(p) slash m) |N|^2$は$bold(p)$と同じ$+x$の向きです。$bold(j) slash rho = bold(p) slash E$は$-x$の向きで、負のエネルギーの波の群速度$upright(d) E slash upright(d) p = -p slash sqrt(p^2 + m^2)$と同じく、$bold(p)$と逆の向きに動きます。
  ]
]

#answer("s2.3", [2.3], aim: [方程式の質量が急に変わると負のエネルギーの成分が生じることと、そのとき保存するのは確率ではなく電荷にあたる量であること、負のエネルギーの成分が生じるのは方程式が時間について2#sym.wj;階だからであることを、模型で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　時刻0で$phi$がつながるので$A + B = 1$、#h(1.2pt)$partial_t phi$がつながるので$-ii m' (A - B) = -ii m$、つまり$A - B = m slash m'$です。
  $ A = 1 / 2 (1 + m / m'), quad B = 1 / 2 (1 - m / m') $
  です。$m' != m$なら$B != 0$で、負のエネルギーの部分が生じます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$m slash m' = 1 slash 2$なので、$A = 3 slash 4$、$B = 1 slash 4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$t < 0$では$phi^* partial_t phi = -ii m$なので、$Q = ii (-ii m - ii m) = 2 m$です。$t > 0$では、#study-ref("read-2")[解説例「止まった粒子の重ね合わせ」]と同じ計算で、振動する項は消えて
  $ Q = 2 m' (|A|^2 - |B|^2) = 2 m' (A - B)(A + B) = 2 m' times m / m' times 1 = 2 m $
  で、同じ値です。保存するのは$Q$で、正のエネルギーの部分の「量」だけが保存するわけではありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　時間について1#sym.wj;階なので、時刻0でつなぐのは$psi$だけです。$t > 0$の解は$C ee^(-ii m' t)$の1~つの形だけで、$psi(0) = 1$から$C = 1$、つまり$psi = ee^(-ii m' t)$です。エネルギー$m'$の解だけで、$ee^(ii m' t)$の部分は生じず、#h(1.2pt)$abs(psi)^2 = 1$のままです。時間について2#sym.wj;階の方程式では、$phi$と$partial_t phi$の2~つをつなぐ必要があり、2~つの条件を満たすには$ee^(-ii m' t)$と$ee^(ii m' t)$の両方が要るので、負のエネルギーの部分がまざりました。$phi$と$partial_t phi$を別々に決められることは、$rho$の符号が決まらないことの原因でもあります（ステップ5）。
  ]
]
