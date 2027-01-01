#import "/template/physics.typ": *

#ans-chapter([第10節　WKB近似の応用])

#answer("s10.1", [10.1], aim: [ボーア-ゾンマーフェルトの量子化を、いろいろなポテンシャルに使い、準位の間隔や状態の数を、古典力学の量と結びつけられること。], back: [#study-ref("qin5")[入口テスト5]の相空間の面積])[
  #strong[(1)]　折り返し点は$plus.minus A$（$A = sqrt(2 E slash (m omega^2))$）で、$p = m omega sqrt(A^2 - x^2)$です。
  $ J = 2 integral_(-A)^A m omega sqrt(A^2 - x^2) dif x = 2 m omega (pi A^2) / 2 = pi m omega (2 E) / (m omega^2) = (2 pi E) / omega $
  です。途中の積分は、半径$A$の半円の面積$pi A^2 slash 2$です。$J = (n + 1 slash 2) h$から
  $ E_n = (n + 1 / 2) (h omega) / (2 pi) = (n + 1 / 2) ℏ omega $
  です。

  #strong[(2)]　折り返し点は$plus.minus E slash F$で、左右対称なので
  $ J = 4 integral_0^(E slash F) sqrt(2 m (E - F x)) dif x = 4 dot 2 / 3 sqrt(2 m) E^(3 slash 2) / F = 8 / 3 sqrt(2 m) E^(3 slash 2) / F $
  です。$J = (n + 1 slash 2) h$から
  $ E_n = ((3 (n + 1 slash 2) h F) / (8 sqrt(2 m)))^(2 slash 3) $
  で、$E_n$は$(n + 1 slash 2)^(2 slash 3)$に比例します。間隔はおよそ$(2 slash 3) E_n slash (n + 1 slash 2)$で、$(n + 1 slash 2)^(-1 slash 3)$に比例して、$n$とともにせまくなります。

  古典的な周期は$T = upright(d) J slash upright(d) E = 4 sqrt(2 m E) slash F$で、エネルギーが高いほど長くなるので、間隔$h slash T$はせまくなります。2~つの見方は一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギーが$E$以下の状態は、$(n + 1 slash 2) h <= J(E)$を満たす$n = 0, 1, dots$で、その数は$J(E) slash h$にほぼ等しくなります。1~つの状態が相空間の面積$h$を占めるからです。#box[第35巻]で、相空間の体積を$h$で割って状態を数えたことの、1~次元での根拠です。
  ]
]

#answer("s10.2", [10.2], aim: [固い壁があるときの量子化の条件を導き、箱や重力の中の粒子のエネルギーを求められること。], back: [#box[第9節]ステップ5の接続公式])[
  #strong[(1)]　床で$phi = 0$なので、床からつないだ波は$sin Theta_0 = cos(Theta_0 - pi slash 2)$です。上の折り返し点からつないだ波は$cos(Theta_a - pi slash 4)$で、$Theta_0 + Theta_a = Phi$です。$theta = Theta_0 - pi slash 2$とおくと、$Theta_a - pi slash 4 = Phi - 3 pi slash 4 - theta$なので
  $ cos(Theta_a - pi / 4) = cos(Phi - (3 pi) / 4) cos theta + sin(Phi - (3 pi) / 4) sin theta $
  です。$cos theta$に比例するには$Phi - 3 pi slash 4 = k pi$（$k = 0, 1, dots$）が必要で、$n = k + 1$とおくと$Phi = (n - 1 slash 4) pi$です。

  #strong[(2)]　右の壁から測った位相を$Theta_L = (1 slash ℏ) integral_x^L p dif x'$とします。両側の壁からつないだ波は$sin Theta_0$と$sin Theta_L$で、$Theta_0 + Theta_L = Phi = p L slash ℏ$です。
  $ sin Theta_L = sin(Phi - Theta_0) = sin Phi cos Theta_0 - cos Phi sin Theta_0 $
  が$sin Theta_0$に比例するには$sin Phi = 0$、つまり$p L = n pi ℏ$です（$n = 0$では波動関数が0なので、$n = 1, 2, dots$）。$E_n = p^2 slash (2 m) = n^2 pi^2 ℏ^2 slash (2 m L^2)$で、無限井戸（#box[第38巻]#box[第7節]）の正確な値と一致します。

  箱の中では$p$が一定なので、WKB近似の形が正確な解になっているからです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#study-ref("read-9")[解説例「重力の上ではねる中性子」]で求めた高さを$ell$で割ると
  $ n = 2 : ((3 pi) / 2 times 7 / 4)^(2 slash 3) approx 4.08, quad n = 3 : ((3 pi) / 2 times 11 / 4)^(2 slash 3) approx 5.52 $
  です。$ell approx 5.87$~μmをかけて、高さは約24.0~μmと32.4~μmです。丸める前の値で比べるには、エアリー関数の零点の絶対値4.08795と5.52056に対する相対誤差を求めます。順に約0.15%と0.06%です。

  エネルギーは$m g ell approx 0.602$~peVをかけて、2.46~peVと3.32~peVです。
  ]
]

#answer("s10.3", [10.3], aim: [WKB近似の透過率を、四角い壁・放物線の壁・電場の中の原子に当てはめ、指数の部分の意味を説明できること。], back: [#box[第39巻]#box[第2節]の四角い壁の透過率])[
  #strong[(1)]　$E = V_0 slash 2$では$4 E (V_0 - E) = V_0^2$なので、正確な式は
  $ T = 1 / (1 + sinh^2 3) = 1 / (cosh^2 3) approx 1 / 101.4 approx 0.0099 $
  です。厚い壁の式は$16 times (1 slash 4) ee^(-6) = 4 ee^(-6) approx 0.0099$、WKB近似は$ee^(-6) approx 0.0025$です。WKB近似は4~倍小さく見積もりますが、$ee^(-6)$という指数の部分は同じです。

  4~倍の違いは、壁の端でポテンシャルが急に変わるために出る係数です。

  #strong[(2)]　折り返し点は$plus.minus x_0$（$x_0^2 = 2 (V_0 - E) slash (m omega^2)$）で、そのあいだで$kappa = (m omega slash ℏ) sqrt(x_0^2 - x^2)$です。
  $ integral_(-x_0)^(x_0) kappa dif x = (m omega) / ℏ (pi x_0^2) / 2 = (m omega) / ℏ pi / 2 (2 (V_0 - E)) / (m omega^2) = (pi (V_0 - E)) / (ℏ omega) $
  なので
  $ T approx exp(-(2 pi (V_0 - E)) / (ℏ omega)) $
  です。放物線の壁の正確な透過率は$1 slash (1 + ee^(2 pi (V_0 - E) slash (ℏ omega)))$で、指数が大きいとこの近似に一致し、てっぺん（$E = V_0$）では$1 slash 2$になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$W^(3 slash 2) = 13.6^(3 slash 2) approx 50.2$~eV#super[3/2]、$e cal(E) = 10$~eV/nmなので、指数は
  $ 4 / 3 times 5.12 times 50.2 / 10 approx 34 $
  で、$T approx ee^(-34) approx 2 times 10^(-15)$です。水素原子の正確な計算でも、電場が弱いうちは、指数の部分はこの値と同じになります。

  電場を強くすると、原子核の引力で壁は低くなり、約30~V/nm（原子の中の電場の強さ$e slash (4 pi epsilon_0 a_0^2) approx 514$~V/nmの6%ほど）で、壁のてっぺんが$-13.6$~eVまで下がって、壁がなくなります。
  ]
]
