#import "/en/template/physics.typ": *

#ans-chapter([Section 11: Small Oscillations about an Equilibrium Point])

#answer([11.1], aim: [Finding equilibrium points from $U'(x) = 0$, and determining their stability from the sign of $U''$. Finding the angular frequency at a stable point, and how the displacement grows at an unstable point.])[
  #strong[(1)] Since $U'(x) = 3 x^2 - 3 = 3 (x - 1)(x + 1)$, the equilibrium points are $x = 1$ and $x = -1$. The second derivative is $U''(x) = 6 x$. At $x = 1$, $U''(1) = 6 > 0$, so this point is stable. At $x = -1$, $U''(-1) = -6 < 0$, so this point is unstable.

  #strong[(2)] The angular frequency of small oscillations about $x = 1$ is
  $ omega = sqrt((U''(1)) / m) = sqrt(6 / 1.5) = 2.0 "rad/s", $
  so the period is $2 pi \/ omega = pi approx 3.1$~s.

  #strong[(3)] Let $xi$ be the displacement from $x = -1$. Then $m xi'' = -U''(-1) xi = 6 xi$, so $xi'' = 4 xi$. The general solution is
  $ xi = C_1 upright(e)^(2 t) + C_2 upright(e)^(-2 t) $
  ($t$ in s). Unless $C_1$ is exactly 0, the term with $upright(e)^(2 t)$ becomes larger and larger. Every 0.5 s, the displacement is multiplied by about $upright(e) approx 2.7$.
]

#answer([11.2], aim: [Finding the depth from the equation for equilibrium, and using $omega = sqrt(g \/ d)$.])[
  #strong[(1)] At equilibrium, $rho S d g = m g$, so
  $ d = m / (rho S) = 0.60 / (1.0 times 10^3 times 0.010) = 0.060 "m". $

  #strong[(2)] Since $omega = sqrt(g \/ d) = sqrt(9.8 \/ 0.060) approx 12.8$~rad/s, the period is $2 pi \/ omega approx 0.49$~s.
]

#answer([11.3], aim: [Differentiating $U$ twice with respect to $r$, finding the angular frequency from the value at the equilibrium point, and converting it to the frequency $f = omega \/ (2 pi)$.])[
  #strong[(1)] The derivative of $(r_0 \/ r)^n$ with respect to $r$ is $-n (r_0 \/ r)^n \/ r$, so
  $ U'(r) = epsilon (-12 / r (r_0 / r)^12 + 12 / r (r_0 / r)^6) = (12 epsilon) / r ((r_0 / r)^6 - (r_0 / r)^12). $
  At $r = r_0$, the expression in parentheses is $1 - 1 = 0$, so $r_0$ is an equilibrium point. The value there is $U(r_0) = epsilon (1 - 2) = -epsilon$.

  #strong[(2)] Differentiating $U = epsilon (r_0^12 r^(-12) - 2 r_0^6 r^(-6))$ twice gives
  $ U''(r) = epsilon (156 r_0^12 r^(-14) - 84 r_0^6 r^(-8)). $
  At $r = r_0$, this is $U''(r_0) = epsilon (156 - 84) \/ r_0^2 = 72 epsilon \/ r_0^2$. It is positive, so the equilibrium point is stable.

  #strong[(3)] The angular frequency is
  $ omega = sqrt((72 epsilon) / (m r_0^2)) = sqrt((72 times 1.0 times 10^(-21)) / (6.6 times 10^(-26) times (3.0 times 10^(-10))^2)) approx 3.5 times 10^12 "rad/s", $
  so the frequency is $f = omega \/ (2 pi) approx 5.5 times 10^11$~Hz. This is about 550 billion oscillations per second.
]

#answer([11.4], aim: [Finding $U''$ and $U'''$ at the stable equilibrium point, and comparing the length $3 U'' \/ abs(U''')$ from Step 3 with the distance between the two equilibrium points.])[
  At the stable equilibrium point $x = 1$, we have $U''(1) = 6$ and $U'''(x) = 6$, so
  $ (3 U''(1)) / (|U'''(1)|) = (3 times 6) / 6 = 3 "m". $
  If the amplitude is much smaller than 3 m, we can use the small-oscillation approximation.

  In fact, with $xi = x - 1$, we get $U(x) - U(1) = x^3 - 3 x + 2 = (x - 1)^2 (x + 2) = 3 xi^2 + xi^3$, and the expansion ends here. The ratio of the third-order term to the second-order term is exactly $abs(xi) \/ 3$.

  The stable point $x = 1$ and unstable point $x = -1$ are 2 m apart, comparable to 3 m, or 1.5 times that distance. As in Problem 10.4 of Volume 1, Section 10, energy above $U(-1) = 2$~J permits escape to the left. At 2 J, $x^3 - 3 x - 2 = (x + 1)^2 (x - 2) = 0$ gives $x = -1$ and $x = 2$, respectively 2 m left and 1 m right of $x = 1$. The harmonic approximation requires amplitudes much smaller than 1 m.
]
