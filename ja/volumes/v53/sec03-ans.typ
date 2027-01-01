#import "/template/physics.typ": *

#ans-chapter([第3節　バンドギャップ])

#answer("s3.1", [3.1], aim: [境目の近くの帯の式を、境目のすぐ近くと遠くの2~つの極限で調べ、ポテンシャルの形から境目の下の状態を決められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$X = 4 E_1 epsilon_Delta slash abs(V_G)^2$が小さいので、#h(1.2pt)$sqrt(1 + X) approx 1 + X slash 2$を使うと
  $ sqrt(abs(V_G)^2 + 4 E_1 epsilon_Delta) = abs(V_G) sqrt(1 + X) approx abs(V_G) + (2 E_1 epsilon_Delta) / abs(V_G) $
  です。これを$E_plus.minus = E_1 + epsilon_Delta plus.minus sqrt(dots)$に入れると
  $ E_plus.minus approx E_1 plus.minus abs(V_G) + epsilon_Delta (1 plus.minus (2 E_1) / abs(V_G)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$abs(V_G)^2$を無視すると、平方根は$2 sqrt(E_1 epsilon_Delta)$なので
  $ E_plus.minus approx E_1 + epsilon_Delta plus.minus 2 sqrt(E_1 epsilon_Delta) = (sqrt(E_1) plus.minus sqrt(epsilon_Delta))^2 $
  です。#h(1.2pt)$sqrt(E_1) = (ℏ slash sqrt(2 m))(pi slash a)$、#h(1.2pt)$sqrt(epsilon_Delta) = (ℏ slash sqrt(2 m)) Delta$なので、$E_+ approx (ℏ^2 slash (2 m))(pi slash a + Delta)^2 = epsilon_(k + G)$、$E_- approx (ℏ^2 slash (2 m))(pi slash a - Delta)^2 = epsilon_k$で、自由な電子のエネルギーに近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$V_(plus.minus 2 pi slash a) = +U$です。下の状態$E_- = E_1 - U$では、ステップ2の1~つ目の式が$U c_0 + U c_G = 0$になり、$c_G = -c_0$です。$psi_- prop ee^(ii pi x slash a) - ee^(-ii pi x slash a) prop sin(pi x slash a)$なので、下の状態は$sin(pi x slash a)$です。電子はイオンのあいだ（$x = (n + 1 slash 2) a$）に集まり、そこではポテンシャルが低い（$V = -2 U$）ので、エネルギーが低くなります。
  ]
]

#answer("s3.2", [3.2], aim: [ほとんど自由な電子の近似で、すき間の大きさ、自由な電子からずれる範囲、境目から遠い状態のずれを数で見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$pi slash a = 1.257 times 10^10 space "m"^(-1)$なので
  $ E_1 = ((1.055 times 10^(-34))^2 (1.257 times 10^10)^2) / (2 times 9.109 times 10^(-31)) "J" med approx 9.65 times 10^(-19) "J" med approx 6.02 "eV" $
  です。すき間の幅は$2 U = 0.80$~eVで、上下の端は$6.02 plus.minus 0.40$、つまり5.62~eVと6.42~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　平方根の中で2つの項が同じ大きさになる点を目安にします。$epsilon_Delta=ℏ^2 Delta^2 slash (2m)$なので
  $ 4 E_1 epsilon_Delta=U^2, quad frac(epsilon_Delta,E_1)=(frac(Delta,pi slash a))^2 $
  です。正の幅を取ると
  $ frac(Delta,pi slash a)=frac(U,2 E_1) approx frac(0.40,12.04) approx 0.033 $
  なので、境目から中心までの距離の約3.3%です。ここで求めたのは境目から片側への幅です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = 0$では$epsilon_0 = 0$で、0でない$V_G$は$G = plus.minus 2 pi slash a$の2~つ（どちらも$-U$）、$epsilon_(plus.minus 2 pi slash a) = 4 E_1$です。したがって
  $ E(0) approx 0 + (2 U^2) / (0 - 4 E_1) = -U^2 / (2 E_1) = -0.16 / 12.04 "eV" med approx -0.013 "eV" $
  です。すき間の0.80~eVにくらべて、とても小さなずれです。
  ]
]

