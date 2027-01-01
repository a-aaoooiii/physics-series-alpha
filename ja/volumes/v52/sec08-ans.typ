#import "/template/physics.typ": *

#ans-chapter([第8節　結晶の結合])

#answer("s8.1", [8.1], aim: [1~次元の列のマーデルング定数$2 ln 2$を導き、和を計算し、収束のしかたと電荷の合計を0にするまとめ方の効果を確かめ、反発の指数と圧縮のしにくさの関係を導けること。], back: [#box[第4巻]#sym.wj;#box[第7節]の連鎖律])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　正のイオンから見ると、両側の距離$j r_0$のイオンの電荷は$(-1)^j e$なので、$x = 1$とおいた$ln(1 + x)$の展開を使って
  $ alpha = 2 (1 - 1 / 2 + 1 / 3 - dots.c) = 2 ln 2 approx 1.386 $
  です。4~つずつだけなら次のとおりで、16%ほど小さく、和の収束はおそいです。
  $ alpha approx 2 (1 - 1 / 2 + 1 / 3 - 1 / 4) = 2 times 7 / 12 approx 1.167 $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　面の中心と頂点には、中央と逆符号のイオンがそれぞれ6~個と8~個あります。距離は順に$r_0$と$sqrt(3) r_0$です。辺の中点には同符号のイオンが12~個あり、距離は$sqrt(2) r_0$です。電荷の重みをかけると、電荷の合計は$-6 times 1 slash 2 + 12 times 1 slash 4 - 8 times 1 slash 8 + 1 = 0$で、
  $ alpha approx 6 times 1 / 2 - 12 times 1 / 4 times 1 / sqrt(2) + 8 times 1 / 8 times 1 / sqrt(3) = 3 - 2.121 + 0.577 approx 1.456 $
  です。殻ごとに足すより、ずっと1.7476に近い値です（1辺$4 r_0$の立方体では、約1.752になります）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$u = -A slash r + B slash r^n$を2~回微分すると$u'' = -2 A slash r^3 + n (n + 1) B slash r^(n + 2)$です。$B = A r_0^(n - 1) slash n$を入れると、$u''(r_0) = -2 A slash r_0^3 + (n + 1) A slash r_0^3 = (n - 1) A slash r_0^3$です。$V = 2 r^3$で$dif V slash upright(d) r = 6 r^2$、つり合いでは$u' = 0$なので$dif^2 u slash upright(d) V^2 = u'' slash (6 r^2)^2$です。したがって
  $ 1 / kappa_T = 2 r_0^3 times ((n - 1) A slash r_0^3) / (36 r_0^4) = ((n - 1) A) / (18 r_0^4) $
  です。
  ]
]

#answer("s8.2", [8.2], aim: [マーデルング定数と圧縮のしにくさから、塩化カリウムの格子エネルギーを見積もり、実験の値とくらべ、凝集エネルギーと区別できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　塩化カリウムは食塩と同じ構造なので、マーデルング定数も同じです。電荷は$plus.minus e$ですから
  $ A=1.7476 times 1.440 "eV·nm" med approx 2.517 "eV·nm" $
  です。これを最近接距離で割ると$A slash r_0 approx 2.517 slash 0.3147=8.00$~eVです。静電エネルギーはこの値に負号を付けたものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　体積弾性率の単位はPa、つまりJ/m³です。そこで$A$をSIに直します。
  $ A approx 2.517 times 1.602 times 10^(-19) times 10^(-9) "J·m" med approx 4.03 times 10^(-28) "J·m" $
  $r_0^4=(3.147 times 10^(-10))^4 approx 9.81 times 10^(-39) space "m"^4$です。体積弾性率の式を$n-1$について解くと
  $ n - 1 = (18 times 9.81 times 10^(-39) times 1.74 times 10^10) / (4.03 times 10^(-28)) approx 7.6 $
  で、$n approx 8.6$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　反発のエネルギーは$A slash (n r_0)$です。静電エネルギーの大きさからこの分を引くと、格子エネルギーは
  $ 8.00 (1-1 slash 8.6) "eV" med approx 7.07 "eV" $
  です。実験値7.2~eVとの差は約2%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　Clの電子親和力はステップ1の3.61~eVなので、ばらばらのイオンの組は、ばらばらの原子の組より$4.34 - 3.61 = 0.73$~eVだけエネルギーが高くなります。凝集エネルギーは(3)の7.07~eVから0.73~eVを引いて、イオンの組1~つあたり約6.3~eVです。
  ]
]

#answer("s8.3", [8.3], aim: [格子の和を使ってレナード-ジョーンズの結晶のつり合いを求め、遠くの原子を含めると結果がどう変わるかを調べ、ほかの希ガスでも実測値と比べ、引力と反発の起源を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$y = (sigma slash R)^6$とおくと$U = 2 N epsilon (A_12 y^2 - A_6 y)$で、$R$で微分して0とおくことは、$y$で微分して0とおくことと同じです（$dif y slash upright(d) R != 0$）。$2 A_12 y - A_6 = 0$から$y_0 = A_6 slash (2 A_12)$、つまり
  $ R_0 = ((2 A_12) / A_6)^(1 slash 6) sigma = (24.264 / 14.454)^(1 slash 6) sigma approx 1.090 sigma $
  です。$U_0 = 2 N epsilon (A_12 y_0^2 - A_6 y_0) = -N epsilon A_6^2 slash (2 A_12)$で、$14.4539^2 slash (2 times 12.1319) approx 8.61$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$A_12 = A_6 = 12$では、$R_0 = 2^(1 slash 6) sigma approx 1.122 sigma$、$U_0 slash N = -144 epsilon slash 24 = -6 epsilon$です。遠くの原子の引力のため、本当の結晶は3%ほど縮み、エネルギーは4#sym.wj;割ほど深くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R_0 = 1.090 times 0.365$~nm $approx 0.398$~nm、$U_0 slash N = -8.61 times 0.0140$~eV $approx -0.121$~eVです。実測の0.401~nm、0.116~eVと、よく合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　引力：電子の分布はゆらいでいて、ある瞬間の双極子の電場が、隣の原子にそろった向きの双極子を作るので、2~つは引き合います（エネルギーは距離の6#sym.wj;乗に反比例）。反発：近づくと閉じた電子の殻が重なり、パウリの排他原理のために電子がより高いエネルギーの状態に移らなければならず、エネルギーが急に上がります。
  ]
]
