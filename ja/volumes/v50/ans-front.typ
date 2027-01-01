#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [4#sym.wj;元運動量からエネルギーを求め、ダランベール演算子がローレンツ変換で変わらないことを確かめ、光子の組の不変質量を求められること。], back: [#box[第29巻]#sym.wj;#box[第3節]のローレンツ変換、#box[第30巻]#sym.wj;#box[第2〜4節]の4#sym.wj;元運動量と不変質量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$eta_(mu nu) p^mu p^nu = -E^2 + p^2 = -m^2$なので、$E^2 = p^2 + m^2$、$E = plus.minus sqrt(p^2 + m^2)$です。止まった粒子のエネルギーが$m$になる正の根が、ふつうの粒子のエネルギーです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　連鎖律で
  $ partial_t = (partial t') / (partial t) partial_(t') + (partial x') / (partial t) partial_(x') = gamma (partial_(t') - V partial_(x')), quad partial_x = gamma (partial_(x') - V partial_(t')) $
  です。2#sym.wj;乗の差をとると、交差する項は打ち消し合って
  $ partial_x^2 - partial_t^2 = gamma^2 (1 - V^2) (partial_(x')^2 - partial_(t')^2) = partial_(x')^2 - partial_(t')^2 $
  です（$gamma^2 (1 - V^2) = 1$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　全エネルギーは$2 E$、全運動量は逆向きの2~つが打ち消して0なので、不変質量は$sqrt((2 E)^2 - 0) = 2 E$です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [シュレディンガー方程式の連続の式を導き、平面波がエネルギーと運動量の固有関数であることと、保存量の条件を確かめられること。], back: [#box[第38巻]#sym.wj;#box[第3〜5節]の物質波と確率流、#box[第40巻]#sym.wj;#box[第8節]のハイゼンベルク描像])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　まずシュレディンガー方程式を時間微分について解き、複素共役をとります。$V$は実数なので
  $ partial_t psi = frac(ii,2m) nabla^2 psi - ii V psi, quad partial_t psi^* = -frac(ii,2m) nabla^2 psi^* + ii V psi^* $
  です。$rho=psi^* psi$を微分し、この2つの式を代入します。$V$を含む項は$-ii V abs(psi)^2$と$+ii V abs(psi)^2$なので打ち消し合い、
  $ partial_t rho = psi^* partial_t psi + psi partial_t psi^* = ii / (2 m) (psi^* nabla^2 psi - psi nabla^2 psi^*) = ii / (2 m) nabla dot (psi^* nabla psi - psi nabla psi^*) $
  です。$ii slash (2 m) = -1 slash (2 m ii)$なので、右辺は$-nabla dot bold(j)$で、#h(1.2pt)$partial_t rho + nabla dot bold(j) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　指数の中の位相$bold(p) dot bold(x)-E t$を微分すると、時間微分から$-E$、空間微分から$bold(p)$が出ます。したがって
  $ ii partial_t psi = ii(-ii E) psi = E psi, quad -ii nabla psi = -ii(ii bold(p)) psi = bold(p) psi $
  です。どちらも、もとの平面波に定数を掛けた形です。固有値は順に$E$と$bold(p)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　演算子に時間が陽に含まれなければ、ハイゼンベルク描像での運動方程式は$dif hat(A) slash upright(d) t = ii [hat(H), hat(A)]$です。$hat(A)$が$hat(H)$と交換すれば右辺は0です。演算子も状態も時間とともに変わらないため、期待値も各測定値の確率も一定です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [パウリ行列の積の公式を確かめ、2#sym.wj;乗が単位行列でトレースが0のエルミート行列の固有値と大きさを判断できること。], back: [#box[第42巻]#sym.wj;#box[第2節]のパウリ行列、#box[第9巻]#sym.wj;#box[第1・2・4節]の固有値とトレース])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　行列の積を計算すると
  $ sigma_x sigma_y = mat(0, 1; 1, 0) mat(0, -ii; ii, 0) = mat(ii, 0; 0, -ii) = ii sigma_z, quad sigma_y sigma_x = -ii sigma_z $
  です。公式では$delta_(x y) = 0$、$epsilon_(x y z) = 1$なので$sigma_x sigma_y = ii sigma_z$で、合っています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　積の公式を使って、対角の項と反対称な項に分けます。
  $ (bold(sigma) dot bold(n))^2 = sum_(i,j) (delta_(i j) I + ii epsilon_(i j k) sigma_k) n_i n_j $
  $i$と$j$を入れ替えると、$n_i n_j$は変わらず、$epsilon_(i j k)$の符号だけが変わります。反対称な項を足すと0です。残りは
  $ sum_i n_i^2 I=abs(bold(n))^2 I=I $
  です。よって固有値は$lambda^2=1$を満たします。各パウリ行列のトレースは0なので、$bold(sigma) dot bold(n)$の2つの固有値の和も0です。したがって$+1$と$-1$が1つずつです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エルミート行列$A$は対角化でき、固有値は実数です。固有ベクトル$v$に$A$を2回作用させると
  $ v=A^2 v=A(lambda v)=lambda^2 v $
  なので、$lambda=plus.minus 1$です。重複を含めて$+1$が$r$個、$-1$が$s$個なら、トレースは$r-s=0$です。したがって行数も列数も$r+s=2r$となり、偶数です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [最小結合のハミルトニアンを書いてゲージ変換で位相だけが変わることを確かめ、ランダウ準位の間隔の大きさを見積もれること。], back: [#box[第41巻]#sym.wj;#box[第9節]の最小結合とランダウ準位、#box[第19巻]#sym.wj;#box[第2節]のサイクロトロン運動])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ハミルトニアンは$(bold(p) - q bold(A))^2 slash (2 m) + q phi_"e"$（$phi_"e"$はスカラーポテンシャル）です。積の微分で$-ii nabla (ee^(ii q chi) psi) = ee^(ii q chi) (q (nabla chi) psi - ii nabla psi)$なので
  $ (-ii nabla - q bold(A) - q nabla chi) (ee^(ii q chi) psi) = ee^(ii q chi) (-ii nabla - q bold(A)) psi $
  で、位相の因子だけが前に出ます。もう1~回かけても同じなので、運動エネルギーの項も位相の因子を除いて変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega_"c" = e B slash m_e$です。$B = 1.0$~Tでは$omega_"c" = 1.76 times 10^11 space "s"^(-1)$で
  $ ℏ omega_"c" = 6.58 times 10^(-16) "eV" dot "s" times 1.76 times 10^11 space "s"^(-1) approx 1.16 times 10^(-4) "eV" $
  です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [スピンの磁気モーメントのエネルギー、$hat(bold(L)) dot hat(bold(S))$の値、1#sym.wj;次の摂動のずれを求め、パウリの排他原理を述べられること。], back: [#box[第42巻]#sym.wj;#box[第1・5節]の磁気モーメントと角運動量、#box[第43巻]#sym.wj;#box[第1節]の摂動、#box[第44巻]#sym.wj;#box[第5節]の排他原理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　エネルギーは$-bold(mu) dot bold(B) = 2 (e slash (2 m_e)) S_z B = 2 mu_"B" S_z B$です（$mu_"B" = e slash (2 m_e)$）。$S_z = +1 slash 2$で$+mu_"B" B$、$S_z = -1 slash 2$で$-mu_"B" B$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(bold(L)) dot hat(bold(S)) = (j (j + 1) - l (l + 1) - s (s + 1)) slash 2$で、$l = 1$、$s = 1 slash 2$なので、$j = 3 slash 2$では$(15 slash 4 - 2 - 3 slash 4) slash 2 = 1 slash 2$、$j = 1 slash 2$では$(3 slash 4 - 2 - 3 slash 4) slash 2 = -1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　デルタ関数の積分で、$chevron.l psi|C delta^3 (bold(r))|psi chevron.r = C abs(psi(bold(0)))^2 = C slash (pi a^3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　同じ種類のフェルミ粒子は、2~つ以上が同じ1~粒子の状態に入ることはできません。
  ]
]
