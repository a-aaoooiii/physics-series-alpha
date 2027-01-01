#import "/en/template/physics.typ": *

#ans-chapter([Solutions to End-of-Volume Problems])

#answer([1], kind: [End-of-Volume Problem], aim: [Calculating a velocity as a limit, directly from the definition. The difference between displacement and distance traveled. The average velocity as the slope of the line through two points on the $x$-$t$ graph. Explaining from the derivative of $v^2$ whether the speed increases or decreases. The relation between the sign of the acceleration and the way the $x$-$t$ graph bends.], back: [Section 1 (position as a function of time, displacement and distance traveled), Section 2 (average velocity, Step 2, the definition of velocity), Section 4 (Steps 2 and 3, acceleration on graphs, the conditions for speeding up)])[
  #strong[(1)] Expanding the numerator gives
  $ x(t + h) - x(t) = (t + h)^3 - 3 (t + h) - t^3 + 3 t = 3 t^2 h + 3 t h^2 + h^3 - 3 h. $
  Since $h != 0$, we can divide by $h$ to get $(x(t + h) - x(t)) \/ h = 3 t^2 + 3 t h + h^2 - 3$. As $h -> 0$, both $3 t h$ and $h^2$ approach 0, so
  $ v(t) = 3 t^2 - 3 = 3 (t - 1)(t + 1) "m/s", quad a(t) = (dif v) / (dif t) = 6 t space "m/s"^2. $

  #strong[(2)] For $t >= 0$ we have $t + 1 > 0$, so the sign of $v$ is the same as the sign of $t - 1$. It is negative for $0 <= t < 1$ and positive for $t > 1$. So the object turns around at $t = 1$~s, and its position at that time is $x(1) = 1 - 3 = -2$~m. Since $x(0) = 0$ and $x(2) = 8 - 6 = 2$~m, the displacement is 2 m. To find the distance traveled, split the motion at $t = 1$~s: $abs(-2 - 0) + abs(2 - (-2)) = 2 + 4 = 6$~m.

  #strong[(3)] The acceleration $a = 6 t$ is positive for $t > 0$. For $0 < t < 1$ we have $v < 0$ and $a > 0$, so $v a < 0$, and the object is slowing down. For $t > 1$ we have $v > 0$ and $a > 0$, so $v a > 0$, and the object is speeding up.

  Why the condition is correct: the speed $|v|$ is the positive square root of $v^2$. So the object is speeding up when $v^2$ increases, and slowing down when $v^2$ decreases. By the chain rule, $(dif \/ upright(d) t)(v^2) = 2 v (dif v \/ upright(d) t) = 2 v a$. Therefore, if $v a > 0$, then $v^2$ increases (speeding up), and if $v a < 0$, then $v^2$ decreases (slowing down).

  #strong[(4)] The positions are $x(0) = 0$, $x(1) = -2$, and $x(2) = 2$ (in m). The average velocity from $t = 0$ to 2 s is $(2 - 0) \/ (2 - 0) = 1$~m/s. This is the slope of the line through the two points $(0, 0)$ and $(2, 2)$ on the $x$-$t$ graph. For $t > 0$ we have $a = x'' = 6 t > 0$, so the slope of the tangent line (the velocity) increases with time. The graph is therefore concave up.
]

