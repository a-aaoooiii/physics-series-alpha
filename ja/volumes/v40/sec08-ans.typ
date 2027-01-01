#import "/template/physics.typ": *

#ans-chapter([第8節　時間発展の描像])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [スペクトル分解から時間発展演算子の行列を作り、ユニタリ性と、2~つの井戸を行き来する時間を確かめられること。], back: [#study-ref("qs5.2")[確認問題5.2]のスペクトル分解])[
  #strong[(1)]　$lr(|plus.minus chevron.r)$の成分は$(1, plus.minus 1) slash sqrt(2)$で、射影演算子の行列は、確認問題5.1(1)と同じです。$phi = Delta t slash ℏ$として
  $ hat(U) = ee^(-ii E_0 t slash ℏ) (ee^(ii phi) / 2 mat(1, 1; 1, 1) + ee^(-ii phi) / 2 mat(1, -1; -1, 1)) = ee^(-ii E_0 t slash ℏ) mat(cos phi, ii sin phi; ii sin phi, cos phi) $
  です。共役をとって転置した行列をかけると
  $ mat(cos phi, -ii sin phi; -ii sin phi, cos phi) mat(cos phi, ii sin phi; ii sin phi, cos phi) = mat(cos^2 phi + sin^2 phi, 0; 0, sin^2 phi + cos^2 phi) $
  で単位行列になり（前の位相は$|ee^(-ii E_0 t slash ℏ)|^2 = 1$）、ユニタリです。

  #strong[(2)]　$P_"R" = sin^2 (Delta t slash ℏ) = 1 slash 2$となる最初の時刻は、$Delta t slash ℏ = pi slash 4$の$t = pi ℏ slash (4 Delta)$です。

  #strong[(3)]　$Delta = 4.9 times 10^(-5)$~eV $= 4.9 times 10^(-5) times 1.60 times 10^(-19)$~J $approx 7.8 times 10^(-24)$~Jなので
  $ (pi ℏ) / (2 Delta) = (3.14 times 1.055 times 10^(-34)) / (2 times 7.8 times 10^(-24)) "s" approx 2.1 times 10^(-11) "s" $
  です。
]
]

#answer("s8.2", [8.2], aim: [ハイゼンベルクの運動方程式を連立の方程式として解き、定常状態で期待値が変わらないことや、波束の広がりの計算に使えること。], back: [第8節ステップ5・6、#box[#study-ref("read-9")[解説例「自由な粒子の波束の広がりを、演算子で求める」]の分散]])[
  #strong[(1)]　第7節の確認問題7.1(2)の交換子から
  $ (dif hat(x)_"H") / (dif t) = (hat(p)_"H") / m, quad (dif hat(p)_"H") / (dif t) = -m omega^2 hat(x)_"H" $
  です。

  #strong[(2)]　与えられた式を微分すると
  $ (dif hat(x)_"H") / (dif t) = -omega hat(x) sin omega t + hat(p) / m cos omega t $
  です。これが$hat(p)_"H" slash m$なので、$hat(p)_"H" (t) = hat(p) cos omega t - m omega hat(x) sin omega t$です。これをもう1回微分すると$-omega hat(p) sin omega t - m omega^2 hat(x) cos omega t = -m omega^2 hat(x)_"H"$で、2~つめの式も満たします。

  $t = 0$で$hat(x)_"H" = hat(x)$、$hat(p)_"H" = hat(p)$です。

  #strong[(3)]　エネルギー固有状態$|n chevron.r$は、時間がたつと全体の位相だけが変わります。ブラとケットの位相は打ち消し合うため、期待値は一定です。

  この状態で(2)の期待値をとると、$chevron.l x chevron.r_t = chevron.l x chevron.r_0 cos omega t + (chevron.l p chevron.r_0 slash (m omega)) sin omega t$です。$cos omega t$と$sin omega t$の組み合わせがいつも一定になるのは、2~つの係数がどちらも0のときだけなので、$chevron.l x chevron.r = chevron.l p chevron.r = 0$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　(2)から$chevron.l x chevron.r_t = 0$です。$hat(x)_"H" (t)^2$を展開して期待値をとると、$chevron.l hat(x) hat(p) + hat(p) hat(x) chevron.r = 0$なので$cos omega t sin omega t$の項は消えて
  $ sigma_x (t)^2 = sigma_x^2 cos^2 omega t + (sigma_p / (m omega))^2 sin^2 omega t $
  です。$omega -> 0$では$cos omega t -> 1$、$(sin omega t) slash omega -> t$なので、$sigma_x (t)^2 -> sigma_x^2 + sigma_p^2 t^2 slash m^2$で、#box[#study-ref("read-9")[解説例「自由な粒子の波束の広がりを、演算子で求める」]]の$sigma_t^2$に戻ります。

  交差項が消えるのは、順序の違う2つの積の和を使ったからです。それぞれの積の期待値が0という意味ではありません。
  ]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [期待値の変わる速さとエネルギーの広がりの関係を導き、2~つの井戸の例で、エネルギーの広がりと状態が変わる時間の積を確かめられること。], back: [第7節ステップ6の不確定性関係、#study-ref("read-8")[解説例「2~つの井戸を行き来する粒子」]])[
  #strong[(1)]　ハイゼンベルクの運動方程式の両辺を$|psi(0) chevron.r$ではさむと、左辺は$upright(d) chevron.l A chevron.r slash upright(d) t$です。右辺は、$hat(U)$ではさみ直すと時刻$t$の状態での$chevron.l [hat(A), hat(H)] chevron.r slash (ii ℏ)$です。一般の不確定性関係から
  $ sigma_A sigma_E >= 1 / 2 abs(chevron.l [hat(A), hat(H)] chevron.r) = ℏ / 2 abs((dif chevron.l A chevron.r) / (dif t)) $
  です。

  #strong[(2)]　$|"L" chevron.r$では、エネルギー$E_0 - Delta$と$E_0 + Delta$が確率$1 slash 2$ずつで出ます。平均は$E_0$、ずれの2乗の平均は$Delta^2$なので、$sigma_E = Delta$です（時間がたっても変わりません）。

  #strong[(3)]　$sigma_E tau = Delta dot pi ℏ slash (2 Delta) = pi ℏ slash 2 approx 1.6 ℏ$で、$ℏ slash 2$より大きくなっています。エネルギーの広がりが小さいほど、状態が大きく変わるのに時間がかかります。なお、$hat(A) = |"R" chevron.r chevron.l "R"|$とすると、$chevron.l A chevron.r = sin^2 (Delta t slash ℏ)$、$sigma_A = abs(sin (2 Delta t slash ℏ)) slash 2$で、(1)はどの時刻でも等号になります。
]
]
