#import "/template/physics.typ": *

#ans-chapter([第2節　不確かさの合成])

#answer("s2.1", [2.1], aim: [タイプAとタイプBの評価を見分けて不確かさを見積もり、2#sym.wj;乗で足して合成し、おもに決めている不確かさを見分けられること。], back: [#box[第2節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_"A" = s slash sqrt(8) = 0.12 slash 2.83 approx 0.042$~°Cです。くり返し読んだ値の統計から見積もるので、タイプAの評価です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　表示のきざみ0.1~°Cでは、$a = 0.05$~°Cなので$u = 0.05 slash sqrt(3) approx 0.029$~°Cです。説明書の精度では、$a = 0.3$~°Cなので$u = 0.3 slash sqrt(3) approx 0.17$~°Cです。どちらも、くり返しではなく表示や説明書の情報から見積もるので、タイプBの評価です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　3~つは独立とみて、2#sym.wj;乗で足します。
  $ u_"c" = sqrt(0.042^2 + 0.029^2 + 0.17^2) approx sqrt(0.0018 + 0.0008 + 0.0289) approx 0.18 $
  で、合成標準不確かさは約0.18~°Cです。説明書の精度による0.17~°Cが、ほとんどを決めています。何回読んでも、不確かさは0.17~°Cより小さくなりません。
  ]
]

#answer("s2.2", [2.2], aim: [密度の相対的な不確かさを合成し、どの測定を改善すればよいかを見積もり表から判断して、結果を拡張不確かさとともに書けること。], back: [#box[第2節]ステップ4〜6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　てんびんは$a = 0.005 "g"$で$u(m) = 0.005 slash sqrt(3) approx 0.0029 "g"$、ノギスは$a = 0.0025 "cm"$で$u(d) = u(h) = 0.0025 slash sqrt(3) approx 0.00144 "cm"$です（次の計算に使うので、けたを1~つ多く残します）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　密度は
  $ rho = (4 times 25.00) / (pi times 1.200^2 times 2.500) space "g/cm"^3 med approx 8.842 space "g/cm"^3 $
  です。$rho = (4 slash pi) m^1 d^(-2) h^(-1)$なので、相対的な不確かさは
  $ (u_"c" (rho)) / rho & = sqrt((0.0029 / 25.00)^2 + (2 times 0.00144 / 1.200)^2 + (0.00144 / 2.500)^2) \
    & approx sqrt(0.00012^2 + 0.0024^2 + 0.00058^2) approx 0.0025 $
  です。$u_"c" (rho) approx 0.022 space "g/cm"^3$で、結果は$rho = (8.842 plus.minus 0.022) space "g/cm"^3$です。$k = 2$では、2~倍の$0.044 space "g/cm"^3$が拡張不確かさなので、$rho = (8.84 plus.minus 0.04) space "g/cm"^3$（$k = 2$）と書きます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　直径の測定から来る0.0024が最大です。直径は高さより小さいので、同じ目盛りで測ると相対的な不確かさが大きくなります。さらに、密度は直径の逆2乗に比例するため、直径の相対的な不確かさを2~倍してから合成します。
  #block(breakable: false, width: 100%)[見積もり表にまとめると、次のとおりです。
  #align(center, table(columns: 5, align: center, inset: (x: 6pt, y: 3.5pt), stroke: 0.5pt + c.sub,
    [量], [値], [不確かさ], [評価], [$rho$の相対不確かさの内訳],
    [$m$], [25.00~g], [0.0029~g], [タイプB], [0.00012],
    [$d$], [1.200~cm], [0.00144~cm], [タイプB], [$2 times 0.0012 = 0.0024$],
    [$h$], [2.500~cm], [0.00144~cm], [タイプB], [0.00058],
    [$rho$], [8.842~#box[g/cm³]], [0.022~#box[g/cm³]], [合成], [0.0025],
  ))]
  ]
]

#answer("s2.3", [2.3], aim: [共通の系統誤差が差では打ち消し、和では強め合うことを確かめ、2~つの測定の食いちがいを不確かさで判断できること。], back: [#box[第2節]ステップ3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　0の位置のずれ$delta$は、$L_1$にも$L_2$にも同じだけ入るので、差$L_1 - L_2$では打ち消します。残るのは2~つの読みの不確かさだけで
  $ u(L_1 - L_2) = sqrt(0.3^2 + 0.3^2) "mm" med approx 0.42 "mm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　和では共通のずれが$2 delta$になるので
  $ u(L_1 + L_2) = sqrt(0.3^2 + 0.3^2 + (2 times 0.5)^2) "mm" med approx 1.1 "mm" $
  です。$L_1$と$L_2$の不確かさ（どちらも$sqrt(0.3^2 + 0.5^2)$~mm）を独立として2#sym.wj;乗で足すと$sqrt(0.3^2 + 0.3^2 + 0.5^2 + 0.5^2) approx 0.82 "mm"$となり、小さく見積もりすぎます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　差は$0.18$で、その不確かさは$sqrt(0.05^2 + 0.06^2) approx 0.078$なので、約2.3~倍です。偶然だけでこれ以上ずれる確率は約2%なので、食いちがいを疑い、系統誤差を調べる価値があります。
  ]
]