#answer([2], kind: [End-of-Volume Problem], aim: [Combining the product rule, the quotient rule, and the chain rule correctly. Explaining the chain rule as a product of rates of change.], back: [Section 3 (the product rule, the quotient rule, the chain rule, “Reading the equation”)])[
  #strong[(1)] By the quotient rule,
  $ ((2 t + 1) / (t^2 + 1))' = (2 (t^2 + 1) - (2 t + 1) dot 2 t) / (t^2 + 1)^2 = (-2 t^2 - 2 t + 2) / (t^2 + 1)^2 = - (2 (t^2 + t - 1)) / (t^2 + 1)^2. $

  #strong[(2)] First, differentiate $(1 + t^2)^(3 \/ 2)$. Let $u = 1 + t^2$ and $y = u^(3 \/ 2)$. Then $dif y \/ upright(d) u = (3 \/ 2) u^(1 \/ 2)$ and $dif u \/ upright(d) t = 2 t$, so
  $ (dif) / (dif t) (1 + t^2)^(3 \/ 2) = 3 / 2 (1 + t^2)^(1 \/ 2) dot 2 t = 3 t sqrt(1 + t^2). $
  By the product rule,
  $ (t (1 + t^2)^(3 \/ 2))' = (1 + t^2)^(3 \/ 2) + t dot 3 t sqrt(1 + t^2) = sqrt(1 + t^2) ((1 + t^2) + 3 t^2) = (1 + 4 t^2) sqrt(1 + t^2). $
  (We used $(1 + t^2)^(3 \/ 2) = (1 + t^2) sqrt(1 + t^2)$ and took out the common factor $sqrt(1 + t^2)$.)

  #strong[(3)] Let $y = f(u)$ and $u = g(t)$. When $t$ changes by a small amount $Delta t$, $u$ changes by about $g'(t) Delta t$. In turn, $y$ changes by about $f'(u)$ times this change in $u$. So the change in $y$ is about $f'(u) dot g'(t) Delta t$, and its rate of change with respect to $t$ is the product of the two rates, $f'(u) g'(t)$. Omitting the inner derivative $g'(t)$ assumes that $u$ changes at the same rate as $t$.
]

#answer([3], kind: [End-of-Volume Problem], aim: [Calculating a definite integral all the way as the limit of a sum of rectangles. Explaining why the fundamental theorem of calculus is true.], back: [Section 5 (Step 2, the definition of the definite integral, Step 3, Problem 5.1)])[
  #strong[(1)] With $Delta t = 1 \/ n$ and $t_k = k \/ n$, the sum of the rectangles is
  $ sum_(k=0)^(n-1) (k / n)^2 1 / n = 1 / n^3 dot ((n - 1) n (2 n - 1)) / 6 = ((n - 1)(2 n - 1)) / (6 n^2). $
  The numerator is $2 n^2 - 3 n + 1$, so this value is $1 \/ 3 - 1 \/ (2 n) + 1 \/ (6 n^2)$. As $n -> infinity$, it approaches $1 \/ 3$. Therefore $integral_0^1 t^2 dif t = 1 \/ 3$.

  #strong[(2)] Divide the interval $a <= t <= b$ into $n$ small intervals. Then $F(b) - F(a)$ is the sum of the changes in $F$ over the small intervals, because the values in between cancel. By the mean value theorem, the change over each small interval is exactly $f(c_k) Delta t$, where we use the derivative at some point $c_k$ inside that interval. So $F(b) - F(a) = sum f(c_k) Delta t$ for every $n$. The right-hand side is a sum of rectangles, so it approaches the definite integral as $n -> infinity$. The left-hand side does not depend on $n$. Therefore $F(b) - F(a)$ is equal to the definite integral.
]

#answer([4], kind: [End-of-Volume Problem], aim: [Using integration by substitution and integration by parts correctly, including the change of the interval and the boundary term. Checking a result by a second method.], back: [Section 6 (integration by substitution, integration by parts, Problems 6.1 and 6.2)])[
  #strong[(1)] Let $u = 1 + t^2$. Then $dif u = 2 t dif t$, with $u = 1$ at $t = 0$ and $u = 2$ at $t = 1$. So
  $ integral_0^1 t (1 + t^2)^3 dif t = 1 / 2 integral_1^2 u^3 dif u = 1 / 2 [u^4 / 4]_1^2 = 1 / 8 (16 - 1) = 15 / 8. $

  #strong[(2)] Let $G = t$ and $F' = (1 - t)^3$. Then $F = -(1 - t)^4 \/ 4$ and $G' = 1$, so
  $ integral_0^1 t (1 - t)^3 dif t = [- (t (1 - t)^4) / 4]_0^1 + 1 / 4 integral_0^1 (1 - t)^4 dif t = 0 + 1 / 4 [- (1 - t)^5 / 5]_0^1 = 1 / 20. $
  With the substitution $u = 1 - t$, we get $integral_0^1 (1 - u) u^3 dif u = 1 \/ 4 - 1 \/ 5 = 1 \/ 20$, the same result.
]

