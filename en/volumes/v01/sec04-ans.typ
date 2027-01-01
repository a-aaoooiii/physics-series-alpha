#import "/en/template/physics.typ": *

#ans-chapter([Section 4: Acceleration and Second Derivatives])

#answer([4.1], aim: [Differentiating the position twice to find the acceleration, and saying what its value means, with the unit. Reading when an object turns around from the change of sign of the velocity, and whether the speed increases or decreases from the signs of the velocity and the acceleration together. Reading from the sign of the acceleration how an $x$-$t$ graph bends.])[
  #strong[(1)] Differentiate once:
  $ v = 6 t^2 - 18 t + 12 = 6 (t^2 - 3 t + 2) = 6 (t - 1)(t - 2). $
  Differentiate once more:
  $ a = 12 t - 18 = 6 (2 t - 3) $
  ($v$ in m/s, $a$ in m/s²). So $a(0) = -18$~m/s². This means that at the instant $t = 0$, the velocity is decreasing (changing toward the negative direction) at a rate of 18 m/s per second.

  #strong[(2)] The velocity $v$ is positive for $0 <= t < 1$, negative for $1 < t < 2$, and positive for $2 < t <= 3$. So the object turns around at $t = 1$~s and at $t = 2$~s. Its positions at those times are
  $ x(1) = 2 - 9 + 12 = 5 "m", quad x(2) = 16 - 36 + 24 = 4 "m". $

  #strong[(3)] The acceleration $a$ is negative for $t < 1.5$~s and positive for $t > 1.5$~s. Combine the signs of $v$ and $a$ in each interval.
  - $0 < t < 1$: $v > 0$ and $a < 0$, so the object is slowing down.
  - $1 < t < 1.5$: $v < 0$ and $a < 0$, so the object is speeding up (in the negative direction).
  - $1.5 < t < 2$: $v < 0$ and $a > 0$, so the object is slowing down.
  - $2 < t < 3$: $v > 0$ and $a > 0$, so the object is speeding up.
  The object is speeding up for $1 < t < 1.5$ and $2 < t < 3$. It is slowing down for $0 < t < 1$ and $1.5 < t < 2$.

  #strong[(4)] The acceleration $a = 6 (2 t - 3)$ is negative for $t < 1.5$~s and positive for $t > 1.5$~s. In the interval where $a < 0$, the slope $v$ of the graph decreases, so the graph is concave down. In the interval where $a > 0$, the slope increases, so the graph is concave up. Therefore the graph is concave down for $0 < t < 1.5$ and concave up for $1.5 < t < 3$, and the bending changes at $t = 1.5$~s. The position at that time is
  $ x(1.5) = 2 times 3.375 - 9 times 2.25 + 12 times 1.5 = 6.75 - 20.25 + 18 = 4.5 "m". $
]

#answer([4.2], aim: [Using the rules of Section 3 twice in a row. Reading from the form of an expression how it behaves after a long time.])[
  #strong[(1)] The velocity is $v = 4 t^3 - 4 t$, and the acceleration is $a = 12 t^2 - 4$.

  #strong[(2)] Read $x$ as $x = (1 + t)^(-1)$, and use the chain rule twice (the derivative of the inner function $1 + t$ is 1). The first time gives
  $ v = -(1 + t)^(-2) = - 1 / (1 + t)^2. $
  The second time, we use $(u^(-2))' = -2 u^(-3)$ and get
  $ a = -(-2)(1 + t)^(-3) dot 1 = 2 (1 + t)^(-3) = 2 / (1 + t)^3. $

  #strong[(3)] The same calculation as in Problem 3.2(2) of Section 3 gives $v = t \/ sqrt(1 + t^2)$. Differentiate this with the quotient rule. The derivative of the numerator $t$ is 1. The derivative of the denominator $sqrt(1 + t^2)$ is $t \/ sqrt(1 + t^2)$, from Problem 3.2(2). So
  $ a = (1 dot sqrt(1 + t^2) - t dot t \/ sqrt(1 + t^2)) / (1 + t^2). $
  Multiply the numerator and the denominator by $sqrt(1 + t^2)$. The numerator becomes $(1 + t^2) - t^2 = 1$, and the denominator becomes $(1 + t^2) sqrt(1 + t^2)$, so
  $ a = 1 / ((1 + t^2) sqrt(1 + t^2)) = 1 / (1 + t^2)^(3 \/ 2). $

  To see what happens for large $t$, divide the numerator and the denominator of $v$ by $t$. This gives $v = 1 \/ sqrt(1 \/ t^2 + 1)$, so $v$ approaches 1 m/s. The acceleration is always positive, but $1 \/ (1 + t^2)^(3 \/ 2)$ approaches 0. The object keeps speeding up, but its speed never exceeds 1 m/s. It only gets closer and closer to 1 m/s.
]

#answer([4.3], aim: [Using $a = V (dif V \/ upright(d) x)$, from the chain rule, when the velocity is a function of position. Checking the result by comparing it with the second derivative of the position as a function of time.])[
  #strong[(1)] Since $V = 2 sqrt(x)$, we have $dif V \/ upright(d) x = 2 dot 1 \/ (2 sqrt(x)) = 1 \/ sqrt(x)$. So
  $ a = V (dif V) / (dif x) = 2 sqrt(x) dot 1 / sqrt(x) = 2 space "m/s"^2. $
  The acceleration is $2 space "m/s"^2$ at every position.

  #strong[(2)] If $x(t) = t^2$, then $dif x \/ upright(d) t = 2 t$. On the other hand, $V(x(t)) = 2 sqrt(t^2) = 2 t$ (for $t > 0$). So $dif x \/ upright(d) t = V(x(t))$ holds, and $x(t) = t^2$ describes this motion. (At $t = 0$ we have $x = 0$ and a velocity of 0, which also fits a car that starts from rest.) Differentiating once more gives
  $ (dif^2 x) / (dif t^2) = 2 space "m/s"^2, $
  which agrees with (1).
]
