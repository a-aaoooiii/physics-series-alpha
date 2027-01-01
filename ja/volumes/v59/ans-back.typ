#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [オイラー表示の時間微分と物質微分のちがいを、粒子を追う見方とくらべて説明し、連続の式を使え、連続体とみなせる条件を説明でき、応力テンソルで面の力と主応力を求め、静止した流体の応力の形を説明できること。], back: [#box[第1節]ステップ1〜5と#box[第2節]ステップ2・4・6、確認問題2.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固定した点では
  $ (partial v_x) / (partial t) = -x / (1 + t)^2 $
  で、流れは時間とともに遅くなっていきます。物質微分は
  $ (upright(D) v_x) / (upright(D) t) = (partial v_x) / (partial t) + v_x (partial v_x) / (partial x) = -x / (1 + t)^2 + x / (1 + t) times 1 / (1 + t) = 0 $
  です。粒子の位置$x(t)$は
  $ (dif x) / (dif t) = x / (1 + t), quad "つまり" quad (dif x) / x = (dif t) / (1 + t) $
  を満たすので、積分して$x = x_0 (1 + t)$（$x_0$は$t = 0$の位置）です。粒子の速さは$dif x slash upright(d) t = x_0$で一定なので、加速度は0で、物質微分の結果と合います。

  固定した点の速さが減るのは、そこへ来る粒子が、より内側から来た遅い粒子に入れかわっていくからです。

  連続の式は$partial rho slash partial t + partial (rho v_x) slash partial x = 0$です。$rho$が場所によらないので$dif rho slash upright(d) t + rho slash (1 + t) = 0$で、
  $ rho(t) = rho_0 / (1 + t) $
  です。粒子どうしの間隔が$1 + t$~倍に広がるので、密度はその分だけ下がります。
  ]

  #colbreak()
  #strong[到達テスト1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　連続体とみなせるのは、平均自由行程$ell$が流れの長さ$L$よりずっと小さいとき（$ell slash L << 1$）です。大きさ1~mの物体では$ell slash L approx 4 times 10^(-3)$で、まだ十分小さいので、連続体とみなしてよいと言えます。大きさ1~mmのちりでは$ell slash L approx 4$で、分子はちりにばらばらに当たり、ぶつかり合う前にちりの大きさより長く進むので、連続体とはみなせません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　面の力は$bold(t) = sigma hat(bold(n))$です。$hat(bold(n)) = (1, 0)$では$bold(t) = (-2.0, 1.0) times 10^4$~Paで、面を$2.0 times 10^4$~Paで押す力と、面に沿った$1.0 times 10^4$~Paの力（ずれの応力）です。$hat(bold(n)) = (1, 1) slash sqrt(2)$では
  $ bold(t) = 1 / sqrt(2) (-2.0 + 1.0, 1.0 - 2.0) times 10^4 "Pa" med = -1.0 times 10^4 "Pa" med times hat(bold(n)) $
  で、面を$1.0 times 10^4$~Paで押す力だけです。主応力は固有値で、$10^4$~Paを単位にすると
  $ det(sigma - s I) = (-2.0 - s)^2 - 1.0^2 = 0 $
  から、$s = -1.0 times 10^4$~Pa（主軸$(1, 1) slash sqrt(2)$）と$s = -3.0 times 10^4$~Pa（主軸$(1, -1) slash sqrt(2)$）です。静止した流体は、ずれの応力をささえられないので、どの向きの面にも押す力だけがはたらき、$sigma_(i j) = -p delta_(i j)$の形です。

  この点では、法線$(1, 0)$の面にずれの応力があり、主応力も2~つでちがうので、静止した流体ではありません。
  ]
]

