#import "/template/physics.typ": *

#ans-chapter([第8節　ボルン近似])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [グリーン関数から積分の形の方程式が出ること、極のずらし方で波の向きが決まること、ボルン近似が使える条件の見積もり方を確かめること。], back: [#study-ref("qin5")[入口テスト5]の留数定理])[
  #strong[(1)]　$nabla^2$は$bold(r)$にはたらき、$bold(r)'$は積分の変数なので
  $ (nabla^2 med + med k^2) psi = 0 - integral (-delta^3 (bold(r) - bold(r)')) U(bold(r)') psi(bold(r)') dif V' = U(bold(r)) psi(bold(r)) $
  です。

  #strong[(2)]　分母が0になるのは$q = plus.minus q_-$、$q_- = sqrt(k^2 - ii epsilon) approx k - ii epsilon slash (2 k)$で、$q_-$は実軸の少し下、#h(1.2pt)$-q_-$は少し上にあります。上半分の大きな半円で閉じると、内側の極は$-q_-$だけで、留数は
  $ (-q_-) ee^(-ii q_- r) / (-2 q_-) = ee^(-ii q_- r) / 2 -> ee^(-ii k r) / 2 $
  です。積分は$pi ii ee^(-ii k r)$なので、$G = (1 slash (4 pi^2 r)) (1 slash ii) pi ii ee^(-ii k r) = ee^(-ii k r) slash (4 pi r)$です。時間の因子$ee^(-ii omega t)$をかけると$ee^(-ii (k r + omega t))$で、中心へ集まる波です。

  #strong[(3)]　$k -> 0$で$G_+ (-bold(r)') -> 1 slash (4 pi r')$なので、原点での散乱された波は
  $ -integral U(bold(r)') / (4 pi r') dif V' = -1 / (4 pi) integral_0^infinity U / r' 4 pi r'^2 dif r' = -(2 m) / ℏ^2 integral_0^infinity r V dif r $
  です。井戸では$integral_0^a r (-V_0) dif r = -V_0 a^2 slash 2$なので、大きさは$m V_0 a^2 slash ℏ^2$です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [中心力のボルン近似の式で、井戸とガウス型のポテンシャルの散乱振幅を計算し、角度による分布を読めること。], back: [#box[第7節]ステップ3の微分断面積、#box[第2巻]#box[第4節]のテイラー展開])[
  #strong[(1)]　部分積分で
  $ integral_0^a r sin q r dif r = [-(r cos q r) / q]_0^a + 1 / q integral_0^a cos q r dif r = (sin q a - q a cos q a) / q^2 $
  です。したがって
  $ f = -(2 m) / (ℏ^2 q) (-V_0) (sin q a - q a cos q a) / q^2 = (2 m V_0) / ℏ^2 (sin q a - q a cos q a) / q^3 $
  です。

  #strong[(2)]　$x = q a$が小さいとき、$sin x - x cos x approx (x - x^3 slash 6) - x (1 - x^2 slash 2) = x^3 slash 3$なので、$f -> (2 m V_0 slash ℏ^2) a^3 slash 3$です。$2 m V_0 a^2 slash ℏ^2 = 0.50$なら$f = 0.50 a slash 3 approx 0.17 a$です。遅い粒子では$f$は向きによらないので、$sigma = 4 pi f^2 = 4 pi a^2 slash 36 approx 0.35 a^2$です。

  #strong[(3)]　$f = -(m slash (2 pi ℏ^2)) pi^(3 slash 2) b^3 V_0 ee^(-q^2 b^2 slash 4)$なので、$dif sigma slash upright(d) Omega prop ee^(-q^2 b^2 slash 2)$です。真正面（$q = 0$）の$1 slash ee$になるのは$q b = sqrt(2)$のときで、$2 k b sin(theta slash 2) = sqrt(2)$から
  $ sin theta / 2 = sqrt(2) / 20 approx 0.0707, quad theta approx 8.1 degree $
  です。速い粒子ほど、散乱は前の向きに集まります。
]
]

#answer("s8.3", [8.3], aim: [遮蔽されたクーロン力の断面積を計算し、遮蔽の影響が小さな角だけで目立つことと、水素原子の散乱振幅を確かめること。], back: [#box[第7節]ステップ3の微分断面積])[
  #strong[(1)]　$upright(d) (q^2) = 2 k^2 sin theta dif theta$なので、帯の立体角は$2 pi sin theta dif theta = pi upright(d) (q^2) slash k^2$です。$Q = q^2$は0から$4 k^2$までなので
  $ sigma = pi / k^2 ((2 m kappa) / ℏ^2)^2 integral_0^(4 k^2) (dif Q) / (Q + 1 slash a^2)^2 = pi / k^2 ((2 m kappa) / ℏ^2)^2 (a^2 - a^2 / (1 + 4 k^2 a^2)) $
  です。かっこの中は$4 k^2 a^4 slash (1 + 4 k^2 a^2)$なので、$sigma = 16 pi m^2 kappa^2 a^4 slash (ℏ^4 (1 + 4 k^2 a^2))$です。$a -> infinity$では$sigma approx 4 pi m^2 kappa^2 a^2 slash (ℏ^4 k^2)$で、発散します。#box[第7巻]で見た、クーロン力の全体の断面積が無限大になることと同じです。

  #colbreak()
  #strong[確認問題8.3　解答の続き]

  #strong[(2)]　ラザフォードの式との比は
  $ (q^2 / (q^2 + 1 slash a^2))^2 = ((q^2 a^2) / (q^2 a^2 + 1))^2 $
  です。これが$1 slash 2$になるのは$q^2 a^2 slash (q^2 a^2 + 1) = 1 slash sqrt(2)$、つまり$q^2 a^2 = sqrt(2) + 1 approx 2.41$、$q a approx 1.55$のときです。$sin(theta slash 2) = q a slash (2 k a) approx 0.0777$なので、$theta approx 8.9 degree$です。これより大きな角では、遮蔽の影響はわずかです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r V = -(e^2 slash (4 pi epsilon_0)) ee^(-b r) (1 + r slash a_0)$（$b = 2 slash a_0$）なので
  $ integral_0^infinity r V sin q r dif r = -e^2 / (4 pi epsilon_0) (q / (b^2 + q^2) + (2 b q) / (a_0 (b^2 + q^2)^2)) = -e^2 / (4 pi epsilon_0) (q (8 slash a_0^2 + q^2)) / (4 slash a_0^2 + q^2)^2 $
  です（$b^2$と$2 b slash a_0$は、どちらも$4 slash a_0^2$）。ここで$x=q^2 a_0^2$とします。分子と分母に$a_0^4$をかけると、最後の分数は$q a_0^2 (8 + x) slash (4 + x)^2$です。

  $m e^2 slash (4pi epsilon_0 ℏ^2)=1 slash a_0$を使い、#h(1.2pt)$-2m slash (ℏ^2 q)$をかけると$f=2a_0 (8+x) slash (4+x)^2$です。$q a_0 = 4$（$x = 16$）では$f = 2 a_0 times 24 slash 400 = 0.120 a_0$で、ラザフォードの値$2 a_0 slash 16 = 0.125 a_0$の0.96~倍です。この角では、遮蔽の影響はわずかです。
  ]
]
