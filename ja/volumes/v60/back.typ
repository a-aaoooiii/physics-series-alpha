#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  数値の計算には関数電卓を使えます。数値は、この巻の地図の「この巻の単位」の値を使ってかまいません。
]

#exercise("out1", [1], kind: [到達テスト])[
  地球の近くの太陽風（電子の数の密度$5.0 times 10^6 space "m"^(-3)$、温度$1.0 times 10^5$~K）を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　電子がボルツマン分布に従い、イオンが動かないとして、プラズマの中の点電荷$Q$のポテンシャルが$phi = (Q slash (4 pi epsilon_0 r)) ee^(-r slash lambda_"D")$となることを、ポアソン方程式を1#sym.wj;次まで書いて導きなさい。],
    [(2)　太陽風のデバイの長さと、デバイ球の中の電子の数$N_"D"$を求め、太陽風がプラズマとしてふるまうか答えなさい。],
    [(3)　電子の温度が2~倍、数の密度が8~倍になると、$lambda_"D"$と$N_"D"$はそれぞれ何倍になりますか。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  プラズマ振動と電磁波を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　電子とイオンの数の密度が$n_0$の板の形のプラズマで、電子の層だけをずらしたときの電場をガウスの法則で求め、プラズマ角振動数$omega_"p" = sqrt(n_0 e^2 slash (epsilon_0 m_e))$を導きなさい。],
    [(2)　衝突のないプラズマで、角振動数$omega$の電場を受ける電子の運動方程式から、誘電率$1 - omega_"p"^2 slash omega^2$と、電磁波の分散関係$omega^2 = omega_"p"^2 + c^2 k^2$を導きなさい。また、問題1の太陽風のプラズマ振動数を求め、振動数10~kHzの電波が伝わるか答えなさい。],
    [(3)　電離層の電子の数の密度が、いちばん大きいところで$2.0 times 10^12 space "m"^(-3)$です。振動数20~MHzの電波を真上に向けると、電離層を通りぬけますか。通りぬけるなら、そのいちばん密度の大きいところでの群速度は光速の何倍ですか。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  地球のまわりの宇宙空間の、荷電粒子の運動を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　磁場$1.0 times 10^(-7)$~Tに垂直な電場1.0~#box[mV/m]があります。E×Bドリフトの速さを求め、イオンと電子が同じ向きに流れる理由を説明しなさい。また、重力のように電荷によらない力$bold(F)$のドリフトの速度を求め、電流が流れる理由を説明しなさい。],
    [(2)　回る粒子の磁気モーメント$mu = W_perp slash B$が、磁場をゆっくり変えても変わらないことを、ファラデーの法則から示しなさい。],
    [(3)　赤道の上（磁場$B_0$）でピッチ角$60 degree$の粒子は、磁場がいくらのところではね返されますか。また、ミラー比が100のとき、ロスコーンの角と、速度の向きが一様にちらばった粒子のうち逃げる割合を求めなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  磁気流体力学を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(J) = sigma (bold(E) + bold(v) times bold(B))$、#h(1.2pt)$nabla times bold(B) = mu_0 bold(J)$、#h(1.2pt)$nabla times bold(E) = -partial bold(B) slash partial t$から、誘導方程式を導きなさい。$sigma -> infinity$で、流体とともに動く閉じた曲線を通る磁束が変わらない理由も説明しなさい。],
    [(2)　太陽の黒点の磁場は約0.30~Tです。この磁場の磁気圧を求めなさい。また、黒点の中のガスの圧力を$1.0 times 10^4$~Paとして、$beta$を求めなさい。],
    [(3)　磁場$1.0 times 10^(-7)$~T、陽子の数の密度$1.0 times 10^6 space "m"^(-3)$のプラズマのアルヴェン速度を求めなさい。この波が、磁力線を張った弦の波のように伝わる理由を、磁気圧と張力の言葉で説明しなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  ブラソフ方程式を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　相空間の中の粒子の数の保存と、ローレンツ力$bold(a) = (q slash m) (bold(E) + bold(v) times bold(B))$で$nabla_(bold(v)) dot bold(a) = 0$となることを示し、ブラソフ方程式を導きなさい。],
    [(2)　静電ポテンシャル$phi$の中で、粒子のエネルギー$m v^2 slash 2 + q phi$だけの関数が、定常なブラソフ方程式の解になることを示しなさい。],
    [(3)　1~次元の電子の静電的な波の分散関係$1 = (omega_"p"^2 slash k^2) integral F'_0 (v) slash (v - omega slash k) dif v$で、電子がすべて止まっている場合と、位相速度が熱運動よりずっと速い場合の$omega$を求めなさい（$F_0$はマクスウェル分布）。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  ランダウ減衰を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$k > 0$とします。問題5（3）の積分を、極$v = omega slash k$の下をまわる積分路で計算すると、主値積分に$ii pi F'_0 (omega slash k)$が加わることを示しなさい。極の下をまわる理由も説明しなさい。],
    [(2)　マクスウェル分布のプラズマで、$k lambda_"D" = 0.35$の電子の波の$omega_"r" slash omega_"p"$と$abs(gamma) slash omega_"p"$を求めなさい（$gamma approx -sqrt(pi slash 8) omega_"p" (k lambda_"D")^(-3) exp(-1 slash (2 k^2 lambda_"D"^2) - 3 slash 2)$）。振幅が$1 slash ee$になるまでに、何回振動しますか。],
    [(3)　衝突がないのに波が弱まる理由を、位相速度に近い速さの電子と波のエネルギーのやりとりから説明しなさい。速度の分布に、位相速度の近くで傾きが正になるところがあると、どうなりますか。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#set text(size: 9.1pt)
#set par(leading: 0.55em)
#show table.cell: set block(breakable:false)
#glossary(
  ([プラズマ], [電離した気体のうち、系の大きさがデバイの長さよりずっと大きく（準中性）、デバイ球の中の粒子の数が1よりずっと大きいもの。粒子は集団としてふるまう], [#box[第1節]]),
  ([デバイ遮蔽、デバイの長さ$lambda_"D"$], [プラズマの中の電荷のポテンシャルが、まわりに集まる粒子の雲のために$phi = (Q slash (4 pi epsilon_0 r)) ee^(-r slash lambda_"D")$と弱まること。$lambda_"D" = sqrt(epsilon_0 k_"B" T slash (n_0 e^2)) approx 69 sqrt(T slash n_0)$~m], [#box[第1節]]),
  ([デバイ球、$N_"D"$、準中性], [半径$lambda_"D"$の球と、その中の粒子の数$N_"D" = (4 slash 3) pi n_0 lambda_"D"^3$。$lambda_"D"$より大きな長さでは、正と負の電荷がほぼつり合う（準中性）], [#box[第1節]]),
  ([プラズマ角振動数$omega_"p"$、プラズマ振動数$f_"p"$], [電子が、動かないイオンに引きもどされて集団で振動する角振動数$omega_"p" = sqrt(n_0 e^2 slash (epsilon_0 m_e))$と、振動数$f_"p" = omega_"p" slash (2 pi) approx 8.98 sqrt(n_0)$~Hz], [#box[第2節]]),
  ([電子の波の分散関係], [温度のある電子の振動の$omega^2 approx omega_"p"^2 + 3 k^2 k_"B" T slash m_e$。係数3は速度の分布から出る], [#box[第2・6節]]),
  ([プラズマ中の電磁波の分散], [磁場も衝突もないプラズマの中の電磁波の$omega^2 = omega_"p"^2 + c^2 k^2$。誘電率は$1 - omega_"p"^2 slash omega^2$で、$omega < omega_"p"$の電磁波は進めずに反射される], [#box[第3節]]),
  ([E×Bドリフト、力によるドリフト], [直交する電場と磁場の中で、荷電粒子の旋回中心が速度$bold(E) times bold(B) slash B^2$で動くこと。電荷にも質量にもよらない。一様な力$bold(F)$によるドリフトの速度は$bold(F) times bold(B) slash (q B^2)$], [#box[第4節]]),
  ([磁気モーメント$mu$], [回る粒子の電流の輪の磁気モーメント$mu = m v_perp^2 slash (2 B) = W_perp slash B$。磁場がゆっくり変わるとき変わらない（断熱不変量）], [#box[第4節]]),
  ([磁気ミラー、ピッチ角、ロスコーン], [磁場が強くなるところで、回る粒子がはね返されること。磁場$B_0$の点でのピッチ角（速度と磁場の角）$theta$が$sin^2 theta < B_0 slash B_"max"$の粒子は逃げる（ロスコーン。$B_"max"$は磁場の最大）], [#box[第4節]]),
  ([磁気流体力学、誘導方程式、$R_"m"$], [プラズマを電気をよく通す1~つの流体（$sigma$は一様）とみなし、流れと磁場を一緒に扱う理論。磁場は$partial bold(B) slash partial t = nabla times (bold(v) times bold(B)) + nabla^2 bold(B) slash (mu_0 sigma)$に従い、2~つの項の比が、流れの速さ$U$と長さ$L$の磁気レイノルズ数$R_"m" = mu_0 sigma U L$], [#box[第5節]]),
  ([磁気圧$p_B$、$beta$、磁力線の張力], [磁場による力は磁気圧$p_B = B^2 slash (2 mu_0)$の勾配に負号を付けた項と、磁力線の張力$(bold(B) dot nabla) bold(B) slash mu_0$に分かれる。プラズマの圧力と磁気圧の比は$beta = p slash p_B$], [#box[第5節]]),
  ([磁束の凍結], [電気伝導度が十分大きい流体の中で、流体とともに動く閉じた曲線を通る磁束が変わらず、磁力線が流体とともに動くこと], [#box[第5節]]),
  ([アルヴェン波、アルヴェン速度$v_"A"$], [磁力線に沿って、流体と磁力線が横にゆれながら伝わる波。速さは$v_"A" = B_0 slash sqrt(mu_0 rho_0)$], [#box[第5節]]),
  ([分布関数$f(bold(r), bold(v), t)$], [位置が$bold(r)$、速度が$bold(v)$の近くの$dif^3 r thin dif^3 v$にある粒子の数を$f thin dif^3 r thin dif^3 v$と書いたときの$f$], [#box[第6節]]),
  ([ブラソフ方程式], [衝突の無視できるプラズマの分布関数が従う$partial f slash partial t + bold(v) dot nabla_(bold(r)) f + (q slash m) (bold(E) + bold(v) times bold(B)) dot nabla_(bold(v)) f = 0$。場は分布関数から求めた電荷と電流がつくる], [#box[第6節]]),
  ([ランダウの積分路、主値積分$upright(P) integral$], [因果律に従い、極$v = omega slash k$の下をまわる積分路。$k > 0$で極が実軸上にあるとき、極の両側を対称に除いて極限を取る主値積分に、半円上の積分$ii pi F'_0 (omega slash k)$を加える。$F_0$は積分すると1になる速度分布], [#box[第7節]]),
  ([ランダウ減衰], [衝突のないプラズマで、位相速度に近い速さの粒子が波とエネルギーをやりとりし、分布の傾きが負のとき波が弱まること。振幅は$ee^(gamma t)$で変わり、$gamma approx (pi omega_"p"^3 slash (2 k^2)) F'_0 (omega_"r" slash k)$], [#box[第7節]]),
)
