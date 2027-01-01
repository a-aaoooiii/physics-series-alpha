#import "/template/physics.typ": *

#ans-chapter([第6節　定常状態])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [定常状態が方程式を満たすことと、2~つの定常状態を足すと確率密度が振動することを確かめられること。])[
  #strong[(1)]　左辺は$ii ℏ partial psi slash partial t = ii ℏ (-ii E slash ℏ) psi = E psi$です。右辺は、$ee^(-ii E t slash ℏ)$が$x$によらないので
  $ (-ℏ^2 / (2 m) (dif^2 phi) / (dif x^2) + V phi) ee^(-ii E t slash ℏ) = E phi ee^(-ii E t slash ℏ) = E psi $
  です。左辺と同じ$E psi$になりました。

  #strong[(2)]　$phi_1$、$phi_2$は実数なので
  $ |psi|^2 = (phi_1 ee^(ii E_1 t slash ℏ) + phi_2 ee^(ii E_2 t slash ℏ))(phi_1 ee^(-ii E_1 t slash ℏ) + phi_2 ee^(-ii E_2 t slash ℏ)) $
  です。かっこを外し、$ee^(ii theta) + ee^(-ii theta) = 2 cos theta$を使うと
  $ |psi|^2 = phi_1^2 + phi_2^2 + 2 phi_1 phi_2 cos((E_2 - E_1) t / ℏ) $
  です。$phi_1 phi_2 != 0$の場所では、確率密度が角振動数$(E_2 - E_1) slash ℏ$で振動します。

  #strong[(3)]　振動数は$f = (E_2 - E_1) slash h = 10.2 slash (4.14 times 10^(-15))$~Hz $approx 2.46 times 10^15$~Hzです。同じ振動数の光の波長は$c slash f approx 1.22 times 10^(-7)$~m、つまり122~nmで、紫外線です。水素が実際に出す紫外線の1~本（121.6~nm）と合います。電荷の分布がこの振動数でゆれると、同じ振動数の光が出ると考えられ、$h f = E_2 - E_1$になります。
]
]

#answer("s6.2", [6.2], aim: [ガウス型の関数が、ばねのポテンシャルのエネルギー固有関数になることを微分で確かめ、遠くで0に近づく条件がエネルギーを決めることを説明できること。], back: [#study-ref("qin5")[入口テスト5]の調和振動子、第6節ステップ3])[
  #strong[(1)]　$phi' = -2 alpha x phi$、$phi'' = (4 alpha^2 x^2 - 2 alpha) phi$を入れると
  $ (-(2 ℏ^2 alpha^2) / m + (m omega^2) / 2) x^2 phi + (ℏ^2 alpha) / m phi = E phi $
  です。$phi$で割ると、右辺は定数$E$です。すべての$x$で成り立つには、$x^2$の係数が0で、残りが$E$に等しくなければなりません。

  $x^2$の係数から$alpha = plus.minus m omega slash (2 ℏ)$、残りから$E = ℏ^2 alpha slash m = plus.minus ℏ omega slash 2$です。$alpha < 0$（$E = -ℏ omega slash 2$）の$phi$は遠くで限りなく大きくなるので、遠くで0に近づくのは
  $ alpha = (m omega) / (2 ℏ), quad E = (ℏ^2 alpha) / m = (ℏ omega) / 2 $
  の組だけです。方程式だけならどちらの$E$にも解がありますが、遠くで0に近づく条件が$E$を1~つに決めます。

  #strong[(2)]　確率密度は$A^2 ee^(-2 alpha x^2)$です。指数の係数が2~倍になる点に注意して、ガウス積分を使います。
  $ 1=A^2 integral_(-infinity)^infinity ee^(-2 alpha x^2) dif x=A^2 sqrt(frac(pi,2 alpha)) $
  正の根を選ぶと、$A = (2 alpha slash pi)^(1 slash 4) = (m omega slash (pi ℏ))^(1 slash 4)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = m omega^2 x_"t"^2 slash 2$から$x_"t" = sqrt(2 E slash (m omega^2)) = sqrt(ℏ slash (m omega))$です。確率密度の比は
  $ (|phi(x_"t")|^2) / (|phi(0)|^2) = ee^(-2 alpha x_"t"^2) = ee^(-1) approx 0.37, quad 2 alpha x_"t"^2 = 2 dot (m omega) / (2 ℏ) dot ℏ / (m omega) = 1 $
  です。この基底状態では、確率密度は真ん中で最も大きく、折り返し点ではその0.37~倍です。

  折り返し点の近くで大きくなる古典的な分布（第34巻第2節）とは逆です。エネルギーの高い状態ほど、図6.1のように古典的な分布に近づきます。

  また、古典的な粒子が来られない$|x| > x_"t"$にも、粒子は見つかります。
  ]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [方程式の長さとエネルギーの目盛りを決め、中性子とボールで量子の効果がどれだけ違うかを説明できること。], back: [#study-ref("read-6")[解説例「床の上の中性子のエネルギー」]の床での境界条件と長さの単位])[
  #strong[(1)]　$x = ell s$なので、$x$での2~階微分は$s$での2~階微分の$1 slash ell^2$~倍です。方程式を$m g ell$で割ると
  $ -ℏ^2 / (2 m^2 g ell^3) (dif^2 phi) / (dif s^2) + s phi = epsilon phi $
  です。$ℏ^2 slash (2 m^2 g ell^3) = 1$、つまり$ell = (ℏ^2 slash (2 m^2 g))^(1 slash 3)$とすれば、$upright(d)^2 phi slash upright(d) s^2 = (s - epsilon) phi$になります。

  #strong[(2)]　$E_2 = 4.088 times 0.602 times 10^(-12)$~eV $approx 2.46 times 10^(-12)$~eVです。古典的に上がれる高さは$E_2 slash (m g) = 4.088 ell approx 24.0$~µmです。

  #strong[(3)]　$m = 0.10$~kgでは
  $ ell = ((1.055 times 10^(-34))^2 / (2 times 0.10^2 times 9.8))^(1 slash 3) "m" approx 3.8 times 10^(-23) "m" $
  です。とびとびの高さの間隔は、いちばん低い状態どうしでも$ell$ほど（上の状態ほど狭い）で、原子の大きさ（$10^(-10)$~m）よりはるかに小さいので、どんな測定でも区別できず、高さは連続に変わって見えます。
]
]
