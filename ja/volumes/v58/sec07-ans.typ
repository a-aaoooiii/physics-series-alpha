#import "/template/physics.typ": *

#ans-chapter([第7節　白色矮星と中性子星])

#answer("s7.1", [7.1], aim: [相対論的な縮退圧のつり合いで半径が消えることを確かめ、チャンドラセカール限界より軽い星と重い星のちがいを説明し、限界の値と、組成による変わり方を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　密度の目安は$rho tilde M slash R^3$なので、圧力の目安は$K rho^(4 slash 3) tilde K M^(4 slash 3) slash R^4$です。必要な圧力は、$P slash R tilde G M rho slash R^2 tilde G M^2 slash R^5$から$P tilde G M^2 slash R^4$です。どちらも$R^(-4)$に比例します。
  $M < M_"Ch"$では$K M^(4 slash 3) > G M^2$で、どの半径でも圧力がまさり、星は膨らみます。膨らんで電子が非相対論的になると、圧力は$rho^(5 slash 3)$に比例して半径とともに速く弱まるので、ある半径で重力とつり合い、白色矮星として止まります。

  $M > M_"Ch"$では、どの半径でも重力がまさり、星はつぶれ続けます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ℏ c slash G = 3.162 times 10^(-26) slash (6.674 times 10^(-11))$~kg² $= 4.738 times 10^(-16)$~kg²なので
  $ ((ℏ c) / G)^(3 slash 2) 1 / (2 m_u)^2 = (1.031 times 10^(-23)) / (3.322 times 10^(-27))^2 "kg" med approx 9.34 times 10^29 "kg" $
  です。$2.018 times sqrt(3 pi) slash 2 approx 3.10$をかけると#box[$M_"Ch" approx 2.89 times 10^(30)$~kg] $approx 1.46 M_dot.o$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M_"Ch"$は$(2 m_u)^(-2)$に比例するので、$2 m_u$を$(56 slash 26) m_u = 2.154 m_u$にかえると、#box[$(2 slash 2.154)^2 = 0.862$~倍]になり
  $ M_"Ch" approx 2.89 times 10^(30) "kg" med times 0.862 approx 2.49 times 10^(30) "kg" med approx 1.25 M_dot.o $
  です。電子1~つあたりの核子の数が多いほど、上限は下がります。
  ]
]

#answer("s7.2", [7.2], aim: [中性子の縮退圧で中性子星の半径・密度・表面の重力赤方偏移を求め、重い中性子星ほど小さく重力が強いことと、つぶれるときのエネルギーの大きさを実感できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M = 2.0 times 1.989 times 10^(30) "kg" med = 3.978 times 10^(30) "kg"$、$N_n = M slash m_n = 2.375 times 10^(57)$です。
  $ R = ((9 pi) / 4)^(2 slash 3) ℏ^2 / (m_n G) N_n^(5 slash 3) / M^2 approx 3.68 times (1.112 times 10^(-68)) / (1.118 times 10^(-37)) times (4.23 times 10^95) / (1.582 times 10^61) "m" med approx 9.8 times 10^3 "m" $
  です。$R prop M^(-1 slash 3)$なので、$1.4 M_dot.o$の11~kmに$(1.4 slash 2.0)^(1 slash 3) approx 0.89$をかけても求まります。重い中性子星ほど小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　平均の密度は
  $ rho = M / (4 pi R^3 slash 3) = (3.978 times 10^(30)) / (4.19 times (9.8 times 10^3)^3) space "kg/m"^3 med approx 1.0 times 10^18 space "kg/m"^3 $
  で、原子核の密度（$2.3 times 10^17 space "kg/m"^3$）の約4~倍です。表面では
  $ (G M) / (R c^2) = (6.674 times 10^(-11) times 3.978 times 10^(30)) / (9.8 times 10^3 times (2.998 times 10^8)^2) approx 0.30 $
  なので、遠くで受ける光の振動数は#box[$sqrt(1 - 2 times 0.30) approx 0.63$~倍]です。$1.4 M_dot.o$の0.19・0.79より、重力はさらに強くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　解放される重力のエネルギーは
  $ 3 / 5 (G M^2) / R = 3 / 5 times (6.674 times 10^(-11) times (3.978 times 10^(30))^2) / (9.8 times 10^3) "J" med approx 6.5 times 10^46 "J" $
  です。太陽が100#sym.wj;億年に出すエネルギーは
  $ 3.828 times 10^(26) "W" med times 10^(10) times 3.156 times 10^7 "s" med approx 1.2 times 10^44 "J" $
  なので、約540~倍です。数秒の間に、太陽が一生かけて出すエネルギーの何百倍もが出ていきます。
  ]
]

#answer("s7.3", [7.3], aim: [遠心力の上限、角運動量と磁束が保たれること、自転のエネルギーの減り方から、パルサーの自転と磁場を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$omega^2 R = G M slash R^2$から$omega = sqrt(G M slash R^3)$、周期は
  $ P_"min" = 2 pi sqrt(R^3 / (G M)) = 2 pi sqrt((1.1 times 10^4)^3 / (1.858 times 10^(20))) "s" med approx 5.3 times 10^(-4) "s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　角運動量$(2 slash 5) M R^2 omega$が一定なので、$omega$は$R^(-2)$に、周期は$R^2$に比例します。よって#box[$P = 1000 "s" med times (11 slash 2000)^2 approx 0.030$~s]です。磁束（磁場$times$#sym.wj;面積$pi R^2$）が一定なので、磁場は$R^(-2)$に比例し、$B = 1 times 10^4 "T" med times (2000 slash 11)^2 approx 3.3 times 10^8$~Tです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega = 2 pi slash P$なので、$dif omega slash upright(d) t = -2 pi dot(P) slash P^2$です。自転のエネルギーの減る速さは
  $ -(dif) / (dif t) (1 / 2 I omega^2) = -I omega (dif omega) / (dif t) = (4 pi^2 I dot(P)) / P^3 = (4 pi^2 times 10^38 times 4.2 times 10^(-13)) / 0.0334^3 "W" med approx 4.5 times 10^31 "W" $
  で、太陽の光度の約10#sym.wj;万倍です。
  ]
]
