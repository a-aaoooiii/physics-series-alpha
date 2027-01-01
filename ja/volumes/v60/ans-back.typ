#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [ボルツマン分布とポアソン方程式からデバイ遮蔽を導き、デバイの長さとデバイ球の中の粒子の数でプラズマの条件を判断し、温度と密度による変わり方を求められること。], back: [#box[第1節]ステップ1〜3・5・6と確認問題1.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子の数の密度は、ボルツマン分布から$n_e = n_0 ee^(e phi slash (k_"B" T))$です。原点のほかでは、ポアソン方程式は
  $ nabla^2 phi = -e / epsilon_0 (n_0 - n_e) $
  で、$e phi << k_"B" T$として1#sym.wj;次まで書くと、#h(1.2pt)$nabla^2 phi = phi slash lambda_"D"^2$（$lambda_"D"^2 = epsilon_0 k_"B" T slash (n_0 e^2)$）です。球対称では$u = r phi$とおくと$u'' = u slash lambda_"D"^2$で、遠くで0になる解は$u = A ee^(-r slash lambda_"D")$です。

  原点の近くで$Q slash (4 pi epsilon_0 r)$に近づくことから$A = Q slash (4 pi epsilon_0)$で、求める形になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　デバイの長さと、デバイ球の中の電子の数は
  $ lambda_"D" approx 69 sqrt((1.0 times 10^5) / (5.0 times 10^6)) "m" med approx 9.8 "m", quad N_"D" = 4 / 3 pi times 5.0 times 10^6 times 9.8^3 approx 2 times 10^10 $
  です。太陽風の大きさ（地球と太陽の距離ほど）は$lambda_"D"$よりけたちがいに大きく、$N_"D"$も1よりずっと大きいので、プラズマとしてふるまいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda_"D" prop sqrt(T slash n_0)$なので$sqrt(2 slash 8) = 1 slash 2$~倍です。$N_"D" prop n_0 lambda_"D"^3$なので$8 times (1 slash 2)^3 = 1$~倍です。
  ]
]

