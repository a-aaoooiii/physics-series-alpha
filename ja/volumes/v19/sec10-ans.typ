#import "/template/physics.typ": *

#ans-chapter([第10節　磁気双極子])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [回る電荷を円電流の集まりに分けて、磁気モーメントを足し合わせること。磁気モーメントと角運動量の比が $q \/ (2 M)$ になることを、広がった物体でも確かめること。])[
  #strong[(1)]　$z$ 軸からの角が $theta$ から $theta + dif theta$ の細い輪は、半径 $R sin theta$、幅 $R dif theta$ なので、面積は $2 pi R^2 sin theta dif theta$ で、電荷は
  $ (Q) / (4 pi R^2) times 2 pi R^2 sin theta dif theta = Q / 2 sin theta dif theta $
  です。球は1秒あたり $omega \/ (2 pi)$ 回まわるので、輪の電流は $dif I = (Q omega \/ (4 pi)) sin theta dif theta$ です。輪が囲む円の面積は $pi R^2 sin^2 theta$ で、磁気モーメントは $+z$ の向き（$Q > 0$、$omega > 0$ のとき）なので、足し合わせて
  $ m = integral_0^pi (Q omega) / (4 pi) sin theta times pi R^2 sin^2 theta dif theta = (Q omega R^2) / 4 integral_0^pi sin^3 theta dif theta = (Q omega R^2) / 3 $
  です。$integral_0^pi sin^3 theta dif theta = integral_(-1)^1 (1 - u^2) dif u = 4 \/ 3$（$u = cos theta$）を使いました。

  #strong[(2)]　$L = (2 \/ 3) M R^2 omega$ なので
  $ Q / (2 M) L = Q / (2 M) times 2 / 3 M R^2 omega = (Q omega R^2) / 3 = m $
  で、向きも同じ $+z$ です。電荷と質量が同じように広がっていれば、どの部分でも比は $q \/ (2 M)$ なので、全体でも同じ比になります。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [一方の双極子の磁場を、軸の上と真ん中の平面の式で求め、もう一方のエネルギー $-bold(m) dot bold(B)$ から、引き合うか反発するかを判断すること。])[
  #strong[(1)]　双極子2は、双極子1の軸の上にあります。そこでの磁場は $bold(m)_1$ と同じ向きで、大きさ $(mu_0 \/ 4 pi)(2 m_1 \/ d^3)$ です。$bold(m)_2$ も同じ向きなので
  $ U = -bold(m)_2 dot bold(B)_1 = -mu_0 / (4 pi) (2 m_1 m_2) / d^3 $
  です。$d$ が小さいほど $U$ が低いので、引き合います（棒磁石を N 極と S 極が向き合うように1列に並べた形）。

  #strong[(2)]　双極子2は、双極子1の真ん中の平面にあります。そこでの磁場は $bold(m)_1$ と逆向きで、大きさ $(mu_0 \/ 4 pi)(m_1 \/ d^3)$ です。$bold(m)_2$ は $bold(m)_1$ と同じ向きなので
  $ U = -bold(m)_2 dot bold(B)_1 = mu_0 / (4 pi) (m_1 m_2) / d^3 $
  です。$d$ が小さいほど $U$ が高いので、反発します（棒磁石を同じ向きに横に並べた形）。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [円運動する電荷の電流と面積から磁気モーメントを求め、角運動量との比が $e \/ (2 M)$（$M$ は電子の質量）になることを、数値で確かめること。])[
  #strong[(1)]　$m = e v r \/ 2$ なので
  $ m = (1.6 times 10^(-19) times 2.2 times 10^6 times 5.3 times 10^(-11)) / 2 approx 9.3 times 10^(-24) "A" dot "m"^2 $
  です。

  #strong[(2)]　$L = M v r = 9.1 times 10^(-31) times 2.2 times 10^6 times 5.3 times 10^(-11) approx 1.06 times 10^(-34)$~J·s です。比は
  $ m / L = (9.3 times 10^(-24)) / (1.06 times 10^(-34)) approx 8.8 times 10^10 "C/kg" $
  で、$e \/ (2 M) = 1.6 times 10^(-19) \/ (2 times 9.1 times 10^(-31)) approx 8.8 times 10^10$~C/kg と一致します（電子は負の電荷なので、$bold(m)$ と $bold(L)$ は逆向きです）。
]
]
