#import "/en/template/physics.typ": *

#ans-chapter([Section 1: Linear Approximation])

#answer([1.1], aim: [Using the linear approximation with a center $a$ chosen where the values are quick to calculate. Finding an upper bound on the error from the second derivative, and comparing it with the actual error.])[
  #strong[(1)] We have $f(8) = 2$. The derivative is $f'(x) = (1 \/ 3) x^(-2 \/ 3)$. Since $8^(2 \/ 3) = (8^(1 \/ 3))^2 = 4$,
  $ f'(8) = 1 / 3 times 1 / 4 = 1 / 12. $
  With $h = 0.24$, we get
  $ root(3, 8.24) approx 2 + 0.24 / 12 = 2.02. $
  To find an upper bound on the error, we use $f''(x) = -(2 \/ 9) x^(-5 \/ 3)$. The larger $x$ is, the smaller $|f''|$ is. So, on the interval $8 <= x <= 8.24$, the largest value of $|f''|$ is at $x = 8$, and $M = (2 \/ 9) times (1 \/ 32) = 1 \/ 144$ (because $8^(5 \/ 3) = 2^5 = 32$). Therefore
  $ |"error"| <= 1 / 2 times 1 / 144 times 0.24^2 = 0.0576 / 288 = 0.0002. $
  The true value is $2.01980 dots$, so the size of the actual error is $0.000197$, which is within this upper bound.

  #strong[(2)] Take $f(x) = 1 \/ x$, $a = 1$, and $h = -0.02$. Then $f(1) = 1$, and $f'(x) = -1 \/ x^2$ gives $f'(1) = -1$. So $1 \/ 0.98 approx 1 + (-1)(-0.02) = 1.02$ (the true value is $1.020408 dots$). You get the same answer from $(1 + x)^(-1) approx 1 - x$ with $x = -0.02$.

  #strong[(3)] The line is the tangent line at the point $(8, 2)$, whose equation is $y = 2 + (x - 8) \/ 12$, and we read its height at $x = 8.24$. There the height is $2 + 0.24 \/ 12 = 2.02$, the same as the value in (1). Near $x = 8$, the tangent line and the curve almost overlap. So we used the height of the tangent line in place of the height of the curve, $root(3, 8.24)$.
]

#answer([1.2], aim: [Rewriting an expression in the form $(1 + x)^r$, and reading off $x$ and $r$.])[
  #strong[(1)] We write $sqrt(1.02) = (1 + 0.02)^(1 \/ 2) approx 1 + (1 \/ 2) times 0.02 = 1.01$ (the true value is $1.009950 dots$).

  #strong[(2)] We write $1 \/ 1.03^3 = (1 + 0.03)^(-3) approx 1 - 3 times 0.03 = 0.91$ (the true value is $0.915141 dots$).

  #strong[(3)] We write $1 \/ sqrt(1 - 0.06) = (1 + (-0.06))^(-1 \/ 2) approx 1 + (-1 \/ 2) times (-0.06) = 1.03$ (the true value is $1.031421 dots$).
]

#answer([1.3], aim: [Estimating a small change with $Delta y approx f'(x) Delta x$. For a formula in the form of a power, the relative change is “the power $times$ the original relative change.”])[
  #strong[(1)] The height is $h = (1 \/ 2) times 9.8 times 3.0^2 = 44.1$~m. Since $dif h \/ upright(d) t = g t = 9.8 times 3.0 = 29.4$~m/s, the error in the time, $Delta t = 0.1$~s, causes an error in the height of
  $ Delta h approx 29.4 times 0.1 approx 2.9 "m". $
  As a fraction of the height, this is $2.94 \/ 44.1 approx 0.067$, or about 6.7%. We can also use the fact that $h$ is proportional to $t^2$: the relative error is $2 times (0.1 \/ 3.0) approx 6.7$%, which is the same.

  #strong[(2)] The kinetic energy $(1 \/ 2) m v^2$ is proportional to $v^2$. So, when $v$ increases by 1%, the kinetic energy increases by about $2 times 1 = 2$%.
]

#answer([1.4], aim: [Finding an upper bound on the error from the theorem, and checking it against a direct calculation of the error.])[
  #strong[(1)] We have $f'(x) = -1 \/ (1 + x)^2$ and $f''(x) = 2 \/ (1 + x)^3$. When $x >= 0$, we have $(1 + x)^3 >= 1$, so $|f''(x)| <= 2$. Using the theorem with $M = 2$, we find that the error is at most $(2 \/ 2) x^2 = x^2$.

  #strong[(2)] With a common denominator, the error is
  $ 1 / (1 + x) - (1 - x) = (1 - (1 - x)(1 + x)) / (1 + x) = (1 - (1 - x^2)) / (1 + x) = x^2 / (1 + x). $
  When $x >= 0$, we have $1 + x >= 1$, so the error is at most $x^2$, which agrees with the result of (1).
]
