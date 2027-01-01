#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [位置で変わる力の仕事を、定積分で計算できること。], back: [第1巻第9節の仕事と第2巻第2節の対数。この巻では第3節で、気体の仕事$-integral P dif V$に使います。])[
  #strong[(1)]　力が位置で変わるので、仕事は定積分です。
  $ W = integral_(1.0)^(3.0) a / x dif x = a [ln x]_(1.0)^(3.0) = 2.0 times ln 3 "J" approx 2.2 "J" $
  です。

  #strong[(2)]　積分の上端と下端が入れかわるので、符号が変わり、$-2.2$~Jです。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [変数分離で微分方程式を解き、初めの条件で定数を決められること。], back: [第3巻第2節（変数分離）。この巻では第4節で、断熱過程の式を導くのに使います。])[
  #strong[(1)]　$y > 0$のところで、両辺を$y$で割って$x$で積分すると
  $ integral (dif y) / y = -2 integral (dif x) / x, quad ln y = -2 ln x + C $
  です。$y = ee^C x^(-2)$で、$y(1) = 3$から$y = 3 slash x^2$です。

  #strong[(2)]　同じように$ln y = (1 slash 2) ln x + C$なので$y = ee^C x^(1 slash 2)$で、$y(4) = 2$から$ee^C = 1$、$y = sqrt(x)$です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [偏微分と、偏微分の順序交換を確かめ、全微分で小さな変化を見積もれること。], back: [第4巻第6・7節の偏微分と全微分、第2巻第1節の1次近似。この巻では第2・4・10節で使います。])[
  #strong[(1)]　$partial f slash partial x = 2 x y^3$、$partial f slash partial y = 3 x^2 y^2$です。さらに微分すると
  $ (partial) / (partial y) (2 x y^3) = 6 x y^2, quad (partial) / (partial x) (3 x^2 y^2) = 6 x y^2 $
  で、等しくなります。

  #strong[(2)]　$(2, 1)$で$partial f slash partial x = 4$、$partial f slash partial y = 12$なので
  $ Delta f approx 4 times 0.01 + 12 times (-0.02) = -0.20 $
  です。本当の変化は$2.01^2 times 0.98^3 - 4 approx -0.197$で、よく合っています。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [道に沿った線積分で仕事を計算し、仕事が道によるかどうかを、偏微分の条件と合わせて判定できること。], back: [第4巻第9・10節（線積分、保存力の条件）。この巻では第3節（仕事が道によること）と第8節（$upright(d)' Q slash T$が全微分になること）で使います。])[
  #strong[(1)]　道を$(x, y) = (t, t)$（$0 <= t <= 1$）と表すと、$dif x = upright(d) y = upright(d) t$なので
  $ W = integral_0^1 (t + 2 t) dif t = 3 / 2 "J" = 1.5 "J" $
  です。

  #strong[(2)]　$(0, 0)$から$(1, 0)$までは$y = 0$なので$F_x = 0$で、仕事は0です。$(1, 0)$から$(1, 1)$までは$x = 1$なので$F_y = 2$で、仕事は$2 times 1 = 2$~Jです。合計は2.0~Jです。

  #strong[(3)]　同じ始点と終点で仕事が違うので、保存力ではありません。偏微分の条件でも、$partial F_x slash partial y = 1$、$partial F_y slash partial x = 2$で、等しくありません。
]
]
