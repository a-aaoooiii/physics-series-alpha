#import "/template/physics.typ": *

#ans-chapter([第7節　水素原子の波動関数])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [漸化式から動径関数の形を決め、ガンマ関数の積分で規格化し、多項式の部分から動径方向の節の位置を求められること。], back: [第6節ステップ5の漸化式、#study-ref("qin3")[入口テスト3]の積分])[
  #strong[(1)]　$rho = r slash a_0$で、$integral_0^infinity C^2 rho^2 ee^(-rho) r^2 dif r = C^2 a_0^3 integral_0^infinity rho^4 ee^(-rho) dif rho = 24 C^2 a_0^3$です（$4! = 24$）。これが1なので、$C = a_0^(-3 slash 2) slash sqrt(24) = a_0^(-3 slash 2) slash (2 sqrt(6))$です。$f$が定数（$R_(2 1) = C rho ee^(-rho slash 2)$の形）になるのは、漸化式で$k = 0$とおくと、分子が$2 (kappa (l + 1) - 1) = 2 (1 slash 2 times 2 - 1) = 0$になるからです。

  #strong[(2)]　$(1 - rho slash 2)^2 = 1 - rho + rho^2 slash 4$なので
  $ integral_0^infinity |R_(2 0)|^2 r^2 dif r = 1 / 2 integral_0^infinity (rho^2 - rho^3 + rho^4 / 4) ee^(-rho) dif rho = 1 / 2 (2! - 3! + (4!) / 4) = 1 / 2 (2 - 6 + 6) = 1 $
  です。

  #strong[(3)]　$1 - 2 rho slash 3 + 2 rho^2 slash 27 = 0$に$27 slash 2$をかけると$rho^2 - 9 rho + 27 slash 2 = 0$で
  $ rho = (9 plus.minus sqrt(81 - 54)) / 2 = (9 plus.minus 3 sqrt(3)) / 2 approx 1.90, 7.10 $
  です。節は$r approx 1.90 a_0$と$7.10 a_0$の2~か所で、$n - l - 1 = 2$~個と合います。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [動径の確率密度の山の位置と距離の期待値を求め、$l = n - 1$の状態の山がボーア模型の半径$n^2 a_0$にあることを示せること。], back: [第7節ステップ4・5の動径の確率密度と期待値])[
  #strong[(1)]　$r>0$で$P=r^2 |R|^2$の対数を微分します。2pと3dではそれぞれ
  $ frac(P',P)=frac(4,r)-frac(1,a_0), quad frac(P',P)=frac(6,r)-frac(2,3 a_0) $
  です。符号が正から負に変わる距離は、順に$4 a_0$と$9 a_0$です。どちらも原点と無限遠で$P$は0に近づくので、ここで最大になります。

  #strong[(2)]　$l=n-1$なら$n_r=n-l-1=0$です。多項式は定数なので$R prop r^(n-1) ee^(-r slash (n a_0))$です。したがって
  $ P prop r^(2 n) ee^(-2 r slash (n a_0)), quad frac(P',P)=frac(2 n,r)-frac(2,n a_0) $
  です。右辺が0になるのは$r=n^2 a_0$です。これはボーア模型の$n$番目の円軌道の半径と一致します。

  #strong[(3)]　$P = (1 slash 24) a_0^(-1) rho^4 ee^(-rho)$なので
  $ chevron.l r chevron.r = a_0 / 24 integral_0^infinity rho^5 ee^(-rho) dif rho = (5!) / 24 a_0 = 5 a_0 $
  です。山の位置$4 a_0$より大きいのは、遠くへのびる裾があるからです。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [$1 slash r$の期待値からポテンシャルエネルギーと運動エネルギーの期待値を求め、古典的には入れない場所に見つかる確率を計算できること。], back: [第7節ステップ6、#study-ref("read-7")[解説例「1sの電子が$a_0$より内側にいる確率」]])[
  #strong[(1)]　2sでは
  $ chevron.l 1 / r chevron.r = integral_0^infinity |R_(2 0)|^2 r dif r = 1 / (2 a_0) integral_0^infinity (rho - rho^2 + rho^3 / 4) ee^(-rho) dif rho = 1 / (2 a_0) (1 - 2 + 6 / 4) = 1 / (4 a_0) $
  です。2pでは$(1 slash (24 a_0)) integral_0^infinity rho^3 ee^(-rho) dif rho = 6 slash (24 a_0) = 1 slash (4 a_0)$です。

  #strong[(2)]　$chevron.l V chevron.r = -e^2 slash (4 pi epsilon_0) times 1 slash (4 a_0) = -2 E_"R" slash 4 approx -6.8$~eVです。$E_2 = -3.4$~eVなので、$chevron.l T chevron.r = E_2 - chevron.l V chevron.r approx 3.4$~eVです。

  #strong[(3)]　$E_1 = -E_"R"$と$V(r) = -2 E_"R" a_0 slash r$が等しいのは$r = 2 a_0$で、それより外では$V > E_1$です。$x = 2 r slash a_0$と置きかえると
  $ integral_(2 a_0)^infinity 4 / a_0^3 r^2 ee^(-2 r slash a_0) dif r = 1 / 2 integral_4^infinity x^2 ee^(-x) dif x = 1 / 2 (16 + 8 + 2) ee^(-4) = 13 ee^(-4) approx 0.24 $
  です。古典力学では入れない場所に、約4分の1の確率で見つかります。トンネル効果のしみ出しと同じことです。
]
]
