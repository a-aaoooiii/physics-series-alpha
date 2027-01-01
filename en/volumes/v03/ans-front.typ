#import "/en/template/physics.typ": *

#ans-chapter([Solutions to Prerequisite Problems])

#answer([1], kind: [Prerequisite Problem], aim: [Product and chain rules for exponential, logarithmic, trigonometric, and hyperbolic functions.], back: [Volume 1, Section 3 (product and chain rules). Volume 2, Sections 2, 3, and 7 (exponential function and natural logarithm, derivatives of trigonometric functions, and hyperbolic functions). Applications begin in Section 1 and continue throughout this volume.])[
  #strong[(1)] The product rule with $(upright(e)^(-2 t))' = -2 upright(e)^(-2 t)$ and $(sin 3 t)' = 3 cos 3 t$ gives
  $ (upright(e)^(-2 t) sin 3 t)' = -2 upright(e)^(-2 t) sin 3 t + 3 upright(e)^(-2 t) cos 3 t = upright(e)^(-2 t) (3 cos 3 t - 2 sin 3 t). $

  #strong[(2)] With $u = 1 + t^2$, the chain rule gives $(ln u)' = u' \/ u = 2 t \/ (1 + t^2)$.

  #strong[(3)] The first derivative is $-omega sin (omega t - phi)$ and the second is $-omega^2 cos (omega t - phi)$, or $-omega^2$ times the original function.

  #strong[(4)] The chain rule gives $(sinh 3 t)' = 3 cosh 3 t$ because differentiating $sinh x = (upright(e)^x - upright(e)^(-x)) \/ 2$ gives $cosh x$.
]

#answer([2], kind: [Prerequisite Problem], aim: [Definite integrals from antiderivatives, integration by substitution, and integration by parts.], back: [Volume 1, Section 5 (fundamental theorem of calculus) and Volume 1, Section 6 (substitution and integration by parts). Volume 2, Section 2 (integral of $1 \/ x$ and natural logarithm). Applications in Sections 2 and 4.])[
  #strong[(1)] Since $(-upright(e)^(-k t) \/ k)' = upright(e)^(-k t)$,
  $ integral_0^T upright(e)^(-k t) dif t = [-upright(e)^(-k t) / k]_0^T = (1 - upright(e)^(-k T)) / k. $

  #strong[(2)] Set $u = 1 + 2 x$. Then $dif u = 2 dif x$. As $x$ increases from 0 to 1, $u$ increases from 1 to 3. Thus
  $ integral_0^1 (dif x) / (1 + 2 x) = 1 / 2 integral_1^3 (dif u) / u = 1 / 2 ln 3 approx 0.549. $

  #strong[(3)] With $F' = upright(e)^t$ and $G = t$, take $F = upright(e)^t$ and obtain $G' = 1$. Integration by parts gives
  $ integral_0^1 t upright(e)^t dif t = [t upright(e)^t]_0^1 - integral_0^1 upright(e)^t dif t = upright(e) - (upright(e) - 1) = 1. $
]

#answer([3], kind: [Prerequisite Problem], aim: [Polar form of a complex number, Euler's formula, complex roots of a quadratic, and two oscillations as a single $cos$.], back: [Volume 2, Section 6 (polar form) and Volume 2, Section 7 (Euler's formula and reduction to one $cos$). High school math covers the quadratic formula, addition formulas, and combining sinusoids. Applications in Sections 5–10.])[
  #strong[(1)] The modulus is $sqrt(1^2 + (sqrt(3))^2) = 2$. The conditions $cos theta = 1 \/ 2$ and $sin theta = -sqrt(3) \/ 2$ give $theta = -pi \/ 3$. Thus $1 - sqrt(3) ii = 2 upright(e)^(-ii pi \/ 3)$.

  #strong[(2)] Euler's formula $upright(e)^(ii theta) = cos theta + ii sin theta$ gives
  $ upright(e)^(ii pi \/ 2) = cos pi / 2 + ii sin pi / 2 = ii, quad upright(e)^(-ii pi) = cos pi - ii sin pi = -1. $

  #strong[(3)] The quadratic formula gives
  $ lambda = -1 plus.minus sqrt(1 - 10) = -1 plus.minus sqrt(-9) = -1 plus.minus 3 ii. $

  #strong[(4)] The addition formula gives
  $ a cos (t - phi) = a cos phi cos t + a sin phi sin t. $
  Hence $a cos phi = 1$ and $a sin phi = sqrt(3)$. Squaring and adding gives $a^2 = 4$, so $a = 2$. Since $cos phi = 1 \/ 2$ and $sin phi = sqrt(3) \/ 2$, the angle is $phi = pi \/ 3$. Thus $cos t + sqrt(3) sin t = 2 cos (t - pi \/ 3)$. The values $a$ and $phi$ are the modulus and argument of $1 + sqrt(3) ii = 2 upright(e)^(ii pi \/ 3)$.
]

#answer([4], kind: [Prerequisite Problem], aim: [Taylor expansion, linear approximation, and the small-angle approximation.], back: [Volume 2, Section 1 (linear approximation), Volume 2, Section 4 (Taylor expansion), and Volume 2, Section 8 (small-angle approximation). Applications in Sections 1, 5, 6, 8, and 11.])[
  #strong[(1)] Every derivative of $upright(e)^x$ equals $upright(e)^x$ and has value 1 at $x = 0$. Hence $upright(e)^x approx 1 + x + x^2 \/ 2$. The function $cos x$ equals 1 at $x = 0$. Its first derivative $-sin x$ vanishes there and its second derivative $-cos x$ equals $-1$. Thus $cos x approx 1 - x^2 \/ 2$.

  #strong[(2)] The linear approximation $(1 + x)^(-1 \/ 2) approx 1 - x \/ 2$ at $x = 0.04$ gives $1 \/ sqrt(1.04) approx 1 - 0.02 = 0.98$. The actual value is $0.98058 dots$.

  #strong[(3)] From $sin theta = theta - theta^3 \/ 6 + dots.c$, the relative error is approximately $(theta^3 \/ 6) \/ theta = theta^2 \/ 6$. An error of at most 0.01 requires approximately $theta^2 <= 0.06$. The magnitude of $theta$ is therefore at most about 0.24 rad, or $14 degree$.
]

#answer([5], kind: [Prerequisite Problem], aim: [Equation of motion, force from potential energy, and conservation of mechanical energy.], back: [Volume 1, Section 7 (equation of motion) and Volume 1, Section 10 (potential energy and conservation of mechanical energy). Applications in Sections 1–3, 5, and 11.])[
  #strong[(1)] The spring force is $-k x$, so $m x'' = -k x$.

  #strong[(2)] The force $-upright(d) U \/ upright(d) x = -(k \/ 2) times 2 x = -k x$ agrees with (1).

  #strong[(3)] At $x = A$ the speed is zero and the mechanical energy is $k A^2 \/ 2$. At $x = 0$ the potential energy vanishes. Thus $(1 \/ 2) m v^2 = (1 \/ 2) k A^2$ gives the speed $v = A sqrt(k \/ m)$.
]
