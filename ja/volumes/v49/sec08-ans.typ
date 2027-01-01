#import "/template/physics.typ": *

#ans-chapter([第8節　一様等方な宇宙])

#answer("s8.1", [8.1], aim: [3~種類の$S$を導き、空間の計量を別の座標と体積で確かめられること。], back: [#box[第47巻]#sym.wj;#box[第4・7節]のクリストッフェル記号とガウス曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(chi chi) = 1$、$g_(phi phi) = S^2$で、$S$は$chi$だけによります。$phi$による微分はすべて0なので
  $ Gamma^chi_(phi phi) = 1 / 2 g^(chi chi) (-partial_chi g_(phi phi)) = -1 / 2 times 2 S S' = -S S', quad Gamma^phi_(chi phi) = 1 / 2 g^(phi phi) partial_chi g_(phi phi) = (2 S S') / (2 S^2) = S' / S $
  です（$Gamma^phi_(phi chi)$も同じ）。残りの4~つは、$g_(chi chi) = 1$の微分か$phi$による微分なので0です。リーマン曲率テンソルで$i = k = chi$、$j = l = phi$とおくと、第2・3~項は0で、$R^chi""_(phi chi phi) = partial_chi Gamma^chi_(phi phi) - Gamma^chi_(phi phi) Gamma^phi_(chi phi)$は$-(S'^2 + S S'') + S'^2 = -S S''$、ガウス曲率は$K = -S S'' slash S^2 = -S'' slash S$です。

  $K = k$なら$S'' = -k S$で、$S(0) = 0$、$S'(0) = 1$の解は$sin chi$、$chi$、$sinh chi$（$k = 1$、$0$、#h(1.2pt)$-1$）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif r = S'_k (chi) dif chi$です。$k = 1$では$S'^2 = cos^2 chi = 1 - sin^2 chi = 1 - r^2$、$k = 0$では$S'^2 = 1$、$k = -1$では$S'^2 = cosh^2 chi = 1 + sinh^2 chi = 1 + r^2$で、まとめて$S'^2 = 1 - k r^2$です。したがって$dif chi^2 = upright(d) r^2 slash (1 - k r^2)$で、空間の計量は
  $ a^2 (dif chi^2 + S_k^2 dif Omega^2) = a^2 ((dif r^2) / (1 - k r^2) + r^2 dif Omega^2) $
  です。$k = 1$では、$chi$が$0$から$pi$まで動くあいだに$r$は$0$から$1$まで行って戻るので、この形は空間の半分ずつを表します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　3~つの向きの長さは$a dif chi$、$a sin chi dif theta$、$a sin chi sin theta dif phi$なので、体積は
  $ V = a^3 integral_0^pi sin^2 chi dif chi integral_0^pi sin theta dif theta integral_0^(2 pi) dif phi = a^3 times pi / 2 times 2 times 2 pi = 2 pi^2 a^3 $
  です。
  ]
]

#answer("s8.2", [8.2], aim: [共動座標で距離とその変わる速さを求め、空間の曲がりを面積で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　時刻をそろえ、$theta$、$phi$一定の線にそって測ると、$dif l = a dif chi$なので
  $ D_"BC" = integral_(chi_"B")^(chi_"C") a(t) dif chi = a(t) (chi_"C" - chi_"B") $
  です。共動座標は変わらないので$dot(D)_"BC" = dot(a) (chi_"C" - chi_"B") = (dot(a) slash a) D_"BC" = H D_"BC"$で、Bから見ても、遠ざかる速さは距離に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dot(a) = (2 slash 3) a_0 t^(-1 slash 3) slash t_0^(2 slash 3) = (2 slash 3) a slash t$なので、$H = 2 slash (3 t)$です。$H D = 1$になる距離は、$t = t_0$で
  $ D = 1 / H = 3 / 2 t_0 $
  です（SIでは$3 c t_0 slash 2$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chi = D slash a = 0.50$です。半径$chi$の球面の面積は$4 pi a^2 sin^2 chi$なので
  $ 4 pi (1.0 times 10^27)^2 times sin^2 0.50 = 4 pi times 10^54 times 0.2298 space "m"^2 approx 2.9 times 10^54 space "m"^2 $
  です。平らな空間では
  $ 4 pi D^2 = 4 pi times 2.5 times 10^53 space "m"^2 approx 3.1 times 10^54 space "m"^2 $
  で、くらべると$sin^2 0.50 slash 0.50^2 = 0.92$~倍、8%ほど小さくなります。
  ]
]

#answer("s8.3", [8.3], aim: [光の世界線から赤方偏移の式を導き、赤方偏移から光が出た時刻と銀河の距離を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　動径の向きの光は$dif s^2 = -upright(d) t^2 + a^2 dif chi^2 = 0$で、近づく向きなので$dif chi = -upright(d) t slash a$です。時刻$t_"e"$に出て$t_0$に届く山と、$t_"e" + delta t_"e"$に出て$t_0 + delta t_0$に届く次の山は、同じ$chi_"e"$から出るので
  $ integral_(t_"e")^(t_0) (dif t) / a = integral_(t_"e" + delta t_"e")^(t_0 + delta t_0) (dif t) / a $
  です。右辺から左辺を引くと
  $ integral_(t_0)^(t_0 + delta t_0) (dif t) / a - integral_(t_"e")^(t_"e" + delta t_"e") (dif t) / a = 0 $
  で、短い時間では$a$は一定とみなせるので
  $ (delta t_0) / a(t_0) = (delta t_"e") / a(t_"e") $
  です。周期の比が波長の比なので、$1 + z = lambda_0 slash lambda_"e" = delta t_0 slash delta t_"e" = a(t_0) slash a(t_"e")$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 + z = 486.4 slash 121.6 = 4.000$なので$z = 3.00$です。光が出たときのスケール因子は、今の$1 slash (1 + z) = 0.25$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(t_"e" slash t_0)^(2 slash 3) = 1 slash 4$なので、$t_"e" = t_0 (1 slash 4)^(3 slash 2) = t_0 slash 8$です。光の世界線の式から
  $ chi_"e" = integral_(t_"e")^(t_0) (dif t) / (a_0 (t slash t_0)^(2 slash 3)) = (t_0^(2 slash 3)) / a_0 [3 t^(1 slash 3)]_(t_"e")^(t_0) = (3 t_0) / a_0 (1 - (1 / 8)^(1 slash 3)) = (3 t_0) / (2 a_0) $
  なので、今の距離は$a_0 chi_"e" = 3 t_0 slash 2$（SIでは$3 c t_0 slash 2$）です。光が進んだ時間は$7 t_0 slash 8$ですが、そのあいだに空間がのびたので、銀河は今、それより遠くにあります。

  光が出たときの距離は、その$1 slash 4$の$3 t_0 slash 8$でした。今の距離は8.2（2）の距離と同じなので、この銀河は今、ちょうど光の速さで遠ざかっています。それでも、ずっと前に出た光は私たちに届いています。
  ]
]
