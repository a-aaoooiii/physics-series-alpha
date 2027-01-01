#import "/template/physics.typ": *

#ans-chapter([第7節　アインシュタイン係数])

#answer("s7.1", [7.1], aim: [熱平衡とのつり合いから係数の関係が決まるしくみを高温と低温の極限で確かめ、誘導放出の速さを光子の数で読み、#box[第44巻]の速さの式と合うことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = g_1 B_(12) slash (g_2 B_(21))$とおくと、ステップ2の式は$u(omega_0) = (A_(21) slash B_(21)) slash (r ee^x - 1)$です。$x -> 0$で$ee^x -> 1$です。$r > 1$なら分母は$r - 1 > 0$に近づくので、$u$は有限の値$(A_(21) slash B_(21)) slash (r - 1)$にとどまり、限りなく大きくなるプランク分布と合いません。$r < 1$なら、$x < ln (1 slash r)$で分母が負になり、$u < 0$になってしまいます。エネルギー密度は負になれないので、これも合いません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x >> 1$では$ee^x >> 1$なので、ステップ2の式の分母の$-1$を落として
  $ u(omega_0) approx A_(21) / B_(21) (g_2 B_(21)) / (g_1 B_(12)) ee^(-x) = (g_2 A_(21)) / (g_1 B_(12)) ee^(-x) $
  です。プランク分布と比べると、$g_2 A_(21) slash (g_1 B_(12)) = ℏ omega_0^3 slash (pi^2 c^3)$だけが決まり、$B_(21)$は消えています。はじめから$B_(21) = 0$とすると、$u = A_(21) N_2 slash (B_(12) N_1) = (g_2 A_(21) slash (g_1 B_(12))) ee^(-x)$で、ちょうどこの形になります。

  誘導放出が必要になるのは、温度が高いところでプランク分布の分母の$-1$を出すためです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　プランク分布は$u(omega_0) = (ℏ omega_0^3 slash (pi^2 c^3)) chevron.l n chevron.r$と書けるので、アインシュタインの関係から$B_(21) u(omega_0) = B_(21) (ℏ omega_0^3 slash (pi^2 c^3)) chevron.l n chevron.r = A_(21) chevron.l n chevron.r$です。下の1~つの状態から上へ移る速さは$R$なので$B_(12) = pi abs(bold(d)_(f i))^2 slash (3 epsilon_0 ℏ^2)$、上の状態からは下の3~つの状態への速さを足して$B_(21) = 3 B_(12)$で、$g_1 B_(12) = g_2 B_(21)$です。$A_(21) = (ℏ omega_0^3 slash (pi^2 c^3)) B_(21)$は、#box[第44巻]の$A$を3~つの行き先について足したものです。
  ]
]

#set text(size:11pt)
#set par(leading:1.26em)
#answer("s7.2", [7.2], aim: [2~つの放出の速さの比$ee^x - 1$を使い、目に見える光と電波で、どちらの放出が強いかを数で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　自然放出の速さを誘導放出の速さで割ると、光子の平均個数の逆数になります。光子のエネルギーを熱エネルギーで割った値を$x$とします。300~Kでは$x = 2.105 slash (8.617 times 10^(-5) times 300) approx 81.4$で、$ee^x - 1 approx 2.3 times 10^(35)$です。5800~Kでは$k_"B" T approx 0.500$~eV、$x approx 4.21$で、$ee^x - 1 approx 66$です。太陽の表面ほどの温度でも、自然放出のほうが66~倍ほど強いのです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ee^x - 1 = 1$から$x = ln 2$で、
  $ T = (ℏ omega_0) / (k_"B" ln 2) approx 2.105 / (8.617 times 10^(-5) times 0.693) "K" med approx 3.5 times 10^4 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　光子のエネルギーと$k_"B" T$は
  $ h nu &= 4.136 times 10^(-15) times 1.420 times 10^9 "eV" med approx 5.87 times 10^(-6) "eV" \
    k_"B" T &= 8.617 times 10^(-5) times 2.725 "eV" med approx 2.35 times 10^(-4) "eV" $
  で、$x approx 0.0250$です。$x << 1$では、$ee^x - 1 approx x + x^2 slash 2$から$chevron.l n chevron.r approx 1 slash x - 1 slash 2 approx 39.5$で、誘導放出が自然放出の約40~倍強くなります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s7.3", [7.3], aim: [自然放出の速さを行列要素から求めて寿命と行き先ごとの割合を出し、2~準位では上の準位の原子が下より多くならないことと、ラビ振動と寿命の関係を確かめられること。], back: [#box[第6節]ステップ6と#study-ref("read-9")[解説例「レーザー光のラビ角振動数」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分母の$3 pi epsilon_0 ℏ c^3$は、#study-ref("read-10")[解説例「ナトリウムのD線の双極子の大きさ」]で求めたとおり$2.37 times 10^(-19)$（SIの単位）です。1sへは$abs(bold(d))^2 = (0.298 times 8.48 times 10^(-30))^2 approx 6.39 times 10^(-60)$~C#super[2]·m#super[2]で
  $ A_1 = ((1.84 times 10^(16))^3 times 6.39 times 10^(-60)) / (2.37 times 10^(-19)) space "s"^(-1) med approx 1.68 times 10^8 space "s"^(-1) $
  です。2sへは$abs(bold(d))^2 = (1.77 times 8.48 times 10^(-30))^2 approx 2.25 times 10^(-58)$~C#super[2]·m#super[2]で
  $ A_2 = ((2.87 times 10^(15))^3 times 2.25 times 10^(-58)) / (2.37 times 10^(-19)) space "s"^(-1) med approx 2.25 times 10^7 space "s"^(-1) $
  です。寿命は
  $ tau = 1 / (A_1 + A_2) = 1 / (1.90 times 10^8 space "s"^(-1)) approx 5.3 "ns" $
  で、1sへ移る割合は$1.68 slash 1.90 approx 0.88$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g_1 = g_2$なので$B_(12) = B_(21)$です。これを$B$と書くと、$dif N_2 slash upright(d) t = 0$から
  $ B u N_1 = (A_(21) + B u) N_2, quad N_2 / N_1 = (B u) / (A_(21) + B u) < 1 $
  です。光をどれだけ強くしても、$N_2 slash N_1$は1に近づくだけで、1をこえません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Omega = abs(bold(d)) E_0 slash ℏ = 2.5 times 8.5 times 10^(-30) times 2.7 times 10^3 slash (1.055 times 10^(-34))$~s#super[−1]#h(3pt)$approx 5.4 times 10^8$~s#super[−1]です。$Omega tau = 5.4 times 10^8 times 16 times 10^(-9) approx 8.7$で、寿命のあいだに、ラビ振動が$8.7 slash (2 pi) approx 1.4$~回ほど起きます。行き来は見えますが、自然放出で数回のうちに弱まります。
  ]
]
