#import "/en/template/physics.typ": *

#ans-chapter([Section 5: Integrals])

#answer([5.1], aim: [Carrying out the definition of the definite integral (the limit of a sum of rectangles) to the end with the formulas for sums. The result agrees with the displacement found from an antiderivative. If the heights are taken at the points given by the mean value theorem, the sum of the rectangles is exactly equal to the displacement for every $n$.])[
  #strong[(1)] The width is $Delta t = 1 \/ n$, and the dividing times are $t_k = k \/ n$. The velocity at the left end is $v(t_k) = 3 k^2 \/ n^2$. With the formulas for sums,
  $ sum_(k=0)^(n-1) (3 k^2) / n^2 dot 1 / n = 3 / n^3 sum_(k=0)^(n-1) k^2 = 3 / n^3 dot ((n - 1) n (2 n - 1)) / 6 = ((n - 1)(2 n - 1)) / (2 n^2). $
  For example, $n = 2$ gives $1 times 3 \/ 8 = 0.375$, and $n = 10$ gives $9 times 19 \/ 200 = 0.855$.

  #strong[(2)] Expanding the numerator gives $2 n^2 - 3 n + 1$, so
  $ ((n - 1)(2 n - 1)) / (2 n^2) = (2 n^2 - 3 n + 1) / (2 n^2) = 1 - 3 / (2 n) + 1 / (2 n^2), $
  and this approaches 1 as $n -> infinity$. On the other hand, for $x = t^3$ we have $dif x \/ upright(d) t = 3 t^2$, which is the velocity $v$. So the displacement is $x(1) - x(0) = 1$~m, and the two results agree. In this motion $v$ is increasing, so the sum that uses the velocity at the left ends is smaller than 1 for every $n$.

  #strong[(3)] Since $x = t^3$, we have $x(1 \/ 2) - x(0) = 1 \/ 8$. Set this equal to $3 c_1^2 dot 1 \/ 2$. Then $c_1^2 = 1 \/ 12$, so
  $ c_1 = sqrt(1 / 12) = sqrt(3) / 6 approx 0.289, $
  which is between 0 and 0.5. In the same way, $x(1) - x(1 \/ 2) = 7 \/ 8 = 3 c_2^2 dot 1 \/ 2$ gives $c_2^2 = 7 \/ 12$, so
  $ c_2 = sqrt(7 / 12) = sqrt(21) / 6 approx 0.764, $
  which is between 0.5 and 1. The areas of the two rectangles add up to $1 \/ 8 + 7 \/ 8 = 1$. Unlike the sum with the left ends in (1), which was 0.375 for $n = 2$, this sum is exactly equal to the displacement even when $n$ is small. This is the idea of Step 3: the sum collapses to a difference of positions.
]

#answer([5.2], aim: [Finding an antiderivative and taking the difference between its values at the two ends.])[
  #strong[(1)] An antiderivative of $3 t^2 - 2 t$ is $t^3 - t^2$, so
  $ integral_1^2 (3 t^2 - 2 t) dif t = [t^3 - t^2]_1^2 = (8 - 4) - (1 - 1) = 4. $

  #strong[(2)] An antiderivative of $sqrt(t) = t^(1 \/ 2)$ is $(2 \/ 3) t^(3 \/ 2)$ (its derivative is $(2 \/ 3)(3 \/ 2) t^(1 \/ 2) = sqrt(t)$). Since $4^(3 \/ 2) = (sqrt(4))^3 = 8$,
  $ integral_0^4 sqrt(t) dif t = [2 / 3 t^(3 \/ 2)]_0^4 = 2 / 3 times 8 = 16 / 3. $

  #strong[(3)] An antiderivative of $t^(-2)$ is $t^(-1) \/ (-1) = -1 \/ t$, so
  $ integral_1^3 1 / t^2 dif t = [- 1 / t]_1^3 = - 1 / 3 - (-1) = 2 / 3. $
]

#answer([5.3], aim: [Integrating the acceleration twice, and using an initial condition each time to fix the constant. The velocity is largest at the time when the acceleration becomes 0.])[
  #strong[(1)] The car starts from rest at the origin, so the initial conditions are $v(0) = 0$ and $x(0) = 0$. Integrate twice:
  $ v(t) = 0 + integral_0^t (2 - s) dif s = [2 s - s^2 / 2]_0^t = 2 t - t^2 / 2, $
  $ x(t) = 0 + integral_0^t (2 s - s^2 / 2) dif s = [s^2 - s^3 / 6]_0^t = t^2 - t^3 / 6 $
  ($v$ in m/s, $x$ in m).

  #strong[(2)] The velocity $v = t (2 - t \/ 2)$ is positive for $0 < t < 4$, so the speed is $v$ itself. The acceleration $a = 2 - t$ is positive for $t < 2$ and negative for $t > 2$. In other words, $v$ increases until $t = 2$~s and then decreases. So the speed is largest at $t = 2$~s, where $v(2) = 4 - 2 = 2$~m/s. The car comes to rest again when $v = 0$, at $t = 4$~s. Its position at that time is
  $ x(4) = 16 - 64 / 6 = 16 - 32 / 3 = 16 / 3 approx 5.3 "m". $
]

#answer([5.4], aim: [The displacement is the definite integral of the velocity. The distance traveled is the definite integral of the speed (the absolute value of the velocity), and we calculate it by splitting at the times when the velocity changes sign.])[
  An antiderivative of the velocity $v = t^2 - 4 t + 3$ is
  $ F(t) = t^3 / 3 - 2 t^2 + 3 t. $
  Its values are $F(0) = 0$, $F(1) = 1 \/ 3 - 2 + 3 = 4 \/ 3$, and $F(3) = 9 - 18 + 9 = 0$.

  The displacement is $integral_0^3 v dif t = F(3) - F(0) = 0$~m.

  To find the distance traveled, look at the sign of $v = (t - 1)(t - 3)$. It is positive for $0 <= t < 1$ and negative for $1 < t < 3$. Split the integral at $t = 1$~s:
  $ integral_0^1 v dif t = F(1) - F(0) = 4 / 3, quad integral_1^3 v dif t = F(3) - F(1) = - 4 / 3. $
  For $1 < t < 3$ we have $v < 0$, and the speed is $|v| = -v$. So the distance traveled in this interval is $integral_1^3 (-v) dif t = 4 \/ 3$. The total distance traveled is $4 \/ 3 + 4 \/ 3 = 8 \/ 3 approx 2.7$~m. The object moved $4 \/ 3$~m in the positive direction and then came back the same distance.
]
