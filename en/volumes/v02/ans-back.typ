#import "/en/template/physics.typ": *

#ans-chapter([Solutions to End-of-Volume Problems])

#answer([1], kind: [End-of-Volume Problem], aim: [Estimating a value with linear approximation, and finding an upper bound on the error from the second derivative. Explaining from the definition of the derivative why the error approaches 0 faster than $h$. Calculating with relative changes how errors propagate.], back: [Section 1 (Steps 1, 3, and 4, the definition of linear approximation, the theorem “Error of the linear approximation,” the example “How measurement errors propagate”)])[
  #strong[(1)] Since $f'(x) = -1 \/ x^2$, we have $f'(2) = -1 \/ 4$, so
  $ 1 / 2.1 approx 1 / 2 - 1 / 4 times 0.1 = 0.475. $
  The second derivative $f''(x) = 2 \/ x^3$ is larger when $x$ is smaller. So in this interval it is largest at $x = 2$, and $M = 2 \/ 8 = 1 \/ 4$. The upper bound on the error is
  $ M / 2 h^2 = 1 / 8 times 0.1^2 = 0.00125. $
  (The true value is $1 \/ 2.1 = 0.47619 dots$, and the error is 0.00119.)

  #strong[(2)] Dividing the error by $h$ gives
  $ (f(a + h) - f(a) - f'(a) h) / h = (f(a + h) - f(a)) / h - f'(a). $
  By the definition of the derivative, the first term on the right-hand side approaches $f'(a)$ as $h -> 0$. So the whole expression approaches $f'(a) - f'(a) = 0$. The error approaches 0 even after we divide it by $h$, which means that it approaches 0 faster than $h$.

  #strong[(3)] Since $g$ is proportional to $ell T^(-2)$, the resulting value of $g$ is $1.005 times 0.998^(-2)$ times the true value. From $(1 + x)^r approx 1 + r x$ we get $0.998^(-2) = (1 - 0.002)^(-2) approx 1 + 0.004$, so
  $ 1.005 times 1.004 = 1 + 0.005 + 0.004 + 0.00002 approx 1.009. $
  (We can ignore 0.00002, the product of the two small numbers.) The resulting value of $g$ is about 0.9% larger than the true value. In the box “Related topics” of Section 1, we left one topic to Volume 4: the general form of linear approximation for a function of two variables. Here, the factor for $g$ is a product of two parts, the factor for $ell$ and the factor for $T$ to the power $-2$. So we can calculate it by using the approximation for one quantity, $(1 + x)^r approx 1 + r x$, twice.
]

