#import "/template/physics.typ": *

#ans-chapter([第1節　摂動論])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [1~次の補正を、もとの状態での摂動の平均として計算し、確率密度の形と結びつけて説明できること。], back: [#box[第38巻]#box[第7節]の無限井戸])[
  #strong[(1)]　$E_n^((1)) = V_0 integral_0^(L slash 2) |phi_n|^2 dif x$です。$|phi_n|^2 = (2 slash L) sin^2 (n pi x slash L)$は井戸の中央について対称なので、左半分の積分は全体の半分の$1 slash 2$です。よって$E_n^((1)) = V_0 slash 2$です。

  #strong[(2)]　$sin^2 theta = (1 - cos 2 theta) slash 2$を使うと
  $ integral_(L slash 4)^(3 L slash 4) 2 / L sin^2 (n pi x) / L dif x = 1 / 2 - 1 / (2 n pi) (sin (3 n pi) / 2 - sin (n pi) / 2) $
  です。$n = 1$ではかっこの中が$-1 - 1 = -2$なので$E_1^((1)) = (1 slash 2 + 1 slash pi) V_0 approx 0.82 V_0$、$n = 2$では$sin 3 pi - sin pi = 0$なので$E_2^((1)) = V_0 slash 2$です。

  #strong[(3)]　$|phi_1|^2$は中央でいちばん大きいので、中央の区間に見つかる確率が半分より大きくなります。$|phi_2|^2$は中央に節があり、中央の区間の確率はちょうど半分です。1~次の補正は、摂動のある場所に粒子が見つかる確率に$V_0$をかけたものです。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [生成消滅演算子で行列要素を計算し、1~次の状態の補正から位置の期待値のずれを求め、古典的なつりあいと比べられること。], back: [#study-ref("qin2")[入口テスト2]の生成消滅演算子])[
  #strong[(1)]　$chevron.l n|hat(x)|n chevron.r = (ell slash sqrt(2)) chevron.l n|(hat(a) + hat(a)^dagger)|n chevron.r$で、$hat(a) |n chevron.r$と$hat(a)^dagger |n chevron.r$は$|n - 1 chevron.r$、$|n + 1 chevron.r$に比例し、$|n chevron.r$と直交するので0です。

  #strong[(2)]　$hat(x) |0 chevron.r = (ell slash sqrt(2)) |1 chevron.r$なので、行列要素が0でないのは$m = 1$だけで、$chevron.l 1|F hat(x)|0 chevron.r = F ell slash sqrt(2)$です。$E_0^((0)) - E_1^((0)) = -ℏ omega$なので
  $ |psi_0^((1)) chevron.r = (F ell slash sqrt(2)) / (-ℏ omega) |1 chevron.r = -(F ell) / (sqrt(2) ℏ omega) |1 chevron.r $
  です。

  #strong[(3)]　$|psi chevron.r approx |0 chevron.r + c_1 |1 chevron.r$（$c_1 = -F ell slash (sqrt(2) ℏ omega)$）で、$F$の1~次までとると
  $ chevron.l x chevron.r approx chevron.l 0|hat(x)|0 chevron.r + 2 c_1 chevron.l 0|hat(x)|1 chevron.r = 0 + 2 (-(F ell) / (sqrt(2) ℏ omega)) ell / sqrt(2) = -(F ell^2) / (ℏ omega) = -F / (m omega^2) $
  です（$ell^2 = ℏ slash (m omega)$）。ポテンシャルを平方完成すると
  $ frac(m omega^2,2) (x+frac(F,m omega^2))^2-frac(F^2,2m omega^2) $
  です。位置の平均は、この式が最小になる位置と一致します。$F>0$なら力は負の向きなので、ずれの符号も合います。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [2~準位の系で、1~次の摂動の結果を厳密な対角化と比べ、摂動論が$v$の級数の最初の項を与えることを確かめられること。積分の計算ができること。], back: [#study-ref("qin1")[入口テスト1]の対角化、#box[第38巻]#box[第7節]の無限井戸])[
  #strong[(1)]　対角成分が0なので、エネルギーの1~次の補正はどちらも0です。$|1 chevron.r$の状態の補正は
  $ |psi_1^((1)) chevron.r = (chevron.l 2|hat(H)'|1 chevron.r) / (E_1 - E_2) |2 chevron.r = -v / (E_2 - E_1) |2 chevron.r $
  です。

  #strong[(2)]　$Delta = E_2 - E_1$とおくと、固有値は$(E_1 + E_2) slash 2 plus.minus sqrt(Delta^2 slash 4 + v^2)$で、低いほうは
  $ E_- = E_1 + Delta / 2 - Delta / 2 sqrt(1 + (4 v^2) / Delta^2) approx E_1 - v^2 / Delta $
  です。固有ベクトル$(u_1, u_2)$は、1~行目の式$(E_1 - E_-) u_1 + v u_2 = 0$から
  $ u_2 / u_1 = (E_- - E_1) / v approx -v / Delta $
  で、(1)の係数と一致します。

  #strong[(3)]　$sin (pi x slash L) sin (2 pi x slash L) = (cos (pi x slash L) - cos (3 pi x slash L)) slash 2$です。部分積分で
  $ integral_0^L x cos k x dif x = [(x sin k x) / k]_0^L + [(cos k x) / k^2]_0^L $
  で、$k = pi slash L$では$-2 L^2 slash pi^2$、$k = 3 pi slash L$では$-2 L^2 slash (9 pi^2)$です。よって
  $ integral_0^L phi_2 thin x thin phi_1 dif x = 2 / L dot 1 / 2 (-(2 L^2) / pi^2 + (2 L^2) / (9 pi^2)) = -(16 L) / (9 pi^2) $
  です。
]
]