#pagebreak(weak:true)
#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("out2", [2], kind: [到達テスト], aim: [応力テンソルと物質微分からオイラー方程式を導き、式の数と壁の条件を説明し、加速する容器の中の圧力を求め、ベルヌーイの定理を導いて条件とエネルギーの意味を説明し、ベンチュリ管の流量を求められること。], back: [#box[第1節]ステップ5、#box[第3節]ステップ1〜3と#box[第4節]の#study-ref("read-4")[解説例「ベンチュリ管で流量を測る」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　小さな体積$Delta V$の流体にはたらく、面からの力の$i$#sym.wj;成分は、体積あたり$sum_j partial sigma_(i j) slash partial x_j$です。$sigma_(i j) = -p delta_(i j)$なら、これは$-partial p slash partial x_i$です。重力$rho bold(g)$を加え、質量$rho Delta V$と加速度$upright(D) bold(v) slash upright(D) t$の積に等しいとおくと
  $ rho (upright(D) bold(v)) / (upright(D) t) = -nabla p + rho bold(g) $
  です。密度が空間的にも時間的にも一定なら、未知の量は速度の3~成分と圧力の4~つで、オイラー方程式の3~成分と$nabla dot bold(v) = 0$を合わせると、式も4~つです。

  止まった壁では、流体は壁をつきぬけないので、壁の法線の向きの速度が0（$bold(v) dot hat(bold(n)) = 0$）です。粘りけがないので、壁に沿った速度は0でなくてかまいません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　鉛直上向きを$z$とすると、水の加速度は$(0, 0, a)$なので、オイラー方程式の$z$#sym.wj;成分は$rho a = -partial p slash partial z - rho g$で、水平の成分からは、圧力が水平には変わらないことがわかります。#h(1.2pt)$partial p slash partial z = -rho (g + a)$を水面（圧力$p_0$）から深さ$h$まで積分して
  $ p = p_0 + rho (g + a) h $
  です。静止しているときより$rho a h = 1.0 times 10^3 times 2.0 times 0.30$~Pa $= 6.0 times 10^2$~Pa高くなります。
  ]

  #colbreak()
  #set text(size:10.5pt)
  #set par(leading:1.05em)
  #strong[到達テスト2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　流線に沿って測った長さを$s$、流線の向きの単位ベクトルを$hat(bold(s))$とします。定常なので$upright(D) bold(v) slash upright(D) t = (bold(v) dot nabla) bold(v) = v thin partial bold(v) slash partial s$で、その$hat(bold(s))$の向きの成分は$v thin partial v slash partial s = partial (v^2 slash 2) slash partial s$です。オイラー方程式の$hat(bold(s))$の向きの成分は、$z$を上向きの高さとして
  $ rho (partial) / (partial s) (v^2 / 2) = -(partial p) / (partial s) - rho g (partial z) / (partial s) $
  で、$rho$が一定なら、流線に沿って
  $ p / rho + v^2 / 2 + g z = "一定" $
  です。条件は、粘りけがないこと、縮まないこと（密度が一定）、定常なこと、はたらく力が重力のようにポテンシャルをもつこと、1~本の流線に沿ってくらべること、です。

  $rho$をかけた$p + rho v^2 slash 2 + rho g z$で、$rho v^2 slash 2$は体積あたりの運動エネルギー、$rho g z$は体積あたりのポテンシャルエネルギーで、圧力の差は流体を押して進める仕事をします。

  体積あたりで、この仕事の分だけ運動エネルギーとポテンシャルエネルギーの和が変わる、というエネルギーの保存です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　縮まないので、太いところの速さ$v_1$とくびれの速さ$v_2$には$A_1 v_1 = A_2 v_2$が成り立ちます。断面積の比は内径の2#sym.wj;乗の比で4なので、$v_2 = 4 v_1$です。ベルヌーイの定理（高さは同じ）から
  $ Delta p = rho / 2 (v_2^2 - v_1^2) = 15 / 2 rho v_1^2, quad v_1 = sqrt((2 Delta p) / (15 rho)) = sqrt((2 times 7.5 times 10^3) / (15 times 1.0 times 10^3)) "m/s" med = 1.0 "m/s" $
  です。流量は$pi times (0.020 "m")^2 times 1.0$~#box[m/s] $approx 1.3 times 10^(-3) "m³/s"$（毎秒約1.3~L）です。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out3", [3], kind: [到達テスト], aim: [循環とストークスの定理から渦度を求め、剛体回転と渦度0の回る流れのちがいを説明し、ケルビンの循環定理を導けること。], back: [#box[第5節]ステップ1〜4と確認問題5.1・5.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　円の上では速度は円に沿った向きで、速さは$A r^n$なので
  $ Gamma(r) = A r^n times 2 pi r = 2 pi A r^(n + 1) $
  です。半径$r$と$r + Delta r$の円のあいだの輪のふちを回る循環は、外の円の循環から内の円の循環を引いたもので、ストークスの定理から、輪を通る渦度の流束$omega_z times 2 pi r Delta r$に等しいので
  $ omega_z = 1 / (2 pi r) (dif Gamma) / (dif r) = A (n + 1) r^(n - 1) $
  です。$n = 1$では$omega_z = 2 A$で一様、$Gamma = 2 pi A r^2$です。$n = 0$では$omega_z = A slash r$、$Gamma = 2 pi A r$です。$n = -1$では原点のほかで$omega_z = 0$ですが、$Gamma = 2 pi A$はどの半径の円でも同じです。

  渦度は原点に集まっていて（点渦）、その強さは循環$2 pi A$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n = 1$は剛体のように回る流れで、局所的にも角速度$omega_z slash 2 = A$で回っているので、浮きは円を1~周するあいだに向きも1~回転し、いつも同じ側を中心に向けています。$n = -1$では、円に沿った向きの流体の線は、円とともに向きを変えて反時計回りに$A slash r^2$の角速度で回り、半径の向きの線は、外側の端ほど遅く運ばれるので時計回りに$A slash r^2$の角速度で回ります。かたい十字の浮きは、その平均（$omega_z slash 2 = 0$）で回るので、円を描いて運ばれながら、向きを変えません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　流体とともに動く閉じた道$C(t)$の循環を$Gamma(t) = integral.cont_(C(t)) bold(v) dot dif bold(r)$とします。道の小さな部分$dif bold(r)$は、両端の流体の速度の差だけのびるので、$upright(D) (dif bold(r)) slash upright(D) t = upright(d) bold(v)$です。そこで
  $ (dif Gamma) / (dif t) = integral.cont (upright(D) bold(v)) / (upright(D) t) dot dif bold(r) + integral.cont bold(v) dot dif bold(v) $
  です。密度が一定で重力だけなら、オイラー方程式は$upright(D) bold(v) slash upright(D) t = -nabla (p slash rho + g z)$と書けるので、第1#sym.wj;項は勾配の閉じた道の積分で0です。

  第2#sym.wj;項は$integral.cont upright(d)(v^2 slash 2) = 0$です。よって$dif Gamma slash upright(d) t = 0$で、循環は時間によりません。
  ]
]