#pagebreak(weak:true)
#set text(size:11.7pt)
#set par(leading:1.35em)
#answer("out2", [2], kind: [到達テスト], aim: [ガウスの法則からプラズマ角振動数を、運動方程式から電磁波の分散関係を導き、電波がプラズマを通れるかを判断して、群速度を求められること。], back: [#box[第2節]ステップ1・2・4と#box[第3節]ステップ1〜5、確認問題3.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子とイオンの数の密度$n_0$の板の電子を$xi$だけずらすと、両端に面密度$plus.minus e n_0 xi$の層ができ、あいだの電場は2~つの面の電場が重なって$E = e n_0 xi slash epsilon_0$です。電子の運動方程式は$m_e dot.double(xi) = -e E = -(n_0 e^2 slash epsilon_0) xi$で、角振動数$sqrt(n_0 e^2 slash (epsilon_0 m_e))$の単振動です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電子の運動方程式$m_e dot.double(x) = -e E ee^(-ii omega t)$の振動する解は$x = e E ee^(-ii omega t) slash (m_e omega^2)$です。分極は$P = -n_0 e x$なので、誘電率は$epsilon_"r" = 1 + P slash (epsilon_0 E ee^(-ii omega t)) = 1 - omega_"p"^2 slash omega^2$です。$k = sqrt(epsilon_"r") omega slash c$から$c^2 k^2 = omega^2 - omega_"p"^2$、つまり$omega^2 = omega_"p"^2 + c^2 k^2$で、$omega < omega_"p"$では$k^2 < 0$となり進めません。太陽風では$f_"p" approx 8.98 sqrt(5.0 times 10^6) "Hz" med approx 2.0 times 10^4$~Hz（約20~kHz）です。10~kHzはこれより低いので、太陽風の中を伝わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$f_"p" approx 8.98 sqrt(2.0 times 10^12)$~Hz $approx 1.27 times 10^7$~Hz（約12.7~MHz）です。20~MHzはこれより高いので通りぬけ、群速度は光速の$sqrt(1 - (f_"p" slash f)^2) = sqrt(1 - (12.7 slash 20)^2) approx 0.77$~倍です。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out3", [3], kind: [到達テスト], aim: [E×Bドリフトと重力によるドリフトのちがいを説明し、磁気モーメントが断熱不変量になることを示し、磁気ミラーではね返る条件とロスコーンを求められること。], back: [#box[第4節]ステップ2〜7と確認問題4.2・4.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v_"E" = E slash B = 1.0 times 10^(-3) slash (1.0 times 10^(-7))$~#box[m/s] $= 1.0 times 10^4$~#box[m/s]です。$bold(v)_"E"$で動く座標系では電場が消えることから、速度は電荷にも質量にもよりません。電子は電場の力の向きも、回る向きもイオンと逆なので、2~つの逆が打ち消し合い、同じ向きに流れます。一様な力$bold(F)$では、$q bold(E)$を$bold(F)$にかえて$bold(v)_"F" = bold(F) times bold(B) slash (q B^2)$です。重力のように$q$によらない力では、向きが$q$の符号で逆になり、イオンと電子が逆向きに動くので、電流が流れます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　回る円を通る磁束$pi r^2 B$が変わると、円に沿って起電力$pi r^2 dif B slash upright(d) t$が生まれ、1~回まわるごとに粒子は仕事$abs(q) pi r^2 dif B slash upright(d) t$を受けます。1~回の時間$2 pi m slash (abs(q) B)$でわり、$r^2 = 2 m W_perp slash (q^2 B^2)$を入れると
  $ (dif W_perp) / (dif t) = (q^2 B r^2) / (2 m) (dif B) / (dif t) = W_perp / B (dif B) / (dif t) $
  です。よって$dif (W_perp slash B) slash upright(d) t = 0$で、$mu$は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sin^2 theta = B_0 slash B$のところではね返るので、$B = B_0 slash sin^2 60 degree = 4 B_0 slash 3 approx 1.3 B_0$です。ミラー比が100のときは、ロスコーンのふちで$sin theta = 1 slash 10$なので、ロスコーンの角は約$5.7 degree$です。逃げる割合は
  $ 1 - cos theta = 1 - sqrt(0.99) approx 0.005 $
  で、約0.5%です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [誘導方程式を導いて磁束の凍結を説明し、磁気圧と$beta$、アルヴェン速度を見積もり、アルヴェン波を弦の波とくらべて説明できること。], back: [#box[第5節]ステップ2〜6と#study-ref("read-5")[解説例「太陽のコロナのアルヴェン速度」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~つめと2~つめの式から、電場は
  $ bold(E) = (nabla times bold(B)) / (mu_0 sigma) - bold(v) times bold(B) $
  です。3~つめに入れ、ベクトルの公式と$nabla dot bold(B) = 0$から$nabla times (nabla times bold(B)) = -nabla^2 bold(B)$を使うと
  $ (partial bold(B)) / (partial t) = nabla times (bold(v) times bold(B)) + 1 / (mu_0 sigma) nabla^2 bold(B) $
  です。$sigma -> infinity$の極限でも電流密度が有限なら、$bold(E) + bold(v) times bold(B) = bold(0)$です。流体とともに動く閉曲線を通る磁束の変化率には、ファラデーの法則による項と曲線の運動による項があります。和は$-integral.cont thin (bold(E) + bold(v) times bold(B)) dot dif bold(r) = 0$となり、磁束は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$p_B = 0.30^2 slash (2 times 4 pi times 10^(-7))$~Pa $approx 3.6 times 10^4$~Pa、$beta approx 1.0 times 10^4 slash (3.6 times 10^4) approx 0.28$です。$beta < 1$で、黒点の中では磁気圧がガスの圧力より大きく、磁場がガスの運動を押さえます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$rho_0 = 1.0 times 10^6 times 1.673 times 10^(-27) space "kg/m"^3$なので
  $ v_"A" = (1.0 times 10^(-7)) / sqrt(4 pi times 10^(-7) times 1.673 times 10^(-21)) "m/s" med approx 2.2 times 10^6 "m/s" $
  です。ローレンツ力は磁気圧$B^2 slash (2 mu_0)$の勾配と、曲がった磁力線を引きもどす張力に分かれ、磁力線は単位面積あたり$B_0^2 slash mu_0$の張力をもつ糸のようにふるまいます。

  磁束の凍結で流体が磁力線にはりつき、単位体積あたり$rho_0$の質量を与えるので、張力と質量の比の平方根の速さ$sqrt(B_0^2 slash (mu_0 rho_0))$で、弦の波のように伝わります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [相空間の連続の式からブラソフ方程式を導き、エネルギーだけの関数が定常な解になることを示し、分散関係から冷たいプラズマの振動と熱運動の補正を求められること。], back: [#box[第6節]ステップ2〜5・7・8と確認問題6.1・6.4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　粒子は相空間を速度$(bold(v), bold(a))$で流れ、数が保存されるので
  $ (partial f) / (partial t) + nabla_(bold(r)) dot (f bold(v)) + nabla_(bold(v)) dot (f bold(a)) = 0 $
  です。展開すると、$f (nabla_(bold(r)) dot bold(v) + nabla_(bold(v)) dot bold(a))$の項が出ます。$bold(v)$は位置とは別の変数なので$nabla_(bold(r)) dot bold(v) = 0$、$(bold(v) times bold(B))_x = v_y B_z - v_z B_y$は$v_x$をふくまない（ほかの成分も同じ）ので$nabla_(bold(v)) dot bold(a) = 0$です。残りが
  $ (partial f) / (partial t) + bold(v) dot nabla_(bold(r)) f + q / m (bold(E) + bold(v) times bold(B)) dot nabla_(bold(v)) f = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$epsilon = m v^2 slash 2 + q phi$とします。$f = h(epsilon)$を位置と速度でそれぞれ微分すると、$nabla_(bold(r)) f = h' q nabla phi$と$nabla_(bold(v)) f = h' m bold(v)$を得ます。したがって
  $ bold(v) dot nabla_(bold(r)) f - q / m nabla phi dot nabla_(bold(v)) f = h' (q bold(v) dot nabla phi - q nabla phi dot bold(v)) = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$u = omega slash k$とおくと、部分積分で
  $ integral (F'_0 (v)) / (v - u) dif v = integral (F_0 (v)) / (v - u)^2 dif v $
  です。止まっている電子では、積分は$1 slash u^2$なので、分散関係は$1 = omega_"p"^2 slash omega^2$で、$omega = omega_"p"$です。位相速度が速い場合は
  $ 1 / (v - u)^2 approx 1 / u^2 (1 + (2 v) / u + (3 v^2) / u^2) $
  と展開し、$chevron.l v chevron.r = 0$、$chevron.l v^2 chevron.r = k_"B" T slash m$を使うと、$omega^2 approx omega_"p"^2 + 3 k^2 k_"B" T slash m$です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [因果律から積分路を選んで極を避ける半円に沿って積分し、ランダウ減衰を見積もり、共鳴する電子と波の間のエネルギーの移動を説明できますか。], back: [#box[第7節]ステップ1〜6と#study-ref("read-6")[解説例「何回振動すると弱まるか」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u = omega slash k$とし、極の下をまわる半円を$v = u + epsilon ee^(ii theta)$と書きます。$theta$は$pi$から$2 pi$まで増えます。$dif v = ii epsilon ee^(ii theta) dif theta$なので、$epsilon -> 0$で半円上の積分は$integral_pi^(2 pi) ii F'_0 (u) dif theta = ii pi F'_0 (u)$に近づきます。実軸上の残りの部分は主値積分になります。因果律により応答は$op("Im") omega > 0$で正則で、このとき極は実軸の上にあります。解析接続の際も極が積分路の上に残るように、極の下をまわります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega_"r" slash omega_"p" = sqrt(1 + 3 times 0.1225) approx 1.17$です。
  $ abs(gamma) / omega_"p" approx sqrt(pi / 8) 1 / 0.0429 exp(-4.08 - 1.50) approx 14.6 times 3.8 times 10^(-3) approx 0.055 $
  です（ステップ5の近似式の値です）。振動の回数は$1.17 slash (2 pi times 0.055) approx 3.4$で、3~回ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　位相速度に近い速さの電子は、波の山と谷のあいだに長くとどまり、少し遅い電子は速められ（波からエネルギーをもらい）、少し速い電子は遅くされます（波にエネルギーをわたします）。マクスウェル分布のすそでは傾きが負で、遅い電子のほうが多いので、波のエネルギーが電子に移り、波は弱まります。位相速度の近くで分布の傾きが正なら、逆に電子から波へエネルギーが移り、波は強まります（不安定になります）。
  ]
]