#answer([2], kind: [End-of-Volume Problem], aim: [Deriving the product property of the natural logarithm from its definition as an integral. Differentiating the exponential function as an inverse function. Writing $upright(e)$ as a limit. Showing that a quantity must have a certain form when its rate of change is proportional to the quantity itself, and calculating a half-life.], back: [Section 2 (Steps 1, 2, and 3, the definition of the natural logarithm, the definition of Euler's number and the exponential function, the examples “Finding the numerical value of $upright(e)$” and “The decay of radioactive nuclei and the half-life”)])[
  #strong[(1)] Splitting the interval of integration at $a$ gives
  $ ln (a b) = integral_1^(a b) (dif t) / t = integral_1^a (dif t) / t + integral_a^(a b) (dif t) / t. $
  In the second integral, substitute $t = a s$. Then $dif t = a dif s$, and as $t$ goes from $a$ to $a b$, $s$ goes from 1 to $b$. So
  $ integral_a^(a b) (dif t) / t = integral_1^b (a dif s) / (a s) = integral_1^b (dif s) / s = ln b. $
  Therefore $ln (a b) = ln a + ln b$.

  #strong[(2)] The exponential function is the inverse function of the natural logarithm, so $ln (upright(e)^x) = x$. From (1),
  $ ln (upright(e)^a upright(e)^b) = ln upright(e)^a + ln upright(e)^b = a + b = ln upright(e)^(a + b). $
  Since $(ln x)' = 1 \/ x > 0$, the function $ln$ always increases. So if two positive numbers have the same value of $ln$, they are equal. Therefore $upright(e)^a upright(e)^b = upright(e)^(a + b)$.

  To find the derivative, differentiate both sides of $ln (upright(e)^x) = x$ with respect to $x$. We have $(ln y)' = 1 \/ y$ (from the fundamental theorem of calculus), so the chain rule gives
  $ 1 / (upright(e)^x) dot (upright(e)^x)' = 1. $
  Therefore $(upright(e)^x)' = upright(e)^x$.

  #strong[(3)] Let $h = 1 \/ n$. Since $ln 1 = 0$,
  $ n ln (1 + 1 / n) = (ln (1 + h) - ln 1) / h. $
  As $n -> infinity$, we have $h -> 0$, so this expression approaches the derivative of $ln x$ at $x = 1$, which is $1 \/ 1 = 1$. Now write $(1 + 1 \/ n)^n = upright(e)^(n ln (1 + 1 \/ n))$. The exponent approaches 1, and the exponential function varies smoothly. So $(1 + 1 \/ n)^n$ approaches $upright(e)^1 = upright(e)$.

  #strong[(4)] By the product rule and $N' = -lambda N$,
  $ (N upright(e)^(lambda t))' = N' upright(e)^(lambda t) + N lambda upright(e)^(lambda t) = (-lambda N + lambda N) upright(e)^(lambda t) = 0. $
  The derivative is always 0, so $N upright(e)^(lambda t)$ is constant. It is equal to its value at $t = 0$, which is $N(0)$. Therefore $N(t) = N(0) upright(e)^(-lambda t)$ is the only possible form.

  Since $1 \/ 8 = (1 \/ 2)^3$, 12 days are three half-lives, and the half-life $T_(1 \/ 2)$ is 4 days. From $upright(e)^(-lambda T_(1 \/ 2)) = 1 \/ 2$,
  $ lambda = (ln 2) / T_(1 \/ 2) = 0.693 / 4 approx 0.17. $
  The unit is 1/day. Here $lambda$ is the rate at which the number decreases, divided by the number at that moment. This value is slightly different from the fraction of the nuclei that actually decays in one day, $1 - upright(e)^(-lambda) = 1 - 2^(-1 \/ 4) approx 0.16$.
]

#answer([3], kind: [End-of-Volume Problem], aim: [Deriving $sin h \/ h -> 1$ by comparing three areas. Differentiating $sin x$ with the definition of the derivative and an addition formula. Finding the derivative of $arctan$ as the derivative of an inverse function, and using it in an integral. Using an inverse trigonometric function to find the travel time of an object attached to a spring.], back: [Section 3 (Steps 1–4, Figure 3.1, the two limits, the derivatives of trigonometric functions, the derivatives and integrals of inverse trigonometric functions, the example “The travel time of an object attached to a spring”)])[
  #strong[(1)] Let O be the center, let A $= (1, 0)$ and P $= (cos h, sin h)$, and let T $= (1, tan h)$ be the point where the tangent line at A meets the straight line OP. Triangle OAP has base 1 and height $sin h$, so its area is $(1 \/ 2) sin h$. The area of the sector OAP is $(1 \/ 2) times 1^2 times h = h \/ 2$. Triangle OAT has base 1 and height $tan h$, so its area is $(1 \/ 2) tan h$. Triangle OAP is inside the sector, and the sector is inside triangle OAT. So
  $ 1 / 2 sin h < h / 2 < 1 / 2 tan h, quad "that is," quad sin h < h < tan h. $
  Dividing each side by $sin h > 0$ gives $1 < h \/ sin h < 1 \/ cos h$. Taking reciprocals, we get
  $ cos h < (sin h) / h < 1. $
  As $h -> 0$, we have $cos h -> 1$. So $(sin h) \/ h$, which lies between $cos h$ and 1, also approaches 1. For $h < 0$, we use $sin (-h) \/ (-h) = sin h \/ h$. The value is the same as for the positive angle $-h$, so it also approaches 1.

  #strong[(2)] We have
  $ (sin (x + h) - sin x) / h = (sin x cos h + cos x sin h - sin x) / h = - sin x dot (1 - cos h) / h + cos x dot (sin h) / h $
  by the addition formula. As $h -> 0$, we have $(1 - cos h) \/ h -> 0$ and $(sin h) \/ h -> 1$, so the right-hand side approaches $cos x$. Therefore $(sin x)' = cos x$.

  #strong[(3)] The equation $y = arctan x$ means that $x = tan y$ ($-pi \/ 2 < y < pi \/ 2$). Differentiate both sides of $tan (arctan x) = x$ with respect to $x$. By the chain rule,
  $ 1 / (cos^2 y) dot y' = 1. $
  Since $1 \/ cos^2 y = 1 + tan^2 y = 1 + x^2$,
  $ (arctan x)' = 1 / (1 + x^2). $
  Therefore
  $ integral_0^1 (dif x) / (1 + x^2) = arctan 1 - arctan 0 = pi / 4. $

  #strong[(4)] While the object is moving in the positive direction ($0 <= x < A$), $v = omega sqrt(A^2 - x^2) > 0$. If we regard the time as a function of position, then $dif t \/ upright(d) x = 1 \/ v$. The time from $x = 0$ to $A \/ 2$ is
  $ integral_0^(A \/ 2) (dif x) / (omega sqrt(A^2 - x^2)) = 1 / omega [arcsin x / A]_0^(A \/ 2) = 1 / omega dot pi / 6 = pi / (6 omega). $
  At $x = A$ we have $v = 0$, and $1 \/ v$ grows without bound as $x$ approaches $A$. So we integrate up to a position $x$ just before $A$, and then let $x$ approach $A$. The graph of $arcsin (x \/ A)$ is connected all the way to $x = A$, so the time from $x = A \/ 2$ to $A$ is
  $ 1 / omega (arcsin 1 - arcsin 1 / 2) = 1 / omega (pi / 2 - pi / 6) = pi / (3 omega). $
  This is twice the time for the first half. The reason is the speed, $omega sqrt(A^2 - x^2)$. It is smaller when $x$ is closer to $A$, and it becomes 0 at $x = A$. The two distances are the same, but the object needs more time where it moves more slowly.
]

