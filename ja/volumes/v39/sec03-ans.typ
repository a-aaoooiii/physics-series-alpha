#import "/template/physics.typ": *

#ans-chapter([第3節　有限の深さの井戸])

#block(width:100%,breakable:false)[
#answer("s3.1", [3.1], aim: [つなぎの条件を自分で導き、束縛状態の数を数えて、かならず1~つはある理由を説明し、浅い井戸のいちばん低い状態を求められること。], back: [#study-ref("qin2")[入口テスト2]の減衰する解、第3節ステップ3・4])[
  #strong[(1)]　$x = a$で$phi$と$phi'$をつなぐと
  $ A sin k a = B ee^(-kappa a), quad k A cos k a = -kappa B ee^(-kappa a) $
  です。2~つめを1~つめで割ると$k cot k a = -kappa$、つまり$-k cot k a = kappa$です。

  #strong[(2)]　束縛状態の数は$2 R slash pi$以上の最小の整数です。$R = 1.0$では$2 R slash pi approx 0.64$なので1~つ、$R = 10$では$2 R slash pi approx 6.4$なので7~つ（偶関数4~つ、奇関数3~つ）です。$R$が小さくても、偶関数の曲線$eta = xi tan xi$は$xi = 0$で0から始まり、$xi -> pi slash 2$で限りなく大きくなります。円は$(0, R)$から$(R, 0)$へ下がるので、この曲線とかならず1~回交わり、束縛状態が1~つ残ります。

  #strong[(3)]　$R = 1$では$eta = sqrt(1 - xi^2)$なので、条件は$xi tan xi = sqrt(1 - xi^2)$です。両辺を2乗して$1 + tan^2 xi = 1 slash cos^2 xi$を使うと、$xi^2 (1 + tan^2 xi) = 1$から$xi^2 = cos^2 xi$です。$0 < xi < pi slash 2$では、$xi$と$cos xi$がどちらも正なので、$xi = cos xi$です。関数電卓で$xi <- cos xi$をくり返すと、$xi approx 0.739$に近づきます。$E slash V_0 = xi^2 slash R^2 approx 0.546$です。
]
]

#block(width:100%,breakable:false)[
#answer("s3.2", [3.2], aim: [深い井戸のいちばん低い状態を近似で求め、しみ出しを「井戸が広がる」と読みかえられること。], back: [#study-ref("qin5")[入口テスト5]の無限井戸、第3節ステップ5])[
  #strong[(1)]　$xi approx pi slash 2$は$R$よりずっと小さいので、$eta = sqrt(R^2 - xi^2) approx R$です。$xi = pi slash 2 - delta$とすると$tan xi = 1 slash tan delta approx 1 slash delta$なので、条件$xi tan xi = eta$は
  $ (pi slash 2 - delta) / delta approx R, quad delta approx (pi slash 2) / (R + 1) $
  です。したがって$xi = pi slash 2 - delta approx (pi slash 2) R slash (R + 1)$です。

  #strong[(2)]　$kappa = eta slash a approx R slash a$なので、幅は$L = 2 a + 2 a slash R = 2 a (R + 1) slash R$です。この無限井戸のいちばん低い状態は$k = pi slash L$なので
  $ xi = k a = (pi a) / (2 a (R + 1) slash R) = pi / 2 dot R / (R + 1) $
  で、(1)と同じです。波動関数が左右に$1 slash kappa$ずつしみ出す分だけ井戸を広げると、無限井戸の式で最低エネルギーを近似できます。

  #strong[(3)]　近似式での値は$5 pi slash 11 approx 1.4280$です。数値解との差を数値解で割ると
  $ frac(1.4280-1.4276,1.4276) approx 2.8 times 10^(-4) $
  です。相対誤差は約0.03%で、近似式の方がわずかに大きくなります。
]
]

#block(width:100%,breakable:false)[
#answer("s3.3", [3.3], aim: [電子の井戸で束縛状態の数とエネルギー、しみ出す距離を見積もれること。], back: [第3節ステップ4・5と図3.2のしみ出し])[
  #strong[(1)]　$a = 0.20$~nmなので
  $ R = (sqrt(2 times 9.11 times 10^(-31) times 5.0 times 1.60 times 10^(-19)) times (0.20 times 10^(-9))) / (1.055 times 10^(-34)) approx 2.29 $
  です。$2 R slash pi approx 1.46$なので、束縛状態は2~つです。

  #strong[(2)]　$E_1 = (1.08 slash 2.29)^2 times 5.0$~eV $approx 1.1$~eVです。幅$L = 0.40$~nmの無限井戸では
  $ E = (pi^2 ℏ^2) / (2 m L^2) = (9.87 times (1.055 times 10^(-34))^2) / (2 times 9.11 times 10^(-31) times (0.40 times 10^(-9))^2) "J" approx 3.77 times 10^(-19) "J" approx 2.4 "eV" $
  なので、有限井戸の$E_1$はその半分ほどです。

  #strong[(3)]　$eta = sqrt(R^2 - xi^2) = sqrt(2.29^2 - 1.08^2) approx 2.02$なので、$kappa = eta slash a approx 10 space "nm"^(-1)$です。確率密度は$ee^(-2 kappa (x - a))$で減るので、距離は$1 slash (2 kappa) approx 0.050$~nmです。
]
]
