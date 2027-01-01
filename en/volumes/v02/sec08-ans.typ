#import "/en/template/physics.typ": *

#ans-chapter([Section 8: Approximation and Estimation in Physics])

#answer([8.1], aim: [Finding the coefficients of an expansion from the values of the derivatives. Turning the equation of motion of a pendulum into the form of simple harmonic motion with the small-angle approximation, and estimating the error of the approximation with the next term of the expansion.])[
  #strong[(1)] Expanded about $x = 0$ to second order, a function $f(x)$ is
  $ f(x) approx f(0) + f'(0) x + (f''(0)) / 2! x^2. $

  For $f(x) = sin x$, we have $f'(x) = cos x$ and $f''(x) = -sin x$. So $f(0) = 0$, $f'(0) = 1$, and $f''(0) = 0$, and
  $ sin x approx x $
  (the coefficient of the second-order term is 0).

  For $f(x) = upright(e)^x$, every derivative is $upright(e)^x$. So $f(0) = f'(0) = f''(0) = 1$, and
  $ upright(e)^x approx 1 + x + x^2 / 2. $

  If $f(x) = (1 + x)^r$, then $f'(x) = r (1 + x)^(r - 1)$ and $f''(x) = r (r - 1)(1 + x)^(r - 2)$. So $f(0) = 1$, $f'(0) = r$, and $f''(0) = r (r - 1)$, and
  $ (1 + x)^r approx 1 + r x + (r (r - 1)) / 2 x^2. $

  #strong[(2)] The equation of motion of a pendulum is $theta'' = -(g \/ ell) sin theta$. From (1), $sin theta approx theta$ when $theta$ is small (the second-order term is 0, so the error starts from the third-order term). Therefore
  $ theta'' = - g / ell theta. $
  With $omega = sqrt(g \/ ell)$, this is $theta'' = -omega^2 theta$, the equation of simple harmonic motion. The period is
  $ T = (2 pi) / omega = 2 pi sqrt(ell / g) = 2 pi sqrt(0.25 / 9.8) approx 2 pi times 0.160 approx 1.0 "s". $

  #strong[(3)] With the next term of the expansion, the relative error is
  $ (theta - sin theta) / (sin theta) approx (theta^3 \/ 6) / theta = theta^2 / 6 = 0.2^2 / 6 approx 0.0067, $
  or about 0.7%. (A calculation with the exact value $sin 0.2 = 0.19867 dots$ also gives 0.0067.)
]

#answer([8.2], aim: [Writing the quantity we want as a product of powers of the quantities that determine it, and finding the exponents by matching the dimensions of the two sides. Finding mistakes by checking the dimension of each term in an equation.])[
  #strong[(1)] Let $v = C g^a lambda^b$. Since $[v] = "L" "T"^(-1)$, $[g] = "L" "T"^(-2)$, and $[lambda] = "L"$,
  $ "L" "T"^(-1) = ("L" "T"^(-2))^a "L"^b = "L"^(a + b) space "T"^(-2 a). $
  The exponents of $"T"$ give $-2 a = -1$, so $a = 1 \/ 2$. The exponents of $"L"$ give $a + b = 1$, so $b = 1 \/ 2$. Therefore
  $ v = C sqrt(g lambda). $
  Waves with a longer wavelength travel faster. (A calculation with the theory of waves gives $C = 1 \/ sqrt(2 pi) approx 0.40$.)

  #strong[(2)] The spring constant is “force~$div$~length,” so $[k] = "M" "L" "T"^(-2)\/"L" = "M" "T"^(-2)$. Let $T = C m^a k^b$. Then
  $ "T"^1 = "M"^a ("M" "T"^(-2))^b = "M"^(a + b) space "T"^(-2 b). $
  The exponents of $"T"$ give $-2 b = 1$, so $b = -1 \/ 2$. The exponents of $"M"$ give $a + b = 0$, so $a = 1 \/ 2$. Therefore
  $ T = C sqrt(m / k). $
  The period is longer when the object is heavier and when the spring is weaker. (In Section 3, in the example “The travel time of an object attached to a spring,” we derived $T = 2 pi sqrt(m \/ k)$, so $C = 2 pi$.)

  #strong[(3)] The dimensions do not match in (a) and (c).

  (a) We have $[v^2] = [v_0^2] = "L"^2 "T"^(-2)$, but $[2 a t] = "L" "T"^(-2) dot "T" = "L" "T"^(-1)$, so the dimensions do not match. (The correct equation is $v^2 = v_0^2 + 2 a x$, where $[a x] = "L"^2 "T"^(-2)$.)

  (b) We have $[x] = "L"$, $[v_0 t] = "L" "T"^(-1) dot "T" = "L"$, and $[a t^2] = "L" "T"^(-2) dot "T"^2 = "L"$, so the dimensions match.

  (c) We have $[m v^2] = "M" "L"^2 "T"^(-2)$, but $[m g] = "M" "L" "T"^(-2)$, so one factor of length is missing. (The correct term is $m g h$, multiplied by the height $h$.)
]

#answer([8.3], aim: [Combining rough values of quantities that we know, to estimate the order of magnitude of the quantity we want. Comparing two estimated quantities to decide which one is more important.])[
  #strong[(1)] One year is $365 times 24 times 60 approx 5.3 times 10^5$ minutes, so 80 years is about $4.2 times 10^7$ minutes. The heart beats 70 times per minute, so the number of beats is
  $ 70 times 4.2 times 10^7 approx 2.9 times 10^9. $
  In a lifetime, a human heart beats about $3 times 10^9$ times (about 3 billion times).

  #strong[(2)] The mass of the raindrop is the density of water times the volume of a sphere, $(4 \/ 3) pi r^3$:
  $ m = 1.0 times 10^3 times 4 / 3 times 3.14 times (1 times 10^(-3))^3 approx 4.2 times 10^(-6) "kg". $
  So gravity is $m g approx 4.1 times 10^(-5)$~N. The magnitude of the air resistance is
  $ rho r^2 v^2 = 1.2 times (1 times 10^(-3))^2 times v^2 = 1.2 times 10^(-6) times v^2 $
  (here $v$ is the speed measured in m/s, and the unit of force is N). It is equal to gravity when
  $ v^2 approx (4.1 times 10^(-5)) / (1.2 times 10^(-6)) approx 34, quad v approx 6 "m/s". $
  If there were no air resistance, the conservation of mechanical energy, $m v^2 \/ 2 = m g h$, would give
  $ v = sqrt(2 g h) = sqrt(2 times 9.8 times 1000) = 140 "m/s". $

  The speed 140 m/s is more than 20 times as large as 6 m/s. So, long before the raindrop reaches 140 m/s, when its speed is only a few m/s, the air resistance becomes about as large as gravity. The net force on the raindrop is then almost 0, and the raindrop hardly speeds up after that. We cannot ignore air resistance in the motion of raindrops. They fall to the ground at an almost constant speed of a few m/s.
]
