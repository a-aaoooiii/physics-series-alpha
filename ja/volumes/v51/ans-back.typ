#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [ラグランジアン密度からクライン-ゴルドン方程式と負にならないエネルギーを導き、複素スカラー場の電荷の密度を求めて、#box[第50巻]の密度の読みかえを説明できること。], back: [#box[第1節]ステップ2・3の場の方程式とエネルギー、#study-ref("read-1")[解説例「一様な複素スカラー場の電荷」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$partial cal(L) slash partial dot(phi) = dot(phi)$、#h(1.2pt)$partial cal(L) slash partial (partial_i phi) = -partial_i phi$、#h(1.2pt)$partial cal(L) slash partial phi = -m^2 phi$なので、場のオイラー-ラグランジュ方程式は
  $ partial_t dot(phi) - nabla^2 phi + m^2 phi = 0, quad "つまり" quad (nabla^2 - partial_t^2 - m^2) phi = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$pi = partial cal(L) slash partial dot(phi) = dot(phi)$で
  $ cal(H) = pi dot(phi) - cal(L) = 1 / 2 pi^2 + 1 / 2 (nabla phi)^2 + 1 / 2 m^2 phi^2 $
  です。3~つの項はどれも実数の2#sym.wj;乗に正の係数をかけたものなので、$cal(H) >= 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$phi^* = A ee^(ii omega t) + B ee^(-ii omega t)$、$dot(phi) = -ii omega A ee^(-ii omega t) + ii omega B ee^(ii omega t)$から
  $ phi^* dot(phi) = -ii omega A^2 + ii omega B^2 + ii omega A B (ee^(2 ii omega t) - ee^(-2 ii omega t)) $
  です。$phi dot(phi)^*$はその複素共役で、$ee^(plus.minus 2 ii omega t)$の項は差をとると打ち消し合うので
  $ j^0 = ii (phi^* dot(phi) - phi dot(phi)^*) = ii (-2 ii omega A^2 + 2 ii omega B^2) = 2 omega (A^2 - B^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$rho = j^0 slash (2 m)$です。1~つの粒子の確率の密度なら負になってはいけませんが、(3)で$B > A$のように$ee^(ii omega t)$の成分のほうが大きいと負になります。場の量子論では、$ee^(-ii omega t)$の成分は電荷$+1$の粒子、$ee^(ii omega t)$の成分は電荷$-1$の反粒子になるので、$j^0$は電荷の密度で、負になっても矛盾しません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [輪の上の場を基準振動に分けて、各成分の振動子の方程式とエネルギーを導き、基準振動の数を見積もり、連続の極限の条件を言えること。], back: [#box[第2節]ステップ1〜3の直交性とエネルギー、ステップ6の連続極限、#study-ref("read-2")[解説例「箱の中の基準振動の数」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$phi(x + L) = phi(x)$から$ee^(ii k L) = 1$なので、$k = 2 pi n slash L$（$n$は整数）です。クライン-ゴルドン方程式に入れて、$ee^(ii k x)$の係数をくらべると
  $ dot.double(q)_k + (k^2 + m^2) q_k = 0 $
  で、各$q_k$は角振動数$omega_k = sqrt(k^2 + m^2)$の振動子です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$phi$は実数なので$dot(phi)^2 = dot(phi)^* dot(phi)$で、直交性$integral_0^L ee^(ii (k' - k) x) dif x = L delta_(k k')$から
  $ integral_0^L dot(phi)^2 dif x = 1 / L sum_(k, k') dot(q)_k^* dot(q)_(k') integral_0^L ee^(ii (k' - k) x) dif x = sum_k abs(dot(q)_k)^2 $
  です。#h(1.2pt)$partial_x phi$は$q_k$に$ii k$をかけたものなので、同じように
  $ integral_0^L (partial_x phi)^2 dif x = sum_k k^2 abs(q_k)^2, quad integral_0^L m^2 phi^2 dif x = m^2 sum_k abs(q_k)^2 $
  です。$k^2 + m^2 = omega_k^2$なので、エネルギーは$H = sum_k (1 slash 2) (abs(dot(q)_k)^2 + omega_k^2 abs(q_k)^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R = 1.0 "eV" slash (ℏ c) = 5.07 times 10^6 space "m"^(-1)$で、半径$R$の球の中の格子点の数は
  $ N = V (4 pi R^3 slash 3) / (2 pi)^3 = (V R^3) / (6 pi^2) = (1.0 times (5.07 times 10^6)^3) / 59.2 approx 2.2 times 10^18 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　おもりの列の分散関係$omega^2 = omega_0^2 + (4 K slash M) sin^2 (k a slash 2)$は、$k a << 1$で$omega_0^2 + (K a^2 slash M) k^2$になり、連続な場の分散関係と同じ形です。したがって、波長がおもりの間隔よりずっと長い基準振動（$k a << 1$）なら、連続な場とみなせます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [場の交換関係から生成消滅演算子の交換関係を導き、零点エネルギーの扱いと、その大きさの見積もり、場の演算子の時間発展を説明できること。], back: [#box[第3節]ステップ2〜5の交換関係と時間発展、#study-ref("read-3")[解説例「零点エネルギーの密度の見積もり」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(k)'$の角振動数を$omega'$と書くと、エルミート共役は
  $ hat(a)_(bold(k)')^dagger = 1 / sqrt(V) integral ee^(ii bold(k)' dot bold(y)) (sqrt(omega' / 2) thin hat(phi)(bold(y)) - (ii hat(pi)(bold(y))) / sqrt(2 omega')) dif^3 y $
  です。交換子のうち0でないのは$[hat(phi), hat(pi)]$と$[hat(pi), hat(phi)]$の2~つで
  $ [hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = 1 / V integral.double ee^(-ii bold(k) dot bold(x) + ii bold(k)' dot bold(y)) (sqrt(omega / 2) (-ii) / sqrt(2 omega') [hat(phi)(bold(x)), hat(pi)(bold(y))] + ii / sqrt(2 omega) sqrt(omega' / 2) [hat(pi)(bold(x)), hat(phi)(bold(y))]) dif^3 x dif^3 y $
  です。2~つの交換子は$ii delta^3$と$-ii delta^3$なので、かっこの中は$(1 slash 2) (sqrt(omega slash omega') + sqrt(omega' slash omega)) delta^3 (bold(x) - bold(y))$で、$bold(y)$で積分すると
  $ [hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = 1 / 2 (sqrt(omega / omega') + sqrt(omega' / omega)) 1 / V integral ee^(-ii (bold(k) - bold(k)') dot bold(x)) dif^3 x = delta_(bold(k) bold(k)') $
  です（$bold(k) = bold(k)'$のとき、かっこは$1 + 1$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　基準振動は無限に多く、それぞれが正の$omega_(bold(k)) slash 2$をもち、$omega_(bold(k))$は$k$とともに大きくなるので、和は無限大です。測れるのはエネルギーの差だけなので、定数を差し引いても、測れる量は変わりません（生成演算子を消滅演算子の左に並べることにあたります）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~eVのときは$E_0 slash V = (1 "eV")^4 slash (16 pi^2 (ℏ c)^3) approx 8.2 times 10^17$~#box[eV/m³]です。$k_"max"$の4#sym.wj;乗に比例するので、10~eVではその$10^4$~倍の$8.2 times 10^21$~#box[eV/m³]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$hat(a)_(bold(k)) (t) = hat(a)_(bold(k)) ee^(-ii omega_(bold(k)) t)$から
  $ hat(phi)(bold(x), t) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k)) ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) + hat(a)_(bold(k))^dagger ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))) $
  です。$ee^(ii omega_(bold(k)) t)$の項には$hat(a)_(bold(k))^dagger$がかかり、状態のエネルギーを$omega_(bold(k))$上げます（基準振動$bold(k)$の量子を1~つ作ります）。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [フォック空間の状態の大きさ・エネルギー・運動量・電荷を求め、場の量子が粒子であることと、負の振動数の解の読みかえを説明できること。], back: [#box[第4節]ステップ4〜7の規格化と電荷、#study-ref("read-4")[解説例「π中間子の対の状態」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(a)_(bold(k)) hat(a)_(bold(k))^dagger = 1 + hat(a)_(bold(k))^dagger hat(a)_(bold(k))$と、$bold(k) != bold(l)$なら$hat(a)_(bold(k)) hat(a)_(bold(l))^dagger = hat(a)_(bold(l))^dagger hat(a)_(bold(k))$から
  $ chevron.l 0|hat(a)_(bold(l)) hat(a)_(bold(k)) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger|0 chevron.r = chevron.l 0|hat(a)_(bold(l)) hat(a)_(bold(l))^dagger|0 chevron.r + chevron.l 0|hat(a)_(bold(l)) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger hat(a)_(bold(k))|0 chevron.r = 1 $
  です。右辺の第2項では、右端の消滅演算子が真空に作用するため、結果は0です。

  次に、同じモードを2~回励起します。$(hat(a)_(bold(k))^dagger)^2 |0 chevron.r$では、同じ関係を2~回使うと$hat(a)_(bold(k)) (hat(a)_(bold(k))^dagger)^2 |0 chevron.r = 2 hat(a)_(bold(k))^dagger |0 chevron.r$なので、大きさの2#sym.wj;乗は$2 chevron.l 0|hat(a)_(bold(k)) hat(a)_(bold(k))^dagger|0 chevron.r = 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$[hat(H), hat(a)_(bold(k))^dagger] = omega_(bold(k)) hat(a)_(bold(k))^dagger$、$[hat(bold(P)), hat(a)_(bold(k))^dagger] = bold(k) hat(a)_(bold(k))^dagger$と、真空のエネルギーと運動量が0であることから、エネルギーは$omega_(bold(k)) + omega_(bold(l))$、運動量は$bold(k) + bold(l)$です。量子1~つが運動量$bold(k)$とエネルギー$sqrt(bold(k)^2 + m^2)$を運ぶので、質量$m$の粒子1~つのエネルギーと運動量の関係そのものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギーは$omega_(bold(k)) + omega_(bold(l)) + omega_(bold(q))$、電荷は$hat(Q) = sum (hat(a)^dagger hat(a) - hat(b)^dagger hat(b))$から$1 + 1 - 1 = +1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　複素スカラー場では、負の振動数の項$ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))$に、反粒子の生成演算子$hat(b)_(bold(k))^dagger$がかかります。$pi^+$を$hat(a)^dagger$が、$pi^-$を$hat(b)^dagger$が作るとすると、どちらもエネルギー$omega_(bold(k)) > 0$で、電荷が$+1$と$-1$です。負のエネルギーの状態はなく、負の振動数の解は、正のエネルギーの反粒子を作る部分として読まれます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [光子の偏りの数とエネルギー・運動量を説明し、行列要素から誘導放出と自然放出の比を求め、自然放出の速さと寿命を計算できること。], back: [#box[第5節]ステップ1・3〜5の偏光と放出、#box[第45巻]#sym.wj;#box[第2節]のボース分布])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　クーロンゲージ$nabla dot bold(A) = 0$から、平面波の偏りの向きは$bold(k) dot bold(epsilon) = 0$を満たします。$bold(k)$に垂直な向きは平面をなし、たがいに垂直な2~つの向きの重ね合わせで書けるので、偏りは2~つです（ガウスの法則$nabla dot bold(E) = 0$のため、$bold(k)$の向きの縦波はありません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　エネルギーは$ℏ omega = ℏ c abs(bold(k))$、運動量は$ℏ bold(k)$です。波長1.0~μmでは
  $ abs(bold(p)) c = (2 pi ℏ c) / lambda = (2 pi times 197.3 "eV·nm") / (1000 "nm") approx 1.24 "eV" $
  なので、運動量は1.24~eV/$c$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l n + 1|hat(a)^dagger|n chevron.r = sqrt(n + 1)$なので、光を出す振幅は$sqrt(n + 1)$に、速さはその2#sym.wj;乗の$n + 1$に比例します。$n$が誘導放出、1が自然放出です。$ℏ omega = 10.2$~eVでは$ℏ omega slash k_"B" T approx 394$で、$overline(n) approx ee^(-394) approx 10^(-171)$となり、誘導放出は自然放出に比べて無視できます。$ℏ omega = 4.1 times 10^(-6)$~eV（約1~GHz）では$ℏ omega slash k_"B" T approx 1.6 times 10^(-4)$で、$overline(n) approx k_"B" T slash (ℏ omega) approx 6.3 times 10^3$となり、誘導放出のほうがずっと速くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$abs(bold(d))^2 = e^2 a_0^2 = 4 pi alpha a_0^2$なので、$A = omega^3 abs(bold(d))^2 slash (3 pi) = (4 slash 3) alpha omega^3 a_0^2$です。
  $ A = 4 / 3 times 1 / 137.0 times (2.0 "eV")^3 times (2.68 times 10^(-4) space "eV"^(-1))^2 approx 5.6 times 10^(-9) "eV" $
  で、$ℏ$で割って$A approx 8.5 times 10^6 space "s"^(-1)$、寿命は$1 slash A approx 1.2 times 10^(-7)$~s（0.12~μs）です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [反交換関係から排他原理と反対称性を導き、ディラック場を反交換関係で量子化する理由を説明し、電子と陽電子の対のエネルギーを求められること。], back: [#box[第6節]ステップ1・2の排他原理、ステップ4〜6のエネルギーと電荷])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(c) hat(c)^dagger = 1 - hat(c)^dagger hat(c)$と$hat(c)^2 = 0$から
  $ hat(N)^2 = hat(c)^dagger (hat(c) hat(c)^dagger) hat(c) = hat(c)^dagger hat(c) - (hat(c)^dagger)^2 hat(c)^2 = hat(N) $
  です。固有値$n$は$n^2 = n$を満たすので、0か1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　${hat(b)_1^dagger, hat(b)_2^dagger} = 0$から$hat(b)_1^dagger hat(b)_2^dagger |0 chevron.r = -hat(b)_2^dagger hat(b)_1^dagger |0 chevron.r$で、入れかえで符号が変わります。番号が同じなら、${hat(b)_1^dagger, hat(b)_1^dagger} = 2 (hat(b)_1^dagger)^2 = 0$なので、状態は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　交換関係なら$-hat(d) hat(d)^dagger = -hat(d)^dagger hat(d) - 1$で、$hat(d)^dagger$を1~回かけるたびにエネルギーが$E_p$下がります。$(hat(d)^dagger)^2 |0 chevron.r$は真空より$2 E_p$低く、何回でもかけられるので、エネルギーに下限がありません。反交換関係なら$(hat(d)^dagger)^2 = 0$で、その状態は0です。#h(1.2pt)$-hat(d) hat(d)^dagger = hat(d)^dagger hat(d) - 1$から、定数を除いて$hat(d)^dagger$はエネルギーを$E_p$上げるだけで、下限があります。安定な真空があるためには、反交換関係を選ぶしかありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　エネルギーは$2 m = 1.022$~MeV、電荷は$-e + e = 0$です。全運動量が0なので、2~つの光子は逆向きに同じ大きさの運動量をもち、エネルギーも等しく、1~つ0.511~MeVです。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [時間を刻んで経路積分を組み立て、力を受けない粒子の振幅を古典力学の作用で書き、作用の停留から運動方程式を導いて、道の幅を見積もれること。], back: [#box[第7節]ステップ2〜6の時間分割と停留条件、#study-ref("read-7")[解説例「道の幅の見積もり」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$epsilon = T slash N$、$x_0 = x_a$、$x_N = x_b$として
  $ chevron.l x_b|ee^(-ii hat(H) T slash ℏ)|x_a chevron.r = integral dif x_1 dots dif x_(N - 1) product_(j = 0)^(N - 1) chevron.l x_(j + 1)|ee^(-ii hat(H) epsilon slash ℏ)|x_j chevron.r $
  で、$epsilon$が小さいとき、短い時間の振幅は次の形です。
  $ chevron.l x_(j + 1)|ee^(-ii hat(H) epsilon slash ℏ)|x_j chevron.r approx sqrt(m / (2 pi ii ℏ epsilon)) exp((ii epsilon) / ℏ (m / 2 ((x_(j + 1) - x_j) / epsilon)^2 - V(x_j))) $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$|p chevron.r$をはさんでガウス積分すると
  $ K = integral (dif p) / (2 pi ℏ) ee^(ii p (x_b - x_a) slash ℏ - ii p^2 T slash (2 m ℏ)) = sqrt(m / (2 pi ii ℏ T)) exp((ii m (x_b - x_a)^2) / (2 ℏ T)) $
  です。古典力学の道は等速直線運動で、作用は$S_"cl" = m (x_b - x_a)^2 slash (2 T)$なので
  $ K = sqrt(m / (2 pi ii ℏ T)) ee^(ii S_"cl" slash ℏ) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$S[x] = integral_0^T ((m slash 2) dot(x)^2 + F x) dif t$です。$x = x_"cl" + y$を入れたときの$y$について1#sym.wj;次の項は、部分積分と$y(0) = y(T) = 0$から
  $ integral_0^T (m dot(x)_"cl" dot(y) + F y) dif t = [m dot(x)_"cl" y]_0^T + integral_0^T (F - m dot.double(x)_"cl") y dif t = integral_0^T (F - m dot.double(x)_"cl") y dif t $
  です。これがすべての$y$で0になるには、$m dot.double(x)_"cl" = F$でなければなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$Delta y = sqrt(4 times 1.055 times 10^(-34) times 1.0 slash (pi times 1.0 times 10^(-3))) "m" approx 3.7 times 10^(-16)$~mです。陽子の大きさ（約$10^(-15)$~m）よりも小さく、物体の大きさや測れる精度にくらべて無視できるので、物体は古典力学の道を通るように見えます。
  ]
]
