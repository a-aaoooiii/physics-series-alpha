#import "/en/template/physics.typ": *

#ans-chapter([Section 1: What Is a Differential Equation?])

#answer([1.1], aim: [Reading the order from the highest derivative in an equation. Substituting a function and checking whether the equation holds for every $t$. Explaining why the equation of motion becomes a differential equation when the force depends on position or velocity, and why we cannot solve it only by integrating with respect to time.])[
  #strong[(1)] Equation (a) contains derivatives only up to the first derivative, so it is first-order. Equations (b) and (c) contain a second derivative, so they are second-order. The square on the right-hand side of (c) has nothing to do with the order of the derivative.

  #strong[(2)] For $x = upright(e)^(-2 t)$, we have $x' = -2 upright(e)^(-2 t)$ and $x'' = 4 upright(e)^(-2 t)$, so
  $ x'' + x' - 2 x = (4 - 2 - 2) upright(e)^(-2 t) = 0. $
  For $x = upright(e)^t$, we have $x' = x'' = upright(e)^t$, so $x'' + x' - 2 x = (1 + 1 - 2) upright(e)^t = 0$. Both results hold for every $t$, so both functions are solutions.

  For $x = t^2$, we have $x' = 2 t$ and $x'' = 2$, so $x'' + x' - 2 x = 2 + 2 t - 2 t^2$. At $t = 0$, for example, this is 2, not 0. So $x = t^2$ is not a solution.

  #strong[(3)] The net force is the sum of the spring force $-k x$ and the force $-b v$, where $v = upright(d) x \/ upright(d) t$. The equation of motion is
  $ m (dif^2 x) / (dif t^2) = -k x - b (dif x) / (dif t). $
  The highest derivative in this equation is the second derivative, so it is a second-order differential equation. The force on the right-hand side depends on $x(t)$, which is what we want to find, and on its derivative. So if we try to integrate both sides with respect to time, as in Section 8 of Volume 1, we cannot calculate the integral on the right-hand side.
]

#answer([1.2], aim: [Determining the constants in a general solution from two initial conditions, the position and the velocity.])[
  #strong[(1)] We have $x(0) = C_2$, and the initial position is 19.6 m, so $C_2 = 19.6$~m. From $x'(t) = -g t + C_1$ we get $x'(0) = C_1$. The initial velocity is 14.7 m/s upward, so $C_1 = 14.7$~m/s. Therefore
  $ x(t) = 19.6 + 14.7 t - 4.9 t^2 $
  ($x$ in m, $t$ in s).

  #strong[(2)] We solve $x(t) = 0$. Dividing both sides of $4.9 t^2 - 14.7 t - 19.6 = 0$ by 4.9 gives
  $ t^2 - 3 t - 4 = (t - 4)(t + 1) = 0. $
  The solution $t = -1$ is a time before the ball was thrown, so the ball reaches the ground at $t = 4.0$~s.
]

#answer([1.3], aim: [Determining the constants in the general solution of the equation of motion of a spring from the initial conditions. Finding the time at which the object passes through the origin from an expression with trigonometric functions.])[
  #strong[(1)] Since $k = 8.0$~N/m and $m = 0.50$~kg,
  $ omega = sqrt(8.0 / 0.50) = sqrt(16) = 4.0 "rad/s". $
  The constants are $A = x_0 = 0.10$~m and $B = v_0 \/ omega = 0.40 \/ 4.0 = 0.10$~m, so
  $ x(t) = 0.10 (cos 4 t + sin 4 t) $
  ($x$ in m, $t$ in s).

  #strong[(2)] We have $x = 0$ when $cos 4 t + sin 4 t = 0$, that is, when $tan 4 t = -1$. (If $cos 4 t = 0$, then $sin 4 t = plus.minus 1$, and the sum is not 0.) The smallest value with $4 t > 0$ is $4 t = 3 pi \/ 4$, so
  $ t = (3 pi) / 16 approx 0.59 "s". $
]

#pagebreak(weak: true)
#answer([1.4], aim: [Showing with an example that a second-order equation of motion needs two initial conditions, the position and the velocity. Showing that there is only one solution by differentiating a quantity modeled on the energy.])[
  #strong[(1)] For example, $x_1 = cos omega t$ and $x_2 = cos omega t + sin omega t$ are both solutions of $x'' = -omega^2 x$. The initial positions are the same, $x_1(0) = x_2(0) = 1$, but the initial velocities are different: $x'_1(0) = 0$ and $x'_2(0) = omega$. At $t = pi \/ (2 omega)$ the positions are also different, because $x_1 = 0$ and $x_2 = 1$. The position alone does not determine the motion.

  #strong[(2)] We differentiate $E = y'^2 + 9 y^2$. By the chain rule,
  $ E' = 2 y' y'' + 18 y y' = 2 y' (y'' + 9 y) = 0, $
  where we used $y'' = -9 y$. So $E$ is constant. Since $E(0) = 0 + 0 = 0$, we have $E = 0$ at all times. The two terms satisfy $y'^2 >= 0$ and $9 y^2 >= 0$, and their sum is 0. So $y^2 = 0$, that is, $y = 0$ for every $t$.
]
