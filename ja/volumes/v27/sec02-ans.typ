#import "/template/physics.typ": *

#ans-chapter([第2節　スツルム-リウヴィル問題])

#answer("s2.1", [2.1], aim: [$p = exp(integral B \/ A dif x)$ の手順で重みを見つけ、重みをつけた内積でなければ固有関数が直交しないことを、具体的な関数で確かめること。])[
  #strong[(1)]　$A = 1 - x^2$、$B = -x$ なので、$B \/ A = -x \/ (1 - x^2)$ です。$upright(d) ln(1 - x^2) \/ upright(d) x = -2 x \/ (1 - x^2)$ なので、$integral B \/ A dif x = (1 \/ 2) ln(1 - x^2)$ で
  $ p = sqrt(1 - x^2), quad mu = p / A = 1 / sqrt(1 - x^2), quad w = mu = 1 / sqrt(1 - x^2) $
  です。確かめると
  $ (sqrt(1 - x^2) y')' = sqrt(1 - x^2) y'' - (x y') / sqrt(1 - x^2) = ((1 - x^2) y'' - x y') / sqrt(1 - x^2) $
  で、もとの式の左の2つの項を $sqrt(1 - x^2)$ で割ったものです。

  #strong[(2)]　$A = x$、$B = 1 - x$ なので、$B \/ A = 1 \/ x - 1$、$integral B \/ A dif x = ln x - x$ です。
  $ p = x ee^(-x), quad mu = p / A = ee^(-x), quad w = ee^(-x) $
  です。確かめると、$(x ee^(-x) y')' = ee^(-x) (x y'' + (1 - x) y')$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$y = 1$ は、$y' = y'' = 0$ なので、$lambda = 0$ の式を満たします。$y = 2 x^2 - 1$ では、$y' = 4 x$、$y'' = 4$ なので
  $ (1 - x^2) times 4 - x times 4 x + 4 (2 x^2 - 1) = 4 - 4 x^2 - 4 x^2 + 8 x^2 - 4 = 0 $
  です。重みつきの内積は、$x = cos theta$ と置換します。$dif x = -sin theta dif theta$、$sqrt(1 - x^2) = sin theta$ なので
  $ integral_(-1)^1 (2 x^2 - 1) / sqrt(1 - x^2) dif x = integral_0^pi (2 cos^2 theta - 1) dif theta = integral_0^pi cos 2 theta dif theta = 0 $
  です。重みをつけないと、$integral_(-1)^1 (2 x^2 - 1) dif x = 4 \/ 3 - 2 = -2 \/ 3$ で、0になりません。
  ]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [周期の端の条件でも端の項が消えることと、0でない固有値では同じ固有値の固有関数が2つずつあること（固有値の重なり）を確かめること。])[
  #strong[(1)]　本文のステップ3で $p = 1$ とすると、$chevron.l f, -g'' chevron.r - chevron.l -f'', g chevron.r = -[overline(f) g' - overline(f)' g]_0^L$ です。$f(L) = f(0)$、$g'(L) = g'(0)$ なので、$x = L$ の $overline(f) g'$ は $x = 0$ の値と同じで、差は0です。$overline(f)' g$ も同じです。端の項は消え、エルミート演算子です。

  #strong[(2)]　$y = ee^(ii k x)$ なら $-y'' = k^2 y$ で、固有値は $k^2$ です。$y(L) = y(0)$ から $ee^(ii k L) = 1$、つまり $k = 2 pi n \/ L$（$n = 0, plus.minus 1, plus.minus 2, dots$）です。このとき $y'(L) = ii k ee^(ii k L) = ii k = y'(0)$ も成り立ちます。固有値は $(2 pi n \/ L)^2$ で、$n$ と $-n$ が同じ固有値です。

  #strong[(3)]　$n != n'$ なら
  $ integral_0^L overline(ee^(2 pi ii n x \/ L)) ee^(2 pi ii n' x \/ L) dif x = [L / (2 pi ii (n' - n)) ee^(2 pi ii (n' - n) x \/ L)]_0^L = L / (2 pi ii (n' - n)) (ee^(2 pi ii (n' - n)) - 1) = 0 $
  です。$n' = -n$ は同じ固有値ですが、この組も直交しています。
]
]

#pagebreak(weak:true)
#answer("s2.3", [2.3], aim: [重みが線密度になる例を手で解き、重みつきの直交性が変数を置きかえるとふつうの $sin$ の直交性に戻ることと、重みが欠かせないことを確かめること。])[
  #strong[(1)]　$xi = x + L$ なので、$x$ での微分は $xi$ での微分と同じです。$dif u \/ upright(d) xi = 1 \/ xi$ を使うと
  $ X' = 1 / 2 xi^(-1 \/ 2) sin beta u + xi^(1 \/ 2) beta cos beta u dot 1 / xi = xi^(-1 \/ 2) (1 / 2 sin beta u + beta cos beta u) $
  です。もう1回微分すると
  $ X'' = -1 / 2 xi^(-3 \/ 2) (1 / 2 sin beta u + beta cos beta u) + xi^(-3 \/ 2) (beta / 2 cos beta u - beta^2 sin beta u) = -(beta^2 + 1 / 4) X / xi^2 $
  です。$cos$ の項は打ち消し合います。$rho = rho_0 L^2 \/ xi^2$ なので
  $ T X'' + omega^2 rho X = X / xi^2 (-T (beta^2 + 1 / 4) + omega^2 rho_0 L^2) $
  で、$beta^2 + 1 \/ 4 = omega^2 rho_0 L^2 \/ T$ なら0です。

  #strong[(2)]　$x = 0$ では $xi = L$、$u = 0$ なので、$X = 0$ は自動的に成り立ちます。$x = L$ では $u = ln 2$ なので、$sin(beta ln 2) = 0$ から $beta_n = n pi \/ ln 2$（$n = 1, 2, dots$）です。
  $ omega_n = sqrt(T / (rho_0 L^2)) sqrt(((n pi) / (ln 2))^2 + 1 / 4) $
  です。$n = 1$ では、$omega_1 approx 4.56 sqrt(T \/ (rho_0 L^2))$ です。

  確かめとして、線密度の平均を求めると、$(1 \/ L) integral_0^L rho dif x = rho_0 \/ 2$ です。一様な線密度 $rho_0 \/ 2$ の弦なら
  $ omega_1 = pi sqrt((2 T) / (rho_0 L^2)) approx 4.44 sqrt(T / (rho_0 L^2)) $
  で、近い値になっています。

  #colbreak()
  #strong[確認問題 2.3　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$xi$ で積分すると、$X_m X_n rho = xi sin(beta_m u) sin(beta_n u) times rho_0 L^2 \/ xi^2$ なので
  $ integral_0^L X_m X_n rho dif x = rho_0 L^2 integral_L^(2 L) sin(beta_m u) sin(beta_n u) (dif xi) / xi = rho_0 L^2 integral_0^(ln 2) sin((m pi u) / (ln 2)) sin((n pi u) / (ln 2)) dif u $
  です（$dif u = upright(d) xi \/ xi$）。$v = pi u \/ ln 2$ とおくと、$(ln 2 \/ pi) integral_0^pi sin m v sin n v dif v$ の形で、$m != n$ なら0です。重みをつけないと、$dif x = upright(d) xi = xi dif u$ なので
  $ integral_0^L X_m X_n dif x = L^2 integral_0^(ln 2) ee^(2 u) sin(beta_m u) sin(beta_n u) dif u $
  で、$ee^(2 u)$ が残ります。$sin$ どうしの直交性をそのまま使えず、0になりません。$m = 1$、$n = 2$ で計算すると、およそ $-0.18 L^2$ です。
  ]
]