#answer([5], kind: [End-of-Volume Problem], aim: [Finding the motion under a time-dependent force by integrating the equation of motion. Using the law of inertia to explain the motion after the force is gone. The work–energy theorem holds also when the force depends on time. Using the formula that gives the position from the acceleration with a single integral.], back: [Section 8 (Step 3, time-dependent forces), Section 6 (integration by substitution, Step 3, the formula for the position from the acceleration), Section 7 (the law of inertia), Section 9 (the work–energy theorem)])[
  #strong[(1)] Integrate the acceleration $a = F \/ m = (2 - t)^2$ with the initial conditions $v(0) = 0$ and $x(0) = 0$. (With the substitution $u = 2 - s$, we have $dif s = -upright(d) u$.)
  $ v(t) = integral_0^t (2 - s)^2 dif s = [- (2 - s)^3 / 3]_0^t = (8 - (2 - t)^3) / 3, $
  $ x(t) = integral_0^t (8 - (2 - s)^3) / 3 dif s = 1 / 3 [8 s + (2 - s)^4 / 4]_0^t = 1 / 3 (8 t + (2 - t)^4 / 4 - 4). $
  At $t = 2$~s, $v(2) = 8 \/ 3 approx 2.7$~m/s and $x(2) = (16 + 0 - 4) \/ 3 = 4$~m.

  #strong[(2)] After the hand leaves the cart, no horizontal force acts on it. So, by the law of inertia, the cart keeps moving at the constant velocity $8 \/ 3$~m/s (for $t > 2$, $x = 4 + (8 \/ 3)(t - 2)$).

  #strong[(3)] Substitute $u = 2 - t$ (as $t$ goes from 0 to 2, $u$ goes from 2 to 0, and $dif t = -upright(d) u$):
  $ integral_0^2 F v dif t &= integral_0^2 2 (2 - t)^2 dot (8 - (2 - t)^3) / 3 dif t = 2 / 3 integral_0^2 u^2 (8 - u^3) dif u \
    &= 2 / 3 [(8 u^3) / 3 - u^6 / 6]_0^2 = 2 / 3 (64 / 3 - 64 / 6) = 64 / 9 "J". $
  The kinetic energy at $t = 2$~s is $(1 \/ 2) times 2 times (8 \/ 3)^2 = 64 \/ 9$~J, the same value.

  #strong[(4)] With $x_0 = 0$, $v_0 = 0$, and $a(s) = (2 - s)^2$,
  $ x(2) = integral_0^2 (2 - s)(2 - s)^2 dif s = integral_0^2 (2 - s)^3 dif s = [- (2 - s)^4 / 4]_0^2 = 0 + 16 / 4 = 4 "m". $
  This agrees with $x(2) = 4$~m in (1).
]

