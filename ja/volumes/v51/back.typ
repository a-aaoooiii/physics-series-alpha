#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。とくに書いていなければ$ℏ = c = 1$です。
]

#exercise("out1", [1], kind: [到達テスト])[
  場のラグランジアンを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$cal(L) = (1 slash 2) dot(phi)^2 - (1 slash 2) (nabla phi)^2 - (1 slash 2) m^2 phi^2$から、場のオイラー-ラグランジュ方程式でクライン-ゴルドン方程式を導きなさい。],
    [(2)　正準運動量$pi$とハミルトニアン密度$cal(H)$を求め、$cal(H)$が負にならないことを示しなさい。],
    [(3)　一様な複素スカラー場$phi = A ee^(-ii omega t) + B ee^(ii omega t)$（$A$、$B$は実数の定数）の電荷の密度$j^0 = ii (phi^* dot(phi) - phi dot(phi)^*)$を求めなさい。],
    [(4)　#box[第50巻]の密度$rho = (ii slash (2 m)) (phi^* dot(phi) - phi dot(phi)^*)$と$j^0$の関係を書き、負になりうる$rho$を、確率ではなく電荷の密度と読む理由を述べなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  場の基準振動を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　長さ$L$の輪（周期的な境界条件）の実スカラー場を$phi = (1 slash sqrt(L)) sum_k q_k ee^(ii k x)$と書くとき、許される$k$と、各$q_k$がしたがう方程式を求めなさい。],
    [(2)　(1)の場のエネルギーが$H = sum_k (1 slash 2) (abs(dot(q)_k)^2 + omega_k^2 abs(q_k)^2)$になることを示しなさい。],
    [(3)　質量0の場（$omega = abs(bold(k))$）で、体積1.0~#box[m³]の箱の中にある、$ℏ omega$が1.0~eV以下の基準振動の数を求めなさい（$ℏ c = 1.973 times 10^(-7)$~#box[eV·m]）。],
    [(4)　ばねでつないだおもりの列（間隔$a$）の基準振動を、連続な場の基準振動とみなしてよい条件を述べなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  スカラー場の量子化を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$hat(a)_(bold(k)) = (1 slash sqrt(V)) integral ee^(-ii bold(k) dot bold(x)) (sqrt(omega_(bold(k)) slash 2) thin hat(phi) + ii hat(pi) slash sqrt(2 omega_(bold(k)))) dif^3 x$とおきます。同じ時刻の交換関係$[hat(phi)(bold(x)), hat(pi)(bold(y))] = ii delta^3 (bold(x) - bold(y))$、$[hat(phi), hat(phi)] = [hat(pi), hat(pi)] = 0$から、$[hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)')$を導きなさい。],
    [(2)　ハミルトニアンの零点エネルギー$sum omega_(bold(k)) slash 2$が無限大になる理由と、それを差し引いてよい理由を述べなさい。],
    [(3)　質量0の場で、$ℏ c k_"max" = 10$~eVまでの基準振動の零点エネルギーの密度を#box[eV/m³]で求め、$ℏ c k_"max" = 1$~eVのときの何倍かを答えなさい。密度は次の式で、$ℏ c$の値は$1.973 times 10^(-7)$~#box[eV·m]です。
    $ E_0 / V = k_"max"^4 / (16 pi^2) $],
    [(4)　ハイゼンベルク描像で$hat(phi)(bold(x), t)$を書き、$ee^(ii omega_(bold(k)) t)$の項にかかる演算子が、状態に何をするかを述べなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  フォック空間と反粒子を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r$（$bold(k) != bold(l)$）と$(hat(a)_(bold(k))^dagger)^2 |0 chevron.r$の大きさの2#sym.wj;乗を、それぞれ求めなさい。],
    [(2)　$hat(H) = sum omega_(bold(k)) hat(a)_(bold(k))^dagger hat(a)_(bold(k))$、$hat(bold(P)) = sum bold(k) hat(a)_(bold(k))^dagger hat(a)_(bold(k))$について、$hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r$のエネルギーと運動量を求め、場の量子を質量$m$の粒子と読める理由を述べなさい。],
    [(3)　複素スカラー場の状態$hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger hat(b)_(bold(q))^dagger |0 chevron.r$の、エネルギーと電荷を求めなさい。],
    [(4)　#box[第50巻]で問題になった負の振動数の解が、場の量子論ではどう読まれるかを、$pi^+$と$pi^-$を例に説明しなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  光子と自然放出を調べます（#box[第5節]と同じく$epsilon_0 = mu_0 = 1$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　クーロンゲージで、1~つの$bold(k)$について偏りの向きが2~つである理由を説明しなさい。],
    [(2)　光子1~つのエネルギーと運動量を、$ℏ$と$bold(k)$を使ってSIで書きなさい。波長1.0~μmの光子の運動量の大きさを、eV/$c$の単位で求めなさい（$ℏ c = 197.3$~#box[eV·nm]）。],
    [(3)　光子が$n$~個ある基準振動に光を出す速さが$n + 1$に比例する理由を説明しなさい。温度300~Kの熱放射（$k_"B" T = 0.0259$~eV）の中で、$ℏ omega = 10.2$~eVと$ℏ omega = 4.1 times 10^(-6)$~eVのそれぞれについて、誘導放出と自然放出の速さの比$overline(n) = 1 slash (ee^(ℏ omega slash k_"B" T) - 1)$を求めなさい。],
    [(4)　双極子の行列要素の大きさが$e a_0$で、遷移のエネルギーが2.0~eVのとき、自然放出の速さと寿命を求めなさい。数値は次の値を使います。
    $ alpha = 1 / 137.0, quad a_0 = 2.68 times 10^(-4) space "eV"^(-1), quad ℏ = 6.58 times 10^(-16) "eV·s" $],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  フェルミ場を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　${hat(c), hat(c)^dagger} = 1$、$hat(c)^2 = 0$から、$hat(N) = hat(c)^dagger hat(c)$の固有値が0と1だけであることを示しなさい。],
    [(2)　反交換関係から、2~つの電子の状態$hat(b)_1^dagger hat(b)_2^dagger |0 chevron.r$が入れかえで符号を変えることと、2~つの状態の番号が同じなら0になることを示しなさい。],
    [(3)　ディラック場のハミルトニアンが$sum E_p (hat(b)^dagger hat(b) - hat(d) hat(d)^dagger)$のとき、$hat(d)$が交換関係を満たす場合と反交換関係を満たす場合のそれぞれで、真空に$hat(d)^dagger$を2~回かけた状態がどうなるかを述べ、反交換関係を選ぶ理由を説明しなさい。],
    [(4)　運動量0の電子と陽電子の状態のエネルギーと電荷を求めなさい。この対が光子2~つになって消えるとき、光子1~つのエネルギーはいくらですか（$m = 0.511$~MeV）。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  経路積分を調べます（$ℏ$を残します）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　時間$T$を$N$等分し、移る振幅$chevron.l x_b|ee^(-ii hat(H) T slash ℏ)|x_a chevron.r$を、途中の位置についての積分と、短い時間の振幅の積で書きなさい。],
    [(2)　力を受けない粒子の振幅を求め、古典力学の道の作用$S_"cl"$を使って書けることを示しなさい。],
    [(3)　一定の力$F$を受ける粒子（$V = -F x$）で、$S[x_"cl" + y]$の$y$について1#sym.wj;次の項がすべての$y$（$y(0) = y(T) = 0$）で0になることから、$m dot.double(x)_"cl" = F$を導きなさい。],
    [(4)　質量1.0 gの物体が1.0 s動くとき、残る道の幅の目安$Delta y = sqrt(4 ℏ T slash (pi m))$を求め、古典力学がよく成り立つ理由を述べなさい（$ℏ = 1.055 times 10^(-34)$~#box[J·s]）。],
  )
]

#chapter(kind: "back", title: [SI に戻す], lead: [この巻の$ℏ = c = 1$（#box[第5節]では$epsilon_0 = mu_0 = 1$も）の式を、SIの式に直す方法です。])

自然単位系の式をSIに戻すには、各項の単位がそろうように$ℏ$、$c$、$epsilon_0$を補います。目安は次のとおりです。

補ったあと、両辺の単位がそろっているかを確かめると安心です。

#vol-table(
  ([エネルギー、質量、運動量], [$E$、$m c^2$、$p c$（どれもエネルギーの単位にそろえる）。角振動数$omega$はエネルギー$ℏ omega$、波数$k$は運動量$ℏ k$]),
  ([時間、長さ], [$t slash ℏ$、$x slash (ℏ c)$がエネルギーの逆数になる（例：$ee^(-ii omega t)$はそのまま、$omega_(bold(k)) = sqrt(k^2 + m^2)$は$sqrt(c^2 k^2 + m^2 c^4 slash ℏ^2)$）]),
  ([電荷（#box[第5節]）], [$e^2 = 4 pi alpha$は$e^2 slash (4 pi epsilon_0 ℏ c) = alpha$。電場の2#sym.wj;乗$bold(E)^2$は$epsilon_0 bold(E)^2$、磁場の2#sym.wj;乗$bold(B)^2$は$bold(B)^2 slash mu_0$]),
)

この巻の主な式を、SIで書くと次のようになります。

#vol-table(
  ([スカラー場のハミルトニアン], [$hat(H) = sum ℏ omega_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1 slash 2)$、零点エネルギーの密度$ℏ c k_"max"^4 slash (16 pi^2)$（#box[第3節]）]),
  ([1~つの粒子の状態], [エネルギー$sqrt((ℏ c k)^2 + (m c^2)^2)$、運動量$ℏ bold(k)$（#box[第4節]）]),
  ([電場の演算子], [$hat(bold(E)) = sum ii sqrt(ℏ omega_(bold(k)) slash (2 epsilon_0 V)) bold(epsilon)_(bold(k) lambda) (hat(a)_(bold(k) lambda) ee^(ii bold(k) dot bold(x)) - hat(a)_(bold(k) lambda)^dagger ee^(-ii bold(k) dot bold(x)))$（#box[第5節]）]),
  ([光子], [エネルギー$ℏ omega$、運動量$ℏ bold(k)$（大きさ$h slash lambda$）（#box[第5節]）]),
  ([自然放出の速さ], [$A = omega_(i f)^3 abs(bold(d)_(f i))^2 slash (3 pi epsilon_0 ℏ c^3)$（#box[第5節]）]),
  ([ディラック場], [$hat(H) = sum E_p (hat(b)^dagger hat(b) + hat(d)^dagger hat(d))$、$E_p = sqrt((p c)^2 + (m c^2)^2)$（#box[第6節]）]),
)

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([スカラー場のラグランジアン密度], [$cal(L) = (1 slash 2) dot(phi)^2 - (1 slash 2) (nabla phi)^2 - (1 slash 2) m^2 phi^2$。場のオイラー-ラグランジュ方程式からクライン-ゴルドン方程式が出る], [#box[第1節]]),
  ([正準運動量$pi$、ハミルトニアン密度$cal(H)$], [$pi = dot(phi)$、$cal(H) = (1 slash 2) pi^2 + (1 slash 2) (nabla phi)^2 + (1 slash 2) m^2 phi^2 >= 0$], [#box[第1節]]),
  ([保存する流れ$j^0$、$bold(j)$], [複素スカラー場の$j^0 = ii (phi^* dot(phi) - phi dot(phi)^*)$、$bold(j) = -ii (phi^* nabla phi - phi nabla phi^*)$。$j^0$は電荷の密度で、負にもなる], [#box[第1節]]),
  ([場の基準振動], [箱の中の場を平面波の成分に分けたもの。各成分は角振動数$omega_(bold(k)) = sqrt(k^2 + m^2)$の調和振動子], [#box[第2節]]),
  ([複素振幅$alpha_(bold(k))$], [基準振動の振幅。場のエネルギーは$sum omega_(bold(k)) abs(alpha_(bold(k)))^2$], [#box[第2節]]),
  ([場の量子化], [場$phi$と正準運動量$pi$を演算子とし、同じ時刻で$[hat(phi)(bold(x)), hat(pi)(bold(y))] = ii delta^3 (bold(x) - bold(y))$を課すこと], [#box[第3節]]),
  ([生成消滅演算子$hat(a)_(bold(k))^dagger$、$hat(a)_(bold(k))$], [複素振幅を置きかえた演算子。$[hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)')$。基準振動$bold(k)$の量子を1~つ作る、消す], [#box[第3節]]),
  ([真空$|0 chevron.r$], [すべての$bold(k)$で$hat(a)_(bold(k)) |0 chevron.r = 0$となる状態。零点エネルギーを差し引いたエネルギーは0], [#box[第4節]]),
  ([フォック空間], [真空と、それに生成演算子をかけた、粒子の数がいくつでもよい状態と、その重ね合わせ全体], [#box[第4節]]),
  ([第二量子化], [場を演算子にして、粒子の数が変わる状態を生成消滅演算子で扱う方法], [#box[第4節]]),
  ([反粒子の演算子$hat(b)_(bold(k))^dagger$], [複素スカラー場の$ee^(-ii bold(k) dot bold(x))$の項につく生成演算子。電荷が逆で質量が同じ粒子を作る], [#box[第4節]]),
  ([電磁場の量子化、光子], [クーロンゲージの基準振動を生成消滅演算子で書くこと。その量子が光子で、エネルギー$abs(bold(k))$#h(1.2pt)、運動量$bold(k)$、偏りは2~つ], [#box[第5節]]),
  ([偏りの向き$bold(epsilon)_(bold(k) lambda)$], [$bold(k)$に垂直な、たがいに垂直な2~つの単位ベクトル（$lambda = 1, 2$）], [#box[第5節]]),
  ([自然放出の速さ$A$], [$A = omega_(i f)^3 abs(bold(d)_(f i))^2 slash (3 pi)$（$epsilon_0 = 1$）。真空の電場のゆらぎから出る], [#box[第5節]]),
  ([反交換関係], [${hat(c)_i, hat(c)_j^dagger} = delta_(i j)$、${hat(c)_i, hat(c)_j} = 0$。1~つの状態の粒子は0か1~個で、状態は入れかえで反対称], [#box[第6節]]),
  ([電子と陽電子の演算子$hat(b)^dagger$、$hat(d)^dagger$], [ディラック場の展開で、$hat(b)$は正のエネルギーの解$u$の項に、$hat(d)^dagger$は負のエネルギーの解$v = C u^*$（$u$の荷電共役）の項につく。$hat(b)^dagger$が電子を、$hat(d)^dagger$が陽電子を作る], [#box[第6節]]),
  ([移る振幅$K$], [$K(x_b, x_a; T) = chevron.l x_b|ee^(-ii hat(H) T slash ℏ)|x_a chevron.r$。時刻0に$x_a$にいた粒子が、時刻$T$に$x_b$に見つかる振幅], [#box[第7節]]),
  ([経路積分], [端を止めたすべての道について、作用で決まる位相$ee^(ii S slash ℏ)$を足し合わせて振幅を作ること。$K = integral cal(D) x thin ee^(ii S[x] slash ℏ)$（$cal(D) x$は、途中の位置の積分と係数をまとめた記号）], [#box[第7節]]),
)
