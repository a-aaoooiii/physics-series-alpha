#import "/template/physics.typ": *

#ans-chapter([第1節　物質のエネルギー運動量テンソル])

#answer("s1.1", [1.1], aim: [ちりの$N^mu$と$T^(mu nu)$の成分を計算し、静止系の量$rho_0$と$T^mu""_mu$が、どの系で計算しても同じになることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma = 1 slash sqrt(1 - 0.6^2) = 1 slash 0.8 = 1.25$です。$N^mu = n_0 u^mu$、$T^(mu nu) = rho_0 u^mu u^nu$、$u^mu = gamma (1, v, 0, 0)$から
  $ N^0 = 1.25 n_0, quad N^1 = 1.25 times 0.6 n_0 = 0.75 n_0 $
  $ T^(0 0) = 1.5625 rho_0, quad T^(0 1) = 1.5625 times 0.6 rho_0 = 0.9375 rho_0 $
  $ T^(1 1) = 1.5625 times 0.36 rho_0 = 0.5625 rho_0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　下の添字の4#sym.wj;元速度は$u_mu = eta_(mu nu) u^nu = (-1.25, 0.75, 0, 0)$です。$T^(0 1) = T^(1 0)$なので
  $ T^(mu nu) u_mu u_nu = T^(0 0) u_0^2 + 2 T^(0 1) u_0 u_1 + T^(1 1) u_1^2 $
  $ = (1.5625 times 1.5625 - 2 times 0.9375 times 1.25 times 0.75 + 0.5625 times 0.5625) rho_0 $
  $ = (2.4414 - 1.7578 + 0.3164) rho_0 = rho_0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　この系では
  $ T^mu""_mu = eta_(mu nu) T^(mu nu) = -T^(0 0) + T^(1 1) = (-1.5625 + 0.5625) rho_0 = -rho_0 $
  で、静止系の$-T^(0 0) = -rho_0$と同じです。
  ]
]

#answer("s1.2", [1.2], aim: [完全流体の$T^(mu nu)$を動いて見える系で計算し、ばらばらな向きの平均から圧力の$1 slash 3$が出る理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u^mu = gamma (1, v, 0, 0)$、$eta^(0 0) = -1$、$eta^(1 1) = eta^(2 2) = 1$です。$T^(mu nu) = (rho + p) u^mu u^nu + p eta^(mu nu)$で、$1 slash gamma^2 = 1 - v^2$を使うと
  $ T^(0 0) = (rho + p) gamma^2 - p = gamma^2 (rho + p - p (1 - v^2)) = gamma^2 (rho + p v^2) $
  です。時間と空間の添字が1つずつなら$eta^(0 1)=0$です。したがって
  $ T^(0 1)=(rho+p) gamma^2 v $
  です。一方、流れに沿う成分には圧力の項が残ります。$p=gamma^2 p(1-v^2)$と書き直すと
  $ T^(1 1)=(rho+p) gamma^2 v^2+p=gamma^2 ((rho+p)v^2+p(1-v^2))=gamma^2 (rho v^2+p) $
  です。4#sym.wj;元速度の$y$#sym.wj;成分は0なので、$T^(2 2) = 0 + p eta^(2 2) = p$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$gamma^2 = 1.5625$で、$p = rho slash 3$、$v^2 = 0.36$なので
  $ T^(0 0) = gamma^2 (rho + p v^2) = 1.5625 times (1 + 0.36 / 3) rho = 1.5625 times 1.12 rho = 1.75 rho $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　どの粒子でも方向を表すベクトルの長さは1です。$e_x^2+e_y^2+e_z^2=1$の両辺を平均すると
  $ chevron.l e_x^2 chevron.r + chevron.l e_y^2 chevron.r + chevron.l e_z^2 chevron.r=1 $
  です。向きの分布が等方的なら、軸を入れ替えても平均値は変わりません。3つの等しい数の和が1なので、それぞれの平均は$1 slash 3$です。
  ]
]

#answer("s1.3", [1.3], aim: [保存の式から、ちりの粒子が測地線をたどることと、流体の加速度が圧力の差と重力で決まることを導けること。], back: [#box[第48巻]#sym.wj;#box[第4・5節]の測地線方程式とニュートン極限])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　積の微分で
  $ partial_mu (rho_0 u^mu u^nu) = u^nu partial_mu (rho_0 u^mu) + rho_0 u^mu partial_mu u^nu $
  です。$rho_0 u^mu = m N^mu$なので、粒子の数の保存から第1~項は0です。残りが0なので、$rho_0 != 0$で割って$u^mu partial_mu u^nu = 0$です。

  粒子の世界線にそって$u^mu partial_mu = upright(d) slash upright(d) tau$なので、$upright(d) u^nu slash upright(d) tau = 0$です。4#sym.wj;元速度は一定で、粒子は等速直線運動をします（ちりの粒子どうしは力をおよぼし合いません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　共変微分の定義から
  $ u^mu nabla_mu u^nu = u^mu partial_mu u^nu + Gamma^nu_(mu lambda) u^mu u^lambda = (dif^2 x^nu) / (dif tau^2) + Gamma^nu_(mu lambda) (dif x^mu) / (dif tau) (dif x^lambda) / (dif tau) $
  で、これが0という式は、#box[第48巻]#sym.wj;#box[第4節]の時空の測地線方程式そのものです。ちりの粒子は自由落下します。運動方程式を別に仮定しなくても、保存の式から出てきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ5と同じく、成分は$T^(0 0) approx rho$、$T^(0 i) approx rho v^i$、$T^(i j) approx rho v^i v^j + p delta^(i j)$です。$nu = i$の式は
  $ partial_t (rho v^i) + partial_j (rho v^j v^i) + partial_i p + Gamma^i_(0 0) T^(0 0) = 0 $
  で、#study-ref("read-2")[解説例「重力の中で止まっている水」]のとおり$Gamma^i_(0 0) T^(0 0) approx rho partial_i Phi$です。$nu = 0$の式は、小さな$Gamma$の項を落とすと連続の式$partial_t rho + partial_j (rho v^j) = 0$です。左の2~項を積の微分でばらし、連続の式を使うと
  $ rho (partial_t v^i + v^j partial_j v^i) = -partial_i p - rho partial_i Phi $
  です。単位体積あたりの「質量$times$加速度$=$圧力の差による力$+$重力」で、止まった流体では#study-ref("read-2")[解説例「重力の中で止まっている水」]の$partial_i p = -rho partial_i Phi$に戻ります。
  ]
]
