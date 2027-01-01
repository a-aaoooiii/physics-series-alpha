#import "/template/physics.typ": *

#ans-chapter([第6節　水素原子のエネルギー])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [ボーア半径とエネルギーの単位を数値で求め、束縛のエネルギーとポテンシャルエネルギーの関係、原子核の電荷を変えたときのエネルギーの変わり方を説明できること。], back: [#study-ref("qin2")[入口テスト2]のクーロン力、第6節ステップ2])[
  #strong[(1)]　$epsilon_0 = 8.85 times 10^(-12)$~F/m、$ℏ = 1.055 times 10^(-34)$~J·s、$m_e = 9.11 times 10^(-31)$~kg、$e = 1.602 times 10^(-19)$~Cを入れると
  $ a_0 = (4 pi times 8.85 times 10^(-12) times (1.055 times 10^(-34))^2) / (9.11 times 10^(-31) times (1.602 times 10^(-19))^2) "m" approx 5.29 times 10^(-11) "m" $
  です。$E_"R" = ℏ^2 slash (2 m_e a_0^2) approx 2.18 times 10^(-18)$~Jで、$e$で割ると約13.6~eVです。

  #strong[(2)]　$a_0$の決め方$ℏ^2 slash (m_e a_0^2) = e^2 slash (4 pi epsilon_0 a_0)$から、$E_"R" = ℏ^2 slash (2 m_e a_0^2) = e^2 slash (8 pi epsilon_0 a_0)$です。陽子から$a_0$離れた電子のポテンシャルエネルギーは$-e^2 slash (4 pi epsilon_0 a_0) = -2 E_"R"$なので、束縛のエネルギー$E_"R"$はその大きさの半分です。残りの半分は運動エネルギーで、$E_1 = -2 E_"R" + E_"R"$と表せます（第7節で確かめます）。

  #strong[(3)]　$e^2$を$Z e^2$にかえると、長さの単位は$a_0 slash Z$、エネルギーの単位は$Z^2 E_"R"$になります（$a_0$は$e^2$に反比例し、$E_"R" = e^2 slash (8 pi epsilon_0 a_0)$は$e^2 slash a_0$に比例するので$Z times Z$）。したがって$E_n = -Z^2 E_"R" slash n^2$で、$"He"^+$の$E_1 = -4 times 13.6 "eV" approx -54.4$~eVです。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [級数を方程式に入れて漸化式を導き、級数が終わる場合の具体的な関数を作り、状態と節の数を数えられること。], back: [#study-ref("qin3")[入口テスト3]の級数解、第6節ステップ5・6])[
  #strong[(1)]　$f = sum c_k rho^k$から
  $ rho f'' = sum c_k k (k - 1) rho^(k - 1), quad 2 (l + 1) f' = sum 2 (l + 1) k c_k rho^(k - 1) $
  です。この2~つの和で$k$を$k + 1$にずらすと、$rho^k$の係数は
  $ (k + 1) k c_(k + 1) + 2 (l + 1)(k + 1) c_(k + 1) = (k + 1)(k + 2 l + 2) c_(k + 1) $
  です。残りの$-2 kappa rho f'$と$2 (1 - kappa (l + 1)) f$からの$rho^k$の係数は
  $ (-2 kappa k + 2 - 2 kappa (l + 1)) c_k = -2 (kappa (k + l + 1) - 1) c_k $
  です。和が0なので、ステップ5の漸化式が出ます。

  #strong[(2)]　$n = 2$、$l = 0$では$n_r = 1$、$kappa = 1 slash 2$です。漸化式で$k = 0$とおくと
  $ c_1 = (2 (1 / 2 times 1 - 1)) / (1 times 2) c_0 = -1 / 2 c_0 $
  で、$k = 1$では分子が$2 (1 slash 2 times 2 - 1) = 0$なので、$c_2$から先は0です。$c_0 = 1$とすると$f = 1 - rho slash 2$で、$u = rho (1 - rho slash 2) ee^(-rho slash 2)$です。

  #strong[(3)]　$n = 3$では$l = 0, 1, 2$で、$m$の数はそれぞれ$1, 3, 5$なので、合わせて9~個です。動径方向の節の数は$n_r = n - l - 1$で、$l = 0$は2~個、$l = 1$は1~個、$l = 2$は0~個です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [エネルギー準位の差から光の波長を計算し、系列の短い側の限界と、換算質量による同位体のずれを見積もれること。], back: [#study-ref("read-6")[解説例「水素の光の波長」]、第6巻の換算質量])[
  #strong[(1)]　$n = 5$からは$13.6 "eV" times (1 slash 4 - 1 slash 25) approx 2.86$~eVで、$lambda = 1240 slash 2.86 approx 434$~nmです。$n = 6$からは$13.6 "eV" times (1 slash 4 - 1 slash 36) approx 3.02$~eVで、$lambda approx 410$~nmです。

  #strong[(2)]　$n$から$n = 2$へのエネルギーの差は$13.6 "eV" times (1 slash 4 - 1 slash n^2)$です。$1 slash n^2$は正なので、この差はいつも$13.6 slash 4 = 3.40$~eVより小さくなります。波長はエネルギーに反比例するので、どの有限の$n>2$でも波長は$(1240 slash 3.40)$~nmを上回ります。この極限値を有効数字3~桁に丸めると365~nmです。

  #strong[(3)]　波長は$E_"R"$に反比例し、$E_"R"$は換算質量$mu$に比例します。$mu = m_e slash (1 + m_e slash M)$（$M$は原子核の質量）なので、水素と重水素の比は
  $ lambda_"H" / lambda_"D" = mu_"D" / mu_"H" = (1 + m_e slash m_p) / (1 + m_e slash (2 m_p)) approx 1 + m_e / (2 m_p) approx 1 + 2.72 times 10^(-4) $
  です。重水素の線は$656 "nm" times 2.72 times 10^(-4) approx 0.18$~nmだけ短い波長にずれます。小さなずれですが、分光器で見分けられ、重水素は水素の線のずれから見つかりました。
]
]
