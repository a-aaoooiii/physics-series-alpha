#import "/en/template/physics.typ": *

#ans-chapter([Section 3: Motion with Drag])

#answer([3.1], aim: [Finding the terminal velocity $m g \/ b$ and the time scale $m \/ b$ for a drag force proportional to the speed. Using the exponential formula to find the time at which the speed reaches a given fraction of the terminal velocity.])[
  #strong[(1)] The terminal velocity is
  $ v_t = (m g) / b = (4.2 times 10^(-12) times 9.8) / (3.4 times 10^(-9)) approx 1.2 times 10^(-2) "m/s", $
  which is about 1.2 cm per second. The time scale is
  $ tau = m / b = (4.2 times 10^(-12)) / (3.4 times 10^(-9)) approx 1.2 times 10^(-3) "s". $

  #strong[(2)] From $v = v_t (1 - upright(e)^(-t \/ tau)) = 0.9 v_t$ we get $upright(e)^(-t \/ tau) = 0.1$, that is,
  $ t = tau ln 10 approx 1.2 times 10^(-3) times 2.30 approx 2.8 times 10^(-3) "s". $

  #strong[(3)] As (2) shows, the droplet almost reaches the terminal velocity in a few milliseconds, so it falls at the terminal velocity for almost all of the 1.0 m. The time taken is about $1.0 \/ (1.2 times 10^(-2)) approx 83$~s. This is why fog droplets take so long to reach the ground and seem to float in the air.
]

#answer([3.2], aim: [Finding the terminal velocity $sqrt(m g \/ c)$ for a drag force proportional to the square of the speed. Using the $tanh$ formula to find the speed before the object reaches the terminal velocity.])[
  #strong[(1)] The terminal velocity is $v_t = sqrt(m g \/ c) = sqrt(70 times 9.8 \/ 0.25) = sqrt(2744) approx 52$~m/s. Since 1 m/s is 3.6 km/h, this is about 190 km/h.

  #strong[(2)] The time scale is $v_t \/ g approx 52.4 \/ 9.8 approx 5.35$~s, so 10 s after the jump we have $g t \/ v_t approx 1.87$. Then
  $ v = v_t tanh 1.87 = v_t (1 - upright(e)^(-3.74)) / (1 + upright(e)^(-3.74)) approx 52.4 times (1 - 0.024) / (1 + 0.024) approx 50 "m/s". $

  #strong[(3)] The terminal velocity is now $v_t = sqrt(70 times 9.8 \/ 30) = sqrt(22.9) approx 4.8$~m/s. This is about the speed at which you reach the ground when you jump down from a height of about 1.2 m, so the skydiver can land safely.
]

#answer([3.3], aim: [Solving the equation of motion for a drag force proportional to the square of the speed by separation of variables. Integrating the speed to find the distance traveled, and seeing whether that distance is limited.])[
  #strong[(1)] The equation of motion is $m (dif v \/ upright(d) t) = -c v^2$. Since $v > 0$, we can divide both sides by $v^2$. Integrating with respect to $t$ gives
  $ integral_(v_0)^v (dif v') / v'^2 = - c / m t, quad 1 / v - 1 / v_0 = (c t) / m. $
  So $1 \/ v = (1 + c v_0 t \/ m) \/ v_0$, and therefore $v = v_0 \/ (1 + c v_0 t \/ m)$.

  #strong[(2)] Substitute $u = 1 + c v_0 t' \/ m$. Then $dif u = (c v_0 \/ m) dif t'$, so
  $ x(t) = integral_0^t v_0 / (1 + c v_0 t' \/ m) dif t' = m / c integral_1^(1 + c v_0 t \/ m) (dif u) / u = m / c ln (1 + (c v_0 t) / m). $
  As $t -> infinity$, the $ln$ grows slowly but without bound, so the distance traveled also grows without bound. With a drag force proportional to the speed, the distance did not exceed $v_0 tau$ (Step 3 in the text).
]

#answer([3.4], aim: [Setting up the equation of motion with the correct direction of the drag force, both while the object moves up and while it falls, and finding the time taken to reach the highest point. Using an approximation for a small quantity to check that the result goes back to the case without drag.])[
  #strong[(1)] While the object moves up ($v > 0$), gravity points downward, and the drag force $-b v$ also points downward, so
  $ m (dif v) / (dif t) = -m g - b v. $
  Divide by $m$ and use $g = v_t \/ tau$ and $b \/ m = 1 \/ tau$. This gives $dif v \/ upright(d) t = -(v + v_t) \/ tau$. By separation of variables,
  $ ln (v + v_t) / (v_0 + v_t) = - t / tau, quad v + v_t = (v_0 + v_t) upright(e)^(-t \/ tau). $
  At the highest point $v = 0$, so $upright(e)^(-t \/ tau) = v_t \/ (v_0 + v_t)$, and
  $ t = tau ln (v_0 + v_t) / v_t = tau ln (1 + v_0 / v_t). $

  #strong[(2)] When $x = v_0 \/ v_t$ is small, $ln (1 + x) approx x$, so $t approx tau v_0 \/ v_t$. Since $v_t = g tau$, we get $t approx v_0 \/ g$, which agrees with the value without drag.

  #strong[(3)] While the object goes up ($v > 0$), we have $|v| = v$. While it falls ($v < 0$), we have $|v| = -v$. So the equations of motion are
  $ m (dif v) / (dif t) = -m g - c v^2 quad (v > 0), quad m (dif v) / (dif t) = -m g + c v^2 quad (v < 0). $
  While the object falls, the drag force $c v^2$ points upward. In both cases the drag force is opposite to the velocity.
]
