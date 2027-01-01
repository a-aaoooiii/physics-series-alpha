#import "/template/physics.typ": *

#ans-chapter([第4節　シュタルク効果])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [パリティと$hat(L)_z$との交換関係から、0になる行列要素を見抜き、残った行列要素を動径の積分で計算できること。], back: [#box[第41巻]#box[第7節]の水素原子の動径関数])[
  #strong[(1)]　$psi_(2 1 0)$はパリティ$-$なので、$|psi_(2 1 0)|^2$は$bold(r) -> -bold(r)$で変わらず、$z$は符号が変わります。積分の中身$z |psi_(2 1 0)|^2$は奇関数なので、全空間の積分は0です。

  #strong[(2)]　$[hat(L)_z, z] = 0$をはさむと
  $ 0 = chevron.l psi_(n l m)|(hat(L)_z z - z hat(L)_z)|psi_(n' l' m') chevron.r = (m - m') ℏ chevron.l psi_(n l m)|z|psi_(n' l' m') chevron.r $
  です。$m != m'$なら、行列要素は0です。

  #strong[(3)]　角度の積分は、ステップ3と同じ$integral Y_(1 0) cos theta thin Y_(0 0) dif Omega = 1 slash sqrt(3)$です。動径の積分は、$R_(2 1) R_(1 0) r^3 dif r = (a_0 slash sqrt(6)) rho^4 ee^(-3 rho slash 2) dif rho$なので、$j = 4$、$beta = 3 slash 2$として
  $ integral_0^infinity R_(2 1) R_(1 0) r^3 dif r = a_0 / sqrt(6) times (4!) / (3 slash 2)^5 = a_0 / sqrt(6) times (24 times 32) / 243 = (256 a_0) / (81 sqrt(6)) $
  です。$1 slash sqrt(3)$をかけて、$z_(2 1 0) = 256 a_0 slash (81 sqrt(18)) = (128 sqrt(2) slash 243) a_0 approx 0.745 a_0$です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [1~次と2~次のシュタルク効果の大きさを、実際の電場で見積もって比べ、永久双極子の向きとエネルギーの関係を説明できること。])[
  #strong[(1)]　電荷$e$を電位差1~Vにわたって動かすときの仕事の大きさが1~eVです。まず電場に長さをかけて電位差を求めます。
  $ 3 a_0 cal(E) = 3 times 5.29 times 10^(-11) times 10^7 "V" approx 1.59 times 10^(-3) "V" $
  したがって、上がる側のエネルギーのずれは
  $ 3 e cal(E) a_0 = 3 times 1.0 times 10^7 "V/m" times 5.29 times 10^(-11) "m" times e approx 1.6 times 10^(-3) "eV" $
  です。

  #strong[(2)]　基底状態の補正は電場の2乗に比例します。分極率の単位から、最初に得られる値はジュール単位です。
  $ Delta E=-frac(alpha cal(E)^2,2)=-frac(7.4 times 10^(-41) times 10^14,2) "J" = -3.7 times 10^(-27) "J" $
  1~eVにあたるジュール数で割ると、約$-2.3 times 10^(-8)$~eVです。大きさの比は
  $ frac(2.3 times 10^(-8),1.6 times 10^(-3)) approx 1.4 times 10^(-5) $
  で、(1)の約7万分の1です。

  #strong[(3)]　パリティから対角成分は2つとも0です。非対角成分はどちらも$-3a_0$で、状態の差をとったために負の符号がつきます。

  $chevron.l z chevron.r = (chevron.l 2 0 0|z|2 0 0 chevron.r - 2 chevron.l 2 0 0|z|2 1 0 chevron.r + chevron.l 2 1 0|z|2 1 0 chevron.r) slash 2 = -(-3 a_0) = 3 a_0$です。電子が$+z$の側に寄るので、双極子モーメント$-e chevron.l bold(r) chevron.r$は$-z$の向き、つまり電場と逆向きです。逆向きの双極子のエネルギー$-bold(p) dot bold(cal(E)) = +3 e a_0 cal(E)$は正なので、準位は上がります。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [1~次の状態の補正から誘起される双極子を計算して分極率の式を確かめ、和の見積もりに使った$chevron.l z^2 chevron.r$を求められること。], back: [#study-ref("qin3")[入口テスト3]の動径積分、#box[第1節]ステップ4の状態の補正])[
  #strong[(1)]　$cal(E)$の1~次までとると、$c_k$の2乗の項は落ちて
  $ chevron.l -e z chevron.r approx -e sum_k 2 c_k z_k = -2 e sum_k (e cal(E) z_k^2) / (E_1 - E_k) = 2 e^2 sum_k z_k^2 / (E_k - E_1) cal(E) = alpha cal(E) $
  です（$chevron.l psi_(1 0 0)|z|psi_(1 0 0) chevron.r = 0$）。

  #strong[(2)]　$|psi_(1 0 0)|^2 = ee^(-2 r slash a_0) slash (pi a_0^3)$なので
  $ chevron.l r^2 chevron.r = 4 / a_0^3 integral_0^infinity r^4 ee^(-2 r slash a_0) dif r = 4 / a_0^3 times (4!) / (2 slash a_0)^5 = 3 a_0^2 $
  です。球対称なので$chevron.l x^2 chevron.r = chevron.l y^2 chevron.r = chevron.l z^2 chevron.r$で、和が$chevron.l r^2 chevron.r$なので$chevron.l z^2 chevron.r = a_0^2$です。

  #strong[(3)]　ずれの割合は
  $ (4.5 - 2.96) / 4.5 approx 0.34, quad (5.33 - 4.5) / 4.5 approx 0.18 $
  で、下からの2.96は約34%小さく、上からの5.33は約18%大きくなっています。
]
]
