#import "/en/template/physics.typ": *

#ans-chapter([Section 6: Techniques of Integration])

#answer([6.1], aim: [Noticing that the integrand is a function of an inner function, multiplied by the derivative of that inner function, and then substituting. Rewriting both $dif t$ and the interval of integration in terms of $u$.])[
  #strong[(1)] Set $u = 2 t + 1$. Then $dif u = 2 dif t$, that is, $dif t = (1 \/ 2) dif u$, so
  $ integral (2 t + 1)^3 dif t = 1 / 2 integral u^3 dif u = u^4 / 8 + C = (2 t + 1)^4 / 8 + C. $
  As a check, we differentiate the result and get $(1 \/ 8) dot 4 (2 t + 1)^3 dot 2 = (2 t + 1)^3$ again.

  #strong[(2)] Set $u = 1 + t^2$. Then $dif u = 2 t dif t$, that is, $t dif t = (1 \/ 2) dif u$. At $t = 0$ we have $u = 1$, and at $t = 2$ we have $u = 5$, so
  $ integral_0^2 t (1 + t^2)^(-2) dif t = 1 / 2 integral_1^5 u^(-2) dif u = 1 / 2 [- 1 / u]_1^5 = 1 / 2 (- 1 / 5 + 1) = 2 / 5. $

  #strong[(3)] Set $u = t + 1$. Then $t = u - 1$ and $dif t = upright(d) u$. At $t = 0$ we have $u = 1$, and at $t = 3$ we have $u = 4$.
  We also need an antiderivative of $u^(3 \/ 2)$. Differentiating $u^(5 \/ 2) = u dot u^(3 \/ 2)$ with the product rule gives $u^(3 \/ 2) + u dot (3 \/ 2) u^(1 \/ 2) = (5 \/ 2) u^(3 \/ 2)$, so one antiderivative of $u^(3 \/ 2)$ is $(2 \/ 5) u^(5 \/ 2)$. Then
  $ integral_0^3 t sqrt(t + 1) dif t = integral_1^4 (u - 1) sqrt(u) dif u = integral_1^4 (u^(3 \/ 2) - u^(1 \/ 2)) dif u = [2 / 5 u^(5 \/ 2) - 2 / 3 u^(3 \/ 2)]_1^4. $
  Since $4^(5 \/ 2) = 32$ and $4^(3 \/ 2) = 8$, the value at $u = 4$ is $64 \/ 5 - 16 \/ 3 = 112 \/ 15$. The value at $u = 1$ is $2 \/ 5 - 2 \/ 3 = -4 \/ 15$. Taking the difference, we get
  $ integral_0^3 t sqrt(t + 1) dif t = 112 / 15 - (- 4 / 15) = 116 / 15. $
]

#answer([6.2], aim: [Integration by parts with $t$, the factor that becomes simpler when we differentiate it, taken as $G$. Checking that another method (integration by substitution) gives the same value.])[
  #strong[(1)] Set $G = t$ and $F' = (1 - t)^4$. Then $F = -(1 - t)^5 \/ 5$. (When we differentiate this $F$, the derivative of the inner function $1 - t$ gives a factor $-1$, and we get back $(1 - t)^4$.) Since $G' = 1$,
  $ integral_0^1 t (1 - t)^4 dif t &= [- (t (1 - t)^5) / 5]_0^1 - integral_0^1 (- (1 - t)^5 / 5) dif t \
    &= 0 + 1 / 5 integral_0^1 (1 - t)^5 dif t = 1 / 5 [- (1 - t)^6 / 6]_0^1 = 1 / 5 (0 - (- 1 / 6)) = 1 / 30. $
  The boundary term is 0 at both ends, because $(1 - t)^5 = 0$ at $t = 1$, and the factor $t$ is 0 at $t = 0$.

  #strong[(2)] Set $u = 1 - t$. Then $t = 1 - u$ and $dif t = -upright(d) u$. At $t = 0$ we have $u = 1$, and at $t = 1$ we have $u = 0$. So
  $ integral_0^1 t (1 - t)^4 dif t = integral_1^0 (1 - u) u^4 (-upright(d) u) = integral_0^1 (u^4 - u^5) dif u = 1 / 5 - 1 / 6 = 1 / 30, $
  which agrees with (1).
]

#answer([6.3], aim: [Using the formula that gives the position from the acceleration in one integration, with a concrete acceleration. Checking the formula against the result of integrating twice. Seeing that the weight $t - s$ is the remaining time, during which the increase in velocity keeps having an effect.])[
  #strong[(1)] Since $x_0 = v_0 = 0$, we have $x(t) = integral_0^t (t - s)(2 - s) dif s$. We treat $t$ as a constant during the integration. Expanding the parentheses gives $(t - s)(2 - s) = 2 t - t s - 2 s + s^2$, so
  $ x(t) = [2 t s - (t s^2) / 2 - s^2 + s^3 / 3]_(s = 0)^(s = t) = 2 t^2 - t^3 / 2 - t^2 + t^3 / 3 = t^2 - t^3 / 6. $
  This agrees with the result of integrating twice in Section 5.

  #strong[(2)] Since $a(1) = 2 - 1 = 1 space "m/s"^2$, the velocity increases by $1 times 0.01 = 0.01$~m/s during these 0.01 s. This increase in velocity has an effect during all of the remaining $4 - 1 = 3$~s, so the position shifts by about $(t - s) a(s) Delta s = 3 times 1 times 0.01 = 0.03$~m. The factor $(t - s)$ is the remaining time, during which the increase in velocity keeps having an effect. For increases in velocity of the same size, an earlier one has an effect for a longer time before time $t$, so it shifts the position more.
]