#pagebreak(weak:true)
#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("out4", [4], kind: [到達テスト], aim: [ポテンシャル流がラプラス方程式で決まることを示して複素ポテンシャルの流れを読み、円柱の表面の圧力と抗力0を示し、揚力$rho U Gamma$を導いて、平らな翼の揚力を見積もれること。], back: [#box[第6節]ステップ1〜6・9と#study-ref("read-6")[解説例「小型飛行機の翼」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　渦がない（#h(1.2pt)$nabla times bold(v) = bold(0)$）ので、単連結な領域では$bold(v) = nabla phi$と書けます。縮まない（#h(1.2pt)$nabla dot bold(v) = 0$）ので、#h(1.2pt)$nabla dot nabla phi = nabla^2 phi = 0$です。$Phi = A z^2$では
  $ (dif Phi) / (dif z) = 2 A z = 2 A x + upright(i) 2 A y = v_x - upright(i) v_y $
  なので、$v_x = 2 A x$、$v_y = -2 A y$です。流れ関数は$psi = op("Im") Phi = 2 A x y$で、流線は双曲線$x y = "一定"$です。$y$#sym.wj;軸に沿って原点へ近づき、$x$#sym.wj;軸に沿って離れていく流れで、原点はよどみ点です（$y > 0$の部分は、壁$y = 0$に当たる流れ）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif Phi slash upright(d) z = U (1 - a^2 slash z^2)$に$z = a upright(e)^(upright(i) theta)$を入れると、$U (1 - upright(e)^(-2 upright(i) theta)) = 2 upright(i) U sin theta thin upright(e)^(-upright(i) theta)$なので、表面の速さは$2 U abs(sin theta)$です。渦のない定常な流れでは、ベルヌーイの定理の定数がどこでも同じなので
  $ p(theta) = p_infinity + 1 / 2 rho U^2 - 1 / 2 rho (2 U sin theta)^2 = p_infinity + 1 / 2 rho U^2 (1 - 4 sin^2 theta) $
  です。流れの向きの力は$F_x = -integral_0^(2 pi) p(theta) cos theta thin a dif theta$です。$p(theta)$は$sin^2 theta$だけで決まり、$theta$を$pi - theta$にかえても変わりませんが、$cos theta$は符号を変えるので、前の半分と後ろの半分が打ち消し合い、$F_x = 0$です。

  圧力がいちばん低いのは$theta = plus.minus 90 degree$で、$p_infinity - (3 slash 2) rho U^2$です。$U = 20$~#box[m/s]の空気では、$1.5 times 1.2 times 20^2$~Pa $= 7.2 times 10^2$~Pa低くなります。
  ]

  #colbreak()
  #set text(size:10.5pt)
  #set par(leading:1.05em)
  #strong[到達テスト4　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　表面の速さを$V(theta) = 2 U sin theta + Gamma slash (2 pi a)$とすると、$p = p_infinity + rho U^2 slash 2 - rho V^2 slash 2$です。揚力は$F_y = -integral_0^(2 pi) p sin theta thin a dif theta$で、一定の項は$integral_0^(2 pi) sin theta dif theta = 0$で消えるので
  $ F_y = (rho a) / 2 integral_0^(2 pi) V^2 sin theta dif theta = (rho a) / 2 integral_0^(2 pi) (4 U^2 sin^3 theta + (2 U Gamma) / (pi a) sin^2 theta + Gamma^2 / (4 pi^2 a^2) sin theta) dif theta $
  です。#h(1.2pt)$integral_0^(2 pi) sin^3 theta dif theta = 0$、#h(1.2pt)$integral_0^(2 pi) sin^2 theta dif theta = pi$なので、$F_y = (rho a slash 2) times (2 U Gamma slash (pi a)) times pi = rho U Gamma$です。上側で流れが速く、圧力が低いので、揚力は上向きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　循環は
  $ Gamma = pi c U sin alpha = pi times 1.2 times 40 times sin 5.0 degree "m²/s" med approx 13 "m²/s" $
  です。長さあたりの揚力は$rho U Gamma = 1.2 times 40 times 13.1$~#box[N/m] $approx 6.3 times 10^2$~#box[N/m]で、翼の幅10~mでは約$6.3 times 10^3$~Nです。

  $g$でわって、約$6.4 times 10^2$~kgの物体を支えられます。
  ]
]

