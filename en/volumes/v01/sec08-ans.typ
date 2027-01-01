#import "/en/template/physics.typ": *

#ans-chapter([Section 8: Integrating the Equation of Motion])

#answer([8.1], aim: [Finding the acceleration from the equation of motion, and integrating twice with the initial conditions. Checking the result with the formula without time.])[
  #strong[(1)] The only force on the ball is gravity, $-m g$, so the equation of motion $m a = -m g$ gives $a = -9.8 space "m/s"^2$. Integrating with the initial conditions $x(0) = 0$ and $v(0) = 14.7$~m/s, we get
  $ v(t) = 14.7 + integral_0^t (-9.8) dif s = 14.7 - 9.8 t, $
  $ x(t) = integral_0^t (14.7 - 9.8 s) dif s = 14.7 t - 4.9 t^2 $
  ($v$ in m/s, $x$ in m, $t$ in s).

  #strong[(2)] At the highest point $v = 0$, so $t = 14.7 \/ 9.8 = 1.5$~s. The height is
  $ x(1.5) = 14.7 times 1.5 - 4.9 times 1.5^2 = 22.05 - 11.025 = 11.025 approx 11.0 "m". $
  Now put $v = 0$, $v_0 = 14.7$, $a = -9.8$, and $x_0 = 0$ into the formula without time, $v^2 - v_0^2 = 2 a (x - x_0)$. This gives $-14.7^2 = -19.6 x$, so $x = 216.09 \/ 19.6 = 11.025$~m, the same result.

  #strong[(3)] The position is $x = 0$ when $t (14.7 - 4.9 t) = 0$. The solution other than $t = 0$ is $t = 3$~s. The velocity at that time is $v(3) = 14.7 - 29.4 = -14.7$~m/s. The ball comes back at the same speed at which it was thrown, moving downward.
]

#answer([8.2], aim: [Integrating the equation of motion under a time-dependent force. After the force stops acting, the velocity is constant by the law of inertia. The integral of the force over time (the area under the $F$-$t$ graph) determines the change in velocity.])[
  #strong[(1)] The acceleration is $a = F \/ m = (6 t - 3 t^2) \/ 2$. The cart was at rest, so $v(0) = 0$. The origin is at its initial position, so $x(0) = 0$. Therefore
  $ v(t) &= integral_0^t (6 s - 3 s^2) / 2 dif s = [(3 s^2 - s^3) / 2]_0^t = (3 t^2 - t^3) / 2, \
    x(t) &= integral_0^t (3 s^2 - s^3) / 2 dif s = [s^3 / 2 - s^4 / 8]_0^t = t^3 / 2 - t^4 / 8. $
  For $0 <= t <= 2$ we have $F = 3 t (2 - t) >= 0$, so the velocity keeps increasing.

  #strong[(2)] At $t = 2$~s,
  $ v(2) = (12 - 8) / 2 = 2 "m/s", quad x(2) = 8 / 2 - 16 / 8 = 2 "m". $
  After you let go, no horizontal force acts on the cart. By the law of inertia, it keeps moving at 2 m/s, and for $t > 2$ its position is $x(t) = 2 + 2 (t - 2)$.

  #strong[(3)] The integral of the force over time is $integral_0^2 (6 t - 3 t^2) dif t = [3 t^2 - t^3]_0^2 = 12 - 8 = 4$~N·s. Dividing this by $m = 2$~kg gives 2 m/s, which agrees with the change in velocity. For a constant force of 4 N acting for 1 s, the integral is $4 times 1 = 4$~N·s, which is the same. So the velocity after you let go is also the same, 2 m/s. Even when the forces vary in different ways, the change in velocity is the same if the area under the $F$-$t$ graph is the same.
]

#answer([8.3], aim: [Finding the acceleration from the friction force, and using the formulas for motion under a constant force. The distance traveled before the car stops is proportional to the square of the initial speed.])[
  #strong[(1)] Take the direction of motion as positive. Then the friction force is $-7500$~N, so $a = -7500 \/ 1200 = -6.25 space "m/s"^2$. The car stops when $25 - 6.25 t = 0$, that is, at $t = 4$~s. For the distance traveled before the car stops, set $v = 0$ in the formula without time:
  $ x - x_0 = (0 - 25^2) / (2 times (-6.25)) = 625 / 12.5 = 50 "m". $

  #strong[(2)] Putting $v = 0$ into the formula without time gives $-v_0^2 = 2 a (x - x_0)$. Since $a < 0$, we have $-a = |a|$, and the distance traveled before the car stops is $x - x_0 = v_0^2 \/ (2 |a|)$. For the same acceleration, this distance is proportional to the square of the initial speed. If the speed is twice as large, the distance is $2^2 = 4$ times as large, 200 m. We can also explain this in another way. When the initial speed doubles, the time until the car stops doubles, and the average speed during that time also doubles, so the distance becomes four times as large.
]
