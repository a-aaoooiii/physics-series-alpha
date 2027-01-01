#import "/template/physics.typ": *

#ans-chapter([第3節　指標])

#answer("s3.1", [3.1], aim: [正三角形の群の指標の表を、行列と類から確かめ、直交性を計算できること。], back: [#study-ref("qs2.1")[確認問題2.1]の裏返しの行列])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#box[第2節]の確認問題2.1から、$D(s_2)$の対角の成分は$1 slash 2$と$-1 slash 2$、$D(s_3)$も$1 slash 2$と$-1 slash 2$なので、トレースはどちらも0で、$D(s_1)$の$-1 + 1 = 0$と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　類の元の数$(1, 2, 3)$をかけて足します。
  $ Gamma_1 dot Gamma_1 : 1 + 2 + 3 = 6, quad Gamma_2 dot Gamma_2 : 1 + 2 + 3 = 6, quad Gamma_3 dot Gamma_3 : 4 + 2 times 1 + 0 = 6 $
  $ Gamma_1 dot Gamma_2 : 1 + 2 - 3 = 0, quad Gamma_1 dot Gamma_3 : 2 - 2 + 0 = 0, quad Gamma_2 dot Gamma_3 : 2 - 2 + 0 = 0 $
  で、どれも直交性のとおりです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　積の表から$s_2 r = s_3$、$s_3 s_2 = r^2$なので、$s_2 r s_2^(-1) = s_2 r s_2 = s_3 s_2 = r^2$です。$s_2$で$r$を移しても$r^2$になり、$r$と$r^2$は同じ類です。
  ]
]

#answer("s3.2", [3.2], aim: [動きや状態の表現の指標を求め、直交性で既約表現に分けて、平行移動と回転を除いた振動を数えられること。], back: [#study-ref("read-3")[解説例「三角形の分子の振動」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　動かない原子ごとに、その$z$の変わり方（$1$か$-1$）を足します。$e$では3、$r$では動かない原子がないので0、$s_k$では原子$k$だけが残り、$z$の符号が変わるので$-1$です。$chi = (3, 0, -1)$から
  $ m_1 = (3 + 0 - 3) / 6 = 0, quad m_2 = (3 + 0 + 3) / 6 = 1, quad m_3 = (6 + 0 + 0) / 6 = 1 $
  で、$Gamma_2 + Gamma_3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$z$の向きの平行移動は、回転では変わらず、裏返しで符号が変わるので$Gamma_2$です。面の中の2~つの軸のまわりの回転は、2~つで1~組になって$Gamma_3$です。(1)の$Gamma_2 + Gamma_3$はこの2~つで尽きるので、面に垂直な向きの振動はありません。3~つの原子はいつも1~つの平面の上にあるので、面から出る動きは、その平面ごとずらすか傾けるかだけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chi = (5, -1, 1)$から
  $ m_1 = (5 - 2 + 3) / 6 = 1, quad m_2 = (5 - 2 - 3) / 6 = 0, quad m_3 = (10 + 2 + 0) / 6 = 2 $
  で、$Gamma_1 + 2 Gamma_3$です（次元は$1 + 2 times 2 = 5$で合っています）。
  ]
]

#answer("s3.3", [3.3], aim: [既約表現と交換する行列が単位行列の定数倍になることを計算で確かめ、可約な表現では成り立たないことと、縮退とのつながりを説明できること。], back: [#study-ref("read-2")[解説例「三角形に並んだ3~つの原子の電子」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$A$と$D(s_1)$の積は
  $ A D(s_1) = mat(-a, b; -c, d), quad D(s_1) A = mat(-a, -b; c, d) $
  なので、交換する条件は$b = 0$、$c = 0$で、$A$は対角に$a$、$d$が並ぶ行列です。$D(r)$との積の1~行2~列の成分をくらべると、$A D(r)$では$a times (-sqrt(3) slash 2)$、$D(r) A$では$(-sqrt(3) slash 2) times d$なので、$a = d$です。したがって$A = a I$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　補題は、既約表現のときだけの話です。3~次元の表現は$Gamma_1 + Gamma_3$に分かれる可約な表現なので、交換する行列が単位行列の定数倍とは限りません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ハミルトニアンは、#h(1.2pt)$|x chevron.r$と$|y chevron.r$の2~次元の部分を自分の中に移し、そこで$Gamma_3$のすべての行列と交換します。補題から、この部分では$hat(H) = t I$で、2~つの状態は同じエネルギー$t$をもちます。既約表現の部分では、エネルギーが1~つに決まることが、縮退の理由です。
  ]
]