#answer("s3.3", [3.3], aim: [すき間の大きさを、クローニッヒ-ペニー模型、3~つの平面波の計算、単位胞の中の原子の並び方（ブラッグ反射の打ち消し合い）の3~つから確かめられること。], back: [#box[第39巻]#sym.wj;#box[第7節]の周期的な障壁と#box[第2巻]#sym.wj;#box[第4節]のテイラー展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$K a = pi$では左辺が$-1$です。$q a = pi$なら$cos pi = -1$、$sin pi = 0$なので、右辺も$-1$で、1~つ目の解です。もう1~つを$q a = pi + eta$（$eta$は小さい）とおくと、$cos(pi + eta) approx -1 + eta^2 slash 2$、$sin(pi + eta) approx -eta$なので
  $ -1 + eta^2 / 2 - (P eta) / pi = -1, quad eta = (2 P) / pi $
  です。$E = (ℏ^2 slash (2 m a^2))(q a)^2$なので、2~つのエネルギーの差は
  $ ℏ^2 / (2 m a^2) ((pi + (2 P) / pi)^2 - pi^2) approx ℏ^2 / (2 m a^2) times 4 P = (2 lambda) / a $
  です（$P = m lambda a slash ℏ^2$を入れた）。これは$2 abs(V_G) = 2 lambda slash a$と一致します。2~つの端が$E_1$と$E_1 + 2 lambda slash a$なのは、ポテンシャルの平均$V_0 = lambda slash a$だけ、ステップ3の$E_1 plus.minus abs(V_G)$が上にずれているからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　3~つの平面波を、$1$（エネルギー0）、$ee^(2 pi ii x slash a)$と$ee^(-2 pi ii x slash a)$（どちらも$4 E_1$）とします。$1$と$ee^(plus.minus 2 pi ii x slash a)$を結ぶ行列要素は$-U$、$ee^(2 pi ii x slash a)$と$ee^(-2 pi ii x slash a)$を結ぶのは$V_(4 pi slash a) = 0$です。差の組み合わせ（$sin(2 pi x slash a)$に比例）と$1$を結ぶ行列要素は
  $ (-U - (-U)) / sqrt(2) = 0 $
  で、差はどの状態とも結ばれず、エネルギーは$4 E_1$のままです。和の組み合わせ（$cos(2 pi x slash a)$に比例）は、$1$と行列要素$-sqrt(2) U$で結ばれるので、2#sym.wj;行2#sym.wj;列の固有値の式から
  $ E = 2 E_1 plus.minus sqrt(4 E_1^2 + 2 U^2) $
  です。上のほうは$2 E_1 + 2 E_1 sqrt(1 + U^2 slash (2 E_1^2)) approx 4 E_1 + U^2 slash (2 E_1)$なので、$4 E_1$の近くの2~つの状態の差、つまりすき間は$U^2 slash (2 E_1)$ほどです。$V_(4 pi slash a) = 0$なので1#sym.wj;次では開かず、$U$の2#sym.wj;次で小さく開きます。
  ]

  #colbreak()
  #strong[確認問題3.3　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　フーリエ係数は
  $ V_G = 1 / a integral_0^a V(x) ee^(-ii G x) dif x $
  です。Aの$n$番目の項で$y = x - n a$、Bの項で$y = x - n a - a slash 2$とおきます。$ee^(-ii G n a) = 1$なので、すべての$n$の積分をつなぐと、$y$の全体の積分になり
  $ V_G = 1 / a (tilde(v)_A (G) + ee^(-ii G a slash 2) tilde(v)_B (G)) $
  です。$G = 2 pi slash a$では$ee^(-ii pi) = -1$なので、$V_(2 pi slash a) = (tilde(v)_A (2 pi slash a) - tilde(v)_B (2 pi slash a)) slash a$です。AとBが同じ原子なら0で、すき間は開きません。このとき結晶の周期は本当は$a slash 2$で、逆格子ベクトルは$4 pi slash a$の整数倍だけです。

  $ee^(plus.minus ii pi x slash a)$の波数の差$2 pi slash a$は逆格子ベクトルではないので、2~つの波はどんな次数でも混ざらず、$k = pi slash a$はゾーンの境目ではありません。

  ブラッグ反射の言葉では、波長$2 pi slash k = 2 a$の波をAの列とBの列が反射すると、往復の道の差は$2 times a slash 2 = a$で半波長なので、AとBが同じなら2~つの反射波は打ち消し合い、反射が起きません（強め合う条件$2 d = n lambda$を、本当の間隔$d = a slash 2$が満たしません）。
  ]
]
