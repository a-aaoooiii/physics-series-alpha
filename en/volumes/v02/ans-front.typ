#import "/en/template/physics.typ": *

#ans-chapter([Solutions to Prerequisite Problems])

#answer([1], kind: [Prerequisite Problem], aim: [Using the chain rule, the quotient rule, and the derivative of $t^r$.], back: [Volume 1, Section 3 (the product, quotient, and chain rules; the derivative of $t^r$). This volume uses them in every section, starting with Section 1])[
  #strong[(1)] Let $u = t^2 + 1$. Then $(u^5)' = 5 u^4 dot u' = 5 (t^2 + 1)^4 dot 2 t = 10 t (t^2 + 1)^4$.

  #strong[(2)] By the quotient rule,
  $ (t / (1 + t^2))' = (1 dot (1 + t^2) - t dot 2 t) / (1 + t^2)^2 = (1 - t^2) / (1 + t^2)^2. $

  #strong[(3)] From $sqrt(1 + 2 t) = (1 + 2 t)^(1 \/ 2)$ we get the derivative $(1 \/ 2)(1 + 2 t)^(-1 \/ 2) dot 2 = 1 \/ sqrt(1 + 2 t)$.
]

#answer([2], kind: [Prerequisite Problem], aim: [Calculating a definite integral with an antiderivative. Using integration by substitution and integration by parts.], back: [Volume 1, Section 5 (the fundamental theorem of calculus) and Section 6 (integration by substitution, integration by parts). This volume uses integration by substitution in Section 2 and integration by parts in Section 4])[
  #strong[(1)] We get $integral_0^2 (3 t^2 - 4 t + 1) dif t = [t^3 - 2 t^2 + t]_0^2 = 8 - 8 + 2 = 2$.

  #strong[(2)] Let $u = 1 + t^2$. Then $dif u = 2 t dif t$, and as $t$ goes from 0 to 1, $u$ goes from 1 to 2. So
  $ integral_0^1 t sqrt(1 + t^2) dif t = 1 / 2 integral_1^2 u^(1 \/ 2) dif u = 1 / 2 [2 / 3 u^(3 \/ 2)]_1^2 = (2 sqrt(2) - 1) / 3 approx 0.609. $

  #strong[(3)] Let $F' = (1 - t)^4$ and $G = t$. Then $F = -(1 - t)^5 \/ 5$ and $G' = 1$. Integration by parts gives
  $ integral_0^1 t (1 - t)^4 dif t = [- (t (1 - t)^5) / 5]_0^1 + 1 / 5 integral_0^1 (1 - t)^5 dif t = 0 + 1 / 5 [- (1 - t)^6 / 6]_0^1 = 1 / 30. $
]

#answer([3], kind: [Prerequisite Problem], aim: [Calculating with rational exponents, and using the rules for logarithms. Finding the limit of a sequence.], back: [High school math (exponential and logarithmic functions) and high school calculus (limits of sequences). This volume uses them in Section 2 (exponents and logarithms) and Section 5 (limits)])[
  #strong[(1)] We get $8^(2 \/ 3) = (8^(1 \/ 3))^2 = 2^2 = 4$ and $4^(-3 \/ 2) = 1 \/ (4^(1 \/ 2))^3 = 1 \/ 2^3 = 1 \/ 8$.

  #strong[(2)] We get $log_2 24 - log_2 3 = log_2 (24 \/ 3) = log_2 8 = 3$.

  #strong[(3)] Take the logarithm to base 10 of both sides. This gives $x log_(10) 2 = log_(10) 10 = 1$, so $x = 1 \/ log_(10) 2$ (about 3.32).

  #strong[(4)] Dividing the numerator and the denominator by $n$ gives $(2 n + 1) \/ (n + 3) = (2 + 1 \/ n) \/ (1 + 3 \/ n)$. As $n -> infinity$, we have $1 \/ n -> 0$ and $3 \/ n -> 0$, so the limit is 2. The value of $(1 \/ 2)^n$ is cut in half each time $n$ increases by 1, so the limit is 0.
]

#answer([4], kind: [Prerequisite Problem], aim: [Radians and the values of trigonometric functions. Using the addition formulas and $sin^2 theta + cos^2 theta = 1$.], back: [High school math (trigonometric ratios; trigonometric functions). This volume uses them in Sections 3 and 6])[
  #strong[(1)] In radians, $150 degree = 150 times pi \/ 180 = 5 pi \/ 6$. The values are $sin 150 degree = 1 \/ 2$ and $cos 150 degree = -sqrt(3) \/ 2$.

  #strong[(2)] Since $15 degree = 45 degree - 30 degree$,
  $ cos 15 degree = cos 45 degree cos 30 degree + sin 45 degree sin 30 degree = sqrt(2) / 2 dot sqrt(3) / 2 + sqrt(2) / 2 dot 1 / 2 = (sqrt(6) + sqrt(2)) / 4. $

  #strong[(3)] We have $sin^2 theta = 1 - cos^2 theta = 1 - 9 \/ 25 = 16 \/ 25$. For $0 < theta < pi \/ 2$, $sin theta > 0$, so $sin theta = 4 \/ 5$. Then $tan theta = sin theta \/ cos theta = (4 \/ 5) \/ (3 \/ 5) = 4 \/ 3$.
]

#answer([5], kind: [Prerequisite Problem], aim: [Calculating with $ii^2 = -1$. Making a denominator real. Complex solutions of a quadratic equation.], back: [High school math (complex numbers and equations). This volume uses them in Section 6])[
  #strong[(1)] We get $(2 + 3 ii)(1 - ii) = 2 - 2 ii + 3 ii - 3 ii^2 = 2 + ii + 3 = 5 + ii$.

  #strong[(2)] Multiplying the numerator and the denominator by $1 + ii$ gives
  $ (1 + ii) / (1 - ii) = (1 + ii)^2 / ((1 - ii)(1 + ii)) = (1 + 2 ii + ii^2) / (1 - ii^2) = (2 ii) / 2 = ii. $

  #strong[(3)] By the quadratic formula, $x = -1 plus.minus sqrt(1 - 5) = -1 plus.minus sqrt(-4) = -1 plus.minus 2 ii$.
]

#answer([6], kind: [Prerequisite Problem], aim: [Choosing the direction of the spring force, and finding the acceleration from the equation of motion. Using the formula for the period of a mass on a spring.], back: [Volume 1, Section 7 (the equation of motion) and high school physics (simple harmonic motion). This volume uses them in Sections 3 and 8])[
  #strong[(1)] Let $x$ be the stretch of the spring, and take the direction of stretching as positive. The spring force is $-k x = -20 times 0.10 = -2.0$~N. From the equation of motion $m a = F$, the acceleration is
  $ a = -2.0 / 0.50 = -4.0 space "m/s"^2. $
  The magnitude of the acceleration is $4.0 space "m/s"^2$. Its direction is the direction in which the spring becomes shorter (back toward the natural length).

  #strong[(2)] The period of a mass on a spring is
  $ T = 2 pi sqrt(m / k) = 2 pi sqrt(0.50 / 20) = 2 pi sqrt(0.025) approx 2 pi times 0.158 approx 0.99 "s". $
]
