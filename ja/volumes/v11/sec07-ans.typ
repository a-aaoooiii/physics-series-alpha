#import "/template/physics.typ": *

#ans-chapter([第7節　波のエネルギー])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [正弦波のエネルギー密度と仕事率の時間平均を、数値で求めること。仕事率が振幅の2乗に比例することを使うこと。])[
  #strong[(1)]　$v = sqrt(40 \/ (1.0 times 10^(-3)))$~m/s $= 200$~m/s、$omega = 2 pi times 100 approx 628$~rad/s です。
  $ chevron.l e chevron.r = 1 / 2 rho omega^2 a^2 = 1 / 2 times 1.0 times 10^(-3) times 628^2 times (2.0 times 10^(-3))^2 "J/m" approx 7.9 times 10^(-4) "J/m" $
  で、$chevron.l P chevron.r = v chevron.l e chevron.r approx 200 times 7.9 times 10^(-4)$~W $approx 0.16$~W です。

  #strong[(2)]　$chevron.l P chevron.r$ は $a^2$ に比例するので、2倍にするには振幅を $sqrt(2)$ 倍の、およそ 2.8~mm にします。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [仕事率が $sqrt(rho S)$ に比例し、速さが $1 \/ sqrt(rho)$ に比例することを、比で読むこと。])[
  $chevron.l P chevron.r = (1 \/ 2) sqrt(rho S) omega^2 a^2$ で、$S$、$omega$、$a$ が同じなので、仕事率の比（重い弦／軽い弦）は $sqrt(4 rho \/ rho) = 2$ です。速さは $v = sqrt(S \/ rho)$ なので、比は $1 \/ sqrt(4) = 1 \/ 2$ です。

  重い弦では、波は遅いのに、同じ振幅で2倍のエネルギーを運びます。エネルギー密度 $(1 \/ 2) rho omega^2 a^2$ が4倍になるからです。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [はじめの形のエネルギーを直接求めることと、モードごとのエネルギーの和として求めることが、一致するのを確かめること。])[
  #strong[(1)]　はなす直前は静止しているので、エネルギーはポテンシャルエネルギーだけです。傾きは、左半分で $2 h \/ L$、右半分で $-2 h \/ L$ なので、折れ曲がる中央の1点を除いて $(partial u \/ partial x)^2 = 4 h^2 \/ L^2$ で
  $ E = integral_0^L 1 / 2 S (4 h^2) / L^2 dif x = (2 S h^2) / L $
  です。

  #strong[(2)]　時刻0では、各モードは止まった位置にあり（$q'_n = 0$）、$q_n = A_n$ なので
  $ E_n = (rho L) / 4 omega_n^2 A_n^2 $
  です。奇数の $n$ で $A_n^2 = 64 h^2 \/ (n^4 pi^4)$、$omega_n^2 = n^2 pi^2 v^2 \/ L^2$ なので、$rho v^2 = S$ を使って
  $ E_n = (rho L) / 4 dot (n^2 pi^2 v^2) / L^2 dot (64 h^2) / (n^4 pi^4) = (16 S h^2) / (pi^2 L) dot 1 / n^2 $
  です（偶数の $n$ では0）。和は
  $ sum E_n = (16 S h^2) / (pi^2 L) (1 + 1 / 3^2 + 1 / 5^2 + dots.c) = (16 S h^2) / (pi^2 L) dot pi^2 / 8 = (2 S h^2) / L $
  で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [定在波で、節のあいだのエネルギーが保存されることを、積分と、流れが0であることの両方で確かめること。])[
  #strong[(1)]　速度と傾きは
  $ (partial u) / (partial t) = -2 a omega sin k x sin omega t, quad (partial u) / (partial x) = 2 a k cos k x cos omega t $
  です。$0 <= x <= pi \/ k$ で $integral sin^2 k x dif x = integral cos^2 k x dif x = pi \/ (2 k)$ なので
  $ E = 1 / 2 rho (4 a^2 omega^2 sin^2 omega t) pi / (2 k) + 1 / 2 S (4 a^2 k^2 cos^2 omega t) pi / (2 k) = (pi a^2) / k (rho omega^2 sin^2 omega t + S k^2 cos^2 omega t) $
  です。$S k^2 = rho v^2 k^2 = rho omega^2$ なので、$E = pi a^2 rho omega^2 \/ k$ で、時刻によりません。

  #strong[(2)]　節（$sin k x = 0$）では $partial u \/ partial t = 0$ なので、$P = -S (partial u \/ partial x)(partial u \/ partial t) = 0$ です。区間の両端の流れがいつも0なので、ステップ4の式から、区間のエネルギーは変わりません。
]
]
