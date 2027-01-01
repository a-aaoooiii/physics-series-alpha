#import "/en/template/physics.typ": *

#ans-chapter([Section 8: Damped Oscillations])

#answer([8.1], aim: [Telling the three cases apart from the type of the solutions of the characteristic equation (complex numbers, one repeated solution, or two different real numbers), and writing the general solution.])[
  #strong[(1)] From $lambda^2 + 2 lambda + 26 = 0$ we get $lambda = -1 plus.minus sqrt(1 - 26) = -1 plus.minus 5 ii$. The solutions are complex numbers, so this is a damped oscillation, and
  $ x = upright(e)^(-t) (C_1 cos 5 t + C_2 sin 5 t) $
  (here $gamma = 2$ and $omega_0 = sqrt(26)$, so $gamma < 2 omega_0$).

  #strong[(2)] From $lambda^2 + 6 lambda + 9 = (lambda + 3)^2 = 0$ we get the repeated solution $lambda = -3$. So this is critical damping, and
  $ x = (C_1 + C_2 t) upright(e)^(-3 t) $
  (here $gamma = 6 = 2 omega_0$).

  #strong[(3)] The equation $lambda^2 + 5 lambda + 4 = (lambda + 1)(lambda + 4) = 0$ has two different negative real solutions. So this is overdamping, and
  $ x = C_1 upright(e)^(-t) + C_2 upright(e)^(-4 t) $
  (here $gamma = 5 > 2 omega_0 = 4$).
]

#answer([8.2], aim: [Finding numerical values of the damping coefficient and the angular frequencies. Using the facts that the amplitude decreases as $upright(e)^(-gamma t \/ 2)$ and that the energy decreases as the square of the amplitude.])[
  #strong[(1)] First, $gamma = b \/ m = 1.0 \/ 0.50 = 2.0$~1/s and $omega_0 = sqrt(k \/ m) = sqrt(50 \/ 0.50) = 10$~rad/s. Since $gamma < 2 omega_0$, this is a damped oscillation, and $omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) = sqrt(10^2 - 1.0^2) = sqrt(99) approx 9.95$~rad/s.

  #strong[(2)] From $upright(e)^(-gamma t \/ 2) = 1 \/ 2$ we get $t = 2 ln 2 \/ gamma = ln 2 approx 0.69$~s. The period is $2 pi \/ omega_1 approx 0.63$~s, so the object oscillates about 1.1 times during this time.

  #strong[(3)] The energy is proportional to the square of the amplitude, so it falls to about $(1 \/ 2)^2 = 1 \/ 4$ of its original value.
]

#answer([8.3], aim: [Showing from the sign of the derivative that the solution for critical damping does not overshoot. Comparing values of the exponential function to get a rough idea of the time it takes to come to rest, and checking that critical damping brings the object to rest faster than overdamping.])[
  #strong[(1)] From the product rule,
  $ x' = x_0 (omega_0 upright(e)^(-omega_0 t) - omega_0 (1 + omega_0 t) upright(e)^(-omega_0 t)) = - x_0 omega_0^2 t upright(e)^(-omega_0 t). $
  For $t > 0$ we have $t upright(e)^(-omega_0 t) > 0$, so $x' < 0$. The value of $x$ keeps decreasing. But $1 + omega_0 t > 0$, so $x$ is always positive and does not cross 0.

  #strong[(2)] Put the three times into $x \/ x_0 = (1 + 10 t) upright(e)^(-10 t)$:
  $ t = 0.60 "s" &: quad 7 upright(e)^(-6) approx 0.017 \
    t = 0.65 "s" &: quad 7.5 upright(e)^(-6.5) approx 0.011 \
    t = 0.70 "s" &: quad 8 upright(e)^(-7) approx 0.0073 $
  The value falls below 1% between 0.65 s and 0.70 s, that is, after about 0.7 s.

  #strong[(3)] Since $gamma \/ 2 = 25$~1/s,
  $ lambda_+ = -25 + sqrt(25^2 - 10^2) = -25 + sqrt(525) approx -2.09 "1/s". $
  The approximation $lambda_+ approx -omega_0^2 \/ gamma$ from Step 4 gives a similar value, $-100 \/ 50 = -2.0$~1/s. The condition $upright(e)^(lambda_+ t) = 0.01$ gives $t = ln 100 \/ 2.09 approx 2.2$~s. This is about 3 times as long as the time for critical damping in (2), which was about 0.7 s. If the drag is too strong, the return becomes slower, not faster.
]

#answer([8.4], aim: [Using approximations to estimate, for weak drag, how much the angular frequency shifts and how much energy is lost in each period.])[
  #strong[(1)] Set $u = gamma^2 \/ (4 omega_0^2)$ and use $sqrt(1 - u) approx 1 - u \/ 2$:
  $ omega_1 = omega_0 sqrt(1 - gamma^2 / (4 omega_0^2)) approx omega_0 (1 - gamma^2 / (8 omega_0^2)). $
  Here $gamma^2 \/ (8 omega_0^2) = 0.010 \/ (8 times 39.5) approx 3 times 10^(-5)$. So $omega_1$ is smaller than $omega_0$ by only about 0.003%. When the drag is weak, the object oscillates almost as fast as it does without drag.

  #strong[(2)] The energy decreases as $upright(e)^(-gamma t)$. The period is $T = 2 pi \/ omega_1 approx 1.0$~s. During one period, the energy is multiplied by $upright(e)^(-gamma T) = upright(e)^(-0.10) approx 0.905$. So about 9.5% of the initial energy is lost.
]
