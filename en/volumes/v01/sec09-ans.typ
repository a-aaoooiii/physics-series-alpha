#import "/en/template/physics.typ": *

#ans-chapter([Section 9: Work and Kinetic Energy])

#answer([9.1], aim: [The work done by a constant force is the force times the distance moved, with a sign for the direction. When several forces act, the work done by the net force (the sum of the work done by each force) is the change in kinetic energy.])[
  #strong[(1)] The push is constant and in the direction of motion, so its work is $W = 10 times 4 = 40$~J. The box starts from rest, so
  $ 1 / 2 times 2 times v^2 = 40 quad "so" quad v = sqrt(40) = 2 sqrt(10) approx 6.3 "m/s". $

  #strong[(2)] The friction force is opposite to the direction of motion, so its work is $-4 times 4 = -16$~J. The work done by the net force is $40 - 16 = 24$~J. (We get the same value from the net force, $10 - 4 = 6$~N, times the distance, 4 m.) Therefore
  $ 1 / 2 times 2 times v^2 = 24 quad "so" quad v = sqrt(24) = 2 sqrt(6) approx 4.9 "m/s". $
]

#answer([9.2], aim: [Finding the work done by a force that changes with position, using a definite integral. The object stops and turns around at the position where its kinetic energy is 0.])[
  #strong[(1)] The spring force is $F = -50 x$, so
  $ W = integral_(-0.2)^x (-50 s) dif s = [-25 s^2]_(-0.2)^x = -25 x^2 + 25 times 0.04 = 1 - 25 x^2 "J". $

  #strong[(2)] The object starts from rest, so $(1 \/ 2) times 0.5 times v^2 = W$, that is, $v^2 = 4 W$. At $x = 0$ we have $W = 1$~J, so $v^2 = 4$ and the speed is 2 m/s. At $x = 0.1$~m we have $W = 1 - 0.25 = 0.75$~J, so $v^2 = 3$ and the speed is $sqrt(3) approx 1.7$~m/s.

  #strong[(3)] At the position where the object turns around, the speed is 0, that is, $W = 1 - 25 x^2 = 0$. Then $x^2 = 0.04$, so $x = plus.minus 0.2$~m. The object started at $x = -0.2$~m, so it turns around on the opposite side, at $x = 0.2$~m.
]

#answer([9.3], aim: [Integrating a force that is inversely proportional to the square of the distance to find its work. However far the object goes, the work is finite, and the speed approaches a certain value.])[
  #strong[(1)] The work done by the force is
  $ W = integral_(0.1)^(0.2) 0.04 / x^2 dif x = 0.04 [- 1 / x]_(0.1)^(0.2) = 0.04 times (-5 + 10) = 0.2 "J". $
  From $(1 \/ 2) times 0.001 times v^2 = 0.2$ we get $v^2 = 400$, so the speed is 20 m/s.

  #strong[(2)] The work from $x = 0.1$ to $X$ is $0.04 (1 \/ 0.1 - 1 \/ X) = 0.4 - 0.04 \/ X$. As $X$ gets larger, this work approaches 0.4 J. From $(1 \/ 2) times 0.001 times v^2 = 0.4$ we get $v^2 = 800$, so the speed approaches $sqrt(800) = 20 sqrt(2) approx 28.3$~m/s. The force is always positive, so the object keeps speeding up. But far away the force becomes very weak, and the remaining work, $0.04 \/ X$, approaches 0. This is why the speed has an upper limit.
]

#answer([9.4], aim: [Calculating the work $integral F v dif t$ when the force depends on time, and checking the work–energy theorem. Making an integral simpler by substitution. Knowing at which point in the derivation of this theorem we used the fact that the force is determined by the position alone.])[
  #strong[(1)] From the results of Section 8, for $0 <= t <= T$ we have $F = F_0 (1 - t \/ T)$ and $v = (F_0 \/ m)(t - t^2 \/ (2 T))$. Substitute $t = T u$. Then $dif t = T dif u$, $u$ goes from 0 to 1, and $v = (F_0 T \/ m)(u - u^2 \/ 2)$. So
  $ W = integral_0^T F v dif t = (F_0^2 T^2) / m integral_0^1 (1 - u)(u - u^2 / 2) dif u. $
  Expand the integrand and integrate:
  $ integral_0^1 (u - 3 / 2 u^2 + 1 / 2 u^3) dif u = 1 / 2 - 1 / 2 + 1 / 8 = 1 / 8. $
  Therefore
  $ W = (F_0^2 T^2) / (8 m) = (1200^2 times 0.01^2) / (8 times 0.4) = 144 / 3.2 = 45 "J". $
  On the other hand, the kinetic energy of the ball when the foot leaves it is $(1 \/ 2) times 0.4 times 15^2 = 45$~J. The two values agree.

  #strong[(2)] The equation in Step 1, $(dif \/ upright(d) t)((1 \/ 2) m v^2) = F v$, comes only from multiplying the equation of motion by $v$. It holds no matter what determines the force. The same is true of the first equation in Step 2, which we get by integrating the equation in Step 1 over time:
  $ 1 / 2 m v_2^2 - 1 / 2 m v_1^2 = integral_(t_1)^(t_2) F v dif t. $
  We did not use integration by substitution until we changed $integral F v dif t$ into an integral over position. That is the only place where we needed the force to be determined by the position alone. So if we calculate $integral F v dif t$ as it is, the work–energy theorem holds even for a force determined by the time.
]
