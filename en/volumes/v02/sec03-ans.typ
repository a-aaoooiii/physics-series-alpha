#import "/en/template/physics.typ": *

#ans-chapter([Section 3: Derivatives of Trigonometric Functions])

#answer([3.1], aim: [Using the derivatives of trigonometric functions together with the chain rule and the product rule. Multiplying by the derivative of the inner function.])[
  #strong[(1)] The derivative of the inner function $3 x$ is 3, so $(sin 3 x)' = 3 cos 3 x$.

  #strong[(2)] With $u = cos x$ and $y = u^2$, we get $(cos^2 x)' = 2 cos x dot (- sin x) = -2 sin x cos x$.

  #strong[(3)] The product rule gives $(x sin x)' = sin x + x cos x$.

  #strong[(4)] The derivative of the inner function $x \/ 2$ is $1 \/ 2$, so $(tan (x \/ 2))' = 1 \/ (2 cos^2 (x \/ 2))$.

  #strong[(5)] Differentiating the inner function $omega t + b$ with respect to $t$ gives $omega$, so
  $ (dif) / (dif t) sin (omega t + b) = omega cos (omega t + b). $
]

#answer([3.2], aim: [Comparing areas as in Step 1. Checking that the limit becomes $pi \/ 180$ when angles are measured in degrees, and that this is the extra coefficient in the derivative. Deriving $(cos x)'$ in a different way, and calculating the velocity and the acceleration of a shadow.])[
  #strong[(1)] The area of sector OAP is the area of the circle, $pi$, multiplied by the fraction of the full angle, $theta \/ 360$, which gives $pi theta \/ 360$. The areas of triangles OAP and OAT are $(1 \/ 2) sin (theta degree)$ and $(1 \/ 2) tan (theta degree)$, so
  $ 1 / 2 sin (theta degree) <= (pi theta) / 360 <= 1 / 2 tan (theta degree). $
  Divide every part by $(1 \/ 2) sin (theta degree)$, and take reciprocals:
  $ cos (theta degree) <= (sin (theta degree)) / (pi theta \/ 180) <= 1. $
  As $theta -> 0$, we have $cos (theta degree) -> 1$, so $sin (theta degree) \/ (pi theta \/ 180) -> 1$. In other words, $sin (theta degree) \/ theta -> pi \/ 180$. This is where the extra coefficient $pi \/ 180$ in the common misconception comes from.

  #strong[(2)] The derivative of the inner function $x + pi \/ 2$ is 1, so the chain rule gives
  $ (cos x)' = (sin (x + pi / 2))' = cos (x + pi / 2). $
  By the addition formula,
  $ cos (x + pi / 2) = cos x cos (pi / 2) - sin x sin (pi / 2) = - sin x, $
  so $(cos x)' = - sin x$.

  #strong[(3)] The derivative of the inner function $2 t$ is 2. By the chain rule, the velocity is $v = upright(d) x \/ upright(d) t = -6 sin 2 t$ (in m/s), and the acceleration is $a = upright(d) v \/ upright(d) t = -12 cos 2 t$ (in m/s²). Since $x = 3 cos 2 t$, we have $a = -4 x$.
]

#answer([3.3], aim: [Reading the values of the inverse trigonometric functions from their definitions, in which the range is restricted. Using the formulas for the derivatives and the integrals, including the coefficient of the inner function.])[
  #strong[(1)] The $x$ that satisfies $sin x = -1 \/ 2$ and $-pi \/ 2 <= x <= pi \/ 2$ is $- pi \/ 6$, so $arcsin (-1 \/ 2) = - pi \/ 6$. In the same way, $arctan sqrt(3) = pi \/ 3$, and $arccos 0 = pi \/ 2$ (the $x$ with $cos x = 0$ in the range $0 <= x <= pi$).

  #strong[(2)] The chain rule gives
  $ (arctan 2 x)' = 1 / (1 + (2 x)^2) dot 2 = 2 / (1 + 4 x^2), quad (arcsin x / 2)' = 1 / sqrt(1 - x^2 \/ 4) dot 1 / 2 = 1 / sqrt(4 - x^2). $
  In the second one, we used $2 sqrt(1 - x^2 \/ 4) = sqrt(4 (1 - x^2 \/ 4)) = sqrt(4 - x^2)$.

  #strong[(3)] The first integral is $[arcsin x]_0^(1 \/ 2) = pi \/ 6 - 0 = pi \/ 6$. For the second, take $a = 2$:
  $ integral_0^2 1 / (4 + x^2) dif x = [1 / 2 arctan x / 2]_0^2 = 1 / 2 (arctan 1 - arctan 0) = 1 / 2 dot pi / 4 = pi / 8. $
]

#pagebreak(weak: true)
#answer([3.4], aim: [Calculating the travel time of an object attached to a spring with the inverse trigonometric functions. Seeing that the object slows down near a turning point, so it takes longer to travel the same distance.])[
  #strong[(1)] We get $omega = sqrt(50 \/ 0.5) = sqrt(100) = 10$~rad/s. The period is $2 pi \/ omega = 2 pi \/ 10 approx 0.63$~s.

  #strong[(2)] Here $A = 0.1$~m, so the time to go from $x = 0$ to $x$ is $t = (1 \/ omega) arcsin (x \/ A)$. This gives
  $ t(0.05) = 1 / 10 arcsin 1 / 2 = pi / 60 approx 0.052 "s", quad t(0.1) = 1 / 10 arcsin 1 = pi / 20 approx 0.157 "s" $
  (the value $t(0.1)$ is the value that we get when $x$ approaches 0.1 m). So the time from $x = 0.05$~m to 0.1 m is $pi \/ 20 - pi \/ 60 = pi \/ 30 approx 0.105$~s. Although each half is 0.05 m long, the second half takes twice as long as the first half. The reason is that the object slows down as it gets closer to the turning point $x = 0.1$~m (its speed $omega sqrt(A^2 - x^2)$ approaches 0).
]
