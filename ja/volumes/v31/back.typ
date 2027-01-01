#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  数値は$c = 3.0 times 10^8$~m/s、$1 \/ (4 pi epsilon_0) = 9.0 times 10^9$~#box[N·m²/C²]、$mu_0 = 4 pi times 10^(-7)$~N/A²、陽子の電荷$1.6 times 10^(-19)$~C、質量$1.67 times 10^(-27)$~kgとします。
]

#exercise("out1", [1], kind: [到達テスト])[
  止まっているときの電荷密度が$rho_0 = 2.0 times 10^(-6)$~C/m³の、一様に帯電した細い棒が、長さの向き（$x$の向き）に速さ$0.80 c$で動いています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　実験室での4元電流$J^mu$を求め、電荷密度と電流密度の値を答えなさい。],
    [(2)　実験室で、棒の端のあたりの電荷密度は$rho = f(x - V t)$（$V = 0.80 c$）の形です。連続の式を4元電流で書き、成り立つことを確かめなさい。],
    [(3)　棒の電荷の総量が、どちらの系で数えても同じになることを説明しなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  真空中の電場$bold(E) = (0, 0, E_0 cos(k x - omega t))$と磁場$bold(B) = (0, B_0 cos(k x - omega t), 0)$を考えます（$k > 0$、$omega > 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　完全反対称記号を使って$tilde(F)^(0 2)$と$tilde(F)^(1 2)$を求め、共変形のマクスウェル方程式の成分から、$omega = c k$と$B_0 = -E_0 \/ c$を導き、進む向きを答えなさい。],
    [(2)　2つの不変量を求め、$F_(mu nu) tilde(F)^(mu nu)$がどの慣性系でも同じ値になるわけを説明しなさい。],
    [(3)　$x$の向きに$beta = 0.60$で動くS′での電場の振幅は、$E_0$の何倍ですか。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  Sで、電場$bold(E) = (0, 3.0 times 10^3 "V/m", 0)$と磁場$bold(B) = (0, 0, 5.0 times 10^(-6) "T")$があります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つの不変量を求め、電場と磁場のどちらなら0にできるかを答えなさい。],
    [(2)　磁場が0になる慣性系の速度と、そこでの電場を求めなさい。],
    [(3)　Sで、その速度で動く陽子が受ける力の$y$成分を求め、(2)の系で受ける力と比べなさい。比を4元力で説明しなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  陽子が$x$軸の上を$beta = 0.60$で動き、時刻$t = 0$に原点を通ります。点P $= (0, 3.0 "m", 0)$の、時刻$t = 0$の場を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　Pに届く光が陽子を出た時刻（遅れた時刻）と、その位置を求めなさい。],
    [(2)　リエナール-ヴィーヒェルトポテンシャルの$phi$を求めて第2節の式の値と比べ、その4元ポテンシャルがローレンツゲージの条件を満たすか確かめなさい。],
    [(3)　Pの電場の大きさと向きを求めなさい。電場は、陽子の遅れた位置といまの位置のどちらから出る向きですか。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  電場$E = 1.0 times 10^3$~V/m（$y$の向き）と磁場$B = 0.010$~T（$z$の向き）がある場所で、陽子が原点に止まっていました。

  $phi = -E y$、$bold(A) = (-B y, 0, 0)$とし、$v << c$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ラグランジアンを書き、$x$が循環座標であることから一定になる量を答えなさい。],
    [(2)　$y(t)$と$dot(x)(t)$を求め、$x$の向きの平均の速さが$E \/ B$になることを示しなさい。],
    [(3)　$y$のいちばん大きい値と、平均の速さを数値で求めなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  長いソレノイドの中に、$z$の向きの一様な磁場$B = 2.0$~Tがあり、外では場は0とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　中の電磁場のエネルギー運動量テンソルの、0でない成分を求めなさい。],
    [(2)　巻き線が面積あたりに受ける力の大きさと向きを、運動量の流れから求め、大気圧（$1.0 times 10^5$~Pa）と比べなさい。],
    [(3)　電磁場のラグランジアン密度の、$A_y$についての場のオイラー-ラグランジュ方程式から、巻き線の中で$(op("rot") bold(B))_y = mu_0 J_y$を導きなさい。また、$F_(mu nu)$がゲージ変換で変わらないわけを説明しなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  3次元の場$u$のラグランジアン密度を$cal(L) = -(1 \/ 2) partial_mu u partial^mu u - (1 \/ 2) kappa^2 u^2$（$kappa > 0$）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　場のオイラー-ラグランジュ方程式を求めなさい。],
    [(2)　平面波$u = A cos(bold(k) dot bold(r) - omega t)$の$omega$と$k = abs(bold(k))$の関係を求め、群速度が$c$より小さいことを示しなさい。],
    [(3)　エネルギー密度$T^(0 0)$を求め、負にならないことを確かめなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  2つの陽子が、$y$の向きに$d$離れて並び、同じ速度$V$で$x$の向きに動いています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　陽子と一緒に動く系で、互いに及ぼし合う力の大きさ$F_0$を書きなさい。],
    [(2)　実験室で、一方の陽子の位置にもう一方が作る電場と磁場を求め、力の大きさが$F_0 \/ gamma$になることを示しなさい。],
    [(3)　$beta = 0.99$のとき、力は$F_0$の何倍ですか。また、陽子の運動を決める相対論的な作用を書き、どの慣性系でも同じ値になるわけを説明しなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([4元電流$J^mu$], [$(c rho, bold(J))$。$partial_mu J^mu = 0$が電荷の保存], [第1節]),
  ([4元勾配$partial_mu$], [$((1 \/ c) partial \/ partial t, nabla)$。下つき添字の量として変わる], [第1節]),
  ([4元ポテンシャル$A^mu$], [$(phi \/ c, bold(A))$。ゲージ変換は$A^mu -> A^mu + partial^mu chi$], [第2節]),
  ([ダランベール演算子$square$], [$partial_mu partial^mu = class("normal", nabla)^2 - (1 \/ c^2) partial^2 \/ partial t^2$], [第2節]),
  ([電磁場テンソル$F^(mu nu)$], [$partial^mu A^nu - partial^nu A^mu$。$F^(0 i) = E_i \/ c$、$F^(1 2) = B_z$など], [第3節]),
  ([共変形のマクスウェル方程式], [$partial_nu F^(mu nu) = mu_0 J^mu$と$partial_mu tilde(F)^(mu nu) = 0$], [第4節]),
  ([完全反対称記号$epsilon^(mu nu rho sigma)$], [$epsilon^(0 1 2 3) = +1$。添字の入れかえで符号が変わる], [第4節]),
  ([双対テンソル$tilde(F)^(mu nu)$], [$(1 \/ 2) epsilon^(mu nu rho sigma) F_(rho sigma)$。$bold(E) \/ c -> bold(B)$、$bold(B) -> -bold(E) \/ c$の形], [第4節]),
  ([電磁場の\ ローレンツ変換], [$bold(E)'_perp = gamma (bold(E) + bold(V) times bold(B))_perp$、$bold(B)'_perp = gamma (bold(B) - bold(V) times bold(E) \/ c^2)_perp$。平行な成分は変わらない], [第5節]),
  ([電磁場の不変量], [$B^2 - E^2 \/ c^2$と$bold(E) dot bold(B)$。どの慣性系でも同じ値], [第5節]),
  ([等速運動する電荷の場], [いまの位置から出て横向きに強い電場と、磁場$bold(V) times bold(E) \/ c^2$], [第6節]),
  ([荷電粒子の\ ラグランジアン], [$m v^2 \/ 2 - q phi + q bold(v) dot bold(A)$（$v << c$）。一般化運動量は$m bold(v) + q bold(A)$], [第7節]),
  ([ラグランジアン密度$cal(L)$], [時間と空間で積分すると作用になる量], [第8節]),
  ([場のオイラー-\ ラグランジュ方程式], [$partial_mu (partial cal(L) \/ partial (partial_mu u)) - partial cal(L) \/ partial u = 0$], [第8節]),
  ([エネルギー運動量\ テンソル$T^(mu nu)$], [$-(partial cal(L) \/ partial (partial_mu u)) partial^nu u + eta^(mu nu) cal(L)$。$cal(L)$が時刻と場所をじかに含まなければ$partial_mu T^(mu nu) = 0$], [第8節]),
  ([電磁場の\ ラグランジアン密度], [$-F_(mu nu) F^(mu nu) \/ (4 mu_0) + J^mu A_mu$], [第9節]),
  ([電磁場のエネルギー\ 運動量テンソル], [$T^(0 0)$がエネルギー密度、$T^(0 i) = S_i \/ c$、$T^(i j) = -sigma_(i j)$（応力）の対称テンソル。$partial_mu T^(mu nu) = -F^(nu lambda) J_lambda$], [第9節]),
)