#pagebreak(weak:true)
#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("out5", [5], kind: [到達テスト], aim: [粘性の応力からナビエ-ストークス方程式を導き、応力が変形の速さで決まる理由を説明し、平行な板のあいだの流れと粘性の広がる厚さを求め、レイノルズ数と相似則と抗力係数を使えること。], back: [#box[第7節]ステップ2〜6と#box[第8節]ステップ1〜4、確認問題8.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$e_(i j) = (partial v_i slash partial x_j + partial v_j slash partial x_i) slash 2$なので、体積あたりの力は
  $ sum_j (partial sigma_(i j)) / (partial x_j) = -(partial p) / (partial x_i) + eta sum_j ((partial^2 v_i) / (partial x_j^2) + (partial) / (partial x_i) (partial v_j) / (partial x_j)) = -(partial p) / (partial x_i) + eta nabla^2 v_i $
  です（縮まないので$sum_j partial v_j slash partial x_j = 0$）。質量と加速度の積に等しいとおいて
  $ rho (upright(D) bold(v)) / (upright(D) t) = -nabla p + eta nabla^2 bold(v) + rho bold(g) $
  です。速度の勾配$partial v_i slash partial x_j$は、対称な$e_(i j)$と、反対称な回転の部分に分かれます。回転の部分だけの流れは、流体の小さな部分が形を変えずに剛体のように回る動きで、となりあう層どうしはこすれ合いません。

  こすれ合いがなければ摩擦の力は生まれないので、粘性の応力は、形を変える速さ$e_(i j)$だけで決まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　板に沿って$x$、板に垂直に$y$をとり、速さ$u(y)$だけの定常な流れを考えます。圧力は一様で、$(bold(v) dot nabla) bold(v) = bold(0)$なので、ナビエ-ストークス方程式の$x$#sym.wj;成分は$eta thin upright(d)^2 u slash upright(d) y^2 = 0$で、$u = C_1 y + C_2$です。滑らない条件$u(0) = 0$、$u(h) = U$から、$u = U y slash h$です（上の板を動かし続ける力は、単位面積あたり$eta U slash h$）。急に動きだした板の上では、速さは$partial u slash partial t = nu partial^2 u slash partial y^2$に従って広がり、その厚さは$sqrt(nu t)$に比例します。10~s後の目安は
  $ sqrt(nu t) = sqrt(1.0 times 10^(-6) times 10) "m" med approx 3 times 10^(-3) "m" $
  で、#box[数~mm]です。
  ]

  #colbreak()
  #set text(size:10.5pt)
  #set par(leading:1.05em)
  #strong[到達テスト5　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　虫とクジラのレイノルズ数は
  $ "Re"_"虫" = (1.0 times 2.0 times 10^(-3)) / (1.5 times 10^(-5)) approx 1.3 times 10^2, quad "Re"_"クジラ" = (5.0 times 20) / (1.0 times 10^(-6)) = 1.0 times 10^8 $
  です。どちらも慣性の項のほうが大きいのですが、虫では、粘性の影響が大きい表面の層の厚さが、体長を$sqrt("Re") approx 12$でわったほど、つまり体長の1#sym.wj;割ほどもあり、粘性も無視できません。

  クジラでは、粘性を無視できないのは表面のごく薄い層だけです。管の空気の流れは$"Re" med = 10 times 0.50 slash (1.5 times 10^(-5)) approx 3.3 times 10^5$なので、相似則から、模型の水の速さは
  $ U = ("Re" med times nu) / D = (3.33 times 10^5 times 1.0 times 10^(-6)) / 0.050 "m/s" med approx 6.7 "m/s" $
  にすればよいことになります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　レイノルズ数が小さいときは、$C_D = 24 slash "Re" med = 24 nu slash (U d)$（$d$は直径）なので、$F = (1 slash 2) rho U^2 A times 24 nu slash (U d)$は$U$に比例します（球では$6 pi eta a U$）。$C_D$がほぼ一定なら、$F$は$U^2$に比例します。スカイダイバーでは、重力と抵抗力がつり合う$m g = (1 slash 2) rho v^2 A C_D$から
  $ v = sqrt((2 m g) / (rho A C_D)) = sqrt((2 times 70 times 9.81) / (1.2 times 0.70 times 1.0)) "m/s" med approx 40 "m/s" $
  で、時速約150~kmです（このとき$"Re"$は$10^6$ほどです。図8.1の球なら$C_D$が急に下がったあとの範囲ですが、形がちがえば$C_D$の値も変わり方もちがうので、ここでは問題文の$C_D = 1.0$を使います）。
  ]
]

