#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [有限の群の積の表を作り、可換性と元のくり返しの回数から、元の数が同じ2~つの群のちがいを説明できること。], back: [#box[第1節]（群、積の表、#study-ref("read-1")[解説例「正方形を重ねる操作」]）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　板を、中心が原点、長い辺が$x$#sym.wj;軸、短い辺が$y$#sym.wj;軸に平行になるように置きます。重ねる操作は、何もしない$e$、$z$#sym.wj;軸のまわりの$180 degree$の回転$c$、$x$#sym.wj;軸のまわりの裏返し$a$、$y$#sym.wj;軸のまわりの裏返し$b$の4~つです。角の1~つは4~つの位置のどこへでも行けますが、長い辺は長い辺に移らなければならないので、行き先を決めると操作が1~つに決まり、4~つですべてです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　点$(x, y, z)$は、$a$で$(x, -y, -z)$、$b$で$(-x, y, -z)$、$c$で$(-x, -y, z)$に移ります。どれも各座標の符号を変えるだけなので、積の順番によらず、たとえば$a b$は$(-x, -y, z)$に移す$c$です。
  #align(center, table(columns: 5, align: center, stroke: 0.4pt,
    [], [$e$], [$a$], [$b$], [$c$],
    [$e$], [$e$], [$a$], [$b$], [$c$],
    [$a$], [$a$], [$e$], [$c$], [$b$],
    [$b$], [$b$], [$c$], [$e$], [$a$],
    [$c$], [$c$], [$b$], [$a$], [$e$],
  ))
  表は対角線について対称なので可換で、対角線はすべて$e$なので、どの元も2~回で$e$に戻ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　正方形の回転の群では、$90 degree$の回転$r$を2~回くり返すと$180 degree$の回転で、$e$になりません（4~回で$e$）。長方形の群には、2~回で$e$に戻らない元がありません。名前をどうつけかえても、この性質は変わらないので、2~つの積の表は同じ形になりません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [指標の表を使って表現を既約表現に分け、縮退の数と結びつけられること。], back: [#box[第3節]（指標の直交性、ステップ8）、#box[第2節]（対称性と縮退、#study-ref("qs2.3")[確認問題2.3]）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　単位元の行列は単位行列なので、$e$の列に並ぶ指標が各表現の次元です。したがって$1^2 + 1^2 + 1^2 + 1^2 + 2^2 = 8$が、群の元の数に等しくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　各列の1は、その列に対応する角の行き先を示します。対角成分に1が立つのは、その角が動かないときです。したがって指標は、動かない角の数です。$e$では4、$r^2$と$r$、$r^3$では0、対角線を軸にした裏返しでは軸の上の2~つの角が動かないので2、辺の中点を通る軸の裏返しでは0です。指標は$(4, 0, 0, 2, 0)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　類の元の数$(1, 1, 2, 2, 2)$をかけて足し、8で割ります。
  $ m_1 = (4 + 2 times 2) / 8 = 1, quad m_2 = (4 - 2 times 2) / 8 = 0, quad m_3 = (4 + 2 times 2) / 8 = 1 $
  $ m_4 = (4 - 2 times 2) / 8 = 0, quad m_5 = (2 times 4) / 8 = 1 $
  なので、$Gamma_1 + Gamma_3 + Gamma_5$です。次元の和は$1+1+2=4$で、初めの状態の数に戻ります。

  例えば、係数の符号が交互に並ぶ状態では、どの角でも両隣の係数は自分と逆符号です。ハミルトニアンをかけると、各成分は$(-t) times (-2)=2t$倍になります。縮退の数は1、1、2で、準位$-2 t$（4~つの角で同じ符号の$Gamma_1$）、$2 t$（となりどうしで符号が交互で、指標が$(1, 1, -1, 1, -1)$の$Gamma_3$）、$0$の2~つ（$Gamma_5$）と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [生成子の指数関数と交換子を計算し、小さな変換のずれが交換子で決まり、そこから角運動量の交換関係を導けることを示せること。], back: [#box[第4節]（リー代数、ステップ5・6、図4.2、定理「回転のリー代数」）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$K^2 = I$なので、偶数乗は$I$、奇数乗は$K$です。級数を分けると
  $ ee^(eta K) = (1 + eta^2 / 2! + eta^4 / 4! + dots.c) I + (eta + eta^3 / 3! + dots.c) K = cosh eta thin I + sinh eta thin K $
  で、1~行めが$(cosh eta, sinh eta)$、2~行めが$(sinh eta, cosh eta)$の行列です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$J_z$は1~行めが$(0, -1, 0)$、2~行めが$(1, 0, 0)$（3~行めは0）、$J_x$は2~行めが$(0, 0, -1)$、3~行めが$(0, 1, 0)$（1~行めは0）です。積を計算すると、$J_z J_x$は1~行3~列だけが1、$J_x J_z$は3~行1~列だけが1の行列です。差は、1~行3~列が$1$、3~行1~列が$-1$の行列で、これは$J_y$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　それぞれを$ee^(epsilon X) approx I + epsilon X + epsilon^2 X^2 slash 2$と2~次まで展開してかけます。$epsilon$の1~次は$X + Y - X - Y = 0$です。$epsilon^2$の項は、1~つの因子の2~次の項から$X^2 + Y^2$、2~つの因子の1~次の項の積から
  $ X Y - X^2 - X Y - Y X - Y^2 + X Y = X Y - Y X - X^2 - Y^2 $
  で、合わせて$X Y - Y X = [X, Y]$です。$X = J_x$、$Y = J_y$とすると、4~つの回転の積は$I + epsilon^2 J_z approx ee^(epsilon^2 J_z)$で、$z$#sym.wj;軸のまわりの角$epsilon^2$の回転です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　2~つの指数をくらべると、$J_a$の役をしているのは$-ii hat(L)_a slash ℏ$です。これを$[J_x, J_y] = J_z$に入れると$-[hat(L)_x, hat(L)_y] slash ℏ^2 = -ii hat(L)_z slash ℏ$で、両辺に$-ℏ^2$をかけて$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$です。角運動量の交換関係は、回転の群のかけ算の規則の、単位元の近くの部分（リー代数）そのものです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [SU(2)の元を成分で書き、空間の回転との対応と、$2 pi$の回転で符号が変わることを、干渉の強度で確かめられること。], back: [#box[第5節]（ステップ4〜7、定理「SU(2)とSO(3)の#box[2対1]の対応」、図5.2）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$-ii sigma_y$は、1~行めが$(0, -1)$、2~行めが$(1, 0)$です。したがって$U$は、1~行めが$(cos(alpha slash 2), -sin(alpha slash 2))$、2~行めが$(sin(alpha slash 2), cos(alpha slash 2))$の実行列です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$c = cos(alpha slash 2)$、$s = sin(alpha slash 2)$とおきます。$U$は実行列なので$U^dagger = U^upright(T)$で、積を計算すると
  $ U sigma_z U^upright(T) = mat(c^2 - s^2, 2 s c; 2 s c, s^2 - c^2) = mat(cos alpha, sin alpha; sin alpha, -cos alpha) = cos alpha thin sigma_z + sin alpha thin sigma_x $
  です。$z$の向きの単位ベクトルは$(sin alpha, 0, cos alpha)$に移り、$sigma_y$は$U$と交換するので$y$の向きは動きません。

  これは$y$#sym.wj;軸のまわりの角$alpha$の回転$R_y (alpha)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回した経路の状態は$ee^(-ii alpha sigma_z slash 2) lr(|arrow.t chevron.r) = ee^(-ii alpha slash 2) lr(|arrow.t chevron.r)$です。2~つの経路を同じ重みで重ねると、強度は
  $ abs(1 + ee^(-ii alpha slash 2))^2 / 4 = (2 + 2 cos(alpha slash 2)) / 4 = cos^2 (alpha / 4) $
  に比例します。$alpha = 2 pi$では0で、強度がもとに戻る最小の角は$alpha = 4 pi$（$720 degree$）です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [回転の群の指標を計算し、積を既約表現に分け、対称性が下がったときの準位の分かれ方を数えられること。], back: [#box[第6節]（ステップ3〜6、#study-ref("qs6.2")[確認問題6.2]・#study-ref("qs6.3")[6.3]）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$m = plus.minus 1 slash 2, plus.minus 3 slash 2$の和で、#h(1.2pt)$plus.minus m$の項をまとめると
  $ chi_(3 slash 2) (alpha) = 2 cos((3 alpha) / 2) + 2 cos(alpha / 2) $
  です。$alpha = pi$では$2 cos(3 pi slash 2) + 2 cos(pi slash 2) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chi_1^2 = chi_0 + chi_1 + chi_2$に$chi_1$をかけ、$chi_1 chi_J = chi_(J - 1) + chi_J + chi_(J + 1)$（$J >= 1$）と$chi_1 chi_0 = chi_1$を使うと
  $ chi_1^3 = chi_1 + (chi_0 + chi_1 + chi_2) + (chi_1 + chi_2 + chi_3) = chi_0 + 3 chi_1 + 2 chi_2 + chi_3 $
  です。$alpha = 0$では$27 = 1 + 9 + 10 + 7$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chi_4 (120 degree) = sin 540 degree slash sin 60 degree = 0$、$chi_4 (180 degree) = (-1)^4 = 1$なので、指標は$(9, 0, 1)$です。
  $ m_1 = (9 + 0 + 3) / 6 = 2, quad m_2 = (9 + 0 - 3) / 6 = 1, quad m_3 = (18 + 0 + 0) / 6 = 3 $
  で、$2 Gamma_1 + Gamma_2 + 3 Gamma_3$です。準位は6~つ（縮退の数は1、1、1、2、2、2）に分かれます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [射影定理とクレブシュ-ゴルダン係数から、行列要素の比と0になる場合、ランデのg因子を求められること。], back: [#box[第7節]（ステップ5・6、#study-ref("read-8")[解説例「ランデのg因子を一般の$L$、$S$、$J$で求める」]、#study-ref("qs7.3")[確認問題7.3]）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　射影定理から、同じ$j$の中では$chevron.l j, m|hat(V)_z|j, m chevron.r = c thin m ℏ$です（$c$は$m$によらない）。$m = 0$では0、$m = 2$と$m = 1$では$2 c ℏ$と$c ℏ$で、後者の2~倍が前者です。$c=0$のときもこの等式は成り立ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$J (J + 1) = 3 slash 4$、$S (S + 1) = 15 slash 4$、$L (L + 1) = 6$なので
  $ g_J = 1 + (3 slash 4 + 15 slash 4 - 6) / (2 times 3 slash 4) = 1 + (-3 slash 2) / (3 slash 2) = 0 $
  です。弱い磁場では、どちらの$m$の状態のエネルギーも1~次では変わらず、準位は分かれません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　4~重極モーメントは$k = 2$の既約テンソル演算子です。期待値（$j' = j$）が0でないには、$j$が$abs(j - 2)$から$j + 2$の範囲に入る、という条件が必要です。2つの角運動量$j$を合成して階数2を作れる条件としても書けます。
  $ abs(j-j) <= 2 <= j+j $
  右側の不等式から$j >= 1$です。角運動量$1$と$3 slash 2$の原子核だけが、4~重極モーメントをもちえます。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [SU(3)のウェイトを足し算で求め、ゲルマン行列の計算と、バリオンの電荷を確かめられること。], back: [#box[第8節]（ステップ2・6・7、定義「SU(3)とゲルマン行列」、#study-ref("qs8.1")[確認問題8.1]）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　例えば$u$と$s$を組み合わせると、順番にかかわらず
  $ (1 slash 2,1 slash 3)+(0,-2 slash 3)=(1 slash 2,-1 slash 3) $
  です。対称な状態にまとめてもこの値は変わりません。ウェイトの和から、$u u$は$(1, 2 slash 3)$、$d d$は$(-1, 2 slash 3)$、$s s$は$(0, -4 slash 3)$です。$u d + d u$は$(0, 2 slash 3)$、$u s + s u$は$(1 slash 2, -1 slash 3)$、$d s + s d$は$(-1 slash 2, -1 slash 3)$で、それぞれ$u u$と$d d$、$u u$と$s s$、$d d$と$s s$の中点です。6~つの点は、$u u$、$d d$、$s s$を頂点とする下向きの三角形の、頂点と辺の中点に並びます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　各行列の2~乗は対角行列です。$lambda_1^2 = lambda_2^2 = lambda_3^2 = op("diag")(1, 1, 0)$、$lambda_4^2 = lambda_5^2 = op("diag")(1, 0, 1)$、$lambda_6^2 = lambda_7^2 = op("diag")(0, 1, 1)$、$lambda_8^2 = op("diag")(1, 1, 4) slash 3$です。対角成分ごとに足すと、1~番めは$3 + 2 + 1 slash 3 = 16 slash 3$、2~番めは$3 + 2 + 1 slash 3 = 16 slash 3$、3~番めは$2 + 2 + 4 slash 3 = 16 slash 3$で、$(16 slash 3) I$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ウェイトは、$Sigma^+ = u u s$が$(1, 0)$、$Xi^- = d s s$が$(-1 slash 2, -1)$（$Y = 1 slash 3 - 2 slash 3 - 2 slash 3$）、$Lambda = u d s$が$(0, 0)$です。電荷は$Q = I_3 + Y slash 2$から、順に$1$、#h(1.2pt)$-1 slash 2 - 1 slash 2 = -1$、$0$です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [指標と入れかえの対称性の両方から3~つの粒子の状態を数え、2~種類と3~種類の結果をくらべられること。], back: [#box[第6節]（ステップ5、#study-ref("qs6.2")[確認問題6.2]）、#box[第8節]（ステップ6）、#box[第42巻]#sym.wj;#box[第5節]（角運動量の合成）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$chi_(1 slash 2) = 2 cos(alpha slash 2)$で、$cos^3 x = (cos 3 x + 3 cos x) slash 4$を使うと
  $ chi_(1 slash 2)^3 = 8 cos^3 (alpha / 2) = 2 cos((3 alpha) / 2) + 6 cos(alpha / 2) = chi_(3 slash 2) + 2 chi_(1 slash 2) $
  です（$8 = 4 + 2 + 2$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　入れかえで変わらない状態は、$arrow.t$の数で決まり、$arrow.t$が3、2、1、0~個の4~つです（たとえば$(lr(|arrow.t arrow.t arrow.b chevron.r) + lr(|arrow.t arrow.b arrow.t chevron.r) + lr(|arrow.b arrow.t arrow.t chevron.r)) slash sqrt(3)$）。全体の$M$が$3 slash 2$から$-3 slash 2$までの4~つ（$S = 3 slash 2$）で、$chi_(3 slash 2)$の部分です。符号が変わる状態は、3~つがすべて違う状態にいなければならず、2~種類しかないので0~個です。残りの4~つが、2~つの$S = 1 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　u、d、sでは、入れかえで変わらない状態は、重複を許して3~つ選ぶ選び方で$binom(5, 3) = 10$~個、符号が変わる状態は、3~つすべて違うu、d、sの組み合わせの1~個です。#box[第8節]の$bold(10)$と$bold(1)$と一致し、残りの$27 - 11 = 16$~個が2~つの$bold(8)$です。
  ]
]
