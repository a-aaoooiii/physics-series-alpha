#import "/template/physics.typ": *

#ans-chapter([第12節　振動とフーリエ積分])

#answer("s12.1", [12.1], aim: [1階の系でも、極が下半分にあることから因果律が出ること。$1 \/ abs(omega)$ でしか小さくならないときに、ジョルダンの補題が要ること。])[
  #strong[(1)]　$x(t) = integral tilde(x) upright(e)^(-upright(i) omega t) dif omega \/ 2 pi$ を入れると、$dot(x)$ は $-upright(i) omega tilde(x)$ になるので、$(-upright(i) omega + gamma) tilde(x) = tilde(F)$ です。$chi(omega) = 1 \/ (gamma - upright(i) omega)$ です。分母が0になるのは $omega = gamma \/ upright(i) = -upright(i) gamma$ で、下半分にある1位の極です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$gamma - upright(i) omega = -upright(i)(omega + upright(i) gamma)$ と書くと、$omega = -upright(i) gamma$ での $chi upright(e)^(-upright(i) omega t)$ の留数は
  $ (upright(e)^(-upright(i) (-upright(i) gamma) t))/(-upright(i)) = upright(i) upright(e)^(-gamma t) $
  です（$1 \/ (-upright(i)) = upright(i)$）。

  $t < 0$ なら上半分で閉じます。上半分には極がないので、$G(t) = 0$ です。

  $t > 0$ なら下半分で閉じ、時計回りなので
  $ G(t) = 1/(2 pi) (-2 pi upright(i)) dot upright(i) upright(e)^(-gamma t) = upright(e)^(-gamma t) $
  です。合わせて $G(t) = theta(t) upright(e)^(-gamma t)$ です。

  半円に沿う積分：半円の上では $|chi| = 1 \/ abs(gamma - upright(i) omega) <= 1 \/ (R - gamma)$ で、$R -> infinity$ で0に近づきます。いっぽう半円の長さは $pi R$ なので、$M L$ の見積もりは $pi R \/ (R - gamma) -> pi$ で、0に近づくことを示せません。

  そこで、第11節のジョルダンの補題を使います。どちらの半円でも $R>gamma$ なら $|chi|$ の最大値は $1 \/ (R - gamma)$ 以下です。この上限は $R -> infinity$ で0に近づくので、$t < 0$（$k = -t > 0$、上で閉じる）でも $t > 0$（$k = -t < 0$、下で閉じる）でも、半円に沿う積分は0に近づきます。
  ]
]

#pagebreak(weak:true)
#answer("s12.2", [12.2], aim: [遅延グリーン関数が、運動方程式と、インパルスが決める初期条件を満たすこと。])[
  #strong[(1)]　オイラーの公式から、$G = A (upright(e)^(lambda_+ t) - upright(e)^(lambda_- t)) \/ (2 upright(i))$（$A = 1 \/ (m omega_1)$、$lambda_(plus.minus) = -gamma \/ 2 plus.minus upright(i) omega_1$）と書けます。$upright(e)^(lambda t)$ の形の項が方程式を満たすかどうかは、$lambda^2 + gamma lambda + omega_0^2 = 0$ かどうかで決まります（第3巻の特性方程式）。$lambda = lambda_+$ を入れると
  $ (gamma^2/4 - upright(i) gamma omega_1 - omega_1^2) + (-gamma^2/2 + upright(i) gamma omega_1) + omega_0^2 = -gamma^2/4 - omega_1^2 + omega_0^2 = 0 $
  です（$omega_1^2 = omega_0^2 - gamma^2 \/ 4$）。もう1つの $lambda$ でも同じなので、両方の項が方程式を満たし、その差の $G$ も満たします。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$G(0) = sin 0 \/ (m omega_1) = 0$ です。微分すると
  $ dot(G) = upright(e)^(-gamma t \/ 2)/(m omega_1) (-gamma/2 sin omega_1 t + omega_1 cos omega_1 t) $
  で、$t$ が正の側から0に近づくと $omega_1 \/ (m omega_1) = 1 \/ m$ です。

  理由：運動方程式 $m dot.double(x) + m gamma dot(x) + m omega_0^2 x = delta(t)$ を、$t = -epsilon$ から $epsilon$ まで積分します。左辺の1つ目は $m (dot(x)(epsilon) - dot(x)(-epsilon))$ です。2つ目と3つ目は、$x$ と $dot(x)$ が有限なので、幅 $2 epsilon$ の積分は $epsilon -> 0$ で0に近づきます。

  右辺はデルタ関数の積分で1です。$t < 0$ では静止していた（$dot(x)(-epsilon) = 0$）ので、$m dot(x)(0^+) = 1$、つまり $dot(G)(0^+) = 1 \/ m$ です。力積1が、運動量 $m dot(x)$ を1だけ増やしたのです。
  ]
]

#block(breakable:false)[
#answer("s12.3", [12.3], aim: [極が上下どちらにあるかは、$upright(e)^(-upright(i) omega t)$ と $upright(e)^(+upright(i) omega t)$ のどちらの約束を使うかしだいだが、因果律はどちらの約束でも同じように出てくること。])[
  #strong[(1)]　$dot(x)$ が $+upright(i) omega tilde(x)$ になるので、$(-omega^2 + upright(i) gamma omega + omega_0^2) m tilde(x) = tilde(F)$、応答関数は
  $ chi(omega) = 1/(m (omega_0^2 - omega^2 + upright(i) gamma omega)) $
  です。$omega_1=sqrt(omega_0^2-gamma^2 \/ 4)$ とします。分母が0になるのは $omega^2 - upright(i) gamma omega - omega_0^2 = 0$ のときで、$omega = plus.minus omega_1 + upright(i) gamma \/ 2$ です。極は#strong[上半分]にあります。時間因子が $upright(e)^(-upright(i) omega t)$ の場合の極 $plus.minus omega_1 - upright(i) gamma \/ 2$ とくらべると、実部 $plus.minus omega_1$ は同じで、虚部の符号だけが逆です。

  虚部の大きさ $gamma \/ 2$ は振動が弱まる速さで、$gamma = 0$ なら、どちらの約束でも極は実軸の上の $plus.minus omega_0$ に来ます。

  どちらの約束でも、極を実軸から離しているのは減衰 $gamma$ です。

  #strong[(2)]　今度は $|upright(e)^(upright(i) omega t)| = upright(e)^(-omega_i t)$ なので、$t < 0$ なら $omega_i < 0$（下半分）で小さくなり、下で閉じます。下半分には極がないので、$G(t) = 0$（$t < 0$）です。$t > 0$ では上で閉じて、上半分の極の留数から減衰振動が出ます。極の位置と閉じる側が両方とも入れかわるので、結果の因果律は変わりません。どちらの約束を使うかを、いつもはっきりさせておくことが大切です（このシリーズは $upright(e)^(-upright(i) omega t)$ の約束です）。
]
]