#pagebreak(weak:true)
#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("out6", [6], kind: [到達テスト], aim: [ポアズイユ流を導いて圧力の差を求め、ストークスの抵抗法則を導いて終端速度を求め、境界層の厚さを見積もり、流れがはがれるしくみを説明できること。], back: [#box[第9節]ステップ1・2・5〜7と確認問題9.1〜9.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　速さを管の軸の向きの$w(s)$（$s$は軸からの距離）とし、$G = -upright(d) p slash upright(d) z > 0$とします。$(bold(v) dot nabla) bold(v) = bold(0)$なので、軸の向きの成分は
  $ 0 = G + eta 1 / s (dif) / (dif s) (s (dif w) / (dif s)) $
  です。1~回積分して$s thin dif w slash upright(d) s = -G s^2 slash (2 eta) + C_1$で、軸の上で速さの勾配が有限なので$C_1 = 0$です。もう1~回積分し、壁$s = a$で$w = 0$とすると
  $ w = G / (4 eta) (a^2 - s^2), quad Q = integral_0^a w thin 2 pi s dif s = (pi G a^4) / (8 eta) $
  です。圧力の差は$Delta p = G L = 8 eta L Q slash (pi a^4)$で
  $ Delta p = (8 times 1.0 times 10^(-3) times 0.10 times 1.0 times 10^(-6)) / (pi times (1.0 times 10^(-3))^4) "Pa" med approx 2.5 times 10^2 "Pa" $
  です。平均の速さは$Q slash (pi a^2) approx 0.32$~#box[m/s]で、内径で作ったレイノルズ数は
  $ "Re" med = (0.32 times 2.0 times 10^(-3)) / (1.0 times 10^(-6)) approx 6.4 times 10^2 $
  です。円管で流れが乱れ始める目安の2000を下回ります。したがって、流量の計算で仮定した層流として扱えます。
  ]

  #colbreak()
  #set text(size:10.5pt)
  #set par(leading:1.05em)
  #strong[到達テスト6　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　単位面積あたりの力が、どこでも同じ向きに同じ大きさなので、表面積$4 pi a^2$をかけて
  $ F = (3 eta U) / (2 a) times 4 pi a^2 = 6 pi eta a U $
  です。終端速度では、重力から浮力を引いた力と抵抗力がつり合います。
  $ 4 / 3 pi a^3 (rho_"s" - rho_"f") g = 6 pi eta a U, quad U = (2 (rho_"s" - rho_"f") g a^2) / (9 eta) $
  鋼の密度$rho_"s" = 7.85 times 10^3 "kg/m³"$、グリセリンの密度$rho_"f" = 1.26 times 10^3 "kg/m³"$を入れて
  $ U = (2 times 6.59 times 10^3 times 9.81 times (1.0 times 10^(-3))^2) / (9 times 1.4) "m/s" med approx 1.0 times 10^(-2) "m/s" $
  です。直径で作ったレイノルズ数は
  $ "Re" med = (rho_"f" U (2 a)) / eta = (1.26 times 10^3 times 1.0 times 10^(-2) times 2.0 times 10^(-3)) / 1.4 approx 1.8 times 10^(-2) $
  で、1よりずっと小さいので、ストークスの抵抗法則が使えます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]
  $ delta approx 5.0 sqrt((1.5 times 10^(-5) times 0.50) / 10) "m" med approx 4.3 times 10^(-3) "m" $
  で、約4~mmです。円柱の後ろ側では、外の流れが遅くなり、圧力が下流に向かって上がります。

  境界層の中の流体は、粘性で運動エネルギーを失っているので、上がっていく圧力に逆らって進みきれず、壁の近くで止まり、逆向きに流れ出します。

  そこで境界層は表面からはがれ、円柱の後ろに渦の多い領域ができます。後ろ側の圧力が前ほどもどらないので、抵抗が生まれます。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out7", [7], kind: [到達テスト], aim: [レイノルズ数から乱流になるかを判断して層流とのちがいを説明し、散逸率とコルモゴロフの長さを見積もり、コルモゴロフの法則を次元解析で導けること。], back: [#box[第10節]ステップ1〜4と#study-ref("read-13")[解説例「扇風機の風の乱れ」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$"Re" med = 0.80 times 0.050 slash (1.0 times 10^(-6)) = 4.0 times 10^4$で、およそ2000よりずっと大きいので、乱流になります。層流では、流体は層をなしてなめらかに流れ、ある点の速度は時間で変わらず、流れに入れたインクは細い線のまま流れます。乱流では、速度が平均のまわりで時間的にも空間的にも不規則にゆらぎ、大きさのちがう渦が入りまじります。インクはすぐに広がり、運動量や熱や物質が、渦によって分子の拡散よりずっと速く混ざります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]
  $ epsilon approx u^3 / L = (0.10)^3 / 0.050 "m²/s³" med = 2.0 times 10^(-2) "W/kg" $
  $ eta_"K" = (nu^3 / epsilon)^(1 slash 4) = ((1.0 times 10^(-6))^3 / (2.0 times 10^(-2)))^(1 slash 4) "m" med approx 8.4 times 10^(-5) "m" $
  で、約0.08~mmです。大きさの比は
  $ L / eta_"K" approx 0.050 / (8.4 times 10^(-5)) approx 6 times 10^2 $
  です。$"Re" med = u L slash nu = 0.10 times 0.050 slash (1.0 times 10^(-6)) = 5.0 times 10^3$の$3 slash 4$~乗も約$6 times 10^2$で、一致します（$epsilon = u^3 slash L$を入れると、$L slash eta_"K" = "Re"^(3 slash 4)$がちょうど成り立ちます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E(k) dif k$が質量あたりのエネルギー（$"m²/s²"$）なので、$E(k)$の次元は$"m³/s²"$です。$epsilon$は$"m²/s³"$、$k$は$"m"^(-1)$です。$E = C epsilon^a k^b$とおくと、時間の次元から$-2 = -3 a$、長さの次元から$3 = 2 a - b$なので、$a = 2 slash 3$、$b = -5 slash 3$で、$E(k) = C epsilon^(2 slash 3) k^(-5 slash 3)$です。慣性小領域の渦は、大きな渦が何段階も分かれてできたもので、かき混ぜ方や容器の形（$L$）を覚えていません。また、粘性の影響が大きくなる$eta_"K"$よりずっと大きいので、$nu$の影響も受けず、上から流れてくるエネルギーを、割合$epsilon$で下へ渡すだけです。だから、$E(k)$を決めるのは$epsilon$と$k$だけです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [ひずみテンソルで変形を読み、フックの法則と弾性率の関係を使い、縦波と横波の速さを導き、つり合いだけでは決まらない力と曲げの硬さを求め、音波の波動方程式と音速、平面波の振幅を求められること。], back: [#box[第11節]ステップ1〜5と#box[第12節]ステップ1〜6、確認問題12.2・12.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　0でない変位の微分は$partial u_x slash partial y = alpha$だけなので、ひずみテンソルは$epsilon_(x y) = epsilon_(y x) = alpha slash 2$で、ほかの成分は0です。回転の部分は$omega_(x y) = (partial u_x slash partial y - partial u_y slash partial x) slash 2 = alpha slash 2$、$omega_(y x) = -alpha slash 2$で、全体を$z$#sym.wj;軸のまわりに角$alpha slash 2$だけ（$alpha > 0$なら時計回りに）回す動きです。体積の変化の割合は$epsilon_(x x) + epsilon_(y y) + epsilon_(z z) = 0$なので、体積は変わりません。フックの法則から、$sigma_(x y) = sigma_(y x) = 2 mu epsilon_(x y) = mu alpha$で、ほかの成分は0です。$alpha$は、はじめ直角だった$x$の向きと$y$の向きの線のなす角の変化（ずれの角）なので、$mu$は、ずれの応力とずれの角の比で、ずらしにくさを表す剛性率です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nu_"P" = lambda slash (2 (lambda + mu))$から$lambda = 2 nu_"P" mu slash (1 - 2 nu_"P")$で、これを$E = mu (3 lambda + 2 mu) slash (lambda + mu)$に入れると$E = 2 mu (1 + nu_"P")$、$K = lambda + 2 mu slash 3 = E slash (3 (1 - 2 nu_"P"))$です。
  $ mu = E / (2 (1 + nu_"P")) approx 2.6 times 10^10 "Pa", quad K = E / (3 (1 - 2 nu_"P")) approx 6.9 times 10^10 "Pa" $
  $ lambda = K - (2 mu) / 3 approx 5.1 times 10^10 "Pa" $
  です。縦波$bold(u) = (f(x - c t), 0, 0)$では
  $ nabla (nabla dot bold(u)) = nabla^2 bold(u) = (f'', 0, 0) $
  なので、$rho c^2 f'' = (lambda + 2 mu) f''$です。横波$bold(u) = (0, f(x - c t), 0)$では$nabla dot bold(u) = 0$、#h(1.2pt)$nabla^2 bold(u) = (0, f'', 0)$なので、$rho c^2 f'' = mu f''$です。
  $ c_"L" = sqrt((lambda + 2 mu) / rho) approx sqrt((5.11 + 5.26) times 10^10 / (2.70 times 10^3)) "m/s" med approx 6.2 "km/s", quad c_"T" = sqrt(mu / rho) approx 3.1 "km/s" $
  ]

  #colbreak()
  #strong[到達テスト8　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　力を加えた点が右へ$delta$だけ動くと、左の部分（長さ$L slash 3$）は$delta$だけのびて張力$T_1 = E A delta slash (L slash 3)$を、右の部分（長さ$2 L slash 3$）は$delta$だけ縮んで圧縮の力$C_2 = E A delta slash (2 L slash 3)$を生みます（$A$は断面積）。力を加えた点のつり合いは$P = T_1 + C_2$なので、$T_1 = 2 C_2$から$T_1 = 2 P slash 3$、$C_2 = P slash 3$です。左の壁は棒を左向きに$2 P slash 3$で引き、右の壁は棒を左向きに$P slash 3$で押します。$I = w h^3 slash 12$から、正方形の棒は$I = h^4 slash 12$、板を厚さの向きに曲げると$I = 2 h times (h slash 2)^3 slash 12 = h^4 slash 48$、幅の向きに曲げると$I = (h slash 2) times (2 h)^3 slash 12 = h^4 slash 3$です。同じ材料なら、曲げの硬さは$1 : 1 slash 4 : 4$で、同じ断面積でも、板は立てて曲げると正方形の棒の4~倍曲げにくくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$rho = rho_0 + rho'$、$p = p_0 + p'$とし、速度$bold(v)$も小さいとして、2#sym.wj;次の項を落とします。連続の式は$partial rho' slash partial t + rho_0 nabla dot bold(v) = 0$、オイラー方程式は$rho_0 partial bold(v) slash partial t = -nabla p'$です。熱の出入りのない変化で$p' = c^2 rho'$（$c^2 = upright(d) p slash upright(d) rho$）なので、連続の式を$t$で微分し、オイラー方程式の発散を入れると
  $ 1 / c^2 (partial^2 p') / (partial t^2) = -rho_0 nabla dot (partial bold(v)) / (partial t) = nabla^2 p' $
  で、波動方程式$partial^2 p' slash partial t^2 = c^2 nabla^2 p'$です。$p prop rho^gamma$から$dif p slash upright(d) rho = gamma p_0 slash rho_0$で
  $ c = sqrt((1.40 times 1.013 times 10^5) / 1.204) "m/s" med approx 343 "m/s" $
  です。強さは$I = P^2 slash (2 rho_0 c)$なので
  $ P = sqrt(2 rho_0 c I) = sqrt(2 times 1.204 times 343 times 1.0 times 10^(-6)) "Pa" med approx 2.9 times 10^(-2) "Pa" $
  で、空気の速度の振幅は$V = P slash (rho_0 c) approx 7.0 times 10^(-5)$~#box[m/s]です。
  ]
]
