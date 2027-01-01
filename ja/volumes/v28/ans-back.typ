#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [遅延ポテンシャルの積分を、遅れの条件に注意して実行し、出てきた場とエネルギーの流れを確かめられること。], back: [第1節ステップ1〜3、#study-ref("read-1")[解説例「時刻0に電流を流し始めた導線」]、確認問題1.2、第4節ステップ1（ポインティングベクトル）、第19巻第8節（面電流密度）])[
  #strong[(1)]　面上の点$(x',y',0)$の原点からの距離を$s$、観測点までの距離を$R=sqrt(s^2+z^2)$とすると
  $ A_x (z, t) = mu_0 / (4 pi) integral (K(t - R \/ c)) / R dif S' $
  です。$K(t - R \/ c)$は$R < c t$のとき$K_0$、ほかは0です。半径$s$の輪（面積$2 pi s dif s$）に分け、$s dif s = R dif R$を使うと、$c t > abs(z)$のとき
  $ A_x = (mu_0 K_0) / (4 pi) integral_(abs(z))^(c t) (2 pi R dif R) / R = (mu_0 K_0) / 2 (c t - abs(z)) $
  で、$c t < abs(z)$では$A_x=0$です。

  #strong[(2)]　$abs(z) < c t$では
  $ bold(E) = -(partial bold(A)) / (partial t) = -(mu_0 K_0 c) / 2 bold(e)_x, quad bold(B) = (partial A_x) / (partial z) bold(e)_y = -(mu_0 K_0) / 2 op("sgn")(z) bold(e)_y $
  で、$abs(z) > c t$では$bold(E) = bold(B) = bold(0)$です（$op("sgn")(z)$は$z$の符号）。場のある領域の端$abs(z) = c t$は、速さ$c$で両側へ広がります。

  両側で$abs(bold(E)) = c abs(bold(B))$です。

  #strong[(3)]　$-bold(K) dot bold(E) = K_0 times mu_0 K_0 c \/ 2 = mu_0 K_0^2 c \/ 2$です。$z > 0$では
  $ bold(S) = 1 / mu_0 (-(mu_0 K_0 c) / 2 bold(e)_x) times (-(mu_0 K_0) / 2 bold(e)_y) = (mu_0 K_0^2 c) / 4 bold(e)_z $
  です。反対側では向きが逆で、両側へ出る電力の和は単位面積あたり$mu_0 K_0^2 c \/ 2$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　面電流の発散は0です。連続の式から面は中性のままで、$phi=0$です。$A_x$は$x$によらず、$bold(A)$の発散も0なので、ローレンツゲージの条件を満たします。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [ベクトルの形の放射場を、回る双極子に使い、時間平均の向きの分布と、向きによって変わる偏光を求められること。], back: [第3節ステップ4（ベクトルの形）、確認問題3.2、第4節ステップ2・3（向きの分布と放射電力）、第23巻第3節（楕円偏光）])[
  #strong[(1)]　$dot.double(bold(p)) = -omega^2 bold(p)$なので、$abs(dot.double(bold(p)))^2 = omega^4 p_0^2$はいつも一定です。第3節のベクトルの形から、$dot.double(bold(p))$と観測する向きのあいだの角を$Theta$として$upright(d) P \/ upright(d) Omega = mu_0 abs(dot.double(bold(p)))^2 sin^2 Theta \/ (16 pi^2 c)$で、全体では第4節と同じく
  $ P = (mu_0 abs(dot.double(bold(p)))^2) / (6 pi c) = (mu_0 omega^4 p_0^2) / (6 pi c) $
  です。時間によらず一定で、1つの振動双極子の時間平均の2倍です。

  #strong[(2)]　$hat(bold(r)) = (sin theta cos phi, sin theta sin phi, cos theta)$とすると、$hat(bold(r)) dot dot.double(bold(p)) = -omega^2 p_0 sin theta cos(omega t - phi)$で、その2乗の時間平均は$omega^4 p_0^2 sin^2 theta \/ 2$です。$abs(hat(bold(r)) times dot.double(bold(p)))^2 = abs(dot.double(bold(p)))^2 - (hat(bold(r)) dot dot.double(bold(p)))^2$なので
  $ chevron.l (upright(d) P) / (upright(d) Omega) chevron.r = (mu_0 omega^4 p_0^2) / (16 pi^2 c) (1 - (sin^2 theta) / 2) = (mu_0 omega^4 p_0^2) / (32 pi^2 c) (1 + cos^2 theta) $
  です（全立体角で積分すると、$integral (1 + cos^2 theta) dif Omega = 16 pi \/ 3$から(1)に戻ります）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　対称性から$phi = 0$の向き$hat(bold(r)) = (sin theta, 0, cos theta)$を考えます。電場は$dot.double(bold(p))$の$hat(bold(r))$に垂直な成分に$-1$をかけた向きで、$hat(bold(theta)) = (cos theta, 0, -sin theta)$と$hat(bold(phi)) = (0, 1, 0)$の成分は
  $ E_theta prop -dot.double(bold(p)) dot hat(bold(theta)) = omega^2 p_0 cos theta cos omega t_"r", quad E_phi prop -dot.double(bold(p)) dot hat(bold(phi)) = omega^2 p_0 sin omega t_"r" $
  です。電場の先端は、$hat(bold(theta))$の向きの半径が$abs(cos theta)$、$hat(bold(phi))$の向きの半径が1の楕円を描き、半径の比は$abs(cos theta)$です。

  $theta = 0$（$z$軸の向き）では比が1で円偏光、$theta = 90 degree$（$x y$平面の中の向き）では比が0で、$hat(bold(phi))$の向きの直線偏光です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ラーモアの公式で放射されるエネルギーを見積もり、放射の向きが加速度で決まることを使えること。古典的な水素原子で、半径の変わる速さを導いて使えること。], back: [第5節ステップ4、ラーモアの公式の定義、式を読む、図5.1、#study-ref("read-8")[解説例「水素原子は、古典物理ではつぶれる」]])[
  #strong[(1)]　止まるまでに進む距離を$ell = 1.0$~nmとすると、$v_0^2 = 2 a ell$から
  $ a = (v_0^2) / (2 ell) = (2.0 times 10^6)^2 / (2 times 1.0 times 10^(-9)) space "m/s"^2 = 2.0 times 10^21 space "m/s"^2, quad T = v_0 / a = 1.0 times 10^(-15) "s" $
  です。

  #strong[(2)]　放射エネルギーは初めの運動エネルギーの約$10^(-8)$倍です。$v_0 \/ c approx 0.007$なので、ラーモアの公式が使えます。
  $ P = (e^2 a^2) / (6 pi epsilon_0 c^3) = ((1.60 times 10^(-19))^2 times (2.0 times 10^21)^2) / (6 pi times 8.85 times 10^(-12) times (3.00 times 10^8)^3) "W" approx 2.3 times 10^(-11) "W" $
  です。放射するエネルギーと、はじめの運動エネルギーは
  $ P T approx 2.3 times 10^(-26) "J", quad 1 / 2 m v_0^2 approx 1.8 times 10^(-18) "J" $
  です。

  #strong[(3)]　加速度は運動の向きと逆向きです。放射は、運動の向き（前と後ろ）には出ず、運動に垂直な向きで最も強くなります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　円軌道では$m v^2 \/ r = e^2 \/ (4 pi epsilon_0 r^2)$から$v = c sqrt(r_e \/ r)$で、第5節の#study-ref("read-8")[解説例「水素原子は、古典物理ではつぶれる」]と同じく$upright(d) r \/ upright(d) t = -4 r_e^2 c \/ (3 r^2)$です。1周の時間$2 pi r \/ v$で割ると、半径が$abs(dif r)$減るあいだに回る数は$3 sqrt(r) abs(dif r) \/ (8 pi r_e^(3 \/ 2))$で、$a_0 \/ 2$から$a_0$まで積分して
  $ N = 1 / (4 pi) (a_0 / r_e)^(3 \/ 2) (1 - 2^(-3 \/ 2)) approx 1.3 times 10^5 $
  です。つぶれるまでの短いあいだにも、電子は10万回以上回ります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [トムソン散乱の断面積を導き、散乱光の偏光と、レイリー散乱による光の減り方を使えること。], back: [第6節ステップ1〜3・5、定義（トムソン散乱、レイリー散乱）、#study-ref("read-10")[解説例「空が青く、夕日が赤いわけ」]、第7巻第9節（散乱される割合）])[
  #strong[(1)]　運動方程式$m dot.double(bold(r)) = -e E_0 cos omega t thin bold(e)_x$から、加速度は$bold(a) = -(e E_0 \/ m) cos omega t thin bold(e)_x$です（磁場の力は$v \/ c$倍で無視します）。$a^2$の時間平均は$e^2 E_0^2 \/ (2 m^2)$なので、ラーモアの公式の時間平均は
  $ chevron.l P chevron.r = e^2 / (6 pi epsilon_0 c^3) (e^2 E_0^2) / (2 m^2) = (e^4 E_0^2) / (12 pi epsilon_0 m^2 c^3) $
  で、強度$I = c epsilon_0 E_0^2 \/ 2$で割ると、$sigma = e^4 \/ (6 pi epsilon_0^2 m^2 c^4) = (8 pi \/ 3) r_e^2$です。

  #strong[(2)]　南北の向きの直線偏光です。真上の空では、太陽の光は西から東へ水平に進んでいて、観測する人へは真下の向きに散乱されます（散乱角$90 degree$）。入ってくる光の電場は東西に垂直なので、南北と上下の向きの成分をもちます。上下に振動する電子は、加速度の向き（真下）には光を出さないので、届くのは南北に振動する電子からの光だけです。

  #strong[(3)]　断面積の意味から、分子1個は単位時間に$sigma I$のエネルギーを散乱して、まっすぐの道から取り除きます。面積1、厚さ$upright(d) x$の層には$n dif x$個の分子があるので、$upright(d) I = -n sigma I dif x$です。$upright(d) I \/ I = -n sigma dif x$を積分すると$I = I_0 dot ee^(-n sigma x)$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　可視光は共鳴より振動数がずっと低いのでレイリー散乱で、断面積は$lambda^(-4)$に比例します。550~nmでは$n sigma L = 2.5 times 10^25 times 4.5 times 10^(-31) times 3.0 times 10^5 approx 3.38$で、残る割合は$ee^(-3.38) approx 0.034$です。450~nmでは断面積が$(550 \/ 450)^4 approx 2.23$倍で$n sigma L approx 7.5$、残る割合は$5 times 10^(-4)$です。700~nmでは$(550 \/ 700)^4 approx 0.381$倍で$n sigma L approx 1.29$、残る割合は$0.28$です。赤い光だけが多く残るので、夕日は赤く見えます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [磁気双極子放射の電力を、回る磁気モーメントに使い、天体の大きさで見積もれること。], back: [第7節ステップ1・4、手が止まりやすいところ、確認問題7.1（ベクトルの形）、第2節ステップ5（近くの領域）、第19巻第10節（磁気双極子の磁場）])[
  #strong[(1)]　$dot.double(bold(m)) = -omega^2 bold(m)$なので、$abs(dot.double(bold(m)))^2 = omega^4 m_0^2$はいつも一定です。確認問題7.1のベクトルの形$bold(E) = (mu_0 \/ 4 pi r c) hat(bold(r)) times dot.double(bold(m))$では、$abs(bold(E))^2$は$dot.double(bold(m))$と観測する向きのあいだの角の$sin^2$に比例し、第7節ステップ4と同じ積分で
  $ P = (mu_0 abs(dot.double(bold(m)))^2) / (6 pi c^3) = (mu_0 m_0^2 omega^4) / (6 pi c^3) $
  です。輪の0次の項は$integral.cont dif bold(l)' = bold(0)$で消えます。1次の項は、逆向きに流れる両側の電流の、距離と遅れの差による打ち消し残りで、その$1 \/ r$の部分が放射です。

  #strong[(2)]　磁気双極子の磁場は、軸の上で$(mu_0 \/ 4 pi)(2 m \/ r^3)$です。$r = R$で$1.0 times 10^8$~Tなので
  $ m_0 = (2 pi R^3 B) / mu_0 = (2 pi times (1.0 times 10^4)^3 times 1.0 times 10^8) / (4 pi times 10^(-7)) space "A·m"^2 = 5.0 times 10^26 space "A·m"^2 $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　太陽の約$2 times 10^3$倍です。$omega = 2 pi \/ 0.033$~rad/s $approx 190$~rad/sで
  $ P = (4 pi times 10^(-7) times (5.0 times 10^26)^2 times 190^4) / (6 pi times (3.00 times 10^8)^3) "W" approx 8 times 10^29 "W" $
  です。波長は$2 pi c \/ omega approx 1 times 10^7$~mで、星の表面では$k R = 2 pi R \/ lambda approx 6 times 10^(-3) << 1$です。表面は近くの領域なので、(2)で静的な双極子の式が使えます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [放射抵抗から、必要な電流とアンテナの効率を求められること。], back: [第2節ステップ1・3、第7節定義（放射抵抗）、#study-ref("read-11")[解説例「短いアンテナと小さな輪の放射抵抗」]、確認問題7.2・7.3])[
  波長は$lambda = c \/ f = 3.0$~mです。

  #strong[(1)]　両端の電荷を$plus.minus q$とすると、双極子モーメントは$p = q d$、導線の電流は$I = dot(q)$なので、$dot(p) = I d$です。遠くの$A_z = mu_0 dot(p) \/ (4 pi r)$の振れ幅は$mu_0 I_0 d \/ (4 pi r)$です。$d \/ lambda = 0.10$と$chevron.l P chevron.r = R_"rad" I_0^2 \/ 2$から
  $ R_"rad" approx 789 times 0.10^2 space Omega approx 7.9 space Omega, quad I_0 = sqrt(2 times 10 \/ 7.9) "A" approx 1.6 "A" $
  です。

  #strong[(2)]　磁気モーメントの振れ幅は$I_0 pi b^2$です。遠くでは時間微分の項を残すので、角振動数を$omega$とすると、ベクトルポテンシャルは方位角の向きに振動し、振れ幅は$mu_0 omega I_0 pi b^2 sin theta \/ (4 pi r c)$です。$b \/ lambda = 0.050$なので$R_"rad" approx 3.07 times 10^5 times 0.050^4 space Omega approx 1.9 space Omega$で、必要な電流の振れ幅は$I_0 = sqrt(2 times 10 \/ 1.9) "A" approx 3.2 "A"$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　放射に回る割合は短いアンテナの方が大きくなります。同じ電流が両方の抵抗を流れるので、放射になる割合は、放射抵抗を2つの抵抗の和で割った値です。短いアンテナでは$7.9 \/ 8.4 approx 0.94$、輪では$1.9 \/ 2.4 approx 0.79$です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [放射の反作用から放射減衰と線の幅を導き、共鳴の散乱断面積を求められること。], back: [第8節ステップ1〜5と#study-ref("read-13")[解説例「ナトリウムの黄色い光」]、第6節ステップ6と確認問題6.3])[
  #strong[(1)]　ラーモアの公式は$P = m tau a^2$です。反作用の力$bold(F)$の仕事が、1周期で$-integral m tau bold(a) dot bold(a) dif t$になるようにします。部分積分で$integral bold(a) dot bold(a) dif t = [bold(v) dot bold(a)] - integral bold(v) dot dot(bold(a)) dif t$で、1周期では$[bold(v) dot bold(a)] = 0$なので、$bold(F) = m tau dot(bold(a))$で釣り合います。振動では$dot(a) = -omega_0^2 dot(x)$なので、力は$-m omega_0^2 tau dot(x)$で、減衰係数は$gamma = omega_0^2 tau$です。

  #strong[(2)]　第6節から、$omega = omega_0$で$sigma = sigma_"T" (omega_0 \/ gamma)^2 = sigma_"T" \/ (omega_0 tau)^2$です。電荷$q$、質量$m$の粒子で、$sigma_"T" = q^4 \/ (6 pi epsilon_0^2 m^2 c^4)$、$tau = q^2 \/ (6 pi epsilon_0 m c^3)$なので
  $ sigma = q^4 / (6 pi epsilon_0^2 m^2 c^4) times (36 pi^2 epsilon_0^2 m^2 c^6) / (q^4 omega_0^2) = (6 pi c^2) / omega_0^2 = (6 pi) / (2 pi \/ lambda_0)^2 = (3 lambda_0^2) / (2 pi) $
  で、$q$も$m$も消えます。

  #strong[(3)]　原子の断面の目安の約$2 times 10^7$倍です。$lambda_0 = 589$~nmでは$sigma approx 1.7 times 10^(-13) space "m"^2$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　エネルギーが$1 \/ ee$になる時間は$1 \/ gamma$、1回の振動の時間は$2 pi \/ omega_0$なので、回数は$omega_0 \/ (2 pi gamma) = 1 \/ (2 pi omega_0 tau)$です。電子では$omega_0 tau = 4 pi r_e \/ (3 lambda_0)$なので
  $ N = (3 lambda_0) / (8 pi^2 r_e) = (3 times 5.89 times 10^(-7)) / (8 pi^2 times 2.82 times 10^(-15)) approx 8 times 10^6 $
  です。線の幅は$Delta lambda = (2 pi c \/ omega_0^2) gamma = (4 pi \/ 3) r_e approx 1.2 times 10^(-14)$~mで、$lambda_0$によりません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [リエナール-ヴィーヒェルトポテンシャルを、遅れた時刻をはっきりさせて使い、一定の速度の電荷のポテンシャルの形を読みとれること。], back: [第9節ステップ3・4、定義、手が止まりやすいところ、確認問題9.3])[
  #strong[(1)]　中心から電荷までの距離はいつも$a$なので、$R = a$、$t_"r" = t - a \/ c$です。速度は円の接線の向きで、$bold(R)$（電荷から中心への向き）に垂直なので、$bold(R) dot bold(v) = 0$です。したがって
  $ phi = q / (4 pi epsilon_0 a), quad bold(A) = (mu_0 q bold(v)(t - a \/ c)) / (4 pi a) $
  です。$phi$は静止した電荷と同じ値で、$bold(A)$は大きさ$mu_0 q v \/ (4 pi a)$で、時間$a \/ c$だけ前の速度の向きを向きます。

  今の速度の向きより、角$(v \/ a)(a \/ c) = v \/ c$だけ遅れて回ります。

  #strong[(2)]　$phi$が一定の面は$D^2 + (1 - v^2 \/ c^2)(y^2 + z^2) = L^2$（$L$は定数）の形です。今の位置を中心とし、$x$軸のまわりに回した楕円体で、運動の向きの半径は$L$、垂直な向きの半径は$L \/ sqrt(1 - v^2 \/ c^2)$です。運動の向きに縮んだ形で、径の比は$sqrt(1 - v^2 \/ c^2) = 0.60$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　遅れた時刻は、関数$g(t') = t' - t + abs(bold(r) - bold(w)(t')) \/ c$が0になる時刻です。$g$の傾きは$g' = 1 - hat(bold(R)) dot bold(v) \/ c$で、$v < c$なら正です。一方、今の距離を$D$とすると$g(t)=D \/ c>0$です。時間$u>0$だけさかのぼると、距離は最大でも$D+v_"max" u$です。したがって$g(t-u)<=D \/ c-(1-v_"max" \/ c)u$は十分大きい$u$で負です。連続で単調に増える$g$は、0を1回だけ通ります。
  ]
]
