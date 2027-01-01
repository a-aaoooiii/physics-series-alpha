#import "/template/physics.typ": *

#ans-chapter([第2節　プラズマ振動])

#answer("s2.1", [2.1], aim: [プラズマ振動で、電子の運動エネルギーと電場のエネルギーが入れかわり、和が保たれることを確かめられること。], back: [#box[第2節]ステップ2の復元力と入口テスト1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　体積あたりの電子の数は$n_0$なので、運動エネルギーは体積あたり$(1 slash 2) n_0 m_e dot(xi)^2$です。あいだの電場は$E = e n_0 xi slash epsilon_0$なので、電場のエネルギーは体積あたり
  $ epsilon_0 / 2 E^2 = (n_0^2 e^2 xi^2) / (2 epsilon_0) = 1 / 2 n_0 m_e omega_"p"^2 xi^2 $
  です（$n_0 e^2 slash epsilon_0 = m_e omega_"p"^2$を使いました）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　和$(1 slash 2) n_0 m_e (dot(xi)^2 + omega_"p"^2 xi^2)$を$t$で微分すると、$n_0 m_e dot(xi) (dot.double(xi) + omega_"p"^2 xi)$です。運動方程式$dot.double(xi) = -omega_"p"^2 xi$から、かっこの中は0なので、和は時間によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dot(xi) = -omega_"p" xi_0 sin omega_"p" t$で、$sin^2$と$cos^2$の1~周期の平均はどちらも$1 slash 2$なので、運動エネルギーと電場のエネルギーの平均は、どちらも体積あたり$(1 slash 4) n_0 m_e omega_"p"^2 xi_0^2$です。
  ]
]

#answer("s2.2", [2.2], aim: [プラズマ振動数を数の密度から見積もり、イオンだけが動くときの振動を1#sym.wj;次まで書いた式から導いて、振動数が質量の比の平方根だけちがうことを確かめられること。], back: [#box[第2節]ステップ3・4の密度のゆらぎと振動数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$f_"p" approx 8.98 sqrt(1.0 times 10^17) "Hz" med approx 2.8 times 10^9 "Hz"$で、約2.8~GHzです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　陽子の数の密度を$n_0 + n_1$、速度を$v_1$とします。陽子の電荷は$+e$で、電子は一様なまま止まっているので、1#sym.wj;次まで書いた連続の式、運動方程式、ガウスの法則は
  $ (partial n_1) / (partial t) + n_0 (partial v_1) / (partial x) = 0, quad m_p (partial v_1) / (partial t) = e E_1, quad (partial E_1) / (partial x) = (e n_1) / epsilon_0 $
  です。1~つめの式を$t$で微分し、2~つめと3~つめを入れると
  $ (partial^2 n_1) / (partial t^2) = -n_0 (partial) / (partial x) (partial v_1) / (partial t) = -(n_0 e) / m_p (partial E_1) / (partial x) = -(n_0 e^2) / (epsilon_0 m_p) n_1 $
  で、角振動数は$sqrt(n_0 e^2 slash (epsilon_0 m_p))$です。電荷の符号は運動方程式とガウスの法則の両方で逆になって打ち消し合い、電子の式の$m_e$を$m_p$にかえた形になります。

  振動数は、電子の値$8.98 sqrt(1.0 times 10^20)$~Hz $approx 9.0 times 10^10$~Hz（ステップ4の約90~GHz）の$sqrt(m_e slash m_p) = sqrt(9.109 times 10^(-31) slash (1.673 times 10^(-27))) approx 0.0233$~倍で、$2.1 times 10^9$~Hz（約2.1~GHz）です。
  ]
]

#answer("s2.3", [2.3], aim: [温度のある電子の振動の分散関係から、振動数のずれと群速度を求め、群速度が熱運動の速さより小さいことを確かめられること。], back: [#box[第2節]ステップ5・6の熱運動と分散関係])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma = 3$の分散関係は$omega slash omega_"p" = sqrt(1 + 3 (k lambda_"D")^2)$です。
  $ k lambda_"D" = 0.10 "では" sqrt(1.03) approx 1.015, quad k lambda_"D" = 0.30 "では" sqrt(1.27) approx 1.13 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　分散関係を$k$で微分すると、$2 omega thin dif omega slash upright(d) k = 6 (k_"B" T slash m_e) k$なので
  $ (dif omega) / (dif k) = (3 k_"B" T k) / (m_e omega) = 3 sqrt((k_"B" T) / m_e) (k lambda_"D") / (omega slash omega_"p") $
  です（$k_"B" T slash m_e = lambda_"D"^2 omega_"p"^2$を使いました）。$k lambda_"D" = 0.10$では$3 times 0.10 slash 1.015 approx 0.30$~倍、$0.30$では$3 times 0.30 slash 1.13 approx 0.80$~倍です。波長が短い（$k lambda_"D"$が大きい）ほど群速度は大きくなります。

  波長がデバイの長さよりずっと長い波（$k lambda_"D" << 1$）では、群速度は熱運動の速さよりずっと小さく、ゆらぎはほとんど伝わりません。

  冷たいプラズマ（$T -> 0$）では群速度は0で、本文のステップ3のとおり、ゆらぎはその場で振動するだけです。
  ]
]