#answer([4], kind: [End-of-Volume Problem], aim: [Deriving the coefficients of a Taylor expansion from the condition that the derivatives match. Deriving the formula for the remainder with integration by parts. Finding a value with an expansion to second order, and estimating an upper bound on the error with the formula for the remainder. Showing with a second-order expansion that the force near a valley of the potential energy has the form of a spring force.], back: [Section 4 (Steps 1 and 2, the definition of Taylor expansion, Taylor's theorem, the common expansions, the examples “Checking with numbers” and “Near a valley of the potential energy”)])[
  #strong[(1)] We differentiate $p(x)$ repeatedly, $k$ times in all. For $j < k$, the terms with $(x - a)^j$ become 0. For $j = k$, the term $c_k (x - a)^k$ becomes $c_k k!$. For $j > k$, the terms still contain the factor $(x - a)^(j - k)$, so they are 0 at $x = a$. Therefore
  $ p^((k))(a) = k! c_k. $
  Setting this equal to $f^((k))(a)$ gives $c_k = f^((k))(a) \/ k!$.

  #strong[(2)] As a function whose derivative with respect to $s$ is 1, we choose $-(x - s)$ (we treat $x$ as a constant). Integration by parts gives
  $ integral_a^x f'(s) dot 1 dif s = [- (x - s) f'(s)]_a^x + integral_a^x (x - s) f''(s) dif s = (x - a) f'(a) + integral_a^x (x - s) f''(s) dif s. $
  (At $s = x$, we have $x - s = 0$.) In the integral that remains, we choose $-(x - s)^2 \/ 2$ as a function whose derivative with respect to $s$ is $x - s$. Integrating by parts once more, we get
  $ integral_a^x (x - s) f''(s) dif s &= [- (x - s)^2 / 2 f''(s)]_a^x + integral_a^x (x - s)^2 / 2 f'''(s) dif s \
    &= (f''(a)) / 2 (x - a)^2 + integral_a^x (x - s)^2 / 2 f'''(s) dif s. $
  By the fundamental theorem of calculus, $f(x) - f(a) = integral_a^x f'(s) dif s$. Combine the two results, and subtract $f'(a)(x - a)$ and $f''(a)(x - a)^2 \/ 2$ from both sides. The left-hand side becomes $R_2$, and we have the formula that we wanted.

  #strong[(3)] For $f(x) = ln (1 + x)$, we have $f'(x) = 1 \/ (1 + x)$ and $f''(x) = -1 \/ (1 + x)^2$. So $f(0) = 0$, $f'(0) = 1$, and $f''(0) = -1$, which gives
  $ ln (1 + x) approx x - x^2 / 2, quad ln 1.1 approx 0.1 - 0.005 = 0.095. $
  The third derivative $f'''(s) = 2 \/ (1 + s)^3$ is at most 2 for $0 <= s <= 0.1$. So we take $M = 2$, and
  $ |R_2| <= 2 / 3! times 0.1^3 approx 0.00033. $
  (The true value is $ln 1.1 = 0.09531 dots$, and the error is 0.00031.)

  #strong[(4)] The derivative is $U'(x) = -2 \/ x^3 + 2 \/ x^2 = 2 (x - 1) \/ x^3$. For $0 < x < 1$ we have $U' < 0$ ($U$ decreases), and for $x > 1$ we have $U' > 0$ ($U$ increases). So $U$ is smallest at $a = 1$, where $U(1) = 1 - 2 = -1$~J. From $U''(x) = 6 \/ x^4 - 4 \/ x^3$ we get $U''(1) = 2$. Since $U'(1) = 0$,
  $ U(x) approx U(1) + 1 / 2 U''(1)(x - 1)^2 = -1 + (x - 1)^2. $
  The force is
  $ F = - (dif U) / (dif x) approx -2 (x - 1). $
  It is proportional to the shift from $x = 1$, and its direction is opposite to the shift. It has the same form as the spring force $-k (x - 1)$ of a spring with spring constant $k = 2$~N/m.
]

#answer([5], kind: [End-of-Volume Problem], aim: [Deriving the sum of a geometric series and the condition for convergence from the partial sum. Explaining that a series does not always converge even if its terms approach 0. Finding the radius of convergence with the ratio test. Showing that the sum of a Taylor series is equal to the value of the function because the remainder approaches 0, and deciding what order is needed.], back: [Section 5 (Steps 1–4, the definition of the convergence of a series, geometric series, the ratio test, the definition of the radius of convergence, the example “$upright(e)^x$ equals its Taylor series”)])[
  #strong[(1)] Subtract $r S_n = r + r^2 + dots.c + r^(n + 1)$ from $S_n = 1 + r + dots.c + r^n$. This gives $(1 - r) S_n = 1 - r^(n + 1)$, so
  $ S_n = (1 - r^(n + 1)) / (1 - r). $
  If $|r| < 1$, then $r^(n + 1) -> 0$, so $S_n -> 1 \/ (1 - r)$. If $|r| >= 1$, then $|r^k| >= 1$, so the terms do not approach 0. If the series converged to a sum $S$, its terms $a_n = S_n - S_(n - 1)$ would approach $S - S = 0$. They do not, so the series does not converge.

  #strong[(2)] For $k <= x <= k + 1$ we have $1 \/ x <= 1 \/ k$, so $1 \/ k >= integral_k^(k + 1) dif x \/ x$. Adding these from $k = 1$ to $n$ gives
  $ 1 + 1 / 2 + dots.c + 1 / n >= integral_1^(n + 1) (dif x) / x = ln (n + 1). $
  Since $ln (n + 1)$ grows without bound as $n$ increases, the partial sums also grow without bound, and the series diverges. The terms must approach 0 for a series to converge, but this condition alone is not enough.

  #strong[(3)] Choose a number $q$ with $L < q < 1$. The ratio approaches $L$, so from a certain number $N$ on, $a_(k + 1) <= q a_k$ always holds. Using this inequality again and again, we get $a_(N + j) <= a_N q^j$ ($j = 0, 1, 2, dots$). So the sum of the terms from $a_N$ on is never larger than the sum of the geometric series, $a_N (1 + q + q^2 + dots.c) = a_N \/ (1 - q)$. Since the terms are positive, the partial sums keep increasing. They also never become larger than the fixed number $a_0 + dots.c + a_(N - 1) + a_N \/ (1 - q)$. Therefore the series converges.

  For a power series, the value that $|c_k \/ c_(k + 1)|$ approaches is the radius of convergence $R$.

  (a) Here $c_k = 1 \/ k$, and $|c_k \/ c_(k + 1)| = (k + 1) \/ k -> 1$, so $R = 1$.

  (b) Here $c_k = 1 \/ k!$, and $|c_k \/ c_(k + 1)| = (k + 1)! \/ k! = k + 1 -> infinity$, so $R = infinity$ (the series converges for every $x$).

  (c) Here $c_k = 2^k$, and $|c_k \/ c_(k + 1)| = 2^k \/ 2^(k + 1) = 1 \/ 2$, so $R = 1 \/ 2$.

  #strong[(4)] Use Taylor's theorem with $a = 0$ and $x = 1$:
  $ upright(e) = sum_(k=0)^n 1 / k! + R_n, quad |R_n| <= M / (n + 1)!. $
  Here $M$ is the largest value of $upright(e)^s$ for $0 <= s <= 1$, which is $upright(e) < 3$. So $|R_n| <= 3 \/ (n + 1)!$, which approaches 0 as $n -> infinity$. The partial sums approach $upright(e)$, so the sum of the series is $upright(e)$.

  We have $3 \/ (n + 1)! < 0.0005$ when $(n + 1)! > 6000$. Since $7! = 5040$ and $8! = 40320$, we need $n + 1 = 8$. In other words, we must add the terms up to $1 \/ 7!$ (order 7). The sum is then $2.71825 dots$, which agrees with $upright(e) = 2.71828 dots$ to three decimal places.
]

#answer([6], kind: [End-of-Volume Problem], aim: [Calculating with complex numbers: the four operations, conjugates, and absolute values. Multiplying in polar form as “the product of the absolute values and the sum of the arguments.” Finding $n$th powers and $n$th roots with De Moivre's theorem. Calculating a rotation in the plane by multiplication.], back: [Section 6 (Steps 1–3, the definition of the conjugate and the absolute value, the definition of polar form and the argument, the meaning of multiplication and division, De Moivre's theorem, the examples “Division,” “Rotation in the plane,” and “The $n$th roots of $1$”)])[
  #strong[(1)] The product is $z w = (1 + sqrt(3) ii)(1 - ii) = 1 - ii + sqrt(3) ii - sqrt(3) ii^2 = (1 + sqrt(3)) + (sqrt(3) - 1) ii$. For the division, multiply the numerator and the denominator by $overline(w) = 1 + ii$:
  $ z / w = ((1 + sqrt(3) ii)(1 + ii)) / ((1 - ii)(1 + ii)) = ((1 - sqrt(3)) + (1 + sqrt(3)) ii) / 2. $
  Also, $overline(z) = 1 - sqrt(3) ii$ and $|z| = sqrt(1 + 3) = 2$. In the complex plane, $z$ is the point $(1, sqrt(3))$, $w$ is the point $(1, -1)$, and $overline(z)$ is the point $(1, -sqrt(3))$ (the reflection of $z$ across the real axis).

  #strong[(2)] For $z$, we have $|z| = 2$, $cos theta = 1 \/ 2$, and $sin theta = sqrt(3) \/ 2$, so the argument is $pi \/ 3$. For $w$, we have $|w| = sqrt(2)$, $cos theta = 1 \/ sqrt(2)$, and $sin theta = -1 \/ sqrt(2)$, so the argument is $-pi \/ 4$. Therefore
  $ z = 2 (cos pi / 3 + ii sin pi / 3), quad w = sqrt(2) (cos (- pi / 4) + ii sin (- pi / 4)). $
  Now multiply two complex numbers in polar form, $r (cos alpha + ii sin alpha)$ and $s (cos beta + ii sin beta)$. By the addition formulas, the product is
  $ r s ((cos alpha cos beta - sin alpha sin beta) + ii (sin alpha cos beta + cos alpha sin beta)) = r s (cos (alpha + beta) + ii sin (alpha + beta)). $
  So the absolute value is the product $r s$, and the argument is the sum $alpha + beta$. Therefore the absolute value of $z w$ is $2 sqrt(2)$, and its argument is $pi \/ 3 - pi \/ 4 = pi \/ 12$. From the result of (1),
  $ |z w|^2 = (1 + sqrt(3))^2 + (sqrt(3) - 1)^2 = (4 + 2 sqrt(3)) + (4 - 2 sqrt(3)) = 8. $
  This gives $|z w| = sqrt(8) = 2 sqrt(2)$, which agrees.

  #strong[(3)] By De Moivre's theorem, $z^6 = 2^6 (cos 2 pi + ii sin 2 pi) = 64$.

  Let $u = r (cos phi + ii sin phi)$. By De Moivre's theorem,
  $ u^4 = r^4 (cos 4 phi + ii sin 4 phi). $
  Since $-16 = 16 (cos pi + ii sin pi)$, we have $r^4 = 16$, so $r = 2$. We also have $4 phi = pi + 2 pi m$ ($m$ is an integer), so $phi = pi \/ 4 + m pi \/ 2$. The values $m = 0, 1, 2, 3$ give four different points:
  $ u = sqrt(2) + sqrt(2) ii, quad - sqrt(2) + sqrt(2) ii, quad - sqrt(2) - sqrt(2) ii, quad sqrt(2) - sqrt(2) ii. $

  #strong[(4)] To rotate by $120 degree$, multiply by $cos 120 degree + ii sin 120 degree = -1 \/ 2 + (sqrt(3) \/ 2) ii$:
  $ (sqrt(3) + ii)(- 1 / 2 + sqrt(3) / 2 ii) = - sqrt(3) / 2 + 3 / 2 ii - 1 / 2 ii + sqrt(3) / 2 ii^2 = - sqrt(3) + ii. $
  So the point after the rotation is $(-sqrt(3), 1)$. The distance from the origin is $sqrt(3 + 1) = 2$ both before and after the rotation.
]

#answer([7], kind: [End-of-Volume Problem], aim: [Deriving Euler's formula from the series, and reading it as a point on the unit circle. Writing trigonometric functions with exponential functions to derive a formula. Finding the equation that the real part satisfies by differentiating a complex exponential function. Deriving the properties of the hyperbolic functions from their definitions, and finding a value of the inverse function.], back: [Section 7 (Steps 1–4, Euler's formula, the derivative of the complex exponential function, the definition of the hyperbolic functions, the examples “The triple-angle formula” and “The inverse function of $sinh$, and an application to integrals,” Problem 7.3)])[
  #strong[(1)] Since $ii^2 = -1$, $ii^3 = -ii$, and $ii^4 = 1$,
  $ upright(e)^(ii theta) = 1 + ii theta - theta^2 / 2! - ii theta^3 / 3! + theta^4 / 4! + ii theta^5 / 5! - dots.c. $
  Separating the real part and the imaginary part gives
  $ upright(e)^(ii theta) = (1 - theta^2 / 2! + theta^4 / 4! - dots.c) + ii (theta - theta^3 / 3! + theta^5 / 5! - dots.c) = cos theta + ii sin theta. $
  (The expressions in parentheses are the series of $cos theta$ and $sin theta$.) Since $|upright(e)^(ii theta)| = sqrt(cos^2 theta + sin^2 theta) = 1$, the number $upright(e)^(ii theta)$ is the point with argument $theta$ on the unit circle in the complex plane.

  #strong[(2)] Expand the cube, using $upright(e)^(ii theta) upright(e)^(-ii theta) = 1$:
  $ cos^3 theta = 1 / 8 (upright(e)^(3 ii theta) + 3 upright(e)^(ii theta) + 3 upright(e)^(-ii theta) + upright(e)^(-3 ii theta)) = 1 / 8 (2 cos 3 theta + 6 cos theta) = (cos 3 theta + 3 cos theta) / 4. $
  (We used $upright(e)^(ii phi) + upright(e)^(-ii phi) = 2 cos phi$.)

  #strong[(3)] Let $lambda = -1 + 2 ii$. Then $z' = lambda z$ and $z'' = lambda^2 z$. Since $lambda^2 = 1 - 4 ii + 4 ii^2 = -3 - 4 ii$,
  $ lambda^2 + 2 lambda + 5 = (-3 - 4 ii) + (-2 + 4 ii) + 5 = 0, $
  so
  $ z'' + 2 z' + 5 z = (lambda^2 + 2 lambda + 5) z = 0. $
  The real part of $z = upright(e)^(-t) (cos 2 t + ii sin 2 t)$ is $x(t) = upright(e)^(-t) cos 2 t$. The derivative of the real part is the real part of the derivative, and the coefficients 1, 2, and 5 are real numbers. Therefore
  $ x'' + 2 x' + 5 x = op("Re") (z'' + 2 z' + 5 z) = 0. $

  #strong[(4)] From the definitions,
  $ cosh^2 x - sinh^2 x = (upright(e)^(2 x) + 2 + upright(e)^(-2 x)) / 4 - (upright(e)^(2 x) - 2 + upright(e)^(-2 x)) / 4 = 4 / 4 = 1. $
  Since $(upright(e)^(-x))' = -upright(e)^(-x)$, we get $(cosh x)' = (upright(e)^x - upright(e)^(-x)) \/ 2 = sinh x$.

  The equation $sinh x = 3 \/ 4$ means $upright(e)^x - upright(e)^(-x) = 3 \/ 2$. Let $u = upright(e)^x > 0$. Then $u - 1 \/ u = 3 \/ 2$, and multiplying both sides by $2 u$ gives
  $ 2 u^2 - 3 u - 2 = (2 u + 1)(u - 2) = 0. $
  Since $u > 0$, we have $u = 2$, so $x = ln 2$. (This agrees with $op("arsinh") (3 \/ 4) = ln (3 \/ 4 + 5 \/ 4) = ln 2$.)
]

#answer([8], kind: [End-of-Volume Problem], aim: [Finding the coefficients of an expansion from derivatives. Showing that the small-angle approximation turns the equation of motion of a pendulum into the equation of simple harmonic motion, and finding the period. Estimating the error of an approximation with the next term of the expansion. Finding the form of a relation, and finding a mistake in a formula, by dimensional analysis. Judging from an order-of-magnitude estimate whether we may use an approximation.], back: [Section 4 (the common expansions), Section 8 (Steps 1–3, the definition of the small-angle approximation, the paragraph on the error of the approximation, the definition of dimension and dimensional analysis, the example “Can we ignore air resistance?”, Problems 8.1–8.3)])[
  #strong[(1)] The expansion to second order is
  $ f(x) approx f(0) + f'(0) x + (f''(0)) / 2! x^2. $
  For $sin x$, we have $f(0) = 0$, $f'(0) = cos 0 = 1$, and $f''(0) = -sin 0 = 0$, so $sin x approx x$. For $upright(e)^x$, we have $f(0) = f'(0) = f''(0) = 1$, so $upright(e)^x approx 1 + x + x^2 \/ 2$. For $(1 + x)^r$, the derivatives are $f'(x) = r (1 + x)^(r - 1)$ and $f''(x) = r (r - 1)(1 + x)^(r - 2)$. So $f(0) = 1$, $f'(0) = r$, and $f''(0) = r (r - 1)$, which gives
  $ (1 + x)^r approx 1 + r x + (r (r - 1)) / 2 x^2. $

  #strong[(2)] Dividing both sides by $m ell$ gives $theta'' = -(g \/ ell) sin theta$. With the small-angle approximation $sin theta approx theta$, this becomes
  $ theta'' = - g / ell theta. $
  This is the equation of simple harmonic motion with $omega^2 = g \/ ell$, and the period is $T = 2 pi \/ omega = 2 pi sqrt(ell \/ g)$. For $T = 2.0$~s, the length must be
  $ ell = g (T / (2 pi))^2 = 9.8 times (2.0 / (2 pi))^2 approx 0.99 "m". $

  #strong[(3)] Since $sin theta = theta - theta^3 \/ 6 + dots.c$, the relative error is
  $ (theta - sin theta) / (sin theta) approx (theta^3 \/ 6) / theta = theta^2 / 6 = 0.09 / 6 = 0.015, $
  which is about 1.5%.

  #strong[(4)] Let $T = C m^a ell^b g^c$. Since $[m] = "M"$, $[ell] = "L"$, and $[g] = "L" "T"^(-2)$,
  $ "T"^1 = "M"^a "L"^b ("L" "T"^(-2))^c = "M"^a "L"^(b + c) space "T"^(-2 c). $
  Comparing the exponents gives $a = 0$, $b + c = 0$, and $-2 c = 1$. So $c = -1 \/ 2$ and $b = 1 \/ 2$. Therefore $T = C sqrt(ell \/ g)$ (from (2), $C = 2 pi$).

  On the other hand, $[g \/ ell] = "L" "T"^(-2)\/"L" = "T"^(-2)$, so the dimension of $sqrt(g \/ ell)$ is $"T"^(-1)$. This does not match the dimension of the period, $"T"$. Therefore $T = 2 pi sqrt(g \/ ell)$ is wrong.

  #colbreak()
  #strong[(5)] The magnitude of the air resistance is
  $ rho r^2 v^2 = 1.2 times 0.033^2 times 50^2 approx 3.3 "N", $
  and the gravitational force is $m g = 0.058 times 9.8 approx 0.57$~N. The air resistance is about six times the gravitational force. Because it is larger than the gravitational force, we cannot ignore it.
]
