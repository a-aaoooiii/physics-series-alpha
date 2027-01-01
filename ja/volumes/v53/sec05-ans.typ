#import "/template/physics.typ": *

#ans-chapter([第5節　金属と絶縁体])

#answer("s5.1", [5.1], aim: [帯に電子を詰めてフェルミエネルギーを求め、とちゅうまで埋まった帯ではエネルギーが下がり、ちょうど埋まった帯では下がらないことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Z = 1$なので$k_"F" = pi slash (2 a)$です（ステップ2）。$epsilon_"F" = E(k_"F") = epsilon_0 - 2 t cos(pi slash 2) = epsilon_0$で、帯のまん中です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　状態は$k$の上に等しく並ぶので、平均は$abs(k) < k_"F"$の範囲で$k$について平均すればよく
  $ 1 / (2 k_"F") integral_(-k_"F")^(k_"F") (epsilon_0 - 2 t cos k a) dif k = epsilon_0 - (2 t sin k_"F" a) / (k_"F" a) = epsilon_0 - (2 t) / (pi slash 2) = epsilon_0 - (4 t) / pi $
  です。ばらばらの原子の$epsilon_0$より$4 t slash pi approx 1.27 t$だけ低く、原子を近づけて帯を作ると、エネルギーが下がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Z = 2$では$k_"F" = pi slash a$で、同じ計算の$sin k_"F" a = sin pi = 0$なので、平均は$epsilon_0$です。帯の下半分で下がった分と上半分で上がった分が打ち消し、ちょうど埋まった帯では、原子を近づけてもエネルギーは下がりません。
  ]
]

#answer("s5.2", [5.2], aim: [正方格子のゾーンの境目の点で縮退した平面波を数え、Mの4~つの平面波の行列を強束縛近似の輪と同じ形と見て解き、帯が重なる条件を求められること。], back: [#box[第2節]の#study-ref("read-3")[解説例「空の格子」]と確認問題4.1の輪の固有値])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　空の格子で最も低いエネルギーを探すには、逆格子ベクトルを足して波数の長さが最短になる組を数えます。Xでは、$(pi slash a, 0)$と$(-pi slash a, 0)$の2~つの平面波が$E_1$で、2重に縮退しています。Mでは、$(plus.minus pi slash a, plus.minus pi slash a)$の4~つが$2 E_1$で、4重に縮退しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　4~つの波数を$(pi, pi)$、$(-pi, pi)$、$(-pi, -pi)$、$(pi, -pi)$（単位は$1 slash a$）の順に並べると、となりどうしは$(2 pi slash a)(plus.minus 1, 0)$か$(2 pi slash a)(0, plus.minus 1)$だけちがい、行列要素は$-U$です。向かい合う2~つは$(2 pi slash a)(plus.minus 1, plus.minus 1)$だけちがい、行列要素は0です。対角は$2 E_1$なので、#box[第4節]の4~個の原子の輪で$epsilon_0 -> 2 E_1$、$t -> U$とした行列で、固有値は
  $ 2 E_1 - 2 U, quad 2 E_1, quad 2 E_1, quad 2 E_1 + 2 U $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~本目の帯のいちばん上はMの$2 E_1 - 2 U$、2~本目の帯のいちばん下はXの$E_1 + U$です。重なるのは$2 E_1 - 2 U > E_1 + U$、つまり$U < E_1 slash 3$のときです。このとき、単位胞に電子2~つの結晶では、電子が2~本の帯にまたがってとちゅうまで詰まり、金属になります。

  逆に、同じ近似で上下の端の差を取ると
  $ (E_1+U)-(2 E_1-2U)=3U-E_1 $
  です。この差が正なら、下の帯を満たすと次の空いた状態まですき間があります。差が0なら2つの端のエネルギーは同じですが、波数は異なります。
  ]
]

#answer("s5.3", [5.3], aim: [複素共役の状態の確率流が逆向きになることから、ちょうど埋まった帯が電流を運ばないわけを説明し、すき間の大きさで伝導帯の電子の数が大きく変わることと、電子の数から帯の考えが何を言うかを判断できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$psi^*$の確率流は
  $ (ℏ / m) op("Im")(psi nabla psi^*) = (ℏ / m) op("Im")((psi^* nabla psi)^*) = -(ℏ / m) op("Im")(psi^* nabla psi) $
  で、$psi$の確率流と逆向きで同じ大きさです（複素共役をとると虚部の符号が変わる）。ちょうど埋まった帯では、すべての$bold(k)$に電子が入っているので、$psi_(-bold(k)) = psi_(bold(k))^*$の流れが$psi_(bold(k))$の流れを打ち消し、電流は0です。

  電場をかけても、空いた状態がないので電子の入り方は変わりません（ステップ3）。とちゅうまで埋まった帯では、$epsilon_"F"$のすぐ上の空いた状態に電子が移って、#h(1.2pt)$+bold(k)$と$-bold(k)$の入り方がかたよるので、電流が流れます（ステップ4）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$2 k_"B" T = 0.0518$~eVです。ケイ素は$1.12 slash 0.0518 approx 21.6$で$ee^(-21.6) approx 4 times 10^(-10)$、ダイヤモンドは$5.5 slash 0.0518 approx 106$で$ee^(-106) approx 10^(-46)$です。すき間が5~倍ほどちがうだけで、割合は約$5 times 10^(36)$~倍もちがいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　アルミニウムは$Z = 3$で奇数なので、帯の考えではかならず金属です。ダイヤモンドは$Z = 2 times 4 = 8$で偶数なので、4本の帯をちょうど埋められます。すべての向きでそろったすき間があれば絶縁体です（実際に約5.5~eVのすき間があります）。
  ]
]