#answer([6], kind: [End-of-Volume Problem], aim: [Collecting the forces on each object and writing its equation of motion. The force between the boxes is the force that accelerates the box that is not pushed directly. Choosing an action–reaction pair correctly. Deriving the formula for motion under a constant force by integration, and checking that it gives the same answer as the work–energy theorem.], back: [Section 7 (the example “Two boxes being pushed,” the law of action and reaction, the common misconception), Section 8 (Steps 1 and 2), Section 9 (the work–energy theorem, the example “The distance needed to stop”)])[
  #strong[(1)] Take the direction to the left as positive. If we treat A and B as one object (5 kg), the only horizontal force from outside is 10 N, so $a = 10 \/ 5 = 2 space "m/s"^2$ (to the left). The only horizontal force on A is the force $N$ with which B pushes A. So $4 times 2 = N$, which gives $N = 8$~N. The equation of motion of B, $1 times 2 = 10 - 8$, also holds.

  #strong[(2)] Take the direction to the right as positive. The acceleration is again $2 space "m/s"^2$ (to the right). The only horizontal force on B is the force with which A pushes B, so its magnitude is $1 times 2 = 2$~N.

  #strong[(3)] The hand pushes only one of the boxes directly. The force between the boxes gives the other box the same acceleration as the whole. In (1) this force accelerates A (4 kg) at $2 space "m/s"^2$, and in (2) it accelerates B (1 kg) at the same rate. So the magnitudes are 8 N and 2 N. One action–reaction pair in (1) consists of two 8 N forces: B pushes A to the left, and A pushes B to the right. (The force with which the hand pushes B and the force with which B pushes the hand are another pair.)

  #strong[(4)] First way: the acceleration $a$ is constant. So integrating the equation of motion with the initial conditions $v(0) = v_0$ and $x(0) = x_0$ gives $v = v_0 + a t$ and $x = x_0 + v_0 t + (1 \/ 2) a t^2$. From the first equation, $t = (v - v_0) \/ a$. Put this into the second equation and simplify, and you get $v^2 - v_0^2 = 2 a (x - x_0)$. With $v_0 = 0$, $a = 2 space "m/s"^2$, and $x - x_0 = 3$~m, we get $v^2 = 12$, so the speed is $2 sqrt(3) approx 3.5$~m/s.

  Second way: treat A and B as one object (5 kg). The work done by the net force of 10 N over 3 m is $10 times 3 = 30$~J. By the work–energy theorem, $(1 \/ 2) times 5 times v^2 = 30$. So $v^2 = 12$, and the speed is $2 sqrt(3) approx 3.5$~m/s. The two ways agree.
]

#answer([7], kind: [End-of-Volume Problem], aim: [Finding the force from the potential energy. Finding the range in which the object can move, the turning points, and the greatest speed from an energy diagram. Explaining how the motion changes when the energy is larger or smaller than the height of the hill.], back: [Section 10 (Steps 2 and 4, turning points, Problem 10.4)])[
  #strong[(1)] The force is $F = -upright(d) U \/ upright(d) x = -(4 x^3 - 4 x) = 4 x (1 - x^2)$. We have $F = 0$ at $x = 0, plus.minus 1$, where $U(0) = 0$~J and $U(plus.minus 1) = 1 - 2 = -1$~J. The points $x = plus.minus 1$ are the bottoms of two valleys, and $x = 0$ is the top of the hill between them.

  #strong[(2)] The turning points are solutions of $x^4 - 2 x^2 = -0.5$, that is, $x^4 - 2 x^2 + 0.5 = 0$. Solving this as a quadratic equation in $x^2$ gives $x^2 = 1 plus.minus sqrt(0.5)$. So the turning points with $x > 0$ are
  $ x = sqrt(1 - sqrt(0.5)) approx 0.54 "m", quad x = sqrt(1 + sqrt(0.5)) approx 1.31 "m". $
  The object moves back and forth between these two points. The speed is greatest where $U$ is smallest, at $x = 1$. The kinetic energy there is $-0.5 - (-1) = 0.5$~J, so $(1 \/ 2) times 1 times v^2 = 0.5$, and the speed is 1 m/s.

  #strong[(3)] The turning points are solutions of $x^4 - 2 x^2 - 0.5 = 0$. Solving for $x^2$ gives $x^2 = 1 plus.minus sqrt(1.5)$. Since $1 - sqrt(1.5)$ is negative, only $x^2 = 1 + sqrt(1.5)$ is possible. Therefore
  $ x = plus.minus sqrt(1 + sqrt(1.5)) approx plus.minus 1.49 "m", $
  and the object can move in the range $-1.49 <= x <= 1.49$~m.

  In (2), $E = -0.5$~J is lower than the top of the hill, $U(0) = 0$. So the object cannot go over the hill, and it moves back and forth only inside the valley on the right. In (3), $E = 0.5$~J is higher than the hill. The object still has a kinetic energy of 0.5 J at the top, so it goes over the hill and moves back and forth across both valleys. It is slower at the top of the hill, $x = 0$ (speed 1 m/s), and faster at the bottoms of the valleys, $x = plus.minus 1$ (speed $sqrt(3) approx 1.7$~m/s).
]

