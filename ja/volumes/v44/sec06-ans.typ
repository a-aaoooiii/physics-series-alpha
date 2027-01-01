#import "/template/physics.typ": *

#ans-chapter([第6節　交換相互作用])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [反発の平均を展開して直接の積分と交換積分に分け、スピンの積で書いた形と$K > 0$を確かめられること。], back: [#study-ref("qin3")[入口テスト3]のスピンの内積、#box[第18巻]#box[第3節]の静電エネルギー])[
  #strong[(1)]　$abs(psi_plus.minus)^2 = (1 slash 2) (a^2 + b^2 plus.minus 2 a b)$と書けます（$a = phi_(1 s) (bold(r)_1) phi_(2 s) (bold(r)_2)$、$b = phi_(2 s) (bold(r)_1) phi_(1 s) (bold(r)_2)$）。$hat(V)$をかけて積分すると、$a^2$の項は$J$です。$b^2$の項は、$bold(r)_1$と$bold(r)_2$の名前を入れかえると$a^2$の項と同じ形なので、これも$J$です。$a b$の項は
  $ integral.double phi_(1 s) (bold(r)_1) phi_(2 s) (bold(r)_1) e^2 / (4 pi epsilon_0 r_(12)) phi_(2 s) (bold(r)_2) phi_(1 s) (bold(r)_2) dif^3 r_1 dif^3 r_2 = K $
  です。合わせて$(1 slash 2) (J + J plus.minus 2 K) = J plus.minus K$です。

  #strong[(2)]　3~重項では$1 slash 2 + 2 slash 4 = 1$なので$J - K slash 2 - K slash 2 = J - K$、1~重項では$1 slash 2 - 6 slash 4 = -1$なので$J - K slash 2 + 3 K slash 2 = J + K$です。

  #strong[(3)]　電荷の分布$e rho$がつくる電場を$bold(E)$とすると、その静電エネルギーは$(epsilon_0 slash 2) integral abs(bold(E))^2 dif^3 r$で、正です。同じエネルギーは、電荷どうしの組の和で$(1 slash 2) integral.double e rho(bold(r)_1) e rho(bold(r)_2) slash (4 pi epsilon_0 r_(12))$とも書けるので、$K$はその2~倍で、正です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [ヘリウムの1s2sの準位を数値で求め、3~重項が長く残る理由と、交換相互作用と磁気的な力の大きさの違いを説明できること。], back: [#box[第3節]ステップ4の選択則])[
  #strong[(1)]　$J = (68 slash 81) times 13.6 approx 11.4$~eV、$K = (64 slash 729) times 13.6 approx 1.19$~eVなので、1~重項は$-68.0 + 11.4 + 1.2 approx -55.4$~eV、3~重項は$-68.0 + 11.4 - 1.2 approx -57.8$~eVです。

  #strong[(2)]　1s2sから$1 upright(s)^2$へは、$l$が$0 -> 0$で、電気双極子遷移の選択則（$Delta l = plus.minus 1$）で許されません。そのうえ、双極子の演算子はスピンにはたらかないので、3~重項から1~重項へは移れません。2~つの理由で遷移がおさえられ、3~重項の1s2sは、とても長く残ります（実際の寿命は約2時間です）。

  #strong[(3)]　値を入れると
  $ (mu_0 mu_"B"^2) / (4 pi r^3) = (10^(-7) times (9.27 times 10^(-24))^2) / (1.0 times 10^(-30)) "J" approx 8.6 times 10^(-24) "J" approx 5.4 times 10^(-5) "eV" $
  です。$K approx 1.2$~eVは、その約2万倍です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [フントの規則を、殻の半分の前後の原子とイオンに当てはめ、イオン化エネルギーの並びを説明できること。], back: [#box[第5節]の電子配置と#study-ref("fig-5.2")[図5.2]])[
  #strong[(1)]　ホウ素は電子1~つで$S = 1 slash 2$、$L = 1$、半分以下なので$J = 1 slash 2$で、$""^2 upright(P)_(1 slash 2)$です。フッ素は6~つの席に5~つで、空いた1~つの席（正孔）が電子1~つのようにふるまい、$S = 1 slash 2$、$L = 1$、半分より多いので$J = 3 slash 2$で、$""^2 upright(P)_(3 slash 2)$です。

  #strong[(2)]　dの軌道は$m_l = 2, 1, 0, -1, -2$の5~つです。5~つの電子がスピンをそろえて1~つずつ入り、6~つめは逆向きで$m_l = 2$に入ります。$S = 5 slash 2 - 1 slash 2 = 2$、$L = 2$（$m_l$の和）で、半分より多いので$J = L + S = 4$です（$""^5 upright(D)_4$）。

  #strong[(3)]　窒素の3~つの2pの電子は、スピンがそろって別々の軌道に入り、交換相互作用で安定です。酸素では、4~つめの電子が、すでに電子のいる軌道に逆向きのスピンで入るので、同じ軌道の電子との反発が強く、交換相互作用による安定も得られません。そのため、酸素のいちばん外の電子は取り去りやすく、イオン化エネルギーが窒素より小さくなります。
]
]
