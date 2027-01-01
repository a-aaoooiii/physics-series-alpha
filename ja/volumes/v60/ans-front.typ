#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [ガウスの法則の微分形で電場から電荷密度を求め、帯電した広い平面の電場を重ね合わせられること。], back: [#box[第17巻第3・6節]の面電荷の電場とガウスの法則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla dot bold(E) = rho slash epsilon_0$で、#h(1.2pt)$nabla dot bold(E) = partial E_x slash partial x = E_0 slash d$なので、$rho = epsilon_0 E_0 slash d$で一様です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1#sym.wj;枚の平面の電場は、両側に大きさ$sigma slash (2 epsilon_0)$です。正の面の電場は面から遠ざかる向き、負の面の電場は面に近づく向きなので、2#sym.wj;枚のあいだでは同じ向きに重なって$sigma slash epsilon_0$、外側では逆向きで打ち消し合って0です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [ボルツマン因子で密度の比を、マクスウェル分布で$chevron.l v_x^2 chevron.r$を求められること。], back: [#box[第36巻第1・7節]のカノニカル分布とマクスウェル分布])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　数の密度はボルツマン因子$ee^(-m g h slash (k_"B" T))$に比例します。
  $ (m g h) / (k_"B" T) = (4.65 times 10^(-26) times 9.8 times 1.0 times 10^3) / (1.381 times 10^(-23) times 300) approx 0.110 $
  なので、$ee^(-0.110) approx 0.90$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　速度の$x$#sym.wj;成分は、平均0、分散$k_"B" T slash m$のガウス分布に従うので、$chevron.l v_x^2 chevron.r = k_"B" T slash m$です。$k_"B" T = 1.602 times 10^(-19)$~Jの電子では
  $ sqrt(chevron.l v_x^2 chevron.r) = sqrt((1.602 times 10^(-19)) / (9.109 times 10^(-31))) "m/s" med approx 4.2 times 10^5 "m/s" $
  です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [サイクロトロン運動の半径と角振動数を求め、ファラデーの法則で、変わる磁場が生む電場を求められること。], back: [#box[第19巻第2節]のサイクロトロン運動と#box[第20巻第2節]の電磁誘導])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　半径と角振動数は
  $ r = (m v) / (e B) = (1.673 times 10^(-27) times 1.0 times 10^5) / (1.602 times 10^(-19) times 0.50) "m" med approx 2.1 times 10^(-3) "m", quad omega = (e B) / m approx 4.8 times 10^7 space "s"^(-1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ソレノイドの軸のまわりの対称性から、電場は円に沿った向きで、大きさ$E$は円の上で一定です。ファラデーの法則から、円を1~周する起電力の大きさは、円を通る磁束$pi r^2 B$の変わる割合に等しいので
  $ 2 pi r E = pi r^2 (dif B) / (dif t), quad E = r / 2 (dif B) / (dif t) $
  です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [単振動の相空間の軌道の面積（作用変数）を求め、ゆっくり変えたときにそれが保たれることから、エネルギーと振幅の変化を求められること。], back: [#box[第3巻第5節]の単振動と#box[第14巻第3・8節]の相空間と断熱不変量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　運動量は$p = m dot(x) = -m omega A sin omega t$なので、$(x slash A)^2 + (p slash (m omega A))^2 = 1$です。軌道は半径$A$と$m omega A$の楕円で、面積は
  $ pi A times m omega A = pi m omega A^2 = (2 pi) / omega (1 / 2 m omega^2 A^2) = (2 pi E) / omega $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　作用変数$2 pi E slash omega$は断熱不変量なので、$E slash omega$は変わりません。$omega = sqrt(k slash m)$はばね定数が4~倍で2~倍になるので、エネルギーも2~倍です。振幅は$A^2 = 2 E slash (m omega^2)$から$2 slash 4 = 1 slash 2$~倍になるので、$A$は$1 slash sqrt(2) approx 0.71$~倍です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [留数定理で実積分を求め、渦度の流束と循環がストークスの定理で結ばれることを確かめられること。], back: [#box[第25巻第10・11節]の留数と#box[第59巻第5節]の渦度と循環])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$1 slash (z^2 + a^2) = 1 slash ((z - ii a)(z + ii a))$の上半平面の極は$z = ii a$だけで、留数は$1 slash (2 ii a)$です。半径$R>a$の半円上では$abs(f) <= 1 slash (R^2 - a^2)$です。弧の長さは$pi R$なので、半円上の積分の絶対値は$pi R slash (R^2-a^2)$以下で、$R -> infinity$で0に近づきます。よって
  $ integral_(-infinity)^infinity (dif x) / (x^2 + a^2) = 2 pi ii times 1 / (2 ii a) = pi / a $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nabla times bold(v) = (0, 0, partial v_y slash partial x - partial v_x slash partial y) = (0, 0, 2 Omega)$です。円の上では$bold(v) dot dif bold(r) = Omega R^2 dif theta$なので、循環は$2 pi Omega R^2$です。円板を通る渦度の流束は$2 Omega times pi R^2 = 2 pi Omega R^2$で、一致します。
  ]
]

#answer("in6", [6], kind: [入口テスト], aim: [ローレンツ模型の複素誘電率を、共鳴より低い振動数と高い振動数で近似し、屈折率の振動数による変化から群速度を求められること。], back: [#box[第23巻第6・7節]のローレンツ模型と群速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　抵抗が小さいので、分母の$ii gamma omega$を落とします。分母は、共鳴より低い$omega << omega_0$では$omega_0^2$、高い$omega >> omega_0$では$-omega^2$なので
  $ epsilon_"r" approx 1 + (N e^2) / (epsilon_0 m omega_0^2) quad (omega << omega_0), quad epsilon_"r" approx 1 - (N e^2) / (epsilon_0 m omega^2) quad (omega >> omega_0) $
  です。前者は1より大きい一定の値で、後者は1より小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　位相速度は$v_"p" = c slash n = c slash (n_0 + b omega)$です。群屈折率は$n_"g" = n + omega thin upright(d) n slash upright(d) omega = n_0 + 2 b omega$なので、群速度は$v_"g" = c slash (n_0 + 2 b omega)$です。$b > 0$なので、群速度のほうが小さくなります。
  ]
]