#answer([8], kind: [End-of-Volume Problem], aim: [Multiplying the equation of motion by $v$, and deriving the work–energy theorem with integration by substitution. Building a potential energy from a force, and finding a speed from the conservation law. The acceleration $a = V (dif V \/ upright(d) x)$ when the velocity is a function of position. Why the conservation law cannot be used when there is friction.], back: [Section 9 (Steps 1 and 2, the work–energy theorem, the example “An object attached to a spring”), Section 10 (Steps 1–3, the conservation of mechanical energy, the common misconception), Section 4 (Step 4)])[
  #strong[(1)] The spring force is $F(x) = -k x$, and the equation of motion is $m (dif v \/ upright(d) t) = F(x)$. Multiply both sides by $v$. By the chain rule, the left-hand side is $(dif \/ upright(d) t)((1 \/ 2) m v^2)$, so
  $ (dif) / (dif t) (1 / 2 m v^2) = F(x(t)) v. $
  Integrate from time $t_1$ to $t_2$. By the fundamental theorem, the left-hand side is $(1 \/ 2) m v_2^2 - (1 \/ 2) m v_1^2$. The right-hand side is $integral_(t_1)^(t_2) F(x(t)) (dif x \/ upright(d) t) dif t$. Because the force depends only on position, the integrand is a product of two factors: $F$ with the inner function $x(t)$ put into it, and the derivative of the inner function, $dif x \/ upright(d) t$. So we can use integration by substitution with $u = x(t)$. The interval of integration becomes $x_1$ to $x_2$, which gives
  $ 1 / 2 m v_2^2 - 1 / 2 m v_1^2 = integral_(x_1)^(x_2) F(x) dif x. $
  The right-hand side is the work $W$. If the force depended also on time or velocity, it would not have the form $F(x(t))$, and we could not make this substitution.

  #strong[(2)] Take the position where the spring has its natural length as the reference position. Then
  $ U(x) = - integral_0^x (-k s) dif s = 1 / 2 k x^2. $
  The object is at rest at $x = A$, so $E = (1 \/ 2) k A^2$. At $x = A \/ 2$,
  $ 1 / 2 m v^2 + 1 / 2 k (A / 2)^2 = 1 / 2 k A^2. $
  This gives $v^2 = (3 \/ 4)(k \/ m) A^2$, so the speed is
  $ |v| = sqrt(3) / 2 A sqrt(k / m). $
  On the way from $x = A$ to the origin, the object moves in the negative direction, so its velocity is
  $ V(x) = -sqrt(k / m) sqrt(A^2 - x^2). $
  Differentiating $V^2 = (k \/ m)(A^2 - x^2)$ with respect to $x$ gives $2 V (dif V \/ upright(d) x) = -2 (k \/ m) x$, so
  $ a = V (dif V) / (dif x) = - k / m x. $
  This agrees with the acceleration from the spring force, $F \/ m = -k x \/ m$.

  #strong[(3)] The object moves in the negative direction, so the friction force acts in the positive direction with magnitude $f$. Its work is
  $ W_"fric" = integral_A^(A \/ 2) f dif x = f (A / 2 - A) = - (f A) / 2, $
  which is negative. The work done by the spring force is $integral_A^(A \/ 2) (-k s) dif s = (k \/ 2)(A^2 - A^2 \/ 4) = (3 \/ 8) k A^2$. The work done by the net force is the sum of the two. So, by the work–energy theorem,
  $ 1 / 2 m v^2 = 3 / 8 k A^2 - (f A) / 2 quad "so" quad |v| = sqrt((3 k A^2) / (4 m) - (f A) / m). $
  The direction of the friction force depends on the direction in which the object moves, so position alone does not determine this force. For this reason we cannot build a potential energy for the friction force. The condition for the conservation law, that the net force depends only on position, does not hold. In fact, the mechanical energy has decreased by $f A \/ 2$, the magnitude of the work done by the friction force.
]
