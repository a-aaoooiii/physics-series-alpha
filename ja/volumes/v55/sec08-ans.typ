#import "/template/physics.typ": *

#ans-chapter([第8節　レーザー])

#answer("s8.1", [8.1], aim: [誘導放出の断面積をアインシュタインの関係から書きかえ、熱平衡では光が吸われるだけであることと、強まる割合の大きさを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　アインシュタインの関係から$B_(21) = pi^2 c^3 A_(21) slash (ℏ omega^3)$なので
  $ sigma = (ℏ omega) / c times (pi^2 c^3 A_(21)) / (ℏ omega^3) g(omega) = (pi^2 c^2) / omega^2 A_(21) g(omega) $
  です。$omega = 2 pi c slash lambda$から$c^2 slash omega^2 = lambda^2 slash (4 pi^2)$で、$sigma = (lambda^2 slash 4) A_(21) g(omega)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　まず
  $ N_2 - g_2 / g_1 N_1 = g_2 (N_2 / g_2 - N_1 / g_1) $
  です。熱平衡では$N_2 slash g_2 = (N_1 slash g_1) ee^(-x)$（$x = ℏ omega_0 slash (k_"B" T) > 0$）で、$ee^(-x) < 1$なので、かっこの中は負です。$sigma > 0$なので$gamma < 0$です。$gamma = 0$になるのは、1~つの状態あたりの数が等しい（$N_2 slash g_2 = N_1 slash g_1$）ときです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(0.20 times 0.50) = ee^(0.10) approx 1.11$~倍です。
  ]
]

#set text(size:11.3pt)
#set par(leading:1.26em)
#answer("s8.2", [8.2], aim: [3~準位と4~準位の原子の数の式から、反転分布に必要なくみ上げを見積もり、4~準位が有利な理由を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子の数が時間とともに変わらないとき、くみ上げと自然放出がつり合うので、$W N_1=A N_2$です。上の準位に半数を超える原子を集めるには
  $ N_2/N_1=W/A>1 $
  が必要です。$A = 1 slash tau = 1 slash (3 times 10^(-3) "s") approx 330$~s#super[−1]なので、$W$はこの値を上回る必要があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　イオンの半数を上の準位に移せば、上下の準位の原子数が等しくなります。移すイオンの数密度は$0.8 times 10^(25)$~m#super[−3]で、1~つあたり$1.79 times 1.602 times 10^(-19)$~Jなので
  $ 0.8 times 10^(25) times 1.79 times 1.602 times 10^(-19) space "J/m"^3 med approx 2.3 times 10^6 space "J/m"^3 med = 2.3 space "J/cm"^3 $
  です。1~cm#super[3]あたり2~Jをこえるエネルギーを、寿命の3~msより短いうちに入れる必要があり、ルビーのレーザーは強い閃光ランプでくみ上げます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　定常状態では、単位時間に準位2から1へ移る数$N_2 slash tau_2$と、1から0へ落ちる数$N_1 slash tau_1$が等しいので、$N_1 slash N_2 = tau_1 slash tau_2$です。$tau_1 << tau_2$なら$N_1 << N_2$で、反転分布になっています。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s8.3", [8.3], aim: [共振器のモードの数と発振のしきいを数で求め、発振しているあいだ利得がしきいにとどまることから、出る光とくみ上げの関係を導き、レーザーの光がそろう理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$c slash (2 L) = 3.0 times 10^8 slash 2.0 "Hz" med = 150$~MHzで、1.5~GHzの幅には$1500 slash 150 = 10$ほどのモードが入ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$gamma_"th"$は$ln (1 slash R_2)$に比例するので
  $ (ln (1 slash 0.95)) / (ln (1 slash 0.98)) approx 0.0513 / 0.0202 approx 2.5 $
  倍です。必要な反転分布$gamma_"th" slash sigma$も2.5~倍になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　発振しているあいだは$N_2 = N_"th"$で変わらないので、$dif N_2 slash upright(d) t = 0$から
  $ sigma c n N_"th" = P - N_"th" / tau_2 $
  です。左辺が、誘導放出で光子が生まれる速さです。$P_"th" = N_"th" slash tau_2$とおくと、くみ上げ$P$がしきい$P_"th"$をこえた分$P - P_"th"$に比例して、光子が生まれます。

  出る光の強さは、しきいより下ではほとんど0で、しきいをこえると、くみ上げに比例して強まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　誘導放出で出る光は、誘った光と同じ振動数・向き・位相をもちます。共振器の中を何度も往復できるのは、鏡に垂直に進む光だけで、ほかの向きの光はすぐ外へ出ていきます。振動数は、鏡のあいだに定在波として残れるモードのうち、利得が損失を上まわるものに限られます。こうして選ばれた光に、誘導放出で同じ光がくり返し足されて育つので、出てくる光は振動数・向き・位相のそろった光になります。
  ]
]
