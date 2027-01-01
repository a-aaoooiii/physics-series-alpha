#import "/template/physics.typ": *

#ans-chapter([第1節　時間に依存する摂動論])

#answer("s1.1", [1.1], aim: [展開の係数の式を導き、一定の摂動の遷移確率と、短い時間での形を求められること。])[
  #strong[(1)]　$ii ℏ$をかけて微分すると
  $ ii ℏ (upright(d)) / (upright(d) t) (c_n ee^(-ii E_n t slash ℏ)) = (ii ℏ dot(c)_n + E_n c_n) ee^(-ii E_n t slash ℏ) $
  です。右辺の$hat(H)_0$の項は$sum_n E_n c_n ee^(-ii E_n t slash ℏ) |n chevron.r$で、左辺の$E_n c_n$の項と打ち消しあいます。残りに左から$chevron.l m|$をかけると、$chevron.l m|n chevron.r = delta_(m n)$から
  $ ii ℏ dot(c)_m ee^(-ii E_m t slash ℏ) = sum_n c_n ee^(-ii E_n t slash ℏ) V_(m n) $
  で、$ee^(ii E_m t slash ℏ)$をかけると、右辺にはエネルギー差による位相だけが残ります。
  $ ii ℏ dot(c)_m=sum_n V_(m n) (t) ee^(ii omega_(m n) t) c_n (t) $

  #strong[(2)]　$ee^(ii omega t slash 2)$をくくり出すと
  $ ee^(ii omega t) - 1 = ee^(ii omega t slash 2) (ee^(ii omega t slash 2) - ee^(-ii omega t slash 2)) = 2 ii ee^(ii omega t slash 2) sin (omega t) / 2 $
  なので、大きさの2~乗は$4 sin^2 (omega t slash 2)$です。
  $ P_(i -> f) = abs(V_(f i))^2 / ℏ^2 (4 sin^2 (omega t slash 2)) / omega^2 = abs(V_(f i))^2 / ℏ^2 (sin^2 (omega t slash 2)) / (omega slash 2)^2 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega t slash 2$が小さいと$sin(omega t slash 2) approx omega t slash 2$なので、$P_(i -> f) approx abs(V_(f i))^2 t^2 slash ℏ^2$です。短い時間では、$omega$によらず、位相$ee^(ii omega t')$を1とみなした量$abs(V_(f i)) t slash ℏ$の2~乗になります。
  ]
]

#pagebreak(weak:true)
#answer("s1.2", [1.2], aim: [振動する摂動の1~次の係数を求め、2~準位のスピンの正確な式と比べて、1~次の近似が使える範囲を言えること。])[
  #strong[(1)]　$V_(f i) (t') ee^(ii omega_(f i) t') = W_(f i) ee^(ii (omega_(f i) - omega) t') + W_(f i)^dagger ee^(ii (omega_(f i) + omega) t')$です。$I(x)=integral_0^t ee^(ii x u) dif u$とおくと、$x != 0$では$I(x)=(ee^(ii x t)-1) slash (ii x)$、$x=0$では$I(0)=t$です。2つの項を別々に積分すると
  $ c_f = frac(W_(f i),ii ℏ) I(omega_(f i)-omega) + frac(W_(f i)^dagger,ii ℏ) I(omega_(f i)+omega) $
  です。

  #strong[(2)]　上向きは上の準位（$omega_(f i) = -omega_0$）なので、ステップ5の第2項の山で、分母は$omega_(f i) + omega = omega - omega_0$です。共鳴では1~次の近似の$P$は$abs(W_(f i)^dagger)^2 t^2 slash ℏ^2 = (omega_1 t slash 2)^2$です。正確な式$sin^2 (omega_1 t slash 2)$は、$omega_1 t slash 2$が小さいところで$(omega_1 t slash 2)^2$になり、一致します。たとえば$omega_1 t slash 2 = 0.3$では、$sin^2 0.3 approx 0.087$に対して$0.09$で、差は3%ほどです。1~次の近似が使えるのは、$t$が$1 slash omega_1$よりずっと短いとき（$P << 1$）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　第2項の山は$(abs(W_(f i)^dagger)^2 slash ℏ^2) sin^2 (Delta t slash 2) slash (Delta slash 2)^2$です（$omega_(f i) + omega = -Delta$で、2~乗すると同じ）。$sin^2 (Delta t slash 2) <= 1$なので、いちばん大きな値は
  $ abs(W_(f i)^dagger)^2 / ℏ^2 1 / (Delta slash 2)^2 = (omega_1 slash 2)^2 / (Delta slash 2)^2 = omega_1^2 / Delta^2 $
  です。正確な値$omega_1^2 slash (Delta^2 + omega_1^2)$は、$Delta >> omega_1$では分母の$omega_1^2$が無視できて$omega_1^2 slash Delta^2$になり、一致します。
  ]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [ガウス型のパルスの積分を計算し、遷移確率が最大になるパルスの長さと、長いパルスでの小ささを見積もれること。行列要素が0の状態へは、1~次では移らないと言えること。], back: [#box[第10巻]#box[第7節]のガウス関数のフーリエ変換、#box[第40巻]#box[第9節]の生成消滅演算子])[
  #strong[(1)]　$a = 1 slash tau^2$とおくと、#h(1.2pt)$integral ee^(-a t^2) ee^(ii omega t) dif t = sqrt(pi slash a) ee^(-omega^2 slash (4 a)) = sqrt(pi) tau ee^(-omega^2 tau^2 slash 4)$です。

  #strong[(2)]　$P_(0 -> 1)$は$tau^2 ee^(-omega^2 tau^2 slash 2)$に比例します。$tau$で微分すると
  $ (upright(d)) / (upright(d) tau) (tau^2 ee^(-omega^2 tau^2 slash 2)) = (2 tau - omega^2 tau^3) ee^(-omega^2 tau^2 slash 2) $
  なので、$tau = sqrt(2) slash omega$で最大になります。

  #strong[(3)]　比は
  $ (10^2 ee^(-50)) / (1^2 ee^(-1 slash 2)) = 100 ee^(-49.5) approx 3 times 10^(-20) $
  です。パルスの長さ$tau$が振動の周期$2 pi slash omega$の1.6~倍ほど（$omega tau = 10$）になるだけで、遷移はほとんど起きません。

  #strong[(4)]　0です。$hat(x) |0 chevron.r = sqrt(ℏ slash (2 m omega)) |1 chevron.r$なので$chevron.l 2|hat(x)|0 chevron.r = 0$、つまり$V_(2 0) = 0$です。行列要素が0の状態へは、1~次では移りません。#h(1.2pt)$|2 chevron.r$へは、#h(1.2pt)$|1 chevron.r$を通る2~次で、はじめて移ります（深追い注意）。
]
]
