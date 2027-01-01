#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [2~つの質量が等しいことと等価原理を説明し、ドップラー効果から重力赤方偏移を導き、時計のずれと潮汐力の大きさを見積もれること。], back: [#box[第1節]ステップ3・5の落下と潮汐力、#box[第2節]ステップ1〜4の振動数と時計])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　地上で落ちる物体の運動方程式は$m_"I" bold(a) = m_"G" bold(g)$なので、$bold(a) = (m_"G" slash m_"I") bold(g)$です。$m_"G" = m_"I"$なら$bold(a) = bold(g)$で、物体によりません。もし比$m_"G" slash m_"I"$が物体ごとに違えば、地上の箱の中では、違う物体が違う加速度で落ちます。一方、重力のない宇宙で加速する箱の中では、手をはなした物体はどれも、床が近づいてくるだけなので、同じ加速度で「落ち」ます。2~つの物体の落ち方をくらべれば、重力と加速度を区別できてしまいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　床から光を出した瞬間にロケットが止まって見える慣性系で考えます。光が天井に届くまでの時間はほぼ$h slash c$で、そのあいだに天井は速さ$V = g h slash c$まで速くなり、光の進む向き（光源から遠ざかる向き）に動いています。ドップラー効果の1~次の式から、天井で受ける振動数は
  $ f (1 - V / c) = f (1 - (g h) / c^2) $
  です。地上の部屋が十分に小さく、重力の場所による違いを無視できるとします。

  等価原理によれば、光を使ってもこの部屋と加速するロケットは区別できません。地上の部屋でも振動数は同じだけ下がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　時計の進み方の比は$1 + g h slash c^2$で
  $ (g h) / c^2 = (9.8 times 1.0) / (3.0 times 10^8)^2 approx 1.09 times 10^(-16) $
  です。1~日（86400~s）では$1.09 times 10^(-16) times 86400 approx 9.4 times 10^(-12)$~sだけ、上の時計が進みます。
  ]

  #colbreak()
  #strong[到達テスト1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　上向きを正とし、下のボールの位置を$r=R$、上の位置を$r=R+xi$とします。上の加速度から下の加速度を引くと
  $ dot.double(xi)=-frac(G M,(R+xi)^2)+frac(G M,R^2) $
  です。$xi slash R$が小さいので、$(1+xi slash R)^(-2) approx 1-2 xi slash R$と展開すると$dot.double(xi) approx 2 G M xi slash R^3$です。係数を計算すると
  $ (2 G M) / R^3 = (2 times 3.99 times 10^14) / (6.37 times 10^6)^3 approx 3.09 times 10^(-6) space "s"^(-2) $
  なので、はじめの加速度は$3.09 times 10^(-6) times 2.0 approx 6.2 times 10^(-6) space "m/s"^2$です。間隔はほとんど変わらないので加速度は一定とみてよく、10~s後に余分に離れる距離は
  $ 1 / 2 times 6.2 times 10^(-6) times 10^2 approx 3.1 times 10^(-4) "m" $
  です。これは約0.3~mmで、初めの間隔2.0~mに比べて十分小さいので、相対加速度を一定とした近似と矛盾しません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [$c = 1$の単位に直し、計量から時計の進み方を読み、座標の取りかえで計量を求め、曲率テンソルで平らかどうかを判断できること。], back: [#box[第3節]ステップ1・4・5の単位と加速する座標、#study-ref("qs3.3")[確認問題3.3]の曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　時間は$c = 3.0 times 10^8$~#box[m/s]をかけて長さにし、加速度は$c^2$で割ります。
  $ 3.16 times 10^7 times 3.0 times 10^8 approx 9.5 times 10^15 "m", quad 9.8 / (3.0 times 10^8)^2 approx 1.09 times 10^(-16) space "m"^(-1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x$に止まった時計では$dif x = 0$なので、$upright(d) tau^2 = -upright(d) s^2 = ee^(2 g x) dif t^2$、つまり$upright(d) tau slash upright(d) t = ee^(g x)$です。$x = h$と$x = 0$の比は
  $ ee^(g h) / ee^0 = ee^(g h) approx 1 + g h $
  です（$g h$が小さいとき）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$T$と$X$をそれぞれ$x$と$t$の関数とみます。たとえば$T$については$partial_x T=sinh(g t)$、$partial_t T=(1+g x) cosh(g t)$です。2つの全微分は
  $ upright(d) T &= sinh(g t) dif x + (1 + g x) cosh(g t) dif t \
    upright(d) X &= cosh(g t) dif x + (1 + g x) sinh(g t) dif t $
  です。両式をそれぞれ2~乗すると、混合項はどちらも
  $ 2(1+g x) sinh(g t) cosh(g t) dif x dif t $
  です。差をとるとこの項が消えます。残った項に$cosh^2(g t)-sinh^2(g t)=1$を使うと
  $ -upright(d) T^2 + dif X^2 = upright(d) x^2 - (1 + g x)^2 dif t^2 $
  です。
  ]

  #colbreak()
  #strong[到達テスト2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　両方を$-f(x)^2 dif t^2 + dif x^2$の形でまとめて計算します。0でないクリストッフェル記号は
  $ Gamma^x_(t t) = -1 / 2 partial_x g_(t t) = f f', quad Gamma^t_(t x) = Gamma^t_(x t) = 1 / 2 g^(t t) partial_x g_(t t) = f' / f $
  です。曲率テンソルの定義から
  $ R^x""_(t x t) &= partial_x Gamma^x_(t t) - partial_t Gamma^x_(x t) + Gamma^x_(x m) Gamma^m_(t t) - Gamma^x_(t m) Gamma^m_(x t) \
    &= (f'^2 + f f'') - 0 + 0 - f f' times f' / f = f f'' $
  です。（3）の$f = 1 + g x$では$f'' = 0$で、$R^x""_(t x t) = 0$です。2~次元の曲率テンソルは、この1~つの成分ですべて決まるので、（3）は平らな時空です（慣性系の計量を座標で書きかえただけだからです）。

  （2）の$f = ee^(g x)$では$R^x""_(t x t) = g^2 ee^(2 g x) != 0$で、平らではありません。時計の進み方の比は$g h$の1~次までは同じでも、2~次の部分で違いがあり、曲率はそこに表れます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [まっすぐな世界線の固有時が最長であることを確かめ、オイラー-ラグランジュ方程式から測地線方程式を導き、それを使って落下を説明できること。], back: [#box[第4節]ステップ1・3・4の固有時と測地線方程式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　止まっている世界線の固有時は$T$です。動く世界線は、行きと帰りのそれぞれで$(T slash 2) sqrt(1 - v^2)$なので、合わせて$T sqrt(1 - v^2)$で、$T$より短くなります。慣性系でまっすぐな世界線のほうが、固有時が長くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$L = (1 slash 2) g_(mu nu) dot(x)^mu dot(x)^nu$で、$g_(mu nu)$は対称なので
  $ (partial L) / (partial dot(x)^lambda) = g_(lambda nu) dot(x)^nu, quad (partial L) / (partial x^lambda) = 1 / 2 partial_lambda g_(alpha beta) dot(x)^alpha dot(x)^beta $
  です。$g_(lambda nu)$は$tau$に$x^alpha$を通してよるので、$upright(d)(g_(lambda nu) dot(x)^nu) slash upright(d) tau = partial_alpha g_(lambda nu) dot(x)^alpha dot(x)^nu + g_(lambda nu) dot.double(x)^nu$です。オイラー-ラグランジュ方程式は
  $ g_(lambda nu) dot.double(x)^nu + partial_alpha g_(lambda beta) dot(x)^alpha dot(x)^beta - 1 / 2 partial_lambda g_(alpha beta) dot(x)^alpha dot(x)^beta = 0 $
  です。第2~項は$alpha$と$beta$を入れかえても同じなので、$(1 slash 2)(partial_alpha g_(lambda beta) + partial_beta g_(lambda alpha)) dot(x)^alpha dot(x)^beta$と書けます。全体に$g^(kappa lambda)$をかけて$lambda$で足すと
  $ dot.double(x)^kappa + underbrace(1 / 2 g^(kappa lambda) (partial_alpha g_(lambda beta) + partial_beta g_(lambda alpha) - partial_lambda g_(alpha beta)), Gamma^kappa_(alpha beta)) dot(x)^alpha dot(x)^beta = 0 $
  で、測地線方程式です（$kappa$を$lambda$と書けば問題の形です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g_(t t) = -ee^(2 g x)$から$Gamma^x_(t t) = -(1 slash 2) partial_x g_(t t) = g ee^(2 g x)$です。$x = 0$に止まっている瞬間は$dot(x) = 0$で、#h(1.2pt)$-ee^0 dot(t)^2 = -1$から$dot(t) = 1$です。測地線方程式の$x$#sym.wj;成分は
  $ dot.double(x) = -Gamma^x_(t t) dot(t)^2 = -g $
  です。$dot(t) = 1$なのでこれは$upright(d)^2 x slash upright(d) t^2$でもあり、物体は加速度$g$で$-x$の向き（下）へ落ち始めます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [弱い重力とゆっくりした運動の近似で測地線方程式をニュートンの式に戻し、重力の強さを見積もり、物質の中の潮汐力と曲率を計算できること。], back: [#box[第5節]ステップ2〜4の加速度と曲率、#study-ref("read-5")[解説例「天体のまわりの重力の強さ」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ゆっくり動くので$upright(d) x^i slash upright(d) tau$は$upright(d) t slash upright(d) tau$よりずっと小さく、測地線方程式では$(upright(d) t slash upright(d) tau)^2$の項だけが残ります。
  $ (dif^2 x^i) / (dif tau^2) + Gamma^i_(0 0) ((dif t) / (dif tau))^2 = 0 $
  時間によらないので$Gamma^i_(0 0) = -(1 slash 2) partial_i g_(0 0) = partial_i Phi$です（$g^(i i)$は1として、$Phi$の1~次まで）。$t$#sym.wj;成分では$Gamma^0_(0 0) = (1 slash 2) g^(0 0) partial_0 g_(0 0) = 0$なので、$upright(d) t slash upright(d) tau$は一定です。

  両辺を$(upright(d) t slash upright(d) tau)^2$で割ると、$upright(d)^2 x^i slash upright(d) t^2 = -partial_i Phi$、つまり$upright(d)^2 bold(x) slash upright(d) t^2 = -nabla Phi$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$|Phi| = G M slash R = 1.48 times 10^3 slash (7.0 times 10^6) approx 2.1 times 10^(-4)$です。1よりずっと小さいので、ニュートンの重力はよく合います。一般相対論の補正は、$10^(-4)$程度です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Phi = (2 pi G rho slash 3)(x^2 + y^2 + z^2) + med "定数"$を2~回微分すると
  $ R^i""_(0 j 0) = partial_i partial_j Phi = (4 pi G rho) / 3 delta_(i j) $
  です。間隔の式は$upright(d)^2 xi^i slash upright(d) t^2 = -(4 pi G rho slash 3) xi^i$で、どの向きに並べた2~つの粒子も、近づき合います。対角成分の和は$R^i""_(0 i 0) = 4 pi G rho$で、0ではありません。

  真空では和が0で、縦に広がる分と横に縮む分が打ち消していました。物質があると、和は$4 pi G rho$になり、物質の密度で決まります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [質量を長さで表し、シュヴァルツシルト計量から、時計の進み方、赤方偏移、動径方向の距離、保存量を求められること。], back: [#box[第6節]ステップ2〜4・6の時計、距離、保存量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　質量を長さで表すと
  $ M = 7.42 times 10^(-28) times 1.99 times 10^31 approx 1.48 times 10^4 "m" = 14.8 "km" $
  で、$2 M = 29.6$~kmです。$r = 100$~kmでは$g_(t t) = -(1 - 2 M slash r) = -(1 - 0.296) = -0.704$です。$Phi = -M slash r = -0.148$とすると$-(1 + 2 Phi) = -0.704$で、ぴったり一致します。シュヴァルツシルト計量の$g_(t t)$は、強い重力の中でも、ニュートンのポテンシャルで書いた形そのものです（違いは$g_(r r) = 1 slash 0.704 approx 1.42$のほうに出ます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$upright(d) tau slash upright(d) t = sqrt(0.704) approx 0.839$なので、遠くの時計の0.839~倍の速さで進みます。光の振動数も遠くでは0.839~倍になるので、波長は$1 slash 0.839 approx 1.19$~倍に見えます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~次の近似では$1 slash sqrt(1 - 2 M slash r) approx 1 + M slash r$なので
  $ l approx (200 - 100) "km" + M ln 2 = 100 + 14.8 times 0.693 approx 110.3 "km" $
  です。正確には、$F(r) = sqrt(r (r - 2 M)) + 2 M ln(sqrt(r) + sqrt(r - 2 M))$を使い（kmで計算）
  $ F(200) approx 184.61 + 97.77 = 282.38, quad F(100) approx 83.90 + 86.19 = 170.10 $
  から、$l approx 112.3$~kmです。$M slash r$が0.15ほどなので、1~次では2~km短く出ます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$L = (1 slash 2) g_(mu nu) dot(x)^mu dot(x)^nu$は$t$を含まないので、$t$のオイラー-ラグランジュ方程式は
  $ dif / (dif tau) (partial L) / (partial dot(t)) = upright(d) / (dif tau) (g_(t t) dot(t)) = 0 $
  です。#h(1.2pt)$-g_(t t) dot(t) = (1 - 2 M slash r) upright(d) t slash upright(d) tau = E$は、測地線の上で一定です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [有効ポテンシャルで円軌道とその安定性を調べ、軌道の方程式を導き、近日点移動を求めて数値で見積もれること。], back: [#box[第7節]ステップ2・5・6の円軌道と近日点、#study-ref("read-8")[解説例「水星の近日点移動」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　有効ポテンシャル$V = -M slash r + L^2 slash (2 r^2) - M L^2 slash r^3$を微分すると
  $ V' = M / r^2 - L^2 / r^3 + (3 M L^2) / r^4 = (M r^2 - L^2 r + 3 M L^2) / r^4 $
  です。$L = 5 M$で$V' = 0$とすると$r^2 - 25 M r + 75 M^2 = 0$で
  $ r = (25 plus.minus sqrt(325)) / 2 M approx 21.5 M, quad 3.49 M $
  です。分子は2~つの解のあいだで負なので、$V$は$21.5 M$で最小、$3.49 M$で最大です。$21.5 M$の円軌道が安定で、$3.49 M$の円軌道は不安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dot(phi) = L u^2$から$dot(r) = -(1 slash u^2) u' dot(phi) = -L u'$です。入れると
  $ L^2 u'^2 = E^2 - (1 - 2 M u)(1 + L^2 u^2) = E^2 - 1 + 2 M u - L^2 u^2 + 2 M L^2 u^3 $
  です。$phi$で微分すると$2 L^2 u' u''=2 M u'-2 L^2 u u'+6 M L^2 u^2 u'$です。$u' != 0$の区間で$2 L^2 u'$で割ると、$u''+u=M slash L^2+3 M u^2$です。近日点や遠日点では両側から極限をとります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　入れると、左辺は$A + A e (1 - k^2) cos(k phi)$、右辺の$cos(k phi)$の項は$6 M A^2 e cos(k phi)$です（$e^2$の項は向きを変えないので落とします）。係数をくらべて$1 - k^2 = 6 M A$、定数の項から$A approx M slash L^2$なので
  $ k approx 1 - 3 M A approx 1 - (3 M^2) / L^2 $
  です。近日点は$k phi = 0, 2 pi, dots.c$なので、となりの近日点まで$2 pi slash k approx 2 pi (1 + 3 M^2 slash L^2)$~回ります。1~周より$6 pi M^2 slash L^2$余分で、$L^2 approx M a (1 - e^2)$を入れると$6 pi M slash (a (1 - e^2))$です。
  ]

  #colbreak()
  #strong[到達テスト6　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　1~周あたり
  $ Delta phi = (6 pi times 1.48 times 10^3) / (1.50 times 10^10 times (1 - 0.50^2)) approx 2.48 times 10^(-6) "rad" $
  です。周期は
  $ T = 2 pi sqrt(a^3 / (G M)) = 2 pi sqrt((1.50 times 10^10)^3 / (1.33 times 10^20)) approx 1.00 times 10^6 "s" $
  で、約11.6~日です。100~年は$3.16 times 10^9$~sなので、周回数は
  $ N approx frac(3.16 times 10^9,1.00 times 10^6)=3160 $
  です。1~周あたりの角に周回数をかけ、ラジアンから秒角に直します。
  $ N Delta phi &approx 3160 times 2.48 times 10^(-6) "rad" approx 7.8 times 10^(-3) "rad" \
    &approx 7.8 times 10^(-3) times 2.06 times 10^5 med "秒角" med approx 1.6 times 10^3 med "秒角" $
  これは約27~分角です。水星より太陽に近いために1~周あたりの角が大きく、周期が短いために周回数も多くなります。100~年間の合計は水星の約40~倍です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [光のヌル測地線から軌道の方程式を導き、光子球の半径と衝突径数を求め、光の曲がりと重力レンズの角を見積もれること。], back: [#box[第8節]ステップ2〜6の光の軌道と像の輪、#study-ref("read-9")[解説例「光が円を描く半径」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　赤道面で、アフィンパラメーターでの微分をドットで書くと、ヌル測地線では
  $ -(1 - (2 M) / r) dot(t)^2 + dot(r)^2 / (1 - 2 M slash r) + r^2 dot(phi)^2 = 0 $
  です。保存量の式から$dot(t) = E slash (1 - 2 M slash r)$、$dot(phi) = L slash r^2$です。これを入れて、全体に$1 - 2 M slash r$をかけると
  $ dot(r)^2 = E^2 - (1 - (2 M) / r) L^2 / r^2 $
  です。$u = 1 slash r$では$dot(r) = -L u'$なので
  $ L^2 u'^2 = E^2 - (1 - 2 M u) L^2 u^2 quad -> quad u'^2 = 1 / b^2 - u^2 + 2 M u^3 $
  です（両辺を$L^2$で割りました）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$phi$で微分すると$2 u' u''=-2 u u'+6 M u^2 u'$です。$u' != 0$の区間で$2 u'$で割ると$u''+u=3 M u^2$です。円軌道では常に$u'=0$なので、動径方向の測地線方程式から直接確かめます。$f=1-2M slash r$とおくと、$dot(r)=0$での条件は
  $ frac(M f,r^2) dot(t)^2-r f dot(phi)^2=0, quad f dot(t)^2=r^2 dot(phi)^2 $
  です。後の式は光の規格化です。両式から$M=r f=r-2M$、つまり$r=3M$となります。これは$u=3 M u^2$の正の解と一致します。最初の保存式に戻ると
  $ 1 / b^2 = u^2 - 2 M u^3 = 1 / (9 M^2) - 2 / (27 M^2) = 1 / (27 M^2), quad b = 3 sqrt(3) M approx 5.2 M $
  です。
  ]

  #colbreak()
  #strong[到達テスト7　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$b = R$として
  $ Delta phi = (4 M) / b = (4 times 1.48 times 10^3) / (7.0 times 10^6) approx 8.5 times 10^(-4) "rad" $
  で、$8.46 times 10^(-4) times 2.06 times 10^5 approx 174$~秒角（約2.9~分角）です。半径が太陽の約100分の1なので、太陽のふち（1.75~秒角）の約100~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　膨張を無視するので$D_"LS"=D_"S"-D_"L"=2$~Gpcです。距離の比を先に整理して、長さの単位をそろえます。
  $ frac(D_"LS",D_"L" D_"S")=frac(2,3) times frac(1,3.09 times 10^25 "m") $
  この量に長さで表した質量の4~倍をかけると、角半径の2~乗になります。
  $ theta_"E" = sqrt((4 M D_"LS") / (D_"L" D_"S")) = sqrt((4 times 1.48 times 10^17 times 2) / (1 times 3 times 3.09 times 10^25)) approx 1.13 times 10^(-4) "rad" $
  これはラジアンで表した角半径です。秒角に直すと
  $ 1.13 times 10^(-4) times 2.06 times 10^5 med "秒角" med approx 23 med "秒角" $
  です。求めたのは輪の中心から縁までの角度です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [計量から回る時計の進み方を導き、測位衛星の補正の大きさと、重力と速さの効果がつり合う高さを求められること。], back: [#box[第9節]ステップ1〜4の時計の比較、#study-ref("read-12")[解説例「GPSの相対論補正」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　赤道面の円軌道では$dif r = 0$なので、$upright(d) tau^2 = -upright(d) s^2$から
  $ (dif tau) / (dif t) = sqrt(1 - (2 M) / r - v^2), quad v = r (dif phi) / (dif t) $
  です。$M slash r$と$v^2$は小さいので$sqrt(1 - x) approx 1 - x slash 2$を使い、$v^2 = M slash r$を入れると
  $ (dif tau) / (dif t) approx 1 - M / r - v^2 / 2 = 1 - (3 M) / (2 r) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　地上の時計を$1 - M slash R$で進む止まった時計とすると、衛星の時計の進み方との差は
  $ M / R - (3 M) / (2 r) = (4.43 times 10^(-3)) / (6.37 times 10^6) - (3 times 4.43 times 10^(-3)) / (2 times 2.96 times 10^7) $
  $ approx 6.95 times 10^(-10) - 2.24 times 10^(-10) = 4.71 times 10^(-10) $
  です。1~日では$4.71 times 10^(-10) times 86400 approx 4.07 times 10^(-5)$~s、つまり約40.7~μs進みます。距離にすると$3.0 times 10^8 times 4.07 times 10^(-5) approx 1.22 times 10^4$~m、約12.2~kmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　表面の時計（$1 - M slash R$）と円軌道の時計（$1 - 3 M slash (2 r)$）が同じ速さで進むのは、$M slash R = 3 M slash (2 r)$、つまり$r = 3 R slash 2$のときです。表面からの高さは
  $ r - R = R / 2 = (3.39 times 10^6) / 2 approx 1.70 times 10^6 "m" $
  です。$M$が両辺で消えるので、火星の$G M$にはよりません。
  ]
]
