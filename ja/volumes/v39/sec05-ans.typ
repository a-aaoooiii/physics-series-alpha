#import "/template/physics.typ": *

#ans-chapter([第5節　調和振動子])

#block(width:100%,breakable:false)[
#answer("s5.1", [5.1], aim: [単位の取り方の意味を確かめ、規格化した固有関数を書き、ガウス積分で広がりを求められること。], back: [#study-ref("qin4")[入口テスト4]のエルミート多項式、第5節ステップ2・4])[
  #strong[(1)]　$ell^2 = ℏ slash (m omega)$なので
  $ ℏ^2 / (m ell^2) = ℏ^2 / (m dot ℏ slash (m omega)) = ℏ omega, quad m omega^2 ell^2 = m omega^2 dot ℏ / (m omega) = ℏ omega $
  です。運動エネルギーの項の係数$ℏ^2 slash (2 m ell^2)$も、ポテンシャルの項の係数$m omega^2 ell^2 slash 2$も$ℏ omega slash 2$で、右辺の係数$ℏ omega slash 2$と同じです。

  #strong[(2)]　$n = 1$では$2^1 1! sqrt(pi) ell = 2 sqrt(pi) ell$、$H_1 (y) = 2 y$なので
  $ phi_1 (x) = (2 x slash ell) / sqrt(2 sqrt(pi) ell) ee^(-x^2 slash (2 ell^2)) = sqrt(2 / (sqrt(pi) ell)) x / ell ee^(-x^2 slash (2 ell^2)) $
  です。$x = 0$で0になり、符号が変わるので節です。$phi_1 (-x) = -phi_1 (x)$なので、パリティは$-1$です。

  #strong[(3)]　$|phi_0|^2 = ee^(-x^2 slash ell^2) slash (sqrt(pi) ell)$です。ガウス積分$integral x^2 ee^(-a x^2) dif x = sqrt(pi slash a) slash (2 a)$で$a = 1 slash ell^2$とすると
  $ chevron.l x^2 chevron.r = 1 / (sqrt(pi) ell) dot (sqrt(pi) ell^3) / 2 = ell^2 / 2 $
  です。ステップ4の式で$n = 0$とした値と同じです。
]
]

#block(width:100%,breakable:false)[
#answer("s5.2", [5.2], aim: [古典的な折り返し点と、そこから外へのしみ出し、位置の広がりを、古典的なばねとくらべられること。], back: [第5節ステップ4、図5.2の古典的な折り返し点])[
  #strong[(1)]　折り返し点では運動エネルギーが0なので、$m omega^2 x^2 slash 2 = (n + 1 slash 2) ℏ omega$です。
  $ x^2 = ((2 n + 1) ℏ) / (m omega) = (2 n + 1) ell^2 $
  なので、$x = plus.minus sqrt(2 n + 1) ell$です。

  #strong[(2)]　$n = 0$の折り返し点は$x = plus.minus ell$（$y = plus.minus 1$）です。外にいる確率は、左右の2~倍で
  $ 2 integral_ell^infinity |phi_0|^2 dif x = 2 / sqrt(pi) integral_1^infinity ee^(-y^2) dif y = (2 times 0.1394) / 1.772 approx 0.16 $
  で、約16%です。古典的な粒子は、折り返し点の外には決して出ません。

  #strong[(3)]　古典的な往復運動を$x=A cos omega t$と書くと
  $ x^2=frac(A^2,2)(1+cos(2 omega t)) $
  です。1周期にわたって平均すると、余弦の項は0です。(1)で求めた折り返し点が振幅を決めるので
  $ frac(A^2,2)=frac((2 n+1) ell^2,2)=(n+1 slash 2) ell^2 $
  です。量子力学と古典力学で分布の形は違っても、位置の2乗の平均は一致します。
]
]

#block(width:100%,breakable:false)[
#answer("s5.3", [5.3], aim: [分子の振動のエネルギーの間隔を光の波長から求め、零点エネルギーが残る理由を説明し、室温で振動が凍っていることを見積もれること。], back: [第36巻第1・#box[6節]のボルツマン因子と熱容量、#study-ref("read-6")[解説例「窒素の分子の振動」]])[
  #strong[(1)]　吸収する光子のエネルギー$h c slash lambda$が間隔$ℏ omega$に等しいので、$ℏ omega = (1240 slash 3500)$~eV、つまり約0.35~eVです。

  #strong[(2)]　$ℏ omega slash 2 approx 0.18$~eVです。原子の間の距離のずれを狭い範囲に閉じこめると、運動量が広がって運動エネルギーが増えます。広げると、ポテンシャルエネルギーが増えます。その釣り合いで、エネルギーは$ℏ omega slash 2$より下がりません（ステップ3、図5.1）。

  #strong[(3)]　$k_"B" T = 8.62 times 10^(-5) times 300$~eV $approx 0.0259$~eVなので
  $ ee^(-ℏ omega slash (k_"B" T)) = ee^(-0.354 slash 0.0259) approx ee^(-13.7) approx 1 times 10^(-6) $
  です。$n = 1$の状態にいる分子は100万個に1~個ほどで、ほとんどの分子は$n = 0$にいます（零点エネルギーの振動は残ります）。

  振動は熱のエネルギーをほとんど受け取れないので、室温の熱容量をほとんど増やしません（第36巻第6節の「振動が凍る」）。
]
]
